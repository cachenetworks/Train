#include "raylib.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
static int ready, frame, drawing, mode, blocked, moved, highlighted, cleared;
static void check(int ok) { if(!ok) {fprintf(stderr,"room ABI/control assertion failed at frame %d\n",frame);exit(92);} }
void InitWindow(int width,int height,const char *title){check(!ready&&width==800&&height==450&&!strcmp(title,"Train GameKit 3D"));ready=1;}
void CloseWindow(void){check(ready&&!drawing&&!mode&&frame==45&&blocked&&moved&&highlighted&&cleared);ready=0;}
bool IsWindowReady(void){return ready!=0;}
bool WindowShouldClose(void){return frame>=45;}
void SetTargetFPS(int fps){check(ready&&fps==60);}
float GetFrameTime(void){return 0.1f;}
bool IsKeyDown(int key){
  if(key==KEY_W) return frame<20;
  if(key==KEY_D) return frame>=20&&frame<30;
  if(key==KEY_RIGHT) return frame>=30&&frame<36;
  return false;
}
void BeginDrawing(void){check(ready&&!drawing&&!mode);drawing=1;}
void EndDrawing(void){check(drawing&&!mode);drawing=0;frame++;}
void ClearBackground(Color c){check(drawing&&c.r==18&&c.g==26&&c.b==43&&c.a==255);}
void BeginMode3D(Camera3D c){
 check(drawing&&!mode&&fabsf(c.position.y-1.4f)<0.001f&&c.projection==CAMERA_PERSPECTIVE);
 check(fabsf(c.position.x)<7.5f&&fabsf(c.position.z)<7.5f);
 check(!(fabsf(c.position.x)<1.299f&&fabsf(c.position.z)<1.299f));
 if(frame<20&&c.position.z>=1.299f&&c.position.z<1.35f) blocked=1;
 if(c.position.x>2.8f) moved=1;
 mode=1;
}
void EndMode3D(void){check(drawing&&mode);mode=0;}
void DrawCube(Vector3 p,float w,float h,float l,Color c){
 check(mode&&w>0&&h>0&&l>0);
 if(p.x==3.0f&&p.z==-4.0f){
  if(c.r==78&&c.g==232&&c.b==164) highlighted=1;
  else if(highlighted) cleared=1;
 } else check(p.x==0&&p.y==1&&p.z==0);
}
void DrawCubeWires(Vector3 p,float w,float h,float l,Color c){check(mode&&w>0&&h>0&&l>0);(void)p;(void)c;}
void DrawGrid(int n,float s){check(mode&&n==16&&s==1.0f);}
void DrawText(const char *text,int x,int y,int size,Color c){check(drawing&&!mode&&text&&size>0&&c.a==255);(void)x;(void)y;}
