# All divider bits fall together on rollover. Use one shared epoch one
# 100-MHz period later than reset release; this leaves every periodic edge
# relationship unchanged. Integer divisors avoid rounding large edge indices.
create_clock -period 10.000 -name sys_clk [get_ports clk_100mhz]
create_generated_clock -name cpu_fast -source [get_ports clk_100mhz] -divide_by 8 -invert [get_pins U8/Clk_CPU]
create_generated_clock -name pixel -source [get_ports clk_100mhz] -divide_by 4 -invert [get_pins {U8/clkdiv[1]}]
create_generated_clock -name counter0 -source [get_ports clk_100mhz] -divide_by 128 -invert [get_pins {U8/clkdiv[6]}]
create_generated_clock -name counter1 -source [get_ports clk_100mhz] -divide_by 1024 -invert [get_pins {U8/clkdiv[9]}]
create_generated_clock -name counter2 -source [get_ports clk_100mhz] -divide_by 4096 -invert [get_pins {U8/clkdiv[11]}]
