build:
	zig cc -std=c23 -o./main ./src/main.c
	
run:
	$(MAKE) build
	./main

run-test:
	zig cc -std=c23 -o./main_test ./src/main.test.c && ./main_test