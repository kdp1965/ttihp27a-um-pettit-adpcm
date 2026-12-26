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
 wire _139_;
 wire _140_;
 wire _141_;
 wire _142_;
 wire _143_;
 wire _144_;
 wire _145_;
 wire _146_;
 wire _147_;
 wire _148_;
 wire _149_;
 wire _150_;
 wire _151_;
 wire _152_;
 wire _153_;
 wire _154_;
 wire _155_;
 wire _156_;
 wire _157_;
 wire _158_;
 wire _159_;
 wire _160_;
 wire _161_;
 wire _162_;
 wire _163_;
 wire _164_;
 wire _165_;
 wire _166_;
 wire clknet_0_clk;
 wire \acc[0] ;
 wire \acc[1] ;
 wire \acc[2] ;
 wire \acc[3] ;
 wire \acc[4] ;
 wire cout;
 wire cy;
 wire extra;
 wire half;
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
 wire \step[0] ;
 wire \step[10] ;
 wire \step[11] ;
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
 wire net;
 wire clknet_3_0__leaf_clk;
 wire clknet_3_1__leaf_clk;
 wire clknet_3_2__leaf_clk;
 wire clknet_3_3__leaf_clk;
 wire clknet_3_4__leaf_clk;
 wire clknet_3_5__leaf_clk;
 wire clknet_3_6__leaf_clk;
 wire clknet_3_7__leaf_clk;

 sg13cmos5l_decap_8 FILLER_0_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_0_113 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_0_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_0_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_0_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_10_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_10_126 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_10_151 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_10_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_10_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_10_62 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_10_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_11_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_11_155 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_11_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_11_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_11_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_12_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_12_104 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_12_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_12_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_12_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_13_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_13_127 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_13_13 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_13_15 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_13_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_13_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_13_56 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_13_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_14_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_14_106 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_14_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_14_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_14_38 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_14_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_15_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_15_108 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_15_114 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_15_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_15_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_15_56 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_4 FILLER_15_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_1_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_1_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_1_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_1_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_1_89 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_2_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_2_106 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_2_108 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_2_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_2_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_2_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_2_74 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_3_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_3_159 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_3_166 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_3_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_4_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_4_150 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_4_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_4_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_4_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_4_81 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_4_83 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_5_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_5_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_5_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_4 FILLER_5_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_5_71 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_6_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_6_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_6_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_6_43 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_6_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_7_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_7_146 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_7_158 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_7_165 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_7_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_7_44 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_7_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_7_76 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_7_91 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_8_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_8_103 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_8_159 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_8_166 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_8_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_8_9 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_9_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_9_101 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_9_158 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_9_165 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_9_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_9_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _168_ (.VDD(VPWR),
    .Y(_157_),
    .A(net4),
    .VSS(VGND));
 sg13cmos5l_inv_1 _169_ (.VDD(VPWR),
    .Y(_158_),
    .A(extra),
    .VSS(VGND));
 sg13cmos5l_inv_1 _170_ (.VDD(VPWR),
    .Y(_014_),
    .A(ui_in[4]),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _171_ (.Y(_108_),
    .B(cy),
    .A_N(_166_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a221oi_1 _172_ (.VDD(VPWR),
    .VSS(VGND),
    .B2(_108_),
    .C1(_104_),
    .B1(_107_),
    .A1(_092_),
    .Y(_109_),
    .A2(_103_));
 sg13cmos5l_a221oi_1 _173_ (.VDD(VPWR),
    .VSS(VGND),
    .B2(_106_),
    .C1(_101_),
    .B1(_105_),
    .A1(_092_),
    .Y(_110_),
    .A2(_102_));
 sg13cmos5l_nand2b_1 _174_ (.Y(_111_),
    .B(_070_),
    .A_N(\pred[0] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _175_ (.B1(_111_),
    .VDD(VPWR),
    .Y(_112_),
    .VSS(VGND),
    .A1(\step[0] ),
    .A2(_070_));
 sg13cmos5l_nor2b_1 _176_ (.A(_109_),
    .B_N(_112_),
    .Y(_113_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _177_ (.B1(_112_),
    .VDD(VPWR),
    .Y(_114_),
    .VSS(VGND),
    .A1(_109_),
    .A2(_110_));
 sg13cmos5l_or3_1 _178_ (.A(_109_),
    .B(_110_),
    .C(_112_),
    .X(_115_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _179_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_114_),
    .A2(_115_),
    .Y(_116_),
    .B1(_070_));
 sg13cmos5l_o21ai_1 _180_ (.B1(net3),
    .VDD(VPWR),
    .Y(_117_),
    .VSS(VGND),
    .A1(\step[0] ),
    .A2(_069_));
 sg13cmos5l_nand2_1 _181_ (.Y(_163_),
    .A(\i[1] ),
    .B(\i[0] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_or4_1 _182_ (.A(\i[1] ),
    .B(\i[0] ),
    .C(net3),
    .D(_164_),
    .X(_118_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _183_ (.B1(_118_),
    .VDD(VPWR),
    .Y(_003_),
    .VSS(VGND),
    .A1(_116_),
    .A2(_117_));
 sg13cmos5l_nand2_1 _184_ (.Y(_119_),
    .A(_011_),
    .B(net2),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _185_ (.B1(_119_),
    .VDD(VPWR),
    .Y(_023_),
    .VSS(VGND),
    .A1(\pred[10] ),
    .A2(net2));
 sg13cmos5l_a21oi_1 _186_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_114_),
    .A2(_115_),
    .Y(_120_),
    .B1(_069_));
 sg13cmos5l_o21ai_1 _187_ (.B1(net3),
    .VDD(VPWR),
    .Y(_121_),
    .VSS(VGND),
    .A1(\pred[0] ),
    .A2(_070_));
 sg13cmos5l_xor2_1 _188_ (.B(\i[0] ),
    .A(\i[1] ),
    .X(_001_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _189_ (.A(net3),
    .B(_036_),
    .Y(_122_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _190_ (.Y(_123_),
    .A(_001_),
    .B(_122_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _191_ (.B1(_123_),
    .VDD(VPWR),
    .Y(_002_),
    .VSS(VGND),
    .A1(_120_),
    .A2(_121_));
 sg13cmos5l_nand2_1 _192_ (.Y(_164_),
    .A(_157_),
    .B(\i[2] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _193_ (.Y(_022_),
    .B(_037_),
    .A_N(net3),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _194_ (.A0(\pred[8] ),
    .A1(uo_out[1]),
    .S(net2),
    .X(_021_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _195_ (.B(_046_),
    .C(_047_),
    .A(_043_),
    .Y(_124_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _196_ (.Y(_125_),
    .B(_124_),
    .A_N(_048_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _197_ (.Y(_126_),
    .A(\acc[2] ),
    .B(net1),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _198_ (.B1(_126_),
    .VDD(VPWR),
    .Y(_020_),
    .VSS(VGND),
    .A1(net1),
    .A2(_125_));
 sg13cmos5l_a22oi_1 _199_ (.Y(_019_),
    .B1(_052_),
    .B2(_054_),
    .A2(net1),
    .A1(_158_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _200_ (.Y(_127_),
    .A(_008_),
    .B(net2),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _201_ (.B1(_127_),
    .VDD(VPWR),
    .Y(_018_),
    .VSS(VGND),
    .A1(\pred[9] ),
    .A2(net2));
 sg13cmos5l_nand3_1 _202_ (.B(net3),
    .C(_033_),
    .A(\pred[2] ),
    .Y(_128_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _203_ (.Y(_165_),
    .A(net4),
    .B(_163_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xnor2_1 _204_ (.Y(_017_),
    .A(\acc[0] ),
    .B(_128_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor3_1 _205_ (.A(\i[3] ),
    .B(\i[2] ),
    .C(_163_),
    .Y(_129_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21o_1 _206_ (.A2(_163_),
    .A1(\i[2] ),
    .B1(_129_),
    .X(_016_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xnor2_1 _207_ (.Y(_015_),
    .A(half),
    .B(_035_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand4_1 _208_ (.B(net3),
    .C(_038_),
    .A(_160_),
    .Y(_130_),
    .VDD(VPWR),
    .VSS(VGND),
    .D(_039_));
 sg13cmos5l_a22oi_1 _209_ (.Y(_131_),
    .B1(_130_),
    .B2(pend),
    .A2(_162_),
    .A1(_007_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _210_ (.VDD(VPWR),
    .Y(_005_),
    .A(_131_),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _211_ (.A(_110_),
    .B(_113_),
    .Y(cout),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_or2_1 _212_ (.VSS(VGND),
    .VDD(VPWR),
    .X(_132_),
    .B(net11),
    .A(pwm));
 sg13cmos5l_nand2b_1 _213_ (.Y(_133_),
    .B(net7),
    .A_N(_033_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _214_ (.B1(_165_),
    .VDD(VPWR),
    .Y(_032_),
    .VSS(VGND),
    .A1(_163_),
    .A2(_164_));
 sg13cmos5l_nand3_1 _215_ (.B(extra),
    .C(uo_out[1]),
    .A(uo_out[0]),
    .Y(_134_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xnor2_1 _216_ (.Y(_135_),
    .A(uo_out[2]),
    .B(_134_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xnor2_1 _217_ (.Y(_136_),
    .A(\i[2] ),
    .B(half),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _218_ (.Y(_137_),
    .A(_135_),
    .B(_136_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21o_1 _219_ (.A2(extra),
    .A1(uo_out[0]),
    .B1(uo_out[1]),
    .X(_138_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _220_ (.Y(_139_),
    .A(_134_),
    .B(_138_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xnor2_1 _221_ (.Y(_140_),
    .A(uo_out[0]),
    .B(extra),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _222_ (.Y(_141_),
    .B1(_140_),
    .B2(\i[0] ),
    .A2(_139_),
    .A1(\i[1] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _223_ (.B1(_137_),
    .VDD(VPWR),
    .Y(_142_),
    .VSS(VGND),
    .A1(\i[1] ),
    .A2(_139_));
 sg13cmos5l_nor2_1 _224_ (.A(_141_),
    .B(_142_),
    .Y(_143_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor4_1 _225_ (.A(net4),
    .B(\i[2] ),
    .C(\i[1] ),
    .D(\i[0] ),
    .Y(_166_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _226_ (.A(_135_),
    .B(_136_),
    .Y(_144_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _227_ (.A(_143_),
    .B(_144_),
    .Y(_145_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _228_ (.B1(half),
    .VDD(VPWR),
    .Y(_146_),
    .VSS(VGND),
    .A1(\i[3] ),
    .A2(\i[2] ));
 sg13cmos5l_nand3_1 _229_ (.B(_164_),
    .C(_036_),
    .A(half),
    .Y(_147_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _230_ (.B1(_147_),
    .VDD(VPWR),
    .Y(_148_),
    .VSS(VGND),
    .A1(_157_),
    .A2(half));
 sg13cmos5l_o21ai_1 _231_ (.B1(_011_),
    .VDD(VPWR),
    .Y(_149_),
    .VSS(VGND),
    .A1(_008_),
    .A2(_134_));
 sg13cmos5l_nand2b_1 _232_ (.Y(_150_),
    .B(_148_),
    .A_N(_149_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _233_ (.B1(_150_),
    .VDD(VPWR),
    .Y(_151_),
    .VSS(VGND),
    .A1(uo_out[4]),
    .A2(_146_));
 sg13cmos5l_nand3b_1 _234_ (.B(uo_out[2]),
    .C(uo_out[3]),
    .Y(_152_),
    .VDD(VPWR),
    .VSS(VGND),
    .A_N(_134_));
 sg13cmos5l_o21ai_1 _235_ (.B1(_151_),
    .VDD(VPWR),
    .Y(_153_),
    .VSS(VGND),
    .A1(_148_),
    .A2(_152_));
 sg13cmos5l_nor2b_1 _236_ (.A(half),
    .B_N(_166_),
    .Y(_033_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _237_ (.B1(_149_),
    .VDD(VPWR),
    .Y(_154_),
    .VSS(VGND),
    .A1(uo_out[4]),
    .A2(_146_));
 sg13cmos5l_a21oi_1 _238_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_148_),
    .A2(_152_),
    .Y(_155_),
    .B1(_154_));
 sg13cmos5l_a221oi_1 _239_ (.VDD(VPWR),
    .VSS(VGND),
    .B2(_145_),
    .C1(_155_),
    .B1(_153_),
    .A1(uo_out[4]),
    .Y(_156_),
    .A2(_146_));
 sg13cmos5l_o21ai_1 _240_ (.B1(_132_),
    .VDD(VPWR),
    .Y(_004_),
    .VSS(VGND),
    .A1(_133_),
    .A2(_156_));
 sg13cmos5l_buf_1 _241_ (.A(_009_),
    .X(_012_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 _242_ (.A(_006_),
    .X(_013_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _243_ (.Y(_034_),
    .A(net3),
    .B(_033_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _244_ (.A0(\pred[7] ),
    .A1(uo_out[0]),
    .S(net2),
    .X(_031_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _245_ (.B(\i[1] ),
    .C(\i[0] ),
    .A(net4),
    .Y(_035_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _246_ (.VDD(VPWR),
    .Y(_159_),
    .A(\i[1] ),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _247_ (.Y(_036_),
    .B(net4),
    .A_N(\i[2] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_or2_1 _248_ (.VSS(VGND),
    .VDD(VPWR),
    .X(_037_),
    .B(_036_),
    .A(_163_));
 sg13cmos5l_inv_1 _249_ (.VDD(VPWR),
    .Y(_038_),
    .A(_037_),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _250_ (.A(\phase[0] ),
    .B(\phase[1] ),
    .Y(_039_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _251_ (.B(_161_),
    .C(_039_),
    .A(_160_),
    .Y(uo_out[5]),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _252_ (.B(_038_),
    .C(uo_out[5]),
    .A(_010_),
    .Y(_040_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _253_ (.Y(_041_),
    .A(\phase[0] ),
    .B(_037_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _254_ (.B1(_041_),
    .VDD(VPWR),
    .Y(_030_),
    .VSS(VGND),
    .A1(\phase[0] ),
    .A2(_040_));
 sg13cmos5l_nand2_1 _255_ (.Y(_042_),
    .A(\pred[5] ),
    .B(\acc[3] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _256_ (.Y(_043_),
    .A(\pred[3] ),
    .B(\acc[1] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _257_ (.VDD(VPWR),
    .Y(_160_),
    .A(\phase[2] ),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _258_ (.Y(_044_),
    .A(\pred[2] ),
    .B(\acc[0] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xor2_1 _259_ (.B(\acc[1] ),
    .A(\pred[3] ),
    .X(_045_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _260_ (.Y(_046_),
    .B(_045_),
    .A_N(_044_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xnor2_1 _261_ (.Y(_047_),
    .A(\pred[4] ),
    .B(\acc[2] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _262_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_043_),
    .A2(_046_),
    .Y(_048_),
    .B1(_047_));
 sg13cmos5l_a21oi_1 _263_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(\pred[4] ),
    .A2(\acc[2] ),
    .Y(_049_),
    .B1(_048_));
 sg13cmos5l_xnor2_1 _264_ (.Y(_050_),
    .A(\pred[5] ),
    .B(\acc[3] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _265_ (.B1(_042_),
    .VDD(VPWR),
    .Y(_051_),
    .VSS(VGND),
    .A1(_049_),
    .A2(_050_));
 sg13cmos5l_nand2_1 _266_ (.Y(_052_),
    .A(\acc[4] ),
    .B(\pred[6] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xor2_1 _267_ (.B(\pred[6] ),
    .A(\acc[4] ),
    .X(_053_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _268_ (.VDD(VPWR),
    .Y(_000_),
    .A(\i[0] ),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _269_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_051_),
    .A2(_053_),
    .Y(_054_),
    .B1(net1));
 sg13cmos5l_o21ai_1 _270_ (.B1(_054_),
    .VDD(VPWR),
    .Y(_055_),
    .VSS(VGND),
    .A1(_051_),
    .A2(_053_));
 sg13cmos5l_nand2_1 _271_ (.Y(_056_),
    .A(\acc[4] ),
    .B(net2),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _272_ (.Y(_029_),
    .A(_055_),
    .B(_056_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2b_1 _273_ (.A(\phase[0] ),
    .B_N(\phase[1] ),
    .Y(_057_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2b_1 _274_ (.A(\phase[1] ),
    .B_N(\phase[0] ),
    .Y(_058_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _275_ (.Y(_059_),
    .B(\phase[0] ),
    .A_N(\phase[1] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2b_1 _276_ (.A(\phase[2] ),
    .B_N(\phase[0] ),
    .Y(_060_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _277_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_160_),
    .A2(_058_),
    .Y(_061_),
    .B1(_057_));
 sg13cmos5l_nand2_1 _278_ (.Y(_062_),
    .A(\phase[1] ),
    .B(_037_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _279_ (.VDD(VPWR),
    .Y(_161_),
    .A(pend),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _280_ (.B1(_062_),
    .VDD(VPWR),
    .Y(_028_),
    .VSS(VGND),
    .A1(_040_),
    .A2(_061_));
 sg13cmos5l_xnor2_1 _281_ (.Y(_063_),
    .A(\phase[0] ),
    .B(\phase[2] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_or3_1 _282_ (.A(_040_),
    .B(_058_),
    .C(_063_),
    .X(_064_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _283_ (.B1(_064_),
    .VDD(VPWR),
    .Y(_027_),
    .VSS(VGND),
    .A1(_160_),
    .A2(_038_));
 sg13cmos5l_xnor2_1 _284_ (.Y(_065_),
    .A(_049_),
    .B(_050_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _285_ (.Y(_066_),
    .A(\acc[3] ),
    .B(net1),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _286_ (.B1(_066_),
    .VDD(VPWR),
    .Y(_026_),
    .VSS(VGND),
    .A1(net1),
    .A2(_065_));
 sg13cmos5l_mux2_1 _287_ (.A0(\pred[11] ),
    .A1(uo_out[4]),
    .S(_034_),
    .X(_025_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xor2_1 _288_ (.B(_045_),
    .A(_044_),
    .X(_067_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _289_ (.Y(_068_),
    .A(\acc[1] ),
    .B(net1),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _290_ (.VDD(VPWR),
    .Y(uo_out[3]),
    .A(_011_),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _291_ (.B1(_068_),
    .VDD(VPWR),
    .Y(_024_),
    .VSS(VGND),
    .A1(net1),
    .A2(_067_));
 sg13cmos5l_nor2_1 _292_ (.A(_160_),
    .B(_059_),
    .Y(_069_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _293_ (.Y(_070_),
    .A(\phase[2] ),
    .B(_058_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2b_1 _294_ (.A(ui_in[1]),
    .B_N(ui_in[2]),
    .Y(_071_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _295_ (.A(\phase[1] ),
    .B(_063_),
    .Y(_072_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _296_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_069_),
    .A2(_071_),
    .Y(_073_),
    .B1(_072_));
 sg13cmos5l_a21o_1 _297_ (.A2(_071_),
    .A1(_069_),
    .B1(_072_),
    .X(_074_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2b_1 _298_ (.A(ui_in[0]),
    .B_N(ui_in[2]),
    .Y(_075_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _299_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_058_),
    .A2(_075_),
    .Y(_076_),
    .B1(_060_));
 sg13cmos5l_nand2b_1 _300_ (.Y(_077_),
    .B(\i[0] ),
    .A_N(_076_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _301_ (.VDD(VPWR),
    .Y(uo_out[2]),
    .A(_008_),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _302_ (.B1(_159_),
    .VDD(VPWR),
    .Y(_078_),
    .VSS(VGND),
    .A1(_073_),
    .A2(_077_));
 sg13cmos5l_nand2_1 _303_ (.Y(_079_),
    .A(_073_),
    .B(_077_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _304_ (.A(ui_in[2]),
    .B(_070_),
    .Y(_080_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_or2_1 _305_ (.VSS(VGND),
    .VDD(VPWR),
    .X(_081_),
    .B(_080_),
    .A(\i[2] ));
 sg13cmos5l_a21o_1 _306_ (.A2(_079_),
    .A1(_078_),
    .B1(_081_),
    .X(_082_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _307_ (.Y(_083_),
    .B(_080_),
    .A_N(\step[4] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _308_ (.A0(\step[1] ),
    .A1(\step[0] ),
    .S(_076_),
    .X(_084_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _309_ (.A(_074_),
    .B(_084_),
    .Y(_085_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _310_ (.A0(\step[3] ),
    .A1(\step[2] ),
    .S(_076_),
    .X(_086_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _311_ (.A(_073_),
    .B(_086_),
    .Y(_087_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _312_ (.VDD(VPWR),
    .Y(_162_),
    .A(_006_),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _313_ (.A0(_084_),
    .A1(_086_),
    .S(_074_),
    .X(_088_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_or3_1 _314_ (.A(_080_),
    .B(_085_),
    .C(_087_),
    .X(_089_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _315_ (.Y(_090_),
    .A(\step[4] ),
    .B(_080_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _316_ (.B1(_083_),
    .VDD(VPWR),
    .Y(_091_),
    .VSS(VGND),
    .A1(_080_),
    .A2(_088_));
 sg13cmos5l_a21o_1 _317_ (.A2(_082_),
    .A1(net4),
    .B1(_091_),
    .X(_092_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _318_ (.B(ui_in[2]),
    .C(_057_),
    .A(_160_),
    .Y(_093_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _319_ (.B(ui_in[0]),
    .C(_039_),
    .A(\phase[2] ),
    .Y(_094_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _320_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(ui_in[1]),
    .A2(_060_),
    .Y(_095_),
    .B1(_058_));
 sg13cmos5l_nand3_1 _321_ (.B(_094_),
    .C(_095_),
    .A(_093_),
    .Y(_096_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _322_ (.VDD(VPWR),
    .Y(_097_),
    .A(_096_),
    .VSS(VGND));
 sg13cmos5l_inv_1 _323_ (.VDD(VPWR),
    .Y(uo_out[6]),
    .A(pwm),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _324_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(ui_in[3]),
    .A2(_070_),
    .Y(_098_),
    .B1(_080_));
 sg13cmos5l_and2_1 _325_ (.A(_096_),
    .B(_098_),
    .X(_099_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _326_ (.Y(_100_),
    .A(_096_),
    .B(_098_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a221oi_1 _327_ (.VDD(VPWR),
    .VSS(VGND),
    .B2(_090_),
    .C1(_100_),
    .B1(_089_),
    .A1(net4),
    .Y(_101_),
    .A2(_082_));
 sg13cmos5l_nor2_1 _328_ (.A(_097_),
    .B(_098_),
    .Y(_102_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _329_ (.VDD(VPWR),
    .Y(_103_),
    .A(_102_),
    .VSS(VGND));
 sg13cmos5l_a221oi_1 _330_ (.VDD(VPWR),
    .VSS(VGND),
    .B2(_090_),
    .C1(_099_),
    .B1(_089_),
    .A1(net4),
    .Y(_104_),
    .A2(_082_));
 sg13cmos5l_o21ai_1 _331_ (.B1(_166_),
    .VDD(VPWR),
    .Y(_105_),
    .VSS(VGND),
    .A1(_097_),
    .A2(_098_));
 sg13cmos5l_or2_1 _332_ (.VSS(VGND),
    .VDD(VPWR),
    .X(_106_),
    .B(_166_),
    .A(cy));
 sg13cmos5l_nand2_1 _333_ (.Y(_107_),
    .A(_166_),
    .B(_102_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_dfrbpq_1 _334_ (.RESET_B(net10),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_032_),
    .Q(\i[3] ),
    .CLK(clknet_3_4__leaf_clk));
 sg13cmos5l_dfrbpq_1 _335_ (.RESET_B(net10),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_016_),
    .Q(\i[2] ),
    .CLK(clknet_3_4__leaf_clk));
 sg13cmos5l_dfrbpq_1 _336_ (.RESET_B(net7),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_015_),
    .Q(half),
    .CLK(clknet_3_6__leaf_clk));
 sg13cmos5l_dfrbpq_1 _337_ (.RESET_B(net),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_004_),
    .Q(pwm),
    .CLK(clknet_3_7__leaf_clk));
 sg13cmos5l_tiehi _337__14 (.VDD(VPWR),
    .VSS(VGND),
    .L_HI(net));
 sg13cmos5l_dfrbpq_1 _338_ (.RESET_B(net7),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_000_),
    .Q(\i[0] ),
    .CLK(clknet_3_6__leaf_clk));
 sg13cmos5l_dfrbpq_1 _339_ (.RESET_B(net7),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_001_),
    .Q(\i[1] ),
    .CLK(clknet_3_1__leaf_clk));
 sg13cmos5l_dfrbpq_1 _340_ (.RESET_B(net10),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_014_),
    .Q(_009_),
    .CLK(clknet_3_5__leaf_clk));
 sg13cmos5l_dfrbpq_1 _341_ (.RESET_B(net11),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_012_),
    .Q(_006_),
    .CLK(clknet_3_5__leaf_clk));
 sg13cmos5l_dfrbpq_1 _342_ (.RESET_B(net11),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_013_),
    .Q(_007_),
    .CLK(clknet_3_5__leaf_clk));
 sg13cmos5l_dfrbpq_1 _343_ (.RESET_B(net11),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_005_),
    .Q(pend),
    .CLK(clknet_3_5__leaf_clk));
 sg13cmos5l_dfrbpq_1 _344_ (.RESET_B(net6),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[1] ),
    .Q(\pred[0] ),
    .CLK(clknet_3_1__leaf_clk));
 sg13cmos5l_dfrbpq_1 _345_ (.RESET_B(net6),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[2] ),
    .Q(\pred[1] ),
    .CLK(clknet_3_0__leaf_clk));
 sg13cmos5l_dfrbpq_1 _346_ (.RESET_B(net6),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[3] ),
    .Q(\pred[2] ),
    .CLK(clknet_3_2__leaf_clk));
 sg13cmos5l_dfrbpq_1 _347_ (.RESET_B(net6),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[4] ),
    .Q(\pred[3] ),
    .CLK(clknet_3_2__leaf_clk));
 sg13cmos5l_dfrbpq_1 _348_ (.RESET_B(net6),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[5] ),
    .Q(\pred[4] ),
    .CLK(clknet_3_2__leaf_clk));
 sg13cmos5l_dfrbpq_1 _349_ (.RESET_B(net7),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[6] ),
    .Q(\pred[5] ),
    .CLK(clknet_3_3__leaf_clk));
 sg13cmos5l_dfrbpq_1 _350_ (.RESET_B(net7),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[7] ),
    .Q(\pred[6] ),
    .CLK(clknet_3_3__leaf_clk));
 sg13cmos5l_dfrbpq_1 _351_ (.RESET_B(net11),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[8] ),
    .Q(\pred[7] ),
    .CLK(clknet_3_7__leaf_clk));
 sg13cmos5l_dfrbpq_1 _352_ (.RESET_B(net11),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[9] ),
    .Q(\pred[8] ),
    .CLK(clknet_3_7__leaf_clk));
 sg13cmos5l_dfrbpq_1 _353_ (.RESET_B(net12),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[10] ),
    .Q(\pred[9] ),
    .CLK(clknet_3_7__leaf_clk));
 sg13cmos5l_dfrbpq_1 _354_ (.RESET_B(net12),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pred[11] ),
    .Q(\pred[10] ),
    .CLK(clknet_3_6__leaf_clk));
 sg13cmos5l_dfrbpq_1 _355_ (.RESET_B(net7),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_002_),
    .Q(\pred[11] ),
    .CLK(clknet_3_3__leaf_clk));
 sg13cmos5l_dfrbpq_1 _356_ (.RESET_B(net10),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[1] ),
    .Q(\step[0] ),
    .CLK(clknet_3_4__leaf_clk));
 sg13cmos5l_dfrbpq_1 _357_ (.RESET_B(net10),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[2] ),
    .Q(\step[1] ),
    .CLK(clknet_3_4__leaf_clk));
 sg13cmos5l_dfrbpq_1 _358_ (.RESET_B(net9),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[3] ),
    .Q(\step[2] ),
    .CLK(clknet_3_4__leaf_clk));
 sg13cmos5l_dfrbpq_1 _359_ (.RESET_B(net9),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[4] ),
    .Q(\step[3] ),
    .CLK(clknet_3_1__leaf_clk));
 sg13cmos5l_dfrbpq_1 _360_ (.RESET_B(net9),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[5] ),
    .Q(\step[4] ),
    .CLK(clknet_3_1__leaf_clk));
 sg13cmos5l_dfrbpq_1 _361_ (.RESET_B(net5),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[6] ),
    .Q(\step[5] ),
    .CLK(clknet_3_1__leaf_clk));
 sg13cmos5l_dfrbpq_1 _362_ (.RESET_B(net5),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[7] ),
    .Q(\step[6] ),
    .CLK(clknet_3_0__leaf_clk));
 sg13cmos5l_dfrbpq_1 _363_ (.RESET_B(net5),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[8] ),
    .Q(\step[7] ),
    .CLK(clknet_3_0__leaf_clk));
 sg13cmos5l_dfrbpq_1 _364_ (.RESET_B(net5),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[9] ),
    .Q(\step[8] ),
    .CLK(clknet_3_0__leaf_clk));
 sg13cmos5l_dfrbpq_1 _365_ (.RESET_B(net5),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[10] ),
    .Q(\step[9] ),
    .CLK(clknet_3_1__leaf_clk));
 sg13cmos5l_dfrbpq_1 _366_ (.RESET_B(net5),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\step[11] ),
    .Q(\step[10] ),
    .CLK(clknet_3_0__leaf_clk));
 sg13cmos5l_dfrbpq_1 _367_ (.RESET_B(net5),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_003_),
    .Q(\step[11] ),
    .CLK(clknet_3_0__leaf_clk));
 sg13cmos5l_dfrbpq_1 _368_ (.RESET_B(net5),
    .VSS(VGND),
    .VDD(VPWR),
    .D(cout),
    .Q(cy),
    .CLK(clknet_3_0__leaf_clk));
 sg13cmos5l_dfrbpq_1 _369_ (.RESET_B(net10),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_030_),
    .Q(\phase[0] ),
    .CLK(clknet_3_4__leaf_clk));
 sg13cmos5l_dfrbpq_1 _370_ (.RESET_B(net10),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_028_),
    .Q(\phase[1] ),
    .CLK(clknet_3_4__leaf_clk));
 sg13cmos5l_dfrbpq_1 _371_ (.RESET_B(net10),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_027_),
    .Q(\phase[2] ),
    .CLK(clknet_3_5__leaf_clk));
 sg13cmos5l_dfrbpq_1 _372_ (.RESET_B(net13),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_022_),
    .Q(_010_),
    .CLK(clknet_3_5__leaf_clk));
 sg13cmos5l_dfrbpq_1 _373_ (.RESET_B(net7),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_019_),
    .Q(extra),
    .CLK(clknet_3_6__leaf_clk));
 sg13cmos5l_dfrbpq_1 _374_ (.RESET_B(net6),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_017_),
    .Q(\acc[0] ),
    .CLK(clknet_3_3__leaf_clk));
 sg13cmos5l_dfrbpq_1 _375_ (.RESET_B(net6),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_024_),
    .Q(\acc[1] ),
    .CLK(clknet_3_2__leaf_clk));
 sg13cmos5l_dfrbpq_1 _376_ (.RESET_B(net6),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_020_),
    .Q(\acc[2] ),
    .CLK(clknet_3_2__leaf_clk));
 sg13cmos5l_dfrbpq_1 _377_ (.RESET_B(net8),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_026_),
    .Q(\acc[3] ),
    .CLK(clknet_3_2__leaf_clk));
 sg13cmos5l_dfrbpq_1 _378_ (.RESET_B(net8),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_029_),
    .Q(\acc[4] ),
    .CLK(clknet_3_3__leaf_clk));
 sg13cmos5l_dfrbpq_1 _379_ (.RESET_B(net11),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_031_),
    .Q(uo_out[0]),
    .CLK(clknet_3_7__leaf_clk));
 sg13cmos5l_dfrbpq_1 _380_ (.RESET_B(net11),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_021_),
    .Q(uo_out[1]),
    .CLK(clknet_3_7__leaf_clk));
 sg13cmos5l_dfrbpq_1 _381_ (.RESET_B(net12),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_018_),
    .Q(_008_),
    .CLK(clknet_3_6__leaf_clk));
 sg13cmos5l_dfrbpq_1 _382_ (.RESET_B(net12),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_023_),
    .Q(_011_),
    .CLK(clknet_3_3__leaf_clk));
 sg13cmos5l_dfrbpq_1 _383_ (.RESET_B(net12),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_025_),
    .Q(uo_out[4]),
    .CLK(clknet_3_6__leaf_clk));
 sg13cmos5l_buf_1 _385_ (.A(pwm),
    .X(uo_out[7]),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_0_clk (.X(clknet_0_clk),
    .A(clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_3_0__f_clk (.X(clknet_3_0__leaf_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_3_1__f_clk (.X(clknet_3_1__leaf_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_3_2__f_clk (.X(clknet_3_2__leaf_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_3_3__f_clk (.X(clknet_3_3__leaf_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_3_4__f_clk (.X(clknet_3_4__leaf_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_3_5__f_clk (.X(clknet_3_5__leaf_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_3_6__f_clk (.X(clknet_3_6__leaf_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_3_7__f_clk (.X(clknet_3_7__leaf_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 clkload0 (.VDD(VPWR),
    .A(clknet_3_1__leaf_clk),
    .VSS(VGND));
 sg13cmos5l_inv_1 clkload1 (.VDD(VPWR),
    .A(clknet_3_2__leaf_clk),
    .VSS(VGND));
 sg13cmos5l_inv_1 clkload2 (.VDD(VPWR),
    .A(clknet_3_3__leaf_clk),
    .VSS(VGND));
 sg13cmos5l_inv_1 clkload3 (.VDD(VPWR),
    .A(clknet_3_5__leaf_clk),
    .VSS(VGND));
 sg13cmos5l_inv_1 clkload4 (.VDD(VPWR),
    .A(clknet_3_6__leaf_clk),
    .VSS(VGND));
 sg13cmos5l_inv_1 clkload5 (.VDD(VPWR),
    .A(clknet_3_7__leaf_clk),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout1 (.A(net2),
    .X(net1),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout10 (.A(net13),
    .X(net10),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout11 (.A(net12),
    .X(net11),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout12 (.A(net13),
    .X(net12),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout13 (.A(rst_n),
    .X(net13),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout2 (.A(_034_),
    .X(net2),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout3 (.A(_010_),
    .X(net3),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout4 (.A(\i[3] ),
    .X(net4),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout5 (.A(net9),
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
 sg13cmos5l_buf_1 fanout8 (.A(net9),
    .X(net8),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout9 (.A(net13),
    .X(net9),
    .VDD(VPWR),
    .VSS(VGND));
endmodule
