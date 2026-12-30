BINARY := mycontainer
VM_HOST := 10.10.60.111
VM_USER ?= ubuntu
VM_DIR := ~/container-from-scratch

.PHONY: build build-linux deploy clean

# 현재 OS(macOS)용 빌드
build:
	go build -o $(BINARY) .

# Proxmox VM (Linux amd64)용 정적 크로스컴파일
build-linux:
	CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o bin/$(BINARY)-linux-amd64 .

# 빌드 후 VM으로 바이너리 전송 (예: make deploy VM_USER=ubuntu)
deploy: build-linux
	ssh $(VM_USER)@$(VM_HOST) "mkdir -p $(VM_DIR)"
	scp bin/$(BINARY)-linux-amd64 $(VM_USER)@$(VM_HOST):$(VM_DIR)/$(BINARY)

clean:
	rm -rf $(BINARY) bin/
