

class asynchronous_fifo_scoreboard extends uvm_scoreboard;

	`uvm_component_utils(asynchronous_fifo_scoreboard)

	uvm_tlm_analysis_fifo#(asynchronous_fifo_write_transaction) async_fifo_wrm2sb;
	uvm_tlm_analysis_fifo#(asynchronous_fifo_read_transaction) async_fifo_rdm2sb;

	asynchronous_fifo_write_transaction wm;
	asynchronous_fifo_read_transaction rm;

	function new(string name="asynchronous_fifo_scoreboard",uvm_component parent);
		super.new(name,parent);
	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);

		async_fifo_wrm2sb=new("async_fifo_wrm2sb",this);
		async_fifo_rdm2sb=new("async_fifo_rdm2sb",this);

	endfunction

	task run_phase(uvm_phase phase);

		forever
		begin
			async_fifo_wrm2sb.get(wm);
			async_fifo_rdm2sb.get(rm);
			`uvm_info("SCOREBOARD","DATAS FROM WRITE MONITOR",UVM_NONE)
			wm.print();
			`uvm_info("SCOREBOARD","DATAS FROM READ MONITOR",UVM_NONE)
			rm.print();
			to_check(wm);
		end

	endtask

	task to_check(asynchronous_fifo_write_transaction th);
	
		$display("");
		$display(" wr_data = %0d        rd_data = %0d",th.wr_data,rm.rd_data);
		$display("");

		if(th.wr_data == rm.rd_data)
		begin
			$display("##################################");
			$display("");
			$display("#######      SUCCESS      ########");
			$display("");
			$display("##################################");
		end

		else
		begin
			$display("##################################");
			$display("");
			$display("#######      FAILURE      ########");
			$display("");
			$display("##################################");
		end

	endtask

endclass
