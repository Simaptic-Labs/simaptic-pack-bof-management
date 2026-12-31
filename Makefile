# Build all community BOFs for bof-management.
# Requires: x86_64-w64-mingw32-gcc, i686-w64-mingw32-gcc (MinGW-w64)
#
# Upstreams:
#   ClipboardWindow              — https://github.com/BronzeTicket/ClipboardWindow-Inject
#   injectAmsiBypass             — https://github.com/sliverarmory/injectAmsiBypass
#   injectEtwBypass              — https://github.com/sliverarmory/injectEtwBypass
#   patchit                      — https://github.com/sliverarmory/BOF-patchit
#   etw_patching                 — https://github.com/ajpc500/BOFs  (ETW)
#   static_syscalls_apc_spawn    — https://github.com/ajpc500/BOFs  (StaticSyscallsAPCSpawn)
#   static_syscalls_inject       — https://github.com/ajpc500/BOFs  (StaticSyscallsInject)
#   syscalls_shellcode_injection — https://github.com/ajpc500/BOFs  (SyscallsInject)
#   spawn                        — https://github.com/boku7/HOLLOW
#   SpawnProcess                 — https://github.com/NVISOsecurity/CobaltWhispers
#   unhook                       — https://github.com/rsmudge/unhook-bof
#
# Each tool has its own upstream conventions; per-tool targets reproduce them.

CC_x64 := x86_64-w64-mingw32-gcc
CC_x86 := i686-w64-mingw32-gcc
OUTBASE := pack/module_source/bof

.PHONY: all clean

all: clipboard_window injectAmsiBypass injectEtwBypass patchit \
     etw_patching static_syscalls_apc_spawn static_syscalls_inject \
     syscalls_shellcode_injection spawn spawn_with SpawnProcess unhook
	@echo "Done. All management BOFs built."

# --- BronzeTicket/ClipboardWindow-Inject (2 modules share one .o) ---
clipboard_window:
	@echo "Building ClipboardWindow-Inject"
	@mkdir -p $(OUTBASE)/ClipboardWindow
	$(CC_x64) -o $(OUTBASE)/ClipboardWindow/ClipboardWindow-Inject.x64.o \
		-c src/ClipboardWindow/ClipboardWindow-Inject.c

# --- sliverarmory/injectAmsiBypass ---
injectAmsiBypass:
	@echo "Building injectAmsiBypass"
	@mkdir -p $(OUTBASE)/injectAmsiBypass
	$(CC_x64) -o $(OUTBASE)/injectAmsiBypass/inject-amsiBypass.x64.o \
		-c src/injectAmsiBypass/inject-amsiBypass.c

# --- sliverarmory/injectEtwBypass ---
injectEtwBypass:
	@echo "Building injectEtwBypass"
	@mkdir -p $(OUTBASE)/injectEtwBypass
	$(CC_x64) -m64 -mwindows -c src/injectEtwBypass/injectEtwBypass.c \
		-o $(OUTBASE)/injectEtwBypass/injectEtwBypass.x64.o \
		-masm=intel -Wall -fno-asynchronous-unwind-tables -nostdlib -fno-ident

# --- sliverarmory/BOF-patchit ---
patchit:
	@echo "Building patchit"
	@mkdir -p $(OUTBASE)/patchit
	$(CC_x64) -o $(OUTBASE)/patchit/patchit.x64.o \
		-c src/patchit/patchit.c -masm=intel

# --- ajpc500/BOFs ETW (etw_patching) ---
etw_patching:
	@echo "Building etw_patching"
	@mkdir -p $(OUTBASE)/management/etw_patching
	$(CC_x64) -o $(OUTBASE)/management/etw_patching/etw_patching.x64.o \
		-c src/etw_patching/etw.c
	$(CC_x86) -o $(OUTBASE)/management/etw_patching/etw_patching.x86.o \
		-c src/etw_patching/etw.c

# --- ajpc500/BOFs StaticSyscallsAPCSpawn ---
static_syscalls_apc_spawn:
	@echo "Building static_syscalls_apc_spawn"
	@mkdir -p $(OUTBASE)/management/static_syscalls_apc_spawn
	$(CC_x64) -o $(OUTBASE)/management/static_syscalls_apc_spawn/syscallsapcspawn.x64.o \
		-c src/static_syscalls_apc_spawn/entry.c -masm=intel

# --- ajpc500/BOFs StaticSyscallsInject ---
static_syscalls_inject:
	@echo "Building static_syscalls_inject"
	@mkdir -p $(OUTBASE)/management/static_syscalls_inject
	$(CC_x64) -o $(OUTBASE)/management/static_syscalls_inject/syscallsinject.x64.o \
		-c src/static_syscalls_inject/entry.c -masm=intel

# --- ajpc500/BOFs SyscallsInject (syscalls_shellcode_injection) ---
syscalls_shellcode_injection:
	@echo "Building syscalls_shellcode_injection"
	@mkdir -p $(OUTBASE)/management/syscalls_shellcode_injection
	$(CC_x64) -o $(OUTBASE)/management/syscalls_shellcode_injection/syscallsinject.x64.o \
		-c src/syscalls_shellcode_injection/entry.c

# --- boku7/HOLLOW (spawn) ---
spawn:
	@echo "Building spawn (HOLLOW)"
	@mkdir -p $(OUTBASE)/spawn
	$(CC_x64) -o $(OUTBASE)/spawn/hollow.x64.o \
		-c src/spawn/hollow.x64.c

# --- NVISOsecurity/CobaltWhispers SpawnProcess ---
SpawnProcess:
	@echo "Building SpawnProcess (CobaltWhispers)"
	@mkdir -p $(OUTBASE)/cobaltwhispers
	$(CC_x64) -o $(OUTBASE)/cobaltwhispers/SpawnProcess.o \
		-c src/SpawnProcess/SpawnProcess.c -masm=intel

# --- rsmudge/unhook-bof ---
unhook:
	@echo "Building unhook"
	@mkdir -p $(OUTBASE)/unhook
	$(CC_x64) -o $(OUTBASE)/unhook/unhook.x64.o \
		-I src/unhook -Os -c src/unhook/unhook.c
	$(CC_x86) -o $(OUTBASE)/unhook/unhook.x86.o \
		-I src/unhook -Os -c src/unhook/unhook.c

# --- rasta-mouse/SpawnWith (token-based spawn + EarlyBird APC injection) ---
spawn_with:
	@echo "Building spawn_with"
	@mkdir -p $(OUTBASE)/spawn_with
	$(CC_x64) -o $(OUTBASE)/spawn_with/spawn_with.x64.o \
		-c src/spawn_with/spawn_with.c

clean:
	find $(OUTBASE) -name '*.o' -delete
	@echo "Cleaned."

list:
	@for d in src/*/; do echo $$(basename $$d); done
