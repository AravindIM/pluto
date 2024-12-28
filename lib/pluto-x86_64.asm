%define exit_syscall 1

%define exit(returncode) exit returncode
%macro exit 1
	mov eax, exit_syscall
	mov ebx, %1
	int 80h
%endmacro

%define main() main
%macro main 0
	global _start 
	_start:
%endmacro

%macro string 2
	%1:     db %2,0
	%1Len:  equ $-hello
%endmacro
