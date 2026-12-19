# Lab5 五级流水线 CPU

目标为 Nexys A7-100T，器件 xc7a100tcsg324-1。虚拟机用 Vivado 2023.2 打开 `~/CO-ZJU/Lab5/projects/Lab5-4/Lab5-4.xpr`。板级顶层是 CSSTE，Run Behavioral Simulation 启动自检平台 tb_soc。工程依赖上两级目录里的源文件，移动时请保留整个 Lab5 文件夹。

| 工程 | 五级流水线和级间寄存器 | 默认程序 | 观察重点 |
|---|---|---|---|
| Lab5-1 | 九个课程 EDF | P | IF、ID、EX 的 PC 相差 4 字节 |
| Lab5-2 | 替换 IF、IF/ID、ID、ID/EX | P | 译码与原后端兼容 |
| Lab5-3 | 九个模块均为 RTL | P | 访存、写回和跳转 |
| Lab5-4 | RTL 加 stall、valid 和下降沿写寄存器堆 | h | 相邻相关、分支、jal 后的错误路径 |

仓库包含四个工程入口、源文件、仿真模型、ROM 和复测脚本。生成的比特流、仿真记录和实现结果保留在虚拟机中。新检出的工作副本可按下方步骤重建。

## 查看虚拟机中的结果

- `bitstreams/Lab5-N.bit` 对应各工程。板卡未接入，尚未做物理验收。
- `evidence/cpu.txt` 是逐条写回、存储和有效指令对照结果。前三阶段没有冒险处理，h 的 EXPECTED HAZARD 表示观察到了预期的错误。首次 x6 为 1，jal 后三条指令也进入写回。只有 5-4 应在 h 上正确执行。
- `evidence/soc.txt` 记录整机、工程内仿真、VGA 及单步检查。`evidence/implementation.tsv` 和各工程的报告列出资源与时序。静态时序只覆盖已约束路径。课程时钟多路选择器含 LUT，部分外部端口未设置延时。DRC 报告指出配置电压属性未设和异步复位对 RAM 输入的潜在影响。未做 SDF 延迟回标或实板测试。
- `results/cpu4/h.wdb` 可从 Vivado 的 Open Static Simulation 打开。查看 /tb_cpu 下的 pc、dpc、di、epc、wb 和 dut 下的 bubble_de、bubble_fd、take、rd_w、valid_w。日志 C 行依次为周期、取指 PC、译码 PC、译码指令、执行 PC、数据气泡、控制气泡、PCSrc。W/S/RET 分别是写回、存储、有效指令。
- 四个版本共用 rtl/Pipeline_CPU.v。5-1 用 COURSE_ID 兼容原 EDF 的 32 位 rd 输出，5-1、5-2 用 COURSE_EX 修正 SLT，5-4 用 INTERLOCK。原始模型在 `results/probe/xsim.log` 中把 80000000 与 1 的有符号小于比较输出为 0。保留课程原件。
- `P.coe` 来自 Lab05-1，`h.coe` 来自 Lab05-4。Lab05-1 目录的旧 h.coe 在末尾提前出现分号。使用讲义最后一阶段的完整版本。程序和数据初值以机器码为准，地址 0x08 初始化为 80000000。

## 上板检查

1. 选取对应的 bit 文件。在复位时选定模式。SW8=0 时 SW2=0 全速，SW2=1 慢速。SW8=1 后拨动 SW10，每次上升沿推进一个周期。
2. VGA 依次显示 IF 的 PC 和指令、ID 的 PC 和指令、EX 的 PC 与 MemRW、MEM 的地址、写数据与 MemRW、WB 的写回值。稳定读数请使用手动单步。
3. SW[7:5] 设为 011 看写回值，111 看 PC。5-4 手动单步时取指 PC 应连续显示三拍 1c，此时 ID 指令为 00128333。观察 x5 写回 80000000、x6 写回 80000001。到 jal 时 PC 暂停在 9c，然后回到 0。
4. 预期整机仿真最后打印 PASS SOC。若只看最终寄存器快照，可能错过第一轮 RAW 或错误路径写回，应同时查看逐拍记录。

## 复现

以下命令在 Ubuntu 的 Lab5 目录执行。脚本使用 `~/Xilinx/Vivado/2023.2/settings64.sh`。sim/ip 是从 EDF 导出的模型。没有该目录时先执行导出命令。

```bash
source ~/Xilinx/Vivado/2023.2/settings64.sh
vivado -mode batch -source scripts/export.tcl
./scripts/sim.sh 1 2 3 4
python3 scripts/check.py
MODE=soc ./scripts/sim.sh 1 2 3 4
./scripts/step.sh
./scripts/vga.sh
```

重新综合会重建对应工程。请在工作副本中用 `./scripts/rebuild.sh` 从头运行，或用 `./scripts/build.sh 4` 后接 `./scripts/verify.sh 4` 只重建和验证最终阶段。修改程序后先运行 `python3 scripts/assemble.py`，修改数据、字体或字符表后运行 `python3 scripts/bram.py`。有 Icarus Verilog 的主机可以单独运行 `python3 scripts/random_test.py`。默认随机种子为 5，可通过环境变量 `LAB5_SEED` 指定其他整数。历史仿真记录使用了不同的种子。

实验报告在 Mac 上单独维护。`scripts/trace.py` 和 `scripts/report_table.py` 分别根据仿真结果和实现统计生成报告所需的周期图和表格。先运行 `trace.py` 创建输出目录，再运行 `report_table.py`。
