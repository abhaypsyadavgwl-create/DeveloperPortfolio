# Q1 – CO1: Linux Commands and System Profile

## Objective
Explore a Linux environment, run basic commands, and document system information.

## Commands to execute
Run these commands in a Linux terminal or WSL. Save screenshots of the actual terminal output in `../Screenshots/`.

```bash
pwd
whoami
date
uname -a
cat /etc/os-release
hostname
df -h
free -h
ls -la
```

## Save a system profile
From this folder, run:

```bash
bash commands.sh | tee system_profile.txt
```

## Evidence checklist
- [ ] Screenshot showing current user and working directory
- [ ] Screenshot showing Linux distribution and kernel
- [ ] Screenshot showing disk and memory information
- [ ] Add `system_profile.txt` generated on your own system

Command output depends on the Linux distribution and computer. Capture your own output rather than copying someone else's.
