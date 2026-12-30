# container-from-scratch

Go로 리눅스 컨테이너 런타임을 `step-01`부터 `step-08`까지 직접 구현하며, Go 문법과 리눅스 커널 syscall(Namespaces, Rootfs, Mount propagation, Cgroups v2, OverlayFS, Virtual Networking)을 실험으로 익히는 프로젝트입니다.

## 개발 및 실행 환경

- **개발(빌드)**: macOS (`darwin/arm64`, Go 1.27) → `GOOS=linux GOARCH=amd64` 정적 크로스컴파일
- **실행(실험)**: Proxmox Linux VM (`10.10.60.111`, `x86_64`)

## 전체 로드맵

| Step | Git 태그 | 핵심 주제 | 주요 커널 기능 / Syscall |
| :--- | :--- | :--- | :--- |
| Step 01 | `step-01-basic-exec` | 기본 프로세스 실행기 | `fork`/`clone`, `execve`, fd 0/1/2 상속 |
| Step 02 | `step-02-uts-namespace` | UTS Namespace (호스트명 격리) | `CLONE_NEWUTS`, `/proc/self/exe`, `sethostname` |
| Step 03 | `step-03-pid-namespace` | PID Namespace (프로세스 ID 격리) | `CLONE_NEWPID`, PID 1과 `/proc` 미격리 확인 |
| Step 04 | `step-04-rootfs-chroot` | Rootfs 격리 (Alpine minirootfs) | `chroot`, `chdir("/")` |
| Step 05 | `step-05-mount-namespace` | Mount Namespace & `/proc` 마운트 | `CLONE_NEWNS`, `MS_PRIVATE`, `mount`/`umount` |
| Step 06 | `step-06-cgroups-v2` | Cgroups v2 자원 제한 | `/sys/fs/cgroup`, `pids.max`, `memory.max` |
| Step 07 | `step-07-overlayfs` | OverlayFS 이미지 레이어 (CoW) | `mount("overlay", ...)`, `lowerdir`/`upperdir` |
| Step 08 | `step-08-network-namespace` | Network Namespace & `veth` 통신 | `CLONE_NEWNET`, `veth` pair, IP 라우팅 |

---

## 빌드 및 배포

```bash
# 1. macOS에서 Linux amd64 정적 바이너리 크로스컴파일
make build-linux

# 2. Proxmox VM(10.10.60.111)으로 전송 (VM_USER는 환경에 맞게 지정)
make deploy VM_USER=<계정명>
```

---

## 단계별 기록

*(각 단계 실험을 VM에서 실행한 뒤 배운 내용·실행 방법·옵션 실험 결과를 기록하고 Git 태그를 붙입니다.)*
