transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib activehdl/xil_defaultlib

vmap xil_defaultlib activehdl/xil_defaultlib

vcom -work xil_defaultlib -  \
"../../../bd/design_2/ip/design_2_no_reg_design_0_0/sim/design_2_no_reg_design_0_0.vhd" \
"../../../bd/design_2/sim/design_2.vhd" \


