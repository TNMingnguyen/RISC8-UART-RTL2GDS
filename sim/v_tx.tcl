gtkwave::addSignalsFromList [list \
  tb_risc8_uart.dut.clk \
  tb_risc8_uart.dut.mem_addr\[7:0\] \
  tb_risc8_uart.dut.mem_wdata\[7:0\] \
  tb_risc8_uart.dut.mem_we \
  tb_risc8_uart.dut.tx_busy \
  tb_risc8_uart.dut.uart_tx \
  tb_risc8_uart.dut.u_ram.addr\[3:0\] \
  tb_risc8_uart.dut.u_ram.wdata\[7:0\] \
  tb_risc8_uart.dut.u_ram.rdata\[7:0\] \
  tb_risc8_uart.dut.u_ram.we ]
gtkwave::setZoomRangeTimes 0 1000000
