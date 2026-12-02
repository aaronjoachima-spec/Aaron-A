
# ==========================================
# SIMD 8-bit CLA - URBANA BOARD
# FPGA: XC7S50-CSGA324
# ==========================================

# ------------------------------------------
# CLOCK - 100 MHz
# ------------------------------------------
set_property -dict {PACKAGE_PIN N15 IOSTANDARD LVCMOS33} [get_ports {clk}]
create_clock -period 10.000 -name sys_clk [get_ports {clk}]

# ------------------------------------------
# INPUT A - SW0 to SW7
# ------------------------------------------
set_property -dict {PACKAGE_PIN G1 IOSTANDARD LVCMOS25} [get_ports {a[0]}]
set_property -dict {PACKAGE_PIN F2 IOSTANDARD LVCMOS25} [get_ports {a[1]}]
set_property -dict {PACKAGE_PIN F1 IOSTANDARD LVCMOS25} [get_ports {a[2]}]
set_property -dict {PACKAGE_PIN E2 IOSTANDARD LVCMOS25} [get_ports {a[3]}]
set_property -dict {PACKAGE_PIN E1 IOSTANDARD LVCMOS25} [get_ports {a[4]}]
set_property -dict {PACKAGE_PIN D2 IOSTANDARD LVCMOS25} [get_ports {a[5]}]
set_property -dict {PACKAGE_PIN D1 IOSTANDARD LVCMOS25} [get_ports {a[6]}]
set_property -dict {PACKAGE_PIN C2 IOSTANDARD LVCMOS25} [get_ports {a[7]}]

# ------------------------------------------
# INPUT B - SW8 to SW15
# ------------------------------------------
set_property -dict {PACKAGE_PIN B2 IOSTANDARD LVCMOS25} [get_ports {b[0]}]
set_property -dict {PACKAGE_PIN A4 IOSTANDARD LVCMOS25} [get_ports {b[1]}]
set_property -dict {PACKAGE_PIN A5 IOSTANDARD LVCMOS25} [get_ports {b[2]}]
set_property -dict {PACKAGE_PIN A6 IOSTANDARD LVCMOS25} [get_ports {b[3]}]
set_property -dict {PACKAGE_PIN C7 IOSTANDARD LVCMOS25} [get_ports {b[4]}]
set_property -dict {PACKAGE_PIN A7 IOSTANDARD LVCMOS25} [get_ports {b[5]}]
set_property -dict {PACKAGE_PIN B7 IOSTANDARD LVCMOS25} [get_ports {b[6]}]
set_property -dict {PACKAGE_PIN A8 IOSTANDARD LVCMOS25} [get_ports {b[7]}]

# ------------------------------------------
# CONTROL INPUTS - PUSH BUTTONS
# ------------------------------------------

# Reset - BTN0
set_property -dict {PACKAGE_PIN J2 IOSTANDARD LVCMOS25} [get_ports {rst}]

# Select - BTN1
set_property -dict {PACKAGE_PIN J1 IOSTANDARD LVCMOS25} [get_ports {sel}]

# Carry Input 1 - BTN2
set_property -dict {PACKAGE_PIN G2 IOSTANDARD LVCMOS25} [get_ports {cin1}]

# Carry Input 2 - BTN3
set_property -dict {PACKAGE_PIN H2 IOSTANDARD LVCMOS25} [get_ports {cin2}]

# ------------------------------------------
# OUTPUT SUM - LD0 to LD7
# ------------------------------------------
set_property -dict {PACKAGE_PIN C13 IOSTANDARD LVCMOS33} [get_ports {sum[0]}]
set_property -dict {PACKAGE_PIN C14 IOSTANDARD LVCMOS33} [get_ports {sum[1]}]
set_property -dict {PACKAGE_PIN D14 IOSTANDARD LVCMOS33} [get_ports {sum[2]}]
set_property -dict {PACKAGE_PIN D15 IOSTANDARD LVCMOS33} [get_ports {sum[3]}]
set_property -dict {PACKAGE_PIN D16 IOSTANDARD LVCMOS33} [get_ports {sum[4]}]
set_property -dict {PACKAGE_PIN F18 IOSTANDARD LVCMOS33} [get_ports {sum[5]}]
set_property -dict {PACKAGE_PIN E17 IOSTANDARD LVCMOS33} [get_ports {sum[6]}]
set_property -dict {PACKAGE_PIN D17 IOSTANDARD LVCMOS33} [get_ports {sum[7]}]

# ------------------------------------------
# CARRY OUTPUTS
# ------------------------------------------

# cout1 - LD8
set_property -dict {PACKAGE_PIN C17 IOSTANDARD LVCMOS33} [get_ports {cout1}]

# cout2 - LD9
set_property -dict {PACKAGE_PIN B18 IOSTANDARD LVCMOS33} [get_ports {cout2}]

# ------------------------------------------
# BOARD CONFIGURATION
# ------------------------------------------
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property BITSTREAM.Config.SPI_buswidth 4 [current_design]
