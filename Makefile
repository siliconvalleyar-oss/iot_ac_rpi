CXX = g++
CXXFLAGS = -std=c++17 -Wall -Iinclude
OBJDIR = obj
BINDIR = bin
TARGET = midea_ac

SRCS = src/midea_ac.cpp
OBJS = $(OBJDIR)/midea_ac.o

all: $(BINDIR)/$(TARGET)

$(OBJDIR)/%.o: src/%.cpp | $(OBJDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(OBJDIR):
	mkdir -p $(OBJDIR)

$(BINDIR)/$(TARGET): $(OBJS) | $(BINDIR)
	$(CXX) $(CXXFLAGS) -o $@ $^

$(BINDIR):
	mkdir -p $(BINDIR)

clean:
	rm -rf $(OBJDIR) $(BINDIR)

run: $(BINDIR)/$(TARGET)
	$(BINDIR)/$(TARGET) $(ARGS)

.PHONY: all clean run