# ASM HTTP Server (x86-64, Linux)

This is a minimal **production-style HTTP server** written in pure
x86-64 assembly using Linux syscalls.  
It uses **epoll**, **non-blocking sockets**, and **signalfd** for graceful shutdown.

## Build

```bash
make
