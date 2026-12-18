gtkwave::addSignalsFromList [list \
  tb_risc8_uart.dut.clk \
  tb_risc8_uart.dut.pc\[7:0\] \
  tb_risc8_uart.dut.mem_addr\[7:0\] \
  tb_risc8_uart.dut.mem_wdata\[7:0\] \
  tb_risc8_uart.dut.mem_we \
  tb_risc8_uart.dut.tx_busy \
  tb_risc8_uart.dut.uart_tx \
]
gtkwave::setZoomRangeTimes 180000 1110000
