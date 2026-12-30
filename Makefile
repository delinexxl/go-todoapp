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

