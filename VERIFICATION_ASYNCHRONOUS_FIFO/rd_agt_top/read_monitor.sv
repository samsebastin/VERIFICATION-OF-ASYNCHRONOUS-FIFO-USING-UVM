

class asynchronous_fifo_read_monitor extends uvm_monitor;

	`uvm_component_utils(asynchronous_fifo_read_monitor)

	function new(string name="asynchronous_fifo_read_monitor",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	virtual async_fifo_if.RD_MON_MP vif;
	uvm_analysis_port#(asynchronous_fifo_read_transaction) async_fifo_rdm2sb;

	asynchronous_fifo_read_transaction th;
	
	asynchronous_fifo_env_config ch;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		if(!uvm_config_db#(asynchronous_fifo_env_config)::get(this,"","asynchronous_fifo_env_config",ch))
			`uvm_fatal("READ MONITOR","CONFIG FAILED")

		async_fifo_rdm2sb=new("async_fifo_rdm2sb",this);
		
	endfunction
	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		
		foreach(ch.read_cfg[i])
		begin
				this.vif = ch.read_cfg[i].vif;
		end
		
	endfunction
	
	task run_phase(uvm_phase phase);
	
		forever
		begin
			th=asynchronous_fifo_read_transaction::type_id::create("th");
			data_from_dut();
			async_fifo_rdm2sb.write(th);
		end
		
	endtask
	
	task data_from_dut();
	
		while(vif.rd_mon_cb.empty == 1)
			@(vif.rd_mon_cb);
			
		while(vif.rd_mon_cb.rd_en != 1)
			@(vif.rd_mon_cb);
	
			th.rd_en <= vif.rd_mon_cb.rd_en;
			th.rd_data <= vif.rd_mon_cb.rd_data;
			@(vif.rd_mon_cb);
		
	endtask
		

endclass
