

class asynchronous_fifo_write_agent_top extends uvm_env;

	`uvm_component_utils(asynchronous_fifo_write_agent_top)

	function new(string name="asynchronous_fifo_write_agent_top",uvm_component parent);
		super.new(name,parent);
	endfunction

	asynchronous_fifo_write_agent async_fifo_write_agt[];

	asynchronous_fifo_env_config ch;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);

		if(!uvm_config_db#(asynchronous_fifo_env_config)::get(this,"","asynchronous_fifo_env_config",ch))
			`uvm_fatal("WRITE AGENT TOP","CONFIG FAILED")

		async_fifo_write_agt=new[ch.no_of_write_agents];

		foreach(async_fifo_write_agt[i])
		begin
			async_fifo_write_agt[i]=asynchronous_fifo_write_agent::type_id::create($sformatf("async_fifo_write_agt[%0d]",i),this);
		end

	endfunction

endclass
