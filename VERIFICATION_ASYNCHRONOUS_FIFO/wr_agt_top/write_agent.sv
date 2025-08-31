

class asynchronous_fifo_write_agent extends uvm_agent;

	`uvm_component_utils(asynchronous_fifo_write_agent)

	function new(string name="asynchronous_fifo_write_agent",uvm_component parent);
		super.new(name,parent);
	endfunction

	asynchronous_fifo_write_monitor async_fifo_write_mon;
	asynchronous_fifo_write_driver async_fifo_write_drv;
	asynchronous_fifo_asynchronous_fifo_write_sequencer async_fifo_write_seqr;

	asynchronous_fifo_write_config ch;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);

		if(!uvm_config_db#(asynchronous_fifo_write_config)::get(this,"","asynchronous_fifo_write_config",ch))
			`uvm_fatal("WRITE AGENT","CONFIG FAILED");

		async_fifo_write_mon=asynchronous_fifo_write_monitor::type_id::create("async_fifo_write_mon",this);	
	
		if(ch.is_active==UVM_ACTIVE)
		begin
			async_fifo_write_drv=asynchronous_fifo_write_driver::type_id::create("async_fifo_write_drv",this);
			async_fifo_write_seqr=asynchronous_fifo_asynchronous_fifo_write_sequencer::type_id::create("async_fifo_write_seqr",this);
		end

	endfunction

	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);

		if(ch.is_active==UVM_ACTIVE)
		begin
			async_fifo_write_drv.seq_item_port.connect(async_fifo_write_seqr.seq_item_export);
		end

	endfunction

endclass
