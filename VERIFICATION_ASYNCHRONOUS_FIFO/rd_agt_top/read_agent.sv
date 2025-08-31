

class asynchronous_fifo_read_agent extends uvm_agent;

	`uvm_component_utils(asynchronous_fifo_read_agent)

	function new(string name="asynchronous_fifo_read_agent",uvm_component parent);
		super.new(name,parent);
	endfunction

	asynchronous_fifo_read_monitor async_fifo_read_mon;
	asynchronous_fifo_read_driver async_fifo_read_drv;
	asynchronous_fifo_read_sequencer async_fifo_read_seqr;

	asynchronous_fifo_read_config ch;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);

		if(!uvm_config_db#(asynchronous_fifo_read_config)::get(this,"","asynchronous_fifo_read_config",ch))
			`uvm_fatal("READ AGENT","CONFIG FAILED")

		async_fifo_read_mon=asynchronous_fifo_read_monitor::type_id::create("async_fifo_read_mon",this);

		if(ch.is_active==UVM_ACTIVE)
		begin
			async_fifo_read_drv=asynchronous_fifo_read_driver::type_id::create("async_fifo_read_drv",this);
			async_fifo_read_seqr=asynchronous_fifo_read_sequencer::type_id::create("async_fifo_read_seqr",this);
		end

	endfunction

	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);

		if(ch.is_active==UVM_ACTIVE)
		begin
			async_fifo_read_drv.seq_item_port.connect(async_fifo_read_seqr.seq_item_export);
		end

	endfunction

endclass
