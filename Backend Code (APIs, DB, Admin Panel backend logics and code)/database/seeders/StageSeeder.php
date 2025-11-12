<?php

namespace Database\Seeders;

use App\Models\Stage;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class StageSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $stages = [

            // Ocean 1
            [
                "name" => "Stage 1",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 1,
                "time"     => "15",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 2",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "time"     => "20",
                "ocean_id" => 1,
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 3",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 1,
                "time"     => "25",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 4",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 1,
                "time"     => "30",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 5",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 1,
                "time"     => "60",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 6",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 1,
                "time"     => "10",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 7",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 1,
                "time"     => "25",
                "ocean_type" => 'App\Models\Ocean',
            ],


            // Ocean 2
            [
                "name" => "Stage 1",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 2,
                "time"     => "30",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 2",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 2,
                "time"     => "60",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 3",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 2,
                "time"     => "40",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 4",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 2,
                "time"     => "30",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 5",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 2,
                "time"     => "20",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 6",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 2,
                "time"     => "20",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 7",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 2,
                "time"     => "50",
                "ocean_type" => 'App\Models\Ocean',
            ],



            // Ocean 3
            [
                "name" => "Stage 1",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 3,
                "time"     => "30",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 2",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 3,
                "time"     => "60",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 3",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 3,
                "time"     => "40",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 4",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 3,
                "time"     => "30",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 5",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 3,
                "time"     => "20",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 6",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 3,
                "time"     => "20",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 7",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 3,
                "time"     => "50",
                "ocean_type" => 'App\Models\Ocean',
            ],


            // Ocean 4
            [
                "name" => "Stage 1",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 4,
                "time"     => "30",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 2",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 4,
                "time"     => "60",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 3",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 4,
                "time"     => "40",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 4",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 4,
                "time"     => "30",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 5",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 4,
                "time"     => "20",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 6",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 4,
                "time"     => "20",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 7",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 4,
                "time"     => "50",
                "ocean_type" => 'App\Models\Ocean',
            ],


            // Ocean 5
            [
                "name" => "Stage 1",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 5,
                "time"     => "30",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 2",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 5,
                "time"     => "60",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 3",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 5,
                "time"     => "40",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 4",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 5,
                "time"     => "30",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 5",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 5,
                "time"     => "20",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 6",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 5,
                "time"     => "20",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 7",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 5,
                "time"     => "50",
                "ocean_type" => 'App\Models\Ocean',
            ],



            // Ocean 6
            [
                "name" => "Stage 1",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 6,
                "time"     => "30",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 2",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 6,
                "time"     => "60",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 3",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 6,
                "time"     => "40",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 4",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 6,
                "time"     => "30",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 5",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 6,
                "time"     => "20",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 6",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 6,
                "time"     => "20",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 7",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 6,
                "time"     => "50",
                "ocean_type" => 'App\Models\Ocean',
            ],



            // Ocean 7
            [
                "name" => "Stage 1",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 7,
                "time"     => "30",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 2",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 7,
                "time"     => "60",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 3",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 7,
                "time"     => "40",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 4",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 7,
                "time"     => "30",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 5",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 7,
                "time"     => "20",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 6",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 7,
                "time"     => "20",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 7",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 7,
                "time"     => "50",
                "ocean_type" => 'App\Models\Ocean',
            ],



            // Ocean 8
            [
                "name" => "Stage 1",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 8,
                "time"     => "30",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 2",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 8,
                "time"     => "60",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 3",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 8,
                "time"     => "40",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 4",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 8,
                "time"     => "30",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 5",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 8,
                "time"     => "20",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 6",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 8,
                "time"     => "20",
                "ocean_type" => 'App\Models\Ocean',
            ],
            [
                "name" => "Stage 7",
                "coin_cost" => 10.00,
                "description" => "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                "ocean_id" => 8,
                "time"     => "50",
                "ocean_type" => 'App\Models\Ocean',
            ],
        ];

        collect($stages)->map(function ($item) {
            return Stage::create($item);
        });
    }
}
