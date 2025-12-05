CC=gcc
CFLAGS=-Wall -Werror -Wextra -Iinclude

vpath %.c src/
vpath %.c tests/
vpath %.h include/

#shortcuts
all: game board_test board.o board_print.o commands.o

beginner: game  
	./game beginner
intermediate: game  
	./game intermediate
expert: game  
	./game expert
run: game
	./game beginner

tests: board_test
	./board_test

clean : 
	rm *.o board_test game
#object files: 
	#src
board.o: board.h
board_print.o: board_print.h board.h
commands.o: commands.h board.h
game.o: board.h commands.h board_print.h
board_test.o: board.h commands.h board_print.h

game: game.o board.o board_print.o commands.o
board_test: board_test.o board.o board_print.o commands.o

