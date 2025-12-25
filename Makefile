CXX = g++
CXXFLAGS = -std=c++17 -Wall -Iinc

TARGET = my_calculator
LIB = libcalculator.a

.PHONY: all clean

all: $(TARGET)

$(TARGET): main.o $(LIB)
	$(CXX) $(CXXFLAGS) main.o -L. -lcalculator -o $(TARGET)

$(LIB): calculator.o
	ar rcs $(LIB) calculator.o

main.o: src/main.cpp inc/calculator.h
	$(CXX) $(CXXFLAGS) -c src/main.cpp

calculator.o: src/calculator.cpp inc/calculator.h
	$(CXX) $(CXXFLAGS) -c src/calculator.cpp

clean:
	rm -f *.o $(TARGET) $(LIB)
