<?php

namespace App\Services;

use App\Http\Traits\HelperFunction;
use App\Models\{Package, User, UserCard, UserCoin, UserPackage};
use Exception;
use Illuminate\Support\Facades\{Auth, Validator};
use Stripe\PaymentMethod;
use Stripe\Stripe;

class PackageService
{
    use HelperFunction;

    public function __construct(protected ResponseService $responseService, protected BadgeService $achievementService)
    {
        $this->responseService = $responseService;
        $this->achievementService = $achievementService;
    }

    public function buyPackage($request)
    {
        try {

            $validation = Validator::make($request->all(), [
                'package_id' => 'required|integer',
            ]);

            if ($validation->fails()) {
                return response()->json([
                    'status'  => False,
                    'data'    => $validation->errors()->first(),
                    'message' => 'error occurred',
                ], 422);
            }

            $user = Auth::user();

            $package = Package::find($request->package_id);

            $userPackage = UserPackage::create([
                'user_id'    => Auth::user()->id,
                'package_id' => $package->id,
                'amount'     => $package->coins,
                'date' => now()->format("Y-m-d"),
                'time' => now()->format("H:i:s"),
                'coin_type' => 'credit',
                'transaction_type' => 'purchased',
            ]);

            $this->achievementService->checkAndUnlockBadges(Auth::user());

            $findPackage = UserPackage::with("user.profilePicture", "package")->find($userPackage->id);

            if (!empty($findPackage)) {
                $packagePrice = $findPackage->package->coins;
                $user->total_coins += $packagePrice;
                $user->save();
            }

            return $this->responseService->successResponse($findPackage, 'Package Purchased Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function buyPackageWeb($request)
    {
        try {

            $validation = Validator::make($request->all(), [
                'package_id' => 'required|integer',
            ]);

            if ($validation->fails()) {
                return response()->json([
                    'status'  => False,
                    'data'    => $validation->errors()->first(),
                    'message' => 'error occurred',
                ], 422);
            }

            $user = Auth::user();

            $userCard = UserCard::where('user_id', $user->id)->first();

            if (!$userCard) {
                return response()->json([
                    'status'  => false,
                    'data'    => null,
                    'message' => 'Please add a card before proceeding with the purchase.',
                ], 422);
            }

            $package = Package::find($request->package_id);

            $userCard = UserCard::find($request->card_id);
            $jsonDecodePaymentData = json_decode($userCard->card_details);
            $paymentMethodId = $jsonDecodePaymentData->payment_method_id;

            $chargesAmount = $this->chargeAmount([
                'is_save'           => 'yes',
                'amount'            => $package->amount,
                'customer_id'       => $user->stripe_customer_id,
                'payment_method_id' => $paymentMethodId,
            ]);

            if (isset($chargesAmount['error'])) {
                return response()->json([
                    'status'  => false,
                    'data'    => $chargesAmount['error'],
                    'message' => 'Payment Failed',
                ], 500);
            }

            $userPackage = UserPackage::create([
                'user_id'    => Auth::user()->id,
                'package_id' => $package->id,
                'amount'     => $package->coins,
                'date' => now()->format("Y-m-d"),
                'time' => now()->format("H:i:s"),
                'coin_type' => 'credit',
                'transaction_type' => 'purchased',
            ]);

            $this->achievementService->checkAndUnlockBadges(Auth::user());

            $findPackage = UserPackage::with("user.profilePicture", "package")->find($userPackage->id);

            if (!empty($findPackage)) {
                $packagePrice = $findPackage->package->coins;
                $user->total_coins += $packagePrice;
                $user->save();
            }

            return $this->responseService->successResponse($findPackage, 'Package Purchased Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function packages($request)
    {
        try {

            $subscriptions = Package::all();

            return $this->responseService->successResponse($subscriptions, 'Show Packages Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function transactionHistory($request)
    {
        try {

            $transactionHistory = UserPackage::with("user.profilePicture", "package", "badge")
                ->where("user_id", Auth::user()->id)
                ->latest()
                ->paginate(12);

            return $this->responseService->successResponse($transactionHistory, 'History Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function totalCoins($request)
    {
        try {

            $data = [];

            $totalPurchasedCoins = UserPackage::where("user_id", Auth::id())
                ->with('package')
                ->get()
                ->sum(function ($userPackage) {
                    return $userPackage->package->coins ?? 0;
                });

            $totalSpendingCoins = UserCoin::where("user_id", Auth::user()->id)
                ->where("type", "spend_coins")
                ->first();

            $totalUserCoins = User::where("id", Auth::user()->id)
                ->first();

            $data = [
                "total_purchased_coins" => $totalPurchasedCoins ? round($totalPurchasedCoins, 2) : 0,
                "total_spending_coins" => $totalSpendingCoins ? round($totalSpendingCoins->coin, 2) : 0,
                "total_user_coins" => $totalUserCoins->total_coins ? $totalUserCoins->total_coins : 0,
            ];

            return $this->responseService->successResponse($data, 'Coins Show Successfully');
        } catch (Exception $e) {
            return $this->responseService->errorResponse($e->getMessage(), 500, "error occurred", $request);
        }
    }

    public function addCard($request)
    {
        try {
            $validator = Validator::make($request->all(), [
                'number'          => 'required|digits:16',
                'exp_month'       => 'required|digits:2',
                'exp_year'        => 'required|digits:4',
                'cvc'             => 'required|digits:3',
                'cardholder_name' => 'required|string|max:255',
            ]);

            if ($validator->fails()) {
                return response()->json([
                    'status'  => false,
                    'data'    => $validator->errors()->first(),
                    'message' => 'Validation error',
                ], 422);
            }

            $user = Auth::user();

            if (!$user->stripe_customer_id) {
                return response()->json([
                    'status'  => false,
                    'data'    => 'Stripe customer ID not found for user',
                    'message' => 'User is not registered with Stripe',
                ], 400);
            }

            $cardDetails = [
                'number'    => $request->number,
                'exp_month' => $request->exp_month,
                'exp_year'  => $request->exp_year,
                'cvc'       => $request->cvc,
            ];

            $paymentMethod = $this->addCardToCustomer($user->stripe_customer_id, $cardDetails);

            $last4Digits = substr($request->number, -4);
            $first4Digits = substr($request->number, 0, 4);

            $checkCard = UserCard::where([
                'last4digit' => $last4Digits,
                'user_id'    => $user->id,
            ])->first();

            if (!empty($checkCard)) {
                return response()->json([
                    'status'  => false,
                    'data'    => null,
                    'message' => 'Your card has already been added',
                ], 422);
            }

            $isFirstCard = !$user->cards()->exists();

            $user->cards()->create([
                'cardholder_name'  => $request->cardholder_name,
                'customer_id'      => $user->stripe_customer_id,
                'brand'            => $paymentMethod->card->brand,
                'last4digit'       => $paymentMethod->card->last4,
                'first4digit'      => $first4Digits,
                'card_type'        => 'credit',
                'card_details'     => json_encode([
                    'payment_method_id' => $paymentMethod->id,
                    'exp_month'         => $paymentMethod->card->exp_month,
                    'exp_year'          => $paymentMethod->card->exp_year,
                ]),
                'status'           => 'active',
                'default_card'     => $isFirstCard ? 1 : 0,
            ]);

            return response()->json([
                'status'  => true,
                'data'    => [
                    'payment_method_id' => $paymentMethod->id,
                    'brand'             => $paymentMethod->card->brand,
                    'last4'             => $paymentMethod->card->last4,
                    'first4'            => $first4Digits,
                    'exp_month'         => $paymentMethod->card->exp_month,
                    'exp_year'          => $paymentMethod->card->exp_year,
                ],
                'message' => 'Card added successfully',
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'status'  => false,
                'data'    => $e->getMessage(),
                'message' => 'An error occurred while adding the card',
            ], 500);
        }
    }

    public function updateDefaultCard($request)
    {
        try {
            $validator = Validator::make($request->all(), [
                'card_id' => 'required|exists:user_cards,id',
            ]);

            if ($validator->fails()) {
                return response()->json([
                    'status'  => false,
                    'data'    => $validator->errors()->first(),
                    'message' => 'Validation error',
                ], 422);
            }

            $user = Auth::user();

            UserCard::where('user_id', $user->id)->update(['default_card' => 0]);

            UserCard::where('id', $request->card_id)->update(['default_card' => 1]);

            return response()->json([
                'status'  => true,
                'message' => 'Default card updated successfully',
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'status'  => false,
                'data'    => $e->getMessage(),
                'message' => 'An error occurred while updating the default card',
            ], 500);
        }
    }

    public function deleteCard($request)
    {
        try {

            $validator = Validator::make($request->all(), [
                'card_id' => 'required|exists:user_cards,id',
            ]);

            if ($validator->fails()) {
                return response()->json([
                    'status'  => false,
                    'data'    => $validator->errors()->first(),
                    'message' => 'Validation error',
                ], 422);
            }

            $card = UserCard::where('id', $request->card_id)
                ->where('user_id', Auth::id())
                ->first();

            if (!$card) {
                return response()->json([
                    'status'  => false,
                    'data'    => 'Card not found',
                    'message' => 'Card not found',
                ], 404);
            }

            // Check if the card being deleted is the only default card
            $user = Auth::user();
            $defaultCardCount = $user->cards()->where('default_card', 1)->count();

            if ($card->default_card == 1 && $defaultCardCount == 1) {
                return response()->json([
                    'status'  => false,
                    'data'    => 'You must have at least one default card',
                    'message' => 'Cannot delete the only default card',
                ], 400);
            }

            if ($card->customer_id && $card->card_details) {
                $cardDetails = json_decode($card->card_details, true);
                if (!empty($cardDetails['payment_method_id'])) {
                    Stripe::setApiKey(env('STRIPE_SECRET_KEY'));
                    $paymentMethod = PaymentMethod::retrieve($cardDetails['payment_method_id']);
                    $paymentMethod->detach();
                }
            }

            $card->delete();

            return response()->json([
                'status'  => true,
                'data'    => null,
                'message' => 'Card deleted successfully',
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'status'  => false,
                'data'    => $e->getMessage(),
                'message' => 'An error occurred while deleting the card',
            ], 500);
        }
    }

    public function listCards($request)
    {
        try {

            $cards = UserCard::where('user_id', Auth::id())
                ->where('status', 'active')
                ->get();

            $cards->transform(function ($card) {
                $card->card_details = json_decode($card->card_details, true);
                return $card;
            });

            return response()->json([
                'status'  => true,
                'data'    => $cards,
                'message' => 'Cards retrieved successfully',
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'status'  => false,
                'data'    => $e->getMessage(),
                'message' => 'An error occurred while fetching the cards',
            ], 500);
        }
    }
}
