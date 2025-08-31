

interface async_fifo_if(input bit write_clock,input bit read_clock);

    	logic reset;
    	logic wr_en;
    	logic rd_en;
    	logic [7:0] wr_data;
    	logic [7:0] rd_data;
   	logic full;
    	logic empty;

	clocking wr_drv_cb @(posedge write_clock);
	
		default input #1 output #1;

		output reset;
		output wr_en;
		output wr_data;
		input full;

	endclocking

	clocking wr_mon_cb @(posedge write_clock);

		 default input #1 output #1;

		input reset;
		input wr_en;
		input wr_data;
		input full; 

	endclocking

	clocking rd_drv_cb @(posedge read_clock);

		default input #1 output #1;

		output rd_en;
		input empty;

	endclocking

	clocking rd_mon_cb @(posedge read_clock);

		default input #1 output #1;

		input rd_en;
		input rd_data;
		input empty;

	endclocking

	modport WR_DRV_MP (clocking wr_drv_cb);
	modport WR_MON_MP (clocking wr_mon_cb);
	modport RD_DRV_MP (clocking rd_drv_cb);
	modport RD_MON_MP (clocking rd_mon_cb);

endinterface
