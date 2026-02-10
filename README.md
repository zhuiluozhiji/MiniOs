
# MiniOS: A RISC-V 64-bit Operating System Kernel

## 📖 Overview

**MiniOS** is a lightweight, Unix-like operating system kernel built from scratch, targeting the **RISC-V 64** architecture.

This project was initiated to gain a deep understanding of low-level system programming and kernel internals. It implements essential OS subsystems including a preemptive scheduler, virtual memory management based on SV39 paging, a VFS-like file system, and multi-core (SMP) support. It runs on the QEMU emulator and aims to be compliant with standard RISC-V SBI (Supervisor Binary Interface).

## ✨ Key Features

### 1. Bootstrapping & Hardware Abstraction

* **OpenSBI Integration:** Boots from Machine Mode (M-Mode) and switches to Supervisor Mode (S-Mode) for kernel execution.
* **Trap Handling:** precise interrupt and exception handling mechanism (Timer interrupts, Software interrupts).
* **UART Driver:** Basic serial communication for kernel logging and console output.

### 2. Memory Management

* **Virtual Memory:** Implementation of **Sv39** multi-level page table mechanism.
* **Address Space Isolation:** Strict separation between Kernel space and User space.
* **Frame Allocator:** Bitmap/Stack-based physical memory allocation.
* **Advanced Features:** Implemented **Copy-On-Write (COW)** and lazy allocation for optimized memory usage.

### 3. Process & Scheduling

* **Threading Model:** Support for both kernel-level threads and user-level processes.
* **Scheduling:** Priority-based **Preemptive Scheduling** (Round-Robin) with context switching.
* **Process Lifecycle:** Full support for `fork`, `exec`, `wait`, and `exit` system calls.
* **ELF Parser:** Native support for loading and executing ELF64 binaries.

### 4. File System & Storage

* **Device Driver:** **VirtIO** Block Device driver implementation for disk I/O.
* **File System:** A custom inode-based file system supporting:
* File creation/deletion (`open`, `unlink`).
* Read/Write operations.
* Directory traversal and management.



### 5. Concurrency & SMP

* **Multi-Core Support:** Booting and managing multiple HARTs (Hardware Threads).
* **Synchronization:** Fine-grained locking mechanisms (Spinlocks, Mutexes) to ensure data consistency in concurrent environments.

## 🚧 Development Roadmap

This project is evolved through several iterative stages. Current status:

* [x] **Kernel Bootstrap:** Context saving/restoring and timer interrupt setup.
* [x] **Task Management:** Preemptive scheduler and Task Control Block (TCB) design.
* [x] **Memory Subsystem:** MMU enabling and physical/virtual memory mapping.
* [x] **User Space Support:** Privilege switching (S-Mode <-> U-Mode) and System Call interface.
* [x] **Process Management:** Implementation of `fork`/`exec` and Page Fault handling.
* [x] **Persistence:** Disk driver and File System implementation.
* [x] **Parallelism:** Symmetric Multi-Processing (SMP) and scheduling optimization.

## 🛠️ Build & Run

### Prerequisites

To build MiniOS, you need the RISC-V GNU Toolchain and QEMU installed.

* `qemu-system-riscv64`
* `riscv64-unknown-elf-gcc` / `gdb`
* `make` (or `cmake`/`cargo` depending on your setup)

### Quick Start

1. **Clone the repository:**
```bash
git clone git@github.com:zhuiluozhiji/MiniOs.git
cd MiniOs

```


2. **Build and run in QEMU:**
```bash
make run

```


3. **Debug mode (GDB):**
```bash
make debug

```



## 📚 References

The development of this kernel was inspired by several open-source projects and documentation:

* *The RISC-V Reader: An Open Architecture Atlas*
* *rCore-Tutorial / xv6-riscv*
* *RISC-V Privileged Architecture Specification*

