<?php

namespace Database\Seeders;

use App\Models\Package;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class PackageSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {

        $packages = [
            [
                'amount' => 0.99,
                'coins' => 50,
                'description' => 'Package 1',
                'image' => 'images/coin-image.png',
            ],
            [
                'amount' => 2.99,
                'coins' => 200,
                'description' => 'Package 2',
                'image' => 'images/coin-image.png',
            ],
            [
                'amount' => 5.99,
                'coins' => 500,
                'description' => 'Package 3',
                'image' => 'images/coin-image.png',
            ],
            [
                'amount' => 9.99,
                'coins' => 1000,
                'description' => 'Package 4',
                'image' => 'images/coin-image.png',
            ],
        ];

        foreach ($packages as $package) {
            Package::create($package);
        }
    }
}
