<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;
use Spatie\Permission\Models\Permission;
use Spatie\Permission\Models\Role;

class UserSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $roles = [
            [
                'name'          => 'admin',
                'email'         => 'admin@gmail.com',
                'password'      => Hash::make('123456'),
                'phone'         => '123-4567-8900',
                'role'          => 'admin',
            ],
        ];

        foreach ($roles as $value) {

            $user = User::create([
                'name'        => $value['name'],
                'email'       => $value['email'],
                'password'    => $value['password'],
            ]);

            $role = Role::where(['name' => $value['role']])->first();
            $permissions = Permission::pluck('id', 'id')->all();
            $role->syncPermissions($permissions);
            $user->assignRole([$role->id]);
        }
    }
}
