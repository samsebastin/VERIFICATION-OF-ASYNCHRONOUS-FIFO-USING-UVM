

class asynchronous_fifo_read_driver extends uvm_driver#(asynchronous_fifo_read_transaction);

	`uvm_component_utils(asynchronous_fifo_read_driver)

	function new(string name="asynchronous_fifo_read_driver",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	virtual async_fifo_if.RD_DRV_MP vif;
	asynchronous_fifo_read_transaction th;
	
	asynchronous_fifo_env_config ch;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		if(!uvm_config_db#(asynchronous_fifo_env_config)::get(this,"","asynchronous_fifo_env_config",ch))
			`uvm_fatal("READ DRIVER","CONFIG FAILED")
		
	endfunction
	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		
		foreach(ch.read_cfg[i])
		begin
			if(ch.read_cfg[i].is_active==UVM_ACTIVE)
			begin
				this.vif = ch.read_cfg[i].vif;
			end
		end
		
	endfunction
	
	task run_phase(uvm_phase phase);
	
		forever 
		begin
			th=asynchronous_fifo_read_transaction::type_id::create("th");
			data_to_dut(th);
		end
		
	endtask
			
	task data_to_dut(asynchronous_fifo_read_transaction h);
	
		while(vif.rd_drv_cb.empty == 1)
			@(vif.rd_drv_cb);
			
		vif.rd_drv_cb.rd_en <= 1;
		@(vif.rd_drv_cb);
		vif.rd_drv_cb.rd_en <= 0;
		@(vif.rd_drv_cb);
		
	endtask
		
endclass
