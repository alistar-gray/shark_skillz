<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Str;

class MakeService extends Command
{
    protected $signature = 'make:service {name}';
    protected $description = 'Create a new service and class';

    public function handle()
    {
        $name = $this->argument('name');
        $folderPath = app_path("Services");
        $className = Str::studly($name) . 'Service';
        $filePath = "{$folderPath}/{$className}.php";

        $this->makeDirectory($folderPath);

        $content = $this->replaceStub($className);

        file_put_contents($filePath, $content);

        $this->info("Service class {$className} created successfully in {$folderPath}!");
    }

    protected function makeDirectory($path)
    {
        if (!file_exists($path)) {
            mkdir($path, 0755, true);
        }
    }

    protected function replaceStub($className)
    {
        $stub = file_get_contents(__DIR__ . '/stubs/service.stub');
        return str_replace('{{class}}', $className, $stub);
    }
}