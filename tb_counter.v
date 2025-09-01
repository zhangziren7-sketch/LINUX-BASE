`timescale 1ns/1ps

module tb_counter;

reg clk;
reg rst;
wire [3:0] q;

// 实例化待测模块
counter uut (
    .clk(clk),
    .rst(rst),
    .q(q)
);

// 时钟信号生成：10ns周期 = 100MHz
always #5 clk = ~clk;

initial begin
    // 初始化信号
    clk = 0;
    rst = 1;

    // 复位保持 20ns
    #20 rst = 0;

    // 仿真运行 200ns 后结束
    #200 $finish;
end

// 输出 VCD 波形文件
initial begin
    $dumpfile("counter.vcd");   // 输出文件
    $dumpvars(0, tb_counter);   // 记录 tb_counter 内所有信号
end

endmodule

