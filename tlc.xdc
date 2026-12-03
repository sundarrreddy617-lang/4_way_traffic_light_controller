## Clock
set_property PACKAGE_PIN D5 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 -name sys_clk [get_ports clk]

## Reset
set_property PACKAGE_PIN F4 [get_ports reset]
set_property IOSTANDARD LVCMOS33 [get_ports reset]

## North Traffic Light
set_property PACKAGE_PIN U11 [get_ports {north[0]}]
set_property PACKAGE_PIN V11 [get_ports {north[1]}]
set_property PACKAGE_PIN V10 [get_ports {north[2]}]

## South Traffic Light
set_property PACKAGE_PIN T10 [get_ports {south[0]}]
set_property PACKAGE_PIN T9 [get_ports {south[1]}]
set_property PACKAGE_PIN G6 [get_ports {south[2]}]

## East Traffic Light
set_property PACKAGE_PIN H5 [get_ports {east[0]}]
set_property PACKAGE_PIN J5 [get_ports {east[1]}]
set_property PACKAGE_PIN H6 [get_ports {east[2]}]

## West Traffic Light
set_property PACKAGE_PIN J3 [get_ports {west[0]}]
set_property PACKAGE_PIN J4 [get_ports {west[1]}]
set_property PACKAGE_PIN J2 [get_ports {west[2]}]

## LED I/O Standard
set_property IOSTANDARD LVCMOS33 [get_ports {north[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {south[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {east[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {west[*]}]