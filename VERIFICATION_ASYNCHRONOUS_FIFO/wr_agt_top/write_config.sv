

class asynchronous_fifo_write_config extends uvm_object;

	`uvm_object_utils(asynchronous_fifo_write_config)

	function new(string name="asynchronous_fifo_write_config");
		super.new(name);
	endfunction

	virtual async_fifo_if vif;
	uvm_active_passive_enum is_active;

endclass
