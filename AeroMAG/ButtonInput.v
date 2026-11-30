module main(
    input clk_25mhz,
    inout [27:0] gp,
    output [6:0] ld
);
    wire sclk;
    reg buttons = gp[27:22];

    sclk s1(
        .clk(clk_25mhz),
        .sclk(sclk)
    );

    button B1(
        .clk(sclk),
        .btn(buttons),
        .led(ld)
    );
endmodule

module sclk(
    input clk,
    output reg sclk
);
    initial sclk = 0;

    always @(posedge clk)begin
        sclk <= ~sclk;
    end
endmodule

module button(
    input clk,
    input [4:0] btn,
    output reg [6:0] led
);
    reg [27:0] timer = 0;

    always @(posedge clk)begin
        if(timer == 12500000)begin
            timer <= 0;
            led <= {0, btn};
        end
        else begin
            timer <= timer + 1;
        end
    end
endmodule