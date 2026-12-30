include .env
export
export PROJECT_ROOT=$(CURDIR)
env-up:

	docker compose up -d todoapp-postgres

env-down:
	docker compose down todoapp-postgres
env-clean:
	@read -p "delete all enveronment data ?[y/n]:" ans;\
	if [ "$$ans" = "y" ];then\
		docker compose down todoapp-postgres && \
		rm -rf out/pgdata && \
		echo "ok down ";\
	else \
		echo " cancel";\
	fi 
migrate-create:
	@if [ -z "$(seq)" ]; then\
		echo "Add at the end seq argument.for example:make migrate-create seq=test1";\
		exit 1;\
	fi;\

	docker compose run --rm todoapp-migrate \
		create\
		-ext sql\
		-dir /migrations \
		-seq "$(seq)" 
