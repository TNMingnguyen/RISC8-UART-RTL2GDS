gtkwave::addSignalsFromList [list \
  tb_risc8_uart.dut.clk \
  tb_risc8_uart.dut.u_core.ir\[15:0\] \
  tb_risc8_uart.dut.mem_addr\[7:0\] \
  tb_risc8_uart.dut.mem_re \
  tb_risc8_uart.dut.mem_rdata\[7:0\] \
  tb_risc8_uart.dut.u_core.u_regfile.r4\[7:0\] \
  tb_risc8_uart.dut.rx_valid \
]
gtkwave::setZoomRangeTimes 5700000 5760000
