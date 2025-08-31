

class asynchronous_fifo_virtual_sequencer extends uvm_sequencer#(uvm_sequence_item);

	`uvm_component_utils(asynchronous_fifo_virtual_sequencer)

	function new(string name="asynchronous_fifo_virtual_sequencer",uvm_component parent);
		super.new(name,parent);
	endfunction

	asynchronous_fifo_asynchronous_fifo_write_sequencer async_fifo_write_seqr[];
	asynchronous_fifo_read_sequencer async_fifo_read_seqr[];

	asynchronous_fifo_env_config ch;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);

		if(!uvm_config_db#(asynchronous_fifo_env_config)::get(this,"","asynchronous_fifo_env_config",ch))
			`uvm_fatal("VIRTUAL SEQUENCER","CONFIG FAILED")

		async_fifo_write_seqr=new[ch.no_of_write_agents];
		async_fifo_read_seqr=new[ch.no_of_read_agents];

	endfunction

endclass
