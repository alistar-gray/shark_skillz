<?php

namespace App\Http\Middleware;

use App\Models\{User, UserBlock};
use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Symfony\Component\HttpFoundation\Response;

class CheckAccount
{
    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle($request, Closure $next)
    {
        if ($request->method() == "POST") {
            if ($request->has("interactive_user_id")) {
                $find = User::where("id", $request->interactive_user_id)->first();
                if (empty($find)) {
                    return response()->json([
                        'status'  => false,
                        'data'    => 'This User Account Has Been Deleted.',
                        'message' => 'This User Account Has Been Deleted.'
                    ], 422);
                }
            }
        }

        return $next($request);
    }
}
