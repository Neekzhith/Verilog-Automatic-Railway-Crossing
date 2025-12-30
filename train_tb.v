module train_tb;
    // Testbench signals
    reg clk;
    reg reset;
    reg train_in;
    reg train_out;
    reg pedestrian_detected;
    reg obstacle_detected;
    wire barrier;
    wire warning_signal;
    wire emergency_alert;
    
    // Instantiate the train module
    train uut (
        .clk(clk),
        .reset(reset),
        .train_in(train_in),
        .train_out(train_out),
        .pedestrian_detected(pedestrian_detected),
        .obstacle_detected(obstacle_detected),
        .barrier(barrier),
        .warning_signal(warning_signal),
        .emergency_alert(emergency_alert)
    );
    
    // Clock generation (period = 10 time units)
    always begin
        #5 clk = ~clk;
    end
    
    // Test stimulus
    initial begin
        // Initialize signals
        clk = 0;
        reset = 0;
        train_in = 0;
        train_out = 0;
        pedestrian_detected = 0;
        obstacle_detected = 0;
        
        // Apply reset
        reset = 1; @(posedge clk);
        reset = 0; @(posedge clk);
        
        //-------------------- Test 1: Normal Train Passage --------------------
        $display("\n--- Test 1: Normal Train Passage ---");
        
        // Train approaches
        train_in = 1; @(posedge clk);
        @(posedge clk); // Stay in TRAIN_APPROACHING state for 1 cycle
        
        // Train fully entered the crossing area
        @(posedge clk); // Wait in BARRIER_CLOSING state
        @(posedge clk); // Now in TRAIN_PASSING state
        
        // Train reaches exit sensor
        train_out = 1; @(posedge clk);
        train_in = 0; @(posedge clk); // Train has fully entered the crossing
        
        // Train fully exits
        @(posedge clk); // Wait in BARRIER_OPENING state
        train_out = 0; @(posedge clk); // Train has fully exited
        @(posedge clk); // Allow time to return to IDLE state
        
        //-------------------- Test 2: Emergency - Pedestrian Detected during approach --------------------
        $display("\n--- Test 2: Emergency - Pedestrian Detected during approach ---");
        
        // Train approaching
        train_in = 1; @(posedge clk);
        
        // Pedestrian detected
        pedestrian_detected = 1; @(posedge clk);
        @(posedge clk); // Stay in EMERGENCY state
        
        // Pedestrian clears
        pedestrian_detected = 0; @(posedge clk);
        
        // Continue normal sequence
        @(posedge clk); // Wait in TRAIN_PASSING state
        train_out = 1; @(posedge clk);
        train_in = 0; @(posedge clk);
        @(posedge clk); // Wait in BARRIER_OPENING state
        train_out = 0; @(posedge clk);
        @(posedge clk); // Return to IDLE
        
        //-------------------- Test 3: Emergency - Obstacle Detected during train passing --------------------
        $display("\n--- Test 3: Emergency - Obstacle Detected during train passing ---");
        
        // Train approaches
        train_in = 1; @(posedge clk);
        @(posedge clk); // TRAIN_APPROACHING
        @(posedge clk); // BARRIER_CLOSING
        @(posedge clk); // TRAIN_PASSING
        
        // Obstacle detected while train is passing
        obstacle_detected = 1; @(posedge clk);
        @(posedge clk); // Stay in EMERGENCY state
        
        // Train reaches exit
        train_out = 1;
        train_in = 0; @(posedge clk);
        
        // Obstacle cleared
        obstacle_detected = 0; @(posedge clk);
        @(posedge clk); // Should go to BARRIER_OPENING
        train_out = 0; @(posedge clk);
        @(posedge clk); // Return to IDLE
        
        // End simulation
        #20 $finish;
    end
    
    // Monitor signals for debugging
    initial begin
        $monitor("Time: %0t | train_in: %b | train_out: %b | ped: %b | obs: %b | barrier: %b | warning: %b | emergency: %b",
                 $time, train_in, train_out, pedestrian_detected, obstacle_detected, 
                 barrier, warning_signal, emergency_alert);
    end
endmodule
