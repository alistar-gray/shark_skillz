<?php

namespace App\Services;

use App\Http\Traits\HelperFunction;
use App\Mail\ContactForm;
use App\Mail\OtpMail;
use App\Models\{
    Challenge,
    Leaderboard,
    Ocean,
    Otp,
    Quest,
    User,
    UserDeviceToken,
    UserLogin,
    UserPackage,
    UserQuestionAnswer
};
use App\Services\ResponseService;
use Carbon\Carbon;
use Exception;
use Illuminate\Support\Facades\{
    Auth,
    Hash,
    Mail,
    Validator
};
use Spatie\Permission\Models\Role;
use Faker\Factory as Faker;


class AuthService
{
    use HelperFunction;

    public function __construct(protected ResponseService $responseService, protected BadgeService $badgeService)
    {
        $this->responseService = $responseService;
        $this->badgeService = $badgeService;
    }

    public function register($request)
    {
        try {

            $isGoogleLogin = $request->signup_platform === 'google';
            $isAppleLogin = $request->signup_platform === 'apple';
            $isFacebookLogin = $request->signup_platform === 'facebook';

            $validator = Validator::make(
                $request->all(),
                [
                    "name"                      => "required",
                    "country"                   => "required",
                    "email"                     => "required|email|regex:/^([a-z0-9\+_\-]+)(\.[a-z0-9\+_\-]+)*@([a-z0-9\-]+\.)+[a-z]{2,6}$/ix",
                    "password"                  => ($isGoogleLogin || $isAppleLogin || $isFacebookLogin) ? "" : "required|confirmed|min:6",
                ],
            );

            if ($validator->fails()) {
                return response()->json([
                    'status'  => false,
                    'data'    => $validator->errors()->first(),
                    'message' => $validator->errors()->first(),
                ], 422);
            }

            $findUser = User::where("email", $request->email)->first();

            if ($findUser) {
                if ($isGoogleLogin || $isAppleLogin || $isFacebookLogin) {
                    $findUser->update([
                        'name'            => $request->name,
                        'country'         => $request->country,
                        'flag'            => $request->flag,
                        'signup_platform' => $request->signup_platform,
                        'platform_id'     => $request->platform_id,
                        'email_verified_at' => now(),
                    ]);

                    $user = $findUser;
                    $isExistingUser = 1;

                } else {
                    return response()->json([
                        'status'  => false,
                        'data'    => "Email already exists",
                        'message' => "Email already exists",
                    ], 422);
                }
            } else {
                $user = new User;
                $user->name = $request->name;
                $user->email = $request->email;
                $user->country = $request->country;
                $user->flag = $request->flag;
                $user->is_agreed = $request->is_agreed;
                $user->signup_platform = $request->signup_platform ?? 'app';
                $user->platform_id = $request->platform_id;
                $user->password = ($isGoogleLogin || $isAppleLogin || $isFacebookLogin) ? null : Hash::make($request->password);
                $user->email_verified_at = ($isGoogleLogin || $isAppleLogin || $isFacebookLogin) ? now() : null;

                $stripeCustomer = $this->createStripeCustomer($user);
                $user->stripe_customer_id = $stripeCustomer->id;
                $user->save();
            }

            if ($request->hasFile('image')) {
                $this->singleUploadFile($user, "profile_picture", "image", $request->file('image'));
            }

            $otp = rand(1000, 9999);
            Otp::updateOrCreate(
                ['user_id' => $user->id, 'type' => 'email_otp'],
                ['otp' => $otp]
            );

            UserDeviceToken::updateOrCreate(
                [
                    'user_id' => $user->id,
                    'device_token' => $request->device_token,
                    'device_id' => $request->device_id,
                    'platform' => $request->platform,
                ]
            );

            UserPackage::updateOrCreate([
                'user_id'           => $user->id,
                'amount'            => 200,
                'date'              => now()->format("Y-m-d"),
                'time'              => now()->format("H:i:s"),
                'coin_type'         => 'credit',
                'transaction_type'  => 'reward_coins',
            ]);

            Mail::to($user->email)->send(new OtpMail($otp));

            $role = Role::where('name', 'user')->first();
            $user->assignRole([$role->id]);

            $success['token_type'] = 'Bearer';
            $createToken = $user->createToken('sharkskillz');
            $success['token'] = $createToken->plainTextToken;

            $success['user_details'] = User::with('roles', 'profilePicture', 'userOcean')->find($user->id);
            $success['user_details']['is_existing_user'] = !empty($isExistingUser) ? 1 : 0;
            $checkTopic = UserQuestionAnswer::where("type", "user_profile")->where("user_id", $user->id)->first();
            $success['user_details']["is_topic"] = !empty($checkTopic) ? 1 : 0;

            return $this->responseService->successResponse($success, 'Registration successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "Error occurred", $request);
        }
    }

    public function userCount($request)
    {
        try {

            $userCount = User::whereDoesntHave("roles", function ($q) {
                $q->where("name", "admin");
            })->count();

            $users = User::whereDoesntHave("roles", function ($q) {
                $q->where("name", "admin");
            })->get();

            $oceans = Ocean::count();
            $challenges = Challenge::count();
            $quests = Quest::count();

            $data["users"] = $users;
            $data["user_count"] = $userCount;
            $data["ocean"] = $oceans;
            $data["challenges"] = $challenges;
            $data["quests"] = $quests;

            return $this->responseService->successResponse($data, 'User Count successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function guestSignup($request)
    {
        try {

            $validator = Validator::make(
                $request->all(),
                [
                    "name"                      => "required",
                    "country"                   => "required",
                    "email"                     => "required|required|email|regex:/^([a-z0-9\+_\-]+)(\.[a-z0-9\+_\-]+)*@([a-z0-9\-]+\.)+[a-z]{2,6}$/ix|unique:users",
                    "password"                  => "required|confirmed|min:6",
                    // 'device_token'              => 'required',
                    // 'device_id'                 => 'required',
                    // 'platform'                  => 'required',
                ],
            );

            if ($validator->fails()) {
                return response()->json([
                    'status'  => false,
                    'data'    => $validator->errors()->first(),
                    'message' => $validator->errors()->first(),
                ], 422);
            }

            $guestRegister = User::find($request->user_id);

            UserPackage::updateOrCreate(
                [
                    'user_id'          => $guestRegister->id,
                    'date'             => now()->format("Y-m-d"),
                    'transaction_type' => 'reward_coins',
                ],
                [
                    'amount'     => $guestRegister->total_coins + 100,
                    'time'      => now()->format("H:i:s"),
                    'coin_type' => 'credit',
                ]
            );

            $guestRegister->name = $request->name;
            $guestRegister->email = $request->email;
            $guestRegister->country = $request->country;
            $guestRegister->flag = $request->flag;
            $guestRegister->is_agreed = $request->is_agreed;
            $guestRegister->email_verified_at = null;
            $guestRegister->type = null;
            $guestRegister->total_coins += 100;
            $guestRegister->password = Hash::make($request->password);
            $guestRegister->save();

            if ($request->hasFile('image')) {
                $this->singleUpdateProfilePicture($guestRegister, "profile_picture", "image", $request->file('image'));
            }

            $otp = rand(1000, 9999);

            Otp::updateOrCreate(
                ['user_id' => $guestRegister->id, 'type' => 'email_otp'],
                ['otp' => $otp]
            );

            UserDeviceToken::updateOrCreate(
                [
                    'user_id' => $guestRegister->id,
                    'device_token' => $request->device_token,
                    'device_id' => $request->device_id,
                    'platform' => $request->platform,
                ],
            );
            // $guestRegister->userTopics()->delete();

            Mail::to($guestRegister->email)->send(new OtpMail($otp));

            //Role Work
            $role = Role::where('name', 'user')->first();
            $guestRegister->assignRole([$role->id]);
            $success['token_type'] =  'Bearer';

            $createToken =  $guestRegister->createToken('sharkskillz');
            $success['token'] =  $createToken->plainTextToken;

            $success['user_details']  =  $guestRegister::with('roles', 'profilePicture', 'userOcean')->find($guestRegister->id);

            $checkTopic = UserQuestionAnswer::where("type", "user_profile")->where("user_id", $guestRegister->id)->first();
            $success['user_details']["is_topic"] = !empty($checkTopic) ? 1 : 0;

            return $this->responseService->successResponse($success, 'Registration successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    private function randomEmail()
    {
        $randomString = substr(str_shuffle('abcdefghijklmnopqrstuvwxyz'), 0, 8);
        return $randomString . '@guest.com';
    }

    public function guestUserRegister($request)
    {
        try {

            $faker = Faker::create();
            $randomEmail = $this->randomEmail();
            $randomNumbers = rand(pow(10, 5 - 1), pow(10, 5) - 1);

            $user = new User;
            $user->name = "guest{$randomNumbers}";
            $user->email =  $randomEmail;
            $user->country = "United States";
            $user->type = "guest_user";
            $user->total_coins = 100;
            $user->email_verified_at = Carbon::now();
            $user->password = Hash::make("123456");
            $user->save();

            UserDeviceToken::updateOrCreate(
                [
                    'user_id' => $user->id,
                    'device_token' => $request->device_token,
                    'device_id' => $request->device_id,
                    'platform' => $request->platform,
                ],
            );


            UserPackage::updateOrCreate([
                'user_id'    => $user->id,
                'amount'     => 100,
                'date' => now()->format("Y-m-d"),
                'time' => now()->format("H:i:s"),
                'coin_type' => 'credit',
                'transaction_type' => 'reward_coins',
            ]);

            //Role Work
            $role = Role::where('name', 'user')->first();
            $user->assignRole([$role->id]);
            $success['token_type'] =  'Bearer';

            $createToken =  $user->createToken('sharkskillz');
            $success['token'] =  $createToken->plainTextToken;

            $success['user_details']  =  $user::with('roles', 'profilePicture', 'userOcean')->find($user->id);

            $checkTopic = UserQuestionAnswer::where("type", "user_profile")->where("user_id", $user->id)->first();
            $success['user_details']["is_topic"] = !empty($checkTopic) ? 1 : 0;

            return $this->responseService->successResponse($success, 'Registration successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function verifyOtp($request)
    {
        $validator = Validator::make(
            $request->all(),
            [
                'email' => 'required|email|exists:users,email',
                'otp'   => 'required|numeric'
            ],
        );

        if ($validator->fails()) {
            return response()->json([
                'status'  => false,
                'data'    => $validator->errors()->first(),
                'message' => $validator->errors()->first(),
            ], 422);
        }

        $user = User::where('email', $request->email)->first();

        if (!$user) {
            return response()->json([
                'status'  => false,
                'message' => 'User not found.'
            ], 404);
        }

        $emailVerificationOtp = Otp::where('user_id', $user->id)
            ->where('otp', $request->otp)
            ->first();

        if ($emailVerificationOtp) {
            $emailVerificationOtp->delete();
            $user->email_verified_at = now();
            $user->save();

            return response()->json([
                'status'  => true,
                'message' => 'Email verification successful.',
                'data'    => $user
            ]);
        } else {
            return response()->json([
                'status'  => false,
                'message' => 'Invalid OTP. Please try again.'
            ], 422);
        }
    }

    public function login($request)
    {
        // Validate request input
        $validator = Validator::make($request->all(), [
            'email'        => 'required|email',
            'password'     => 'required_if:signup_platform,null',
            'device_token' => 'nullable|string',
            'device_id'    => 'nullable|string',
            'platform'     => 'nullable|string',
            'platform_id'  => 'required_if:signup_platform,google,apple',
        ]);

        // If validation fails
        if ($validator->fails()) {
            return response()->json([
                'status'  => false,
                'data'    => $validator->errors()->first(),
                'message' => 'Fields are required',
            ], 422);
        }

        if ($request->signup_platform === 'google' || $request->signup_platform === 'apple') {
            // Handle Google or Apple login
            $user = User::where('email', $request->email)->first();

            if (!$user) {
                return response()->json([
                    'status'  => false,
                    'message' => 'User not found for ' . ucfirst($request->signup_platform) . ' login',
                ], 404);
            }

            // Update signup platform and platform ID if needed
            $user->signup_platform = $request->signup_platform;
            $user->platform_id = $request->platform_id;
            $user->email_verified_at = now();
            $user->save();
        } else {
            // Regular login (email/password)
            if (!Auth::attempt($request->only('email', 'password'))) {
                return $this->responseService->errorResponse(
                    "Incorrect email or password",
                    401,
                    "Incorrect email or password",
                    $request
                );
            }

            $user = Auth::user();
        }

        // Save or update device token
        if ($request->has('device_id')) {
            $findDeviceToken = UserDeviceToken::firstOrNew(['device_id' => $request->device_id]);

            $findDeviceToken->user_id = $user->id;
            $findDeviceToken->device_token = $request->device_token ?? null;
            $findDeviceToken->platform = $request->platform ?? null;
            $findDeviceToken->save();
        }

        // Generate and send OTP
        $otp = random_int(1000, 9999);

        Otp::updateOrCreate(
            ['user_id' => $user->id, 'type' => "email_otp"],
            ['otp' => $otp]
        );

        $data = ['email' => $request->email, 'otp' => $otp];

        Mail::send('mail', $data, function ($message) use ($request) {
            $message->to($request->email)->subject('OTP');
        });

        // Attach roles and generate token
        $user->roles;

        $createToken = $user->createToken('sharkskillz');
        $token['token_type'] = 'Bearer';
        $token['token'] = $createToken->plainTextToken;
        $token['user_details'] = $user::with('roles', 'profilePicture', 'userOcean')->find($user->id);

        // Check if user has answered the profile-related question
        $checkTopic = UserQuestionAnswer::where("type", "user_profile")
            ->where("user_id", $user->id)
            ->first();

        $token['user_details']["is_topic"] = !empty($checkTopic) ? 1 : 0;

        return $this->responseService->successResponse($token, 'Logged in successfully');
    }

    public function sendPasswordOtp($request)
    {
        try {

            $validator = Validator::make($request->all(), [
                "email" => "required"
            ]);

            if ($validator->fails()) {
                return response()->json([
                    'status'  => false,
                    'data'    => $validator->errors()->first(),
                    'message' => 'error occurred'
                ], 422);
            }

            $checkUser = User::where('email', $request->email)->first();

            if (empty($checkUser)) {
                return response()->json([
                    'status'  => false,
                    'data'    =>  'email does not exists',
                    'message' => 'error occurred'
                ], 422);
            }

            $otp = random_int(1000, 9999);

            Otp::updateOrCreate(
                ['user_id' => $checkUser->id, 'type' => $request->type],
                ['otp' => $otp]
            );

            $data = array('email' => $request->email, 'otp' => $otp);
            Mail::send('mail', $data, function ($message) use ($request, $checkUser) {
                $message->to($request->email, 'Forget password')->subject('OTP');
            });

            return $this->responseService->successResponse($request->all(), 'OTP sent to your email');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function resetPassword($request)
    {
        try {

            $requests = $request->all();
            $validator = Validator::make($requests, [
                'password'     => 'required|confirmed',
                'otp'          => 'required',
            ]);

            // if vlaidtion fails
            if ($validator->fails()) {
                return response()->json([
                    'status'  => false,
                    'data'    => $validator->errors()->first(),
                    'message' => 'email or OTP does not exists'
                ], 422);
            }

            $checkUser =  User::with("matchOtp")
                ->whereHas("matchOtp", function ($q) use ($request) {
                    $q->where("otp", $request->otp);
                })
                ->where('email', $request->email)
                ->first();

            if (empty($checkUser)) {
                return response()->json([
                    'status'  => false,
                    'data'    => 'email or OTP does not exists',
                    'message' => 'email does not exists'
                ], 422);
            }

            $checkUser->matchOtp->delete();
            $checkUser->password = Hash::make($request->password);
            $checkUser->save();

            return $this->responseService->successResponse($requests, 'Password updated successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function logout($request)
    {
        try {

            $logout =  Auth::user()->tokens()->delete();

            return $this->responseService->successResponse($logout, 'Logout Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function userProfile($id, $request)
    {
        try {

            $userprofile = User::where('id', $id)->whereNull('deleted_at')->first();

            if (!$userprofile) {
                return response()->json([
                    'status' => false,
                    'data' => 'User not found or has been deleted',
                    'message' => 'User not found or has been deleted'
                ], 422);
            }

            $findProfile = User::with("profilePicture", "userOcean")->withCount("dailyStreak")->find($id);

            $checkTopic = UserQuestionAnswer::where("type", "user_profile")->where("user_id", $findProfile->id)->first();
            $findProfile["is_topic"] = !empty($checkTopic) ? 1 : 0;

            return $this->responseService->successResponse($findProfile, 'Show Profile successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function userDetails($id, $request)
    {
        try {

            $perPage = 10;

            $findProfile = User::with([
                "profilePicture",
                "userOcean",
                "dailyStreak"
            ])
                ->withCount("dailyStreak")
                ->find($id);

            $accuracyWeight = 0.7;
            $timeWeight = 0.3;
            $maxTime = 120;

            $userQuests = $findProfile->userQuests()->with("ocean")->paginate($perPage);

            $challengeQuests = $findProfile->challengeQuest()->with("ocean")->paginate($perPage);

            $badges = $findProfile->badges()->paginate($perPage);

            $stages = $findProfile->stages()->with("ocean", "userStage", "user")->paginate($perPage);

            $purchaseCoins = UserPackage::where("user_id", $id)->paginate($perPage);

            $userTopics = $findProfile->userTopics()->with("question", "answer")->get();

            $oceans = $findProfile->userOceans()->with("user", "ocean")->groupBy("ocean_id")->paginate($perPage);

            $leaderboard = Leaderboard::with("ocean", "challenge", "user")
                ->where(function ($q) use ($id) {
                    $q->where("user_id", $id);
                })
                ->selectRaw('*, 
                        ROUND(((' . $accuracyWeight . ' * (accuracy / 100)) + 
                        (' . $timeWeight . ' * (1 - (time / ' . $maxTime . ')))) * 100, 2) as score')
                ->orderBy('score', 'desc')
                ->paginate(10);

            return $this->responseService->successResponse([
                'user' => $findProfile,
                'user_quests' => $userQuests,
                'challenge_quest' => $challengeQuests,
                'badges' => $badges,
                'stages' => $stages,
                'purchase_coins' => $purchaseCoins,
                'user_topics' => $userTopics,
                'oceans' => $oceans,
                'leaderboard' => $leaderboard,
            ], 'Show Profile successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function updateProfile($request, $id)
    {
        try {

            $updateProfile = User::find($id);
            $updateProfile->name = $request->name;
            $updateProfile->country = $request->country;
            $updateProfile->flag = $request->flag;
            $updateProfile->save();

            if ($request->hasFile('image')) {
                $this->singleUpdateProfilePicture($updateProfile, "profile_picture", "image", $request->file('image'));
            }

            $data = $updateProfile->with('roles', 'profilePicture')->find($updateProfile->id);

            return $this->responseService->successResponse($data, 'Show Profile successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function matchOtp($request)
    {
        try {
            // Validate the request input
            $validator = Validator::make($request->all(), [
                'otp'   => 'required',
                'email' => 'required|email',
            ]);

            if ($validator->fails()) {
                return response()->json([
                    'status'  => false,
                    'data'    => $validator->errors()->first(),
                    'message' => 'Invalid OTP or email'
                ], 422);
            }

            // Check if user exists with given email and matching OTP
            $checkUser = User::where('email', $request->email)
                ->whereHas('matchOtpForgot', function ($query) use ($request) {
                    $query->where('otp', $request->otp);
                })
                ->orWhereHas('matchOtpEmail', function ($query) use ($request) {
                    $query->where('otp', $request->otp);
                })
                ->first();

            if (!$checkUser) {
                return response()->json([
                    'status'  => false,
                    'data'    => 'Invalid OTP or email',
                    'message' => 'Invalid OTP or email'
                ], 422);
            }

            $checkUser->email_verified_at = now();
            $checkUser->save();

            $data = $checkUser::with("roles")->find($checkUser->id);

            // Optionally, delete the OTP if it matches (uncomment if required)
            $checkUser->matchOtpForgot()->delete();
            $checkUser->matchOtpEmail()->delete();

            return response()->json([
                'status'  => true,
                'message' => 'OTP matched successfully',
                'data'    => $data
            ]);
        } catch (Exception $e) {
            return response()->json([
                'status'  => false,
                'message' => 'Error occurred',
                'data'    => $e->getMessage()
            ], 500);
        }
    }

    public function resetPasswordWeb($request)
    {
        try {

            $validator = Validator::make($request->all(), [
                'password'     => 'required|confirmed',
                'email'        => 'required|email',
            ]);

            // Validation check
            if ($validator->fails()) {
                return response()->json([
                    'status'  => false,
                    'data'    => $validator->errors()->first(),
                    'message' => 'Validation error'
                ], 422);
            }

            $checkUser = User::where('email', $request->email)->first();

            if (empty($checkUser)) {
                return response()->json([
                    'status'  => false,
                    'data'    => 'Email does not exist',
                    'message' => 'User not found'
                ], 422);
            }

            $checkUser->matchOtpForgot()->delete();
            $checkUser->matchOtpEmail()->delete();

            // Update password
            $checkUser->password = Hash::make($request->password);
            $checkUser->save();

            return response()->json([
                'status'  => true,
                'data'    => $checkUser,
                'message' => 'Password updated successfully'
            ], 200);
        } catch (Exception $e) {
            return response()->json([
                'status'  => false,
                'data'    => $e->getMessage(),
                'message' => 'Error occurred'
            ], 500);
        }
    }

    public function deleteAccount($id, $request)
    {
        try {

            $deleteAccount = User::find($id);

            if (!empty($deleteAccount)) {
                $deleteAccount->delete();

                return $this->responseService->successResponse($deleteAccount, 'User account deleted successfully');
            }
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function dailyLoginTrack($request)
    {
        try {

            $user = auth()->user();
            $today = now()->toDateString();

            UserLogin::updateOrCreate(
                ['user_id' => $user->id, 'login_date' => $today],
                ['user_id' => $user->id, 'login_date' => $today]
            );

            $this->badgeService->checkAndUnlockBadges($user);

            return $this->responseService->successResponse($user, 'Daily Login Track successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function contactHomePage($request)
    {
        try {

            $data = $request->all();

            Mail::to('skillz@sharkskillz.com')->send(new ContactForm($data));

            return $this->responseService->successResponse($data, 'Contact Form Submitted Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }
}

