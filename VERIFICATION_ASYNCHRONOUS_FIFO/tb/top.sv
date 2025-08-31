

module top;

	import uvm_pkg::*;

	import async_fifo_pkg::*;

	bit write_clock;
	bit read_clock;
	
	async_fifo_if intf(write_clock,read_clock);
	
	asynchronous_fifo dut	(
				.write_clock(intf.write_clock),
				.read_clock(intf.read_clock),
				.reset(intf.reset),
				.wr_en(intf.wr_en),
				.rd_en(intf.rd_en),
				.wr_data(intf.wr_data),
				.rd_data(intf.rd_data),
				.full(intf.full),
				.empty(intf.empty)
				);
	
initial
begin
	forever #5 write_clock = ~write_clock;
end

initial
begin
	forever #5 read_clock = ~read_clock;
end

initial
begin
	uvm_config_db#(virtual async_fifo_if)::set(null,"*","async_fifo_if",intf);
	run_test("asynchronous_fifo_test");
end

endmodule
