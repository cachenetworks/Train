const std = @import("std");
extern "c" fn socket(c_int,c_int,c_int) c_int;
extern "c" fn bind(c_int,*const anyopaque,u32) c_int;
extern "c" fn listen(c_int,c_int) c_int;
extern "c" fn getsockname(c_int,*anyopaque,*u32) c_int;
extern "c" fn accept(c_int,?*anyopaque,?*u32) c_int;
extern "c" fn recv(c_int,[*]u8,usize,c_int) isize;
extern "c" fn send(c_int,[*]const u8,usize,c_int) isize;
extern "c" fn close(c_int) c_int;
extern "c" fn printf([*:0]const u8,...) c_int;
extern "c" fn fflush(?*anyopaque) c_int;
const request = "GET /health HTTP/1.1\r\nHost: localhost\r\nConnection: close\r\n\r\n";
const okay = "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nContent-Length: 15\r\nConnection: close\r\n\r\n{\"status\":\"ok\"}";
const bad = "HTTP/1.1 400 Bad Request\r\nContent-Length: 0\r\nConnection: close\r\n\r\n";
pub fn main() !void {
    const srv=socket(2,1,0);
    if(srv<0) return error.Socket;
    defer _=close(srv);
    var addr:[16]u8=.{2,0,0,0,127,0,0,1,0,0,0,0,0,0,0,0};
    var len:u32=16;
    if(bind(srv,&addr,len)!=0) return error.Bind;
    if(listen(srv,128)!=0) return error.Listen;
    if(getsockname(srv,&addr,&len)!=0) return error.GetSockName;
    const port:c_uint=@as(c_uint,addr[2])*256+@as(c_uint,addr[3]);
    _=printf("%u\n",port); _=fflush(null);
    var buf:[4096]u8=undefined;
    while(true){
        const fd=accept(srv,null,null);
        if(fd<0) break;
        defer _=close(fd);
        var have:usize=0;
        var complete=false;
        while(have<buf.len){
            const got=recv(fd,buf[have..].ptr,buf.len-have,0);
            if(got<=0)break;
            have+=@intCast(got);
            if(have>=4){complete=std.mem.eql(u8,buf[have-4..have],"\r\n\r\n");if(complete)break;}
        }
        const reply:[]const u8=if(complete and std.mem.eql(u8,buf[0..have],request)) okay else bad;
        var sent:usize=0;
        while(sent<reply.len){
            const n=send(fd,reply[sent..].ptr,reply.len-sent,16384);
            if(n<=0)break;
            sent+=@intCast(n);
        }
    }
}
