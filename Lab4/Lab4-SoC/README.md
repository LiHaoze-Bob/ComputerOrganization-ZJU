# Lab4 单周期 CPU

虚拟机中的目录为 `~/CO-ZJU/Lab4/Lab4-SoC`。五个工程的器件均为 `xc7a100tcsg324-1`，板级顶层均为 `CSSTE`。

| 阶段 | Vivado 工程（相对于本目录） | ROM 汇编 | 复位后程序输出（十六进制） |
| --- | --- | --- | --- |
| 4-0 | `projects/Lab4-0/Lab4-0.xpr` | [base.S](programs/base.S) | 42 |
| 4-1 | `projects/Lab4-1/Lab4-1.xpr` | [base.S](programs/base.S) | 42 |
| 4-2 | `projects/Lab4-2/Lab4-2.xpr` | [base.S](programs/base.S) | 42 |
| 4-3 | `projects/Lab4-3/Lab4-3.xpr` | [more.S](programs/more.S) | 43 |
| 4-4 | `projects/Lab4-4/Lab4-4.xpr` | [interrupts.S](programs/interrupts.S) | 44，每次新的外部中断增加 1 |

## 打开和复测

在 Ubuntu 终端打开最终阶段：

```bash
cd ~/CO-ZJU/Lab4/Lab4-SoC
source ~/Xilinx/Vivado/2023.2/settings64.sh
vivado projects/Lab4-4/Lab4-4.xpr
```

工程的仿真顶层为 `tb_cpu`。Run Behavioral Simulation 使用本阶段的板载程序。仿真结束后检查 Tcl Console 中的 `PASS` 行。下面的命令在同一虚拟机上重跑功能测试，扩展版本还会重跑前一阶段的程序：

```bash
bash scripts/simulate.sh 0 1 2 3 4
bash scripts/test_units.sh
```

各自的逐周期文本和 WDB 保存到 `results/sim0` 至 `results/sim4`；独立模块测试保存到 `results/units`。虚拟机中的比特流和验证记录另存于 `delivery/`，这些构建产物未纳入 Git。仿真使用实际 EDF 导出的功能网表。首次搭建环境时可用 `vivado -mode batch -source scripts/edf_models.tcl` 重新导出。

`bash scripts/build_queue.sh 4` 重新生成指定阶段的板级工程或重置其已有综合运行。工程将课堂 Lab2 中的外设及 A7 引脚约束作为源文件引用，把 Lab4-0 的两个 EDF 作为 IP 源引用。运行位置需要保留 `~/CO-ZJU/Lab2/OExp02-IP2SOC` 和 `~/CO-ZJU/Lab4/OExp04-IP2CPU/IP`。比特流位于 `projects/Lab4-N/Lab4-N.runs/impl_1/CSSTE.bit`。

## 测试与板卡操作

基础程序检查寄存器运算、立即数、读写、前向和后向转移。它在 RAM 的字节地址 0x110、0x114、0x118、0x11C 依次写入 4、3、2、1 并读回。扩展程序包含移位量 33、负数的算术与逻辑移位、有符号与无符号比较、BNE、LUI 和奇数目标 JALR。中断程序的 0x04、0x08、0x0C 三个入口分别处理非法指令、ECALL 和外部 IRQ。程序向 0xE0000000 写七段显示，向 0xF0000000 写 SPIO。SPIO 的物理 LED 取写数据的位 17 至 2。

4-0 保留课程控制器和数据通路 EDF。有符号比较在这个阶段的集成顶层修正。原网表在 -8 与 5 比较时返回 0，日志保存在 `delivery/evidence/sim0/original-edf.log`；修正后的结果在同目录的 `base.log`。4-1 和 4-2 使用 Lab1 的寄存器堆、逻辑单元、加减器和选择器，修正了逻辑右移的操作数和有符号比较。4-3 与 4-4 共用扩展数据通路，4-4 另启用异常状态和中断输入。

上板时选择对应阶段的比特流，复位，令 `SW[7:5]=000`、`SW[8]=0`、`SW[2]=0` 观察程序输出。4-4 把 `SW[13]` 从 0 拨到 1 后应显示 45，持续为高时保持，再次拨低、拨高后应显示 46。单步时置 `SW[8]=1`，用 `SW[10]` 产生单步沿。通道 001 显示 PC 字地址，通道 111 显示 PC 字节地址。本次未连接物理板卡。

`sim/tb_soc.sv` 从 100 MHz 时钟和板级引脚驱动布线后的设计，比较数码管段码和 LED 引脚。五个阶段的板级功能测试用 `bash scripts/test_soc.sh N functional` 重跑。4-4 的完整最大延迟回标测试使用 `bash scripts/test_soc.sh 4 timing`。其功能仿真通过，完整回标运行出现未知值并超时，原始记录分别位于 `results/soc4func/board.log` 和 `results/soc4/phase208.log`。外部中断时序激励施加在消抖后的 SW_OK[13]，检查逻辑从 44 显示到 45 和 46。机械开关消抖过程需上板观察。

Lab4 的 RAM 网表副本位于 `board/RAM_B.edf`。与课程 RAM_B 相比，最外层将内部 ena 从 GND 接到 VCC，保留了所有初始化位和接口。布线网表中只改变 ena 的对照试验及其结果见虚拟机中的 `evidence/ram-check/`。
