

class asynchronous_fifo_env_config extends uvm_object;

	`uvm_object_utils(asynchronous_fifo_env_config)

	function new(string name="asynchronous_fifo_env_config");
		super.new(name);
	endfunction

	int no_of_asynchronous_fifo_write_transaction;
	int no_of_write_agents;
	int no_of_read_agents;
	bit has_sb;
	bit has_vir_seqr;

	asynchronous_fifo_write_config write_cfg[];
	asynchronous_fifo_read_config read_cfg[];

endclass
