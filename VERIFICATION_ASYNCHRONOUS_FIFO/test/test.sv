

class asynchronous_fifo_test extends uvm_test;

	`uvm_component_utils(asynchronous_fifo_test)

	function new(string name="asynchronous_fifo_test",uvm_component parent);
		super.new(name,parent);
	endfunction

	int no_of_asynchronous_fifo_write_transaction=50;
	int no_of_write_agents=1;
	int no_of_read_agents=1;
	bit has_sb=1;
	bit has_vir_seqr=1;

	asynchronous_fifo_write_config write_cfg[];
	asynchronous_fifo_read_config read_cfg[];

	asynchronous_fifo_env_config env_cfg;

	asynchronous_fifo_environment async_fifo_env;
	asynchronous_fifo_virtual_sequence async_fifo_vir_seq;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);

		env_cfg=asynchronous_fifo_env_config::type_id::create("env_cfg");

		env_cfg.no_of_asynchronous_fifo_write_transaction=no_of_asynchronous_fifo_write_transaction;
		env_cfg.no_of_write_agents=no_of_write_agents;
		env_cfg.no_of_read_agents=no_of_read_agents;
		env_cfg.has_sb=has_sb;
		env_cfg.has_vir_seqr=has_vir_seqr;

		write_cfg=new[no_of_write_agents];
		read_cfg=new[no_of_read_agents];

		env_cfg.write_cfg=new[no_of_write_agents];
		env_cfg.read_cfg=new[no_of_read_agents];

		foreach(write_cfg[i])
		begin
			write_cfg[i]=asynchronous_fifo_write_config::type_id::create($sformatf("write_cfg[%0d]",i));
			env_cfg.write_cfg[i]=write_cfg[i];
			
			if(!uvm_config_db#(virtual async_fifo_if)::get(this,"","async_fifo_if",write_cfg[i].vif))
				`uvm_fatal("TEST","INTERFACE CONFIG FAILED")

			if(i==0)
			begin
				write_cfg[i].is_active=UVM_ACTIVE;
				uvm_config_db#(asynchronous_fifo_write_config)::set(this,$sformatf("*async_fifo_write_agt[%0d]*",i),"asynchronous_fifo_write_config",write_cfg[i]);
			end

			else
			begin
				write_cfg[i].is_active=UVM_PASSIVE;
				uvm_config_db#(asynchronous_fifo_write_config)::set(this,$sformatf("*async_fifo_write_agt[%0d]*",i),"asynchronous_fifo_write_config",write_cfg[i]);
			end
		end

		foreach(read_cfg[i])
		begin
			read_cfg[i]=asynchronous_fifo_read_config::type_id::create($sformatf("read_cfg[%0d]",i));
			env_cfg.read_cfg[i]=read_cfg[i];
			
			if(!uvm_config_db#(virtual async_fifo_if)::get(this,"","async_fifo_if",read_cfg[i].vif))
				`uvm_fatal("TEST","INTERFACE CONFIG FAILED")

			if(i==0)
			begin
				read_cfg[i].is_active=UVM_ACTIVE;
				uvm_config_db#(asynchronous_fifo_read_config)::set(this,$sformatf("*async_fifo_read_agt[%0d]*",i),"asynchronous_fifo_read_config",read_cfg[i]);
			end

			else
			begin
				read_cfg[i].is_active=UVM_PASSIVE;
				uvm_config_db#(asynchronous_fifo_read_config)::set(this,$sformatf("*async_fifo_read_agt[%0d]*",i),"asynchronous_fifo_read_config",read_cfg[i]);
			end
		end

		uvm_config_db#(asynchronous_fifo_env_config)::set(this,"*","asynchronous_fifo_env_config",env_cfg);
		async_fifo_env=asynchronous_fifo_environment::type_id::create("async_fifo_env",this);
		async_fifo_vir_seq=asynchronous_fifo_virtual_sequence::type_id::create("async_fifo_vir_seq");

	endfunction

	function void end_of_elaboration_phase(uvm_phase phase);
		super.end_of_elaboration_phase(phase);
		uvm_top.print_topology();
	endfunction

	task run_phase(uvm_phase phase);
		
		phase.raise_objection(this);
		async_fifo_vir_seq.start(async_fifo_env.async_fifo_vir_seqr);
		phase.drop_objection(this);

	endtask

endclass
