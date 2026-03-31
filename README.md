# project-nullify

Custom Linux distribution built from LFS 12.4 with XFCE.

---

## Goal

Build a reproducible Linux system from source and turn it into a bootable desktop OS.

---

## Environment

- Windows 11
- WSL2 (Fedora)
- VMware Workstation

WSL2 handles scripting and preparation  
VMware handles full build and boot testing  

---

## Structure
project-nullify/
├── scripts/
├── configs/
├── sources/
├── logs/
├── build/


---

## Workflow

1. prepare host environment  
2. create project structure  
3. define build environment  
4. fetch LFS sources  
5. build temporary toolchain  
6. build base system (chroot)  
7. compile kernel and install bootloader  
8. add XFCE desktop (BLFS)  
9. package system into ISO  


