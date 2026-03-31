# Bedrock Docker setup

1. Copy `.env.example` to `.env`.
2. First run `docker compose build`
3. Then `docker compose up -d`
4. Start containers: `docker compose up -d`.
6. Copy .env to /app file .env
5. Composer & Bedrock: `docker compose run --rm -w /var/www/html wordpress composer create-project roots/bedrock app`
6. WP via WP-CLI: `docker compose run --rm wpcli wp core install --path=/var/www/html/app/web/wp --url="http://localhost:8000" --title="My WordPress" --admin_user=admin --admin_password=secret --admin_email=you@example.com`
7. Backup for db dump `docker compose run --rm wpcli wp db export --path=/var/www/html/app/web/wp backup.sql` (it will create backup.sql file)
8. Change strict paths in backup to prod address: `docker compose run --rm wpcli wp search-replace 'http://localhost:8000' 'https://my-website.pl' --path=/var/www/html/app/web/wp --export=backup_prod.sql` (it wwill create backup_prod.sql file with new paths) & push changes on github

# First server db deploy

1. git push (lokalnie)
2. git pull (na serwerze)
3. composer install --no-dev (na serwerze) ← tylko kod
4. Utwórz .env na serwerze ← tylko raz, ręcznie
5. Utwórz bazę danych na serwerze ← tylko raz, ręcznie
6. wp db import backup_prod.sql ← treści
Przy każdym kolejnym deployu robisz tylko kroki 1-3, a jeśli były zmiany w treściach to też krok 6.