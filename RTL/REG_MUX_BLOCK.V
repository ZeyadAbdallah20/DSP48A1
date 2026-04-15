module REG_MUX_BLOCK(
      in,clk,EN,out,rst
);
parameter SIZE=18;
parameter SEL=1 ;
parameter RSTTYPE="SYNC";//1:SYNC 0:ASYNC
input [SIZE-1:0]in;
input clk,EN,rst;
output reg [SIZE-1:0]out;

generate
      if (SEL==1) begin
            if (RSTTYPE=="SYNC") begin
                  always @(posedge clk ) begin
                        if (rst) begin
                              out<=0;
                        end
                        else if (EN) begin
                              out<=in;
                        end
                  end
            end
            else  begin
                  always @(posedge clk or posedge rst) begin
                        if (rst) begin
                              out<=0;
                        end
                        else if (EN) begin
                              out<=in;
                        end
                  end
            end
      
            
      end
      else begin
            always@(*) begin  
                  out=in;
            end
      end
      
endgenerate


      
endmodule