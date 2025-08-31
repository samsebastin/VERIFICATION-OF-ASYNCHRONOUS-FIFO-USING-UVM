

class asynchronous_fifo_write_transaction extends uvm_sequence_item;

	`uvm_object_utils(asynchronous_fifo_write_transaction)

	function new(string name="asynchronous_fifo_write_transaction");
		super.new(name);
	endfunction

	bit reset;
	bit wr_en;
	randc bit[7:0] wr_data;
	bit full;

	function void do_print(uvm_printer printer);
		super.do_print(printer);
		printer.print_field("reset",this.reset,$bits(reset),UVM_BIN);
		printer.print_field("wr_en",this.wr_en,$bits(wr_en),UVM_BIN);
		printer.print_field("wr_data",this.wr_data,$bits(wr_data),UVM_DEC);
		printer.print_field("full",this.full,$bits(full),UVM_BIN);
	endfunction

endclass
