%define exit_syscall 1
%define write_syscall 4
%define stdout 1

%define exit(returncode) exit returncode
%macro exit 1
	mov eax, exit_syscall
	mov ebx, %1
	int 80h
%endmacro

%define main() main
%macro main 0
	section .text
	global _start 
	_start:
%endmacro

%macro string 2+
	section .data
	%1:     db %2,0
	%1Len:  equ $-hello
	section .text
%endmacro

%define print(str) print str
%macro print 1
	mov eax, write_syscall
	mov ebx, stdout
	mov ecx, %1
	mov edx, %1Len
	int 80h
%endmacro
