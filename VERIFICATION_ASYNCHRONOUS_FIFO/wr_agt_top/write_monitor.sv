

class asynchronous_fifo_write_monitor extends uvm_monitor;

	`uvm_component_utils(asynchronous_fifo_write_monitor)

	function new(string name="asynchronous_fifo_write_monitor",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	virtual async_fifo_if.WR_MON_MP vif;
	uvm_analysis_port#(asynchronous_fifo_write_transaction) async_fifo_wrm2sb;
	asynchronous_fifo_write_transaction th;
	
	asynchronous_fifo_env_config ch;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		if(!uvm_config_db#(asynchronous_fifo_env_config)::get(this,"","asynchronous_fifo_env_config",ch))
			`uvm_fatal("WRITE MONITOR","CONFIG FAILED")

		async_fifo_wrm2sb=new("async_fifo_wrm2sb",this);
			
	endfunction
	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		
		foreach(ch.write_cfg[i])
		begin
				this.vif = ch.write_cfg[i].vif;
		end
		
	endfunction
	
	task run_phase(uvm_phase phase);
		
		forever
		begin
			th=asynchronous_fifo_write_transaction::type_id::create("th");
			data_from_dut();
			async_fifo_wrm2sb.write(th);
		end
		
	endtask
	
	task data_from_dut();
	
		while(vif.wr_mon_cb.full == 1)
			@(vif.wr_mon_cb);

		th.reset <= vif.wr_mon_cb.reset;
		th.wr_en <= vif.wr_mon_cb.wr_en;
		th.wr_data <= vif.wr_mon_cb.wr_data;
		th.full <= vif.wr_mon_cb.full;
		@(vif.wr_mon_cb);
		
	endtask

endclass
