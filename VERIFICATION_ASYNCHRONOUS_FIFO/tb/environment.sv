

class asynchronous_fifo_environment extends uvm_env;

	`uvm_component_utils(asynchronous_fifo_environment)

	function new(string name="asynchronous_fifo_environment",uvm_component parent);
		super.new(name,parent);
	endfunction

	asynchronous_fifo_write_agent_top async_fifo_write_agt_top;
	asynchronous_fifo_read_agent_top async_fifo_read_agt_top;
	asynchronous_fifo_scoreboard async_fifo_sb;
	asynchronous_fifo_virtual_sequencer async_fifo_vir_seqr;

	asynchronous_fifo_env_config ch;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);

		if(!uvm_config_db#(asynchronous_fifo_env_config)::get(this,"","asynchronous_fifo_env_config",ch))
			`uvm_fatal("ENVIRONMENT","CONFIG FAILED")

		async_fifo_write_agt_top=asynchronous_fifo_write_agent_top::type_id::create("async_fifo_write_agt_top",this);
		async_fifo_read_agt_top=asynchronous_fifo_read_agent_top::type_id::create("async_fifo_read_agt_top",this);

		if(ch.has_sb)
		begin
			async_fifo_sb=asynchronous_fifo_scoreboard::type_id::create("async_fifo_sb",this);
		end

		if(ch.has_vir_seqr)
		begin
			async_fifo_vir_seqr=asynchronous_fifo_virtual_sequencer::type_id::create("async_fifo_vir_seqr",this);
		end

	endfunction

	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);

		foreach(ch.write_cfg[i])
		begin
			async_fifo_write_agt_top.async_fifo_write_agt[i].async_fifo_write_mon.async_fifo_wrm2sb.connect(async_fifo_sb.async_fifo_wrm2sb.analysis_export);
		end

		foreach(ch.read_cfg[i])
		begin
			async_fifo_read_agt_top.async_fifo_read_agt[i].async_fifo_read_mon.async_fifo_rdm2sb.connect(async_fifo_sb.async_fifo_rdm2sb.analysis_export);
		end

		foreach(async_fifo_vir_seqr.async_fifo_write_seqr[i])
		begin
			async_fifo_vir_seqr.async_fifo_write_seqr[i] = 	async_fifo_write_agt_top.async_fifo_write_agt[i].async_fifo_write_seqr;
		end

		foreach(async_fifo_vir_seqr.async_fifo_read_seqr[i])
		begin
			async_fifo_vir_seqr.async_fifo_read_seqr[i] = 	async_fifo_read_agt_top.async_fifo_read_agt[i].async_fifo_read_seqr;
		end

	endfunction	

endclass
