

class asynchronous_fifo_asynchronous_fifo_write_sequencer extends uvm_sequencer#(asynchronous_fifo_write_transaction);
	
	`uvm_component_utils(asynchronous_fifo_asynchronous_fifo_write_sequencer)

	function new(string name="asynchronous_fifo_asynchronous_fifo_write_sequencer",uvm_component parent);
		super.new(name,parent);
	endfunction

endclass
