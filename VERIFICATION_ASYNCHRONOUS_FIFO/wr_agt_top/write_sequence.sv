

class asynchronous_fifo_write_sequence extends uvm_sequence#(asynchronous_fifo_write_transaction);

	`uvm_object_utils(asynchronous_fifo_write_sequence)

	function new(string name="asynchronous_fifo_write_sequence");
		super.new(name);
	endfunction

	asynchronous_fifo_env_config ch;

	task body();

		if(!uvm_config_db#(asynchronous_fifo_env_config)::get(null,get_full_name(),"asynchronous_fifo_env_config",ch))
			`uvm_fatal("WRITE SEQUENCE","CONFIG FAILED")

		repeat(ch.no_of_asynchronous_fifo_write_transaction)
		begin
			req=asynchronous_fifo_write_transaction::type_id::create("req");
			start_item(req);
			assert(req.randomize());
			finish_item(req);
		end

	endtask

endclass
