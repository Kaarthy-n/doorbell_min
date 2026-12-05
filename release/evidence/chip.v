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

 CORNER IO_CORNER_NORTH_EAST_INST ();
 CORNER IO_CORNER_NORTH_WEST_INST ();
 CORNER IO_CORNER_SOUTH_EAST_INST ();
 CORNER IO_CORNER_SOUTH_WEST_INST ();
 INVR01 _447_ (.OUT1(_086_),
    .IN1(\u_core.u_sleep.idle_cnt[12] ));
 INVR01 _448_ (.OUT1(_087_),
    .IN1(\u_core.u_sleep.idle_cnt[9] ));
 INVR01 _449_ (.OUT1(_088_),
    .IN1(\u_core.u_sleep.idle_cnt[8] ));
 INVR01 _450_ (.OUT1(_089_),
    .IN1(\u_core.u_blink.cnt[14] ));
 INVR01 _451_ (.OUT1(_090_),
    .IN1(\u_core.u_sleep.idle_cnt[3] ));
 INVR01 _452_ (.OUT1(_091_),
    .IN1(\u_core.u_sleep.idle_cnt[21] ));
 INVR01 _453_ (.OUT1(_092_),
    .IN1(\u_core.u_sleep.idle_cnt[19] ));
 INVR01 _454_ (.OUT1(_093_),
    .IN1(\u_core.u_sleep.idle_cnt[18] ));
 INVR01 _455_ (.OUT1(_094_),
    .IN1(\u_core.u_sleep.idle_cnt[10] ));
 INVR01 _456_ (.OUT1(_095_),
    .IN1(\u_core.u_blink.cnt[17] ));
 INVR01 _457_ (.OUT1(_096_),
    .IN1(\u_core.u_sleep.idle_cnt[16] ));
 INVR01 _458_ (.OUT1(_097_),
    .IN1(\u_core.u_blink.cnt[19] ));
 INVR01 _459_ (.OUT1(_098_),
    .IN1(\u_core.u_blink.cnt[18] ));
 INVR01 _460_ (.OUT1(_099_),
    .IN1(\u_core.u_sleep.idle_cnt[17] ));
 INVR01 _461_ (.OUT1(_100_),
    .IN1(\u_core.u_sleep.idle_cnt[13] ));
 INVR01 _462_ (.OUT1(_101_),
    .IN1(\u_core.u_counter.count[1] ));
 INVR01 _463_ (.OUT1(_102_),
    .IN1(\u_core.u_sleep.idle_cnt[6] ));
 INVR01 _464_ (.OUT1(_103_),
    .IN1(\u_core.u_sleep.idle_cnt[15] ));
 INVR01 _465_ (.OUT1(_104_),
    .IN1(\u_core.u_sleep.idle_cnt[14] ));
 INVR01 _466_ (.OUT1(_105_),
    .IN1(\u_core.u_sleep.idle_cnt[11] ));
 INVR01 _467_ (.OUT1(_106_),
    .IN1(\u_core.u_sleep.idle_cnt[7] ));
 INVR01 _468_ (.OUT1(_107_),
    .IN1(\u_core.u_sleep.idle_cnt[5] ));
 INVR01 _469_ (.OUT1(_108_),
    .IN1(_389_));
 INVR01 _470_ (.OUT1(_109_),
    .IN1(\u_core.u_counter.count[2] ));
 INVR01 _471_ (.OUT1(_110_),
    .IN1(\u_core.press_blink1 ));
 INVR01 _472_ (.OUT1(_111_),
    .IN1(\u_core.u_blink.nxt[0] ));
 INVR01 _473_ (.OUT1(_112_),
    .IN1(\u_core.u_sleep.sleep_out ));
 INVR01 _474_ (.OUT1(_113_),
    .IN1(_018_));
 INVR01 _475_ (.OUT1(_114_),
    .IN1(\u_core.press_blink2 ));
 AND201 _476_ (.OUT1(_115_),
    .IN1(\u_core.u_debounce.stable_cnt[1] ),
    .IN2(\u_core.u_debounce.stable_cnt[0] ));
 AND201 _477_ (.OUT1(_116_),
    .IN1(\u_core.u_debounce.stable_cnt[2] ),
    .IN2(_115_));
 AND201 _478_ (.OUT1(_117_),
    .IN1(\u_core.u_debounce.stable_cnt[3] ),
    .IN2(_116_));
 AND201 _479_ (.OUT1(_118_),
    .IN1(\u_core.u_debounce.stable_cnt[4] ),
    .IN2(_117_));
 AND201 _480_ (.OUT1(_119_),
    .IN1(\u_core.u_debounce.stable_cnt[5] ),
    .IN2(_118_));
 AND201 _481_ (.OUT1(_120_),
    .IN1(\u_core.u_debounce.stable_cnt[6] ),
    .IN2(_119_));
 AND201 _482_ (.OUT1(_121_),
    .IN1(\u_core.u_debounce.stable_cnt[7] ),
    .IN2(_120_));
 AND201 _483_ (.OUT1(_122_),
    .IN1(\u_core.u_debounce.stable_cnt[8] ),
    .IN2(_121_));
 AND201 _484_ (.OUT1(_123_),
    .IN1(\u_core.u_debounce.stable_cnt[9] ),
    .IN2(_122_));
 AND201 _485_ (.OUT1(_124_),
    .IN1(\u_core.u_debounce.stable_cnt[10] ),
    .IN2(_123_));
 AND201 _486_ (.OUT1(_125_),
    .IN1(\u_core.u_debounce.stable_cnt[11] ),
    .IN2(_124_));
 AND201 _487_ (.OUT1(_126_),
    .IN1(\u_core.u_debounce.stable_cnt[12] ),
    .IN2(_125_));
 AND201 _488_ (.OUT1(_127_),
    .IN1(\u_core.u_debounce.stable_cnt[13] ),
    .IN2(_126_));
 NND201 _489_ (.OUT1(_128_),
    .IN1(\u_core.u_debounce.stable_cnt[14] ),
    .IN2(_127_));
 INVR01 _490_ (.OUT1(_129_),
    .IN1(_128_));
 OR2101 _491_ (.OUT1(_130_),
    .IN1(\u_core.u_debounce.stable_cnt[14] ),
    .IN2(_127_));
 NOR201 _492_ (.OUT1(_131_),
    .IN1(_007_),
    .IN2(_006_));
 NOR201 _493_ (.OUT1(_132_),
    .IN1(_390_),
    .IN2(_005_));
 NND201 _494_ (.OUT1(_133_),
    .IN1(_131_),
    .IN2(_132_));
 NOR201 _495_ (.OUT1(_134_),
    .IN1(_012_),
    .IN2(_016_));
 NOR201 _496_ (.OUT1(_135_),
    .IN1(_011_),
    .IN2(_010_));
 NND201 _497_ (.OUT1(_136_),
    .IN1(_134_),
    .IN2(_135_));
 NOR201 _498_ (.OUT1(_137_),
    .IN1(_133_),
    .IN2(_136_));
 NOR201 _499_ (.OUT1(_138_),
    .IN1(_004_),
    .IN2(_009_));
 NOR201 _500_ (.OUT1(_139_),
    .IN1(_003_),
    .IN2(_000_));
 NND201 _501_ (.OUT1(_140_),
    .IN1(_138_),
    .IN2(_139_));
 NOR201 _502_ (.OUT1(_141_),
    .IN1(_015_),
    .IN2(_014_));
 NOR201 _503_ (.OUT1(_142_),
    .IN1(_008_),
    .IN2(_013_));
 NND201 _504_ (.OUT1(_143_),
    .IN1(_141_),
    .IN2(_142_));
 NOR201 _505_ (.OUT1(_144_),
    .IN1(_140_),
    .IN2(_143_));
 NND201 _506_ (.OUT1(_145_),
    .IN1(_137_),
    .IN2(_144_));
 XOR200 _507_ (.OUT1(_146_),
    .IN1(\u_core.u_debounce.btn_out ),
    .IN2(\u_core.u_debounce.btn_sync_1 ));
 AND201 _508_ (.OUT1(_147_),
    .IN1(_145_),
    .IN2(_146_));
 NND201 _509_ (.OUT1(_148_),
    .IN1(_130_),
    .IN2(_147_));
 NOR201 _510_ (.OUT1(_075_),
    .IN1(_129_),
    .IN2(_148_));
 OR2101 _511_ (.OUT1(_149_),
    .IN1(\u_core.u_debounce.stable_cnt[13] ),
    .IN2(_126_));
 NND201 _512_ (.OUT1(_150_),
    .IN1(_147_),
    .IN2(_149_));
 NOR201 _513_ (.OUT1(_074_),
    .IN1(_127_),
    .IN2(_150_));
 OR2101 _514_ (.OUT1(_151_),
    .IN1(\u_core.u_debounce.stable_cnt[12] ),
    .IN2(_125_));
 NND201 _515_ (.OUT1(_152_),
    .IN1(_147_),
    .IN2(_151_));
 NOR201 _516_ (.OUT1(_073_),
    .IN1(_126_),
    .IN2(_152_));
 OR2101 _517_ (.OUT1(_153_),
    .IN1(\u_core.u_debounce.stable_cnt[11] ),
    .IN2(_124_));
 NND201 _518_ (.OUT1(_154_),
    .IN1(_147_),
    .IN2(_153_));
 NOR201 _519_ (.OUT1(_072_),
    .IN1(_125_),
    .IN2(_154_));
 OR2101 _520_ (.OUT1(_155_),
    .IN1(\u_core.u_debounce.stable_cnt[10] ),
    .IN2(_123_));
 NND201 _521_ (.OUT1(_156_),
    .IN1(_147_),
    .IN2(_155_));
 NOR201 _522_ (.OUT1(_071_),
    .IN1(_124_),
    .IN2(_156_));
 OR2101 _523_ (.OUT1(_157_),
    .IN1(\u_core.u_debounce.stable_cnt[9] ),
    .IN2(_122_));
 NND201 _524_ (.OUT1(_158_),
    .IN1(_147_),
    .IN2(_157_));
 NOR201 _525_ (.OUT1(_085_),
    .IN1(_123_),
    .IN2(_158_));
 OR2101 _526_ (.OUT1(_159_),
    .IN1(\u_core.u_debounce.stable_cnt[8] ),
    .IN2(_121_));
 NND201 _527_ (.OUT1(_160_),
    .IN1(_147_),
    .IN2(_159_));
 NOR201 _528_ (.OUT1(_084_),
    .IN1(_122_),
    .IN2(_160_));
 OR2101 _529_ (.OUT1(_161_),
    .IN1(\u_core.u_debounce.stable_cnt[7] ),
    .IN2(_120_));
 NND201 _530_ (.OUT1(_162_),
    .IN1(_147_),
    .IN2(_161_));
 NOR201 _531_ (.OUT1(_083_),
    .IN1(_121_),
    .IN2(_162_));
 OR2101 _532_ (.OUT1(_163_),
    .IN1(\u_core.u_debounce.stable_cnt[6] ),
    .IN2(_119_));
 NND201 _533_ (.OUT1(_164_),
    .IN1(_147_),
    .IN2(_163_));
 NOR201 _534_ (.OUT1(_082_),
    .IN1(_120_),
    .IN2(_164_));
 OR2101 _535_ (.OUT1(_165_),
    .IN1(\u_core.u_debounce.stable_cnt[5] ),
    .IN2(_118_));
 NND201 _536_ (.OUT1(_166_),
    .IN1(_147_),
    .IN2(_165_));
 NOR201 _537_ (.OUT1(_081_),
    .IN1(_119_),
    .IN2(_166_));
 OR2101 _538_ (.OUT1(_167_),
    .IN1(\u_core.u_debounce.stable_cnt[4] ),
    .IN2(_117_));
 NND201 _539_ (.OUT1(_168_),
    .IN1(_147_),
    .IN2(_167_));
 NOR201 _540_ (.OUT1(_080_),
    .IN1(_118_),
    .IN2(_168_));
 OR2101 _541_ (.OUT1(_169_),
    .IN1(\u_core.u_debounce.stable_cnt[3] ),
    .IN2(_116_));
 NND201 _542_ (.OUT1(_170_),
    .IN1(_147_),
    .IN2(_169_));
 NOR201 _543_ (.OUT1(_079_),
    .IN1(_117_),
    .IN2(_170_));
 OR2101 _544_ (.OUT1(_171_),
    .IN1(\u_core.u_debounce.stable_cnt[2] ),
    .IN2(_115_));
 NND201 _545_ (.OUT1(_172_),
    .IN1(_147_),
    .IN2(_171_));
 NOR201 _546_ (.OUT1(_078_),
    .IN1(_116_),
    .IN2(_172_));
 OR2101 _547_ (.OUT1(_173_),
    .IN1(\u_core.u_debounce.stable_cnt[1] ),
    .IN2(\u_core.u_debounce.stable_cnt[0] ));
 NND201 _548_ (.OUT1(_174_),
    .IN1(_147_),
    .IN2(_173_));
 NOR201 _549_ (.OUT1(_077_),
    .IN1(_115_),
    .IN2(_174_));
 AND201 _550_ (.OUT1(_070_),
    .IN1(_390_),
    .IN2(_146_));
 NOR201 _551_ (.OUT1(_175_),
    .IN1(\u_core.u_counter.count[1] ),
    .IN2(_108_));
 NND201 _552_ (.OUT1(_176_),
    .IN1(\u_core.u_counter.count[1] ),
    .IN2(_108_));
 AND201 _553_ (.OUT1(_177_),
    .IN1(\u_core.u_counter.count[2] ),
    .IN2(_176_));
 NOR201 _554_ (.OUT1(_178_),
    .IN1(_175_),
    .IN2(_177_));
 NOR201 _555_ (.OUT1(_179_),
    .IN1(\u_core.u_counter.count[3] ),
    .IN2(_178_));
 NND201 _556_ (.OUT1(_180_),
    .IN1(\u_core.u_counter.count[3] ),
    .IN2(_002_));
 NOR201 _557_ (.OUT1(_181_),
    .IN1(\u_core.u_counter.count[2] ),
    .IN2(_180_));
 OR2101 _558_ (.OUT1(\seg_c[5] ),
    .IN1(_179_),
    .IN2(_181_));
 NND201 _559_ (.OUT1(_182_),
    .IN1(_109_),
    .IN2(_175_));
 NOR201 _560_ (.OUT1(_183_),
    .IN1(_101_),
    .IN2(\u_core.u_counter.count[3] ));
 NND201 _561_ (.OUT1(_184_),
    .IN1(_389_),
    .IN2(_183_));
 NND201 _562_ (.OUT1(\seg_c[4] ),
    .IN1(_182_),
    .IN2(_184_));
 NND201 _563_ (.OUT1(_185_),
    .IN1(_101_),
    .IN2(_108_));
 NOR201 _564_ (.OUT1(_186_),
    .IN1(_101_),
    .IN2(\u_core.u_counter.count[2] ));
 NND201 _565_ (.OUT1(_187_),
    .IN1(\u_core.u_counter.count[1] ),
    .IN2(_109_));
 NND201 _566_ (.OUT1(_188_),
    .IN1(_109_),
    .IN2(_185_));
 OR2101 _567_ (.OUT1(_189_),
    .IN1(\u_core.u_counter.count[1] ),
    .IN2(\u_core.u_counter.count[0] ));
 AND201 _568_ (.OUT1(_190_),
    .IN1(\u_core.u_counter.count[2] ),
    .IN2(_189_));
 NND201 _569_ (.OUT1(_191_),
    .IN1(_176_),
    .IN2(_190_));
 AND201 _570_ (.OUT1(_192_),
    .IN1(_188_),
    .IN2(_191_));
 NOR201 _571_ (.OUT1(_193_),
    .IN1(\u_core.u_counter.count[3] ),
    .IN2(_192_));
 OR2101 _572_ (.OUT1(\seg_c[3] ),
    .IN1(_181_),
    .IN2(_193_));
 NOR201 _573_ (.OUT1(_194_),
    .IN1(\u_core.u_counter.count[0] ),
    .IN2(_187_));
 NOR201 _574_ (.OUT1(_195_),
    .IN1(\u_core.u_counter.count[3] ),
    .IN2(_194_));
 OR2101 _575_ (.OUT1(\seg_c[2] ),
    .IN1(_181_),
    .IN2(_195_));
 NND201 _576_ (.OUT1(_196_),
    .IN1(\u_core.u_counter.count[1] ),
    .IN2(\u_core.u_counter.count[0] ));
 NND201 _577_ (.OUT1(_197_),
    .IN1(\u_core.u_counter.count[2] ),
    .IN2(_196_));
 NOR201 _578_ (.OUT1(_198_),
    .IN1(_175_),
    .IN2(_197_));
 NOR201 _579_ (.OUT1(_199_),
    .IN1(\u_core.u_counter.count[3] ),
    .IN2(_198_));
 OR2101 _580_ (.OUT1(\seg_c[1] ),
    .IN1(_181_),
    .IN2(_199_));
 MX2100 _581_ (.S(_109_),
    .D0(_189_),
    .OUT1(_200_),
    .D1(_185_));
 NOR201 _582_ (.OUT1(_201_),
    .IN1(\u_core.u_counter.count[3] ),
    .IN2(_200_));
 OR2101 _583_ (.OUT1(\seg_c[0] ),
    .IN1(_181_),
    .IN2(_201_));
 AND201 _584_ (.OUT1(_202_),
    .IN1(\u_core.u_blink.cnt[1] ),
    .IN2(\u_core.u_blink.cnt[0] ));
 NND201 _585_ (.OUT1(_203_),
    .IN1(\u_core.u_blink.cnt[5] ),
    .IN2(_202_));
 NND201 _586_ (.OUT1(_204_),
    .IN1(\u_core.u_blink.cnt[3] ),
    .IN2(\u_core.u_blink.cnt[2] ));
 NND201 _587_ (.OUT1(_205_),
    .IN1(\u_core.u_blink.cnt[4] ),
    .IN2(\u_core.u_blink.cnt[6] ));
 OR2101 _588_ (.OUT1(_206_),
    .IN1(_204_),
    .IN2(_205_));
 NOR201 _589_ (.OUT1(_207_),
    .IN1(_203_),
    .IN2(_206_));
 NND201 _590_ (.OUT1(_208_),
    .IN1(\u_core.u_blink.cnt[16] ),
    .IN2(\u_core.u_blink.cnt[13] ));
 NND201 _591_ (.OUT1(_209_),
    .IN1(\u_core.u_blink.cnt[9] ),
    .IN2(\u_core.u_blink.cnt[7] ));
 NOR201 _592_ (.OUT1(_210_),
    .IN1(_208_),
    .IN2(_209_));
 NND201 _593_ (.OUT1(_211_),
    .IN1(\u_core.u_blink.cnt[18] ),
    .IN2(\u_core.u_blink.cnt[15] ));
 NOR201 _594_ (.OUT1(_212_),
    .IN1(_095_),
    .IN2(_211_));
 NND201 _595_ (.OUT1(_213_),
    .IN1(_210_),
    .IN2(_212_));
 AND201 _596_ (.OUT1(_214_),
    .IN1(\u_core.u_blink.cnt[10] ),
    .IN2(\u_core.u_blink.cnt[11] ));
 NND201 _597_ (.OUT1(_215_),
    .IN1(\u_core.u_blink.cnt[12] ),
    .IN2(_214_));
 NND201 _598_ (.OUT1(_216_),
    .IN1(\u_core.u_blink.cnt[8] ),
    .IN2(\u_core.u_blink.cnt[14] ));
 NOR201 _599_ (.OUT1(_217_),
    .IN1(_215_),
    .IN2(_216_));
 NND201 _600_ (.OUT1(_218_),
    .IN1(_207_),
    .IN2(_217_));
 NOR201 _601_ (.OUT1(_219_),
    .IN1(_213_),
    .IN2(_218_));
 NND201 _602_ (.OUT1(_220_),
    .IN1(\u_core.u_blink.cnt[19] ),
    .IN2(_219_));
 AND201 _603_ (.OUT1(_221_),
    .IN1(\u_core.u_blink.pulse ),
    .IN2(_220_));
 AND201 _604_ (.OUT1(_222_),
    .IN1(_207_),
    .IN2(_221_));
 AND201 _605_ (.OUT1(_223_),
    .IN1(\u_core.u_blink.cnt[7] ),
    .IN2(_222_));
 AND201 _606_ (.OUT1(_224_),
    .IN1(\u_core.u_blink.cnt[8] ),
    .IN2(_223_));
 AND201 _607_ (.OUT1(_225_),
    .IN1(\u_core.u_blink.cnt[9] ),
    .IN2(_224_));
 AND201 _608_ (.OUT1(_226_),
    .IN1(\u_core.u_blink.cnt[10] ),
    .IN2(_225_));
 AND201 _609_ (.OUT1(_227_),
    .IN1(_214_),
    .IN2(_225_));
 AND201 _610_ (.OUT1(_228_),
    .IN1(\u_core.u_blink.cnt[12] ),
    .IN2(_227_));
 NND201 _611_ (.OUT1(_229_),
    .IN1(\u_core.u_blink.cnt[13] ),
    .IN2(_228_));
 NOR201 _612_ (.OUT1(_230_),
    .IN1(_089_),
    .IN2(_229_));
 AND201 _613_ (.OUT1(_231_),
    .IN1(\u_core.u_blink.cnt[15] ),
    .IN2(_230_));
 AND201 _614_ (.OUT1(_232_),
    .IN1(\u_core.u_blink.cnt[16] ),
    .IN2(_231_));
 NND201 _615_ (.OUT1(_233_),
    .IN1(\u_core.u_blink.cnt[17] ),
    .IN2(_232_));
 NND201 _616_ (.OUT1(_234_),
    .IN1(_098_),
    .IN2(_233_));
 NND201 _617_ (.OUT1(_235_),
    .IN1(\u_core.u_blink.pulse ),
    .IN2(_219_));
 NOR201 _618_ (.OUT1(_236_),
    .IN1(\u_core.u_blink.cnt[19] ),
    .IN2(_235_));
 NND201 _619_ (.OUT1(_237_),
    .IN1(_114_),
    .IN2(_234_));
 NOR201 _620_ (.OUT1(_019_),
    .IN1(_236_),
    .IN2(_237_));
 NOR201 _621_ (.OUT1(_238_),
    .IN1(\u_core.u_blink.cnt[17] ),
    .IN2(_232_));
 NOR201 _622_ (.OUT1(_239_),
    .IN1(\u_core.press_blink2 ),
    .IN2(_238_));
 AND201 _623_ (.OUT1(_020_),
    .IN1(_233_),
    .IN2(_239_));
 NOR201 _624_ (.OUT1(_240_),
    .IN1(\u_core.u_blink.cnt[16] ),
    .IN2(_231_));
 OR2101 _625_ (.OUT1(_241_),
    .IN1(\u_core.press_blink2 ),
    .IN2(_240_));
 NOR201 _626_ (.OUT1(_021_),
    .IN1(_232_),
    .IN2(_241_));
 NND201 _627_ (.OUT1(_242_),
    .IN1(_089_),
    .IN2(_229_));
 NND201 _628_ (.OUT1(_243_),
    .IN1(_110_),
    .IN2(_242_));
 NOR201 _629_ (.OUT1(_022_),
    .IN1(_230_),
    .IN2(_243_));
 NOR201 _630_ (.OUT1(_244_),
    .IN1(\u_core.u_blink.cnt[13] ),
    .IN2(_228_));
 NOR201 _631_ (.OUT1(_245_),
    .IN1(\u_core.press_blink1 ),
    .IN2(_244_));
 AND201 _632_ (.OUT1(_023_),
    .IN1(_229_),
    .IN2(_245_));
 NOR201 _633_ (.OUT1(_246_),
    .IN1(\u_core.u_blink.cnt[12] ),
    .IN2(_227_));
 OR2101 _634_ (.OUT1(_247_),
    .IN1(\u_core.press_blink1 ),
    .IN2(_246_));
 NOR201 _635_ (.OUT1(_024_),
    .IN1(_228_),
    .IN2(_247_));
 NOR201 _636_ (.OUT1(_248_),
    .IN1(\u_core.u_blink.cnt[11] ),
    .IN2(_226_));
 OR2101 _637_ (.OUT1(_249_),
    .IN1(\u_core.press_blink1 ),
    .IN2(_248_));
 NOR201 _638_ (.OUT1(_025_),
    .IN1(_227_),
    .IN2(_249_));
 NOR201 _639_ (.OUT1(_250_),
    .IN1(\u_core.u_blink.cnt[10] ),
    .IN2(_225_));
 OR2101 _640_ (.OUT1(_251_),
    .IN1(\u_core.press_blink1 ),
    .IN2(_250_));
 NOR201 _641_ (.OUT1(_026_),
    .IN1(_226_),
    .IN2(_251_));
 NOR201 _642_ (.OUT1(_252_),
    .IN1(\u_core.u_blink.cnt[9] ),
    .IN2(_224_));
 OR2101 _643_ (.OUT1(_253_),
    .IN1(\u_core.press_blink1 ),
    .IN2(_252_));
 NOR201 _644_ (.OUT1(_027_),
    .IN1(_225_),
    .IN2(_253_));
 NOR201 _645_ (.OUT1(_254_),
    .IN1(\u_core.u_blink.cnt[8] ),
    .IN2(_223_));
 OR2101 _646_ (.OUT1(_255_),
    .IN1(\u_core.press_blink1 ),
    .IN2(_254_));
 NOR201 _647_ (.OUT1(_028_),
    .IN1(_224_),
    .IN2(_255_));
 AND201 _648_ (.OUT1(_256_),
    .IN1(\u_core.u_blink.cnt[0] ),
    .IN2(_221_));
 AND201 _649_ (.OUT1(_257_),
    .IN1(\u_core.u_blink.cnt[1] ),
    .IN2(_256_));
 AND201 _650_ (.OUT1(_258_),
    .IN1(\u_core.u_blink.cnt[2] ),
    .IN2(_257_));
 AND201 _651_ (.OUT1(_259_),
    .IN1(\u_core.u_blink.cnt[3] ),
    .IN2(_258_));
 AND201 _652_ (.OUT1(_260_),
    .IN1(\u_core.u_blink.cnt[4] ),
    .IN2(_259_));
 AND201 _653_ (.OUT1(_261_),
    .IN1(\u_core.u_blink.cnt[5] ),
    .IN2(_260_));
 NOR201 _654_ (.OUT1(_262_),
    .IN1(\u_core.u_blink.cnt[6] ),
    .IN2(_261_));
 OR2101 _655_ (.OUT1(_263_),
    .IN1(\u_core.press_blink0 ),
    .IN2(_222_));
 NOR201 _656_ (.OUT1(_029_),
    .IN1(_262_),
    .IN2(_263_));
 NOR201 _657_ (.OUT1(_264_),
    .IN1(\u_core.u_blink.cnt[5] ),
    .IN2(_260_));
 OR2101 _658_ (.OUT1(_265_),
    .IN1(\u_core.press_blink0 ),
    .IN2(_264_));
 NOR201 _659_ (.OUT1(_030_),
    .IN1(_261_),
    .IN2(_265_));
 NOR201 _660_ (.OUT1(_266_),
    .IN1(\u_core.u_blink.cnt[4] ),
    .IN2(_259_));
 OR2101 _661_ (.OUT1(_267_),
    .IN1(\u_core.press_blink0 ),
    .IN2(_266_));
 NOR201 _662_ (.OUT1(_031_),
    .IN1(_260_),
    .IN2(_267_));
 NOR201 _663_ (.OUT1(_268_),
    .IN1(\u_core.u_blink.cnt[3] ),
    .IN2(_258_));
 OR2101 _664_ (.OUT1(_269_),
    .IN1(\u_core.press_blink0 ),
    .IN2(_268_));
 NOR201 _665_ (.OUT1(_032_),
    .IN1(_259_),
    .IN2(_269_));
 NOR201 _666_ (.OUT1(_270_),
    .IN1(\u_core.u_blink.cnt[2] ),
    .IN2(_257_));
 OR2101 _667_ (.OUT1(_271_),
    .IN1(\u_core.press_blink0 ),
    .IN2(_270_));
 NOR201 _668_ (.OUT1(_033_),
    .IN1(_258_),
    .IN2(_271_));
 NOR201 _669_ (.OUT1(_272_),
    .IN1(\u_core.u_blink.cnt[1] ),
    .IN2(_256_));
 OR2101 _670_ (.OUT1(_273_),
    .IN1(\u_core.press_blink0 ),
    .IN2(_272_));
 NOR201 _671_ (.OUT1(_034_),
    .IN1(_257_),
    .IN2(_273_));
 NOR201 _672_ (.OUT1(_274_),
    .IN1(\u_core.press_blink0 ),
    .IN2(_221_));
 INVR01 _673_ (.OUT1(_064_),
    .IN1(_274_));
 NND201 _674_ (.OUT1(_275_),
    .IN1(\u_core.u_blink.cnt[0] ),
    .IN2(_274_));
 NOR201 _675_ (.OUT1(_276_),
    .IN1(\u_core.press_blink0 ),
    .IN2(_111_));
 NND201 _676_ (.OUT1(_277_),
    .IN1(_221_),
    .IN2(_276_));
 NND201 _677_ (.OUT1(_035_),
    .IN1(_275_),
    .IN2(_277_));
 NND201 _678_ (.OUT1(_278_),
    .IN1(\u_core.u_counter.count[0] ),
    .IN2(\u_core.press_cnt ));
 OR2101 _679_ (.OUT1(_279_),
    .IN1(_101_),
    .IN2(_278_));
 NOR201 _680_ (.OUT1(_280_),
    .IN1(_109_),
    .IN2(_279_));
 XNR200 _681_ (.OUT1(_036_),
    .IN1(\u_core.u_counter.count[2] ),
    .IN2(_279_));
 NOR201 _682_ (.OUT1(_281_),
    .IN1(\u_core.u_counter.count[2] ),
    .IN2(_017_));
 NND201 _683_ (.OUT1(_282_),
    .IN1(\u_core.press_cnt ),
    .IN2(_281_));
 NOR201 _684_ (.OUT1(_283_),
    .IN1(_185_),
    .IN2(_282_));
 NND201 _685_ (.OUT1(_284_),
    .IN1(_101_),
    .IN2(_278_));
 NND201 _686_ (.OUT1(_285_),
    .IN1(_279_),
    .IN2(_284_));
 NOR201 _687_ (.OUT1(_037_),
    .IN1(_283_),
    .IN2(_285_));
 MX2100 _688_ (.S(\u_core.press_cnt ),
    .D0(\u_core.u_counter.count[0] ),
    .OUT1(_286_),
    .D1(_389_));
 INVR01 _689_ (.OUT1(_038_),
    .IN1(_286_));
 AND201 _690_ (.OUT1(_287_),
    .IN1(\u_core.u_sleep.idle_cnt[1] ),
    .IN2(\u_core.u_sleep.idle_cnt[0] ));
 NND201 _691_ (.OUT1(_288_),
    .IN1(\u_core.u_sleep.idle_cnt[2] ),
    .IN2(_287_));
 INVR01 _692_ (.OUT1(_289_),
    .IN1(_288_));
 NOR201 _693_ (.OUT1(_290_),
    .IN1(_090_),
    .IN2(_288_));
 NND201 _694_ (.OUT1(_291_),
    .IN1(\u_core.u_sleep.idle_cnt[4] ),
    .IN2(_290_));
 OR2101 _695_ (.OUT1(_292_),
    .IN1(_107_),
    .IN2(_291_));
 OR2101 _696_ (.OUT1(_293_),
    .IN1(_102_),
    .IN2(_292_));
 OR2101 _697_ (.OUT1(_294_),
    .IN1(_106_),
    .IN2(_293_));
 OR2101 _698_ (.OUT1(_295_),
    .IN1(_088_),
    .IN2(_294_));
 OR2101 _699_ (.OUT1(_296_),
    .IN1(_087_),
    .IN2(_295_));
 OR2101 _700_ (.OUT1(_297_),
    .IN1(_094_),
    .IN2(_296_));
 OR2101 _701_ (.OUT1(_298_),
    .IN1(_105_),
    .IN2(_297_));
 OR2101 _702_ (.OUT1(_299_),
    .IN1(_086_),
    .IN2(_298_));
 OR2101 _703_ (.OUT1(_300_),
    .IN1(_100_),
    .IN2(_299_));
 OR2101 _704_ (.OUT1(_301_),
    .IN1(_104_),
    .IN2(_300_));
 OR2101 _705_ (.OUT1(_302_),
    .IN1(_103_),
    .IN2(_301_));
 OR2101 _706_ (.OUT1(_303_),
    .IN1(_096_),
    .IN2(_302_));
 OR2101 _707_ (.OUT1(_304_),
    .IN1(_099_),
    .IN2(_303_));
 OR2101 _708_ (.OUT1(_305_),
    .IN1(_093_),
    .IN2(_304_));
 NOR201 _709_ (.OUT1(_306_),
    .IN1(_092_),
    .IN2(_305_));
 NND201 _710_ (.OUT1(_307_),
    .IN1(\u_core.u_sleep.idle_cnt[20] ),
    .IN2(_306_));
 NOR201 _711_ (.OUT1(_308_),
    .IN1(_091_),
    .IN2(_307_));
 AND201 _712_ (.OUT1(_309_),
    .IN1(\u_core.u_sleep.idle_cnt[22] ),
    .IN2(_308_));
 INVR01 _713_ (.OUT1(_310_),
    .IN1(_309_));
 NOR201 _714_ (.OUT1(_311_),
    .IN1(\u_core.u_sleep.idle_cnt[23] ),
    .IN2(_310_));
 NOR201 _715_ (.OUT1(_312_),
    .IN1(\u_core.u_sleep.idle_cnt[22] ),
    .IN2(_308_));
 OR2101 _716_ (.OUT1(_313_),
    .IN1(\u_core.press_sleep2 ),
    .IN2(_312_));
 NOR201 _717_ (.OUT1(_039_),
    .IN1(_311_),
    .IN2(_313_));
 AND201 _718_ (.OUT1(_314_),
    .IN1(\u_core.u_sleep.idle_cnt[23] ),
    .IN2(_309_));
 AND201 _719_ (.OUT1(_315_),
    .IN1(_091_),
    .IN2(_307_));
 NOR201 _720_ (.OUT1(_316_),
    .IN1(_308_),
    .IN2(_315_));
 NOR201 _721_ (.OUT1(_317_),
    .IN1(_314_),
    .IN2(_316_));
 NOR201 _722_ (.OUT1(_040_),
    .IN1(\u_core.press_sleep2 ),
    .IN2(_317_));
 XOR200 _723_ (.OUT1(_318_),
    .IN1(\u_core.u_sleep.idle_cnt[20] ),
    .IN2(_306_));
 NOR201 _724_ (.OUT1(_319_),
    .IN1(_314_),
    .IN2(_318_));
 NOR201 _725_ (.OUT1(_041_),
    .IN1(\u_core.press_sleep2 ),
    .IN2(_319_));
 AND201 _726_ (.OUT1(_320_),
    .IN1(_092_),
    .IN2(_305_));
 NOR201 _727_ (.OUT1(_321_),
    .IN1(_306_),
    .IN2(_320_));
 NOR201 _728_ (.OUT1(_322_),
    .IN1(_314_),
    .IN2(_321_));
 NOR201 _729_ (.OUT1(_042_),
    .IN1(\u_core.press_sleep2 ),
    .IN2(_322_));
 NND201 _730_ (.OUT1(_323_),
    .IN1(_093_),
    .IN2(_304_));
 AND201 _731_ (.OUT1(_324_),
    .IN1(_305_),
    .IN2(_323_));
 NOR201 _732_ (.OUT1(_325_),
    .IN1(_314_),
    .IN2(_324_));
 NOR201 _733_ (.OUT1(_043_),
    .IN1(\u_core.press_sleep2 ),
    .IN2(_325_));
 NND201 _734_ (.OUT1(_326_),
    .IN1(_099_),
    .IN2(_303_));
 AND201 _735_ (.OUT1(_327_),
    .IN1(_304_),
    .IN2(_326_));
 NOR201 _736_ (.OUT1(_328_),
    .IN1(_314_),
    .IN2(_327_));
 NOR201 _737_ (.OUT1(_044_),
    .IN1(\u_core.press_sleep2 ),
    .IN2(_328_));
 NND201 _738_ (.OUT1(_329_),
    .IN1(_096_),
    .IN2(_302_));
 AND201 _739_ (.OUT1(_330_),
    .IN1(_303_),
    .IN2(_329_));
 NOR201 _740_ (.OUT1(_331_),
    .IN1(_314_),
    .IN2(_330_));
 NOR201 _741_ (.OUT1(_045_),
    .IN1(\u_core.press_sleep2 ),
    .IN2(_331_));
 NND201 _742_ (.OUT1(_332_),
    .IN1(_104_),
    .IN2(_300_));
 AND201 _743_ (.OUT1(_333_),
    .IN1(_301_),
    .IN2(_332_));
 NOR201 _744_ (.OUT1(_334_),
    .IN1(_314_),
    .IN2(_333_));
 NOR201 _745_ (.OUT1(_046_),
    .IN1(\u_core.press_sleep1 ),
    .IN2(_334_));
 NND201 _746_ (.OUT1(_335_),
    .IN1(_100_),
    .IN2(_299_));
 AND201 _747_ (.OUT1(_336_),
    .IN1(_300_),
    .IN2(_335_));
 NOR201 _748_ (.OUT1(_337_),
    .IN1(_314_),
    .IN2(_336_));
 NOR201 _749_ (.OUT1(_047_),
    .IN1(\u_core.press_sleep1 ),
    .IN2(_337_));
 NND201 _750_ (.OUT1(_338_),
    .IN1(_086_),
    .IN2(_298_));
 AND201 _751_ (.OUT1(_339_),
    .IN1(_299_),
    .IN2(_338_));
 NOR201 _752_ (.OUT1(_340_),
    .IN1(_314_),
    .IN2(_339_));
 NOR201 _753_ (.OUT1(_048_),
    .IN1(\u_core.press_sleep1 ),
    .IN2(_340_));
 NND201 _754_ (.OUT1(_341_),
    .IN1(_105_),
    .IN2(_297_));
 AND201 _755_ (.OUT1(_342_),
    .IN1(_298_),
    .IN2(_341_));
 NOR201 _756_ (.OUT1(_343_),
    .IN1(_314_),
    .IN2(_342_));
 NOR201 _757_ (.OUT1(_049_),
    .IN1(\u_core.press_sleep1 ),
    .IN2(_343_));
 NND201 _758_ (.OUT1(_344_),
    .IN1(_094_),
    .IN2(_296_));
 AND201 _759_ (.OUT1(_345_),
    .IN1(_297_),
    .IN2(_344_));
 NOR201 _760_ (.OUT1(_346_),
    .IN1(_314_),
    .IN2(_345_));
 NOR201 _761_ (.OUT1(_050_),
    .IN1(\u_core.press_sleep1 ),
    .IN2(_346_));
 NND201 _762_ (.OUT1(_347_),
    .IN1(_087_),
    .IN2(_295_));
 AND201 _763_ (.OUT1(_348_),
    .IN1(_296_),
    .IN2(_347_));
 NOR201 _764_ (.OUT1(_349_),
    .IN1(_314_),
    .IN2(_348_));
 NOR201 _765_ (.OUT1(_051_),
    .IN1(\u_core.press_sleep1 ),
    .IN2(_349_));
 NND201 _766_ (.OUT1(_350_),
    .IN1(_088_),
    .IN2(_294_));
 AND201 _767_ (.OUT1(_351_),
    .IN1(_295_),
    .IN2(_350_));
 NOR201 _768_ (.OUT1(_352_),
    .IN1(_314_),
    .IN2(_351_));
 NOR201 _769_ (.OUT1(_052_),
    .IN1(\u_core.press_sleep1 ),
    .IN2(_352_));
 NND201 _770_ (.OUT1(_353_),
    .IN1(_102_),
    .IN2(_292_));
 AND201 _771_ (.OUT1(_354_),
    .IN1(_293_),
    .IN2(_353_));
 NOR201 _772_ (.OUT1(_355_),
    .IN1(_314_),
    .IN2(_354_));
 NOR201 _773_ (.OUT1(_053_),
    .IN1(\u_core.press_sleep0 ),
    .IN2(_355_));
 NND201 _774_ (.OUT1(_356_),
    .IN1(_107_),
    .IN2(_291_));
 AND201 _775_ (.OUT1(_357_),
    .IN1(_292_),
    .IN2(_356_));
 NOR201 _776_ (.OUT1(_358_),
    .IN1(_314_),
    .IN2(_357_));
 NOR201 _777_ (.OUT1(_054_),
    .IN1(\u_core.press_sleep0 ),
    .IN2(_358_));
 XOR200 _778_ (.OUT1(_359_),
    .IN1(\u_core.u_sleep.idle_cnt[4] ),
    .IN2(_290_));
 NOR201 _779_ (.OUT1(_360_),
    .IN1(_314_),
    .IN2(_359_));
 NOR201 _780_ (.OUT1(_055_),
    .IN1(\u_core.press_sleep0 ),
    .IN2(_360_));
 NOR201 _781_ (.OUT1(_361_),
    .IN1(\u_core.u_sleep.idle_cnt[3] ),
    .IN2(_289_));
 NOR201 _782_ (.OUT1(_362_),
    .IN1(_290_),
    .IN2(_361_));
 NOR201 _783_ (.OUT1(_363_),
    .IN1(_314_),
    .IN2(_362_));
 NOR201 _784_ (.OUT1(_056_),
    .IN1(\u_core.press_sleep0 ),
    .IN2(_363_));
 NOR201 _785_ (.OUT1(_364_),
    .IN1(\u_core.u_sleep.idle_cnt[2] ),
    .IN2(_287_));
 NOR201 _786_ (.OUT1(_365_),
    .IN1(_289_),
    .IN2(_364_));
 NOR201 _787_ (.OUT1(_366_),
    .IN1(_314_),
    .IN2(_365_));
 NOR201 _788_ (.OUT1(_057_),
    .IN1(\u_core.press_sleep0 ),
    .IN2(_366_));
 NOR201 _789_ (.OUT1(_367_),
    .IN1(\u_core.u_sleep.idle_cnt[1] ),
    .IN2(\u_core.u_sleep.idle_cnt[0] ));
 NOR201 _790_ (.OUT1(_368_),
    .IN1(_287_),
    .IN2(_367_));
 NOR201 _791_ (.OUT1(_369_),
    .IN1(_314_),
    .IN2(_368_));
 NOR201 _792_ (.OUT1(_058_),
    .IN1(\u_core.press_sleep0 ),
    .IN2(_369_));
 NOR201 _793_ (.OUT1(_370_),
    .IN1(\u_core.u_sleep.nxt[0] ),
    .IN2(_314_));
 NOR201 _794_ (.OUT1(_059_),
    .IN1(\u_core.press_sleep0 ),
    .IN2(_370_));
 NOR201 _795_ (.OUT1(_371_),
    .IN1(_177_),
    .IN2(_186_));
 NOR201 _796_ (.OUT1(_372_),
    .IN1(\u_core.u_counter.count[3] ),
    .IN2(_371_));
 OR2101 _797_ (.OUT1(\seg_c[6] ),
    .IN1(_181_),
    .IN2(_372_));
 NND201 _798_ (.OUT1(_373_),
    .IN1(_103_),
    .IN2(_301_));
 AND201 _799_ (.OUT1(_374_),
    .IN1(_302_),
    .IN2(_373_));
 NOR201 _800_ (.OUT1(_375_),
    .IN1(_314_),
    .IN2(_374_));
 NOR201 _801_ (.OUT1(_060_),
    .IN1(\u_core.press_sleep1 ),
    .IN2(_375_));
 MX2100 _802_ (.S(_145_),
    .D0(\u_core.u_debounce.btn_sync_1 ),
    .OUT1(_376_),
    .D1(\u_core.u_debounce.btn_out ));
 INVR01 _803_ (.OUT1(_061_),
    .IN1(_376_));
 NND201 _804_ (.OUT1(_377_),
    .IN1(_106_),
    .IN2(_293_));
 AND201 _805_ (.OUT1(_378_),
    .IN1(_294_),
    .IN2(_377_));
 NOR201 _806_ (.OUT1(_379_),
    .IN1(_314_),
    .IN2(_378_));
 NOR201 _807_ (.OUT1(_062_),
    .IN1(\u_core.press_sleep0 ),
    .IN2(_379_));
 NOR201 _808_ (.OUT1(_380_),
    .IN1(\u_core.press_sleep0 ),
    .IN2(_314_));
 MX2100 _809_ (.S(_380_),
    .D0(_113_),
    .OUT1(_063_),
    .D1(_112_));
 AND201 _810_ (.OUT1(\u_core.press_pulse ),
    .IN1(\u_core.u_debounce.btn_out ),
    .IN2(_001_));
 NOR201 _811_ (.OUT1(_381_),
    .IN1(\u_core.u_sleep.idle_cnt[23] ),
    .IN2(_309_));
 NOR201 _812_ (.OUT1(_065_),
    .IN1(\u_core.press_sleep2 ),
    .IN2(_381_));
 AND201 _813_ (.OUT1(_382_),
    .IN1(_097_),
    .IN2(_235_));
 NOR201 _814_ (.OUT1(_066_),
    .IN1(\u_core.press_blink2 ),
    .IN2(_382_));
 NOR201 _815_ (.OUT1(_383_),
    .IN1(\u_core.u_blink.cnt[15] ),
    .IN2(_230_));
 OR2101 _816_ (.OUT1(_384_),
    .IN1(\u_core.press_blink1 ),
    .IN2(_383_));
 NOR201 _817_ (.OUT1(_067_),
    .IN1(_231_),
    .IN2(_384_));
 XNR200 _818_ (.OUT1(_385_),
    .IN1(\u_core.u_counter.count[3] ),
    .IN2(_280_));
 NOR201 _819_ (.OUT1(_068_),
    .IN1(_283_),
    .IN2(_385_));
 XNR200 _820_ (.OUT1(_386_),
    .IN1(\u_core.u_debounce.stable_cnt[15] ),
    .IN2(_128_));
 AND201 _821_ (.OUT1(_076_),
    .IN1(_147_),
    .IN2(_386_));
 NOR201 _822_ (.OUT1(_387_),
    .IN1(\u_core.u_blink.cnt[7] ),
    .IN2(_222_));
 OR2101 _823_ (.OUT1(_388_),
    .IN1(\u_core.press_blink0 ),
    .IN2(_387_));
 NOR201 _824_ (.OUT1(_069_),
    .IN1(_223_),
    .IN2(_388_));
 DFCL11 _825_ (.Q(\u_core.u_debounce.btn_sync_0 ),
    .C(clknet_4_5_0_clk_c),
    .D(btn_c),
    .QB(_398_),
    .CLR(rst_sync_1));
 DFCL11 _826_ (.Q(\u_core.u_debounce.stable_cnt[0] ),
    .C(clknet_4_5_0_clk_c),
    .D(_070_),
    .QB(_390_),
    .CLR(rst_sync_1));
 DFCL11 _827_ (.Q(\u_core.u_debounce.stable_cnt[1] ),
    .C(clknet_4_4_0_clk_c),
    .D(_077_),
    .QB(_016_),
    .CLR(rst_sync_1));
 DFCL11 _828_ (.Q(\u_core.u_debounce.stable_cnt[2] ),
    .C(clknet_4_7_0_clk_c),
    .D(_078_),
    .QB(_015_),
    .CLR(rst_sync_1));
 DFCL11 _829_ (.Q(\u_core.u_debounce.stable_cnt[3] ),
    .C(clknet_4_7_0_clk_c),
    .D(_079_),
    .QB(_014_),
    .CLR(rst_sync_1));
 DFCL11 _830_ (.Q(\u_core.u_debounce.stable_cnt[4] ),
    .C(clknet_4_6_0_clk_c),
    .D(_080_),
    .QB(_013_),
    .CLR(rst_sync_1));
 DFCL11 _831_ (.Q(\u_core.u_debounce.stable_cnt[5] ),
    .C(clknet_4_6_0_clk_c),
    .D(_081_),
    .QB(_012_),
    .CLR(rst_sync_1));
 DFCL11 _832_ (.Q(\u_core.u_debounce.stable_cnt[6] ),
    .C(clknet_4_3_0_clk_c),
    .D(_082_),
    .QB(_011_),
    .CLR(rst_sync_1));
 DFCL11 _833_ (.Q(\u_core.u_debounce.stable_cnt[7] ),
    .C(clknet_4_6_0_clk_c),
    .D(_083_),
    .QB(_010_),
    .CLR(rst_sync_1));
 DFCL11 _834_ (.Q(\u_core.u_debounce.stable_cnt[8] ),
    .C(clknet_4_4_0_clk_c),
    .D(_084_),
    .QB(_009_),
    .CLR(rst_sync_1));
 DFCL11 _835_ (.Q(\u_core.u_debounce.stable_cnt[9] ),
    .C(clknet_4_6_0_clk_c),
    .D(_085_),
    .QB(_008_),
    .CLR(rst_sync_1));
 DFCL11 _836_ (.Q(\u_core.u_debounce.stable_cnt[10] ),
    .C(clknet_4_4_0_clk_c),
    .D(_071_),
    .QB(_007_),
    .CLR(rst_sync_1));
 DFCL11 _837_ (.Q(\u_core.u_debounce.stable_cnt[11] ),
    .C(clknet_4_4_0_clk_c),
    .D(_072_),
    .QB(_006_),
    .CLR(rst_sync_1));
 DFCL11 _838_ (.Q(\u_core.u_debounce.stable_cnt[12] ),
    .C(clknet_4_5_0_clk_c),
    .D(_073_),
    .QB(_005_),
    .CLR(rst_sync_1));
 DFCL11 _839_ (.Q(\u_core.u_debounce.stable_cnt[13] ),
    .C(clknet_4_4_0_clk_c),
    .D(_074_),
    .QB(_004_),
    .CLR(rst_sync_1));
 DFCL11 _840_ (.Q(\u_core.u_debounce.stable_cnt[14] ),
    .C(clknet_4_1_0_clk_c),
    .D(_075_),
    .QB(_003_),
    .CLR(rst_sync_1));
 DFCL11 _841_ (.Q(\u_core.u_debounce.stable_cnt[15] ),
    .C(clknet_4_1_0_clk_c),
    .D(_076_),
    .QB(_000_),
    .CLR(rst_sync_1));
 DFCL11 _842_ (.Q(\u_core.u_debounce.btn_sync_1 ),
    .C(clknet_4_5_0_clk_c),
    .D(\u_core.u_debounce.btn_sync_0 ),
    .QB(_440_),
    .CLR(rst_sync_1));
 DFCL11 _843_ (.Q(\u_core.press_blink2 ),
    .C(clknet_4_2_0_clk_c),
    .D(\u_core.press_pulse ),
    .QB(_441_),
    .CLR(rst_sync_1));
 DFCL11 _844_ (.Q(\u_core.press_blink0 ),
    .C(clknet_4_3_0_clk_c),
    .D(\u_core.press_pulse ),
    .QB(_393_),
    .CLR(rst_sync_1));
 DFCL11 _845_ (.Q(\u_core.press_sleep0 ),
    .C(clknet_4_6_0_clk_c),
    .D(\u_core.press_pulse ),
    .QB(_018_),
    .CLR(rst_sync_1));
 DFCL11 _846_ (.Q(\u_core.press_cnt ),
    .C(clknet_4_10_0_clk_c),
    .D(\u_core.press_pulse ),
    .QB(_442_),
    .CLR(rst_sync_1));
 DFCL11 _847_ (.Q(\u_core.press_sleep1 ),
    .C(clknet_4_13_0_clk_c),
    .D(\u_core.press_pulse ),
    .QB(_443_),
    .CLR(rst_sync_1));
 DFCL11 _848_ (.Q(\u_core.press_sleep2 ),
    .C(clknet_4_11_0_clk_c),
    .D(\u_core.press_pulse ),
    .QB(_444_),
    .CLR(rst_sync_1));
 DFCL11 _849_ (.Q(\u_core.press_blink1 ),
    .C(clknet_4_8_0_clk_c),
    .D(\u_core.press_pulse ),
    .QB(_445_),
    .CLR(rst_sync_1));
 DFCL11 _850_ (.Q(\u_core.u_blink.pulse ),
    .C(clknet_4_0_0_clk_c),
    .D(_064_),
    .QB(_396_),
    .CLR(rst_sync_1));
 DFCL11 _851_ (.Q(\u_core.u_debounce.btn_out ),
    .C(clknet_4_5_0_clk_c),
    .D(_061_),
    .QB(_437_),
    .CLR(rst_sync_1));
 DFCL11 _852_ (.Q(\u_core.u_sleep.idle_cnt[0] ),
    .C(clknet_4_9_0_clk_c),
    .D(_059_),
    .QB(\u_core.u_sleep.nxt[0] ),
    .CLR(rst_sync_1));
 DFCL11 _853_ (.Q(\u_core.u_sleep.idle_cnt[1] ),
    .C(clknet_4_9_0_clk_c),
    .D(_058_),
    .QB(_399_),
    .CLR(rst_sync_1));
 DFCL11 _854_ (.Q(\u_core.u_sleep.idle_cnt[2] ),
    .C(clknet_4_9_0_clk_c),
    .D(_057_),
    .QB(_400_),
    .CLR(rst_sync_1));
 DFCL11 _855_ (.Q(\u_core.u_sleep.idle_cnt[3] ),
    .C(clknet_4_12_0_clk_c),
    .D(_056_),
    .QB(_401_),
    .CLR(rst_sync_1));
 DFCL11 _856_ (.Q(\u_core.u_sleep.idle_cnt[4] ),
    .C(clknet_4_12_0_clk_c),
    .D(_055_),
    .QB(_402_),
    .CLR(rst_sync_1));
 DFCL11 _857_ (.Q(\u_core.u_sleep.idle_cnt[5] ),
    .C(clknet_4_7_0_clk_c),
    .D(_054_),
    .QB(_403_),
    .CLR(rst_sync_1));
 DFCL11 _858_ (.Q(\u_core.u_sleep.idle_cnt[6] ),
    .C(clknet_4_12_0_clk_c),
    .D(_053_),
    .QB(_404_),
    .CLR(rst_sync_1));
 DFCL11 _859_ (.Q(\u_core.u_sleep.idle_cnt[7] ),
    .C(clknet_4_11_0_clk_c),
    .D(_062_),
    .QB(_397_),
    .CLR(rst_sync_1));
 DFCL11 _860_ (.Q(\u_core.u_sleep.idle_cnt[8] ),
    .C(clknet_4_12_0_clk_c),
    .D(_052_),
    .QB(_405_),
    .CLR(rst_sync_1));
 DFCL11 _861_ (.Q(\u_core.u_sleep.idle_cnt[9] ),
    .C(clknet_4_13_0_clk_c),
    .D(_051_),
    .QB(_406_),
    .CLR(rst_sync_1));
 DFCL11 _862_ (.Q(\u_core.u_sleep.idle_cnt[10] ),
    .C(clknet_4_13_0_clk_c),
    .D(_050_),
    .QB(_407_),
    .CLR(rst_sync_1));
 DFCL11 _863_ (.Q(\u_core.u_sleep.idle_cnt[11] ),
    .C(clknet_4_15_0_clk_c),
    .D(_049_),
    .QB(_408_),
    .CLR(rst_sync_1));
 DFCL11 _864_ (.Q(\u_core.u_sleep.idle_cnt[12] ),
    .C(clknet_4_15_0_clk_c),
    .D(_048_),
    .QB(_409_),
    .CLR(rst_sync_1));
 DFCL11 _865_ (.Q(\u_core.u_sleep.idle_cnt[13] ),
    .C(clknet_4_15_0_clk_c),
    .D(_047_),
    .QB(_410_),
    .CLR(rst_sync_1));
 DFCL11 _866_ (.Q(\u_core.u_sleep.idle_cnt[14] ),
    .C(clknet_4_15_0_clk_c),
    .D(_046_),
    .QB(_411_),
    .CLR(rst_sync_1));
 DFCL11 _867_ (.Q(\u_core.u_sleep.idle_cnt[15] ),
    .C(clknet_4_13_0_clk_c),
    .D(_060_),
    .QB(_436_),
    .CLR(rst_sync_1));
 DFCL11 _868_ (.Q(\u_core.u_sleep.idle_cnt[16] ),
    .C(clknet_4_14_0_clk_c),
    .D(_045_),
    .QB(_412_),
    .CLR(rst_sync_1));
 DFCL11 _869_ (.Q(\u_core.u_sleep.idle_cnt[17] ),
    .C(clknet_4_14_0_clk_c),
    .D(_044_),
    .QB(_413_),
    .CLR(rst_sync_1));
 DFCL11 _870_ (.Q(\u_core.u_sleep.idle_cnt[18] ),
    .C(clknet_4_14_0_clk_c),
    .D(_043_),
    .QB(_414_),
    .CLR(rst_sync_1));
 DFCL11 _871_ (.Q(\u_core.u_sleep.idle_cnt[19] ),
    .C(clknet_4_13_0_clk_c),
    .D(_042_),
    .QB(_415_),
    .CLR(rst_sync_1));
 DFCL11 _872_ (.Q(\u_core.u_sleep.idle_cnt[20] ),
    .C(clknet_4_11_0_clk_c),
    .D(_041_),
    .QB(_416_),
    .CLR(rst_sync_1));
 DFCL11 _873_ (.Q(\u_core.u_sleep.idle_cnt[21] ),
    .C(clknet_4_12_0_clk_c),
    .D(_040_),
    .QB(_417_),
    .CLR(rst_sync_1));
 DFCL11 _874_ (.Q(\u_core.u_sleep.idle_cnt[22] ),
    .C(clknet_4_9_0_clk_c),
    .D(_039_),
    .QB(_418_),
    .CLR(rst_sync_1));
 DFCL11 _875_ (.Q(\u_core.u_sleep.idle_cnt[23] ),
    .C(clknet_4_9_0_clk_c),
    .D(_065_),
    .QB(_395_),
    .CLR(rst_sync_1));
 DFCL11 _876_ (.Q(\u_core.u_sleep.sleep_out ),
    .C(clknet_4_7_0_clk_c),
    .D(_063_),
    .QB(_438_),
    .CLR(rst_sync_1));
 DFCL11 _877_ (.Q(\u_core.u_counter.count[0] ),
    .C(clknet_4_11_0_clk_c),
    .D(_038_),
    .QB(_389_),
    .CLR(rst_sync_1));
 DFCL11 _878_ (.Q(\u_core.u_counter.count[1] ),
    .C(clknet_4_10_0_clk_c),
    .D(_037_),
    .QB(_002_),
    .CLR(rst_sync_1));
 DFCL11 _879_ (.Q(\u_core.u_counter.count[2] ),
    .C(clknet_4_10_0_clk_c),
    .D(_036_),
    .QB(_419_),
    .CLR(rst_sync_1));
 DFCL11 _880_ (.Q(\u_core.u_counter.count[3] ),
    .C(clknet_4_10_0_clk_c),
    .D(_068_),
    .QB(_017_),
    .CLR(rst_sync_1));
 DFCL11 _881_ (.Q(\u_core.u_blink.cnt[0] ),
    .C(clknet_4_0_0_clk_c),
    .D(_035_),
    .QB(\u_core.u_blink.nxt[0] ),
    .CLR(rst_sync_1));
 DFCL11 _882_ (.Q(\u_core.u_blink.cnt[1] ),
    .C(clknet_4_0_0_clk_c),
    .D(_034_),
    .QB(_420_),
    .CLR(rst_sync_1));
 DFCL11 _883_ (.Q(\u_core.u_blink.cnt[2] ),
    .C(clknet_4_0_0_clk_c),
    .D(_033_),
    .QB(_421_),
    .CLR(rst_sync_1));
 DFCL11 _884_ (.Q(\u_core.u_blink.cnt[3] ),
    .C(clknet_4_0_0_clk_c),
    .D(_032_),
    .QB(_422_),
    .CLR(rst_sync_1));
 DFCL11 _885_ (.Q(\u_core.u_blink.cnt[4] ),
    .C(clknet_4_1_0_clk_c),
    .D(_031_),
    .QB(_423_),
    .CLR(rst_sync_1));
 DFCL11 _886_ (.Q(\u_core.u_blink.cnt[5] ),
    .C(clknet_4_1_0_clk_c),
    .D(_030_),
    .QB(_424_),
    .CLR(rst_sync_1));
 DFCL11 _887_ (.Q(\u_core.u_blink.cnt[6] ),
    .C(clknet_4_1_0_clk_c),
    .D(_029_),
    .QB(_425_),
    .CLR(rst_sync_1));
 DFCL11 _888_ (.Q(\u_core.u_blink.cnt[7] ),
    .C(clknet_4_3_0_clk_c),
    .D(_069_),
    .QB(_391_),
    .CLR(rst_sync_1));
 DFCL11 _889_ (.Q(\u_core.u_blink.cnt[8] ),
    .C(clknet_4_3_0_clk_c),
    .D(_028_),
    .QB(_426_),
    .CLR(rst_sync_1));
 DFCL11 _890_ (.Q(\u_core.u_blink.cnt[9] ),
    .C(clknet_4_8_0_clk_c),
    .D(_027_),
    .QB(_427_),
    .CLR(rst_sync_1));
 DFCL11 _891_ (.Q(\u_core.u_blink.cnt[10] ),
    .C(clknet_4_8_0_clk_c),
    .D(_026_),
    .QB(_428_),
    .CLR(rst_sync_1));
 DFCL11 _892_ (.Q(\u_core.u_blink.cnt[11] ),
    .C(clknet_4_11_0_clk_c),
    .D(_025_),
    .QB(_429_),
    .CLR(rst_sync_1));
 DFCL11 _893_ (.Q(\u_core.u_blink.cnt[12] ),
    .C(clknet_4_10_0_clk_c),
    .D(_024_),
    .QB(_430_),
    .CLR(rst_sync_1));
 DFCL11 _894_ (.Q(\u_core.u_blink.cnt[13] ),
    .C(clknet_4_8_0_clk_c),
    .D(_023_),
    .QB(_431_),
    .CLR(rst_sync_1));
 DFCL11 _895_ (.Q(\u_core.u_blink.cnt[14] ),
    .C(clknet_4_3_0_clk_c),
    .D(_022_),
    .QB(_432_),
    .CLR(rst_sync_1));
 DFCL11 _896_ (.Q(\u_core.u_blink.cnt[15] ),
    .C(clknet_4_2_0_clk_c),
    .D(_067_),
    .QB(_439_),
    .CLR(rst_sync_1));
 DFCL11 _897_ (.Q(\u_core.u_blink.cnt[16] ),
    .C(clknet_4_8_0_clk_c),
    .D(_021_),
    .QB(_433_),
    .CLR(rst_sync_1));
 DFCL11 _898_ (.Q(\u_core.u_blink.cnt[17] ),
    .C(clknet_4_2_0_clk_c),
    .D(_020_),
    .QB(_434_),
    .CLR(rst_sync_1));
 DFCL11 _899_ (.Q(\u_core.u_blink.cnt[18] ),
    .C(clknet_4_2_0_clk_c),
    .D(_019_),
    .QB(_435_),
    .CLR(rst_sync_1));
 DFCL11 _900_ (.Q(\u_core.u_blink.cnt[19] ),
    .C(clknet_4_2_0_clk_c),
    .D(_066_),
    .QB(_394_),
    .CLR(rst_sync_1));
 DFCL11 _901_ (.Q(rst_sync_0),
    .C(clknet_4_14_0_clk_c),
    .D(rst_n_c),
    .QB(_446_),
    .CLR(rst_n_c));
 DFCL11 _902_ (.Q(rst_sync_1),
    .C(clknet_4_14_0_clk_c),
    .D(rst_sync_0),
    .QB(_392_),
    .CLR(rst_n_c));
 DFCL11 _903_ (.Q(\u_core.u_edge.sig_prev ),
    .C(clknet_4_7_0_clk_c),
    .D(\u_core.u_debounce.btn_out ),
    .QB(_001_),
    .CLR(rst_sync_1));
 INVR05 clk_par_inv (.OUT1(clk_c_par),
    .IN1(clk_c));
 INVR05 clkbuf_0_clk_c (.OUT1(clknet_0_clk_c),
    .IN1(clk_c_par));
 INVR05 clkbuf_1_0_0_clk_c (.OUT1(clknet_1_0_0_clk_c),
    .IN1(clknet_0_clk_c));
 INVR05 clkbuf_1_1_0_clk_c (.OUT1(clknet_1_1_0_clk_c),
    .IN1(clknet_0_clk_c));
 INVR05 clkbuf_2_0_0_clk_c (.OUT1(clknet_2_0_0_clk_c),
    .IN1(clknet_1_0_0_clk_c));
 INVR05 clkbuf_2_1_0_clk_c (.OUT1(clknet_2_1_0_clk_c),
    .IN1(clknet_1_0_0_clk_c));
 INVR05 clkbuf_2_2_0_clk_c (.OUT1(clknet_2_2_0_clk_c),
    .IN1(clknet_1_1_0_clk_c));
 INVR05 clkbuf_2_3_0_clk_c (.OUT1(clknet_2_3_0_clk_c),
    .IN1(clknet_1_1_0_clk_c));
 INVR05 clkbuf_3_0_0_clk_c (.OUT1(clknet_3_0_0_clk_c),
    .IN1(clknet_2_0_0_clk_c));
 INVR05 clkbuf_3_1_0_clk_c (.OUT1(clknet_3_1_0_clk_c),
    .IN1(clknet_2_0_0_clk_c));
 INVR05 clkbuf_3_2_0_clk_c (.OUT1(clknet_3_2_0_clk_c),
    .IN1(clknet_2_1_0_clk_c));
 INVR05 clkbuf_3_3_0_clk_c (.OUT1(clknet_3_3_0_clk_c),
    .IN1(clknet_2_1_0_clk_c));
 INVR05 clkbuf_3_4_0_clk_c (.OUT1(clknet_3_4_0_clk_c),
    .IN1(clknet_2_2_0_clk_c));
 INVR05 clkbuf_3_5_0_clk_c (.OUT1(clknet_3_5_0_clk_c),
    .IN1(clknet_2_2_0_clk_c));
 INVR05 clkbuf_3_6_0_clk_c (.OUT1(clknet_3_6_0_clk_c),
    .IN1(clknet_2_3_0_clk_c));
 INVR05 clkbuf_3_7_0_clk_c (.OUT1(clknet_3_7_0_clk_c),
    .IN1(clknet_2_3_0_clk_c));
 INVR05 clkbuf_4_0_0_clk_c (.OUT1(clknet_4_0_0_clk_c),
    .IN1(clknet_3_0_0_clk_c));
 INVR05 clkbuf_4_10_0_clk_c (.OUT1(clknet_4_10_0_clk_c),
    .IN1(clknet_3_5_0_clk_c));
 INVR05 clkbuf_4_11_0_clk_c (.OUT1(clknet_4_11_0_clk_c),
    .IN1(clknet_3_5_0_clk_c));
 INVR05 clkbuf_4_12_0_clk_c (.OUT1(clknet_4_12_0_clk_c),
    .IN1(clknet_3_6_0_clk_c));
 INVR05 clkbuf_4_13_0_clk_c (.OUT1(clknet_4_13_0_clk_c),
    .IN1(clknet_3_6_0_clk_c));
 INVR05 clkbuf_4_14_0_clk_c (.OUT1(clknet_4_14_0_clk_c),
    .IN1(clknet_3_7_0_clk_c));
 INVR05 clkbuf_4_15_0_clk_c (.OUT1(clknet_4_15_0_clk_c),
    .IN1(clknet_3_7_0_clk_c));
 INVR05 clkbuf_4_1_0_clk_c (.OUT1(clknet_4_1_0_clk_c),
    .IN1(clknet_3_0_0_clk_c));
 INVR05 clkbuf_4_2_0_clk_c (.OUT1(clknet_4_2_0_clk_c),
    .IN1(clknet_3_1_0_clk_c));
 INVR05 clkbuf_4_3_0_clk_c (.OUT1(clknet_4_3_0_clk_c),
    .IN1(clknet_3_1_0_clk_c));
 INVR05 clkbuf_4_4_0_clk_c (.OUT1(clknet_4_4_0_clk_c),
    .IN1(clknet_3_2_0_clk_c));
 INVR05 clkbuf_4_5_0_clk_c (.OUT1(clknet_4_5_0_clk_c),
    .IN1(clknet_3_2_0_clk_c));
 INVR05 clkbuf_4_6_0_clk_c (.OUT1(clknet_4_6_0_clk_c),
    .IN1(clknet_3_3_0_clk_c));
 INVR05 clkbuf_4_7_0_clk_c (.OUT1(clknet_4_7_0_clk_c),
    .IN1(clknet_3_3_0_clk_c));
 INVR05 clkbuf_4_8_0_clk_c (.OUT1(clknet_4_8_0_clk_c),
    .IN1(clknet_3_4_0_clk_c));
 INVR05 clkbuf_4_9_0_clk_c (.OUT1(clknet_4_9_0_clk_c),
    .IN1(clknet_3_4_0_clk_c));
 INVR02 u_drv_led_1 (.OUT1(\drv_led[1] ),
    .IN1(\u_core.u_blink.pulse ));
 INVR05 u_drv_led_2 (.OUT1(\drv_led[2] ),
    .IN1(\drv_led[1] ));
 INVR05 u_drv_led_3 (.OUT1(\drv_led[3] ),
    .IN1(\drv_led[2] ));
 INVR05 u_drv_led_4 (.OUT1(\drv_led[4] ),
    .IN1(\drv_led[3] ));
 INVR02 u_drv_seg0_1 (.OUT1(\drv_seg0[1] ),
    .IN1(\seg_c[0] ));
 INVR05 u_drv_seg0_2 (.OUT1(\drv_seg0[2] ),
    .IN1(\drv_seg0[1] ));
 INVR05 u_drv_seg0_3 (.OUT1(\drv_seg0[3] ),
    .IN1(\drv_seg0[2] ));
 INVR05 u_drv_seg0_4 (.OUT1(\drv_seg0[4] ),
    .IN1(\drv_seg0[3] ));
 INVR02 u_drv_seg1_1 (.OUT1(\drv_seg1[1] ),
    .IN1(\seg_c[1] ));
 INVR05 u_drv_seg1_2 (.OUT1(\drv_seg1[2] ),
    .IN1(\drv_seg1[1] ));
 INVR05 u_drv_seg1_3 (.OUT1(\drv_seg1[3] ),
    .IN1(\drv_seg1[2] ));
 INVR05 u_drv_seg1_4 (.OUT1(\drv_seg1[4] ),
    .IN1(\drv_seg1[3] ));
 INVR02 u_drv_seg2_1 (.OUT1(\drv_seg2[1] ),
    .IN1(\seg_c[2] ));
 INVR05 u_drv_seg2_2 (.OUT1(\drv_seg2[2] ),
    .IN1(\drv_seg2[1] ));
 INVR05 u_drv_seg2_3 (.OUT1(\drv_seg2[3] ),
    .IN1(\drv_seg2[2] ));
 INVR05 u_drv_seg2_4 (.OUT1(\drv_seg2[4] ),
    .IN1(\drv_seg2[3] ));
 INVR02 u_drv_seg3_1 (.OUT1(\drv_seg3[1] ),
    .IN1(\seg_c[3] ));
 INVR05 u_drv_seg3_2 (.OUT1(\drv_seg3[2] ),
    .IN1(\drv_seg3[1] ));
 INVR05 u_drv_seg3_3 (.OUT1(\drv_seg3[3] ),
    .IN1(\drv_seg3[2] ));
 INVR05 u_drv_seg3_4 (.OUT1(\drv_seg3[4] ),
    .IN1(\drv_seg3[3] ));
 INVR05 u_drv_seg3_5 (.OUT1(\drv_seg3[5] ),
    .IN1(\drv_seg3[4] ));
 INVR05 u_drv_seg3_6 (.OUT1(\drv_seg3[6] ),
    .IN1(\drv_seg3[5] ));
 INVR02 u_drv_seg4_1 (.OUT1(\drv_seg4[1] ),
    .IN1(\seg_c[4] ));
 INVR05 u_drv_seg4_2 (.OUT1(\drv_seg4[2] ),
    .IN1(\drv_seg4[1] ));
 INVR05 u_drv_seg4_3 (.OUT1(\drv_seg4[3] ),
    .IN1(\drv_seg4[2] ));
 INVR05 u_drv_seg4_4 (.OUT1(\drv_seg4[4] ),
    .IN1(\drv_seg4[3] ));
 INVR02 u_drv_seg5_1 (.OUT1(\drv_seg5[1] ),
    .IN1(\seg_c[5] ));
 INVR05 u_drv_seg5_2 (.OUT1(\drv_seg5[2] ),
    .IN1(\drv_seg5[1] ));
 INVR05 u_drv_seg5_3 (.OUT1(\drv_seg5[3] ),
    .IN1(\drv_seg5[2] ));
 INVR05 u_drv_seg5_4 (.OUT1(\drv_seg5[4] ),
    .IN1(\drv_seg5[3] ));
 INVR02 u_drv_seg6_1 (.OUT1(\drv_seg6[1] ),
    .IN1(\seg_c[6] ));
 INVR05 u_drv_seg6_2 (.OUT1(\drv_seg6[2] ),
    .IN1(\drv_seg6[1] ));
 INVR05 u_drv_seg6_3 (.OUT1(\drv_seg6[3] ),
    .IN1(\drv_seg6[2] ));
 INVR05 u_drv_seg6_4 (.OUT1(\drv_seg6[4] ),
    .IN1(\drv_seg6[3] ));
 INVR02 u_drv_slp_1 (.OUT1(\drv_slp[1] ),
    .IN1(\u_core.u_sleep.sleep_out ));
 INVR05 u_drv_slp_2 (.OUT1(\drv_slp[2] ),
    .IN1(\drv_slp[1] ));
 INVR05 u_drv_slp_3 (.OUT1(\drv_slp[3] ),
    .IN1(\drv_slp[2] ));
 INVR05 u_drv_slp_4 (.OUT1(\drv_slp[4] ),
    .IN1(\drv_slp[3] ));
 SPAD00 u_pad_btn (.PADIN(btn_in),
    .OUT1(btn_c));
 SPAD00 u_pad_clk (.PADIN(clk),
    .OUT1(clk_c));
 OTPD01 u_pad_led (.IN1(\drv_led[4] ),
    .PAD(led_blink));
 SPAD00 u_pad_rst (.PADIN(rst_n),
    .OUT1(rst_n_c));
 OTPD01 u_pad_seg0 (.IN1(\drv_seg0[4] ),
    .PAD(seg_out[0]));
 OTPD01 u_pad_seg1 (.IN1(\drv_seg1[4] ),
    .PAD(seg_out[1]));
 OTPD01 u_pad_seg2 (.IN1(\drv_seg2[4] ),
    .PAD(seg_out[2]));
 OTPD01 u_pad_seg3 (.IN1(\drv_seg3[6] ),
    .PAD(seg_out[3]));
 OTPD01 u_pad_seg4 (.IN1(\drv_seg4[4] ),
    .PAD(seg_out[4]));
 OTPD01 u_pad_seg5 (.IN1(\drv_seg5[4] ),
    .PAD(seg_out[5]));
 OTPD01 u_pad_seg6 (.IN1(\drv_seg6[4] ),
    .PAD(seg_out[6]));
 OTPD01 u_pad_slp (.IN1(\drv_slp[4] ),
    .PAD(sleep_led));
 PVDD01 u_pad_vdd0 ();
 PVDD01 u_pad_vdd1 ();
 PVSS01 u_pad_vss0 ();
 PVSS01 u_pad_vss1 ();
endmodule
