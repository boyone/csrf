build:
	cd laravel_csrf && docker build -t laravel_csrf .

remove:
	docker rmi laravel_csrf

start_container:
	docker run -d \
		--name laravel_csrf \
		-p 8000:8000 \
		laravel_csrf

list_api:
	docker exec laravel_csrf php artisan route:list

sh_container:
	docker exec -it laravel_csrf bash

stop_container:
	docker stop laravel_csrf
	docker rm laravel_csrf

start_compose:
	docker compose up -d

stop_compose:
	docker compose down

run_newman:
	newman run postman/laravel_sanctum.postman_collection.json

run_jmeter:
	jmeter -DCookieManager.save.cookies=true -n -t ./jmeter/Helloworld.jmx -l results.jtl -e -o report -f