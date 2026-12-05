module doorbell_chip (btn_in,
    clk,
    led_blink,
    rst_n,
    sleep_led,
    seg_out);
 input btn_in;
 input clk;
 output led_blink;
 input rst_n;
 output sleep_led;
 output [6:0] seg_out;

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
 wire _167_;
 wire _168_;
 wire _169_;
 wire _170_;
 wire _171_;
 wire _172_;
 wire _173_;
 wire _174_;
 wire _175_;
 wire _176_;
 wire _177_;
 wire _178_;
 wire _179_;
 wire _180_;
 wire _181_;
 wire _182_;
 wire _183_;
 wire _184_;
 wire _185_;
 wire _186_;
 wire _187_;
 wire _188_;
 wire _189_;
 wire _190_;
 wire _191_;
 wire _192_;
 wire _193_;
 wire _194_;
 wire _195_;
 wire _196_;
 wire _197_;
 wire _198_;
 wire _199_;
 wire _200_;
 wire _201_;
 wire _202_;
 wire _203_;
 wire _204_;
 wire _205_;
 wire _206_;
 wire _207_;
 wire _208_;
 wire _209_;
 wire _210_;
 wire _211_;
 wire _212_;
 wire _213_;
 wire _214_;
 wire _215_;
 wire _216_;
 wire _217_;
 wire _218_;
 wire _219_;
 wire _220_;
 wire _221_;
 wire _222_;
 wire _223_;
 wire _224_;
 wire _225_;
 wire _226_;
 wire _227_;
 wire _228_;
 wire _229_;
 wire _230_;
 wire _231_;
 wire _232_;
 wire _233_;
 wire _234_;
 wire _235_;
 wire _236_;
 wire _237_;
 wire _238_;
 wire _239_;
 wire _240_;
 wire _241_;
 wire _242_;
 wire _243_;
 wire _244_;
 wire _245_;
 wire _246_;
 wire _247_;
 wire _248_;
 wire _249_;
 wire _250_;
 wire _251_;
 wire _252_;
 wire _253_;
 wire _254_;
 wire _255_;
 wire _256_;
 wire _257_;
 wire _258_;
 wire _259_;
 wire _260_;
 wire _261_;
 wire _262_;
 wire _263_;
 wire _264_;
 wire _265_;
 wire _266_;
 wire _267_;
 wire _268_;
 wire _269_;
 wire _270_;
 wire _271_;
 wire _272_;
 wire _273_;
 wire _274_;
 wire _275_;
 wire _276_;
 wire _277_;
 wire _278_;
 wire _279_;
 wire _280_;
 wire _281_;
 wire _282_;
 wire _283_;
 wire _284_;
 wire _285_;
 wire _286_;
 wire _287_;
 wire _288_;
 wire _289_;
 wire _290_;
 wire _291_;
 wire _292_;
 wire _293_;
 wire _294_;
 wire _295_;
 wire _296_;
 wire _297_;
 wire _298_;
 wire _299_;
 wire _300_;
 wire _301_;
 wire _302_;
 wire _303_;
 wire _304_;
 wire _305_;
 wire _306_;
 wire _307_;
 wire _308_;
 wire _309_;
 wire _310_;
 wire _311_;
 wire _312_;
 wire _313_;
 wire _314_;
 wire _315_;
 wire _316_;
 wire _317_;
 wire _318_;
 wire _319_;
 wire _320_;
 wire _321_;
 wire _322_;
 wire _323_;
 wire _324_;
 wire _325_;
 wire _326_;
 wire _327_;
 wire _328_;
 wire _329_;
 wire _330_;
 wire _331_;
 wire _332_;
 wire _333_;
 wire _334_;
 wire _335_;
 wire _336_;
 wire _337_;
 wire _338_;
 wire _339_;
 wire _340_;
 wire _341_;
 wire _342_;
 wire _343_;
 wire _344_;
 wire _345_;
 wire _346_;
 wire _347_;
 wire _348_;
 wire _349_;
 wire _350_;
 wire _351_;
 wire _352_;
 wire _353_;
 wire _354_;
 wire _355_;
 wire _356_;
 wire _357_;
 wire _358_;
 wire _359_;
 wire _360_;
 wire _361_;
 wire _362_;
 wire _363_;
 wire _364_;
 wire _365_;
 wire _366_;
 wire _367_;
 wire _368_;
 wire _369_;
 wire _370_;
 wire _371_;
 wire _372_;
 wire _373_;
 wire _374_;
 wire _375_;
 wire _376_;
 wire _377_;
 wire _378_;
 wire _379_;
 wire _380_;
 wire _381_;
 wire _382_;
 wire _383_;
 wire _384_;
 wire _385_;
 wire _386_;
 wire _387_;
 wire _388_;
 wire _389_;
 wire _390_;
 wire _391_;
 wire _392_;
 wire _393_;
 wire _394_;
 wire _395_;
 wire _396_;
 wire _397_;
 wire _398_;
 wire _399_;
 wire _400_;
 wire _401_;
 wire _402_;
 wire _403_;
 wire _404_;
 wire _405_;
 wire _406_;
 wire _407_;
 wire _408_;
 wire _409_;
 wire _410_;
 wire _411_;
 wire _412_;
 wire _413_;
 wire _414_;
 wire _415_;
 wire _416_;
 wire _417_;
 wire _418_;
 wire _419_;
 wire _420_;
 wire _421_;
 wire _422_;
 wire _423_;
 wire _424_;
 wire _425_;
 wire _426_;
 wire _427_;
 wire _428_;
 wire _429_;
 wire _430_;
 wire _431_;
 wire _432_;
 wire _433_;
 wire _434_;
 wire _435_;
 wire _436_;
 wire _437_;
 wire _438_;
 wire _439_;
 wire _440_;
 wire _441_;
 wire _442_;
 wire _443_;
 wire _444_;
 wire _445_;
 wire _446_;
 wire btn_c;
 wire clk_c;
 wire \drv_led[1] ;
 wire \drv_led[2] ;
 wire \drv_led[3] ;
 wire \drv_led[4] ;
 wire \drv_seg0[1] ;
 wire \drv_seg0[2] ;
 wire \drv_seg0[3] ;
 wire \drv_seg0[4] ;
 wire \drv_seg1[1] ;
 wire \drv_seg1[2] ;
 wire \drv_seg1[3] ;
 wire \drv_seg1[4] ;
 wire \drv_seg2[1] ;
 wire \drv_seg2[2] ;
 wire \drv_seg2[3] ;
 wire \drv_seg2[4] ;
 wire \drv_seg3[1] ;
 wire \drv_seg3[2] ;
 wire \drv_seg3[3] ;
 wire \drv_seg3[4] ;
 wire \drv_seg3[5] ;
 wire \drv_seg3[6] ;
 wire \drv_seg4[1] ;
 wire \drv_seg4[2] ;
 wire \drv_seg4[3] ;
 wire \drv_seg4[4] ;
 wire \drv_seg5[1] ;
 wire \drv_seg5[2] ;
 wire \drv_seg5[3] ;
 wire \drv_seg5[4] ;
 wire \drv_seg6[1] ;
 wire \drv_seg6[2] ;
 wire \drv_seg6[3] ;
 wire \drv_seg6[4] ;
 wire \drv_slp[1] ;
 wire \drv_slp[2] ;
 wire \drv_slp[3] ;
 wire \drv_slp[4] ;
 wire rst_n_c;
 wire rst_sync_0;
 wire rst_sync_1;
 wire \seg_c[0] ;
 wire \seg_c[1] ;
 wire \seg_c[2] ;
 wire \seg_c[3] ;
 wire \seg_c[4] ;
 wire \seg_c[5] ;
 wire \seg_c[6] ;
 wire \u_core.press_blink0 ;
 wire \u_core.press_blink1 ;
 wire \u_core.press_blink2 ;
 wire \u_core.press_cnt ;
 wire \u_core.press_pulse ;
 wire \u_core.press_sleep0 ;
 wire \u_core.press_sleep1 ;
 wire \u_core.press_sleep2 ;
 wire \u_core.u_blink.cnt[0] ;
 wire \u_core.u_blink.cnt[10] ;
 wire \u_core.u_blink.cnt[11] ;
 wire \u_core.u_blink.cnt[12] ;
 wire \u_core.u_blink.cnt[13] ;
 wire \u_core.u_blink.cnt[14] ;
 wire \u_core.u_blink.cnt[15] ;
 wire \u_core.u_blink.cnt[16] ;
 wire \u_core.u_blink.cnt[17] ;
 wire \u_core.u_blink.cnt[18] ;
 wire \u_core.u_blink.cnt[19] ;
 wire \u_core.u_blink.cnt[1] ;
 wire \u_core.u_blink.cnt[2] ;
 wire \u_core.u_blink.cnt[3] ;
 wire \u_core.u_blink.cnt[4] ;
 wire \u_core.u_blink.cnt[5] ;
 wire \u_core.u_blink.cnt[6] ;
 wire \u_core.u_blink.cnt[7] ;
 wire \u_core.u_blink.cnt[8] ;
 wire \u_core.u_blink.cnt[9] ;
 wire \u_core.u_blink.nxt[0] ;
 wire \u_core.u_blink.pulse ;
 wire \u_core.u_counter.count[0] ;
 wire \u_core.u_counter.count[1] ;
 wire \u_core.u_counter.count[2] ;
 wire \u_core.u_counter.count[3] ;
 wire \u_core.u_debounce.btn_out ;
 wire \u_core.u_debounce.btn_sync_0 ;
 wire \u_core.u_debounce.btn_sync_1 ;
 wire \u_core.u_debounce.stable_cnt[0] ;
 wire \u_core.u_debounce.stable_cnt[10] ;
 wire \u_core.u_debounce.stable_cnt[11] ;
 wire \u_core.u_debounce.stable_cnt[12] ;
 wire \u_core.u_debounce.stable_cnt[13] ;
 wire \u_core.u_debounce.stable_cnt[14] ;
 wire \u_core.u_debounce.stable_cnt[15] ;
 wire \u_core.u_debounce.stable_cnt[1] ;
 wire \u_core.u_debounce.stable_cnt[2] ;
 wire \u_core.u_debounce.stable_cnt[3] ;
 wire \u_core.u_debounce.stable_cnt[4] ;
 wire \u_core.u_debounce.stable_cnt[5] ;
 wire \u_core.u_debounce.stable_cnt[6] ;
 wire \u_core.u_debounce.stable_cnt[7] ;
 wire \u_core.u_debounce.stable_cnt[8] ;
 wire \u_core.u_debounce.stable_cnt[9] ;
 wire \u_core.u_edge.sig_prev ;
 wire \u_core.u_sleep.idle_cnt[0] ;
 wire \u_core.u_sleep.idle_cnt[10] ;
 wire \u_core.u_sleep.idle_cnt[11] ;
 wire \u_core.u_sleep.idle_cnt[12] ;
 wire \u_core.u_sleep.idle_cnt[13] ;
 wire \u_core.u_sleep.idle_cnt[14] ;
 wire \u_core.u_sleep.idle_cnt[15] ;
 wire \u_core.u_sleep.idle_cnt[16] ;
 wire \u_core.u_sleep.idle_cnt[17] ;
 wire \u_core.u_sleep.idle_cnt[18] ;
 wire \u_core.u_sleep.idle_cnt[19] ;
 wire \u_core.u_sleep.idle_cnt[1] ;
 wire \u_core.u_sleep.idle_cnt[20] ;
 wire \u_core.u_sleep.idle_cnt[21] ;
 wire \u_core.u_sleep.idle_cnt[22] ;
 wire \u_core.u_sleep.idle_cnt[23] ;
 wire \u_core.u_sleep.idle_cnt[2] ;
 wire \u_core.u_sleep.idle_cnt[3] ;
 wire \u_core.u_sleep.idle_cnt[4] ;
 wire \u_core.u_sleep.idle_cnt[5] ;
 wire \u_core.u_sleep.idle_cnt[6] ;
 wire \u_core.u_sleep.idle_cnt[7] ;
 wire \u_core.u_sleep.idle_cnt[8] ;
 wire \u_core.u_sleep.idle_cnt[9] ;
 wire \u_core.u_sleep.nxt[0] ;
 wire \u_core.u_sleep.sleep_out ;
 wire VDD;
 wire GROUND;
 wire clknet_0_clk_c;
 wire clknet_1_0_0_clk_c;
 wire clknet_1_1_0_clk_c;
 wire clknet_2_0_0_clk_c;
 wire clknet_2_1_0_clk_c;
 wire clknet_2_2_0_clk_c;
 wire clknet_2_3_0_clk_c;
 wire clknet_3_0_0_clk_c;
 wire clknet_3_1_0_clk_c;
 wire clknet_3_2_0_clk_c;
 wire clknet_3_3_0_clk_c;
 wire clknet_3_4_0_clk_c;
 wire clknet_3_5_0_clk_c;
 wire clknet_3_6_0_clk_c;
 wire clknet_3_7_0_clk_c;
 wire clknet_4_0_0_clk_c;
 wire clknet_4_1_0_clk_c;
 wire clknet_4_2_0_clk_c;
 wire clknet_4_3_0_clk_c;
 wire clknet_4_4_0_clk_c;
 wire clknet_4_5_0_clk_c;
 wire clknet_4_6_0_clk_c;
 wire clknet_4_7_0_clk_c;
 wire clknet_4_8_0_clk_c;
 wire clknet_4_9_0_clk_c;
 wire clknet_4_10_0_clk_c;
 wire clknet_4_11_0_clk_c;
 wire clknet_4_12_0_clk_c;
 wire clknet_4_13_0_clk_c;
 wire clknet_4_14_0_clk_c;
 wire clknet_4_15_0_clk_c;
 wire clk_c_par;

 CORNER IO_CORNER_NORTH_EAST_INST (.GROUND(GROUND),
    .VDD(VDD));
 CORNER IO_CORNER_NORTH_WEST_INST (.GROUND(GROUND),
    .VDD(VDD));
 CORNER IO_CORNER_SOUTH_EAST_INST (.GROUND(GROUND),
    .VDD(VDD));
 CORNER IO_CORNER_SOUTH_WEST_INST (.GROUND(GROUND),
    .VDD(VDD));
 INVR01 _447_ (.GROUND(GROUND),
    .OUT1(_086_),
    .IN1(\u_core.u_sleep.idle_cnt[12] ),
    .VDD(VDD));
 INVR01 _448_ (.GROUND(GROUND),
    .OUT1(_087_),
    .IN1(\u_core.u_sleep.idle_cnt[9] ),
    .VDD(VDD));
 INVR01 _449_ (.GROUND(GROUND),
    .OUT1(_088_),
    .IN1(\u_core.u_sleep.idle_cnt[8] ),
    .VDD(VDD));
 INVR01 _450_ (.GROUND(GROUND),
    .OUT1(_089_),
    .IN1(\u_core.u_blink.cnt[14] ),
    .VDD(VDD));
 INVR01 _451_ (.GROUND(GROUND),
    .OUT1(_090_),
    .IN1(\u_core.u_sleep.idle_cnt[3] ),
    .VDD(VDD));
 INVR01 _452_ (.GROUND(GROUND),
    .OUT1(_091_),
    .IN1(\u_core.u_sleep.idle_cnt[21] ),
    .VDD(VDD));
 INVR01 _453_ (.GROUND(GROUND),
    .OUT1(_092_),
    .IN1(\u_core.u_sleep.idle_cnt[19] ),
    .VDD(VDD));
 INVR01 _454_ (.GROUND(GROUND),
    .OUT1(_093_),
    .IN1(\u_core.u_sleep.idle_cnt[18] ),
    .VDD(VDD));
 INVR01 _455_ (.GROUND(GROUND),
    .OUT1(_094_),
    .IN1(\u_core.u_sleep.idle_cnt[10] ),
    .VDD(VDD));
 INVR01 _456_ (.GROUND(GROUND),
    .OUT1(_095_),
    .IN1(\u_core.u_blink.cnt[17] ),
    .VDD(VDD));
 INVR01 _457_ (.GROUND(GROUND),
    .OUT1(_096_),
    .IN1(\u_core.u_sleep.idle_cnt[16] ),
    .VDD(VDD));
 INVR01 _458_ (.GROUND(GROUND),
    .OUT1(_097_),
    .IN1(\u_core.u_blink.cnt[19] ),
    .VDD(VDD));
 INVR01 _459_ (.GROUND(GROUND),
    .OUT1(_098_),
    .IN1(\u_core.u_blink.cnt[18] ),
    .VDD(VDD));
 INVR01 _460_ (.GROUND(GROUND),
    .OUT1(_099_),
    .IN1(\u_core.u_sleep.idle_cnt[17] ),
    .VDD(VDD));
 INVR01 _461_ (.GROUND(GROUND),
    .OUT1(_100_),
    .IN1(\u_core.u_sleep.idle_cnt[13] ),
    .VDD(VDD));
 INVR01 _462_ (.GROUND(GROUND),
    .OUT1(_101_),
    .IN1(\u_core.u_counter.count[1] ),
    .VDD(VDD));
 INVR01 _463_ (.GROUND(GROUND),
    .OUT1(_102_),
    .IN1(\u_core.u_sleep.idle_cnt[6] ),
    .VDD(VDD));
 INVR01 _464_ (.GROUND(GROUND),
    .OUT1(_103_),
    .IN1(\u_core.u_sleep.idle_cnt[15] ),
    .VDD(VDD));
 INVR01 _465_ (.GROUND(GROUND),
    .OUT1(_104_),
    .IN1(\u_core.u_sleep.idle_cnt[14] ),
    .VDD(VDD));
 INVR01 _466_ (.GROUND(GROUND),
    .OUT1(_105_),
    .IN1(\u_core.u_sleep.idle_cnt[11] ),
    .VDD(VDD));
 INVR01 _467_ (.GROUND(GROUND),
    .OUT1(_106_),
    .IN1(\u_core.u_sleep.idle_cnt[7] ),
    .VDD(VDD));
 INVR01 _468_ (.GROUND(GROUND),
    .OUT1(_107_),
    .IN1(\u_core.u_sleep.idle_cnt[5] ),
    .VDD(VDD));
 INVR01 _469_ (.GROUND(GROUND),
    .OUT1(_108_),
    .IN1(_389_),
    .VDD(VDD));
 INVR01 _470_ (.GROUND(GROUND),
    .OUT1(_109_),
    .IN1(\u_core.u_counter.count[2] ),
    .VDD(VDD));
 INVR01 _471_ (.GROUND(GROUND),
    .OUT1(_110_),
    .IN1(\u_core.press_blink1 ),
    .VDD(VDD));
 INVR01 _472_ (.GROUND(GROUND),
    .OUT1(_111_),
    .IN1(\u_core.u_blink.nxt[0] ),
    .VDD(VDD));
 INVR01 _473_ (.GROUND(GROUND),
    .OUT1(_112_),
    .IN1(\u_core.u_sleep.sleep_out ),
    .VDD(VDD));
 INVR01 _474_ (.GROUND(GROUND),
    .OUT1(_113_),
    .IN1(_018_),
    .VDD(VDD));
 INVR01 _475_ (.GROUND(GROUND),
    .OUT1(_114_),
    .IN1(\u_core.press_blink2 ),
    .VDD(VDD));
 AND201 _476_ (.GROUND(GROUND),
    .OUT1(_115_),
    .IN1(\u_core.u_debounce.stable_cnt[1] ),
    .IN2(\u_core.u_debounce.stable_cnt[0] ),
    .VDD(VDD));
 AND201 _477_ (.GROUND(GROUND),
    .OUT1(_116_),
    .IN1(\u_core.u_debounce.stable_cnt[2] ),
    .IN2(_115_),
    .VDD(VDD));
 AND201 _478_ (.GROUND(GROUND),
    .OUT1(_117_),
    .IN1(\u_core.u_debounce.stable_cnt[3] ),
    .IN2(_116_),
    .VDD(VDD));
 AND201 _479_ (.GROUND(GROUND),
    .OUT1(_118_),
    .IN1(\u_core.u_debounce.stable_cnt[4] ),
    .IN2(_117_),
    .VDD(VDD));
 AND201 _480_ (.GROUND(GROUND),
    .OUT1(_119_),
    .IN1(\u_core.u_debounce.stable_cnt[5] ),
    .IN2(_118_),
    .VDD(VDD));
 AND201 _481_ (.GROUND(GROUND),
    .OUT1(_120_),
    .IN1(\u_core.u_debounce.stable_cnt[6] ),
    .IN2(_119_),
    .VDD(VDD));
 AND201 _482_ (.GROUND(GROUND),
    .OUT1(_121_),
    .IN1(\u_core.u_debounce.stable_cnt[7] ),
    .IN2(_120_),
    .VDD(VDD));
 AND201 _483_ (.GROUND(GROUND),
    .OUT1(_122_),
    .IN1(\u_core.u_debounce.stable_cnt[8] ),
    .IN2(_121_),
    .VDD(VDD));
 AND201 _484_ (.GROUND(GROUND),
    .OUT1(_123_),
    .IN1(\u_core.u_debounce.stable_cnt[9] ),
    .IN2(_122_),
    .VDD(VDD));
 AND201 _485_ (.GROUND(GROUND),
    .OUT1(_124_),
    .IN1(\u_core.u_debounce.stable_cnt[10] ),
    .IN2(_123_),
    .VDD(VDD));
 AND201 _486_ (.GROUND(GROUND),
    .OUT1(_125_),
    .IN1(\u_core.u_debounce.stable_cnt[11] ),
    .IN2(_124_),
    .VDD(VDD));
 AND201 _487_ (.GROUND(GROUND),
    .OUT1(_126_),
    .IN1(\u_core.u_debounce.stable_cnt[12] ),
    .IN2(_125_),
    .VDD(VDD));
 AND201 _488_ (.GROUND(GROUND),
    .OUT1(_127_),
    .IN1(\u_core.u_debounce.stable_cnt[13] ),
    .IN2(_126_),
    .VDD(VDD));
 NND201 _489_ (.GROUND(GROUND),
    .OUT1(_128_),
    .IN1(\u_core.u_debounce.stable_cnt[14] ),
    .IN2(_127_),
    .VDD(VDD));
 INVR01 _490_ (.GROUND(GROUND),
    .OUT1(_129_),
    .IN1(_128_),
    .VDD(VDD));
 OR2101 _491_ (.GROUND(GROUND),
    .OUT1(_130_),
    .IN1(\u_core.u_debounce.stable_cnt[14] ),
    .IN2(_127_),
    .VDD(VDD));
 NOR201 _492_ (.GROUND(GROUND),
    .OUT1(_131_),
    .IN1(_007_),
    .IN2(_006_),
    .VDD(VDD));
 NOR201 _493_ (.GROUND(GROUND),
    .OUT1(_132_),
    .IN1(_390_),
    .IN2(_005_),
    .VDD(VDD));
 NND201 _494_ (.GROUND(GROUND),
    .OUT1(_133_),
    .IN1(_131_),
    .IN2(_132_),
    .VDD(VDD));
 NOR201 _495_ (.GROUND(GROUND),
    .OUT1(_134_),
    .IN1(_012_),
    .IN2(_016_),
    .VDD(VDD));
 NOR201 _496_ (.GROUND(GROUND),
    .OUT1(_135_),
    .IN1(_011_),
    .IN2(_010_),
    .VDD(VDD));
 NND201 _497_ (.GROUND(GROUND),
    .OUT1(_136_),
    .IN1(_134_),
    .IN2(_135_),
    .VDD(VDD));
 NOR201 _498_ (.GROUND(GROUND),
    .OUT1(_137_),
    .IN1(_133_),
    .IN2(_136_),
    .VDD(VDD));
 NOR201 _499_ (.GROUND(GROUND),
    .OUT1(_138_),
    .IN1(_004_),
    .IN2(_009_),
    .VDD(VDD));
 NOR201 _500_ (.GROUND(GROUND),
    .OUT1(_139_),
    .IN1(_003_),
    .IN2(_000_),
    .VDD(VDD));
 NND201 _501_ (.GROUND(GROUND),
    .OUT1(_140_),
    .IN1(_138_),
    .IN2(_139_),
    .VDD(VDD));
 NOR201 _502_ (.GROUND(GROUND),
    .OUT1(_141_),
    .IN1(_015_),
    .IN2(_014_),
    .VDD(VDD));
 NOR201 _503_ (.GROUND(GROUND),
    .OUT1(_142_),
    .IN1(_008_),
    .IN2(_013_),
    .VDD(VDD));
 NND201 _504_ (.GROUND(GROUND),
    .OUT1(_143_),
    .IN1(_141_),
    .IN2(_142_),
    .VDD(VDD));
 NOR201 _505_ (.GROUND(GROUND),
    .OUT1(_144_),
    .IN1(_140_),
    .IN2(_143_),
    .VDD(VDD));
 NND201 _506_ (.GROUND(GROUND),
    .OUT1(_145_),
    .IN1(_137_),
    .IN2(_144_),
    .VDD(VDD));
 XOR200 _507_ (.GROUND(GROUND),
    .OUT1(_146_),
    .IN1(\u_core.u_debounce.btn_out ),
    .IN2(\u_core.u_debounce.btn_sync_1 ),
    .VDD(VDD));
 AND201 _508_ (.GROUND(GROUND),
    .OUT1(_147_),
    .IN1(_145_),
    .IN2(_146_),
    .VDD(VDD));
 NND201 _509_ (.GROUND(GROUND),
    .OUT1(_148_),
    .IN1(_130_),
    .IN2(_147_),
    .VDD(VDD));
 NOR201 _510_ (.GROUND(GROUND),
    .OUT1(_075_),
    .IN1(_129_),
    .IN2(_148_),
    .VDD(VDD));
 OR2101 _511_ (.GROUND(GROUND),
    .OUT1(_149_),
    .IN1(\u_core.u_debounce.stable_cnt[13] ),
    .IN2(_126_),
    .VDD(VDD));
 NND201 _512_ (.GROUND(GROUND),
    .OUT1(_150_),
    .IN1(_147_),
    .IN2(_149_),
    .VDD(VDD));
 NOR201 _513_ (.GROUND(GROUND),
    .OUT1(_074_),
    .IN1(_127_),
    .IN2(_150_),
    .VDD(VDD));
 OR2101 _514_ (.GROUND(GROUND),
    .OUT1(_151_),
    .IN1(\u_core.u_debounce.stable_cnt[12] ),
    .IN2(_125_),
    .VDD(VDD));
 NND201 _515_ (.GROUND(GROUND),
    .OUT1(_152_),
    .IN1(_147_),
    .IN2(_151_),
    .VDD(VDD));
 NOR201 _516_ (.GROUND(GROUND),
    .OUT1(_073_),
    .IN1(_126_),
    .IN2(_152_),
    .VDD(VDD));
 OR2101 _517_ (.GROUND(GROUND),
    .OUT1(_153_),
    .IN1(\u_core.u_debounce.stable_cnt[11] ),
    .IN2(_124_),
    .VDD(VDD));
 NND201 _518_ (.GROUND(GROUND),
    .OUT1(_154_),
    .IN1(_147_),
    .IN2(_153_),
    .VDD(VDD));
 NOR201 _519_ (.GROUND(GROUND),
    .OUT1(_072_),
    .IN1(_125_),
    .IN2(_154_),
    .VDD(VDD));
 OR2101 _520_ (.GROUND(GROUND),
    .OUT1(_155_),
    .IN1(\u_core.u_debounce.stable_cnt[10] ),
    .IN2(_123_),
    .VDD(VDD));
 NND201 _521_ (.GROUND(GROUND),
    .OUT1(_156_),
    .IN1(_147_),
    .IN2(_155_),
    .VDD(VDD));
 NOR201 _522_ (.GROUND(GROUND),
    .OUT1(_071_),
    .IN1(_124_),
    .IN2(_156_),
    .VDD(VDD));
 OR2101 _523_ (.GROUND(GROUND),
    .OUT1(_157_),
    .IN1(\u_core.u_debounce.stable_cnt[9] ),
    .IN2(_122_),
    .VDD(VDD));
 NND201 _524_ (.GROUND(GROUND),
    .OUT1(_158_),
    .IN1(_147_),
    .IN2(_157_),
    .VDD(VDD));
 NOR201 _525_ (.GROUND(GROUND),
    .OUT1(_085_),
    .IN1(_123_),
    .IN2(_158_),
    .VDD(VDD));
 OR2101 _526_ (.GROUND(GROUND),
    .OUT1(_159_),
    .IN1(\u_core.u_debounce.stable_cnt[8] ),
    .IN2(_121_),
    .VDD(VDD));
 NND201 _527_ (.GROUND(GROUND),
    .OUT1(_160_),
    .IN1(_147_),
    .IN2(_159_),
    .VDD(VDD));
 NOR201 _528_ (.GROUND(GROUND),
    .OUT1(_084_),
    .IN1(_122_),
    .IN2(_160_),
    .VDD(VDD));
 OR2101 _529_ (.GROUND(GROUND),
    .OUT1(_161_),
    .IN1(\u_core.u_debounce.stable_cnt[7] ),
    .IN2(_120_),
    .VDD(VDD));
 NND201 _530_ (.GROUND(GROUND),
    .OUT1(_162_),
    .IN1(_147_),
    .IN2(_161_),
    .VDD(VDD));
 NOR201 _531_ (.GROUND(GROUND),
    .OUT1(_083_),
    .IN1(_121_),
    .IN2(_162_),
    .VDD(VDD));
 OR2101 _532_ (.GROUND(GROUND),
    .OUT1(_163_),
    .IN1(\u_core.u_debounce.stable_cnt[6] ),
    .IN2(_119_),
    .VDD(VDD));
 NND201 _533_ (.GROUND(GROUND),
    .OUT1(_164_),
    .IN1(_147_),
    .IN2(_163_),
    .VDD(VDD));
 NOR201 _534_ (.GROUND(GROUND),
    .OUT1(_082_),
    .IN1(_120_),
    .IN2(_164_),
    .VDD(VDD));
 OR2101 _535_ (.GROUND(GROUND),
    .OUT1(_165_),
    .IN1(\u_core.u_debounce.stable_cnt[5] ),
    .IN2(_118_),
    .VDD(VDD));
 NND201 _536_ (.GROUND(GROUND),
    .OUT1(_166_),
    .IN1(_147_),
    .IN2(_165_),
    .VDD(VDD));
 NOR201 _537_ (.GROUND(GROUND),
    .OUT1(_081_),
    .IN1(_119_),
    .IN2(_166_),
    .VDD(VDD));
 OR2101 _538_ (.GROUND(GROUND),
    .OUT1(_167_),
    .IN1(\u_core.u_debounce.stable_cnt[4] ),
    .IN2(_117_),
    .VDD(VDD));
 NND201 _539_ (.GROUND(GROUND),
    .OUT1(_168_),
    .IN1(_147_),
    .IN2(_167_),
    .VDD(VDD));
 NOR201 _540_ (.GROUND(GROUND),
    .OUT1(_080_),
    .IN1(_118_),
    .IN2(_168_),
    .VDD(VDD));
 OR2101 _541_ (.GROUND(GROUND),
    .OUT1(_169_),
    .IN1(\u_core.u_debounce.stable_cnt[3] ),
    .IN2(_116_),
    .VDD(VDD));
 NND201 _542_ (.GROUND(GROUND),
    .OUT1(_170_),
    .IN1(_147_),
    .IN2(_169_),
    .VDD(VDD));
 NOR201 _543_ (.GROUND(GROUND),
    .OUT1(_079_),
    .IN1(_117_),
    .IN2(_170_),
    .VDD(VDD));
 OR2101 _544_ (.GROUND(GROUND),
    .OUT1(_171_),
    .IN1(\u_core.u_debounce.stable_cnt[2] ),
    .IN2(_115_),
    .VDD(VDD));
 NND201 _545_ (.GROUND(GROUND),
    .OUT1(_172_),
    .IN1(_147_),
    .IN2(_171_),
    .VDD(VDD));
 NOR201 _546_ (.GROUND(GROUND),
    .OUT1(_078_),
    .IN1(_116_),
    .IN2(_172_),
    .VDD(VDD));
 OR2101 _547_ (.GROUND(GROUND),
    .OUT1(_173_),
    .IN1(\u_core.u_debounce.stable_cnt[1] ),
    .IN2(\u_core.u_debounce.stable_cnt[0] ),
    .VDD(VDD));
 NND201 _548_ (.GROUND(GROUND),
    .OUT1(_174_),
    .IN1(_147_),
    .IN2(_173_),
    .VDD(VDD));
 NOR201 _549_ (.GROUND(GROUND),
    .OUT1(_077_),
    .IN1(_115_),
    .IN2(_174_),
    .VDD(VDD));
 AND201 _550_ (.GROUND(GROUND),
    .OUT1(_070_),
    .IN1(_390_),
    .IN2(_146_),
    .VDD(VDD));
 NOR201 _551_ (.GROUND(GROUND),
    .OUT1(_175_),
    .IN1(\u_core.u_counter.count[1] ),
    .IN2(_108_),
    .VDD(VDD));
 NND201 _552_ (.GROUND(GROUND),
    .OUT1(_176_),
    .IN1(\u_core.u_counter.count[1] ),
    .IN2(_108_),
    .VDD(VDD));
 AND201 _553_ (.GROUND(GROUND),
    .OUT1(_177_),
    .IN1(\u_core.u_counter.count[2] ),
    .IN2(_176_),
    .VDD(VDD));
 NOR201 _554_ (.GROUND(GROUND),
    .OUT1(_178_),
    .IN1(_175_),
    .IN2(_177_),
    .VDD(VDD));
 NOR201 _555_ (.GROUND(GROUND),
    .OUT1(_179_),
    .IN1(\u_core.u_counter.count[3] ),
    .IN2(_178_),
    .VDD(VDD));
 NND201 _556_ (.GROUND(GROUND),
    .OUT1(_180_),
    .IN1(\u_core.u_counter.count[3] ),
    .IN2(_002_),
    .VDD(VDD));
 NOR201 _557_ (.GROUND(GROUND),
    .OUT1(_181_),
    .IN1(\u_core.u_counter.count[2] ),
    .IN2(_180_),
    .VDD(VDD));
 OR2101 _558_ (.GROUND(GROUND),
    .OUT1(\seg_c[5] ),
    .IN1(_179_),
    .IN2(_181_),
    .VDD(VDD));
 NND201 _559_ (.GROUND(GROUND),
    .OUT1(_182_),
    .IN1(_109_),
    .IN2(_175_),
    .VDD(VDD));
 NOR201 _560_ (.GROUND(GROUND),
    .OUT1(_183_),
    .IN1(_101_),
    .IN2(\u_core.u_counter.count[3] ),
    .VDD(VDD));
 NND201 _561_ (.GROUND(GROUND),
    .OUT1(_184_),
    .IN1(_389_),
    .IN2(_183_),
    .VDD(VDD));
 NND201 _562_ (.GROUND(GROUND),
    .OUT1(\seg_c[4] ),
    .IN1(_182_),
    .IN2(_184_),
    .VDD(VDD));
 NND201 _563_ (.GROUND(GROUND),
    .OUT1(_185_),
    .IN1(_101_),
    .IN2(_108_),
    .VDD(VDD));
 NOR201 _564_ (.GROUND(GROUND),
    .OUT1(_186_),
    .IN1(_101_),
    .IN2(\u_core.u_counter.count[2] ),
    .VDD(VDD));
 NND201 _565_ (.GROUND(GROUND),
    .OUT1(_187_),
    .IN1(\u_core.u_counter.count[1] ),
    .IN2(_109_),
    .VDD(VDD));
 NND201 _566_ (.GROUND(GROUND),
    .OUT1(_188_),
    .IN1(_109_),
    .IN2(_185_),
    .VDD(VDD));
 OR2101 _567_ (.GROUND(GROUND),
    .OUT1(_189_),
    .IN1(\u_core.u_counter.count[1] ),
    .IN2(\u_core.u_counter.count[0] ),
    .VDD(VDD));
 AND201 _568_ (.GROUND(GROUND),
    .OUT1(_190_),
    .IN1(\u_core.u_counter.count[2] ),
    .IN2(_189_),
    .VDD(VDD));
 NND201 _569_ (.GROUND(GROUND),
    .OUT1(_191_),
    .IN1(_176_),
    .IN2(_190_),
    .VDD(VDD));
 AND201 _570_ (.GROUND(GROUND),
    .OUT1(_192_),
    .IN1(_188_),
    .IN2(_191_),
    .VDD(VDD));
 NOR201 _571_ (.GROUND(GROUND),
    .OUT1(_193_),
    .IN1(\u_core.u_counter.count[3] ),
    .IN2(_192_),
    .VDD(VDD));
 OR2101 _572_ (.GROUND(GROUND),
    .OUT1(\seg_c[3] ),
    .IN1(_181_),
    .IN2(_193_),
    .VDD(VDD));
 NOR201 _573_ (.GROUND(GROUND),
    .OUT1(_194_),
    .IN1(\u_core.u_counter.count[0] ),
    .IN2(_187_),
    .VDD(VDD));
 NOR201 _574_ (.GROUND(GROUND),
    .OUT1(_195_),
    .IN1(\u_core.u_counter.count[3] ),
    .IN2(_194_),
    .VDD(VDD));
 OR2101 _575_ (.GROUND(GROUND),
    .OUT1(\seg_c[2] ),
    .IN1(_181_),
    .IN2(_195_),
    .VDD(VDD));
 NND201 _576_ (.GROUND(GROUND),
    .OUT1(_196_),
    .IN1(\u_core.u_counter.count[1] ),
    .IN2(\u_core.u_counter.count[0] ),
    .VDD(VDD));
 NND201 _577_ (.GROUND(GROUND),
    .OUT1(_197_),
    .IN1(\u_core.u_counter.count[2] ),
    .IN2(_196_),
    .VDD(VDD));
 NOR201 _578_ (.GROUND(GROUND),
    .OUT1(_198_),
    .IN1(_175_),
    .IN2(_197_),
    .VDD(VDD));
 NOR201 _579_ (.GROUND(GROUND),
    .OUT1(_199_),
    .IN1(\u_core.u_counter.count[3] ),
    .IN2(_198_),
    .VDD(VDD));
 OR2101 _580_ (.GROUND(GROUND),
    .OUT1(\seg_c[1] ),
    .IN1(_181_),
    .IN2(_199_),
    .VDD(VDD));
 MX2100 _581_ (.GROUND(GROUND),
    .S(_109_),
    .D0(_189_),
    .OUT1(_200_),
    .D1(_185_),
    .VDD(VDD));
 NOR201 _582_ (.GROUND(GROUND),
    .OUT1(_201_),
    .IN1(\u_core.u_counter.count[3] ),
    .IN2(_200_),
    .VDD(VDD));
 OR2101 _583_ (.GROUND(GROUND),
    .OUT1(\seg_c[0] ),
    .IN1(_181_),
    .IN2(_201_),
    .VDD(VDD));
 AND201 _584_ (.GROUND(GROUND),
    .OUT1(_202_),
    .IN1(\u_core.u_blink.cnt[1] ),
    .IN2(\u_core.u_blink.cnt[0] ),
    .VDD(VDD));
 NND201 _585_ (.GROUND(GROUND),
    .OUT1(_203_),
    .IN1(\u_core.u_blink.cnt[5] ),
    .IN2(_202_),
    .VDD(VDD));
 NND201 _586_ (.GROUND(GROUND),
    .OUT1(_204_),
    .IN1(\u_core.u_blink.cnt[3] ),
    .IN2(\u_core.u_blink.cnt[2] ),
    .VDD(VDD));
 NND201 _587_ (.GROUND(GROUND),
    .OUT1(_205_),
    .IN1(\u_core.u_blink.cnt[4] ),
    .IN2(\u_core.u_blink.cnt[6] ),
    .VDD(VDD));
 OR2101 _588_ (.GROUND(GROUND),
    .OUT1(_206_),
    .IN1(_204_),
    .IN2(_205_),
    .VDD(VDD));
 NOR201 _589_ (.GROUND(GROUND),
    .OUT1(_207_),
    .IN1(_203_),
    .IN2(_206_),
    .VDD(VDD));
 NND201 _590_ (.GROUND(GROUND),
    .OUT1(_208_),
    .IN1(\u_core.u_blink.cnt[16] ),
    .IN2(\u_core.u_blink.cnt[13] ),
    .VDD(VDD));
 NND201 _591_ (.GROUND(GROUND),
    .OUT1(_209_),
    .IN1(\u_core.u_blink.cnt[9] ),
    .IN2(\u_core.u_blink.cnt[7] ),
    .VDD(VDD));
 NOR201 _592_ (.GROUND(GROUND),
    .OUT1(_210_),
    .IN1(_208_),
    .IN2(_209_),
    .VDD(VDD));
 NND201 _593_ (.GROUND(GROUND),
    .OUT1(_211_),
    .IN1(\u_core.u_blink.cnt[18] ),
    .IN2(\u_core.u_blink.cnt[15] ),
    .VDD(VDD));
 NOR201 _594_ (.GROUND(GROUND),
    .OUT1(_212_),
    .IN1(_095_),
    .IN2(_211_),
    .VDD(VDD));
 NND201 _595_ (.GROUND(GROUND),
    .OUT1(_213_),
    .IN1(_210_),
    .IN2(_212_),
    .VDD(VDD));
 AND201 _596_ (.GROUND(GROUND),
    .OUT1(_214_),
    .IN1(\u_core.u_blink.cnt[10] ),
    .IN2(\u_core.u_blink.cnt[11] ),
    .VDD(VDD));
 NND201 _597_ (.GROUND(GROUND),
    .OUT1(_215_),
    .IN1(\u_core.u_blink.cnt[12] ),
    .IN2(_214_),
    .VDD(VDD));
 NND201 _598_ (.GROUND(GROUND),
    .OUT1(_216_),
    .IN1(\u_core.u_blink.cnt[8] ),
    .IN2(\u_core.u_blink.cnt[14] ),
    .VDD(VDD));
 NOR201 _599_ (.GROUND(GROUND),
    .OUT1(_217_),
    .IN1(_215_),
    .IN2(_216_),
    .VDD(VDD));
 NND201 _600_ (.GROUND(GROUND),
    .OUT1(_218_),
    .IN1(_207_),
    .IN2(_217_),
    .VDD(VDD));
 NOR201 _601_ (.GROUND(GROUND),
    .OUT1(_219_),
    .IN1(_213_),
    .IN2(_218_),
    .VDD(VDD));
 NND201 _602_ (.GROUND(GROUND),
    .OUT1(_220_),
    .IN1(\u_core.u_blink.cnt[19] ),
    .IN2(_219_),
    .VDD(VDD));
 AND201 _603_ (.GROUND(GROUND),
    .OUT1(_221_),
    .IN1(\u_core.u_blink.pulse ),
    .IN2(_220_),
    .VDD(VDD));
 AND201 _604_ (.GROUND(GROUND),
    .OUT1(_222_),
    .IN1(_207_),
    .IN2(_221_),
    .VDD(VDD));
 AND201 _605_ (.GROUND(GROUND),
    .OUT1(_223_),
    .IN1(\u_core.u_blink.cnt[7] ),
    .IN2(_222_),
    .VDD(VDD));
 AND201 _606_ (.GROUND(GROUND),
    .OUT1(_224_),
    .IN1(\u_core.u_blink.cnt[8] ),
    .IN2(_223_),
    .VDD(VDD));
 AND201 _607_ (.GROUND(GROUND),
    .OUT1(_225_),
    .IN1(\u_core.u_blink.cnt[9] ),
    .IN2(_224_),
    .VDD(VDD));
 AND201 _608_ (.GROUND(GROUND),
    .OUT1(_226_),
    .IN1(\u_core.u_blink.cnt[10] ),
    .IN2(_225_),
    .VDD(VDD));
 AND201 _609_ (.GROUND(GROUND),
    .OUT1(_227_),
    .IN1(_214_),
    .IN2(_225_),
    .VDD(VDD));
 AND201 _610_ (.GROUND(GROUND),
    .OUT1(_228_),
    .IN1(\u_core.u_blink.cnt[12] ),
    .IN2(_227_),
    .VDD(VDD));
 NND201 _611_ (.GROUND(GROUND),
    .OUT1(_229_),
    .IN1(\u_core.u_blink.cnt[13] ),
    .IN2(_228_),
    .VDD(VDD));
 NOR201 _612_ (.GROUND(GROUND),
    .OUT1(_230_),
    .IN1(_089_),
    .IN2(_229_),
    .VDD(VDD));
 AND201 _613_ (.GROUND(GROUND),
    .OUT1(_231_),
    .IN1(\u_core.u_blink.cnt[15] ),
    .IN2(_230_),
    .VDD(VDD));
 AND201 _614_ (.GROUND(GROUND),
    .OUT1(_232_),
    .IN1(\u_core.u_blink.cnt[16] ),
    .IN2(_231_),
    .VDD(VDD));
 NND201 _615_ (.GROUND(GROUND),
    .OUT1(_233_),
    .IN1(\u_core.u_blink.cnt[17] ),
    .IN2(_232_),
    .VDD(VDD));
 NND201 _616_ (.GROUND(GROUND),
    .OUT1(_234_),
    .IN1(_098_),
    .IN2(_233_),
    .VDD(VDD));
 NND201 _617_ (.GROUND(GROUND),
    .OUT1(_235_),
    .IN1(\u_core.u_blink.pulse ),
    .IN2(_219_),
    .VDD(VDD));
 NOR201 _618_ (.GROUND(GROUND),
    .OUT1(_236_),
    .IN1(\u_core.u_blink.cnt[19] ),
    .IN2(_235_),
    .VDD(VDD));
 NND201 _619_ (.GROUND(GROUND),
    .OUT1(_237_),
    .IN1(_114_),
    .IN2(_234_),
    .VDD(VDD));
 NOR201 _620_ (.GROUND(GROUND),
    .OUT1(_019_),
    .IN1(_236_),
    .IN2(_237_),
    .VDD(VDD));
 NOR201 _621_ (.GROUND(GROUND),
    .OUT1(_238_),
    .IN1(\u_core.u_blink.cnt[17] ),
    .IN2(_232_),
    .VDD(VDD));
 NOR201 _622_ (.GROUND(GROUND),
    .OUT1(_239_),
    .IN1(\u_core.press_blink2 ),
    .IN2(_238_),
    .VDD(VDD));
 AND201 _623_ (.GROUND(GROUND),
    .OUT1(_020_),
    .IN1(_233_),
    .IN2(_239_),
    .VDD(VDD));
 NOR201 _624_ (.GROUND(GROUND),
    .OUT1(_240_),
    .IN1(\u_core.u_blink.cnt[16] ),
    .IN2(_231_),
    .VDD(VDD));
 OR2101 _625_ (.GROUND(GROUND),
    .OUT1(_241_),
    .IN1(\u_core.press_blink2 ),
    .IN2(_240_),
    .VDD(VDD));
 NOR201 _626_ (.GROUND(GROUND),
    .OUT1(_021_),
    .IN1(_232_),
    .IN2(_241_),
    .VDD(VDD));
 NND201 _627_ (.GROUND(GROUND),
    .OUT1(_242_),
    .IN1(_089_),
    .IN2(_229_),
    .VDD(VDD));
 NND201 _628_ (.GROUND(GROUND),
    .OUT1(_243_),
    .IN1(_110_),
    .IN2(_242_),
    .VDD(VDD));
 NOR201 _629_ (.GROUND(GROUND),
    .OUT1(_022_),
    .IN1(_230_),
    .IN2(_243_),
    .VDD(VDD));
 NOR201 _630_ (.GROUND(GROUND),
    .OUT1(_244_),
    .IN1(\u_core.u_blink.cnt[13] ),
    .IN2(_228_),
    .VDD(VDD));
 NOR201 _631_ (.GROUND(GROUND),
    .OUT1(_245_),
    .IN1(\u_core.press_blink1 ),
    .IN2(_244_),
    .VDD(VDD));
 AND201 _632_ (.GROUND(GROUND),
    .OUT1(_023_),
    .IN1(_229_),
    .IN2(_245_),
    .VDD(VDD));
 NOR201 _633_ (.GROUND(GROUND),
    .OUT1(_246_),
    .IN1(\u_core.u_blink.cnt[12] ),
    .IN2(_227_),
    .VDD(VDD));
 OR2101 _634_ (.GROUND(GROUND),
    .OUT1(_247_),
    .IN1(\u_core.press_blink1 ),
    .IN2(_246_),
    .VDD(VDD));
 NOR201 _635_ (.GROUND(GROUND),
    .OUT1(_024_),
    .IN1(_228_),
    .IN2(_247_),
    .VDD(VDD));
 NOR201 _636_ (.GROUND(GROUND),
    .OUT1(_248_),
    .IN1(\u_core.u_blink.cnt[11] ),
    .IN2(_226_),
    .VDD(VDD));
 OR2101 _637_ (.GROUND(GROUND),
    .OUT1(_249_),
    .IN1(\u_core.press_blink1 ),
    .IN2(_248_),
    .VDD(VDD));
 NOR201 _638_ (.GROUND(GROUND),
    .OUT1(_025_),
    .IN1(_227_),
    .IN2(_249_),
    .VDD(VDD));
 NOR201 _639_ (.GROUND(GROUND),
    .OUT1(_250_),
    .IN1(\u_core.u_blink.cnt[10] ),
    .IN2(_225_),
    .VDD(VDD));
 OR2101 _640_ (.GROUND(GROUND),
    .OUT1(_251_),
    .IN1(\u_core.press_blink1 ),
    .IN2(_250_),
    .VDD(VDD));
 NOR201 _641_ (.GROUND(GROUND),
    .OUT1(_026_),
    .IN1(_226_),
    .IN2(_251_),
    .VDD(VDD));
 NOR201 _642_ (.GROUND(GROUND),
    .OUT1(_252_),
    .IN1(\u_core.u_blink.cnt[9] ),
    .IN2(_224_),
    .VDD(VDD));
 OR2101 _643_ (.GROUND(GROUND),
    .OUT1(_253_),
    .IN1(\u_core.press_blink1 ),
    .IN2(_252_),
    .VDD(VDD));
 NOR201 _644_ (.GROUND(GROUND),
    .OUT1(_027_),
    .IN1(_225_),
    .IN2(_253_),
    .VDD(VDD));
 NOR201 _645_ (.GROUND(GROUND),
    .OUT1(_254_),
    .IN1(\u_core.u_blink.cnt[8] ),
    .IN2(_223_),
    .VDD(VDD));
 OR2101 _646_ (.GROUND(GROUND),
    .OUT1(_255_),
    .IN1(\u_core.press_blink1 ),
    .IN2(_254_),
    .VDD(VDD));
 NOR201 _647_ (.GROUND(GROUND),
    .OUT1(_028_),
    .IN1(_224_),
    .IN2(_255_),
    .VDD(VDD));
 AND201 _648_ (.GROUND(GROUND),
    .OUT1(_256_),
    .IN1(\u_core.u_blink.cnt[0] ),
    .IN2(_221_),
    .VDD(VDD));
 AND201 _649_ (.GROUND(GROUND),
    .OUT1(_257_),
    .IN1(\u_core.u_blink.cnt[1] ),
    .IN2(_256_),
    .VDD(VDD));
 AND201 _650_ (.GROUND(GROUND),
    .OUT1(_258_),
    .IN1(\u_core.u_blink.cnt[2] ),
    .IN2(_257_),
    .VDD(VDD));
 AND201 _651_ (.GROUND(GROUND),
    .OUT1(_259_),
    .IN1(\u_core.u_blink.cnt[3] ),
    .IN2(_258_),
    .VDD(VDD));
 AND201 _652_ (.GROUND(GROUND),
    .OUT1(_260_),
    .IN1(\u_core.u_blink.cnt[4] ),
    .IN2(_259_),
    .VDD(VDD));
 AND201 _653_ (.GROUND(GROUND),
    .OUT1(_261_),
    .IN1(\u_core.u_blink.cnt[5] ),
    .IN2(_260_),
    .VDD(VDD));
 NOR201 _654_ (.GROUND(GROUND),
    .OUT1(_262_),
    .IN1(\u_core.u_blink.cnt[6] ),
    .IN2(_261_),
    .VDD(VDD));
 OR2101 _655_ (.GROUND(GROUND),
    .OUT1(_263_),
    .IN1(\u_core.press_blink0 ),
    .IN2(_222_),
    .VDD(VDD));
 NOR201 _656_ (.GROUND(GROUND),
    .OUT1(_029_),
    .IN1(_262_),
    .IN2(_263_),
    .VDD(VDD));
 NOR201 _657_ (.GROUND(GROUND),
    .OUT1(_264_),
    .IN1(\u_core.u_blink.cnt[5] ),
    .IN2(_260_),
    .VDD(VDD));
 OR2101 _658_ (.GROUND(GROUND),
    .OUT1(_265_),
    .IN1(\u_core.press_blink0 ),
    .IN2(_264_),
    .VDD(VDD));
 NOR201 _659_ (.GROUND(GROUND),
    .OUT1(_030_),
    .IN1(_261_),
    .IN2(_265_),
    .VDD(VDD));
 NOR201 _660_ (.GROUND(GROUND),
    .OUT1(_266_),
    .IN1(\u_core.u_blink.cnt[4] ),
    .IN2(_259_),
    .VDD(VDD));
 OR2101 _661_ (.GROUND(GROUND),
    .OUT1(_267_),
    .IN1(\u_core.press_blink0 ),
    .IN2(_266_),
    .VDD(VDD));
 NOR201 _662_ (.GROUND(GROUND),
    .OUT1(_031_),
    .IN1(_260_),
    .IN2(_267_),
    .VDD(VDD));
 NOR201 _663_ (.GROUND(GROUND),
    .OUT1(_268_),
    .IN1(\u_core.u_blink.cnt[3] ),
    .IN2(_258_),
    .VDD(VDD));
 OR2101 _664_ (.GROUND(GROUND),
    .OUT1(_269_),
    .IN1(\u_core.press_blink0 ),
    .IN2(_268_),
    .VDD(VDD));
 NOR201 _665_ (.GROUND(GROUND),
    .OUT1(_032_),
    .IN1(_259_),
    .IN2(_269_),
    .VDD(VDD));
 NOR201 _666_ (.GROUND(GROUND),
    .OUT1(_270_),
    .IN1(\u_core.u_blink.cnt[2] ),
    .IN2(_257_),
    .VDD(VDD));
 OR2101 _667_ (.GROUND(GROUND),
    .OUT1(_271_),
    .IN1(\u_core.press_blink0 ),
    .IN2(_270_),
    .VDD(VDD));
 NOR201 _668_ (.GROUND(GROUND),
    .OUT1(_033_),
    .IN1(_258_),
    .IN2(_271_),
    .VDD(VDD));
 NOR201 _669_ (.GROUND(GROUND),
    .OUT1(_272_),
    .IN1(\u_core.u_blink.cnt[1] ),
    .IN2(_256_),
    .VDD(VDD));
 OR2101 _670_ (.GROUND(GROUND),
    .OUT1(_273_),
    .IN1(\u_core.press_blink0 ),
    .IN2(_272_),
    .VDD(VDD));
 NOR201 _671_ (.GROUND(GROUND),
    .OUT1(_034_),
    .IN1(_257_),
    .IN2(_273_),
    .VDD(VDD));
 NOR201 _672_ (.GROUND(GROUND),
    .OUT1(_274_),
    .IN1(\u_core.press_blink0 ),
    .IN2(_221_),
    .VDD(VDD));
 INVR01 _673_ (.GROUND(GROUND),
    .OUT1(_064_),
    .IN1(_274_),
    .VDD(VDD));
 NND201 _674_ (.GROUND(GROUND),
    .OUT1(_275_),
    .IN1(\u_core.u_blink.cnt[0] ),
    .IN2(_274_),
    .VDD(VDD));
 NOR201 _675_ (.GROUND(GROUND),
    .OUT1(_276_),
    .IN1(\u_core.press_blink0 ),
    .IN2(_111_),
    .VDD(VDD));
 NND201 _676_ (.GROUND(GROUND),
    .OUT1(_277_),
    .IN1(_221_),
    .IN2(_276_),
    .VDD(VDD));
 NND201 _677_ (.GROUND(GROUND),
    .OUT1(_035_),
    .IN1(_275_),
    .IN2(_277_),
    .VDD(VDD));
 NND201 _678_ (.GROUND(GROUND),
    .OUT1(_278_),
    .IN1(\u_core.u_counter.count[0] ),
    .IN2(\u_core.press_cnt ),
    .VDD(VDD));
 OR2101 _679_ (.GROUND(GROUND),
    .OUT1(_279_),
    .IN1(_101_),
    .IN2(_278_),
    .VDD(VDD));
 NOR201 _680_ (.GROUND(GROUND),
    .OUT1(_280_),
    .IN1(_109_),
    .IN2(_279_),
    .VDD(VDD));
 XNR200 _681_ (.GROUND(GROUND),
    .OUT1(_036_),
    .IN1(\u_core.u_counter.count[2] ),
    .IN2(_279_),
    .VDD(VDD));
 NOR201 _682_ (.GROUND(GROUND),
    .OUT1(_281_),
    .IN1(\u_core.u_counter.count[2] ),
    .IN2(_017_),
    .VDD(VDD));
 NND201 _683_ (.GROUND(GROUND),
    .OUT1(_282_),
    .IN1(\u_core.press_cnt ),
    .IN2(_281_),
    .VDD(VDD));
 NOR201 _684_ (.GROUND(GROUND),
    .OUT1(_283_),
    .IN1(_185_),
    .IN2(_282_),
    .VDD(VDD));
 NND201 _685_ (.GROUND(GROUND),
    .OUT1(_284_),
    .IN1(_101_),
    .IN2(_278_),
    .VDD(VDD));
 NND201 _686_ (.GROUND(GROUND),
    .OUT1(_285_),
    .IN1(_279_),
    .IN2(_284_),
    .VDD(VDD));
 NOR201 _687_ (.GROUND(GROUND),
    .OUT1(_037_),
    .IN1(_283_),
    .IN2(_285_),
    .VDD(VDD));
 MX2100 _688_ (.GROUND(GROUND),
    .S(\u_core.press_cnt ),
    .D0(\u_core.u_counter.count[0] ),
    .OUT1(_286_),
    .D1(_389_),
    .VDD(VDD));
 INVR01 _689_ (.GROUND(GROUND),
    .OUT1(_038_),
    .IN1(_286_),
    .VDD(VDD));
 AND201 _690_ (.GROUND(GROUND),
    .OUT1(_287_),
    .IN1(\u_core.u_sleep.idle_cnt[1] ),
    .IN2(\u_core.u_sleep.idle_cnt[0] ),
    .VDD(VDD));
 NND201 _691_ (.GROUND(GROUND),
    .OUT1(_288_),
    .IN1(\u_core.u_sleep.idle_cnt[2] ),
    .IN2(_287_),
    .VDD(VDD));
 INVR01 _692_ (.GROUND(GROUND),
    .OUT1(_289_),
    .IN1(_288_),
    .VDD(VDD));
 NOR201 _693_ (.GROUND(GROUND),
    .OUT1(_290_),
    .IN1(_090_),
    .IN2(_288_),
    .VDD(VDD));
 NND201 _694_ (.GROUND(GROUND),
    .OUT1(_291_),
    .IN1(\u_core.u_sleep.idle_cnt[4] ),
    .IN2(_290_),
    .VDD(VDD));
 OR2101 _695_ (.GROUND(GROUND),
    .OUT1(_292_),
    .IN1(_107_),
    .IN2(_291_),
    .VDD(VDD));
 OR2101 _696_ (.GROUND(GROUND),
    .OUT1(_293_),
    .IN1(_102_),
    .IN2(_292_),
    .VDD(VDD));
 OR2101 _697_ (.GROUND(GROUND),
    .OUT1(_294_),
    .IN1(_106_),
    .IN2(_293_),
    .VDD(VDD));
 OR2101 _698_ (.GROUND(GROUND),
    .OUT1(_295_),
    .IN1(_088_),
    .IN2(_294_),
    .VDD(VDD));
 OR2101 _699_ (.GROUND(GROUND),
    .OUT1(_296_),
    .IN1(_087_),
    .IN2(_295_),
    .VDD(VDD));
 OR2101 _700_ (.GROUND(GROUND),
    .OUT1(_297_),
    .IN1(_094_),
    .IN2(_296_),
    .VDD(VDD));
 OR2101 _701_ (.GROUND(GROUND),
    .OUT1(_298_),
    .IN1(_105_),
    .IN2(_297_),
    .VDD(VDD));
 OR2101 _702_ (.GROUND(GROUND),
    .OUT1(_299_),
    .IN1(_086_),
    .IN2(_298_),
    .VDD(VDD));
 OR2101 _703_ (.GROUND(GROUND),
    .OUT1(_300_),
    .IN1(_100_),
    .IN2(_299_),
    .VDD(VDD));
 OR2101 _704_ (.GROUND(GROUND),
    .OUT1(_301_),
    .IN1(_104_),
    .IN2(_300_),
    .VDD(VDD));
 OR2101 _705_ (.GROUND(GROUND),
    .OUT1(_302_),
    .IN1(_103_),
    .IN2(_301_),
    .VDD(VDD));
 OR2101 _706_ (.GROUND(GROUND),
    .OUT1(_303_),
    .IN1(_096_),
    .IN2(_302_),
    .VDD(VDD));
 OR2101 _707_ (.GROUND(GROUND),
    .OUT1(_304_),
    .IN1(_099_),
    .IN2(_303_),
    .VDD(VDD));
 OR2101 _708_ (.GROUND(GROUND),
    .OUT1(_305_),
    .IN1(_093_),
    .IN2(_304_),
    .VDD(VDD));
 NOR201 _709_ (.GROUND(GROUND),
    .OUT1(_306_),
    .IN1(_092_),
    .IN2(_305_),
    .VDD(VDD));
 NND201 _710_ (.GROUND(GROUND),
    .OUT1(_307_),
    .IN1(\u_core.u_sleep.idle_cnt[20] ),
    .IN2(_306_),
    .VDD(VDD));
 NOR201 _711_ (.GROUND(GROUND),
    .OUT1(_308_),
    .IN1(_091_),
    .IN2(_307_),
    .VDD(VDD));
 AND201 _712_ (.GROUND(GROUND),
    .OUT1(_309_),
    .IN1(\u_core.u_sleep.idle_cnt[22] ),
    .IN2(_308_),
    .VDD(VDD));
 INVR01 _713_ (.GROUND(GROUND),
    .OUT1(_310_),
    .IN1(_309_),
    .VDD(VDD));
 NOR201 _714_ (.GROUND(GROUND),
    .OUT1(_311_),
    .IN1(\u_core.u_sleep.idle_cnt[23] ),
    .IN2(_310_),
    .VDD(VDD));
 NOR201 _715_ (.GROUND(GROUND),
    .OUT1(_312_),
    .IN1(\u_core.u_sleep.idle_cnt[22] ),
    .IN2(_308_),
    .VDD(VDD));
 OR2101 _716_ (.GROUND(GROUND),
    .OUT1(_313_),
    .IN1(\u_core.press_sleep2 ),
    .IN2(_312_),
    .VDD(VDD));
 NOR201 _717_ (.GROUND(GROUND),
    .OUT1(_039_),
    .IN1(_311_),
    .IN2(_313_),
    .VDD(VDD));
 AND201 _718_ (.GROUND(GROUND),
    .OUT1(_314_),
    .IN1(\u_core.u_sleep.idle_cnt[23] ),
    .IN2(_309_),
    .VDD(VDD));
 AND201 _719_ (.GROUND(GROUND),
    .OUT1(_315_),
    .IN1(_091_),
    .IN2(_307_),
    .VDD(VDD));
 NOR201 _720_ (.GROUND(GROUND),
    .OUT1(_316_),
    .IN1(_308_),
    .IN2(_315_),
    .VDD(VDD));
 NOR201 _721_ (.GROUND(GROUND),
    .OUT1(_317_),
    .IN1(_314_),
    .IN2(_316_),
    .VDD(VDD));
 NOR201 _722_ (.GROUND(GROUND),
    .OUT1(_040_),
    .IN1(\u_core.press_sleep2 ),
    .IN2(_317_),
    .VDD(VDD));
 XOR200 _723_ (.GROUND(GROUND),
    .OUT1(_318_),
    .IN1(\u_core.u_sleep.idle_cnt[20] ),
    .IN2(_306_),
    .VDD(VDD));
 NOR201 _724_ (.GROUND(GROUND),
    .OUT1(_319_),
    .IN1(_314_),
    .IN2(_318_),
    .VDD(VDD));
 NOR201 _725_ (.GROUND(GROUND),
    .OUT1(_041_),
    .IN1(\u_core.press_sleep2 ),
    .IN2(_319_),
    .VDD(VDD));
 AND201 _726_ (.GROUND(GROUND),
    .OUT1(_320_),
    .IN1(_092_),
    .IN2(_305_),
    .VDD(VDD));
 NOR201 _727_ (.GROUND(GROUND),
    .OUT1(_321_),
    .IN1(_306_),
    .IN2(_320_),
    .VDD(VDD));
 NOR201 _728_ (.GROUND(GROUND),
    .OUT1(_322_),
    .IN1(_314_),
    .IN2(_321_),
    .VDD(VDD));
 NOR201 _729_ (.GROUND(GROUND),
    .OUT1(_042_),
    .IN1(\u_core.press_sleep2 ),
    .IN2(_322_),
    .VDD(VDD));
 NND201 _730_ (.GROUND(GROUND),
    .OUT1(_323_),
    .IN1(_093_),
    .IN2(_304_),
    .VDD(VDD));
 AND201 _731_ (.GROUND(GROUND),
    .OUT1(_324_),
    .IN1(_305_),
    .IN2(_323_),
    .VDD(VDD));
 NOR201 _732_ (.GROUND(GROUND),
    .OUT1(_325_),
    .IN1(_314_),
    .IN2(_324_),
    .VDD(VDD));
 NOR201 _733_ (.GROUND(GROUND),
    .OUT1(_043_),
    .IN1(\u_core.press_sleep2 ),
    .IN2(_325_),
    .VDD(VDD));
 NND201 _734_ (.GROUND(GROUND),
    .OUT1(_326_),
    .IN1(_099_),
    .IN2(_303_),
    .VDD(VDD));
 AND201 _735_ (.GROUND(GROUND),
    .OUT1(_327_),
    .IN1(_304_),
    .IN2(_326_),
    .VDD(VDD));
 NOR201 _736_ (.GROUND(GROUND),
    .OUT1(_328_),
    .IN1(_314_),
    .IN2(_327_),
    .VDD(VDD));
 NOR201 _737_ (.GROUND(GROUND),
    .OUT1(_044_),
    .IN1(\u_core.press_sleep2 ),
    .IN2(_328_),
    .VDD(VDD));
 NND201 _738_ (.GROUND(GROUND),
    .OUT1(_329_),
    .IN1(_096_),
    .IN2(_302_),
    .VDD(VDD));
 AND201 _739_ (.GROUND(GROUND),
    .OUT1(_330_),
    .IN1(_303_),
    .IN2(_329_),
    .VDD(VDD));
 NOR201 _740_ (.GROUND(GROUND),
    .OUT1(_331_),
    .IN1(_314_),
    .IN2(_330_),
    .VDD(VDD));
 NOR201 _741_ (.GROUND(GROUND),
    .OUT1(_045_),
    .IN1(\u_core.press_sleep2 ),
    .IN2(_331_),
    .VDD(VDD));
 NND201 _742_ (.GROUND(GROUND),
    .OUT1(_332_),
    .IN1(_104_),
    .IN2(_300_),
    .VDD(VDD));
 AND201 _743_ (.GROUND(GROUND),
    .OUT1(_333_),
    .IN1(_301_),
    .IN2(_332_),
    .VDD(VDD));
 NOR201 _744_ (.GROUND(GROUND),
    .OUT1(_334_),
    .IN1(_314_),
    .IN2(_333_),
    .VDD(VDD));
 NOR201 _745_ (.GROUND(GROUND),
    .OUT1(_046_),
    .IN1(\u_core.press_sleep1 ),
    .IN2(_334_),
    .VDD(VDD));
 NND201 _746_ (.GROUND(GROUND),
    .OUT1(_335_),
    .IN1(_100_),
    .IN2(_299_),
    .VDD(VDD));
 AND201 _747_ (.GROUND(GROUND),
    .OUT1(_336_),
    .IN1(_300_),
    .IN2(_335_),
    .VDD(VDD));
 NOR201 _748_ (.GROUND(GROUND),
    .OUT1(_337_),
    .IN1(_314_),
    .IN2(_336_),
    .VDD(VDD));
 NOR201 _749_ (.GROUND(GROUND),
    .OUT1(_047_),
    .IN1(\u_core.press_sleep1 ),
    .IN2(_337_),
    .VDD(VDD));
 NND201 _750_ (.GROUND(GROUND),
    .OUT1(_338_),
    .IN1(_086_),
    .IN2(_298_),
    .VDD(VDD));
 AND201 _751_ (.GROUND(GROUND),
    .OUT1(_339_),
    .IN1(_299_),
    .IN2(_338_),
    .VDD(VDD));
 NOR201 _752_ (.GROUND(GROUND),
    .OUT1(_340_),
    .IN1(_314_),
    .IN2(_339_),
    .VDD(VDD));
 NOR201 _753_ (.GROUND(GROUND),
    .OUT1(_048_),
    .IN1(\u_core.press_sleep1 ),
    .IN2(_340_),
    .VDD(VDD));
 NND201 _754_ (.GROUND(GROUND),
    .OUT1(_341_),
    .IN1(_105_),
    .IN2(_297_),
    .VDD(VDD));
 AND201 _755_ (.GROUND(GROUND),
    .OUT1(_342_),
    .IN1(_298_),
    .IN2(_341_),
    .VDD(VDD));
 NOR201 _756_ (.GROUND(GROUND),
    .OUT1(_343_),
    .IN1(_314_),
    .IN2(_342_),
    .VDD(VDD));
 NOR201 _757_ (.GROUND(GROUND),
    .OUT1(_049_),
    .IN1(\u_core.press_sleep1 ),
    .IN2(_343_),
    .VDD(VDD));
 NND201 _758_ (.GROUND(GROUND),
    .OUT1(_344_),
    .IN1(_094_),
    .IN2(_296_),
    .VDD(VDD));
 AND201 _759_ (.GROUND(GROUND),
    .OUT1(_345_),
    .IN1(_297_),
    .IN2(_344_),
    .VDD(VDD));
 NOR201 _760_ (.GROUND(GROUND),
    .OUT1(_346_),
    .IN1(_314_),
    .IN2(_345_),
    .VDD(VDD));
 NOR201 _761_ (.GROUND(GROUND),
    .OUT1(_050_),
    .IN1(\u_core.press_sleep1 ),
    .IN2(_346_),
    .VDD(VDD));
 NND201 _762_ (.GROUND(GROUND),
    .OUT1(_347_),
    .IN1(_087_),
    .IN2(_295_),
    .VDD(VDD));
 AND201 _763_ (.GROUND(GROUND),
    .OUT1(_348_),
    .IN1(_296_),
    .IN2(_347_),
    .VDD(VDD));
 NOR201 _764_ (.GROUND(GROUND),
    .OUT1(_349_),
    .IN1(_314_),
    .IN2(_348_),
    .VDD(VDD));
 NOR201 _765_ (.GROUND(GROUND),
    .OUT1(_051_),
    .IN1(\u_core.press_sleep1 ),
    .IN2(_349_),
    .VDD(VDD));
 NND201 _766_ (.GROUND(GROUND),
    .OUT1(_350_),
    .IN1(_088_),
    .IN2(_294_),
    .VDD(VDD));
 AND201 _767_ (.GROUND(GROUND),
    .OUT1(_351_),
    .IN1(_295_),
    .IN2(_350_),
    .VDD(VDD));
 NOR201 _768_ (.GROUND(GROUND),
    .OUT1(_352_),
    .IN1(_314_),
    .IN2(_351_),
    .VDD(VDD));
 NOR201 _769_ (.GROUND(GROUND),
    .OUT1(_052_),
    .IN1(\u_core.press_sleep1 ),
    .IN2(_352_),
    .VDD(VDD));
 NND201 _770_ (.GROUND(GROUND),
    .OUT1(_353_),
    .IN1(_102_),
    .IN2(_292_),
    .VDD(VDD));
 AND201 _771_ (.GROUND(GROUND),
    .OUT1(_354_),
    .IN1(_293_),
    .IN2(_353_),
    .VDD(VDD));
 NOR201 _772_ (.GROUND(GROUND),
    .OUT1(_355_),
    .IN1(_314_),
    .IN2(_354_),
    .VDD(VDD));
 NOR201 _773_ (.GROUND(GROUND),
    .OUT1(_053_),
    .IN1(\u_core.press_sleep0 ),
    .IN2(_355_),
    .VDD(VDD));
 NND201 _774_ (.GROUND(GROUND),
    .OUT1(_356_),
    .IN1(_107_),
    .IN2(_291_),
    .VDD(VDD));
 AND201 _775_ (.GROUND(GROUND),
    .OUT1(_357_),
    .IN1(_292_),
    .IN2(_356_),
    .VDD(VDD));
 NOR201 _776_ (.GROUND(GROUND),
    .OUT1(_358_),
    .IN1(_314_),
    .IN2(_357_),
    .VDD(VDD));
 NOR201 _777_ (.GROUND(GROUND),
    .OUT1(_054_),
    .IN1(\u_core.press_sleep0 ),
    .IN2(_358_),
    .VDD(VDD));
 XOR200 _778_ (.GROUND(GROUND),
    .OUT1(_359_),
    .IN1(\u_core.u_sleep.idle_cnt[4] ),
    .IN2(_290_),
    .VDD(VDD));
 NOR201 _779_ (.GROUND(GROUND),
    .OUT1(_360_),
    .IN1(_314_),
    .IN2(_359_),
    .VDD(VDD));
 NOR201 _780_ (.GROUND(GROUND),
    .OUT1(_055_),
    .IN1(\u_core.press_sleep0 ),
    .IN2(_360_),
    .VDD(VDD));
 NOR201 _781_ (.GROUND(GROUND),
    .OUT1(_361_),
    .IN1(\u_core.u_sleep.idle_cnt[3] ),
    .IN2(_289_),
    .VDD(VDD));
 NOR201 _782_ (.GROUND(GROUND),
    .OUT1(_362_),
    .IN1(_290_),
    .IN2(_361_),
    .VDD(VDD));
 NOR201 _783_ (.GROUND(GROUND),
    .OUT1(_363_),
    .IN1(_314_),
    .IN2(_362_),
    .VDD(VDD));
 NOR201 _784_ (.GROUND(GROUND),
    .OUT1(_056_),
    .IN1(\u_core.press_sleep0 ),
    .IN2(_363_),
    .VDD(VDD));
 NOR201 _785_ (.GROUND(GROUND),
    .OUT1(_364_),
    .IN1(\u_core.u_sleep.idle_cnt[2] ),
    .IN2(_287_),
    .VDD(VDD));
 NOR201 _786_ (.GROUND(GROUND),
    .OUT1(_365_),
    .IN1(_289_),
    .IN2(_364_),
    .VDD(VDD));
 NOR201 _787_ (.GROUND(GROUND),
    .OUT1(_366_),
    .IN1(_314_),
    .IN2(_365_),
    .VDD(VDD));
 NOR201 _788_ (.GROUND(GROUND),
    .OUT1(_057_),
    .IN1(\u_core.press_sleep0 ),
    .IN2(_366_),
    .VDD(VDD));
 NOR201 _789_ (.GROUND(GROUND),
    .OUT1(_367_),
    .IN1(\u_core.u_sleep.idle_cnt[1] ),
    .IN2(\u_core.u_sleep.idle_cnt[0] ),
    .VDD(VDD));
 NOR201 _790_ (.GROUND(GROUND),
    .OUT1(_368_),
    .IN1(_287_),
    .IN2(_367_),
    .VDD(VDD));
 NOR201 _791_ (.GROUND(GROUND),
    .OUT1(_369_),
    .IN1(_314_),
    .IN2(_368_),
    .VDD(VDD));
 NOR201 _792_ (.GROUND(GROUND),
    .OUT1(_058_),
    .IN1(\u_core.press_sleep0 ),
    .IN2(_369_),
    .VDD(VDD));
 NOR201 _793_ (.GROUND(GROUND),
    .OUT1(_370_),
    .IN1(\u_core.u_sleep.nxt[0] ),
    .IN2(_314_),
    .VDD(VDD));
 NOR201 _794_ (.GROUND(GROUND),
    .OUT1(_059_),
    .IN1(\u_core.press_sleep0 ),
    .IN2(_370_),
    .VDD(VDD));
 NOR201 _795_ (.GROUND(GROUND),
    .OUT1(_371_),
    .IN1(_177_),
    .IN2(_186_),
    .VDD(VDD));
 NOR201 _796_ (.GROUND(GROUND),
    .OUT1(_372_),
    .IN1(\u_core.u_counter.count[3] ),
    .IN2(_371_),
    .VDD(VDD));
 OR2101 _797_ (.GROUND(GROUND),
    .OUT1(\seg_c[6] ),
    .IN1(_181_),
    .IN2(_372_),
    .VDD(VDD));
 NND201 _798_ (.GROUND(GROUND),
    .OUT1(_373_),
    .IN1(_103_),
    .IN2(_301_),
    .VDD(VDD));
 AND201 _799_ (.GROUND(GROUND),
    .OUT1(_374_),
    .IN1(_302_),
    .IN2(_373_),
    .VDD(VDD));
 NOR201 _800_ (.GROUND(GROUND),
    .OUT1(_375_),
    .IN1(_314_),
    .IN2(_374_),
    .VDD(VDD));
 NOR201 _801_ (.GROUND(GROUND),
    .OUT1(_060_),
    .IN1(\u_core.press_sleep1 ),
    .IN2(_375_),
    .VDD(VDD));
 MX2100 _802_ (.GROUND(GROUND),
    .S(_145_),
    .D0(\u_core.u_debounce.btn_sync_1 ),
    .OUT1(_376_),
    .D1(\u_core.u_debounce.btn_out ),
    .VDD(VDD));
 INVR01 _803_ (.GROUND(GROUND),
    .OUT1(_061_),
    .IN1(_376_),
    .VDD(VDD));
 NND201 _804_ (.GROUND(GROUND),
    .OUT1(_377_),
    .IN1(_106_),
    .IN2(_293_),
    .VDD(VDD));
 AND201 _805_ (.GROUND(GROUND),
    .OUT1(_378_),
    .IN1(_294_),
    .IN2(_377_),
    .VDD(VDD));
 NOR201 _806_ (.GROUND(GROUND),
    .OUT1(_379_),
    .IN1(_314_),
    .IN2(_378_),
    .VDD(VDD));
 NOR201 _807_ (.GROUND(GROUND),
    .OUT1(_062_),
    .IN1(\u_core.press_sleep0 ),
    .IN2(_379_),
    .VDD(VDD));
 NOR201 _808_ (.GROUND(GROUND),
    .OUT1(_380_),
    .IN1(\u_core.press_sleep0 ),
    .IN2(_314_),
    .VDD(VDD));
 MX2100 _809_ (.GROUND(GROUND),
    .S(_380_),
    .D0(_113_),
    .OUT1(_063_),
    .D1(_112_),
    .VDD(VDD));
 AND201 _810_ (.GROUND(GROUND),
    .OUT1(\u_core.press_pulse ),
    .IN1(\u_core.u_debounce.btn_out ),
    .IN2(_001_),
    .VDD(VDD));
 NOR201 _811_ (.GROUND(GROUND),
    .OUT1(_381_),
    .IN1(\u_core.u_sleep.idle_cnt[23] ),
    .IN2(_309_),
    .VDD(VDD));
 NOR201 _812_ (.GROUND(GROUND),
    .OUT1(_065_),
    .IN1(\u_core.press_sleep2 ),
    .IN2(_381_),
    .VDD(VDD));
 AND201 _813_ (.GROUND(GROUND),
    .OUT1(_382_),
    .IN1(_097_),
    .IN2(_235_),
    .VDD(VDD));
 NOR201 _814_ (.GROUND(GROUND),
    .OUT1(_066_),
    .IN1(\u_core.press_blink2 ),
    .IN2(_382_),
    .VDD(VDD));
 NOR201 _815_ (.GROUND(GROUND),
    .OUT1(_383_),
    .IN1(\u_core.u_blink.cnt[15] ),
    .IN2(_230_),
    .VDD(VDD));
 OR2101 _816_ (.GROUND(GROUND),
    .OUT1(_384_),
    .IN1(\u_core.press_blink1 ),
    .IN2(_383_),
    .VDD(VDD));
 NOR201 _817_ (.GROUND(GROUND),
    .OUT1(_067_),
    .IN1(_231_),
    .IN2(_384_),
    .VDD(VDD));
 XNR200 _818_ (.GROUND(GROUND),
    .OUT1(_385_),
    .IN1(\u_core.u_counter.count[3] ),
    .IN2(_280_),
    .VDD(VDD));
 NOR201 _819_ (.GROUND(GROUND),
    .OUT1(_068_),
    .IN1(_283_),
    .IN2(_385_),
    .VDD(VDD));
 XNR200 _820_ (.GROUND(GROUND),
    .OUT1(_386_),
    .IN1(\u_core.u_debounce.stable_cnt[15] ),
    .IN2(_128_),
    .VDD(VDD));
 AND201 _821_ (.GROUND(GROUND),
    .OUT1(_076_),
    .IN1(_147_),
    .IN2(_386_),
    .VDD(VDD));
 NOR201 _822_ (.GROUND(GROUND),
    .OUT1(_387_),
    .IN1(\u_core.u_blink.cnt[7] ),
    .IN2(_222_),
    .VDD(VDD));
 OR2101 _823_ (.GROUND(GROUND),
    .OUT1(_388_),
    .IN1(\u_core.press_blink0 ),
    .IN2(_387_),
    .VDD(VDD));
 NOR201 _824_ (.GROUND(GROUND),
    .OUT1(_069_),
    .IN1(_223_),
    .IN2(_388_),
    .VDD(VDD));
 DFCL11 _825_ (.Q(\u_core.u_debounce.btn_sync_0 ),
    .GROUND(GROUND),
    .C(clknet_4_5_0_clk_c),
    .D(btn_c),
    .QB(_398_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _826_ (.Q(\u_core.u_debounce.stable_cnt[0] ),
    .GROUND(GROUND),
    .C(clknet_4_5_0_clk_c),
    .D(_070_),
    .QB(_390_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _827_ (.Q(\u_core.u_debounce.stable_cnt[1] ),
    .GROUND(GROUND),
    .C(clknet_4_4_0_clk_c),
    .D(_077_),
    .QB(_016_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _828_ (.Q(\u_core.u_debounce.stable_cnt[2] ),
    .GROUND(GROUND),
    .C(clknet_4_7_0_clk_c),
    .D(_078_),
    .QB(_015_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _829_ (.Q(\u_core.u_debounce.stable_cnt[3] ),
    .GROUND(GROUND),
    .C(clknet_4_7_0_clk_c),
    .D(_079_),
    .QB(_014_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _830_ (.Q(\u_core.u_debounce.stable_cnt[4] ),
    .GROUND(GROUND),
    .C(clknet_4_6_0_clk_c),
    .D(_080_),
    .QB(_013_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _831_ (.Q(\u_core.u_debounce.stable_cnt[5] ),
    .GROUND(GROUND),
    .C(clknet_4_6_0_clk_c),
    .D(_081_),
    .QB(_012_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _832_ (.Q(\u_core.u_debounce.stable_cnt[6] ),
    .GROUND(GROUND),
    .C(clknet_4_3_0_clk_c),
    .D(_082_),
    .QB(_011_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _833_ (.Q(\u_core.u_debounce.stable_cnt[7] ),
    .GROUND(GROUND),
    .C(clknet_4_6_0_clk_c),
    .D(_083_),
    .QB(_010_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _834_ (.Q(\u_core.u_debounce.stable_cnt[8] ),
    .GROUND(GROUND),
    .C(clknet_4_4_0_clk_c),
    .D(_084_),
    .QB(_009_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _835_ (.Q(\u_core.u_debounce.stable_cnt[9] ),
    .GROUND(GROUND),
    .C(clknet_4_6_0_clk_c),
    .D(_085_),
    .QB(_008_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _836_ (.Q(\u_core.u_debounce.stable_cnt[10] ),
    .GROUND(GROUND),
    .C(clknet_4_4_0_clk_c),
    .D(_071_),
    .QB(_007_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _837_ (.Q(\u_core.u_debounce.stable_cnt[11] ),
    .GROUND(GROUND),
    .C(clknet_4_4_0_clk_c),
    .D(_072_),
    .QB(_006_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _838_ (.Q(\u_core.u_debounce.stable_cnt[12] ),
    .GROUND(GROUND),
    .C(clknet_4_5_0_clk_c),
    .D(_073_),
    .QB(_005_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _839_ (.Q(\u_core.u_debounce.stable_cnt[13] ),
    .GROUND(GROUND),
    .C(clknet_4_4_0_clk_c),
    .D(_074_),
    .QB(_004_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _840_ (.Q(\u_core.u_debounce.stable_cnt[14] ),
    .GROUND(GROUND),
    .C(clknet_4_1_0_clk_c),
    .D(_075_),
    .QB(_003_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _841_ (.Q(\u_core.u_debounce.stable_cnt[15] ),
    .GROUND(GROUND),
    .C(clknet_4_1_0_clk_c),
    .D(_076_),
    .QB(_000_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _842_ (.Q(\u_core.u_debounce.btn_sync_1 ),
    .GROUND(GROUND),
    .C(clknet_4_5_0_clk_c),
    .D(\u_core.u_debounce.btn_sync_0 ),
    .QB(_440_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _843_ (.Q(\u_core.press_blink2 ),
    .GROUND(GROUND),
    .C(clknet_4_2_0_clk_c),
    .D(\u_core.press_pulse ),
    .QB(_441_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _844_ (.Q(\u_core.press_blink0 ),
    .GROUND(GROUND),
    .C(clknet_4_3_0_clk_c),
    .D(\u_core.press_pulse ),
    .QB(_393_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _845_ (.Q(\u_core.press_sleep0 ),
    .GROUND(GROUND),
    .C(clknet_4_6_0_clk_c),
    .D(\u_core.press_pulse ),
    .QB(_018_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _846_ (.Q(\u_core.press_cnt ),
    .GROUND(GROUND),
    .C(clknet_4_10_0_clk_c),
    .D(\u_core.press_pulse ),
    .QB(_442_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _847_ (.Q(\u_core.press_sleep1 ),
    .GROUND(GROUND),
    .C(clknet_4_13_0_clk_c),
    .D(\u_core.press_pulse ),
    .QB(_443_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _848_ (.Q(\u_core.press_sleep2 ),
    .GROUND(GROUND),
    .C(clknet_4_11_0_clk_c),
    .D(\u_core.press_pulse ),
    .QB(_444_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _849_ (.Q(\u_core.press_blink1 ),
    .GROUND(GROUND),
    .C(clknet_4_8_0_clk_c),
    .D(\u_core.press_pulse ),
    .QB(_445_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _850_ (.Q(\u_core.u_blink.pulse ),
    .GROUND(GROUND),
    .C(clknet_4_0_0_clk_c),
    .D(_064_),
    .QB(_396_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _851_ (.Q(\u_core.u_debounce.btn_out ),
    .GROUND(GROUND),
    .C(clknet_4_5_0_clk_c),
    .D(_061_),
    .QB(_437_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _852_ (.Q(\u_core.u_sleep.idle_cnt[0] ),
    .GROUND(GROUND),
    .C(clknet_4_9_0_clk_c),
    .D(_059_),
    .QB(\u_core.u_sleep.nxt[0] ),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _853_ (.Q(\u_core.u_sleep.idle_cnt[1] ),
    .GROUND(GROUND),
    .C(clknet_4_9_0_clk_c),
    .D(_058_),
    .QB(_399_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _854_ (.Q(\u_core.u_sleep.idle_cnt[2] ),
    .GROUND(GROUND),
    .C(clknet_4_9_0_clk_c),
    .D(_057_),
    .QB(_400_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _855_ (.Q(\u_core.u_sleep.idle_cnt[3] ),
    .GROUND(GROUND),
    .C(clknet_4_12_0_clk_c),
    .D(_056_),
    .QB(_401_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _856_ (.Q(\u_core.u_sleep.idle_cnt[4] ),
    .GROUND(GROUND),
    .C(clknet_4_12_0_clk_c),
    .D(_055_),
    .QB(_402_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _857_ (.Q(\u_core.u_sleep.idle_cnt[5] ),
    .GROUND(GROUND),
    .C(clknet_4_7_0_clk_c),
    .D(_054_),
    .QB(_403_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _858_ (.Q(\u_core.u_sleep.idle_cnt[6] ),
    .GROUND(GROUND),
    .C(clknet_4_12_0_clk_c),
    .D(_053_),
    .QB(_404_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _859_ (.Q(\u_core.u_sleep.idle_cnt[7] ),
    .GROUND(GROUND),
    .C(clknet_4_11_0_clk_c),
    .D(_062_),
    .QB(_397_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _860_ (.Q(\u_core.u_sleep.idle_cnt[8] ),
    .GROUND(GROUND),
    .C(clknet_4_12_0_clk_c),
    .D(_052_),
    .QB(_405_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _861_ (.Q(\u_core.u_sleep.idle_cnt[9] ),
    .GROUND(GROUND),
    .C(clknet_4_13_0_clk_c),
    .D(_051_),
    .QB(_406_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _862_ (.Q(\u_core.u_sleep.idle_cnt[10] ),
    .GROUND(GROUND),
    .C(clknet_4_13_0_clk_c),
    .D(_050_),
    .QB(_407_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _863_ (.Q(\u_core.u_sleep.idle_cnt[11] ),
    .GROUND(GROUND),
    .C(clknet_4_15_0_clk_c),
    .D(_049_),
    .QB(_408_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _864_ (.Q(\u_core.u_sleep.idle_cnt[12] ),
    .GROUND(GROUND),
    .C(clknet_4_15_0_clk_c),
    .D(_048_),
    .QB(_409_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _865_ (.Q(\u_core.u_sleep.idle_cnt[13] ),
    .GROUND(GROUND),
    .C(clknet_4_15_0_clk_c),
    .D(_047_),
    .QB(_410_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _866_ (.Q(\u_core.u_sleep.idle_cnt[14] ),
    .GROUND(GROUND),
    .C(clknet_4_15_0_clk_c),
    .D(_046_),
    .QB(_411_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _867_ (.Q(\u_core.u_sleep.idle_cnt[15] ),
    .GROUND(GROUND),
    .C(clknet_4_13_0_clk_c),
    .D(_060_),
    .QB(_436_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _868_ (.Q(\u_core.u_sleep.idle_cnt[16] ),
    .GROUND(GROUND),
    .C(clknet_4_14_0_clk_c),
    .D(_045_),
    .QB(_412_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _869_ (.Q(\u_core.u_sleep.idle_cnt[17] ),
    .GROUND(GROUND),
    .C(clknet_4_14_0_clk_c),
    .D(_044_),
    .QB(_413_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _870_ (.Q(\u_core.u_sleep.idle_cnt[18] ),
    .GROUND(GROUND),
    .C(clknet_4_14_0_clk_c),
    .D(_043_),
    .QB(_414_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _871_ (.Q(\u_core.u_sleep.idle_cnt[19] ),
    .GROUND(GROUND),
    .C(clknet_4_13_0_clk_c),
    .D(_042_),
    .QB(_415_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _872_ (.Q(\u_core.u_sleep.idle_cnt[20] ),
    .GROUND(GROUND),
    .C(clknet_4_11_0_clk_c),
    .D(_041_),
    .QB(_416_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _873_ (.Q(\u_core.u_sleep.idle_cnt[21] ),
    .GROUND(GROUND),
    .C(clknet_4_12_0_clk_c),
    .D(_040_),
    .QB(_417_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _874_ (.Q(\u_core.u_sleep.idle_cnt[22] ),
    .GROUND(GROUND),
    .C(clknet_4_9_0_clk_c),
    .D(_039_),
    .QB(_418_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _875_ (.Q(\u_core.u_sleep.idle_cnt[23] ),
    .GROUND(GROUND),
    .C(clknet_4_9_0_clk_c),
    .D(_065_),
    .QB(_395_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _876_ (.Q(\u_core.u_sleep.sleep_out ),
    .GROUND(GROUND),
    .C(clknet_4_7_0_clk_c),
    .D(_063_),
    .QB(_438_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _877_ (.Q(\u_core.u_counter.count[0] ),
    .GROUND(GROUND),
    .C(clknet_4_11_0_clk_c),
    .D(_038_),
    .QB(_389_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _878_ (.Q(\u_core.u_counter.count[1] ),
    .GROUND(GROUND),
    .C(clknet_4_10_0_clk_c),
    .D(_037_),
    .QB(_002_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _879_ (.Q(\u_core.u_counter.count[2] ),
    .GROUND(GROUND),
    .C(clknet_4_10_0_clk_c),
    .D(_036_),
    .QB(_419_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _880_ (.Q(\u_core.u_counter.count[3] ),
    .GROUND(GROUND),
    .C(clknet_4_10_0_clk_c),
    .D(_068_),
    .QB(_017_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _881_ (.Q(\u_core.u_blink.cnt[0] ),
    .GROUND(GROUND),
    .C(clknet_4_0_0_clk_c),
    .D(_035_),
    .QB(\u_core.u_blink.nxt[0] ),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _882_ (.Q(\u_core.u_blink.cnt[1] ),
    .GROUND(GROUND),
    .C(clknet_4_0_0_clk_c),
    .D(_034_),
    .QB(_420_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _883_ (.Q(\u_core.u_blink.cnt[2] ),
    .GROUND(GROUND),
    .C(clknet_4_0_0_clk_c),
    .D(_033_),
    .QB(_421_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _884_ (.Q(\u_core.u_blink.cnt[3] ),
    .GROUND(GROUND),
    .C(clknet_4_0_0_clk_c),
    .D(_032_),
    .QB(_422_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _885_ (.Q(\u_core.u_blink.cnt[4] ),
    .GROUND(GROUND),
    .C(clknet_4_1_0_clk_c),
    .D(_031_),
    .QB(_423_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _886_ (.Q(\u_core.u_blink.cnt[5] ),
    .GROUND(GROUND),
    .C(clknet_4_1_0_clk_c),
    .D(_030_),
    .QB(_424_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _887_ (.Q(\u_core.u_blink.cnt[6] ),
    .GROUND(GROUND),
    .C(clknet_4_1_0_clk_c),
    .D(_029_),
    .QB(_425_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _888_ (.Q(\u_core.u_blink.cnt[7] ),
    .GROUND(GROUND),
    .C(clknet_4_3_0_clk_c),
    .D(_069_),
    .QB(_391_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _889_ (.Q(\u_core.u_blink.cnt[8] ),
    .GROUND(GROUND),
    .C(clknet_4_3_0_clk_c),
    .D(_028_),
    .QB(_426_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _890_ (.Q(\u_core.u_blink.cnt[9] ),
    .GROUND(GROUND),
    .C(clknet_4_8_0_clk_c),
    .D(_027_),
    .QB(_427_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _891_ (.Q(\u_core.u_blink.cnt[10] ),
    .GROUND(GROUND),
    .C(clknet_4_8_0_clk_c),
    .D(_026_),
    .QB(_428_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _892_ (.Q(\u_core.u_blink.cnt[11] ),
    .GROUND(GROUND),
    .C(clknet_4_11_0_clk_c),
    .D(_025_),
    .QB(_429_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _893_ (.Q(\u_core.u_blink.cnt[12] ),
    .GROUND(GROUND),
    .C(clknet_4_10_0_clk_c),
    .D(_024_),
    .QB(_430_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _894_ (.Q(\u_core.u_blink.cnt[13] ),
    .GROUND(GROUND),
    .C(clknet_4_8_0_clk_c),
    .D(_023_),
    .QB(_431_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _895_ (.Q(\u_core.u_blink.cnt[14] ),
    .GROUND(GROUND),
    .C(clknet_4_3_0_clk_c),
    .D(_022_),
    .QB(_432_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _896_ (.Q(\u_core.u_blink.cnt[15] ),
    .GROUND(GROUND),
    .C(clknet_4_2_0_clk_c),
    .D(_067_),
    .QB(_439_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _897_ (.Q(\u_core.u_blink.cnt[16] ),
    .GROUND(GROUND),
    .C(clknet_4_8_0_clk_c),
    .D(_021_),
    .QB(_433_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _898_ (.Q(\u_core.u_blink.cnt[17] ),
    .GROUND(GROUND),
    .C(clknet_4_2_0_clk_c),
    .D(_020_),
    .QB(_434_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _899_ (.Q(\u_core.u_blink.cnt[18] ),
    .GROUND(GROUND),
    .C(clknet_4_2_0_clk_c),
    .D(_019_),
    .QB(_435_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _900_ (.Q(\u_core.u_blink.cnt[19] ),
    .GROUND(GROUND),
    .C(clknet_4_2_0_clk_c),
    .D(_066_),
    .QB(_394_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 DFCL11 _901_ (.Q(rst_sync_0),
    .GROUND(GROUND),
    .C(clknet_4_14_0_clk_c),
    .D(rst_n_c),
    .QB(_446_),
    .CLR(rst_n_c),
    .VDD(VDD));
 DFCL11 _902_ (.Q(rst_sync_1),
    .GROUND(GROUND),
    .C(clknet_4_14_0_clk_c),
    .D(rst_sync_0),
    .QB(_392_),
    .CLR(rst_n_c),
    .VDD(VDD));
 DFCL11 _903_ (.Q(\u_core.u_edge.sig_prev ),
    .GROUND(GROUND),
    .C(clknet_4_7_0_clk_c),
    .D(\u_core.u_debounce.btn_out ),
    .QB(_001_),
    .CLR(rst_sync_1),
    .VDD(VDD));
 INVR05 clk_par_inv (.GROUND(GROUND),
    .OUT1(clk_c_par),
    .IN1(clk_c),
    .VDD(VDD));
 INVR05 clkbuf_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_0_clk_c),
    .IN1(clk_c_par),
    .VDD(VDD));
 INVR05 clkbuf_1_0_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_1_0_0_clk_c),
    .IN1(clknet_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_1_1_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_1_1_0_clk_c),
    .IN1(clknet_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_2_0_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_2_0_0_clk_c),
    .IN1(clknet_1_0_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_2_1_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_2_1_0_clk_c),
    .IN1(clknet_1_0_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_2_2_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_2_2_0_clk_c),
    .IN1(clknet_1_1_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_2_3_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_2_3_0_clk_c),
    .IN1(clknet_1_1_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_3_0_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_3_0_0_clk_c),
    .IN1(clknet_2_0_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_3_1_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_3_1_0_clk_c),
    .IN1(clknet_2_0_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_3_2_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_3_2_0_clk_c),
    .IN1(clknet_2_1_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_3_3_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_3_3_0_clk_c),
    .IN1(clknet_2_1_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_3_4_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_3_4_0_clk_c),
    .IN1(clknet_2_2_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_3_5_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_3_5_0_clk_c),
    .IN1(clknet_2_2_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_3_6_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_3_6_0_clk_c),
    .IN1(clknet_2_3_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_3_7_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_3_7_0_clk_c),
    .IN1(clknet_2_3_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_4_0_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_4_0_0_clk_c),
    .IN1(clknet_3_0_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_4_10_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_4_10_0_clk_c),
    .IN1(clknet_3_5_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_4_11_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_4_11_0_clk_c),
    .IN1(clknet_3_5_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_4_12_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_4_12_0_clk_c),
    .IN1(clknet_3_6_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_4_13_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_4_13_0_clk_c),
    .IN1(clknet_3_6_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_4_14_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_4_14_0_clk_c),
    .IN1(clknet_3_7_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_4_15_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_4_15_0_clk_c),
    .IN1(clknet_3_7_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_4_1_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_4_1_0_clk_c),
    .IN1(clknet_3_0_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_4_2_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_4_2_0_clk_c),
    .IN1(clknet_3_1_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_4_3_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_4_3_0_clk_c),
    .IN1(clknet_3_1_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_4_4_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_4_4_0_clk_c),
    .IN1(clknet_3_2_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_4_5_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_4_5_0_clk_c),
    .IN1(clknet_3_2_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_4_6_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_4_6_0_clk_c),
    .IN1(clknet_3_3_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_4_7_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_4_7_0_clk_c),
    .IN1(clknet_3_3_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_4_8_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_4_8_0_clk_c),
    .IN1(clknet_3_4_0_clk_c),
    .VDD(VDD));
 INVR05 clkbuf_4_9_0_clk_c (.GROUND(GROUND),
    .OUT1(clknet_4_9_0_clk_c),
    .IN1(clknet_3_4_0_clk_c),
    .VDD(VDD));
 INVR02 u_drv_led_1 (.GROUND(GROUND),
    .OUT1(\drv_led[1] ),
    .IN1(\u_core.u_blink.pulse ),
    .VDD(VDD));
 INVR05 u_drv_led_2 (.GROUND(GROUND),
    .OUT1(\drv_led[2] ),
    .IN1(\drv_led[1] ),
    .VDD(VDD));
 INVR05 u_drv_led_3 (.GROUND(GROUND),
    .OUT1(\drv_led[3] ),
    .IN1(\drv_led[2] ),
    .VDD(VDD));
 INVR05 u_drv_led_4 (.GROUND(GROUND),
    .OUT1(\drv_led[4] ),
    .IN1(\drv_led[3] ),
    .VDD(VDD));
 INVR02 u_drv_seg0_1 (.GROUND(GROUND),
    .OUT1(\drv_seg0[1] ),
    .IN1(\seg_c[0] ),
    .VDD(VDD));
 INVR05 u_drv_seg0_2 (.GROUND(GROUND),
    .OUT1(\drv_seg0[2] ),
    .IN1(\drv_seg0[1] ),
    .VDD(VDD));
 INVR05 u_drv_seg0_3 (.GROUND(GROUND),
    .OUT1(\drv_seg0[3] ),
    .IN1(\drv_seg0[2] ),
    .VDD(VDD));
 INVR05 u_drv_seg0_4 (.GROUND(GROUND),
    .OUT1(\drv_seg0[4] ),
    .IN1(\drv_seg0[3] ),
    .VDD(VDD));
 INVR02 u_drv_seg1_1 (.GROUND(GROUND),
    .OUT1(\drv_seg1[1] ),
    .IN1(\seg_c[1] ),
    .VDD(VDD));
 INVR05 u_drv_seg1_2 (.GROUND(GROUND),
    .OUT1(\drv_seg1[2] ),
    .IN1(\drv_seg1[1] ),
    .VDD(VDD));
 INVR05 u_drv_seg1_3 (.GROUND(GROUND),
    .OUT1(\drv_seg1[3] ),
    .IN1(\drv_seg1[2] ),
    .VDD(VDD));
 INVR05 u_drv_seg1_4 (.GROUND(GROUND),
    .OUT1(\drv_seg1[4] ),
    .IN1(\drv_seg1[3] ),
    .VDD(VDD));
 INVR02 u_drv_seg2_1 (.GROUND(GROUND),
    .OUT1(\drv_seg2[1] ),
    .IN1(\seg_c[2] ),
    .VDD(VDD));
 INVR05 u_drv_seg2_2 (.GROUND(GROUND),
    .OUT1(\drv_seg2[2] ),
    .IN1(\drv_seg2[1] ),
    .VDD(VDD));
 INVR05 u_drv_seg2_3 (.GROUND(GROUND),
    .OUT1(\drv_seg2[3] ),
    .IN1(\drv_seg2[2] ),
    .VDD(VDD));
 INVR05 u_drv_seg2_4 (.GROUND(GROUND),
    .OUT1(\drv_seg2[4] ),
    .IN1(\drv_seg2[3] ),
    .VDD(VDD));
 INVR02 u_drv_seg3_1 (.GROUND(GROUND),
    .OUT1(\drv_seg3[1] ),
    .IN1(\seg_c[3] ),
    .VDD(VDD));
 INVR05 u_drv_seg3_2 (.GROUND(GROUND),
    .OUT1(\drv_seg3[2] ),
    .IN1(\drv_seg3[1] ),
    .VDD(VDD));
 INVR05 u_drv_seg3_3 (.GROUND(GROUND),
    .OUT1(\drv_seg3[3] ),
    .IN1(\drv_seg3[2] ),
    .VDD(VDD));
 INVR05 u_drv_seg3_4 (.GROUND(GROUND),
    .OUT1(\drv_seg3[4] ),
    .IN1(\drv_seg3[3] ),
    .VDD(VDD));
 INVR05 u_drv_seg3_5 (.GROUND(GROUND),
    .OUT1(\drv_seg3[5] ),
    .IN1(\drv_seg3[4] ),
    .VDD(VDD));
 INVR05 u_drv_seg3_6 (.GROUND(GROUND),
    .OUT1(\drv_seg3[6] ),
    .IN1(\drv_seg3[5] ),
    .VDD(VDD));
 INVR02 u_drv_seg4_1 (.GROUND(GROUND),
    .OUT1(\drv_seg4[1] ),
    .IN1(\seg_c[4] ),
    .VDD(VDD));
 INVR05 u_drv_seg4_2 (.GROUND(GROUND),
    .OUT1(\drv_seg4[2] ),
    .IN1(\drv_seg4[1] ),
    .VDD(VDD));
 INVR05 u_drv_seg4_3 (.GROUND(GROUND),
    .OUT1(\drv_seg4[3] ),
    .IN1(\drv_seg4[2] ),
    .VDD(VDD));
 INVR05 u_drv_seg4_4 (.GROUND(GROUND),
    .OUT1(\drv_seg4[4] ),
    .IN1(\drv_seg4[3] ),
    .VDD(VDD));
 INVR02 u_drv_seg5_1 (.GROUND(GROUND),
    .OUT1(\drv_seg5[1] ),
    .IN1(\seg_c[5] ),
    .VDD(VDD));
 INVR05 u_drv_seg5_2 (.GROUND(GROUND),
    .OUT1(\drv_seg5[2] ),
    .IN1(\drv_seg5[1] ),
    .VDD(VDD));
 INVR05 u_drv_seg5_3 (.GROUND(GROUND),
    .OUT1(\drv_seg5[3] ),
    .IN1(\drv_seg5[2] ),
    .VDD(VDD));
 INVR05 u_drv_seg5_4 (.GROUND(GROUND),
    .OUT1(\drv_seg5[4] ),
    .IN1(\drv_seg5[3] ),
    .VDD(VDD));
 INVR02 u_drv_seg6_1 (.GROUND(GROUND),
    .OUT1(\drv_seg6[1] ),
    .IN1(\seg_c[6] ),
    .VDD(VDD));
 INVR05 u_drv_seg6_2 (.GROUND(GROUND),
    .OUT1(\drv_seg6[2] ),
    .IN1(\drv_seg6[1] ),
    .VDD(VDD));
 INVR05 u_drv_seg6_3 (.GROUND(GROUND),
    .OUT1(\drv_seg6[3] ),
    .IN1(\drv_seg6[2] ),
    .VDD(VDD));
 INVR05 u_drv_seg6_4 (.GROUND(GROUND),
    .OUT1(\drv_seg6[4] ),
    .IN1(\drv_seg6[3] ),
    .VDD(VDD));
 INVR02 u_drv_slp_1 (.GROUND(GROUND),
    .OUT1(\drv_slp[1] ),
    .IN1(\u_core.u_sleep.sleep_out ),
    .VDD(VDD));
 INVR05 u_drv_slp_2 (.GROUND(GROUND),
    .OUT1(\drv_slp[2] ),
    .IN1(\drv_slp[1] ),
    .VDD(VDD));
 INVR05 u_drv_slp_3 (.GROUND(GROUND),
    .OUT1(\drv_slp[3] ),
    .IN1(\drv_slp[2] ),
    .VDD(VDD));
 INVR05 u_drv_slp_4 (.GROUND(GROUND),
    .OUT1(\drv_slp[4] ),
    .IN1(\drv_slp[3] ),
    .VDD(VDD));
 SPAD00 u_pad_btn (.GROUND(GROUND),
    .PADIN(btn_in),
    .OUT1(btn_c),
    .VDD(VDD));
 SPAD00 u_pad_clk (.GROUND(GROUND),
    .PADIN(clk),
    .OUT1(clk_c),
    .VDD(VDD));
 OTPD01 u_pad_led (.GROUND(GROUND),
    .IN1(\drv_led[4] ),
    .PAD(led_blink),
    .VDD(VDD));
 SPAD00 u_pad_rst (.GROUND(GROUND),
    .PADIN(rst_n),
    .OUT1(rst_n_c),
    .VDD(VDD));
 OTPD01 u_pad_seg0 (.GROUND(GROUND),
    .IN1(\drv_seg0[4] ),
    .PAD(seg_out[0]),
    .VDD(VDD));
 OTPD01 u_pad_seg1 (.GROUND(GROUND),
    .IN1(\drv_seg1[4] ),
    .PAD(seg_out[1]),
    .VDD(VDD));
 OTPD01 u_pad_seg2 (.GROUND(GROUND),
    .IN1(\drv_seg2[4] ),
    .PAD(seg_out[2]),
    .VDD(VDD));
 OTPD01 u_pad_seg3 (.GROUND(GROUND),
    .IN1(\drv_seg3[6] ),
    .PAD(seg_out[3]),
    .VDD(VDD));
 OTPD01 u_pad_seg4 (.GROUND(GROUND),
    .IN1(\drv_seg4[4] ),
    .PAD(seg_out[4]),
    .VDD(VDD));
 OTPD01 u_pad_seg5 (.GROUND(GROUND),
    .IN1(\drv_seg5[4] ),
    .PAD(seg_out[5]),
    .VDD(VDD));
 OTPD01 u_pad_seg6 (.GROUND(GROUND),
    .IN1(\drv_seg6[4] ),
    .PAD(seg_out[6]),
    .VDD(VDD));
 OTPD01 u_pad_slp (.GROUND(GROUND),
    .IN1(\drv_slp[4] ),
    .PAD(sleep_led),
    .VDD(VDD));
 PVDD01 u_pad_vdd0 (.GROUND(GROUND),
    .VDD(VDD));
 PVDD01 u_pad_vdd1 (.GROUND(GROUND),
    .VDD(VDD));
 PVSS01 u_pad_vss0 (.GROUND(GROUND),
    .VDD(VDD));
 PVSS01 u_pad_vss1 (.GROUND(GROUND),
    .VDD(VDD));
endmodule
