

class asynchronous_fifo_read_transaction extends uvm_sequence_item;

	`uvm_object_utils(asynchronous_fifo_read_transaction)

	function new(string name="asynchronous_fifo_read_transaction");
		super.new(name);
	endfunction

	bit rd_en;
	bit [7:0] rd_data;
	bit empty;
	
	function void do_print(uvm_printer printer);
		super.do_print(printer);
		printer.print_field("rd_en",this.rd_en,$bits(rd_en),UVM_BIN);
		printer.print_field("rd_data",this.rd_data,$bits(rd_data),UVM_DEC);
		printer.print_field("empty",this.empty,$bits(empty),UVM_BIN);
	endfunction

endclass
