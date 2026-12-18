gtkwave::addSignalsFromList [list \
  tb_risc8_uart.dut.clk \
  tb_risc8_uart.dut.uart_rx \
  tb_risc8_uart.dut.u_uart_rx.rx_meta \
  tb_risc8_uart.dut.u_uart_rx.rx_sync \
  tb_risc8_uart.dut.u_uart_rx.state\[1:0\] \
  tb_risc8_uart.dut.rx_done \
  tb_risc8_uart.dut.rx_byte\[7:0\] \
  tb_risc8_uart.dut.rx_valid ]
gtkwave::setZoomRangeTimes 4700000 5000000
