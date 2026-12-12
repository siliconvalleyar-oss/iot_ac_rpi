CC = g++
CFLAGS = -std=c++17 -Wall
TARGET = midea_ac
SRC = midea_ac.cpp

all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) -o $(TARGET) $(SRC)

clean:
	rm -f $(TARGET)

run: $(TARGET)
	./$(TARGET) $(ARGS)