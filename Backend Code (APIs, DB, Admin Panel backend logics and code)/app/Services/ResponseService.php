<?php

namespace App\Services;

use App\Models\ErrorLog;

class ResponseService
{
    public function successResponse($data, $message)
    {
        return response()->json([
            'status'  => true,
            'data'    => $data,
            'message' => $message
        ], 200);
    }

    public function errorResponse($data, $status, $message, $request)
    {
        ErrorLog::create([
            'user_id' => $request->auth->user->id ?? null,
            'method' => $request->method(),
            'status_code' => $status,
            'url' => $request->url(),
            'error' => $data,
        ]);

        return response()->json([
            'status'  => false,
            'data'    => $data,
            'message' => $message,
        ], $status);
    }
}
