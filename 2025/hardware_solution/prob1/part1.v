module part1(
    input reset,
    input clk,
    input [7:0] string [31:0],
    output [31:0] sum,
    output sum_ready
);
function [31:0] get_num(input [7:0] string)
    begin
        
    end
endfunction
    reg [31:0] running_sum;
    reg ready;
    wire comb_ready;
    wire neg;
    wire [31:0] num;
    assign sum=running_sum;
    assign sum_ready=ready;
    assign comb_ready=(string[0]!="R")&&(string[1]!="L");
    always @(*)
    begin
        if(string[0]=="L")
        begin
            num=(string[1]-48)*10+(string[2]-48);
            neg=1;
        end
        else if (string[0]=="R")
        begin
            num=(string[1]-48)*10+(string[2]-48);
            neg=0;
        end
        else
        begin
            num=0;
            neg=0;
        end
    end
    always @(posedge reset or posedge clk)
    begin
        if(reset)
        begin
            running_sum<=0;
            ready<=0;
        end
        else if(ready)
        begin
            running_sum<=running_sum;
            ready<=ready;
        end
        else
        begin
            running_sum<=running_sum+num;
            ready<=comb_ready;
        end
    end
endmodule