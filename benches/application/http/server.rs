use std::{net::{TcpListener,TcpStream}, io::{Read,Write}};
const REQUEST:&[u8]=b"GET /health HTTP/1.1\r\nHost: localhost\r\nConnection: close\r\n\r\n";
const OKAY:&[u8]=b"HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nContent-Length: 15\r\nConnection: close\r\n\r\n{\"status\":\"ok\"}";
const BAD:&[u8]=b"HTTP/1.1 400 Bad Request\r\nContent-Length: 0\r\nConnection: close\r\n\r\n";
fn handle(mut stream:TcpStream,buf:&mut [u8;4096]){
 let mut have=0;let mut complete=false;
 while have<buf.len(){
    match stream.read(&mut buf[have..]){Ok(n) if n>0=>have+=n,_=>break}
    if have>=4{complete=&buf[have-4..have]==b"\r\n\r\n";if complete{break}}
 }
 let reply=if complete && &buf[..have]==REQUEST{OKAY}else{BAD};
 let _=stream.write_all(reply);
}
fn main(){
 let srv=TcpListener::bind("127.0.0.1:0").unwrap();
 println!("{}",srv.local_addr().unwrap().port());std::io::stdout().flush().unwrap();
 let mut buf=[0;4096];for s in srv.incoming(){match s{Ok(s)=>handle(s,&mut buf),Err(_)=>break}}
}
