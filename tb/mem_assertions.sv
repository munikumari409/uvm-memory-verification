


module mem_assertions (
    input logic clk_i,
    input logic rst_i,
    input logic valid_i,
    input logic ready_o,
    input logic wr_rd_i,
    input logic [`ADDR_WIDTH-1:0] addr_i,
    input logic [`DATA_WIDTH-1:0] wdata_i,
    input logic [`DATA_WIDTH-1:0] rdata_o
);

    // 1. Synchronous reset check
    property reset_check;
        @(posedge clk_i)
        rst_i |=> (ready_o == 0 && rdata_o == 0);
    endproperty

    assert property(reset_check)
    else $error("RESET CHECK FAILED");


    // 2. Ready response check
    property ready_response;
        @(posedge clk_i) disable iff (rst_i)
        valid_i |=> ready_o;
    endproperty

    assert property(ready_response)
    else $error("READY RESPONSE FAILED");


    // 3. Address stability
    property address_stable;
        @(posedge clk_i) disable iff (rst_i)
        (valid_i && !ready_o)
        |=> (ready_o || $stable(addr_i));
    endproperty

    assert property(address_stable)
    else $error("ADDRESS CHANGED BEFORE READY");


    // 4. Write data stability
    property write_data_stable;
        @(posedge clk_i) disable iff (rst_i)
        (valid_i && !ready_o && wr_rd_i)
        |=> (ready_o || $stable(wdata_i));
    endproperty

    assert property(write_data_stable)
    else $error("WRITE DATA CHANGED BEFORE READY");


    // 5. Control signal stability
    property control_stable;
        @(posedge clk_i) disable iff (rst_i)
        (valid_i && !ready_o)
        |=> (ready_o || $stable({valid_i, wr_rd_i}));
    endproperty

    assert property(control_stable)
    else $error("CONTROL SIGNALS CHANGED BEFORE READY");


    // 6. Address must not contain X or Z
    property valid_address;
        @(posedge clk_i) disable iff (rst_i)
        valid_i |-> !$isunknown(addr_i);
    endproperty

    assert property(valid_address)
    else $error("UNKNOWN ADDRESS DETECTED");


    // 7. Write data must not contain X or Z
    property valid_write_data;
        @(posedge clk_i) disable iff (rst_i)
        (valid_i && wr_rd_i) |-> !$isunknown(wdata_i);
    endproperty

    assert property(valid_write_data)
    else $error("UNKNOWN WRITE DATA DETECTED");

endmodule

