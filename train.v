module train (
    input clk,
    input reset,
    input train_in,
    input train_out,
    input pedestrian_detected,
    input obstacle_detected,
    output reg barrier,
    output reg warning_signal,
    output reg emergency_alert
);
    // State encoding
    parameter IDLE = 3'b000,
              TRAIN_APPROACHING = 3'b001,
              BARRIER_CLOSING = 3'b010,
              TRAIN_PASSING = 3'b011,
              BARRIER_OPENING = 3'b100,
              EMERGENCY = 3'b101;
              
    reg [2:0] current_state, next_state;
    
    // State transition logic (synchronous)
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= IDLE; // Reset to IDLE
        else
            current_state <= next_state; // Update state
    end
    
    // Next state logic (combinational)
    always @(*) begin
        // Default: stay in current state
        next_state = current_state;
        
        case (current_state)
            IDLE: begin
                if (train_in)
                    next_state = TRAIN_APPROACHING;
            end
            
            TRAIN_APPROACHING: begin
                if (pedestrian_detected || obstacle_detected)
                    next_state = EMERGENCY;
                else
                    next_state = BARRIER_CLOSING;
            end
            
            BARRIER_CLOSING: begin
                // Stay in this state for one cycle then move to TRAIN_PASSING
                next_state = TRAIN_PASSING;
            end
            
            TRAIN_PASSING: begin
                if (pedestrian_detected || obstacle_detected)
                    next_state = EMERGENCY;
                else if (train_out)  // Train has reached exit sensor
                    next_state = BARRIER_OPENING;
            end
            
            BARRIER_OPENING: begin
                // Stay in this state for one cycle then return to IDLE
                next_state = IDLE;
            end
            
            EMERGENCY: begin
                // Only exit EMERGENCY state when both hazards are cleared
                if (!pedestrian_detected && !obstacle_detected) begin
                    // Determine where to return based on train position
                    if (train_out)
                        next_state = BARRIER_OPENING;
                    else if (train_in)
                        next_state = TRAIN_PASSING;
                    else
                        next_state = IDLE;
                end
            end
            
            default: next_state = IDLE;
        endcase
    end
    
    // Output logic (combinational)
    always @(*) begin
        // Default outputs
        barrier = 0;
        warning_signal = 0;
        emergency_alert = 0;
        
        case (current_state)
            IDLE: begin
                // All signals inactive
            end
            
            TRAIN_APPROACHING: begin
                warning_signal = 1; // Activate warning before barrier closes
            end
            
            BARRIER_CLOSING: begin
                barrier = 1; // Close barrier
                warning_signal = 1; // Warning signal active
            end
            
            TRAIN_PASSING: begin
                barrier = 1; // Barrier remains closed
                warning_signal = 1; // Warning remains active
            end
            
            BARRIER_OPENING: begin
                warning_signal = 1; // Keep warning until barrier fully opens
            end
            
            EMERGENCY: begin
                barrier = 1; // Keep barrier closed
                warning_signal = 1; // Warning signal active
                emergency_alert = 1; // Activate emergency alert
            end
        endcase
    end
endmodule


