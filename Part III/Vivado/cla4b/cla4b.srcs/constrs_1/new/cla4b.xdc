
## INPUT A: SW0-SW3
set_property -dict {PACKAGE_PIN G1 IOSTANDARD LVCMOS25} [get_ports {a[0]}]
set_property -dict {PACKAGE_PIN F2 IOSTANDARD LVCMOS25} [get_ports {a[1]}]
set_property -dict {PACKAGE_PIN F1 IOSTANDARD LVCMOS25} [get_ports {a[2]}]
set_property -dict {PACKAGE_PIN E2 IOSTANDARD LVCMOS25} [get_ports {a[3]}]

## INPUT B: SW4-SW7
set_property -dict {PACKAGE_PIN E1 IOSTANDARD LVCMOS25} [get_ports {b[0]}]
set_property -dict {PACKAGE_PIN D2 IOSTANDARD LVCMOS25} [get_ports {b[1]}]
set_property -dict {PACKAGE_PIN D1 IOSTANDARD LVCMOS25} [get_ports {b[2]}]
set_property -dict {PACKAGE_PIN C2 IOSTANDARD LVCMOS25} [get_ports {b[3]}]

## CARRY INPUT: SW8
set_property -dict {PACKAGE_PIN B2 IOSTANDARD LVCMOS25} [get_ports c0]

## CLOCK: 100 MHz
set_property -dict {PACKAGE_PIN N15 IOSTANDARD LVCMOS33} [get_ports clk]
create_clock -period 10.000 -name sys_clk [get_ports clk]

## RESET: BTN0
set_property -dict {PACKAGE_PIN J2 IOSTANDARD LVCMOS25} [get_ports rst]

## OUTPUT: LEDs 0-4
set_property -dict {PACKAGE_PIN C13 IOSTANDARD LVCMOS33} [get_ports {y[0]}]
set_property -dict {PACKAGE_PIN C14 IOSTANDARD LVCMOS33} [get_ports {y[1]}]
set_property -dict {PACKAGE_PIN D14 IOSTANDARD LVCMOS33} [get_ports {y[2]}]
set_property -dict {PACKAGE_PIN D15 IOSTANDARD LVCMOS33} [get_ports {y[3]}]
set_property -dict {PACKAGE_PIN D16 IOSTANDARD LVCMOS33} [get_ports {y[4]}]
