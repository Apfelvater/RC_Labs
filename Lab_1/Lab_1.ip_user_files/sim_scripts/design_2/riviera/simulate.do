transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+design_2  -L xil_defaultlib -L secureip -O5 xil_defaultlib.design_2

do {design_2.udo}

run 1000ns

endsim

quit -force
