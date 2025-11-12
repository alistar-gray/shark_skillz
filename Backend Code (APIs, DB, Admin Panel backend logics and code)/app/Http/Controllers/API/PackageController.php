<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Services\PackageService;
use Illuminate\Http\Request;

class PackageController extends Controller
{
    public function __construct(protected PackageService $packageService)
    {
        $this->packageService = $packageService;
    }

    public function buyPackage(Request $request)
    {
        return $this->packageService->buyPackage($request);
    }

    public function buyPackageWeb(Request $request)
    {
        return $this->packageService->buyPackageWeb($request);
    }

    public function packages(Request $request)
    {
        return $this->packageService->packages($request);
    }
    
    public function transactionHistory(Request $request)
    {
        return $this->packageService->transactionHistory($request);
    }

    public function totalCoins(Request $request)
    {
        return $this->packageService->totalCoins($request);
    }

    public function addCard(Request $request)
    {
        return $this->packageService->addCard($request);
    }

    public function deleteCard(Request $request)
    {
        return $this->packageService->deleteCard($request);
    }

    public function updateDefaultCard(Request $request)
    {
        return $this->packageService->updateDefaultCard($request);
    }

    public function listCards(Request $request)
    {
        return $this->packageService->listCards($request);
    }
}
