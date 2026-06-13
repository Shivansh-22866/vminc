flags=-O2 -Wall -std=c2x
ldflags=-lbu

.PHONY: all clean

all: clean vminc

vminc: vminc.o
	cc $(flags) $^ -o $@ $(ldflags)

vminc.o: vminc.c vminc.h
	cc $(flags) -c $<

clean:
	rm -f *.o vminc