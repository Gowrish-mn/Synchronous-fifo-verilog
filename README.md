# 8-Depth Synchronous FIFO in Verilog

Synthesizable 8-bit x 8-depth circular Synchronous FIFO designed and verified in Xilinx Vivado 2024.1.

## Architecture Overview
- **Data Width / Depth:** 8-bit wide, 8-slot circular buffer (`mem[7:0]`)
- **Pointers:** 3-bit write and read pointers (`wr_ptr`, `rd_ptr`) with circular wrap-around
- **Occupancy Counter:** 4-bit counter (`count[3:0]`) handling concurrent reads and writes without occupancy corruption
- **Status Flags:** Combinational `full` (`count == 8`) and `empty` (`count == 0`) flags

## Verified Corner Cases (`tb/synch_fifo8_tb.v`)
- Synchronous reset initialization (`empty = 1`, `full = 0`)
- Full burst write (8 bytes) & in-order FIFO readout
- Circular pointer wrap-around across depth boundaries
- Simultaneous read and write (`wr_en && rd_en`) occupancy preservation
- Overflow protection (ignoring writes when `full == 1`)
- Underflow protection (ignoring reads when `empty == 1`)

## Simulation Waveform
![Simulation Waveform](docs/waveform.png)
