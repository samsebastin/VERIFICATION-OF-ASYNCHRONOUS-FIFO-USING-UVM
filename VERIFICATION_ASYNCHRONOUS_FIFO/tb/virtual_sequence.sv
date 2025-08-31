

class asynchronous_fifo_virtual_sequence extends uvm_sequence#(uvm_sequence_item);

	`uvm_object_utils(asynchronous_fifo_virtual_sequence)

	function new(string name="asynchronous_fifo_virtual_sequence");
		super.new(name);
	endfunction

	asynchronous_fifo_virtual_sequencer async_fifo_vir_seqr;
	asynchronous_fifo_asynchronous_fifo_write_sequencer async_fifo_write_seqr[];
	asynchronous_fifo_read_sequencer async_fifo_read_seqr[];
	
	asynchronous_fifo_write_sequence async_fifo_write_seq;

	asynchronous_fifo_env_config ch;

	task body();

		if(!uvm_config_db#(asynchronous_fifo_env_config)::get(null,get_full_name(),"asynchronous_fifo_env_config",ch))
			`uvm_fatal("VIRTUAL SEQUENCE","CONFIG FAILED")

		if(!$cast(async_fifo_vir_seqr,m_sequencer))
			`uvm_fatal("VIRTUAL SEQUENCE","CONFIG FAILED")

		async_fifo_write_seq = asynchronous_fifo_write_sequence::type_id::create("async_fifo_write_seq");

		async_fifo_write_seqr=new[ch.no_of_write_agents];
		async_fifo_read_seqr=new[ch.no_of_read_agents];

		foreach(async_fifo_write_seqr[i])
		begin
			async_fifo_write_seqr[i] = async_fifo_vir_seqr.async_fifo_write_seqr[i];
		end

		foreach(async_fifo_read_seqr[i])
		begin
			async_fifo_read_seqr[i] = async_fifo_vir_seqr.async_fifo_read_seqr[i];
		end

		foreach(async_fifo_write_seqr[i])
		begin
			async_fifo_write_seq.start(async_fifo_write_seqr[i]);
		end

	endtask

endclass
