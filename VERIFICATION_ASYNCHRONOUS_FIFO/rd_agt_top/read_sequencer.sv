

class asynchronous_fifo_read_sequencer extends uvm_sequencer#(asynchronous_fifo_read_transaction);

	`uvm_component_utils(asynchronous_fifo_read_sequencer)

	function new(string name="asynchronous_fifo_read_sequencer",uvm_component parent);
		super.new(name,parent);
	endfunction

endclass
