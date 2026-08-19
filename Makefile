CXX=/usr/bin/g++
ROOT_VALUE=S10history
LDFLAGS=-lrlog
CPPFLAGS=-Irlog  -O2 -g


%.o : %.cpp
	$(CC) -c $(CFLAGS) $(CPPFLAGS) $< -o $@

OBJS=S10history.o RscpReader.o RscpProtocol.o AES.o SocketConnection.o 
all: $(ROOT_VALUE)

$(ROOT_VALUE): $(OBJS)
	g++ $(LDFLAGS) -o $@ $(OBJS) -lrlog


clean:
	-rm $(ROOT_VALUE) $(OBJS)
