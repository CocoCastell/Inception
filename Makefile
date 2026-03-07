.PHONY: all down re

COMPOSE_FILE=./srcs/docker-compose.yml

all:
	mkdir -p ../data
	mkdir -p ../data/wordpress
	mkdir -p ../data/mariadb
	docker compose -f $(COMPOSE_FILE) build
	docker compose -f $(COMPOSE_FILE) up -d

clean:
	docker compose -f $(COMPOSE_FILE) down 

fclean: clean

re: clean all
