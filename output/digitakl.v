module digital_controller(
    input reset,enable,a,b,
    output expected_output
);

wire c,d;
assign c=(~reset)&enable;
assign d=a&b;
assign expecteed_output=c&d;

endmodule