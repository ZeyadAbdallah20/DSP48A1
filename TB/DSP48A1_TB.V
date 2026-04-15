module  DSP48A1_TB();
reg clk;
reg [17:0]B;
reg [17:0]BCIN;
reg RSTB,RSTD,RSTA,RSTM,RSTC,RSTCARRYIN,RSTP,RSTOPMODE;
reg [17:0]D;
reg CEB,CED,CECARRYIN,CEOPMODE;
reg [7:0]OPMODE_IN;
reg [17:0]A;  
reg CEA; 
reg CEM;
reg [47:0]C;
reg CEC;
reg CARRYIN;
reg[47:0] PCIN;
reg CEP;

reg[17:0]BCOUT_expected;
reg[35:0]M_expected;
reg[47:0]P_expected;
reg[47:0]PCOUT_expected;
reg CARRYOUT_expected;
reg CARRYOUTF_expected;

wire [17:0]BCOUT;
wire  [35:0] M;
wire  [47:0]P;
wire  [47:0] PCOUT;
wire  CARRYOUT;
wire  CARRYOUTF;
integer i=0;

DSP48A1 DUT(
      .clk(clk),
      .B(B),
      .BCIN(BCIN),
      .RSTB(RSTB),
      .RSTD(RSTD),
      .RSTA(RSTA),
      .RSTM(RSTM),
      .RSTC(RSTC),
      .RSTCARRYIN(RSTCARRYIN),
      .RSTP(RSTP),
      .RSTOPMODE(RSTOPMODE),
      .D(D),
      .CEB(CEB),
      .CED(CED),
      .CECARRYIN(CECARRYIN),
      .CEOPMODE(CEOPMODE),
      .OPMODE_IN(OPMODE_IN),
      .A(A),
      .CEA(CEA),
      .CEM(CEM),
      .C(C),
      .CEC(CEC),
      .CARRYIN(CARRYIN),
      .PCIN(PCIN),
      .CEP(CEP),
      .BCOUT(BCOUT),
      .M(M),
      .P(P),
      .PCOUT(PCOUT),
      .CARRYOUT(CARRYOUT),
      .CARRYOUTF(CARRYOUTF)

);

initial begin
      clk=0;
      forever #1 clk=~clk;
end

initial begin  
      //Verify Reset Operation
      RSTB=1;RSTD=1;RSTA=1;RSTM=1;RSTC=1;RSTCARRYIN=1;RSTP=1;RSTOPMODE=1;
     
      for ( i=0; i<5; i=i+1) begin  
     B=$random; BCIN=$random; D=$random;OPMODE_IN=$random; A=$random;
     CEA=$random;CEM=$random; C=$random;CEC=$random; CARRYIN=$random;PCIN=$random;CEP=$random;
     CEB=$random;CED=$random;CECARRYIN=$random;CEOPMODE=$random;
     BCOUT_expected=0;
      M_expected=0;
      P_expected=0;
      PCOUT_expected=0;
      CARRYOUT_expected=0;
      CARRYOUTF_expected=0;

     if (BCOUT!=BCOUT_expected|| M!=M_expected||P!=P_expected||PCOUT!=PCOUT_expected||CARRYOUT!=CARRYOUT_expected||CARRYOUTF!=CARRYOUTF_expected) begin
     $display("Test Failed AT %d",i);
     end
     @(negedge clk);
      end
      
      // Verify DSP Path 1
       RSTB=0;RSTD=0;RSTA=0;RSTM=0;RSTC=0;RSTCARRYIN=0;RSTP=0;RSTOPMODE=0;
       CEA=1;CEM=1; CEC=1;CEP=1;CEB=1;CED=1;CECARRYIN=1;CEOPMODE=1;
       A=20;B=10;C=350;D=25;BCIN=$random;PCIN=$random;CARRYIN=$random;
       OPMODE_IN = 8'b11011101;
       BCOUT_expected='hf;
        M_expected='h12c;
        P_expected='h32;
        PCOUT_expected='h32;
        CARRYOUT_expected='h0;
        CARRYOUTF_expected='h0;
       repeat(4) @(negedge clk);
       if (BCOUT!=BCOUT_expected|| M!=M_expected||P!=P_expected||PCOUT!=PCOUT_expected||CARRYOUT!=CARRYOUT_expected||CARRYOUTF!=CARRYOUTF_expected ) begin
       $display("Test Failed AT Path 1",P,BCOUT,M,PCOUT,CARRYOUT,CARRYOUTF);
            
      end

     // Verify DSP Path 2
      A=20;B=10;C=350;D=25;BCIN=$random;PCIN=$random;CARRYIN=$random;
      OPMODE_IN = 8'b00010000;
      BCOUT_expected='h23;
      M_expected='h2bc;
      P_expected=0;
      PCOUT_expected=0;
      CARRYOUT_expected='h0;
      CARRYOUTF_expected='h0;
      repeat(3) @(negedge clk);
      if (BCOUT!=BCOUT_expected|| M!=M_expected||P!=P_expected||PCOUT!=PCOUT_expected||CARRYOUT!=CARRYOUT_expected||CARRYOUTF!=CARRYOUTF_expected ) begin
      $display("Test Failed AT Path 2",P,BCOUT,M,PCOUT,CARRYOUT,CARRYOUTF);
      end
      
      //Verify DSP Path 3
      A=20;B=10;C=350;D=25;BCIN=$random;PCIN=$random;CARRYIN=$random;
      OPMODE_IN = 8'b00001010;
      BCOUT_expected='ha;
      M_expected='hc8;
       P_expected=0;
      PCOUT_expected=0;
       CARRYOUT_expected='h0;
      CARRYOUTF_expected='h0;
      repeat(3) @(negedge clk);
      if (BCOUT!=BCOUT_expected|| M!=M_expected||P!=P_expected||PCOUT!=PCOUT_expected||CARRYOUT!=CARRYOUT_expected||CARRYOUTF!=CARRYOUTF_expected ) begin
      $display("Test Failed AT Path 3",P,BCOUT,M,PCOUT,CARRYOUT,CARRYOUTF);
      end
      
      //Verify DSP Path 4
      A=5;B=6;C=350;D=25;PCIN=3000;CARRYIN=$random;BCIN=$random;
      OPMODE_IN =8'b10100111;
      BCOUT_expected='h6;
      M_expected='h1e;
      P_expected='hfe6fffec0bb1;
      PCOUT_expected='hfe6fffec0bb1;
      CARRYOUT_expected='h1;
      CARRYOUTF_expected='h1;
      repeat(3) @(negedge clk);
      if (BCOUT!=BCOUT_expected|| M!=M_expected||P!=P_expected||PCOUT!=PCOUT_expected||CARRYOUT!=CARRYOUT_expected||CARRYOUTF!=CARRYOUTF_expected ) begin
      $display("Test Failed AT Path 4",P,BCOUT,M,PCOUT,CARRYOUT,CARRYOUTF);
      end
      $stop;
      
       
end
endmodule