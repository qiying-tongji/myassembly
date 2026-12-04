实验八：工资计算（MASM 5.0 / 8086）

文件：
  MAIN.ASM    原始数据、TABLE 段、主程序
  CALC.ASM    将 DATA 数据复制到 TABLE，并计算人均收入
  PRINT.ASM   将 TABLE 中的数据按十进制打印
  COMMON.INC  公共字符串输出宏

目录中四个文件必须放在同一文件夹。

编译（DOSBox 中切换到本目录）：
  MASM MAIN.ASM;
  MASM CALC.ASM;
  MASM PRINT.ASM;
  LINK MAIN.OBJ+CALC.OBJ+PRINT.OBJ,MAIN.EXE,MAIN.MAP;

运行：
  MAIN.EXE

TABLE 每条记录为 16 字节：
  +0..+3   年份（4 个 ASCII 字节）
  +4       空格
  +5..+8   收入（DWORD 二进制）
  +9       空格
  +10..+11 雇员人数（WORD 二进制）
  +12      空格
  +13..+14 人均收入（WORD 二进制，整数商）
  +15      空格

人均收入使用 32 位被除数 DX:AX 除以 16 位雇员人数。
DIV 的商为 AX，余数为 DX。程序检查除数为零及 16 位商溢出；
题目给定的 21 组数据均不会触发这两个异常。

注意：
  本工程按 MASM 5.0 / 8086 语法编写，仍需在你的 DOSBox
  环境中实际汇编、链接和运行验证。若工具链报告语法或链接错误，
  请把完整错误信息发回，按你的 MASM 版本修正。
