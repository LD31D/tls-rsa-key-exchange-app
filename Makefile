IMAGE_NAME := tls-research-site
CONTAINER_NAME := tls-research-site

CERT_DIR := certs
CERT_FILE := $(CERT_DIR)/cert.pem
KEY_FILE := $(CERT_DIR)/key.pem

.PHONY: trust mkcert build run up logs stop restart clean

mkcert-check:
	@command -v docker >/dev/null || (echo "Docker is not installed"; exit 1)

trust: mkcert-check
	mkcert -install

mkcert: mkcert-check
	@mkdir -p $(CERT_DIR)
	mkcert -cert-file $(CERT_FILE) -key-file $(KEY_FILE) localhost 127.0.0.1 ::1

build:
	docker build -t $(IMAGE_NAME) .

run:
	-docker rm -f $(CONTAINER_NAME)
	docker run -d \
		--name $(CONTAINER_NAME) \
		-p 80:80 \
		-p 443:443 \
		$(IMAGE_NAME)

up: mkcert build run

logs:
	docker logs -f $(CONTAINER_NAME)

stop:
	-docker rm -f $(CONTAINER_NAME)

restart: stop run

clean: stop
	-docker rmi $(IMAGE_NAME)