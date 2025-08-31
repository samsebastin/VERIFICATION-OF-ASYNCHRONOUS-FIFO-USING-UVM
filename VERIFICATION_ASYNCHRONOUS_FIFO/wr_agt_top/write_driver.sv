

class asynchronous_fifo_write_driver extends uvm_driver#(asynchronous_fifo_write_transaction);

	`uvm_component_utils(asynchronous_fifo_write_driver)

	function new(string name="asynchronous_fifo_write_driver",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	virtual async_fifo_if.WR_DRV_MP vif;
	
	asynchronous_fifo_env_config ch;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		if(!uvm_config_db#(asynchronous_fifo_env_config)::get(this,"","asynchronous_fifo_env_config",ch))
			`uvm_fatal("WRITE DRIVER","CONFIG FAILED")
			
	endfunction
	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		
		foreach(ch.write_cfg[i])
		begin
			if(ch.write_cfg[i].is_active==UVM_ACTIVE)
			begin
				this.vif = ch.write_cfg[i].vif;
			end
		end
		
	endfunction

	task run_phase(uvm_phase phase);
	
		task_to_reset();
		forever
		begin
			seq_item_port.get_next_item(req);
			data_to_dut(req);
			seq_item_port.item_done();
		end

	endtask
	
	task task_to_reset();
	
		@(vif.wr_drv_cb);
			vif.wr_drv_cb.reset <= 1;
			
		@(vif.wr_drv_cb);
			vif.wr_drv_cb.reset <= 0;
			
	endtask
	
	task data_to_dut(asynchronous_fifo_write_transaction th);
	
		while(vif.wr_drv_cb.full == 1)
			@(vif.wr_drv_cb);
			
		vif.wr_drv_cb.wr_en <= 1;
		vif.wr_drv_cb.wr_data <= th.wr_data;
		
		@(vif.wr_drv_cb);
			vif.wr_drv_cb.wr_en <= 0;
			
	endtask

endclass
