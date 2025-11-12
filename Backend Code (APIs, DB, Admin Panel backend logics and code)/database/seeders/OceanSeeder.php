<?php

namespace Database\Seeders;

use App\Models\Ocean;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class OceanSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $oceans = [
            [
                "name" => "AI Skillz",
                "image" => "icons/ai.png",
            ],
            [
                "name" => "Stocks & Trading Skillz",
                "image" => "icons/stock.png",
            ],
            [
                "name" => "Money & Finance Skillz",
                "image" => "icons/finance.png",
            ],
            [
                "name" => "Life Skillz",
                "image" => "icons/life.png",
            ],
            [
                "name" => "Business & Money Skillz",
                "image" => "icons/coin.png",
            ],
            [
                "name" => "Business Skillz",
                "image" => "icons/peoples.png",
            ],
            [
                "name" => "Crypto & NFT Skillz",
                "image" => "icons/nft.png",
            ],
            [
                "name" => "Bitcoin Skillz",
                "image" => "icons/bitcoin.png",
            ],
        ];

        collect($oceans)->map(function ($item) {
            return Ocean::create($item);
        });
    }
}
