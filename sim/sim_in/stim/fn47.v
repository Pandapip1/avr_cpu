//----------------------------------------------------------------------
//  Testbench Stimuli for irq_ack (program of fn46)
//----------------------------------------------------------------------
localparam  VECT1 = 16'h0002;

initial begin: STIM
    //  Interrupt request #1, released when the CPU acknowledges it
    wait (dm_we & (dm_addr == 16'h0000));
    @(posedge clock);
    irq <= 1;
    irq_addr <= VECT1;
    @(negedge clock);
    while (!CPU.irq_ack) @(negedge clock);
    @(posedge clock);
    irq <= 0;
    irq_addr <= 16'h0000;   //  the vector is taken at the acknowledge
end
initial begin
    repeat(1000) #20;
    $display("[FAILED] Simulation timed out.");
    save_data_memory;
    $finish;
end
