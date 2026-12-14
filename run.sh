#!/bin/sh

# Run scheduler
while [ true ]
do
  php /app/artisan schedule:run --verbose --no-interaction
  sleep 60
done