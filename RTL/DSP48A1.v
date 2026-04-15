module DSP48A1(
      clk,B,BCIN,RSTB,RSTD,RSTA,RSTM,RSTC,RSTCARRYIN,RSTP,RSTOPMODE,
      D,CEB,CED,CECARRYIN,CEOPMODE,
      A,CEA,CEM,C,CARRYIN,PCIN,CEP,
      P,OPMODE_IN,PCOUT,CARRYOUT,CARRYOUTF,BCOUT,M,CEC
      
);

//======PARAMETERS========
parameter OPMODEREG=1;
parameter B_INPUT=1;   //1:DIRECT 0:CASCADE
parameter B0REG=1,B1REG=1;
parameter DREG=1;
parameter A0REG=1,A1REG=1;   
parameter MREG=1;
parameter CREG=1;
parameter CARRYINREG=1;
parameter CARRYINSEL="OPMODE5";
parameter PREG=1;
parameter CARRYOUTREG=1;







//======INPUTS=========
input clk;
input [17:0]B;
input [17:0]BCIN;
input RSTB,RSTD,RSTA,RSTM,RSTC,RSTCARRYIN,RSTP,RSTOPMODE;
input [17:0]D;
input CEB,CED,CECARRYIN,CEOPMODE;
input [7:0]OPMODE_IN;
  
input [17:0]A;  
input CEA; 
input CEM;
input [47:0]C;
input CEC;
input CARRYIN;
input[47:0] PCIN;
input CEP;





//======REGS=========
wire [7:0]OPMODE;
reg [17:0]B0_IN;
wire [17:0]B0_out;
wire [17:0]D_out;
wire [17:0]B1_OUT;
reg [17:0] B1_IN;
wire [17:0]A0_out;
wire [17:0]A1_out;
reg [35:0]M_REG_IN;
reg [47:0] POST_OPER_1ELEMENT;
wire [47:0] C_OUT;
reg [47:0] POST_OPER_2ELEMENT;
reg CYI_IN;
wire CIN;
reg [47:0] P_REG_IN;
reg CYO_REG_IN;







//======OUTPUTS=========
output  [17:0]BCOUT;
output  [35:0] M;
output  [47:0]P;
output  [47:0] PCOUT;
output  CARRYOUT;
output  CARRYOUTF;


//======INSTANCE==========
REG_MUX_BLOCK #(.SIZE(8),.SEL(B0REG),.RSTTYPE(1)) OPMODE_MUX(
      .in(OPMODE_IN),
      .clk(clk),
      .EN(CEOPMODE),
      .rst(RSTOPMODE),
      .out(OPMODE)
      
);
REG_MUX_BLOCK #(.SIZE(18),.SEL(B0REG),.RSTTYPE(1)) B0_MUX(
      .in(B0_IN),
      .clk(clk),
      .EN(CEB),
      .rst(RSTB),
      .out(B0_out)
);
REG_MUX_BLOCK #(.SIZE(18),.SEL(DREG),.RSTTYPE(1)) D_MUX(
      .in(D),
      .clk(clk),
      .EN(CED),
      .rst(RSTD),
      .out(D_out)
      
) ; 
REG_MUX_BLOCK #(.SIZE(18),.SEL(B1REG),.RSTTYPE(1)) B1_MUX(
      .in(B1_IN),
      .clk(clk),
      .EN(CEB),
      .rst(RSTB),
      .out(B1_OUT)

      
);
REG_MUX_BLOCK #(.SIZE(18),.SEL(A0REG),.RSTTYPE(1)) A0_MUX(
      .in(A),
      .clk(clk),
      .EN(CEA),
      .rst(RSTA),
      .out(A0_out)
);
REG_MUX_BLOCK #(.SIZE(18),.SEL(A1REG),.RSTTYPE(1)) A1_MUX(
      .in(A0_out),
      .clk(clk),
      .EN(CEA),
      .rst(RSTA),
      .out(A1_out)
);
REG_MUX_BLOCK #(.SIZE(36),.SEL(MREG),.RSTTYPE(1)) M_MUX(
      .in(M_REG_IN),
      .clk(clk),
      .EN(CEM),
      .rst(RSTM),
      .out(M)
);
REG_MUX_BLOCK #(.SIZE(48),.SEL(CREG),.RSTTYPE(1)) C_MUX(
      .in(C),
      .clk(clk),
      .EN(CEC),
      .rst(RSTC),
      .out(C_OUT)
);
REG_MUX_BLOCK #(.SIZE(1),.SEL(CARRYINREG),.RSTTYPE(1)) CYI_MUX(
      .in(CYI_IN),
      .clk(clk),
      .EN(CECARRYIN),
      .rst(RSTCARRYIN),
      .out(CIN)
);
REG_MUX_BLOCK #(.SIZE(48),.SEL(PREG),.RSTTYPE(1)) P_MUX(
      .in(P_REG_IN),
      .clk(clk),
      .EN(CEP),
      .rst(RSTP),
      .out(P)
);
REG_MUX_BLOCK #(.SIZE(1),.SEL(CARRYOUTREG),.RSTTYPE(1)) CYO_MUX(
      .in(CYO_REG_IN),
      .clk(clk),
      .EN(1),
      .rst(0),
      .out(CARRYOUT)
);


//=======logic==========

assign PCOUT = P;
assign CARRYOUTF=CARRYOUT;
assign BCOUT=B1_OUT;

always @(*) begin

      if (B_INPUT) begin
            B0_IN=B; 
            
      end
      else begin  
            B0_IN=BCIN;

      end


      if (OPMODE[4]) begin

             if(OPMODE[6])begin
              B1_IN=D_out-B0_out;
            
             end

             else begin
              B1_IN=B0_out+D_out;

             end
             
             
      end
      else begin
              B1_IN=B0_out;
      end

      
    
     //============MUX_X=============
      if (OPMODE[1:0]==0) begin
            POST_OPER_1ELEMENT=0;
      end
      else if (OPMODE[1:0]==1) begin
            POST_OPER_1ELEMENT=M;
      end
      else if (OPMODE[1:0]==2) begin
            POST_OPER_1ELEMENT=PCOUT;
           
      end
      else  begin
            POST_OPER_1ELEMENT={D[11:0],A[17:0],B[17:0]};
      end

      M_REG_IN=A1_out*B1_OUT;
      

      //============MUX_Z=============
      if (CARRYINSEL=="OPMODE5") begin
            CYI_IN=OPMODE[5];
            end
      else begin
            CYI_IN=CARRYIN;
      end


      if (OPMODE[3:2]==0) begin
            POST_OPER_2ELEMENT=0;
      end
      else if (OPMODE[3:2]==1) begin
            POST_OPER_2ELEMENT=PCIN;
           
      end
      else if (OPMODE[3:2]==2) begin
            POST_OPER_2ELEMENT=PCOUT;
           
      end
      else  begin
            POST_OPER_2ELEMENT=C_OUT;
      end
   



       if (OPMODE[7]) begin
            {CYO_REG_IN,P_REG_IN}=POST_OPER_2ELEMENT-POST_OPER_1ELEMENT-CIN;
     
       end
   
      else begin
            {CYO_REG_IN,P_REG_IN}=POST_OPER_2ELEMENT+POST_OPER_1ELEMENT+CIN;
      end
    
            

end

      
endmodule