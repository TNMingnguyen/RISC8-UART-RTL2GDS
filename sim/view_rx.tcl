gtkwave::addSignalsFromList [list \
  tb_risc8_uart.dut.clk \
  tb_risc8_uart.dut.rst_n \
  tb_risc8_uart.dut.u_core.state\[1:0\] \
  tb_risc8_uart.dut.pc\[7:0\] \
  tb_risc8_uart.dut.u_core.ir\[15:0\] \
  tb_risc8_uart.dut.u_core.opa\[7:0\] \
  tb_risc8_uart.dut.u_core.opb\[7:0\] \
  tb_risc8_uart.dut.u_core.alu_y\[7:0\] \
  tb_risc8_uart.dut.mem_addr\[7:0\] \
  tb_risc8_uart.dut.mem_wdata\[7:0\] \
  tb_risc8_uart.dut.mem_we \
  tb_risc8_uart.dut.tx_busy \
  tb_risc8_uart.dut.uart_tx \
  tb_risc8_uart.dut.uart_rx \
  tb_risc8_uart.dut.halted ]
gtkwave::setZoomRangeTimes 4700000 4950000
