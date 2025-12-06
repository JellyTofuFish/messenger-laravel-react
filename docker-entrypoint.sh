#!/bin/bash

php artisan key:generate

php artisan migrate:fresh --seed

npm run dev -- --host 0.0.0.0 --port 5173 &
php artisan serve --host=0.0.0.0 --port=8000
