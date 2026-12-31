#include <cstdint>
#include <cstring>
#include <cstdio>
#include <unistd.h>
#include <sys/socket.h>
#include <netinet/in.h>
constexpr char request[]="GET /health HTTP/1.1\r\nHost: localhost\r\nConnection: close\r\n\r\n";
constexpr char okay[]="HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nContent-Length: 15\r\nConnection: close\r\n\r\n{\"status\":\"ok\"}";
constexpr char bad[]="HTTP/1.1 400 Bad Request\r\nContent-Length: 0\r\nConnection: close\r\n\r\n";
int main(){
 int srv=socket(AF_INET,SOCK_STREAM,0);
 sockaddr_in addr{};
 addr.sin_family=AF_INET;
 addr.sin_addr.s_addr=htonl(INADDR_LOOPBACK);
 socklen_t len=sizeof addr;
 if(srv<0||bind(srv,(sockaddr*)&addr,len)<0||listen(srv,128)<0||getsockname(srv,(sockaddr*)&addr,&len)<0)return 1;
 printf("%u\n",ntohs(addr.sin_port)); fflush(stdout);
 char buf[4096];
 while(true){int fd=accept(srv,nullptr,nullptr);if(fd<0)break; size_t have=0;bool complete=false;
   while(have<sizeof buf){
     auto got=recv(fd,buf+have,sizeof buf-have,0);if(got<=0)break;have+=(size_t)got;
     if(have>=4){complete=memcmp(buf+have-4,"\r\n\r\n",4)==0;if(complete)break;}
   }
   auto reply=bad;size_t size=sizeof bad-1;
   if(complete && have==sizeof request-1 && memcmp(buf,request,have)==0){reply=okay;size=sizeof okay-1;}
   size_t sent=0;while(sent<size){auto n=send(fd,reply+sent,size-sent,MSG_NOSIGNAL);if(n<=0)break;sent+=(size_t)n;}close(fd);
 }
 close(srv);
}
