module tt_um_pettit_adpcm (clk,
    rst_n,
    VPWR,
    VGND,
    ui_in,
    uo_out);
 input clk;
 input rst_n;
 inout VPWR;
 inout VGND;
 input [7:0] ui_in;
 output [7:0] uo_out;

 wire _000_;
 wire _001_;
 wire _002_;
 wire _003_;
 wire _004_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire _023_;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _041_;
 wire _042_;
 wire _043_;
 wire _044_;
 wire _045_;
 wire _046_;
 wire _047_;
 wire _048_;
 wire _049_;
 wire _050_;
 wire _051_;
 wire _052_;
 wire _053_;
 wire _054_;
 wire _055_;
 wire _056_;
 wire _057_;
 wire _058_;
 wire _059_;
 wire _060_;
 wire _061_;
 wire _062_;
 wire _063_;
 wire _064_;
 wire _065_;
 wire _066_;
 wire _067_;
 wire _068_;
 wire _069_;
 wire _070_;
 wire _071_;
 wire _072_;
 wire _073_;
 wire _074_;
 wire _075_;
 wire _076_;
 wire _077_;
 wire _078_;
 wire _079_;
 wire _080_;
 wire _081_;
 wire _082_;
 wire _083_;
 wire _084_;
 wire _085_;
 wire _086_;
 wire _087_;
 wire _088_;
 wire _089_;
 wire _090_;
 wire _091_;
 wire _092_;
 wire _093_;
 wire _094_;
 wire _095_;
 wire _096_;
 wire _097_;
 wire _098_;
 wire _099_;
 wire _100_;
 wire _101_;
 wire _102_;
 wire _103_;
 wire _104_;
 wire _105_;
 wire _106_;
 wire _107_;
 wire _108_;
 wire _109_;
 wire _110_;
 wire _111_;
 wire _112_;
 wire _113_;
 wire _114_;
 wire _115_;
 wire _116_;
 wire _117_;
 wire _118_;
 wire _119_;
 wire _120_;
 wire _121_;
 wire _122_;
 wire _123_;
 wire _124_;
 wire _125_;
 wire _126_;
 wire _127_;
 wire _128_;
 wire _129_;
 wire _130_;
 wire _131_;
 wire _132_;
 wire _133_;
 wire _134_;
 wire _135_;
 wire _136_;
 wire _137_;
 wire _138_;
 wire clknet_0_clk;
 wire \acc[0] ;
 wire \acc[1] ;
 wire \acc[2] ;
 wire \acc[3] ;
 wire \acc[4] ;
 wire cout;
 wire cy;
 wire extra;
 wire \i[0] ;
 wire \i[1] ;
 wire \i[2] ;
 wire \i[3] ;
 wire pend;
 wire \phase[0] ;
 wire \phase[1] ;
 wire \phase[2] ;
 wire \pred[0] ;
 wire \pred[10] ;
 wire \pred[11] ;
 wire \pred[12] ;
 wire \pred[13] ;
 wire \pred[14] ;
 wire \pred[15] ;
 wire \pred[1] ;
 wire \pred[2] ;
 wire \pred[3] ;
 wire \pred[4] ;
 wire \pred[5] ;
 wire \pred[6] ;
 wire \pred[7] ;
 wire \pred[8] ;
 wire \pred[9] ;
 wire pwm;
 wire \ramp[4] ;
 wire \step[0] ;
 wire \step[10] ;
 wire \step[11] ;
 wire \step[12] ;
 wire \step[13] ;
 wire \step[14] ;
 wire \step[15] ;
 wire \step[1] ;
 wire \step[2] ;
 wire \step[3] ;
 wire \step[4] ;
 wire \step[5] ;
 wire \step[6] ;
 wire \step[7] ;
 wire \step[8] ;
 wire \step[9] ;
 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net;
 wire clknet_4_0_0_clk;
 wire clknet_4_1_0_clk;
 wire clknet_4_2_0_clk;
 wire clknet_4_3_0_clk;
 wire clknet_4_4_0_clk;
 wire clknet_4_5_0_clk;
 wire clknet_4_6_0_clk;
 wire clknet_4_7_0_clk;
 wire clknet_4_8_0_clk;
 wire clknet_4_9_0_clk;
 wire clknet_4_10_0_clk;
 wire clknet_4_11_0_clk;
 wire clknet_4_12_0_clk;
 wire clknet_4_13_0_clk;
 wire clknet_4_14_0_clk;
 wire clknet_4_15_0_clk;

 sg13cmos5l_fill_2 FILLER_0_118 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_0_120 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_0_128 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_0_130 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_0_141 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_10_130 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_10_135 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_10_141 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_10_23 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_10_45 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_11_111 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_11_131 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_11_172 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_12_100 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_12_137 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_12_170 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_12_172 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_12_67 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_13_105 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_13_116 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_13_135 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_13_150 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_13_162 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_13_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_13_40 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_14_32 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_14_34 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_14_40 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_14_42 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_4 FILLER_15_32 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_1_117 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_2_116 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_2_123 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_2_151 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_2_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_4 FILLER_2_40 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_2_48 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_2_84 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_3_105 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_3_12 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_3_150 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_3_172 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_3_19 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_3_36 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_3_41 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_3_5 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_3_61 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_3_66 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_4_144 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_4 FILLER_4_63 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_5_106 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_5_59 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_6_109 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_6_120 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_6_171 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_6_75 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_6_77 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_6_87 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_7_112 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_7_157 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_7_170 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_7_172 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_7_59 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_7_66 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_8_165 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_8_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_8_32 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_8_65 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_8_80 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_9_139 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_9_172 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_9_5 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_4 FILLER_9_66 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _140_ (.VDD(VPWR),
    .Y(_122_),
    .A(uo_out[3]),
    .VSS(VGND));
 sg13cmos5l_inv_1 _141_ (.VDD(VPWR),
    .Y(_134_),
    .A(\i[0] ),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _142_ (.A(\ramp[4] ),
    .B(_127_),
    .Y(_128_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xnor2_1 _143_ (.Y(_014_),
    .A(\acc[0] ),
    .B(_095_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _144_ (.A0(\pred[12] ),
    .A1(uo_out[1]),
    .S(net2),
    .X(_013_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _145_ (.Y(_096_),
    .A(net3),
    .B(_030_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _146_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_028_),
    .A2(_096_),
    .Y(_097_),
    .B1(_085_));
 sg13cmos5l_a21o_1 _147_ (.A2(_082_),
    .A1(\phase[2] ),
    .B1(_097_),
    .X(_012_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xor2_1 _148_ (.B(net5),
    .A(\i[0] ),
    .X(_135_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21o_1 _149_ (.A2(net5),
    .A1(\i[0] ),
    .B1(\i[2] ),
    .X(_098_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_and2_1 _150_ (.A(_081_),
    .B(_098_),
    .X(_136_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xnor2_1 _151_ (.Y(_137_),
    .A(\i[3] ),
    .B(_081_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xnor2_1 _152_ (.Y(_138_),
    .A(\ramp[4] ),
    .B(_082_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _153_ (.Y(_129_),
    .A(_007_),
    .B(_128_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3b_1 _154_ (.B(_007_),
    .C(_046_),
    .Y(_099_),
    .VDD(VPWR),
    .VSS(VGND),
    .A_N(net3));
 sg13cmos5l_o21ai_1 _155_ (.B1(pend),
    .VDD(VPWR),
    .Y(_100_),
    .VSS(VGND),
    .A1(_082_),
    .A2(_099_));
 sg13cmos5l_o21ai_1 _156_ (.B1(_100_),
    .VDD(VPWR),
    .Y(_003_),
    .VSS(VGND),
    .A1(_006_),
    .A2(_124_));
 sg13cmos5l_o21ai_1 _157_ (.B1(_054_),
    .VDD(VPWR),
    .Y(cout),
    .VSS(VGND),
    .A1(_055_),
    .A2(_058_));
 sg13cmos5l_or2_1 _158_ (.VSS(VGND),
    .VDD(VPWR),
    .X(_101_),
    .B(pwm),
    .A(net12));
 sg13cmos5l_nand3_1 _159_ (.B(uo_out[0]),
    .C(uo_out[1]),
    .A(extra),
    .Y(_102_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand4_1 _160_ (.B(uo_out[0]),
    .C(uo_out[1]),
    .A(extra),
    .Y(_103_),
    .VDD(VPWR),
    .VSS(VGND),
    .D(uo_out[2]));
 sg13cmos5l_xor2_1 _161_ (.B(_102_),
    .A(uo_out[2]),
    .X(_104_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21o_1 _162_ (.A2(uo_out[0]),
    .A1(extra),
    .B1(uo_out[1]),
    .X(_105_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _163_ (.Y(_106_),
    .A(_102_),
    .B(_105_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _164_ (.A(\pred[14] ),
    .B(net2),
    .Y(_130_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xnor2_1 _165_ (.Y(_107_),
    .A(extra),
    .B(uo_out[0]),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _166_ (.B1(_107_),
    .VDD(VPWR),
    .Y(_108_),
    .VSS(VGND),
    .A1(net5),
    .A2(_106_));
 sg13cmos5l_a22oi_1 _167_ (.Y(_109_),
    .B1(_106_),
    .B2(net5),
    .A2(_104_),
    .A1(\i[2] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _168_ (.B1(_109_),
    .VDD(VPWR),
    .Y(_110_),
    .VSS(VGND),
    .A1(_134_),
    .A2(_108_));
 sg13cmos5l_or2_1 _169_ (.VSS(VGND),
    .VDD(VPWR),
    .X(_111_),
    .B(_103_),
    .A(_122_));
 sg13cmos5l_xnor2_1 _170_ (.Y(_112_),
    .A(_122_),
    .B(_103_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _171_ (.A(\i[3] ),
    .B(_112_),
    .Y(_113_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _172_ (.B1(_110_),
    .VDD(VPWR),
    .Y(_114_),
    .VSS(VGND),
    .A1(\i[2] ),
    .A2(_104_));
 sg13cmos5l_nand2_1 _173_ (.Y(_115_),
    .A(_008_),
    .B(_111_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _174_ (.B(\ramp[4] ),
    .C(_111_),
    .A(_008_),
    .Y(_116_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _175_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_122_),
    .A2(net2),
    .Y(_026_),
    .B1(_130_));
 sg13cmos5l_o21ai_1 _176_ (.B1(_116_),
    .VDD(VPWR),
    .Y(_117_),
    .VSS(VGND),
    .A1(_113_),
    .A2(_114_));
 sg13cmos5l_a21oi_1 _177_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(\i[3] ),
    .A2(_112_),
    .Y(_118_),
    .B1(_117_));
 sg13cmos5l_o21ai_1 _178_ (.B1(\ramp[4] ),
    .VDD(VPWR),
    .Y(_119_),
    .VSS(VGND),
    .A1(_008_),
    .A2(_111_));
 sg13cmos5l_a21oi_1 _179_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_115_),
    .A2(_119_),
    .Y(_120_),
    .B1(_118_));
 sg13cmos5l_o21ai_1 _180_ (.B1(net13),
    .VDD(VPWR),
    .Y(_121_),
    .VSS(VGND),
    .A1(\ramp[4] ),
    .A2(_127_));
 sg13cmos5l_o21ai_1 _181_ (.B1(_101_),
    .VDD(VPWR),
    .Y(_002_),
    .VSS(VGND),
    .A1(_120_),
    .A2(_121_));
 sg13cmos5l_buf_1 _182_ (.A(_006_),
    .X(_009_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 _183_ (.A(_005_),
    .X(_011_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2b_1 _184_ (.A(net3),
    .B_N(net4),
    .Y(_131_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _185_ (.Y(_132_),
    .A(\phase[2] ),
    .B(_131_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _186_ (.A(ui_in[2]),
    .B(_132_),
    .Y(_133_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21o_1 _187_ (.A2(_132_),
    .A1(ui_in[3]),
    .B1(_133_),
    .X(_027_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _188_ (.Y(_028_),
    .B(\phase[2] ),
    .A_N(net4),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _189_ (.A(net3),
    .B(_028_),
    .Y(_029_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _190_ (.VDD(VPWR),
    .Y(uo_out[4]),
    .A(_008_),
    .VSS(VGND));
 sg13cmos5l_nor2b_1 _191_ (.A(\phase[2] ),
    .B_N(net4),
    .Y(_030_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _192_ (.Y(_031_),
    .B(net4),
    .A_N(\phase[2] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _193_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_028_),
    .A2(_031_),
    .Y(_032_),
    .B1(net3));
 sg13cmos5l_nor2b_1 _194_ (.A(ui_in[1]),
    .B_N(ui_in[2]),
    .Y(_033_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _195_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_131_),
    .A2(_033_),
    .Y(_034_),
    .B1(_032_));
 sg13cmos5l_nand3b_1 _196_ (.B(net4),
    .C(ui_in[2]),
    .Y(_035_),
    .VDD(VPWR),
    .VSS(VGND),
    .A_N(net3));
 sg13cmos5l_o21ai_1 _197_ (.B1(_031_),
    .VDD(VPWR),
    .Y(_036_),
    .VSS(VGND),
    .A1(ui_in[0]),
    .A2(_035_));
 sg13cmos5l_a21oi_1 _198_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(\i[0] ),
    .A2(_036_),
    .Y(_037_),
    .B1(net5));
 sg13cmos5l_nor2_1 _199_ (.A(_034_),
    .B(_037_),
    .Y(_038_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _200_ (.B(net5),
    .C(_036_),
    .A(\i[0] ),
    .Y(_039_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _201_ (.VDD(VPWR),
    .Y(_123_),
    .A(extra),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _202_ (.Y(_040_),
    .B(_039_),
    .A_N(_133_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_and2_1 _203_ (.A(\i[2] ),
    .B(\i[3] ),
    .X(_041_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _204_ (.B1(_041_),
    .VDD(VPWR),
    .Y(_042_),
    .VSS(VGND),
    .A1(_038_),
    .A2(_040_));
 sg13cmos5l_mux4_1 _205_ (.S0(_036_),
    .A0(\step[2] ),
    .A1(\step[3] ),
    .A2(\step[0] ),
    .A3(\step[1] ),
    .S1(_034_),
    .X(_043_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _206_ (.A0(_043_),
    .A1(\step[4] ),
    .S(_133_),
    .X(_044_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _207_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_042_),
    .A2(_044_),
    .Y(_045_),
    .B1(_027_));
 sg13cmos5l_nor2_1 _208_ (.A(\phase[2] ),
    .B(net4),
    .Y(_046_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _209_ (.B(net3),
    .C(_046_),
    .A(ui_in[2]),
    .Y(_047_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a221oi_1 _210_ (.VDD(VPWR),
    .VSS(VGND),
    .B2(ui_in[1]),
    .C1(_131_),
    .B1(_030_),
    .A1(ui_in[0]),
    .Y(_048_),
    .A2(_029_));
 sg13cmos5l_and2_1 _211_ (.A(_047_),
    .B(_048_),
    .X(_049_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _212_ (.VDD(VPWR),
    .Y(_124_),
    .A(_004_),
    .VSS(VGND));
 sg13cmos5l_and3_1 _213_ (.X(_050_),
    .A(_027_),
    .B(_042_),
    .C(_044_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor3_1 _214_ (.A(_045_),
    .B(_049_),
    .C(_050_),
    .Y(_051_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _215_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_047_),
    .A2(_048_),
    .Y(_052_),
    .B1(_127_));
 sg13cmos5l_a22oi_1 _216_ (.Y(_053_),
    .B1(_027_),
    .B2(_052_),
    .A2(_127_),
    .A1(cy),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _217_ (.Y(_054_),
    .B(_051_),
    .A_N(_053_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2b_1 _218_ (.A(_051_),
    .B_N(_053_),
    .Y(_055_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xnor2_1 _219_ (.Y(_056_),
    .A(_051_),
    .B(_053_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _220_ (.Y(_057_),
    .A(_125_),
    .B(_132_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _221_ (.B1(_057_),
    .VDD(VPWR),
    .Y(_058_),
    .VSS(VGND),
    .A1(\step[0] ),
    .A2(_132_));
 sg13cmos5l_xnor2_1 _222_ (.Y(_059_),
    .A(_056_),
    .B(_058_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _223_ (.VDD(VPWR),
    .Y(_125_),
    .A(\pred[0] ),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _224_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(\phase[2] ),
    .A2(_131_),
    .Y(_060_),
    .B1(\step[0] ));
 sg13cmos5l_nor2b_1 _225_ (.A(_060_),
    .B_N(_007_),
    .Y(_061_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _226_ (.B1(_061_),
    .VDD(VPWR),
    .Y(_062_),
    .VSS(VGND),
    .A1(_132_),
    .A2(_059_));
 sg13cmos5l_nand3b_1 _227_ (.B(_126_),
    .C(\i[2] ),
    .Y(_063_),
    .VDD(VPWR),
    .VSS(VGND),
    .A_N(_007_));
 sg13cmos5l_nand2_1 _228_ (.Y(_001_),
    .A(_062_),
    .B(_063_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _229_ (.Y(_064_),
    .A(\acc[4] ),
    .B(net1),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _230_ (.Y(_065_),
    .A(\acc[3] ),
    .B(\pred[9] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _231_ (.Y(_066_),
    .A(\pred[7] ),
    .B(\acc[1] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _232_ (.Y(_067_),
    .A(\pred[6] ),
    .B(\acc[0] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xor2_1 _233_ (.B(\acc[1] ),
    .A(\pred[7] ),
    .X(_068_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _234_ (.VDD(VPWR),
    .Y(uo_out[6]),
    .A(pwm),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _235_ (.Y(_069_),
    .B(_068_),
    .A_N(_067_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xnor2_1 _236_ (.Y(_070_),
    .A(\pred[8] ),
    .B(\acc[2] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _237_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_066_),
    .A2(_069_),
    .Y(_071_),
    .B1(_070_));
 sg13cmos5l_a21oi_1 _238_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(\pred[8] ),
    .A2(\acc[2] ),
    .Y(_072_),
    .B1(_071_));
 sg13cmos5l_xnor2_1 _239_ (.Y(_073_),
    .A(\acc[3] ),
    .B(\pred[9] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _240_ (.B1(_065_),
    .VDD(VPWR),
    .Y(_074_),
    .VSS(VGND),
    .A1(_072_),
    .A2(_073_));
 sg13cmos5l_nand2_1 _241_ (.Y(_075_),
    .A(\acc[4] ),
    .B(\pred[10] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xor2_1 _242_ (.B(\pred[10] ),
    .A(\acc[4] ),
    .X(_076_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _243_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_074_),
    .A2(_076_),
    .Y(_077_),
    .B1(net1));
 sg13cmos5l_o21ai_1 _244_ (.B1(_077_),
    .VDD(VPWR),
    .Y(_078_),
    .VSS(VGND),
    .A1(_074_),
    .A2(_076_));
 sg13cmos5l_inv_1 _245_ (.VDD(VPWR),
    .Y(_010_),
    .A(ui_in[4]),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _246_ (.Y(_025_),
    .A(_064_),
    .B(_078_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _247_ (.B1(_007_),
    .VDD(VPWR),
    .Y(_079_),
    .VSS(VGND),
    .A1(_125_),
    .A2(_132_));
 sg13cmos5l_a21oi_1 _248_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_132_),
    .A2(_059_),
    .Y(_080_),
    .B1(_079_));
 sg13cmos5l_nand3_1 _249_ (.B(\i[0] ),
    .C(\i[1] ),
    .A(\i[2] ),
    .Y(_081_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _250_ (.B(net5),
    .C(_041_),
    .A(\i[0] ),
    .Y(_082_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _251_ (.VDD(VPWR),
    .Y(_083_),
    .A(_082_),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _252_ (.Y(_017_),
    .B(_082_),
    .A_N(_007_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2b_1 _253_ (.A(_080_),
    .B_N(_017_),
    .Y(_000_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _254_ (.Y(_084_),
    .A(_008_),
    .B(net2),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _255_ (.B1(_084_),
    .VDD(VPWR),
    .Y(_024_),
    .VSS(VGND),
    .A1(\pred[15] ),
    .A2(net1));
 sg13cmos5l_nor3_1 _256_ (.A(\i[0] ),
    .B(net5),
    .C(\i[3] ),
    .Y(_126_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_or4_1 _257_ (.A(\phase[2] ),
    .B(\phase[1] ),
    .C(net4),
    .D(pend),
    .X(uo_out[5]),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _258_ (.B(_083_),
    .C(uo_out[5]),
    .A(_007_),
    .Y(_085_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _259_ (.B1(_083_),
    .VDD(VPWR),
    .Y(_086_),
    .VSS(VGND),
    .A1(net4),
    .A2(_085_));
 sg13cmos5l_nor3_1 _260_ (.A(net3),
    .B(_031_),
    .C(_085_),
    .Y(_087_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21o_1 _261_ (.A2(_086_),
    .A1(\phase[1] ),
    .B1(_087_),
    .X(_023_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xnor2_1 _262_ (.Y(_088_),
    .A(_072_),
    .B(_073_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _263_ (.Y(_089_),
    .A(\acc[3] ),
    .B(net1),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _264_ (.B1(_089_),
    .VDD(VPWR),
    .Y(_022_),
    .VSS(VGND),
    .A1(net1),
    .A2(_088_));
 sg13cmos5l_mux2_1 _265_ (.A0(\pred[13] ),
    .A1(uo_out[2]),
    .S(net2),
    .X(_021_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _266_ (.B(_069_),
    .C(_070_),
    .A(_066_),
    .Y(_090_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _267_ (.Y(_127_),
    .B(_126_),
    .A_N(\i[2] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _268_ (.Y(_091_),
    .B(_090_),
    .A_N(_071_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _269_ (.Y(_092_),
    .A(\acc[2] ),
    .B(net1),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _270_ (.B1(_092_),
    .VDD(VPWR),
    .Y(_020_),
    .VSS(VGND),
    .A1(net1),
    .A2(_091_));
 sg13cmos5l_nand2_1 _271_ (.Y(_093_),
    .A(\phase[0] ),
    .B(_082_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _272_ (.B1(_093_),
    .VDD(VPWR),
    .Y(_019_),
    .VSS(VGND),
    .A1(\phase[0] ),
    .A2(_085_));
 sg13cmos5l_xnor2_1 _273_ (.Y(_094_),
    .A(_067_),
    .B(_068_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _274_ (.A0(_094_),
    .A1(\acc[1] ),
    .S(net1),
    .X(_018_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _275_ (.Y(_016_),
    .B1(_075_),
    .B2(_077_),
    .A2(net2),
    .A1(_123_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _276_ (.A0(\pred[11] ),
    .A1(uo_out[0]),
    .S(net2),
    .X(_015_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _277_ (.B(_007_),
    .C(_128_),
    .A(\pred[6] ),
    .Y(_095_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_dfrbpq_1 _278_ (.RESET_B(net),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_002_),
    .Q(pwm),
    .CLK(clknet_4_14_0_clk));
 sg13cmos5l_tiehi _278__16 (.VDD(VPWR),
    .VSS(VGND),
    .L_HI(net));
 sg13cmos5l_dfrbpq_1 _279_ (.RESET_B(net12),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_134_),
    .Q(\i[0] ),
    .CLK(clknet_4_12_0_clk));
 sg13cmos5l_dfrbpq_1 _280_ (.RESET_B(net12),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_135_),
    .Q(\i[1] ),
    .CLK(clknet_4_9_0_clk));
 sg13cmos5l_dfrbpq_1 _281_ (.RESET_B(net12),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_136_),
    .Q(\i[2] ),
    .CLK(clknet_4_9_0_clk));
 sg13cmos5l_dfrbpq_1 _282_ (.RESET_B(net13),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_137_),
    .Q(\i[3] ),
    .CLK(clknet_4_9_0_clk));
 sg13cmos5l_dfrbpq_1 _283_ (.RESET_B(net13),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_138_),
    .Q(\ramp[4] ),
    .CLK(clknet_4_11_0_clk));
 sg13cmos5l_dfrbpq_1 _284_ (.RESET_B(net14),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_010_),
    .Q(_005_),
    .CLK(clknet_4_10_0_clk));
 sg13cmos5l_dfrbpq_1 _285_ (.RESET_B(net14),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_011_),
    .Q(_006_),
    .CLK(clknet_4_11_0_clk));
 sg13cmos5l_dfrbpq_1 _286_ (.RESET_B(net14),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_009_),
    .Q(_004_),
    .CLK(clknet_4_8_0_clk));
 sg13cmos5l_dfrbpq_1 _287_ (.RESET_B(net14),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_003_),
    .Q(pend),
    .CLK(clknet_4_11_0_clk));
 sg13cmos5l_dfrbpq_1 _288_ (.RESET_B(net8),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[1] ),
    .Q(\pred[0] ),
    .CLK(clknet_4_3_0_clk));
 sg13cmos5l_dfrbpq_1 _289_ (.RESET_B(net7),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[2] ),
    .Q(\pred[1] ),
    .CLK(clknet_4_6_0_clk));
 sg13cmos5l_dfrbpq_1 _290_ (.RESET_B(net7),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[3] ),
    .Q(\pred[2] ),
    .CLK(clknet_4_6_0_clk));
 sg13cmos5l_dfrbpq_1 _291_ (.RESET_B(net7),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[4] ),
    .Q(\pred[3] ),
    .CLK(clknet_4_4_0_clk));
 sg13cmos5l_dfrbpq_1 _292_ (.RESET_B(net7),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[5] ),
    .Q(\pred[4] ),
    .CLK(clknet_4_4_0_clk));
 sg13cmos5l_dfrbpq_1 _293_ (.RESET_B(net9),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[6] ),
    .Q(\pred[5] ),
    .CLK(clknet_4_4_0_clk));
 sg13cmos5l_dfrbpq_1 _294_ (.RESET_B(net9),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[7] ),
    .Q(\pred[6] ),
    .CLK(clknet_4_6_0_clk));
 sg13cmos5l_dfrbpq_1 _295_ (.RESET_B(net9),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[8] ),
    .Q(\pred[7] ),
    .CLK(clknet_4_5_0_clk));
 sg13cmos5l_dfrbpq_1 _296_ (.RESET_B(net9),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[9] ),
    .Q(\pred[8] ),
    .CLK(clknet_4_7_0_clk));
 sg13cmos5l_dfrbpq_1 _297_ (.RESET_B(net9),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[10] ),
    .Q(\pred[9] ),
    .CLK(clknet_4_5_0_clk));
 sg13cmos5l_dfrbpq_1 _298_ (.RESET_B(net10),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[11] ),
    .Q(\pred[10] ),
    .CLK(clknet_4_7_0_clk));
 sg13cmos5l_dfrbpq_1 _299_ (.RESET_B(net12),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[12] ),
    .Q(\pred[11] ),
    .CLK(clknet_4_14_0_clk));
 sg13cmos5l_dfrbpq_1 _300_ (.RESET_B(net12),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[13] ),
    .Q(\pred[12] ),
    .CLK(clknet_4_15_0_clk));
 sg13cmos5l_dfrbpq_1 _301_ (.RESET_B(net12),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[14] ),
    .Q(\pred[13] ),
    .CLK(clknet_4_13_0_clk));
 sg13cmos5l_dfrbpq_1 _302_ (.RESET_B(net10),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[15] ),
    .Q(\pred[14] ),
    .CLK(clknet_4_12_0_clk));
 sg13cmos5l_dfrbpq_1 _303_ (.RESET_B(net10),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_000_),
    .Q(\pred[15] ),
    .CLK(clknet_4_12_0_clk));
 sg13cmos5l_dfrbpq_1 _304_ (.RESET_B(net14),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[1] ),
    .Q(\step[0] ),
    .CLK(clknet_4_8_0_clk));
 sg13cmos5l_dfrbpq_1 _305_ (.RESET_B(net8),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[2] ),
    .Q(\step[1] ),
    .CLK(clknet_4_2_0_clk));
 sg13cmos5l_dfrbpq_1 _306_ (.RESET_B(net8),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[3] ),
    .Q(\step[2] ),
    .CLK(clknet_4_3_0_clk));
 sg13cmos5l_dfrbpq_1 _307_ (.RESET_B(net8),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[4] ),
    .Q(\step[3] ),
    .CLK(clknet_4_3_0_clk));
 sg13cmos5l_dfrbpq_1 _308_ (.RESET_B(net8),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[5] ),
    .Q(\step[4] ),
    .CLK(clknet_4_8_0_clk));
 sg13cmos5l_dfrbpq_1 _309_ (.RESET_B(net8),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[6] ),
    .Q(\step[5] ),
    .CLK(clknet_4_2_0_clk));
 sg13cmos5l_dfrbpq_1 _310_ (.RESET_B(net6),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[7] ),
    .Q(\step[6] ),
    .CLK(clknet_4_2_0_clk));
 sg13cmos5l_dfrbpq_1 _311_ (.RESET_B(net6),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[8] ),
    .Q(\step[7] ),
    .CLK(clknet_4_1_0_clk));
 sg13cmos5l_dfrbpq_1 _312_ (.RESET_B(net6),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[9] ),
    .Q(\step[8] ),
    .CLK(clknet_4_2_0_clk));
 sg13cmos5l_dfrbpq_1 _313_ (.RESET_B(net6),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[10] ),
    .Q(\step[9] ),
    .CLK(clknet_4_0_0_clk));
 sg13cmos5l_dfrbpq_1 _314_ (.RESET_B(net6),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[11] ),
    .Q(\step[10] ),
    .CLK(clknet_4_0_0_clk));
 sg13cmos5l_dfrbpq_1 _315_ (.RESET_B(net6),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[12] ),
    .Q(\step[11] ),
    .CLK(clknet_4_0_0_clk));
 sg13cmos5l_dfrbpq_1 _316_ (.RESET_B(net6),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[13] ),
    .Q(\step[12] ),
    .CLK(clknet_4_1_0_clk));
 sg13cmos5l_dfrbpq_1 _317_ (.RESET_B(net6),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[14] ),
    .Q(\step[13] ),
    .CLK(clknet_4_1_0_clk));
 sg13cmos5l_dfrbpq_1 _318_ (.RESET_B(net7),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[15] ),
    .Q(\step[14] ),
    .CLK(clknet_4_0_0_clk));
 sg13cmos5l_dfrbpq_1 _319_ (.RESET_B(net7),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_001_),
    .Q(\step[15] ),
    .CLK(clknet_4_1_0_clk));
 sg13cmos5l_dfrbpq_1 _320_ (.RESET_B(net11),
    .VSS(VGND),
    .VDD(VPWR),
    .D(cout),
    .Q(cy),
    .CLK(clknet_4_8_0_clk));
 sg13cmos5l_dfrbpq_1 _321_ (.RESET_B(net14),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_019_),
    .Q(\phase[0] ),
    .CLK(clknet_4_10_0_clk));
 sg13cmos5l_dfrbpq_1 _322_ (.RESET_B(net14),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_023_),
    .Q(\phase[1] ),
    .CLK(clknet_4_10_0_clk));
 sg13cmos5l_dfrbpq_1 _323_ (.RESET_B(net14),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_012_),
    .Q(\phase[2] ),
    .CLK(clknet_4_10_0_clk));
 sg13cmos5l_dfrbpq_1 _324_ (.RESET_B(net11),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_017_),
    .Q(_007_),
    .CLK(clknet_4_9_0_clk));
 sg13cmos5l_dfrbpq_1 _325_ (.RESET_B(net10),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_016_),
    .Q(extra),
    .CLK(clknet_4_13_0_clk));
 sg13cmos5l_dfrbpq_1 _326_ (.RESET_B(net10),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_014_),
    .Q(\acc[0] ),
    .CLK(clknet_4_6_0_clk));
 sg13cmos5l_dfrbpq_1 _327_ (.RESET_B(net9),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_018_),
    .Q(\acc[1] ),
    .CLK(clknet_4_4_0_clk));
 sg13cmos5l_dfrbpq_1 _328_ (.RESET_B(net9),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_020_),
    .Q(\acc[2] ),
    .CLK(clknet_4_5_0_clk));
 sg13cmos5l_dfrbpq_1 _329_ (.RESET_B(net9),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_022_),
    .Q(\acc[3] ),
    .CLK(clknet_4_7_0_clk));
 sg13cmos5l_dfrbpq_1 _330_ (.RESET_B(net10),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_025_),
    .Q(\acc[4] ),
    .CLK(clknet_4_13_0_clk));
 sg13cmos5l_dfrbpq_1 _331_ (.RESET_B(net13),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_015_),
    .Q(uo_out[0]),
    .CLK(clknet_4_14_0_clk));
 sg13cmos5l_dfrbpq_1 _332_ (.RESET_B(net13),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_013_),
    .Q(uo_out[1]),
    .CLK(clknet_4_15_0_clk));
 sg13cmos5l_dfrbpq_1 _333_ (.RESET_B(net12),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_021_),
    .Q(uo_out[2]),
    .CLK(clknet_4_15_0_clk));
 sg13cmos5l_dfrbpq_1 _334_ (.RESET_B(net13),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_026_),
    .Q(uo_out[3]),
    .CLK(clknet_4_14_0_clk));
 sg13cmos5l_dfrbpq_1 _335_ (.RESET_B(net10),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_024_),
    .Q(_008_),
    .CLK(clknet_4_12_0_clk));
 sg13cmos5l_buf_1 _337_ (.A(pwm),
    .X(uo_out[7]),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_0_clk (.X(clknet_0_clk),
    .A(clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_4_0_0_clk (.X(clknet_4_0_0_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_4_10_0_clk (.X(clknet_4_10_0_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_4_11_0_clk (.X(clknet_4_11_0_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_4_12_0_clk (.X(clknet_4_12_0_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_4_13_0_clk (.X(clknet_4_13_0_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_4_14_0_clk (.X(clknet_4_14_0_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_4_15_0_clk (.X(clknet_4_15_0_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_4_1_0_clk (.X(clknet_4_1_0_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_4_2_0_clk (.X(clknet_4_2_0_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_4_3_0_clk (.X(clknet_4_3_0_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_4_4_0_clk (.X(clknet_4_4_0_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_4_5_0_clk (.X(clknet_4_5_0_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_4_6_0_clk (.X(clknet_4_6_0_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_4_7_0_clk (.X(clknet_4_7_0_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_4_8_0_clk (.X(clknet_4_8_0_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_4_9_0_clk (.X(clknet_4_9_0_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 clkload0 (.VDD(VPWR),
    .A(clknet_4_3_0_clk),
    .VSS(VGND));
 sg13cmos5l_inv_1 clkload1 (.VDD(VPWR),
    .A(clknet_4_5_0_clk),
    .VSS(VGND));
 sg13cmos5l_inv_1 clkload2 (.VDD(VPWR),
    .A(clknet_4_7_0_clk),
    .VSS(VGND));
 sg13cmos5l_inv_1 clkload3 (.VDD(VPWR),
    .A(clknet_4_11_0_clk),
    .VSS(VGND));
 sg13cmos5l_inv_1 clkload4 (.VDD(VPWR),
    .A(clknet_4_13_0_clk),
    .VSS(VGND));
 sg13cmos5l_inv_1 clkload5 (.VDD(VPWR),
    .A(clknet_4_15_0_clk),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout1 (.A(net2),
    .X(net1),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout10 (.A(net11),
    .X(net10),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout11 (.A(net15),
    .X(net11),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout12 (.A(net15),
    .X(net12),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout13 (.A(net15),
    .X(net13),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout14 (.A(net15),
    .X(net14),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout15 (.A(rst_n),
    .X(net15),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout2 (.A(_129_),
    .X(net2),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout3 (.A(\phase[1] ),
    .X(net3),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout4 (.A(\phase[0] ),
    .X(net4),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout5 (.A(\i[1] ),
    .X(net5),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout6 (.A(net8),
    .X(net6),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout7 (.A(net8),
    .X(net7),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout8 (.A(net11),
    .X(net8),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout9 (.A(net11),
    .X(net9),
    .VDD(VPWR),
    .VSS(VGND));
endmodule
