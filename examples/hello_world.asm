%include "../lib/pluto-x86_64.asm"

main()
	string hello, 'Hello world!', 10
	print(hello)
	exit(0)
