#include "raylib.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
static int ready, frame, drawing, mode;
static void check(int ok) { if(!ok) { fputs("raylib ABI/sequence assertion failed\n",stderr); exit(91); } }
void InitWindow(int width,int height,const char *title) {check(!ready&&width==320&&height==240&&!strcmp(title,"Train GameKit window smoke"));ready=1;}
void CloseWindow(void) {check(ready&&!drawing&&!mode&&frame==3);ready=0;}
bool IsWindowReady(void){return ready!=0;}
bool WindowShouldClose(void){return frame>=3;}
void SetTargetFPS(int fps){check(ready&&fps==30);}
float GetFrameTime(void){return 1.0f/30.0f;}
bool IsKeyDown(int key){(void)key;return false;}
void BeginDrawing(void){check(ready&&!drawing&&!mode);drawing=1;}
void EndDrawing(void){check(ready&&drawing&&!mode);drawing=0;frame++;}
void ClearBackground(Color c){check(ready&&drawing&&c.r==20&&c.g==25&&c.b==40&&c.a==255);}
void BeginMode3D(Camera3D c){check(drawing&&!mode&&c.position.x==3&&c.position.y==3&&c.position.z==4&&c.target.x==0&&c.target.y==0&&c.target.z==0&&c.up.x==0&&c.up.y==1&&c.up.z==0&&c.fovy==60&&c.projection==CAMERA_PERSPECTIVE);mode=1;}
void EndMode3D(void){check(drawing&&mode);mode=0;}
void DrawCube(Vector3 p,float w,float h,float l,Color c){check(mode&&p.x==0&&p.y==0&&p.z==0&&w==1&&h==1&&l==1&&c.r==60&&c.g==140&&c.b==230&&c.a==255);}
void DrawCubeWires(Vector3 p,float w,float h,float l,Color c){(void)p;(void)w;(void)h;(void)l;(void)c;}
void DrawGrid(int n,float s){(void)n;(void)s;}
void DrawText(const char *text,int x,int y,int size,Color c){check(drawing&&!mode&&!strcmp(text,"Train 3D")&&x==10&&y==10&&size==20&&c.r==255&&c.g==255&&c.b==255&&c.a==255);}
