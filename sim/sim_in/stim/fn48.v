//----------------------------------------------------------------------
//  Testbench Stimuli for one instruction after RETI
//----------------------------------------------------------------------
localparam  VECT1 = 16'h0002;

initial begin: STIM
    //  Interrupt request #1, held high to the end of the test
    wait (dm_we & (dm_addr == 16'h0000));
    @(posedge clock);
    irq <= 1;
    irq_addr <= VECT1;
end
initial begin
    repeat(1000) #20;
    $display("[FAILED] Simulation timed out.");
    save_data_memory;
    $finish;
end
