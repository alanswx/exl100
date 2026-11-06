// Generado con: ghdl --synth --std=08 -fsynopsys --out=verilog TMS5220 (rtl/TMS5220.vhd)
// Solo para simular con Verilator; Quartus usa el VHDL.
module TMS5220
  (input  I_OSC,
   input  I_ENA,
   input  I_WSn,
   input  I_RSn,
   input  I_DATA,
   input  I_TEST,
   input  [7:0] I_DBUS,
   output [7:0] O_DBUS,
   output O_RDYn,
   output O_INTn,
   output O_M0,
   output O_M1,
   output O_ADD8,
   output O_ADD4,
   output O_ADD2,
   output O_ADD1,
   output O_ROMCLK,
   output O_T11,
   output O_IO,
   output O_PRMOUT,
   output [13:0] O_SPKR);
  reg [2:0] m_ic;
  reg [3:0] m_pc;
  reg [4:0] m_t;
  reg [7:0] m_fifo_ptr;
  reg [8:0] m_pitch_count;
  reg [3:0] m_new_frame_energy_idx;
  reg [6:0] m_new_frame_pitch_idx;
  reg [49:0] m_new_frame_k_idx;
  reg [3:0] tmp_new_frame_energy_idx;
  reg [6:0] tmp_new_frame_pitch_idx;
  reg [49:0] tmp_new_frame_k_idx;
  reg [142:0] m_u;
  reg [129:0] m_x;
  reg m_cyca;
  reg m_rst;
  reg m_clk;
  reg m_ddis;
  reg m_ena;
  reg m_olde;
  reg m_oldp;
  reg m_rdb_clr;
  reg m_rdb_cmd;
  reg m_rdb_flag;
  reg m_rst_cmd;
  reg m_sxt_cmd;
  reg m_rsn;
  reg m_rsn_last;
  reg m_spen;
  reg m_t11;
  reg m_talk;
  reg m_talk_last;
  reg m_talkd;
  reg m_talkd_last;
  reg m_uf;
  reg m_wsn;
  reg m_wsn_last;
  reg m_wr_pending;
  reg m_buffer_empty;
  reg m_buffer_empty_last;
  reg m_buffer_low;
  reg m_buffer_low_last;
  reg m_cycb;
  reg m_inhibit;
  reg m_io_ready;
  reg m_irq_pin;
  reg m_irq_pin_clr;
  reg m_new_frame_voiced;
  reg m_new_frame_unvoiced;
  reg m_new_frame_repeat;
  reg m_new_frame_zero;
  reg m_new_frame_stop;
  reg m_pitch_zero;
  reg m_zpar;
  reg m_uv_zpar;
  reg [1:0] phictr;
  reg [3:0] m_phi;
  reg [7:0] m_wr_reg;
  reg [7:0] m_dbo;
  reg [7:0] m_dbi;
  reg [13:0] m_speech;
  reg [13:0] m_shift;
  reg [12:0] m_rng;
  reg [13:0] m_excitation_data;
  reg [13:0] m_previous_energy;
  reg [13:0] m_current_energy;
  reg [13:0] m_current_pitch;
  reg [13:0] this_sample;
  reg [99:0] m_current_k;
  reg [127:0] m_fifo;
  wire n83_o;
  wire n84_o;
  wire n85_o;
  wire n86_o;
  localparam n88_o = 1'b1;
  localparam n89_o = 1'b1;
  localparam n90_o = 1'b1;
  localparam n91_o = 1'b1;
  localparam n92_o = 1'b1;
  localparam n93_o = 1'b1;
  wire n94_o;
  wire n95_o;
  localparam n96_o = 1'b1;
  wire [31:0] n98_o;
  wire n100_o;
  wire n101_o;
  wire [31:0] n104_o;
  wire n106_o;
  wire n107_o;
  wire [1:0] n112_o;
  wire n114_o;
  wire [31:0] n115_o;
  wire n117_o;
  wire [31:0] n118_o;
  wire [31:0] n120_o;
  wire [4:0] n121_o;
  wire [4:0] n123_o;
  wire [31:0] n124_o;
  wire n126_o;
  wire [31:0] n127_o;
  wire n129_o;
  wire n130_o;
  wire n131_o;
  wire [31:0] n134_o;
  wire n136_o;
  wire n137_o;
  wire [31:0] n138_o;
  wire n140_o;
  wire n141_o;
  wire [31:0] n142_o;
  wire n144_o;
  wire [31:0] n145_o;
  wire [31:0] n147_o;
  wire [2:0] n148_o;
  wire [2:0] n150_o;
  wire [31:0] n151_o;
  wire n153_o;
  wire n154_o;
  wire [31:0] n155_o;
  wire [31:0] n157_o;
  wire [3:0] n158_o;
  wire [3:0] n159_o;
  wire [3:0] n162_o;
  wire n163_o;
  wire n166_o;
  wire n167_o;
  wire n168_o;
  wire n169_o;
  wire n170_o;
  wire n171_o;
  wire n172_o;
  wire n181_o;
  wire n182_o;
  wire n183_o;
  wire n184_o;
  wire n185_o;
  wire n186_o;
  wire n187_o;
  wire n188_o;
  wire n189_o;
  wire n190_o;
  wire n194_o;
  wire n195_o;
  wire [31:0] n196_o;
  wire n198_o;
  wire [12:0] n199_o;
  wire [13:0] n201_o;
  wire n204_o;
  wire [13:0] n205_o;
  wire n211_o;
  wire n212_o;
  wire n213_o;
  wire n214_o;
  wire [31:0] n217_o;
  wire n219_o;
  wire n222_o;
  wire n228_o;
  wire n230_o;
  wire n232_o;
  wire n238_o;
  wire n239_o;
  wire n240_o;
  wire n241_o;
  wire n242_o;
  wire n243_o;
  wire n244_o;
  wire n245_o;
  wire n246_o;
  wire n248_o;
  wire n250_o;
  wire n263_o;
  wire n264_o;
  wire [11:0] n265_o;
  wire n266_o;
  wire n267_o;
  wire n268_o;
  wire n269_o;
  wire n270_o;
  wire n271_o;
  wire n272_o;
  wire [12:0] n273_o;
  wire [12:0] n274_o;
  wire [12:0] n276_o;
  wire [31:0] n282_o;
  wire n284_o;
  wire n285_o;
  wire [31:0] n286_o;
  wire n288_o;
  wire n289_o;
  wire [31:0] n290_o;
  wire n292_o;
  wire n293_o;
  wire n294_o;
  wire n295_o;
  wire n296_o;
  wire n297_o;
  wire [31:0] n298_o;
  wire n300_o;
  wire n301_o;
  wire [31:0] n302_o;
  wire n304_o;
  wire n305_o;
  wire [31:0] n306_o;
  wire n308_o;
  wire n309_o;
  wire n310_o;
  wire n311_o;
  wire n312_o;
  wire n314_o;
  wire n316_o;
  wire n318_o;
  wire [31:0] n319_o;
  wire n321_o;
  wire n322_o;
  wire [31:0] n323_o;
  wire [31:0] n325_o;
  wire [31:0] n326_o;
  wire n327_o;
  wire n328_o;
  wire n329_o;
  wire [31:0] n330_o;
  wire [31:0] n332_o;
  wire [8:0] n333_o;
  wire [8:0] n335_o;
  wire n337_o;
  wire n339_o;
  wire n340_o;
  wire n346_o;
  wire n347_o;
  wire n348_o;
  wire n349_o;
  wire [1:0] n350_o;
  wire [2:0] n351_o;
  wire [7:0] n353_o;
  wire n356_o;
  wire n359_o;
  wire [7:0] n361_o;
  wire n364_o;
  wire n367_o;
  wire n370_o;
  wire [31:0] n378_o;
  wire n380_o;
  wire n381_o;
  wire n382_o;
  wire n383_o;
  wire n384_o;
  wire [13:0] n387_o;
  wire [31:0] n388_o;
  wire n390_o;
  wire [5:0] n391_o;
  wire [5:0] n393_o;
  wire [13:0] n397_o;
  wire [13:0] n399_o;
  wire [13:0] n400_o;
  wire n402_o;
  wire n407_o;
  wire n408_o;
  wire [31:0] n409_o;
  wire n411_o;
  wire n412_o;
  wire [31:0] n413_o;
  wire n415_o;
  wire n416_o;
  wire [31:0] n417_o;
  wire n419_o;
  wire n420_o;
  wire n421_o;
  wire n422_o;
  wire n423_o;
  wire n424_o;
  wire n425_o;
  wire n426_o;
  wire n427_o;
  wire n429_o;
  wire n431_o;
  wire n433_o;
  wire n439_o;
  wire n440_o;
  wire n441_o;
  wire n442_o;
  wire n443_o;
  wire n444_o;
  wire n445_o;
  wire n446_o;
  wire n447_o;
  wire [31:0] n448_o;
  wire n450_o;
  wire n451_o;
  wire [31:0] n452_o;
  wire n454_o;
  wire n455_o;
  wire [31:0] n456_o;
  wire n458_o;
  wire n459_o;
  wire n460_o;
  wire n461_o;
  wire n462_o;
  wire [31:0] n463_o;
  wire n465_o;
  wire n468_o;
  wire [31:0] n469_o;
  wire n471_o;
  wire n474_o;
  wire n475_o;
  wire n476_o;
  wire n478_o;
  wire n480_o;
  wire [31:0] n488_o;
  wire n490_o;
  wire n491_o;
  wire [31:0] n492_o;
  wire n494_o;
  wire n495_o;
  wire [31:0] n496_o;
  wire n498_o;
  wire n499_o;
  wire n500_o;
  wire n501_o;
  wire n502_o;
  wire n503_o;
  wire n504_o;
  wire n506_o;
  wire [31:0] n507_o;
  wire n509_o;
  wire [31:0] n510_o;
  wire n512_o;
  wire n513_o;
  wire n514_o;
  wire n515_o;
  wire n517_o;
  wire n518_o;
  wire n519_o;
  wire n521_o;
  wire n523_o;
  wire [31:0] n531_o;
  wire n533_o;
  wire n534_o;
  wire n535_o;
  wire n536_o;
  wire n537_o;
  wire n538_o;
  wire n539_o;
  wire [31:0] n540_o;
  wire n542_o;
  wire n543_o;
  wire [31:0] n544_o;
  wire [3:0] n546_o;
  wire [31:0] n550_o;
  wire [31:0] n551_o;
  wire [31:0] n552_o;
  wire [11:0] n553_o;
  wire [2:0] n555_o;
  localparam [15:0] n557_o = 16'b0011111110100101;
  wire [30:0] n559_o;
  wire [11:0] n560_o;
  wire [31:0] n561_o;
  wire [31:0] n562_o;
  wire [13:0] n563_o;
  wire [13:0] n564_o;
  wire [13:0] n566_o;
  wire n568_o;
  wire n569_o;
  wire [31:0] n570_o;
  wire n572_o;
  wire n573_o;
  wire [31:0] n574_o;
  wire [5:0] n575_o;
  wire [5:0] n577_o;
  wire [31:0] n581_o;
  wire [31:0] n582_o;
  wire [31:0] n583_o;
  wire [11:0] n584_o;
  wire [2:0] n586_o;
  localparam [15:0] n588_o = 16'b0011111110100101;
  wire [30:0] n590_o;
  wire [11:0] n591_o;
  wire [31:0] n592_o;
  wire [31:0] n593_o;
  wire [13:0] n594_o;
  wire [13:0] n595_o;
  wire [13:0] n597_o;
  wire n599_o;
  wire n600_o;
  wire [31:0] n601_o;
  wire n603_o;
  wire n604_o;
  wire [31:0] n605_o;
  wire [31:0] n607_o;
  wire [3:0] n608_o;
  wire [3:0] n610_o;
  wire [31:0] n612_o;
  wire [31:0] n614_o;
  wire [3:0] n615_o;
  wire [3:0] n617_o;
  wire [31:0] n620_o;
  wire [31:0] n621_o;
  wire [31:0] n623_o;
  wire [3:0] n624_o;
  wire [3:0] n626_o;
  wire [4:0] n630_o;
  wire [31:0] n632_o;
  wire [31:0] n634_o;
  wire [3:0] n635_o;
  wire [3:0] n637_o;
  wire [31:0] n642_o;
  wire [31:0] n643_o;
  wire [31:0] n645_o;
  wire [3:0] n646_o;
  wire [3:0] n648_o;
  wire [31:0] n651_o;
  wire [31:0] n652_o;
  wire [11:0] n653_o;
  wire [2:0] n655_o;
  localparam [15:0] n657_o = 16'b0011111110100101;
  wire [30:0] n659_o;
  wire [11:0] n660_o;
  wire [31:0] n661_o;
  wire [31:0] n662_o;
  wire [9:0] n663_o;
  wire [99:0] n665_o;
  wire n668_o;
  wire n669_o;
  wire n670_o;
  wire [31:0] n671_o;
  wire [31:0] n673_o;
  wire [3:0] n674_o;
  wire [3:0] n676_o;
  wire n680_o;
  wire [31:0] n681_o;
  wire n683_o;
  wire n684_o;
  wire [31:0] n685_o;
  wire [31:0] n687_o;
  wire [3:0] n688_o;
  wire [3:0] n690_o;
  wire [31:0] n692_o;
  wire [31:0] n694_o;
  wire [3:0] n695_o;
  wire [3:0] n697_o;
  wire [31:0] n700_o;
  wire [31:0] n701_o;
  wire [31:0] n703_o;
  wire [3:0] n704_o;
  wire [3:0] n706_o;
  wire [4:0] n710_o;
  wire [31:0] n712_o;
  wire [31:0] n714_o;
  wire [3:0] n715_o;
  wire [3:0] n717_o;
  wire [31:0] n722_o;
  wire [31:0] n723_o;
  wire [31:0] n725_o;
  wire [3:0] n726_o;
  wire [3:0] n728_o;
  wire [31:0] n731_o;
  wire [31:0] n732_o;
  wire [11:0] n733_o;
  wire [2:0] n735_o;
  localparam [15:0] n737_o = 16'b0011111110100101;
  wire [30:0] n739_o;
  wire [11:0] n740_o;
  wire [31:0] n741_o;
  wire [31:0] n742_o;
  wire [9:0] n743_o;
  wire [99:0] n745_o;
  wire [99:0] n746_o;
  wire n749_o;
  wire n750_o;
  wire n751_o;
  wire [3:0] n752_o;
  reg [13:0] n753_o;
  reg [13:0] n754_o;
  reg [99:0] n755_o;
  wire [13:0] n756_o;
  wire [13:0] n757_o;
  wire [99:0] n758_o;
  wire [13:0] n760_o;
  wire [13:0] n762_o;
  wire [99:0] n763_o;
  wire n773_o;
  wire n774_o;
  wire n775_o;
  wire [31:0] n776_o;
  wire [31:0] n777_o;
  wire [31:0] n778_o;
  wire [21:0] n779_o;
  wire [21:0] n781_o;
  wire [12:0] n783_o;
  wire n785_o;
  wire [12:0] n786_o;
  wire [31:0] n787_o;
  wire [9:0] n788_o;
  wire [31:0] n789_o;
  wire [12:0] n790_o;
  wire [31:0] n791_o;
  wire [31:0] n792_o;
  wire [21:0] n793_o;
  wire [21:0] n795_o;
  wire [31:0] n796_o;
  wire [31:0] n797_o;
  wire [12:0] n798_o;
  wire n800_o;
  wire [12:0] n801_o;
  wire [31:0] n802_o;
  wire [9:0] n803_o;
  wire [31:0] n804_o;
  wire [12:0] n805_o;
  wire [31:0] n806_o;
  wire [31:0] n807_o;
  wire [21:0] n808_o;
  wire [21:0] n810_o;
  wire [31:0] n811_o;
  wire [31:0] n812_o;
  wire [12:0] n813_o;
  wire n815_o;
  wire [12:0] n816_o;
  wire [31:0] n817_o;
  wire [9:0] n818_o;
  wire [31:0] n819_o;
  wire [12:0] n820_o;
  wire [31:0] n821_o;
  wire [31:0] n822_o;
  wire [21:0] n823_o;
  wire [21:0] n825_o;
  wire [31:0] n826_o;
  wire [31:0] n827_o;
  wire [12:0] n828_o;
  wire [12:0] n829_o;
  wire [31:0] n830_o;
  wire [9:0] n831_o;
  wire [31:0] n832_o;
  wire [12:0] n833_o;
  wire [31:0] n834_o;
  wire [31:0] n835_o;
  wire [21:0] n836_o;
  wire [21:0] n838_o;
  wire [31:0] n839_o;
  wire [31:0] n840_o;
  wire [12:0] n841_o;
  wire n843_o;
  wire [12:0] n844_o;
  wire [31:0] n845_o;
  wire [9:0] n846_o;
  wire [31:0] n847_o;
  wire [12:0] n848_o;
  wire [31:0] n849_o;
  wire [31:0] n850_o;
  wire [21:0] n851_o;
  wire [21:0] n853_o;
  wire [31:0] n854_o;
  wire [31:0] n855_o;
  wire [12:0] n856_o;
  wire [12:0] n857_o;
  wire [31:0] n858_o;
  wire [9:0] n859_o;
  wire [31:0] n860_o;
  wire [12:0] n861_o;
  wire [31:0] n862_o;
  wire [31:0] n863_o;
  wire [21:0] n864_o;
  wire [21:0] n866_o;
  wire [31:0] n867_o;
  wire [31:0] n868_o;
  wire [12:0] n869_o;
  wire n871_o;
  wire [12:0] n872_o;
  wire [31:0] n873_o;
  wire [9:0] n874_o;
  wire [31:0] n875_o;
  wire [12:0] n876_o;
  wire [31:0] n877_o;
  wire [31:0] n878_o;
  wire [21:0] n879_o;
  wire [21:0] n881_o;
  wire [31:0] n882_o;
  wire [31:0] n883_o;
  wire [12:0] n884_o;
  wire [12:0] n885_o;
  wire [31:0] n886_o;
  wire [9:0] n887_o;
  wire [31:0] n888_o;
  wire [12:0] n889_o;
  wire [31:0] n890_o;
  wire [31:0] n891_o;
  wire [21:0] n892_o;
  wire [21:0] n894_o;
  wire [31:0] n895_o;
  wire [31:0] n896_o;
  wire [12:0] n897_o;
  wire n899_o;
  wire [12:0] n900_o;
  wire [31:0] n901_o;
  wire [9:0] n902_o;
  wire [31:0] n903_o;
  wire [12:0] n904_o;
  wire [31:0] n905_o;
  wire [31:0] n906_o;
  wire [21:0] n907_o;
  wire [21:0] n909_o;
  wire [31:0] n910_o;
  wire [31:0] n911_o;
  wire [12:0] n912_o;
  wire [12:0] n913_o;
  wire [31:0] n914_o;
  wire [9:0] n915_o;
  wire [31:0] n916_o;
  wire [12:0] n917_o;
  wire [31:0] n918_o;
  wire [31:0] n919_o;
  wire [21:0] n920_o;
  wire [21:0] n922_o;
  wire [31:0] n923_o;
  wire [31:0] n924_o;
  wire [12:0] n925_o;
  wire n927_o;
  wire [12:0] n928_o;
  wire [31:0] n929_o;
  wire [9:0] n930_o;
  wire [31:0] n931_o;
  wire [12:0] n932_o;
  wire [31:0] n933_o;
  wire [31:0] n934_o;
  wire [21:0] n935_o;
  wire [21:0] n937_o;
  wire [31:0] n938_o;
  wire [31:0] n939_o;
  wire [12:0] n940_o;
  wire [12:0] n941_o;
  wire [31:0] n942_o;
  wire [9:0] n943_o;
  wire [31:0] n944_o;
  wire [12:0] n945_o;
  wire [31:0] n946_o;
  wire [31:0] n947_o;
  wire [21:0] n948_o;
  wire [21:0] n950_o;
  wire [31:0] n951_o;
  wire [31:0] n952_o;
  wire [12:0] n953_o;
  wire n955_o;
  wire [12:0] n956_o;
  wire [31:0] n957_o;
  wire [9:0] n958_o;
  wire [31:0] n959_o;
  wire [12:0] n960_o;
  wire [31:0] n961_o;
  wire [31:0] n962_o;
  wire [21:0] n963_o;
  wire [21:0] n965_o;
  wire [31:0] n966_o;
  wire [31:0] n967_o;
  wire [12:0] n968_o;
  wire [12:0] n969_o;
  wire [31:0] n970_o;
  wire [9:0] n971_o;
  wire [31:0] n972_o;
  wire [12:0] n973_o;
  wire [31:0] n974_o;
  wire [31:0] n975_o;
  wire [21:0] n976_o;
  wire [21:0] n978_o;
  wire [31:0] n979_o;
  wire [31:0] n980_o;
  wire [12:0] n981_o;
  wire n983_o;
  wire [12:0] n984_o;
  wire [31:0] n985_o;
  wire [9:0] n986_o;
  wire [31:0] n987_o;
  wire [12:0] n988_o;
  wire [31:0] n989_o;
  wire [31:0] n990_o;
  wire [21:0] n991_o;
  wire [21:0] n993_o;
  wire [31:0] n994_o;
  wire [31:0] n995_o;
  wire [12:0] n996_o;
  wire [12:0] n997_o;
  wire [31:0] n998_o;
  wire [9:0] n999_o;
  wire [31:0] n1000_o;
  wire [12:0] n1001_o;
  wire [31:0] n1002_o;
  wire [31:0] n1003_o;
  wire [21:0] n1004_o;
  wire [21:0] n1006_o;
  wire [31:0] n1007_o;
  wire [31:0] n1008_o;
  wire [12:0] n1009_o;
  wire n1011_o;
  wire [12:0] n1012_o;
  wire [31:0] n1013_o;
  wire [9:0] n1014_o;
  wire [31:0] n1015_o;
  wire [12:0] n1016_o;
  wire [31:0] n1017_o;
  wire [31:0] n1018_o;
  wire [21:0] n1019_o;
  wire [21:0] n1021_o;
  wire [31:0] n1022_o;
  wire [31:0] n1023_o;
  wire [12:0] n1024_o;
  wire [12:0] n1025_o;
  wire [31:0] n1026_o;
  wire [9:0] n1027_o;
  wire [31:0] n1028_o;
  wire [12:0] n1029_o;
  wire [31:0] n1030_o;
  wire [31:0] n1031_o;
  wire [21:0] n1032_o;
  wire [21:0] n1034_o;
  wire [31:0] n1035_o;
  wire [31:0] n1036_o;
  wire [12:0] n1037_o;
  wire n1039_o;
  wire [12:0] n1040_o;
  wire [31:0] n1041_o;
  wire [9:0] n1042_o;
  wire [31:0] n1043_o;
  wire [12:0] n1044_o;
  wire [31:0] n1045_o;
  wire [31:0] n1046_o;
  wire [21:0] n1047_o;
  wire [21:0] n1049_o;
  wire [31:0] n1050_o;
  wire [31:0] n1051_o;
  wire [12:0] n1052_o;
  wire [12:0] n1053_o;
  wire [12:0] n1054_o;
  wire [13:0] n1055_o;
  wire n1057_o;
  wire [11:0] n1058_o;
  wire [12:0] n1059_o;
  reg [12:0] n1060_o;
  wire [12:0] n1061_o;
  reg [12:0] n1062_o;
  wire [12:0] n1063_o;
  reg [12:0] n1064_o;
  wire [12:0] n1065_o;
  reg [12:0] n1066_o;
  wire [12:0] n1067_o;
  reg [12:0] n1068_o;
  wire [12:0] n1069_o;
  reg [12:0] n1070_o;
  wire [12:0] n1071_o;
  reg [12:0] n1072_o;
  wire [12:0] n1073_o;
  reg [12:0] n1074_o;
  wire [12:0] n1075_o;
  reg [12:0] n1076_o;
  wire [12:0] n1077_o;
  reg [12:0] n1078_o;
  wire [12:0] n1079_o;
  reg [12:0] n1080_o;
  wire [12:0] n1081_o;
  reg [12:0] n1082_o;
  wire [12:0] n1083_o;
  reg [12:0] n1084_o;
  wire [12:0] n1085_o;
  reg [12:0] n1086_o;
  wire [12:0] n1087_o;
  reg [12:0] n1088_o;
  wire [12:0] n1089_o;
  reg [12:0] n1090_o;
  wire [12:0] n1091_o;
  reg [12:0] n1092_o;
  wire [12:0] n1093_o;
  reg [12:0] n1094_o;
  wire [12:0] n1095_o;
  reg [12:0] n1096_o;
  wire [12:0] n1097_o;
  reg [12:0] n1098_o;
  wire [12:0] n1099_o;
  reg [12:0] n1100_o;
  reg [13:0] n1101_o;
  reg [13:0] n1102_o;
  wire [142:0] n1103_o;
  wire [142:0] n1104_o;
  wire [129:0] n1105_o;
  wire [129:0] n1106_o;
  wire [13:0] n1107_o;
  wire [13:0] n1108_o;
  wire [142:0] n1110_o;
  wire [129:0] n1112_o;
  wire [13:0] n1114_o;
  wire [13:0] n1115_o;
  wire n1127_o;
  wire n1128_o;
  wire n1129_o;
  wire n1130_o;
  wire [2:0] n1131_o;
  wire n1133_o;
  wire n1135_o;
  wire n1137_o;
  wire n1139_o;
  wire n1141_o;
  wire n1143_o;
  wire n1145_o;
  wire n1147_o;
  wire [7:0] n1148_o;
  reg n1151_o;
  reg n1154_o;
  reg n1157_o;
  wire n1159_o;
  wire n1162_o;
  wire n1165_o;
  wire n1170_o;
  wire n1171_o;
  wire n1172_o;
  wire n1179_o;
  wire n1180_o;
  wire n1181_o;
  wire n1183_o;
  wire n1185_o;
  wire [31:0] n1193_o;
  wire n1195_o;
  wire n1196_o;
  wire [31:0] n1197_o;
  wire n1199_o;
  wire n1200_o;
  wire [31:0] n1201_o;
  wire n1203_o;
  wire n1204_o;
  wire n1205_o;
  wire n1206_o;
  wire n1207_o;
  wire n1208_o;
  wire n1209_o;
  wire [31:0] n1210_o;
  wire n1212_o;
  wire n1213_o;
  wire [31:0] n1214_o;
  wire n1216_o;
  wire n1217_o;
  wire n1218_o;
  wire [31:0] n1219_o;
  wire n1221_o;
  wire n1222_o;
  wire n1223_o;
  wire [31:0] n1224_o;
  wire n1226_o;
  wire n1227_o;
  wire n1228_o;
  wire n1231_o;
  wire n1232_o;
  wire n1234_o;
  wire n1240_o;
  wire n1242_o;
  wire n1243_o;
  wire n1244_o;
  wire n1245_o;
  wire n1246_o;
  wire n1247_o;
  wire n1248_o;
  wire n1249_o;
  wire n1250_o;
  wire [31:0] n1251_o;
  wire n1253_o;
  wire n1254_o;
  wire [31:0] n1255_o;
  wire n1257_o;
  wire n1258_o;
  wire n1259_o;
  wire n1261_o;
  wire n1263_o;
  wire [31:0] n1264_o;
  wire n1266_o;
  wire n1267_o;
  wire [31:0] n1268_o;
  wire n1270_o;
  wire n1271_o;
  wire [31:0] n1272_o;
  wire n1274_o;
  wire n1275_o;
  wire n1276_o;
  wire n1277_o;
  wire n1278_o;
  wire n1279_o;
  wire [31:0] n1280_o;
  wire n1282_o;
  wire [31:0] n1283_o;
  wire n1285_o;
  wire n1286_o;
  wire [31:0] n1287_o;
  wire n1289_o;
  wire n1290_o;
  wire n1293_o;
  wire n1295_o;
  wire n1296_o;
  wire n1304_o;
  wire n1306_o;
  wire n1307_o;
  wire n1308_o;
  wire n1309_o;
  wire n1310_o;
  wire n1311_o;
  wire n1312_o;
  wire [31:0] n1313_o;
  wire n1315_o;
  wire n1316_o;
  wire n1317_o;
  wire n1318_o;
  wire [1:0] n1319_o;
  wire n1320_o;
  wire [2:0] n1321_o;
  wire n1322_o;
  wire [3:0] n1323_o;
  wire n1324_o;
  wire [4:0] n1325_o;
  wire n1326_o;
  wire [5:0] n1327_o;
  wire n1328_o;
  wire [6:0] n1329_o;
  wire n1330_o;
  wire [7:0] n1331_o;
  wire n1333_o;
  wire [7:0] n1334_o;
  wire [7:0] n1336_o;
  wire n1337_o;
  wire [7:0] n1338_o;
  wire [127:0] n1340_o;
  wire n1341_o;
  wire n1343_o;
  wire n1344_o;
  wire n1345_o;
  wire n1346_o;
  wire n1347_o;
  wire n1348_o;
  wire n1349_o;
  wire n1350_o;
  wire n1351_o;
  wire [31:0] n1352_o;
  wire n1354_o;
  wire n1355_o;
  wire [31:0] n1356_o;
  wire n1358_o;
  wire n1359_o;
  wire n1360_o;
  wire [31:0] n1361_o;
  wire n1363_o;
  wire n1364_o;
  wire [31:0] n1365_o;
  wire n1367_o;
  wire n1368_o;
  wire n1369_o;
  wire n1370_o;
  wire n1371_o;
  wire n1372_o;
  wire [31:0] n1373_o;
  wire n1375_o;
  wire [31:0] n1376_o;
  wire [31:0] n1378_o;
  wire [7:0] n1379_o;
  wire [123:0] n1380_o;
  wire [127:0] n1382_o;
  wire [3:0] n1383_o;
  wire [3:0] n1385_o;
  wire n1387_o;
  wire [3:0] n1388_o;
  wire n1390_o;
  wire n1392_o;
  wire n1394_o;
  wire n1397_o;
  wire n1398_o;
  wire n1400_o;
  wire n1401_o;
  wire [7:0] n1402_o;
  wire [3:0] n1403_o;
  wire n1406_o;
  wire n1407_o;
  wire n1408_o;
  wire n1409_o;
  wire [127:0] n1410_o;
  wire n1412_o;
  wire n1413_o;
  wire n1414_o;
  wire n1415_o;
  wire [31:0] n1416_o;
  wire n1418_o;
  wire [31:0] n1419_o;
  wire [31:0] n1421_o;
  wire [31:0] n1423_o;
  wire [7:0] n1424_o;
  wire [120:0] n1425_o;
  wire [127:0] n1427_o;
  wire n1428_o;
  wire [5:0] n1429_o;
  wire [6:0] n1431_o;
  wire [5:0] n1432_o;
  wire n1434_o;
  wire n1436_o;
  wire n1438_o;
  wire [7:0] n1439_o;
  wire [6:0] n1440_o;
  wire n1443_o;
  wire n1444_o;
  wire n1445_o;
  wire n1446_o;
  wire [127:0] n1447_o;
  wire n1448_o;
  wire n1449_o;
  wire n1451_o;
  wire n1452_o;
  wire n1453_o;
  wire n1454_o;
  wire n1455_o;
  wire n1457_o;
  wire n1458_o;
  wire n1459_o;
  wire n1460_o;
  wire [31:0] n1461_o;
  wire [31:0] n1462_o;
  wire [31:0] n1464_o;
  wire [3:0] n1465_o;
  wire [3:0] n1467_o;
  localparam [29:0] n1469_o = 30'b101101100100100100100011011011;
  wire [31:0] n1471_o;
  wire [31:0] n1473_o;
  wire n1474_o;
  wire [31:0] n1475_o;
  wire [31:0] n1476_o;
  wire [31:0] n1478_o;
  wire [3:0] n1479_o;
  wire [3:0] n1481_o;
  localparam [29:0] n1483_o = 30'b101101100100100100100011011011;
  wire [31:0] n1485_o;
  wire [31:0] n1486_o;
  wire [7:0] n1487_o;
  wire [31:0] n1488_o;
  wire [31:0] n1490_o;
  wire [3:0] n1491_o;
  wire [3:0] n1493_o;
  localparam [29:0] n1495_o = 30'b101101100100100100100011011011;
  wire [122:0] n1497_o;
  wire [127:0] n1499_o;
  wire [31:0] n1500_o;
  wire [31:0] n1502_o;
  wire [3:0] n1503_o;
  wire [3:0] n1505_o;
  wire [4:0] n1507_o;
  wire n1511_o;
  wire [123:0] n1512_o;
  wire [127:0] n1514_o;
  wire [31:0] n1515_o;
  wire [31:0] n1517_o;
  wire [3:0] n1518_o;
  wire [3:0] n1520_o;
  wire [3:0] n1522_o;
  wire [4:0] n1524_o;
  wire n1527_o;
  wire [124:0] n1528_o;
  wire [127:0] n1530_o;
  wire [31:0] n1531_o;
  wire [31:0] n1533_o;
  wire [3:0] n1534_o;
  wire [3:0] n1536_o;
  wire [2:0] n1538_o;
  wire [4:0] n1540_o;
  wire [1:0] n1542_o;
  reg [49:0] n1543_o;
  reg [127:0] n1544_o;
  wire [7:0] n1545_o;
  wire [49:0] n1546_o;
  wire n1549_o;
  wire [127:0] n1550_o;
  wire n1551_o;
  wire n1552_o;
  wire n1554_o;
  wire n1555_o;
  wire n1558_o;
  wire n1559_o;
  wire n1560_o;
  wire n1561_o;
  wire n1562_o;
  wire [31:0] n1563_o;
  wire [31:0] n1564_o;
  wire [31:0] n1566_o;
  wire [3:0] n1567_o;
  wire [3:0] n1569_o;
  localparam [29:0] n1571_o = 30'b101101100100100100100011011011;
  wire [31:0] n1573_o;
  wire [31:0] n1575_o;
  wire n1576_o;
  wire [31:0] n1577_o;
  wire [31:0] n1578_o;
  wire [31:0] n1580_o;
  wire [3:0] n1581_o;
  wire [3:0] n1583_o;
  localparam [29:0] n1585_o = 30'b101101100100100100100011011011;
  wire [31:0] n1587_o;
  wire [31:0] n1588_o;
  wire [7:0] n1589_o;
  wire [31:0] n1590_o;
  wire [31:0] n1592_o;
  wire [3:0] n1593_o;
  wire [3:0] n1595_o;
  localparam [29:0] n1597_o = 30'b101101100100100100100011011011;
  wire [122:0] n1599_o;
  wire [127:0] n1601_o;
  wire [31:0] n1602_o;
  wire [31:0] n1604_o;
  wire [3:0] n1605_o;
  wire [3:0] n1607_o;
  wire [4:0] n1609_o;
  wire n1613_o;
  wire [123:0] n1614_o;
  wire [127:0] n1616_o;
  wire [31:0] n1617_o;
  wire [31:0] n1619_o;
  wire [3:0] n1620_o;
  wire [3:0] n1622_o;
  wire [3:0] n1624_o;
  wire [4:0] n1626_o;
  wire n1629_o;
  wire [124:0] n1630_o;
  wire [127:0] n1632_o;
  wire [31:0] n1633_o;
  wire [31:0] n1635_o;
  wire [3:0] n1636_o;
  wire [3:0] n1638_o;
  wire [2:0] n1640_o;
  wire [4:0] n1642_o;
  wire [1:0] n1644_o;
  reg [49:0] n1645_o;
  reg [127:0] n1646_o;
  wire [7:0] n1647_o;
  wire [49:0] n1648_o;
  wire n1651_o;
  wire [127:0] n1652_o;
  wire n1653_o;
  wire n1654_o;
  wire n1656_o;
  wire n1657_o;
  wire n1660_o;
  wire n1661_o;
  wire n1662_o;
  wire [4:0] n1663_o;
  wire [4:0] n1664_o;
  wire [4:0] n1665_o;
  wire [4:0] n1666_o;
  wire [4:0] n1667_o;
  wire [4:0] n1668_o;
  wire [4:0] n1669_o;
  wire [4:0] n1670_o;
  wire [4:0] n1671_o;
  wire [4:0] n1672_o;
  wire n1674_o;
  wire [4:0] n1675_o;
  reg [7:0] n1676_o;
  reg [3:0] n1677_o;
  reg [6:0] n1678_o;
  wire [4:0] n1679_o;
  reg [4:0] n1680_o;
  wire [4:0] n1681_o;
  reg [4:0] n1682_o;
  wire [4:0] n1683_o;
  reg [4:0] n1684_o;
  wire [4:0] n1685_o;
  reg [4:0] n1686_o;
  wire [4:0] n1687_o;
  reg [4:0] n1688_o;
  wire [4:0] n1689_o;
  reg [4:0] n1690_o;
  wire [4:0] n1691_o;
  reg [4:0] n1692_o;
  wire [4:0] n1693_o;
  reg [4:0] n1694_o;
  wire [4:0] n1695_o;
  reg [4:0] n1696_o;
  wire [4:0] n1697_o;
  reg [4:0] n1698_o;
  reg [3:0] n1699_o;
  reg [6:0] n1700_o;
  reg [49:0] n1701_o;
  reg n1703_o;
  reg n1705_o;
  reg n1707_o;
  reg n1708_o;
  reg n1710_o;
  reg n1712_o;
  reg [127:0] n1713_o;
  wire [6:0] n1720_o;
  wire [6:0] n1722_o;
  wire [31:0] n1725_o;
  wire [31:0] n1727_o;
  wire [7:0] n1728_o;
  wire [7:0] n1729_o;
  wire n1731_o;
  wire [127:0] n1732_o;
  wire [7:0] n1733_o;
  wire [3:0] n1734_o;
  wire [6:0] n1735_o;
  wire [49:0] n1736_o;
  wire [49:0] n1737_o;
  wire [3:0] n1738_o;
  wire [6:0] n1739_o;
  wire [49:0] n1740_o;
  wire n1742_o;
  wire n1743_o;
  wire n1744_o;
  wire n1745_o;
  wire n1746_o;
  wire n1747_o;
  wire n1748_o;
  wire [127:0] n1749_o;
  wire [7:0] n1750_o;
  wire [3:0] n1752_o;
  wire [6:0] n1754_o;
  wire [49:0] n1756_o;
  wire [3:0] n1757_o;
  wire [6:0] n1758_o;
  wire [49:0] n1760_o;
  wire n1762_o;
  wire n1764_o;
  wire n1765_o;
  wire n1766_o;
  wire n1767_o;
  wire n1768_o;
  wire n1769_o;
  wire [127:0] n1770_o;
  wire [2:0] n1806_o;
  reg [2:0] n1807_q;
  wire [3:0] n1808_o;
  reg [3:0] n1809_q;
  wire [4:0] n1810_o;
  reg [4:0] n1811_q;
  wire [7:0] n1812_o;
  reg [7:0] n1813_q;
  wire [8:0] n1814_o;
  reg [8:0] n1815_q;
  wire [3:0] n1816_o;
  reg [3:0] n1817_q;
  wire [6:0] n1818_o;
  reg [6:0] n1819_q;
  wire [49:0] n1820_o;
  reg [49:0] n1821_q;
  wire [3:0] n1822_o;
  reg [3:0] n1823_q;
  wire [6:0] n1824_o;
  reg [6:0] n1825_q;
  wire [49:0] n1826_o;
  reg [49:0] n1827_q;
  wire [142:0] n1828_o;
  reg [142:0] n1829_q;
  wire [129:0] n1830_o;
  reg [129:0] n1831_q;
  wire n1832_o;
  reg n1833_q;
  wire n1834_o;
  reg n1835_q;
  wire n1836_o;
  reg n1837_q;
  wire n1838_o;
  reg n1839_q;
  wire n1840_o;
  reg n1841_q;
  wire n1842_o;
  reg n1843_q;
  wire n1844_o;
  reg n1845_q;
  wire n1846_o;
  reg n1847_q;
  wire n1848_o;
  reg n1849_q;
  wire n1850_o;
  reg n1851_q;
  wire n1852_o;
  reg n1853_q;
  wire n1854_o;
  reg n1855_q;
  wire n1856_o;
  reg n1857_q;
  wire n1858_o;
  reg n1859_q;
  wire n1860_o;
  reg n1861_q;
  wire n1862_o;
  reg n1863_q;
  wire n1864_o;
  reg n1865_q;
  wire n1866_o;
  reg n1867_q;
  wire n1868_o;
  reg n1869_q;
  wire n1870_o;
  reg n1871_q;
  wire n1872_o;
  reg n1873_q;
  wire n1874_o;
  reg n1875_q;
  wire n1876_o;
  reg n1877_q;
  wire n1878_o;
  reg n1879_q;
  wire n1880_o;
  reg n1881_q;
  wire n1882_o;
  reg n1883_q;
  wire n1884_o;
  reg n1885_q;
  wire n1886_o;
  reg n1887_q;
  wire n1888_o;
  reg n1889_q;
  wire n1890_o;
  reg n1891_q;
  wire n1892_o;
  reg n1893_q;
  wire n1894_o;
  reg n1895_q;
  wire n1896_o;
  reg n1897_q;
  wire n1898_o;
  reg n1899_q;
  wire [1:0] n1900_o;
  reg [1:0] n1901_q;
  wire [3:0] n1902_o;
  wire [7:0] n1903_o;
  reg [7:0] n1904_q;
  wire [7:0] n1905_o;
  reg [7:0] n1906_q;
  wire [13:0] n1907_o;
  reg [13:0] n1908_q;
  wire [12:0] n1909_o;
  reg [12:0] n1910_q;
  wire [13:0] n1911_o;
  reg [13:0] n1912_q;
  wire [13:0] n1913_o;
  reg [13:0] n1914_q;
  wire [13:0] n1915_o;
  reg [13:0] n1916_q;
  wire [13:0] n1917_o;
  reg [13:0] n1918_q;
  wire [13:0] n1919_o;
  reg [13:0] n1920_q;
  wire [99:0] n1921_o;
  reg [99:0] n1922_q;
  wire [127:0] n1923_o;
  reg [127:0] n1924_q;
  wire [6:0] n1926_data; // mem_rd
  wire [6:0] n1928_data; // mem_rd
  wire [7:0] n1930_data; // mem_rd
  wire [8:0] n1932_o;
  wire [9:0] n1933_data; // mem_rd
  wire [8:0] n1935_o;
  wire [9:0] n1936_data; // mem_rd
  wire [1:0] n1937_o;
  wire [1:0] n1938_o;
  wire [1:0] n1939_o;
  wire [1:0] n1940_o;
  wire [1:0] n1941_o;
  wire [1:0] n1942_o;
  wire [1:0] n1943_o;
  wire [1:0] n1944_o;
  wire [1:0] n1945_o;
  reg [1:0] n1946_o;
  wire [1:0] n1947_o;
  reg [1:0] n1948_o;
  wire n1949_o;
  wire [1:0] n1950_o;
  wire [1:0] n1951_o;
  wire [1:0] n1952_o;
  wire [1:0] n1953_o;
  wire [1:0] n1954_o;
  wire [1:0] n1955_o;
  wire [1:0] n1956_o;
  wire [1:0] n1957_o;
  wire [1:0] n1958_o;
  wire [1:0] n1959_o;
  reg [1:0] n1960_o;
  wire [1:0] n1961_o;
  reg [1:0] n1962_o;
  wire n1963_o;
  wire [1:0] n1964_o;
  wire [9:0] n1965_o;
  wire [9:0] n1966_o;
  wire [9:0] n1967_o;
  wire [9:0] n1968_o;
  wire [9:0] n1969_o;
  wire [9:0] n1970_o;
  wire [9:0] n1971_o;
  wire [9:0] n1972_o;
  wire [9:0] n1973_o;
  wire [9:0] n1974_o;
  wire [1:0] n1975_o;
  reg [9:0] n1976_o;
  wire [1:0] n1977_o;
  reg [9:0] n1978_o;
  wire n1979_o;
  wire [9:0] n1980_o;
  wire n1981_o;
  wire [9:0] n1982_o;
  wire n1983_o;
  wire [9:0] n1984_o;
  wire [4:0] n1985_o;
  wire [4:0] n1986_o;
  wire [4:0] n1987_o;
  wire [4:0] n1988_o;
  wire [4:0] n1989_o;
  wire [4:0] n1990_o;
  wire [4:0] n1991_o;
  wire [4:0] n1992_o;
  wire [4:0] n1993_o;
  wire [4:0] n1994_o;
  wire [1:0] n1995_o;
  reg [4:0] n1996_o;
  wire [1:0] n1997_o;
  reg [4:0] n1998_o;
  wire n1999_o;
  wire [4:0] n2000_o;
  wire n2001_o;
  wire [4:0] n2002_o;
  wire n2003_o;
  wire [4:0] n2004_o;
  wire [9:0] n2005_o;
  wire [9:0] n2006_o;
  wire [9:0] n2007_o;
  wire [9:0] n2008_o;
  wire [9:0] n2009_o;
  wire [9:0] n2010_o;
  wire [9:0] n2011_o;
  wire [9:0] n2012_o;
  wire [9:0] n2013_o;
  wire [9:0] n2014_o;
  wire [1:0] n2015_o;
  reg [9:0] n2016_o;
  wire [1:0] n2017_o;
  reg [9:0] n2018_o;
  wire n2019_o;
  wire [9:0] n2020_o;
  wire n2021_o;
  wire [9:0] n2022_o;
  wire n2023_o;
  wire [9:0] n2024_o;
  wire [1:0] n2025_o;
  wire [1:0] n2026_o;
  wire [1:0] n2027_o;
  wire [1:0] n2028_o;
  wire [1:0] n2029_o;
  wire [1:0] n2030_o;
  wire [1:0] n2031_o;
  wire [1:0] n2032_o;
  wire [1:0] n2033_o;
  reg [1:0] n2034_o;
  wire [1:0] n2035_o;
  reg [1:0] n2036_o;
  wire n2037_o;
  wire [1:0] n2038_o;
  wire n2039_o;
  wire n2040_o;
  wire n2041_o;
  wire n2042_o;
  wire n2043_o;
  wire n2044_o;
  wire n2045_o;
  wire n2046_o;
  wire n2047_o;
  wire n2048_o;
  wire n2049_o;
  wire n2050_o;
  wire n2051_o;
  wire n2052_o;
  wire n2053_o;
  wire n2054_o;
  wire n2055_o;
  wire n2056_o;
  wire n2057_o;
  wire n2058_o;
  wire n2059_o;
  wire n2060_o;
  wire n2061_o;
  wire n2062_o;
  wire n2063_o;
  wire n2064_o;
  wire [9:0] n2065_o;
  wire [9:0] n2066_o;
  wire [9:0] n2067_o;
  wire [9:0] n2068_o;
  wire [9:0] n2069_o;
  wire [9:0] n2070_o;
  wire [9:0] n2071_o;
  wire [9:0] n2072_o;
  wire [9:0] n2073_o;
  wire [9:0] n2074_o;
  wire [9:0] n2075_o;
  wire [9:0] n2076_o;
  wire [9:0] n2077_o;
  wire [9:0] n2078_o;
  wire [9:0] n2079_o;
  wire [9:0] n2080_o;
  wire [9:0] n2081_o;
  wire [9:0] n2082_o;
  wire [9:0] n2083_o;
  wire [9:0] n2084_o;
  wire [99:0] n2085_o;
  wire n2086_o;
  wire n2087_o;
  wire n2088_o;
  wire n2089_o;
  wire n2090_o;
  wire n2091_o;
  wire n2092_o;
  wire n2093_o;
  wire n2094_o;
  wire n2095_o;
  wire n2096_o;
  wire n2097_o;
  wire n2098_o;
  wire n2099_o;
  wire n2100_o;
  wire n2101_o;
  wire n2102_o;
  wire n2103_o;
  wire n2104_o;
  wire n2105_o;
  wire n2106_o;
  wire n2107_o;
  wire n2108_o;
  wire n2109_o;
  wire n2110_o;
  wire n2111_o;
  wire [9:0] n2112_o;
  wire [9:0] n2113_o;
  wire [9:0] n2114_o;
  wire [9:0] n2115_o;
  wire [9:0] n2116_o;
  wire [9:0] n2117_o;
  wire [9:0] n2118_o;
  wire [9:0] n2119_o;
  wire [9:0] n2120_o;
  wire [9:0] n2121_o;
  wire [9:0] n2122_o;
  wire [9:0] n2123_o;
  wire [9:0] n2124_o;
  wire [9:0] n2125_o;
  wire [9:0] n2126_o;
  wire [9:0] n2127_o;
  wire [9:0] n2128_o;
  wire [9:0] n2129_o;
  wire [9:0] n2130_o;
  wire [9:0] n2131_o;
  wire [99:0] n2132_o;
  wire [9:0] n2133_o;
  wire [9:0] n2134_o;
  wire [9:0] n2135_o;
  wire [9:0] n2136_o;
  wire [9:0] n2137_o;
  wire [9:0] n2138_o;
  wire [9:0] n2139_o;
  wire [9:0] n2140_o;
  wire [9:0] n2141_o;
  wire [9:0] n2142_o;
  wire [1:0] n2143_o;
  reg [9:0] n2144_o;
  wire [1:0] n2145_o;
  reg [9:0] n2146_o;
  wire n2147_o;
  wire [9:0] n2148_o;
  wire n2149_o;
  wire [9:0] n2150_o;
  wire n2151_o;
  wire [9:0] n2152_o;
  wire [4:0] n2153_o;
  wire [4:0] n2154_o;
  wire [4:0] n2155_o;
  wire [4:0] n2156_o;
  wire [4:0] n2157_o;
  wire [4:0] n2158_o;
  wire [4:0] n2159_o;
  wire [4:0] n2160_o;
  wire [4:0] n2161_o;
  wire [4:0] n2162_o;
  wire [1:0] n2163_o;
  reg [4:0] n2164_o;
  wire [1:0] n2165_o;
  reg [4:0] n2166_o;
  wire n2167_o;
  wire [4:0] n2168_o;
  wire n2169_o;
  wire [4:0] n2170_o;
  wire n2171_o;
  wire [4:0] n2172_o;
  wire [9:0] n2173_o;
  wire [9:0] n2174_o;
  wire [9:0] n2175_o;
  wire [9:0] n2176_o;
  wire [9:0] n2177_o;
  wire [9:0] n2178_o;
  wire [9:0] n2179_o;
  wire [9:0] n2180_o;
  wire [9:0] n2181_o;
  wire [9:0] n2182_o;
  wire [1:0] n2183_o;
  reg [9:0] n2184_o;
  wire [1:0] n2185_o;
  reg [9:0] n2186_o;
  wire n2187_o;
  wire [9:0] n2188_o;
  wire n2189_o;
  wire [9:0] n2190_o;
  wire n2191_o;
  wire [9:0] n2192_o;
  wire [1:0] n2193_o;
  wire [1:0] n2194_o;
  wire [1:0] n2195_o;
  wire [1:0] n2196_o;
  wire [1:0] n2197_o;
  wire [1:0] n2198_o;
  wire [1:0] n2199_o;
  wire [1:0] n2200_o;
  wire [1:0] n2201_o;
  reg [1:0] n2202_o;
  wire [1:0] n2203_o;
  reg [1:0] n2204_o;
  wire n2205_o;
  wire [1:0] n2206_o;
  wire n2207_o;
  wire n2208_o;
  wire n2209_o;
  wire n2210_o;
  wire n2211_o;
  wire n2212_o;
  wire n2213_o;
  wire n2214_o;
  wire n2215_o;
  wire n2216_o;
  wire n2217_o;
  wire n2218_o;
  wire n2219_o;
  wire n2220_o;
  wire n2221_o;
  wire n2222_o;
  wire n2223_o;
  wire n2224_o;
  wire n2225_o;
  wire n2226_o;
  wire n2227_o;
  wire n2228_o;
  wire n2229_o;
  wire n2230_o;
  wire n2231_o;
  wire n2232_o;
  wire [9:0] n2233_o;
  wire [9:0] n2234_o;
  wire [9:0] n2235_o;
  wire [9:0] n2236_o;
  wire [9:0] n2237_o;
  wire [9:0] n2238_o;
  wire [9:0] n2239_o;
  wire [9:0] n2240_o;
  wire [9:0] n2241_o;
  wire [9:0] n2242_o;
  wire [9:0] n2243_o;
  wire [9:0] n2244_o;
  wire [9:0] n2245_o;
  wire [9:0] n2246_o;
  wire [9:0] n2247_o;
  wire [9:0] n2248_o;
  wire [9:0] n2249_o;
  wire [9:0] n2250_o;
  wire [9:0] n2251_o;
  wire [9:0] n2252_o;
  wire [99:0] n2253_o;
  wire [2:0] n2254_o;
  wire [2:0] n2255_o;
  wire [2:0] n2256_o;
  wire [2:0] n2257_o;
  wire [2:0] n2258_o;
  wire [2:0] n2259_o;
  wire [2:0] n2260_o;
  wire [2:0] n2261_o;
  wire [2:0] n2262_o;
  wire [2:0] n2263_o;
  wire [1:0] n2264_o;
  reg [2:0] n2265_o;
  wire [1:0] n2266_o;
  reg [2:0] n2267_o;
  wire n2268_o;
  wire [2:0] n2269_o;
  wire n2270_o;
  wire [2:0] n2271_o;
  wire n2272_o;
  wire [2:0] n2273_o;
  wire [2:0] n2274_o;
  wire [2:0] n2275_o;
  wire [2:0] n2276_o;
  wire [2:0] n2277_o;
  wire [2:0] n2278_o;
  wire [2:0] n2279_o;
  wire [2:0] n2280_o;
  wire [2:0] n2281_o;
  wire [2:0] n2282_o;
  wire [2:0] n2283_o;
  wire [1:0] n2284_o;
  reg [2:0] n2285_o;
  wire [1:0] n2286_o;
  reg [2:0] n2287_o;
  wire n2288_o;
  wire [2:0] n2289_o;
  wire n2290_o;
  wire [2:0] n2291_o;
  wire n2292_o;
  wire [2:0] n2293_o;
  wire [2:0] n2294_o;
  wire [2:0] n2295_o;
  wire [2:0] n2296_o;
  wire [2:0] n2297_o;
  wire [2:0] n2298_o;
  wire [2:0] n2299_o;
  wire [2:0] n2300_o;
  wire [2:0] n2301_o;
  wire [2:0] n2302_o;
  wire [2:0] n2303_o;
  wire [1:0] n2304_o;
  reg [2:0] n2305_o;
  wire [1:0] n2306_o;
  reg [2:0] n2307_o;
  wire n2308_o;
  wire [2:0] n2309_o;
  wire n2310_o;
  wire [2:0] n2311_o;
  wire n2312_o;
  wire [2:0] n2313_o;
  wire n2314_o;
  wire n2315_o;
  wire n2316_o;
  wire n2317_o;
  wire n2318_o;
  wire n2319_o;
  wire n2320_o;
  wire n2321_o;
  wire n2322_o;
  wire n2323_o;
  wire n2324_o;
  wire n2325_o;
  wire n2326_o;
  wire n2327_o;
  wire n2328_o;
  wire n2329_o;
  wire n2330_o;
  wire n2331_o;
  wire n2332_o;
  wire n2333_o;
  wire n2334_o;
  wire n2335_o;
  wire n2336_o;
  wire n2337_o;
  wire n2338_o;
  wire n2339_o;
  wire [4:0] n2340_o;
  wire [4:0] n2341_o;
  wire [4:0] n2342_o;
  wire [4:0] n2343_o;
  wire [4:0] n2344_o;
  wire [4:0] n2345_o;
  wire [4:0] n2346_o;
  wire [4:0] n2347_o;
  wire [4:0] n2348_o;
  wire [4:0] n2349_o;
  wire [4:0] n2350_o;
  wire [4:0] n2351_o;
  wire [4:0] n2352_o;
  wire [4:0] n2353_o;
  wire [4:0] n2354_o;
  wire [4:0] n2355_o;
  wire [4:0] n2356_o;
  wire [4:0] n2357_o;
  wire [4:0] n2358_o;
  wire [4:0] n2359_o;
  wire [49:0] n2360_o;
  wire n2361_o;
  wire n2362_o;
  wire n2363_o;
  wire n2364_o;
  wire n2365_o;
  wire n2366_o;
  wire n2367_o;
  wire n2368_o;
  wire n2369_o;
  wire n2370_o;
  wire n2371_o;
  wire n2372_o;
  wire n2373_o;
  wire n2374_o;
  wire n2375_o;
  wire n2376_o;
  wire n2377_o;
  wire n2378_o;
  wire n2379_o;
  wire n2380_o;
  wire n2381_o;
  wire n2382_o;
  wire n2383_o;
  wire n2384_o;
  wire n2385_o;
  wire n2386_o;
  wire [4:0] n2387_o;
  wire [4:0] n2388_o;
  wire [4:0] n2389_o;
  wire [4:0] n2390_o;
  wire [4:0] n2391_o;
  wire [4:0] n2392_o;
  wire [4:0] n2393_o;
  wire [4:0] n2394_o;
  wire [4:0] n2395_o;
  wire [4:0] n2396_o;
  wire [4:0] n2397_o;
  wire [4:0] n2398_o;
  wire [4:0] n2399_o;
  wire [4:0] n2400_o;
  wire [4:0] n2401_o;
  wire [4:0] n2402_o;
  wire [4:0] n2403_o;
  wire [4:0] n2404_o;
  wire [4:0] n2405_o;
  wire [4:0] n2406_o;
  wire [49:0] n2407_o;
  wire n2408_o;
  wire n2409_o;
  wire n2410_o;
  wire n2411_o;
  wire n2412_o;
  wire n2413_o;
  wire n2414_o;
  wire n2415_o;
  wire n2416_o;
  wire n2417_o;
  wire n2418_o;
  wire n2419_o;
  wire n2420_o;
  wire n2421_o;
  wire n2422_o;
  wire n2423_o;
  wire n2424_o;
  wire n2425_o;
  wire n2426_o;
  wire n2427_o;
  wire n2428_o;
  wire n2429_o;
  wire n2430_o;
  wire n2431_o;
  wire n2432_o;
  wire n2433_o;
  wire [4:0] n2434_o;
  wire [4:0] n2435_o;
  wire [4:0] n2436_o;
  wire [4:0] n2437_o;
  wire [4:0] n2438_o;
  wire [4:0] n2439_o;
  wire [4:0] n2440_o;
  wire [4:0] n2441_o;
  wire [4:0] n2442_o;
  wire [4:0] n2443_o;
  wire [4:0] n2444_o;
  wire [4:0] n2445_o;
  wire [4:0] n2446_o;
  wire [4:0] n2447_o;
  wire [4:0] n2448_o;
  wire [4:0] n2449_o;
  wire [4:0] n2450_o;
  wire [4:0] n2451_o;
  wire [4:0] n2452_o;
  wire [4:0] n2453_o;
  wire [49:0] n2454_o;
  wire [2:0] n2455_o;
  wire [2:0] n2456_o;
  wire [2:0] n2457_o;
  wire [2:0] n2458_o;
  wire [2:0] n2459_o;
  wire [2:0] n2460_o;
  wire [2:0] n2461_o;
  wire [2:0] n2462_o;
  wire [2:0] n2463_o;
  wire [2:0] n2464_o;
  wire [1:0] n2465_o;
  reg [2:0] n2466_o;
  wire [1:0] n2467_o;
  reg [2:0] n2468_o;
  wire n2469_o;
  wire [2:0] n2470_o;
  wire n2471_o;
  wire [2:0] n2472_o;
  wire n2473_o;
  wire [2:0] n2474_o;
  wire [2:0] n2475_o;
  wire [2:0] n2476_o;
  wire [2:0] n2477_o;
  wire [2:0] n2478_o;
  wire [2:0] n2479_o;
  wire [2:0] n2480_o;
  wire [2:0] n2481_o;
  wire [2:0] n2482_o;
  wire [2:0] n2483_o;
  wire [2:0] n2484_o;
  wire [1:0] n2485_o;
  reg [2:0] n2486_o;
  wire [1:0] n2487_o;
  reg [2:0] n2488_o;
  wire n2489_o;
  wire [2:0] n2490_o;
  wire n2491_o;
  wire [2:0] n2492_o;
  wire n2493_o;
  wire [2:0] n2494_o;
  wire [2:0] n2495_o;
  wire [2:0] n2496_o;
  wire [2:0] n2497_o;
  wire [2:0] n2498_o;
  wire [2:0] n2499_o;
  wire [2:0] n2500_o;
  wire [2:0] n2501_o;
  wire [2:0] n2502_o;
  wire [2:0] n2503_o;
  wire [2:0] n2504_o;
  wire [1:0] n2505_o;
  reg [2:0] n2506_o;
  wire [1:0] n2507_o;
  reg [2:0] n2508_o;
  wire n2509_o;
  wire [2:0] n2510_o;
  wire n2511_o;
  wire [2:0] n2512_o;
  wire n2513_o;
  wire [2:0] n2514_o;
  wire n2515_o;
  wire n2516_o;
  wire n2517_o;
  wire n2518_o;
  wire n2519_o;
  wire n2520_o;
  wire n2521_o;
  wire n2522_o;
  wire n2523_o;
  wire n2524_o;
  wire n2525_o;
  wire n2526_o;
  wire n2527_o;
  wire n2528_o;
  wire n2529_o;
  wire n2530_o;
  wire n2531_o;
  wire n2532_o;
  wire n2533_o;
  wire n2534_o;
  wire n2535_o;
  wire n2536_o;
  wire n2537_o;
  wire n2538_o;
  wire n2539_o;
  wire n2540_o;
  wire [4:0] n2541_o;
  wire [4:0] n2542_o;
  wire [4:0] n2543_o;
  wire [4:0] n2544_o;
  wire [4:0] n2545_o;
  wire [4:0] n2546_o;
  wire [4:0] n2547_o;
  wire [4:0] n2548_o;
  wire [4:0] n2549_o;
  wire [4:0] n2550_o;
  wire [4:0] n2551_o;
  wire [4:0] n2552_o;
  wire [4:0] n2553_o;
  wire [4:0] n2554_o;
  wire [4:0] n2555_o;
  wire [4:0] n2556_o;
  wire [4:0] n2557_o;
  wire [4:0] n2558_o;
  wire [4:0] n2559_o;
  wire [4:0] n2560_o;
  wire [49:0] n2561_o;
  wire n2562_o;
  wire n2563_o;
  wire n2564_o;
  wire n2565_o;
  wire n2566_o;
  wire n2567_o;
  wire n2568_o;
  wire n2569_o;
  wire n2570_o;
  wire n2571_o;
  wire n2572_o;
  wire n2573_o;
  wire n2574_o;
  wire n2575_o;
  wire n2576_o;
  wire n2577_o;
  wire n2578_o;
  wire n2579_o;
  wire n2580_o;
  wire n2581_o;
  wire n2582_o;
  wire n2583_o;
  wire n2584_o;
  wire n2585_o;
  wire n2586_o;
  wire n2587_o;
  wire [4:0] n2588_o;
  wire [4:0] n2589_o;
  wire [4:0] n2590_o;
  wire [4:0] n2591_o;
  wire [4:0] n2592_o;
  wire [4:0] n2593_o;
  wire [4:0] n2594_o;
  wire [4:0] n2595_o;
  wire [4:0] n2596_o;
  wire [4:0] n2597_o;
  wire [4:0] n2598_o;
  wire [4:0] n2599_o;
  wire [4:0] n2600_o;
  wire [4:0] n2601_o;
  wire [4:0] n2602_o;
  wire [4:0] n2603_o;
  wire [4:0] n2604_o;
  wire [4:0] n2605_o;
  wire [4:0] n2606_o;
  wire [4:0] n2607_o;
  wire [49:0] n2608_o;
  wire n2609_o;
  wire n2610_o;
  wire n2611_o;
  wire n2612_o;
  wire n2613_o;
  wire n2614_o;
  wire n2615_o;
  wire n2616_o;
  wire n2617_o;
  wire n2618_o;
  wire n2619_o;
  wire n2620_o;
  wire n2621_o;
  wire n2622_o;
  wire n2623_o;
  wire n2624_o;
  wire n2625_o;
  wire n2626_o;
  wire n2627_o;
  wire n2628_o;
  wire n2629_o;
  wire n2630_o;
  wire n2631_o;
  wire n2632_o;
  wire n2633_o;
  wire n2634_o;
  wire [4:0] n2635_o;
  wire [4:0] n2636_o;
  wire [4:0] n2637_o;
  wire [4:0] n2638_o;
  wire [4:0] n2639_o;
  wire [4:0] n2640_o;
  wire [4:0] n2641_o;
  wire [4:0] n2642_o;
  wire [4:0] n2643_o;
  wire [4:0] n2644_o;
  wire [4:0] n2645_o;
  wire [4:0] n2646_o;
  wire [4:0] n2647_o;
  wire [4:0] n2648_o;
  wire [4:0] n2649_o;
  wire [4:0] n2650_o;
  wire [4:0] n2651_o;
  wire [4:0] n2652_o;
  wire [4:0] n2653_o;
  wire [4:0] n2654_o;
  wire [49:0] n2655_o;
  wire n2656_o;
  wire n2657_o;
  wire n2658_o;
  wire n2659_o;
  wire n2660_o;
  wire n2661_o;
  wire n2662_o;
  wire n2663_o;
  wire n2664_o;
  wire n2665_o;
  wire n2666_o;
  wire n2667_o;
  wire n2668_o;
  wire n2669_o;
  wire n2670_o;
  wire n2671_o;
  wire n2672_o;
  wire n2673_o;
  wire n2674_o;
  wire n2675_o;
  wire n2676_o;
  wire n2677_o;
  wire n2678_o;
  wire n2679_o;
  wire n2680_o;
  wire n2681_o;
  wire n2682_o;
  wire n2683_o;
  wire n2684_o;
  wire n2685_o;
  wire n2686_o;
  wire n2687_o;
  wire n2688_o;
  wire n2689_o;
  wire n2690_o;
  wire n2691_o;
  wire n2692_o;
  wire n2693_o;
  wire n2694_o;
  wire n2695_o;
  wire n2696_o;
  wire n2697_o;
  wire n2698_o;
  wire n2699_o;
  wire n2700_o;
  wire n2701_o;
  wire n2702_o;
  wire n2703_o;
  wire n2704_o;
  wire n2705_o;
  wire n2706_o;
  wire n2707_o;
  wire n2708_o;
  wire n2709_o;
  wire n2710_o;
  wire n2711_o;
  wire n2712_o;
  wire n2713_o;
  wire n2714_o;
  wire n2715_o;
  wire n2716_o;
  wire n2717_o;
  wire n2718_o;
  wire n2719_o;
  wire n2720_o;
  wire n2721_o;
  wire n2722_o;
  wire n2723_o;
  wire n2724_o;
  wire n2725_o;
  wire n2726_o;
  wire n2727_o;
  wire n2728_o;
  wire n2729_o;
  wire n2730_o;
  wire n2731_o;
  wire n2732_o;
  wire n2733_o;
  wire n2734_o;
  wire n2735_o;
  wire n2736_o;
  wire n2737_o;
  wire n2738_o;
  wire n2739_o;
  wire n2740_o;
  wire n2741_o;
  wire n2742_o;
  wire n2743_o;
  wire n2744_o;
  wire n2745_o;
  wire n2746_o;
  wire n2747_o;
  wire n2748_o;
  wire n2749_o;
  wire n2750_o;
  wire n2751_o;
  wire n2752_o;
  wire n2753_o;
  wire n2754_o;
  wire n2755_o;
  wire n2756_o;
  wire n2757_o;
  wire n2758_o;
  wire n2759_o;
  wire n2760_o;
  wire n2761_o;
  wire n2762_o;
  wire n2763_o;
  wire n2764_o;
  wire n2765_o;
  wire n2766_o;
  wire n2767_o;
  wire n2768_o;
  wire n2769_o;
  wire n2770_o;
  wire n2771_o;
  wire n2772_o;
  wire n2773_o;
  wire n2774_o;
  wire n2775_o;
  wire n2776_o;
  wire n2777_o;
  wire n2778_o;
  wire n2779_o;
  wire n2780_o;
  wire n2781_o;
  wire n2782_o;
  wire n2783_o;
  wire n2784_o;
  wire n2785_o;
  wire n2786_o;
  wire n2787_o;
  wire n2788_o;
  wire n2789_o;
  wire n2790_o;
  wire n2791_o;
  wire n2792_o;
  wire n2793_o;
  wire n2794_o;
  wire n2795_o;
  wire n2796_o;
  wire n2797_o;
  wire n2798_o;
  wire n2799_o;
  wire n2800_o;
  wire n2801_o;
  wire n2802_o;
  wire n2803_o;
  wire n2804_o;
  wire n2805_o;
  wire n2806_o;
  wire n2807_o;
  wire n2808_o;
  wire n2809_o;
  wire n2810_o;
  wire n2811_o;
  wire n2812_o;
  wire n2813_o;
  wire n2814_o;
  wire n2815_o;
  wire n2816_o;
  wire n2817_o;
  wire n2818_o;
  wire n2819_o;
  wire n2820_o;
  wire n2821_o;
  wire n2822_o;
  wire n2823_o;
  wire n2824_o;
  wire n2825_o;
  wire n2826_o;
  wire n2827_o;
  wire n2828_o;
  wire n2829_o;
  wire n2830_o;
  wire n2831_o;
  wire n2832_o;
  wire n2833_o;
  wire n2834_o;
  wire n2835_o;
  wire n2836_o;
  wire n2837_o;
  wire n2838_o;
  wire n2839_o;
  wire n2840_o;
  wire n2841_o;
  wire n2842_o;
  wire n2843_o;
  wire n2844_o;
  wire n2845_o;
  wire n2846_o;
  wire n2847_o;
  wire n2848_o;
  wire n2849_o;
  wire n2850_o;
  wire n2851_o;
  wire n2852_o;
  wire n2853_o;
  wire n2854_o;
  wire n2855_o;
  wire n2856_o;
  wire n2857_o;
  wire n2858_o;
  wire n2859_o;
  wire n2860_o;
  wire n2861_o;
  wire n2862_o;
  wire n2863_o;
  wire n2864_o;
  wire n2865_o;
  wire n2866_o;
  wire n2867_o;
  wire n2868_o;
  wire n2869_o;
  wire n2870_o;
  wire n2871_o;
  wire n2872_o;
  wire n2873_o;
  wire n2874_o;
  wire n2875_o;
  wire n2876_o;
  wire n2877_o;
  wire n2878_o;
  wire n2879_o;
  wire n2880_o;
  wire n2881_o;
  wire n2882_o;
  wire n2883_o;
  wire n2884_o;
  wire n2885_o;
  wire n2886_o;
  wire n2887_o;
  wire n2888_o;
  wire n2889_o;
  wire n2890_o;
  wire n2891_o;
  wire n2892_o;
  wire n2893_o;
  wire n2894_o;
  wire n2895_o;
  wire n2896_o;
  wire n2897_o;
  wire n2898_o;
  wire n2899_o;
  wire n2900_o;
  wire n2901_o;
  wire n2902_o;
  wire n2903_o;
  wire n2904_o;
  wire n2905_o;
  wire n2906_o;
  wire n2907_o;
  wire n2908_o;
  wire n2909_o;
  wire n2910_o;
  wire [7:0] n2911_o;
  wire [7:0] n2912_o;
  wire n2913_o;
  wire [6:0] n2914_o;
  wire n2915_o;
  wire [7:0] n2916_o;
  wire [7:0] n2917_o;
  wire n2918_o;
  wire [6:0] n2919_o;
  wire n2920_o;
  wire [7:0] n2921_o;
  wire [7:0] n2922_o;
  wire n2923_o;
  wire [6:0] n2924_o;
  wire n2925_o;
  wire [7:0] n2926_o;
  wire [7:0] n2927_o;
  wire n2928_o;
  wire [6:0] n2929_o;
  wire n2930_o;
  wire [7:0] n2931_o;
  wire [7:0] n2932_o;
  wire n2933_o;
  wire [6:0] n2934_o;
  wire n2935_o;
  wire [7:0] n2936_o;
  wire [7:0] n2937_o;
  wire n2938_o;
  wire [6:0] n2939_o;
  wire n2940_o;
  wire [7:0] n2941_o;
  wire [7:0] n2942_o;
  wire n2943_o;
  wire [6:0] n2944_o;
  wire n2945_o;
  wire [7:0] n2946_o;
  wire [7:0] n2947_o;
  wire n2948_o;
  wire [6:0] n2949_o;
  wire n2950_o;
  wire [7:0] n2951_o;
  wire [7:0] n2952_o;
  wire n2953_o;
  wire [6:0] n2954_o;
  wire n2955_o;
  wire [7:0] n2956_o;
  wire [7:0] n2957_o;
  wire n2958_o;
  wire [6:0] n2959_o;
  wire n2960_o;
  wire [7:0] n2961_o;
  wire [7:0] n2962_o;
  wire n2963_o;
  wire [6:0] n2964_o;
  wire n2965_o;
  wire [7:0] n2966_o;
  wire [7:0] n2967_o;
  wire n2968_o;
  wire [6:0] n2969_o;
  wire n2970_o;
  wire [7:0] n2971_o;
  wire [7:0] n2972_o;
  wire n2973_o;
  wire [6:0] n2974_o;
  wire n2975_o;
  wire [7:0] n2976_o;
  wire [7:0] n2977_o;
  wire n2978_o;
  wire [6:0] n2979_o;
  wire n2980_o;
  wire [7:0] n2981_o;
  wire [7:0] n2982_o;
  wire n2983_o;
  wire [6:0] n2984_o;
  wire n2985_o;
  wire [7:0] n2986_o;
  wire [7:0] n2987_o;
  wire n2988_o;
  wire [6:0] n2989_o;
  wire n2990_o;
  wire [7:0] n2991_o;
  wire [7:0] n2992_o;
  wire n2993_o;
  wire [6:0] n2994_o;
  wire n2995_o;
  wire [7:0] n2996_o;
  wire [7:0] n2997_o;
  wire n2998_o;
  wire [6:0] n2999_o;
  wire n3000_o;
  wire [7:0] n3001_o;
  wire [7:0] n3002_o;
  wire n3003_o;
  wire [6:0] n3004_o;
  wire n3005_o;
  wire [7:0] n3006_o;
  wire [7:0] n3007_o;
  wire n3008_o;
  wire [6:0] n3009_o;
  wire n3010_o;
  wire [7:0] n3011_o;
  wire [7:0] n3012_o;
  wire n3013_o;
  wire [6:0] n3014_o;
  wire n3015_o;
  wire [7:0] n3016_o;
  wire [7:0] n3017_o;
  wire n3018_o;
  wire [6:0] n3019_o;
  wire n3020_o;
  wire [7:0] n3021_o;
  wire [7:0] n3022_o;
  wire n3023_o;
  wire [6:0] n3024_o;
  wire n3025_o;
  wire [7:0] n3026_o;
  wire [7:0] n3027_o;
  wire n3028_o;
  wire [6:0] n3029_o;
  wire n3030_o;
  wire [7:0] n3031_o;
  wire [7:0] n3032_o;
  wire n3033_o;
  wire [6:0] n3034_o;
  wire n3035_o;
  wire [7:0] n3036_o;
  wire [7:0] n3037_o;
  wire n3038_o;
  wire [6:0] n3039_o;
  wire n3040_o;
  wire [7:0] n3041_o;
  wire [7:0] n3042_o;
  wire n3043_o;
  wire [6:0] n3044_o;
  wire n3045_o;
  wire [7:0] n3046_o;
  wire [7:0] n3047_o;
  wire n3048_o;
  wire [6:0] n3049_o;
  wire n3050_o;
  wire [7:0] n3051_o;
  wire [7:0] n3052_o;
  wire n3053_o;
  wire [6:0] n3054_o;
  wire n3055_o;
  wire [7:0] n3056_o;
  wire [7:0] n3057_o;
  wire n3058_o;
  wire [6:0] n3059_o;
  wire n3060_o;
  wire [7:0] n3061_o;
  wire [7:0] n3062_o;
  wire n3063_o;
  wire [6:0] n3064_o;
  wire n3065_o;
  wire [7:0] n3066_o;
  wire [7:0] n3067_o;
  wire n3068_o;
  wire [6:0] n3069_o;
  wire n3070_o;
  wire [7:0] n3071_o;
  wire [7:0] n3072_o;
  wire n3073_o;
  wire [6:0] n3074_o;
  wire n3075_o;
  wire [7:0] n3076_o;
  wire [7:0] n3077_o;
  wire n3078_o;
  wire [6:0] n3079_o;
  wire n3080_o;
  wire [7:0] n3081_o;
  wire [7:0] n3082_o;
  wire n3083_o;
  wire [6:0] n3084_o;
  wire n3085_o;
  wire [7:0] n3086_o;
  wire [7:0] n3087_o;
  wire n3088_o;
  wire [6:0] n3089_o;
  wire n3090_o;
  wire [7:0] n3091_o;
  wire [7:0] n3092_o;
  wire n3093_o;
  wire [6:0] n3094_o;
  wire n3095_o;
  wire [7:0] n3096_o;
  wire [7:0] n3097_o;
  wire n3098_o;
  wire [6:0] n3099_o;
  wire n3100_o;
  wire [7:0] n3101_o;
  wire [7:0] n3102_o;
  wire n3103_o;
  wire [6:0] n3104_o;
  wire n3105_o;
  wire [7:0] n3106_o;
  wire [7:0] n3107_o;
  wire n3108_o;
  wire [6:0] n3109_o;
  wire n3110_o;
  wire [7:0] n3111_o;
  wire [7:0] n3112_o;
  wire n3113_o;
  wire [6:0] n3114_o;
  wire n3115_o;
  wire [7:0] n3116_o;
  wire [7:0] n3117_o;
  wire n3118_o;
  wire [6:0] n3119_o;
  wire n3120_o;
  wire [7:0] n3121_o;
  wire [7:0] n3122_o;
  wire n3123_o;
  wire [6:0] n3124_o;
  wire n3125_o;
  wire [7:0] n3126_o;
  wire [7:0] n3127_o;
  wire n3128_o;
  wire [6:0] n3129_o;
  wire n3130_o;
  wire [7:0] n3131_o;
  wire [7:0] n3132_o;
  wire n3133_o;
  wire [6:0] n3134_o;
  wire n3135_o;
  wire [7:0] n3136_o;
  wire [7:0] n3137_o;
  wire n3138_o;
  wire [6:0] n3139_o;
  wire n3140_o;
  wire [7:0] n3141_o;
  wire [7:0] n3142_o;
  wire n3143_o;
  wire [6:0] n3144_o;
  wire n3145_o;
  wire [7:0] n3146_o;
  wire [7:0] n3147_o;
  wire n3148_o;
  wire [6:0] n3149_o;
  wire n3150_o;
  wire [7:0] n3151_o;
  wire [7:0] n3152_o;
  wire n3153_o;
  wire [6:0] n3154_o;
  wire n3155_o;
  wire [7:0] n3156_o;
  wire [7:0] n3157_o;
  wire n3158_o;
  wire [6:0] n3159_o;
  wire n3160_o;
  wire [7:0] n3161_o;
  wire [7:0] n3162_o;
  wire n3163_o;
  wire [6:0] n3164_o;
  wire n3165_o;
  wire [7:0] n3166_o;
  wire [7:0] n3167_o;
  wire n3168_o;
  wire [6:0] n3169_o;
  wire n3170_o;
  wire [7:0] n3171_o;
  wire [7:0] n3172_o;
  wire n3173_o;
  wire [6:0] n3174_o;
  wire n3175_o;
  wire [7:0] n3176_o;
  wire [7:0] n3177_o;
  wire n3178_o;
  wire [6:0] n3179_o;
  wire n3180_o;
  wire [7:0] n3181_o;
  wire [7:0] n3182_o;
  wire n3183_o;
  wire [6:0] n3184_o;
  wire n3185_o;
  wire [7:0] n3186_o;
  wire [7:0] n3187_o;
  wire n3188_o;
  wire [6:0] n3189_o;
  wire n3190_o;
  wire [7:0] n3191_o;
  wire [7:0] n3192_o;
  wire n3193_o;
  wire [6:0] n3194_o;
  wire n3195_o;
  wire [7:0] n3196_o;
  wire [7:0] n3197_o;
  wire n3198_o;
  wire [6:0] n3199_o;
  wire n3200_o;
  wire [7:0] n3201_o;
  wire [7:0] n3202_o;
  wire n3203_o;
  wire [6:0] n3204_o;
  wire n3205_o;
  wire [7:0] n3206_o;
  wire [7:0] n3207_o;
  wire n3208_o;
  wire [6:0] n3209_o;
  wire n3210_o;
  wire [7:0] n3211_o;
  wire [7:0] n3212_o;
  wire n3213_o;
  wire [6:0] n3214_o;
  wire n3215_o;
  wire [7:0] n3216_o;
  wire [7:0] n3217_o;
  wire n3218_o;
  wire [6:0] n3219_o;
  wire n3220_o;
  wire [7:0] n3221_o;
  wire [7:0] n3222_o;
  wire n3223_o;
  wire [6:0] n3224_o;
  wire n3225_o;
  wire [7:0] n3226_o;
  wire [7:0] n3227_o;
  wire n3228_o;
  wire [6:0] n3229_o;
  wire n3230_o;
  wire [7:0] n3231_o;
  wire [7:0] n3232_o;
  wire n3233_o;
  wire [6:0] n3234_o;
  wire n3235_o;
  wire [7:0] n3236_o;
  wire [7:0] n3237_o;
  wire n3238_o;
  wire [6:0] n3239_o;
  wire n3240_o;
  wire [7:0] n3241_o;
  wire [7:0] n3242_o;
  wire n3243_o;
  wire [6:0] n3244_o;
  wire n3245_o;
  wire [7:0] n3246_o;
  wire [7:0] n3247_o;
  wire n3248_o;
  wire [6:0] n3249_o;
  wire n3250_o;
  wire [7:0] n3251_o;
  wire [7:0] n3252_o;
  wire n3253_o;
  wire [6:0] n3254_o;
  wire n3255_o;
  wire [7:0] n3256_o;
  wire [7:0] n3257_o;
  wire n3258_o;
  wire [6:0] n3259_o;
  wire n3260_o;
  wire [7:0] n3261_o;
  wire [7:0] n3262_o;
  wire n3263_o;
  wire [6:0] n3264_o;
  wire n3265_o;
  wire [7:0] n3266_o;
  wire [7:0] n3267_o;
  wire n3268_o;
  wire [6:0] n3269_o;
  wire n3270_o;
  wire [7:0] n3271_o;
  wire [7:0] n3272_o;
  wire n3273_o;
  wire [6:0] n3274_o;
  wire n3275_o;
  wire [7:0] n3276_o;
  wire [7:0] n3277_o;
  wire n3278_o;
  wire [6:0] n3279_o;
  wire n3280_o;
  wire [7:0] n3281_o;
  wire [7:0] n3282_o;
  wire n3283_o;
  wire [6:0] n3284_o;
  wire n3285_o;
  wire [7:0] n3286_o;
  wire [7:0] n3287_o;
  wire n3288_o;
  wire [6:0] n3289_o;
  wire n3290_o;
  wire [7:0] n3291_o;
  wire [7:0] n3292_o;
  wire n3293_o;
  wire [6:0] n3294_o;
  wire n3295_o;
  wire [7:0] n3296_o;
  wire [7:0] n3297_o;
  wire n3298_o;
  wire [6:0] n3299_o;
  wire n3300_o;
  wire [7:0] n3301_o;
  wire [7:0] n3302_o;
  wire n3303_o;
  wire [6:0] n3304_o;
  wire n3305_o;
  wire [7:0] n3306_o;
  wire [7:0] n3307_o;
  wire n3308_o;
  wire [6:0] n3309_o;
  wire n3310_o;
  wire [7:0] n3311_o;
  wire [7:0] n3312_o;
  wire n3313_o;
  wire [6:0] n3314_o;
  wire n3315_o;
  wire [7:0] n3316_o;
  wire [7:0] n3317_o;
  wire n3318_o;
  wire [6:0] n3319_o;
  wire n3320_o;
  wire [7:0] n3321_o;
  wire [7:0] n3322_o;
  wire n3323_o;
  wire [6:0] n3324_o;
  wire n3325_o;
  wire [7:0] n3326_o;
  wire [7:0] n3327_o;
  wire n3328_o;
  wire [6:0] n3329_o;
  wire n3330_o;
  wire [7:0] n3331_o;
  wire [7:0] n3332_o;
  wire n3333_o;
  wire [6:0] n3334_o;
  wire n3335_o;
  wire [7:0] n3336_o;
  wire [7:0] n3337_o;
  wire n3338_o;
  wire [6:0] n3339_o;
  wire n3340_o;
  wire [7:0] n3341_o;
  wire [7:0] n3342_o;
  wire n3343_o;
  wire [6:0] n3344_o;
  wire n3345_o;
  wire [7:0] n3346_o;
  wire [7:0] n3347_o;
  wire n3348_o;
  wire [6:0] n3349_o;
  wire n3350_o;
  wire [7:0] n3351_o;
  wire [7:0] n3352_o;
  wire n3353_o;
  wire [6:0] n3354_o;
  wire n3355_o;
  wire [7:0] n3356_o;
  wire [7:0] n3357_o;
  wire n3358_o;
  wire [6:0] n3359_o;
  wire n3360_o;
  wire [7:0] n3361_o;
  wire [7:0] n3362_o;
  wire n3363_o;
  wire [6:0] n3364_o;
  wire n3365_o;
  wire [7:0] n3366_o;
  wire [7:0] n3367_o;
  wire n3368_o;
  wire [6:0] n3369_o;
  wire n3370_o;
  wire [7:0] n3371_o;
  wire [7:0] n3372_o;
  wire n3373_o;
  wire [6:0] n3374_o;
  wire n3375_o;
  wire [7:0] n3376_o;
  wire [7:0] n3377_o;
  wire n3378_o;
  wire [6:0] n3379_o;
  wire n3380_o;
  wire [7:0] n3381_o;
  wire [7:0] n3382_o;
  wire n3383_o;
  wire [6:0] n3384_o;
  wire n3385_o;
  wire [7:0] n3386_o;
  wire [7:0] n3387_o;
  wire n3388_o;
  wire [6:0] n3389_o;
  wire n3390_o;
  wire [7:0] n3391_o;
  wire [7:0] n3392_o;
  wire n3393_o;
  wire [6:0] n3394_o;
  wire n3395_o;
  wire [7:0] n3396_o;
  wire [7:0] n3397_o;
  wire n3398_o;
  wire [6:0] n3399_o;
  wire n3400_o;
  wire [7:0] n3401_o;
  wire [7:0] n3402_o;
  wire n3403_o;
  wire [6:0] n3404_o;
  wire n3405_o;
  wire [7:0] n3406_o;
  wire [7:0] n3407_o;
  wire n3408_o;
  wire [6:0] n3409_o;
  wire n3410_o;
  wire [7:0] n3411_o;
  wire [7:0] n3412_o;
  wire n3413_o;
  wire [6:0] n3414_o;
  wire n3415_o;
  wire [7:0] n3416_o;
  wire [7:0] n3417_o;
  wire n3418_o;
  wire [6:0] n3419_o;
  wire n3420_o;
  wire [7:0] n3421_o;
  wire [7:0] n3422_o;
  wire n3423_o;
  wire [6:0] n3424_o;
  wire n3425_o;
  wire [7:0] n3426_o;
  wire [7:0] n3427_o;
  wire n3428_o;
  wire [6:0] n3429_o;
  wire n3430_o;
  wire [7:0] n3431_o;
  wire [7:0] n3432_o;
  wire n3433_o;
  wire [6:0] n3434_o;
  wire n3435_o;
  wire [7:0] n3436_o;
  wire [7:0] n3437_o;
  wire n3438_o;
  wire [6:0] n3439_o;
  wire n3440_o;
  wire [7:0] n3441_o;
  wire [7:0] n3442_o;
  wire n3443_o;
  wire [6:0] n3444_o;
  wire n3445_o;
  wire [7:0] n3446_o;
  wire [7:0] n3447_o;
  wire n3448_o;
  wire [6:0] n3449_o;
  wire n3450_o;
  wire [7:0] n3451_o;
  wire [7:0] n3452_o;
  wire n3453_o;
  wire [6:0] n3454_o;
  wire n3455_o;
  wire [7:0] n3456_o;
  wire [7:0] n3457_o;
  wire n3458_o;
  wire [6:0] n3459_o;
  wire n3460_o;
  wire [7:0] n3461_o;
  wire [7:0] n3462_o;
  wire n3463_o;
  wire [6:0] n3464_o;
  wire n3465_o;
  wire [7:0] n3466_o;
  wire [7:0] n3467_o;
  wire n3468_o;
  wire [6:0] n3469_o;
  wire n3470_o;
  wire [7:0] n3471_o;
  wire [7:0] n3472_o;
  wire n3473_o;
  wire [6:0] n3474_o;
  wire n3475_o;
  wire [7:0] n3476_o;
  wire [7:0] n3477_o;
  wire n3478_o;
  wire [6:0] n3479_o;
  wire n3480_o;
  wire [7:0] n3481_o;
  wire [7:0] n3482_o;
  wire n3483_o;
  wire [6:0] n3484_o;
  wire n3485_o;
  wire [7:0] n3486_o;
  wire [7:0] n3487_o;
  wire n3488_o;
  wire [6:0] n3489_o;
  wire n3490_o;
  wire [7:0] n3491_o;
  wire [7:0] n3492_o;
  wire n3493_o;
  wire [6:0] n3494_o;
  wire n3495_o;
  wire [7:0] n3496_o;
  wire [7:0] n3497_o;
  wire n3498_o;
  wire [6:0] n3499_o;
  wire n3500_o;
  wire [7:0] n3501_o;
  wire [7:0] n3502_o;
  wire n3503_o;
  wire [6:0] n3504_o;
  wire n3505_o;
  wire [7:0] n3506_o;
  wire [7:0] n3507_o;
  wire n3508_o;
  wire [6:0] n3509_o;
  wire n3510_o;
  wire [7:0] n3511_o;
  wire [7:0] n3512_o;
  wire [127:0] n3513_o;
  assign O_DBUS = m_dbo;
  assign O_RDYn = n85_o;
  assign O_INTn = n86_o;
  assign O_M0 = n88_o;
  assign O_M1 = n89_o;
  assign O_ADD8 = n90_o;
  assign O_ADD4 = n91_o;
  assign O_ADD2 = n92_o;
  assign O_ADD1 = n93_o;
  assign O_ROMCLK = n94_o;
  assign O_T11 = m_t11;
  assign O_IO = n95_o;
  assign O_PRMOUT = n96_o;
  assign O_SPKR = this_sample;
  /* TMS5220.vhd:138:16  */
  always @*
    m_ic = n1807_q; // (isignal)
  initial
    m_ic = 3'b000;
  /* TMS5220.vhd:139:16  */
  always @*
    m_pc = n1809_q; // (isignal)
  initial
    m_pc = 4'b0000;
  /* TMS5220.vhd:140:16  */
  always @*
    m_t = n1811_q; // (isignal)
  initial
    m_t = 5'b00001;
  /* TMS5220.vhd:141:16  */
  always @*
    m_fifo_ptr = n1813_q; // (isignal)
  initial
    m_fifo_ptr = 8'b00000000;
  /* TMS5220.vhd:142:16  */
  always @*
    m_pitch_count = n1815_q; // (isignal)
  initial
    m_pitch_count = 9'b000000000;
  /* TMS5220.vhd:145:16  */
  always @*
    m_new_frame_energy_idx = n1817_q; // (isignal)
  initial
    m_new_frame_energy_idx = 4'b0000;
  /* TMS5220.vhd:146:16  */
  always @*
    m_new_frame_pitch_idx = n1819_q; // (isignal)
  initial
    m_new_frame_pitch_idx = 7'b0000000;
  /* TMS5220.vhd:147:16  */
  always @*
    m_new_frame_k_idx = n1821_q; // (isignal)
  initial
    m_new_frame_k_idx = 50'b00000000000000000000011110111101111001110011100111;
  /* TMS5220.vhd:149:16  */
  always @*
    tmp_new_frame_energy_idx = n1823_q; // (isignal)
  initial
    tmp_new_frame_energy_idx = 4'b0000;
  /* TMS5220.vhd:150:16  */
  always @*
    tmp_new_frame_pitch_idx = n1825_q; // (isignal)
  initial
    tmp_new_frame_pitch_idx = 7'b0000000;
  /* TMS5220.vhd:151:16  */
  always @*
    tmp_new_frame_k_idx = n1827_q; // (isignal)
  initial
    tmp_new_frame_k_idx = 50'b00000000000000000000011110111101111001110011100111;
  /* TMS5220.vhd:153:16  */
  always @*
    m_u = n1829_q; // (isignal)
  initial
    m_u = 143'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* TMS5220.vhd:154:16  */
  always @*
    m_x = n1831_q; // (isignal)
  initial
    m_x = 130'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* TMS5220.vhd:157:17  */
  always @*
    m_cyca = n1833_q; // (isignal)
  initial
    m_cyca = 1'b1;
  /* TMS5220.vhd:158:17  */
  always @*
    m_rst = n214_o; // (isignal)
  initial
    m_rst = 1'b1;
  /* TMS5220.vhd:161:17  */
  always @*
    m_clk = I_OSC; // (isignal)
  initial
    m_clk = 1'b0;
  /* TMS5220.vhd:162:17  */
  always @*
    m_ddis = n1835_q; // (isignal)
  initial
    m_ddis = 1'b0;
  /* TMS5220.vhd:163:17  */
  always @*
    m_ena = I_ENA; // (isignal)
  initial
    m_ena = 1'b0;
  /* TMS5220.vhd:164:17  */
  always @*
    m_olde = n1837_q; // (isignal)
  initial
    m_olde = 1'b0;
  /* TMS5220.vhd:165:17  */
  always @*
    m_oldp = n1839_q; // (isignal)
  initial
    m_oldp = 1'b0;
  /* TMS5220.vhd:166:17  */
  always @*
    m_rdb_clr = n1841_q; // (isignal)
  initial
    m_rdb_clr = 1'b0;
  /* TMS5220.vhd:167:17  */
  always @*
    m_rdb_cmd = n1843_q; // (isignal)
  initial
    m_rdb_cmd = 1'b0;
  /* TMS5220.vhd:168:17  */
  always @*
    m_rdb_flag = n1845_q; // (isignal)
  initial
    m_rdb_flag = 1'b0;
  /* TMS5220.vhd:169:17  */
  always @*
    m_rst_cmd = n1847_q; // (isignal)
  initial
    m_rst_cmd = 1'b0;
  /* TMS5220.vhd:170:17  */
  always @*
    m_sxt_cmd = n1849_q; // (isignal)
  initial
    m_sxt_cmd = 1'b0;
  /* TMS5220.vhd:171:17  */
  always @*
    m_rsn = I_RSn; // (isignal)
  initial
    m_rsn = 1'b0;
  /* TMS5220.vhd:172:17  */
  always @*
    m_rsn_last = n1851_q; // (isignal)
  initial
    m_rsn_last = 1'b0;
  /* TMS5220.vhd:173:17  */
  always @*
    m_spen = n1853_q; // (isignal)
  initial
    m_spen = 1'b0;
  /* TMS5220.vhd:174:17  */
  always @*
    m_t11 = n1855_q; // (isignal)
  initial
    m_t11 = 1'b0;
  /* TMS5220.vhd:175:17  */
  always @*
    m_talk = n1857_q; // (isignal)
  initial
    m_talk = 1'b0;
  /* TMS5220.vhd:176:17  */
  always @*
    m_talk_last = n1859_q; // (isignal)
  initial
    m_talk_last = 1'b0;
  /* TMS5220.vhd:177:17  */
  always @*
    m_talkd = n1861_q; // (isignal)
  initial
    m_talkd = 1'b0;
  /* TMS5220.vhd:178:17  */
  always @*
    m_talkd_last = n1863_q; // (isignal)
  initial
    m_talkd_last = 1'b0;
  /* TMS5220.vhd:179:17  */
  always @*
    m_uf = n1865_q; // (isignal)
  initial
    m_uf = 1'b0;
  /* TMS5220.vhd:180:17  */
  always @*
    m_wsn = I_WSn; // (isignal)
  initial
    m_wsn = 1'b0;
  /* TMS5220.vhd:181:17  */
  always @*
    m_wsn_last = n1867_q; // (isignal)
  initial
    m_wsn_last = 1'b0;
  /* TMS5220.vhd:182:17  */
  always @*
    m_wr_pending = n1869_q; // (isignal)
  initial
    m_wr_pending = 1'b0;
  /* TMS5220.vhd:183:17  */
  always @*
    m_buffer_empty = n107_o; // (isignal)
  initial
    m_buffer_empty = 1'b0;
  /* TMS5220.vhd:184:17  */
  always @*
    m_buffer_empty_last = n1871_q; // (isignal)
  initial
    m_buffer_empty_last = 1'b0;
  /* TMS5220.vhd:185:17  */
  always @*
    m_buffer_low = n101_o; // (isignal)
  initial
    m_buffer_low = 1'b0;
  /* TMS5220.vhd:186:17  */
  always @*
    m_buffer_low_last = n1873_q; // (isignal)
  initial
    m_buffer_low_last = 1'b0;
  /* TMS5220.vhd:187:17  */
  always @*
    m_cycb = n1875_q; // (isignal)
  initial
    m_cycb = 1'b0;
  /* TMS5220.vhd:188:17  */
  always @*
    m_inhibit = n1877_q; // (isignal)
  initial
    m_inhibit = 1'b0;
  /* TMS5220.vhd:189:17  */
  always @*
    m_io_ready = n1879_q; // (isignal)
  initial
    m_io_ready = 1'b0;
  /* TMS5220.vhd:190:17  */
  always @*
    m_irq_pin = n1881_q; // (isignal)
  initial
    m_irq_pin = 1'b0;
  /* TMS5220.vhd:191:17  */
  always @*
    m_irq_pin_clr = n1883_q; // (isignal)
  initial
    m_irq_pin_clr = 1'b0;
  /* TMS5220.vhd:192:17  */
  always @*
    m_new_frame_voiced = n1885_q; // (isignal)
  initial
    m_new_frame_voiced = 1'b0;
  /* TMS5220.vhd:193:17  */
  always @*
    m_new_frame_unvoiced = n1887_q; // (isignal)
  initial
    m_new_frame_unvoiced = 1'b0;
  /* TMS5220.vhd:194:17  */
  always @*
    m_new_frame_repeat = n1889_q; // (isignal)
  initial
    m_new_frame_repeat = 1'b0;
  /* TMS5220.vhd:195:17  */
  always @*
    m_new_frame_zero = n1891_q; // (isignal)
  initial
    m_new_frame_zero = 1'b0;
  /* TMS5220.vhd:196:17  */
  always @*
    m_new_frame_stop = n1893_q; // (isignal)
  initial
    m_new_frame_stop = 1'b0;
  /* TMS5220.vhd:197:17  */
  always @*
    m_pitch_zero = n1895_q; // (isignal)
  initial
    m_pitch_zero = 1'b0;
  /* TMS5220.vhd:198:17  */
  always @*
    m_zpar = n1897_q; // (isignal)
  initial
    m_zpar = 1'b0;
  /* TMS5220.vhd:199:17  */
  always @*
    m_uv_zpar = n1899_q; // (isignal)
  initial
    m_uv_zpar = 1'b0;
  /* TMS5220.vhd:202:17  */
  always @*
    phictr = n1901_q; // (isignal)
  initial
    phictr = 2'b00;
  /* TMS5220.vhd:205:17  */
  always @*
    m_phi = n1902_o; // (isignal)
  initial
    m_phi = 4'b0000;
  /* TMS5220.vhd:208:17  */
  always @*
    m_wr_reg = n1904_q; // (isignal)
  initial
    m_wr_reg = 8'b00000000;
  /* TMS5220.vhd:209:17  */
  always @*
    m_dbo = n1906_q; // (isignal)
  initial
    m_dbo = 8'b00000000;
  /* TMS5220.vhd:210:17  */
  always @*
    m_dbi = I_DBUS; // (isignal)
  initial
    m_dbi = 8'b00000000;
  /* TMS5220.vhd:213:17  */
  always @*
    m_speech = this_sample; // (isignal)
  initial
    m_speech = 14'b00000000000000;
  /* TMS5220.vhd:216:17  */
  always @*
    m_shift = n1908_q; // (isignal)
  initial
    m_shift = 14'b00000000000000;
  /* TMS5220.vhd:219:17  */
  always @*
    m_rng = n1910_q; // (isignal)
  initial
    m_rng = 13'b1111111111111;
  /* TMS5220.vhd:222:17  */
  always @*
    m_excitation_data = n1912_q; // (isignal)
  initial
    m_excitation_data = 14'b00000000000000;
  /* TMS5220.vhd:223:17  */
  always @*
    m_previous_energy = n1914_q; // (isignal)
  initial
    m_previous_energy = 14'b00000000000000;
  /* TMS5220.vhd:224:17  */
  always @*
    m_current_energy = n1916_q; // (isignal)
  initial
    m_current_energy = 14'b00000000000000;
  /* TMS5220.vhd:225:17  */
  always @*
    m_current_pitch = n1918_q; // (isignal)
  initial
    m_current_pitch = 14'b00000000000000;
  /* TMS5220.vhd:226:17  */
  always @*
    this_sample = n1920_q; // (isignal)
  initial
    this_sample = 14'b00000000000000;
  /* TMS5220.vhd:229:17  */
  always @*
    m_current_k = n1922_q; // (isignal)
  initial
    m_current_k = 100'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* TMS5220.vhd:232:17  */
  always @*
    m_fifo = n1924_q; // (isignal)
  initial
    m_fifo = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* TMS5220.vhd:244:41  */
  assign n83_o = ~m_ddis;
  /* TMS5220.vhd:244:37  */
  assign n84_o = m_io_ready | n83_o;
  /* TMS5220.vhd:244:21  */
  assign n85_o = ~n84_o;
  /* TMS5220.vhd:245:21  */
  assign n86_o = ~m_irq_pin;
  /* TMS5220.vhd:257:26  */
  assign n94_o = m_phi[1];
  /* TMS5220.vhd:259:28  */
  assign n95_o = m_shift[0];
  /* TMS5220.vhd:263:47  */
  assign n98_o = {24'b0, m_fifo_ptr};  //  uext
  /* TMS5220.vhd:263:47  */
  assign n100_o = $signed(n98_o) > $signed(32'b00000000000000000000000001000000);
  /* TMS5220.vhd:263:31  */
  assign n101_o = n100_o ? 1'b1 : 1'b0;
  /* TMS5220.vhd:264:47  */
  assign n104_o = {24'b0, m_fifo_ptr};  //  uext
  /* TMS5220.vhd:264:47  */
  assign n106_o = n104_o == 32'b00000000000000000000000010000000;
  /* TMS5220.vhd:264:31  */
  assign n107_o = n106_o ? 1'b1 : 1'b0;
  /* TMS5220.vhd:271:50  */
  assign n112_o = phictr + 2'b01;
  /* TMS5220.vhd:272:44  */
  assign n114_o = phictr == 2'b11;
  /* TMS5220.vhd:274:49  */
  assign n115_o = {27'b0, m_t};  //  uext
  /* TMS5220.vhd:274:49  */
  assign n117_o = n115_o == 32'b00000000000000000000000000010100;
  /* TMS5220.vhd:277:60  */
  assign n118_o = {27'b0, m_t};  //  uext
  /* TMS5220.vhd:277:60  */
  assign n120_o = n118_o + 32'b00000000000000000000000000000001;
  /* TMS5220.vhd:277:56  */
  assign n121_o = n120_o[4:0];  // trunc
  /* TMS5220.vhd:274:41  */
  assign n123_o = n117_o ? 5'b00001 : n121_o;
  /* TMS5220.vhd:281:49  */
  assign n124_o = {27'b0, m_t};  //  uext
  /* TMS5220.vhd:281:49  */
  assign n126_o = n124_o == 32'b00000000000000000000000000010000;
  /* TMS5220.vhd:281:65  */
  assign n127_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:281:65  */
  assign n129_o = n127_o != 32'b00000000000000000000000000001100;
  /* TMS5220.vhd:281:55  */
  assign n130_o = n129_o & n126_o;
  /* TMS5220.vhd:282:59  */
  assign n131_o = ~m_cyca;
  /* TMS5220.vhd:287:68  */
  assign n134_o = {27'b0, m_t};  //  uext
  /* TMS5220.vhd:287:68  */
  assign n136_o = n134_o == 32'b00000000000000000000000000010000;
  /* TMS5220.vhd:287:59  */
  assign n137_o = n136_o & m_cyca;
  /* TMS5220.vhd:287:84  */
  assign n138_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:287:84  */
  assign n140_o = n138_o == 32'b00000000000000000000000000001100;
  /* TMS5220.vhd:287:74  */
  assign n141_o = n140_o & n137_o;
  /* TMS5220.vhd:290:58  */
  assign n142_o = {29'b0, m_ic};  //  uext
  /* TMS5220.vhd:290:58  */
  assign n144_o = n142_o == 32'b00000000000000000000000000000111;
  /* TMS5220.vhd:293:71  */
  assign n145_o = {29'b0, m_ic};  //  uext
  /* TMS5220.vhd:293:71  */
  assign n147_o = n145_o + 32'b00000000000000000000000000000001;
  /* TMS5220.vhd:293:65  */
  assign n148_o = n147_o[2:0];  // trunc
  /* TMS5220.vhd:290:49  */
  assign n150_o = n144_o ? 3'b000 : n148_o;
  /* TMS5220.vhd:295:71  */
  assign n151_o = {27'b0, m_t};  //  uext
  /* TMS5220.vhd:295:71  */
  assign n153_o = n151_o == 32'b00000000000000000000000000010000;
  /* TMS5220.vhd:295:62  */
  assign n154_o = n153_o & m_cycb;
  /* TMS5220.vhd:296:62  */
  assign n155_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:296:62  */
  assign n157_o = n155_o + 32'b00000000000000000000000000000001;
  /* TMS5220.vhd:296:57  */
  assign n158_o = n157_o[3:0];  // trunc
  /* TMS5220.vhd:295:41  */
  assign n159_o = n154_o ? n158_o : m_pc;
  /* TMS5220.vhd:287:41  */
  assign n162_o = n141_o ? 4'b0000 : n159_o;
  /* TMS5220.vhd:272:33  */
  assign n163_o = n141_o & n114_o;
  /* TMS5220.vhd:272:33  */
  assign n166_o = n130_o & n114_o;
  /* TMS5220.vhd:272:33  */
  assign n167_o = n130_o & n114_o;
  /* TMS5220.vhd:270:25  */
  assign n168_o = n163_o & m_ena;
  /* TMS5220.vhd:270:25  */
  assign n169_o = n114_o & m_ena;
  /* TMS5220.vhd:270:25  */
  assign n170_o = n114_o & m_ena;
  /* TMS5220.vhd:270:25  */
  assign n171_o = n166_o & m_ena;
  /* TMS5220.vhd:270:25  */
  assign n172_o = n167_o & m_ena;
  /* TMS5220.vhd:304:32  */
  assign n181_o = phictr[1];
  /* TMS5220.vhd:305:32  */
  assign n182_o = phictr[1];
  /* TMS5220.vhd:305:22  */
  assign n183_o = ~n182_o;
  /* TMS5220.vhd:306:32  */
  assign n184_o = phictr[1];
  /* TMS5220.vhd:306:46  */
  assign n185_o = phictr[0];
  /* TMS5220.vhd:306:37  */
  assign n186_o = n184_o | n185_o;
  /* TMS5220.vhd:307:32  */
  assign n187_o = phictr[1];
  /* TMS5220.vhd:307:22  */
  assign n188_o = ~n187_o;
  /* TMS5220.vhd:307:46  */
  assign n189_o = phictr[0];
  /* TMS5220.vhd:307:37  */
  assign n190_o = n188_o | n189_o;
  /* TMS5220.vhd:320:26  */
  assign n194_o = m_phi[2];
  /* TMS5220.vhd:320:30  */
  assign n195_o = ~n194_o;
  /* TMS5220.vhd:322:33  */
  assign n196_o = {27'b0, m_t};  //  uext
  /* TMS5220.vhd:322:33  */
  assign n198_o = n196_o == 32'b00000000000000000000000000001011;
  /* TMS5220.vhd:327:57  */
  assign n199_o = m_shift[13:1];
  /* TMS5220.vhd:327:48  */
  assign n201_o = {1'b0, n199_o};
  /* TMS5220.vhd:322:25  */
  assign n204_o = n198_o ? 1'b1 : 1'b0;
  /* TMS5220.vhd:322:25  */
  assign n205_o = n198_o ? m_speech : n201_o;
  /* TMS5220.vhd:333:35  */
  assign n211_o = ~m_wsn;
  /* TMS5220.vhd:333:51  */
  assign n212_o = ~m_rsn;
  /* TMS5220.vhd:333:46  */
  assign n213_o = n211_o & n212_o;
  /* TMS5220.vhd:333:30  */
  assign n214_o = m_rst_cmd | n213_o;
  /* TMS5220.vhd:340:40  */
  assign n217_o = {24'b0, m_fifo_ptr};  //  uext
  /* TMS5220.vhd:340:40  */
  assign n219_o = $signed(n217_o) < $signed(32'b00000000000000000000000000001000);
  /* TMS5220.vhd:340:25  */
  assign n222_o = n219_o ? 1'b0 : 1'b1;
  /* TMS5220.vhd:353:46  */
  assign n228_o = m_rdb_clr | m_rst;
  /* TMS5220.vhd:355:25  */
  assign n230_o = m_rdb_cmd ? 1'b1 : m_rdb_flag;
  /* TMS5220.vhd:353:25  */
  assign n232_o = n228_o ? 1'b0 : n230_o;
  /* TMS5220.vhd:370:79  */
  assign n238_o = ~m_talk;
  /* TMS5220.vhd:370:60  */
  assign n239_o = n238_o & m_talk_last;
  /* TMS5220.vhd:371:54  */
  assign n240_o = ~m_buffer_low_last;
  /* TMS5220.vhd:371:60  */
  assign n241_o = m_buffer_low & n240_o;
  /* TMS5220.vhd:370:86  */
  assign n242_o = n239_o | n241_o;
  /* TMS5220.vhd:372:54  */
  assign n243_o = ~m_buffer_empty_last;
  /* TMS5220.vhd:372:60  */
  assign n244_o = m_buffer_empty & n243_o;
  /* TMS5220.vhd:371:86  */
  assign n245_o = n242_o | n244_o;
  /* TMS5220.vhd:375:53  */
  assign n246_o = m_irq_pin_clr | m_rst;
  /* TMS5220.vhd:375:25  */
  assign n248_o = n246_o ? 1'b0 : m_irq_pin;
  /* TMS5220.vhd:369:25  */
  assign n250_o = n245_o ? 1'b1 : n248_o;
  /* TMS5220.vhd:392:39  */
  assign n263_o = phictr == 2'b11;
  /* TMS5220.vhd:392:47  */
  assign n264_o = m_talkd & n263_o;
  /* TMS5220.vhd:393:47  */
  assign n265_o = m_rng[11:0];
  /* TMS5220.vhd:393:69  */
  assign n266_o = m_rng[12];
  /* TMS5220.vhd:393:83  */
  assign n267_o = m_rng[3];
  /* TMS5220.vhd:393:74  */
  assign n268_o = n266_o ^ n267_o;
  /* TMS5220.vhd:393:96  */
  assign n269_o = m_rng[2];
  /* TMS5220.vhd:393:87  */
  assign n270_o = n268_o ^ n269_o;
  /* TMS5220.vhd:393:109  */
  assign n271_o = m_rng[0];
  /* TMS5220.vhd:393:100  */
  assign n272_o = n270_o ^ n271_o;
  /* TMS5220.vhd:393:61  */
  assign n273_o = {n265_o, n272_o};
  /* TMS5220.vhd:392:25  */
  assign n274_o = n264_o ? n273_o : m_rng;
  /* TMS5220.vhd:386:25  */
  assign n276_o = m_rst ? 13'b1111111111111 : n274_o;
  /* TMS5220.vhd:404:64  */
  assign n282_o = {29'b0, m_ic};  //  uext
  /* TMS5220.vhd:404:64  */
  assign n284_o = n282_o == 32'b00000000000000000000000000000111;
  /* TMS5220.vhd:404:54  */
  assign n285_o = n284_o & m_cyca;
  /* TMS5220.vhd:404:79  */
  assign n286_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:404:79  */
  assign n288_o = n286_o == 32'b00000000000000000000000000001100;
  /* TMS5220.vhd:404:69  */
  assign n289_o = n288_o & n285_o;
  /* TMS5220.vhd:404:94  */
  assign n290_o = {27'b0, m_t};  //  uext
  /* TMS5220.vhd:404:94  */
  assign n292_o = n290_o == 32'b00000000000000000000000000010100;
  /* TMS5220.vhd:404:85  */
  assign n293_o = n292_o & n289_o;
  /* TMS5220.vhd:404:110  */
  assign n294_o = m_phi[2];
  /* TMS5220.vhd:404:114  */
  assign n295_o = ~n294_o;
  /* TMS5220.vhd:404:100  */
  assign n296_o = n295_o & n293_o;
  /* TMS5220.vhd:404:121  */
  assign n297_o = m_inhibit & n296_o;
  /* TMS5220.vhd:406:64  */
  assign n298_o = {29'b0, m_ic};  //  uext
  /* TMS5220.vhd:406:64  */
  assign n300_o = n298_o == 32'b00000000000000000000000000000000;
  /* TMS5220.vhd:406:54  */
  assign n301_o = n300_o & m_cycb;
  /* TMS5220.vhd:406:79  */
  assign n302_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:406:79  */
  assign n304_o = n302_o == 32'b00000000000000000000000000000000;
  /* TMS5220.vhd:406:69  */
  assign n305_o = n304_o & n301_o;
  /* TMS5220.vhd:406:94  */
  assign n306_o = {27'b0, m_t};  //  uext
  /* TMS5220.vhd:406:94  */
  assign n308_o = n306_o == 32'b00000000000000000000000000010100;
  /* TMS5220.vhd:406:85  */
  assign n309_o = n308_o & n305_o;
  /* TMS5220.vhd:406:110  */
  assign n310_o = m_phi[2];
  /* TMS5220.vhd:406:114  */
  assign n311_o = ~n310_o;
  /* TMS5220.vhd:406:100  */
  assign n312_o = n311_o & n309_o;
  /* TMS5220.vhd:406:33  */
  assign n314_o = n312_o ? 1'b0 : m_pitch_zero;
  /* TMS5220.vhd:404:33  */
  assign n316_o = n297_o ? 1'b1 : n314_o;
  /* TMS5220.vhd:411:44  */
  assign n318_o = phictr == 2'b11;
  /* TMS5220.vhd:411:61  */
  assign n319_o = {27'b0, m_t};  //  uext
  /* TMS5220.vhd:411:61  */
  assign n321_o = n319_o == 32'b00000000000000000000000000010000;
  /* TMS5220.vhd:411:52  */
  assign n322_o = n321_o & n318_o;
  /* TMS5220.vhd:412:58  */
  assign n323_o = {23'b0, m_pitch_count};  //  uext
  /* TMS5220.vhd:412:58  */
  assign n325_o = n323_o + 32'b00000000000000000000000000000001;
  /* TMS5220.vhd:412:61  */
  assign n326_o = {{18{m_current_pitch[13]}}, m_current_pitch}; // sext
  /* TMS5220.vhd:412:61  */
  assign n327_o = $signed(n325_o) < $signed(n326_o);
  /* TMS5220.vhd:412:98  */
  assign n328_o = ~m_pitch_zero;
  /* TMS5220.vhd:412:80  */
  assign n329_o = n328_o & n327_o;
  /* TMS5220.vhd:413:80  */
  assign n330_o = {23'b0, m_pitch_count};  //  uext
  /* TMS5220.vhd:413:80  */
  assign n332_o = n330_o + 32'b00000000000000000000000000000001;
  /* TMS5220.vhd:413:66  */
  assign n333_o = n332_o[8:0];  // trunc
  /* TMS5220.vhd:412:41  */
  assign n335_o = n329_o ? n333_o : 9'b000000000;
  /* TMS5220.vhd:403:25  */
  assign n337_o = n322_o & m_talkd;
  /* TMS5220.vhd:402:17  */
  assign n339_o = n337_o & m_ena;
  /* TMS5220.vhd:402:17  */
  assign n340_o = m_talkd & m_ena;
  /* TMS5220.vhd:430:59  */
  assign n346_o = ~m_rsn;
  /* TMS5220.vhd:430:48  */
  assign n347_o = n346_o & m_rsn_last;
  /* TMS5220.vhd:430:66  */
  assign n348_o = m_wsn & n347_o;
  /* TMS5220.vhd:437:67  */
  assign n349_o = m_talkd | m_spen;
  /* TMS5220.vhd:437:78  */
  assign n350_o = {n349_o, m_buffer_low};
  /* TMS5220.vhd:437:93  */
  assign n351_o = {n350_o, m_buffer_empty};
  /* TMS5220.vhd:437:110  */
  assign n353_o = {n351_o, 5'b00000};
  /* TMS5220.vhd:431:33  */
  assign n356_o = m_rdb_flag ? 1'b1 : 1'b0;
  /* TMS5220.vhd:431:33  */
  assign n359_o = m_rdb_flag ? 1'b0 : 1'b1;
  /* TMS5220.vhd:431:33  */
  assign n361_o = m_rdb_flag ? 8'b00000000 : n353_o;
  /* TMS5220.vhd:430:25  */
  assign n364_o = n348_o ? n359_o : 1'b0;
  /* TMS5220.vhd:426:17  */
  assign n367_o = n348_o & m_ena;
  /* TMS5220.vhd:426:17  */
  assign n370_o = n348_o & m_ena;
  /* TMS5220.vhd:449:33  */
  assign n378_o = {27'b0, m_t};  //  uext
  /* TMS5220.vhd:449:33  */
  assign n380_o = n378_o == 32'b00000000000000000000000000010001;
  /* TMS5220.vhd:449:49  */
  assign n381_o = m_phi[2];
  /* TMS5220.vhd:449:53  */
  assign n382_o = ~n381_o;
  /* TMS5220.vhd:449:39  */
  assign n383_o = n382_o & n380_o;
  /* TMS5220.vhd:451:50  */
  assign n384_o = m_rng[0];
  /* TMS5220.vhd:451:41  */
  assign n387_o = n384_o ? 14'b11111111000000 : 14'b00000001000000;
  /* TMS5220.vhd:457:59  */
  assign n388_o = {23'b0, m_pitch_count};  //  uext
  /* TMS5220.vhd:457:59  */
  assign n390_o = $signed(n388_o) > $signed(32'b00000000000000000000000000110011);
  /* TMS5220.vhd:460:81  */
  assign n391_o = m_pitch_count[5:0];  // trunc
  /* TMS5220.vhd:460:81  */
  assign n393_o = 6'b110011 - n391_o;
  /* TMS5220.vhd:460:70  */
  assign n397_o = {7'b0, n1926_data};  //  uext
  /* TMS5220.vhd:457:41  */
  assign n399_o = n390_o ? 14'b00000000000000 : n397_o;
  /* TMS5220.vhd:450:33  */
  assign n400_o = m_oldp ? n387_o : n399_o;
  /* TMS5220.vhd:447:17  */
  assign n402_o = n383_o & m_ena;
  /* TMS5220.vhd:472:42  */
  assign n407_o = m_rst | m_uf;
  /* TMS5220.vhd:474:57  */
  assign n408_o = m_cyca & m_new_frame_stop;
  /* TMS5220.vhd:474:86  */
  assign n409_o = {29'b0, m_ic};  //  uext
  /* TMS5220.vhd:474:86  */
  assign n411_o = n409_o == 32'b00000000000000000000000000000000;
  /* TMS5220.vhd:474:76  */
  assign n412_o = n411_o & n408_o;
  /* TMS5220.vhd:474:101  */
  assign n413_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:474:101  */
  assign n415_o = n413_o == 32'b00000000000000000000000000001100;
  /* TMS5220.vhd:474:91  */
  assign n416_o = n415_o & n412_o;
  /* TMS5220.vhd:474:116  */
  assign n417_o = {27'b0, m_t};  //  uext
  /* TMS5220.vhd:474:116  */
  assign n419_o = n417_o == 32'b00000000000000000000000000010011;
  /* TMS5220.vhd:474:107  */
  assign n420_o = n419_o & n416_o;
  /* TMS5220.vhd:474:132  */
  assign n421_o = m_phi[2];
  /* TMS5220.vhd:474:136  */
  assign n422_o = ~n421_o;
  /* TMS5220.vhd:474:122  */
  assign n423_o = n422_o & n420_o;
  /* TMS5220.vhd:477:75  */
  assign n424_o = ~m_buffer_low;
  /* TMS5220.vhd:477:57  */
  assign n425_o = n424_o & m_buffer_low_last;
  /* TMS5220.vhd:477:94  */
  assign n426_o = ~m_spen;
  /* TMS5220.vhd:477:82  */
  assign n427_o = n426_o & n425_o;
  /* TMS5220.vhd:477:25  */
  assign n429_o = n427_o ? 1'b1 : m_spen;
  /* TMS5220.vhd:474:25  */
  assign n431_o = n423_o ? 1'b0 : n429_o;
  /* TMS5220.vhd:472:25  */
  assign n433_o = n407_o ? 1'b0 : n431_o;
  /* TMS5220.vhd:489:42  */
  assign n439_o = m_rst | m_sxt_cmd;
  /* TMS5220.vhd:489:89  */
  assign n440_o = m_ddis & m_wr_pending;
  /* TMS5220.vhd:489:120  */
  assign n441_o = ~m_spen;
  /* TMS5220.vhd:489:108  */
  assign n442_o = n441_o & n440_o;
  /* TMS5220.vhd:489:127  */
  assign n443_o = m_buffer_low_last & n442_o;
  /* TMS5220.vhd:489:175  */
  assign n444_o = ~m_buffer_low;
  /* TMS5220.vhd:489:157  */
  assign n445_o = n444_o & n443_o;
  /* TMS5220.vhd:489:63  */
  assign n446_o = n439_o | n445_o;
  /* TMS5220.vhd:492:47  */
  assign n447_o = m_cyca & m_talkd;
  /* TMS5220.vhd:492:76  */
  assign n448_o = {29'b0, m_ic};  //  uext
  /* TMS5220.vhd:492:76  */
  assign n450_o = n448_o == 32'b00000000000000000000000000000111;
  /* TMS5220.vhd:492:66  */
  assign n451_o = n450_o & n447_o;
  /* TMS5220.vhd:492:91  */
  assign n452_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:492:91  */
  assign n454_o = n452_o == 32'b00000000000000000000000000001100;
  /* TMS5220.vhd:492:81  */
  assign n455_o = n454_o & n451_o;
  /* TMS5220.vhd:492:106  */
  assign n456_o = {27'b0, m_t};  //  uext
  /* TMS5220.vhd:492:106  */
  assign n458_o = n456_o == 32'b00000000000000000000000000010100;
  /* TMS5220.vhd:492:97  */
  assign n459_o = n458_o & n455_o;
  /* TMS5220.vhd:492:122  */
  assign n460_o = m_phi[3];
  /* TMS5220.vhd:492:126  */
  assign n461_o = ~n460_o;
  /* TMS5220.vhd:492:112  */
  assign n462_o = n461_o & n459_o;
  /* TMS5220.vhd:493:60  */
  assign n463_o = {28'b0, m_new_frame_energy_idx};  //  uext
  /* TMS5220.vhd:493:60  */
  assign n465_o = n463_o == 32'b00000000000000000000000000000000;
  /* TMS5220.vhd:493:33  */
  assign n468_o = n465_o ? 1'b1 : 1'b0;
  /* TMS5220.vhd:499:59  */
  assign n469_o = {25'b0, m_new_frame_pitch_idx};  //  uext
  /* TMS5220.vhd:499:59  */
  assign n471_o = n469_o == 32'b00000000000000000000000000000000;
  /* TMS5220.vhd:499:33  */
  assign n474_o = n471_o ? 1'b1 : 1'b0;
  /* TMS5220.vhd:492:25  */
  assign n475_o = n462_o ? n468_o : m_olde;
  /* TMS5220.vhd:492:25  */
  assign n476_o = n462_o ? n474_o : m_oldp;
  /* TMS5220.vhd:489:25  */
  assign n478_o = n446_o ? 1'b1 : n475_o;
  /* TMS5220.vhd:489:25  */
  assign n480_o = n446_o ? 1'b1 : n476_o;
  /* TMS5220.vhd:517:56  */
  assign n488_o = {29'b0, m_ic};  //  uext
  /* TMS5220.vhd:517:56  */
  assign n490_o = n488_o == 32'b00000000000000000000000000000111;
  /* TMS5220.vhd:517:46  */
  assign n491_o = n490_o & m_cyca;
  /* TMS5220.vhd:517:71  */
  assign n492_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:517:71  */
  assign n494_o = n492_o == 32'b00000000000000000000000000001100;
  /* TMS5220.vhd:517:61  */
  assign n495_o = n494_o & n491_o;
  /* TMS5220.vhd:517:86  */
  assign n496_o = {27'b0, m_t};  //  uext
  /* TMS5220.vhd:517:86  */
  assign n498_o = n496_o == 32'b00000000000000000000000000010000;
  /* TMS5220.vhd:517:77  */
  assign n499_o = n498_o & n495_o;
  /* TMS5220.vhd:517:102  */
  assign n500_o = m_phi[2];
  /* TMS5220.vhd:517:106  */
  assign n501_o = ~n500_o;
  /* TMS5220.vhd:517:92  */
  assign n502_o = n501_o & n499_o;
  /* TMS5220.vhd:520:44  */
  assign n503_o = ~m_talk;
  /* TMS5220.vhd:520:51  */
  assign n504_o = m_spen & n503_o;
  /* TMS5220.vhd:520:33  */
  assign n506_o = n504_o ? 1'b1 : m_talk;
  /* TMS5220.vhd:525:37  */
  assign n507_o = {29'b0, m_ic};  //  uext
  /* TMS5220.vhd:525:37  */
  assign n509_o = n507_o == 32'b00000000000000000000000000000000;
  /* TMS5220.vhd:525:52  */
  assign n510_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:525:52  */
  assign n512_o = n510_o == 32'b00000000000000000000000000001100;
  /* TMS5220.vhd:525:42  */
  assign n513_o = n512_o & n509_o;
  /* TMS5220.vhd:525:70  */
  assign n514_o = ~m_spen;
  /* TMS5220.vhd:525:58  */
  assign n515_o = n514_o & n513_o;
  /* TMS5220.vhd:525:25  */
  assign n517_o = n515_o ? 1'b0 : m_talk;
  /* TMS5220.vhd:517:25  */
  assign n518_o = n502_o ? n506_o : n517_o;
  /* TMS5220.vhd:517:25  */
  assign n519_o = n502_o ? m_talk : m_talkd;
  /* TMS5220.vhd:514:25  */
  assign n521_o = m_rst ? 1'b0 : n518_o;
  /* TMS5220.vhd:514:25  */
  assign n523_o = m_rst ? 1'b0 : n519_o;
  /* TMS5220.vhd:539:55  */
  assign n531_o = {27'b0, m_t};  //  uext
  /* TMS5220.vhd:539:55  */
  assign n533_o = n531_o == 32'b00000000000000000000000000010100;
  /* TMS5220.vhd:539:46  */
  assign n534_o = n533_o & m_cycb;
  /* TMS5220.vhd:539:71  */
  assign n535_o = m_phi[2];
  /* TMS5220.vhd:539:75  */
  assign n536_o = ~n535_o;
  /* TMS5220.vhd:539:61  */
  assign n537_o = n536_o & n534_o;
  /* TMS5220.vhd:539:82  */
  assign n538_o = m_talkd & n537_o;
  /* TMS5220.vhd:545:66  */
  assign n539_o = ~m_inhibit;
  /* TMS5220.vhd:545:82  */
  assign n540_o = {29'b0, m_ic};  //  uext
  /* TMS5220.vhd:545:82  */
  assign n542_o = n540_o == 32'b00000000000000000000000000000000;
  /* TMS5220.vhd:545:73  */
  assign n543_o = n539_o | n542_o;
  /* TMS5220.vhd:546:94  */
  assign n544_o = {{18{m_current_energy[13]}}, m_current_energy}; // sext
  /* TMS5220.vhd:547:102  */
  assign n546_o = 4'b1111 - m_new_frame_energy_idx;
  /* TMS5220.vhd:547:126  */
  assign n550_o = {25'b0, n1928_data};  //  uext
  /* TMS5220.vhd:547:126  */
  assign n551_o = {{18{m_current_energy[13]}}, m_current_energy}; // sext
  /* TMS5220.vhd:547:126  */
  assign n552_o = n550_o - n551_o;
  /* TMS5220.vhd:547:80  */
  assign n553_o = n552_o[11:0];  // trunc
  /* TMS5220.vhd:547:163  */
  assign n555_o = 3'b111 - m_ic;
  /* TMS5220.vhd:547:150  */
  assign n559_o = {29'b0, n1950_o};  //  uext
  /* TMS5220.vhd:547:68  */
  assign n560_o = $signed(n553_o) >> n559_o;
  /* TMS5220.vhd:547:57  */
  assign n561_o = {{20{n560_o[11]}}, n560_o}; // sext
  /* TMS5220.vhd:546:94  */
  assign n562_o = n544_o + n561_o;
  /* TMS5220.vhd:546:77  */
  assign n563_o = n562_o[13:0];  // trunc
  /* TMS5220.vhd:545:49  */
  assign n564_o = n543_o ? n563_o : m_current_energy;
  /* TMS5220.vhd:543:49  */
  assign n566_o = m_zpar ? 14'b00000000000000 : n564_o;
  /* TMS5220.vhd:542:41  */
  assign n568_o = m_pc == 4'b0000;
  /* TMS5220.vhd:552:66  */
  assign n569_o = ~m_inhibit;
  /* TMS5220.vhd:552:82  */
  assign n570_o = {29'b0, m_ic};  //  uext
  /* TMS5220.vhd:552:82  */
  assign n572_o = n570_o == 32'b00000000000000000000000000000000;
  /* TMS5220.vhd:552:73  */
  assign n573_o = n569_o | n572_o;
  /* TMS5220.vhd:553:92  */
  assign n574_o = {{18{m_current_pitch[13]}}, m_current_pitch}; // sext
  /* TMS5220.vhd:554:101  */
  assign n575_o = m_new_frame_pitch_idx[5:0];  // trunc
  /* TMS5220.vhd:554:101  */
  assign n577_o = 6'b111111 - n575_o;
  /* TMS5220.vhd:554:124  */
  assign n581_o = {24'b0, n1930_data};  //  uext
  /* TMS5220.vhd:554:124  */
  assign n582_o = {{18{m_current_pitch[13]}}, m_current_pitch}; // sext
  /* TMS5220.vhd:554:124  */
  assign n583_o = n581_o - n582_o;
  /* TMS5220.vhd:554:80  */
  assign n584_o = n583_o[11:0];  // trunc
  /* TMS5220.vhd:554:161  */
  assign n586_o = 3'b111 - m_ic;
  /* TMS5220.vhd:554:148  */
  assign n590_o = {29'b0, n1964_o};  //  uext
  /* TMS5220.vhd:554:68  */
  assign n591_o = $signed(n584_o) >> n590_o;
  /* TMS5220.vhd:554:57  */
  assign n592_o = {{20{n591_o[11]}}, n591_o}; // sext
  /* TMS5220.vhd:553:92  */
  assign n593_o = n574_o + n592_o;
  /* TMS5220.vhd:553:76  */
  assign n594_o = n593_o[13:0];  // trunc
  /* TMS5220.vhd:552:49  */
  assign n595_o = n573_o ? n594_o : m_current_pitch;
  /* TMS5220.vhd:550:49  */
  assign n597_o = m_zpar ? 14'b00000000000000 : n595_o;
  /* TMS5220.vhd:549:41  */
  assign n599_o = m_pc == 4'b0001;
  /* TMS5220.vhd:557:63  */
  assign n600_o = ~m_inhibit;
  /* TMS5220.vhd:557:79  */
  assign n601_o = {29'b0, m_ic};  //  uext
  /* TMS5220.vhd:557:79  */
  assign n603_o = n601_o == 32'b00000000000000000000000000000000;
  /* TMS5220.vhd:557:70  */
  assign n604_o = n600_o | n603_o;
  /* TMS5220.vhd:558:73  */
  assign n605_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:558:73  */
  assign n607_o = n605_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:558:73  */
  assign n608_o = n607_o[3:0];  // trunc
  /* TMS5220.vhd:558:73  */
  assign n610_o = 4'b1001 - n608_o;
  /* TMS5220.vhd:558:96  */
  assign n612_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:558:96  */
  assign n614_o = n612_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:558:96  */
  assign n615_o = n614_o[3:0];  // trunc
  /* TMS5220.vhd:558:96  */
  assign n617_o = 4'b1001 - n615_o;
  /* TMS5220.vhd:558:100  */
  assign n620_o = {{22{n1984_o[9]}}, n1984_o}; // sext
  /* TMS5220.vhd:559:130  */
  assign n621_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:559:130  */
  assign n623_o = n621_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:559:130  */
  assign n624_o = n623_o[3:0];  // trunc
  /* TMS5220.vhd:559:130  */
  assign n626_o = 4'b1001 - n624_o;
  /* TMS5220.vhd:559:125  */
  assign n630_o = 5'b11111 - n2004_o;
  /* TMS5220.vhd:559:103  */
  assign n632_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:559:103  */
  assign n634_o = n632_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:559:103  */
  assign n635_o = n634_o[3:0];  // trunc
  /* TMS5220.vhd:559:103  */
  assign n637_o = 4'b1001 - n635_o;
  /* TMS5220.vhd:559:136  */
  assign n642_o = {{22{n1933_data[9]}}, n1933_data}; // sext
  /* TMS5220.vhd:559:154  */
  assign n643_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:559:154  */
  assign n645_o = n643_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:559:154  */
  assign n646_o = n645_o[3:0];  // trunc
  /* TMS5220.vhd:559:154  */
  assign n648_o = 4'b1001 - n646_o;
  /* TMS5220.vhd:559:136  */
  assign n651_o = {{22{n2024_o[9]}}, n2024_o}; // sext
  /* TMS5220.vhd:559:136  */
  assign n652_o = n642_o - n651_o;
  /* TMS5220.vhd:559:80  */
  assign n653_o = n652_o[11:0];  // trunc
  /* TMS5220.vhd:559:178  */
  assign n655_o = 3'b111 - m_ic;
  /* TMS5220.vhd:559:165  */
  assign n659_o = {29'b0, n2038_o};  //  uext
  /* TMS5220.vhd:559:68  */
  assign n660_o = $signed(n653_o) >> n659_o;
  /* TMS5220.vhd:559:57  */
  assign n661_o = {{20{n660_o[11]}}, n660_o}; // sext
  /* TMS5220.vhd:558:100  */
  assign n662_o = n620_o + n661_o;
  /* TMS5220.vhd:558:80  */
  assign n663_o = n662_o[9:0];  // trunc
  /* TMS5220.vhd:557:49  */
  assign n665_o = n604_o ? n2085_o : m_current_k;
  /* TMS5220.vhd:556:41  */
  assign n668_o = $unsigned(m_pc) >= $unsigned(4'b0010);
  /* TMS5220.vhd:556:41  */
  assign n669_o = $unsigned(m_pc) <= $unsigned(4'b0101);
  /* TMS5220.vhd:556:41  */
  assign n670_o = n668_o & n669_o;
  /* TMS5220.vhd:563:73  */
  assign n671_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:563:73  */
  assign n673_o = n671_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:563:73  */
  assign n674_o = n673_o[3:0];  // trunc
  /* TMS5220.vhd:563:73  */
  assign n676_o = 4'b1001 - n674_o;
  /* TMS5220.vhd:565:71  */
  assign n680_o = ~m_inhibit;
  /* TMS5220.vhd:565:87  */
  assign n681_o = {29'b0, m_ic};  //  uext
  /* TMS5220.vhd:565:87  */
  assign n683_o = n681_o == 32'b00000000000000000000000000000000;
  /* TMS5220.vhd:565:78  */
  assign n684_o = n680_o | n683_o;
  /* TMS5220.vhd:566:81  */
  assign n685_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:566:81  */
  assign n687_o = n685_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:566:81  */
  assign n688_o = n687_o[3:0];  // trunc
  /* TMS5220.vhd:566:81  */
  assign n690_o = 4'b1001 - n688_o;
  /* TMS5220.vhd:566:104  */
  assign n692_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:566:104  */
  assign n694_o = n692_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:566:104  */
  assign n695_o = n694_o[3:0];  // trunc
  /* TMS5220.vhd:566:104  */
  assign n697_o = 4'b1001 - n695_o;
  /* TMS5220.vhd:566:108  */
  assign n700_o = {{22{n2152_o[9]}}, n2152_o}; // sext
  /* TMS5220.vhd:567:138  */
  assign n701_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:567:138  */
  assign n703_o = n701_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:567:138  */
  assign n704_o = n703_o[3:0];  // trunc
  /* TMS5220.vhd:567:138  */
  assign n706_o = 4'b1001 - n704_o;
  /* TMS5220.vhd:567:133  */
  assign n710_o = 5'b11111 - n2172_o;
  /* TMS5220.vhd:567:111  */
  assign n712_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:567:111  */
  assign n714_o = n712_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:567:111  */
  assign n715_o = n714_o[3:0];  // trunc
  /* TMS5220.vhd:567:111  */
  assign n717_o = 4'b1001 - n715_o;
  /* TMS5220.vhd:567:144  */
  assign n722_o = {{22{n1936_data[9]}}, n1936_data}; // sext
  /* TMS5220.vhd:567:162  */
  assign n723_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:567:162  */
  assign n725_o = n723_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:567:162  */
  assign n726_o = n725_o[3:0];  // trunc
  /* TMS5220.vhd:567:162  */
  assign n728_o = 4'b1001 - n726_o;
  /* TMS5220.vhd:567:144  */
  assign n731_o = {{22{n2192_o[9]}}, n2192_o}; // sext
  /* TMS5220.vhd:567:144  */
  assign n732_o = n722_o - n731_o;
  /* TMS5220.vhd:567:88  */
  assign n733_o = n732_o[11:0];  // trunc
  /* TMS5220.vhd:567:186  */
  assign n735_o = 3'b111 - m_ic;
  /* TMS5220.vhd:567:173  */
  assign n739_o = {29'b0, n2206_o};  //  uext
  /* TMS5220.vhd:567:76  */
  assign n740_o = $signed(n733_o) >> n739_o;
  /* TMS5220.vhd:567:65  */
  assign n741_o = {{20{n740_o[11]}}, n740_o}; // sext
  /* TMS5220.vhd:566:108  */
  assign n742_o = n700_o + n741_o;
  /* TMS5220.vhd:566:88  */
  assign n743_o = n742_o[9:0];  // trunc
  /* TMS5220.vhd:565:57  */
  assign n745_o = n684_o ? n2253_o : m_current_k;
  /* TMS5220.vhd:562:49  */
  assign n746_o = m_uv_zpar ? n2132_o : n745_o;
  /* TMS5220.vhd:561:41  */
  assign n749_o = $unsigned(m_pc) >= $unsigned(4'b0110);
  /* TMS5220.vhd:561:41  */
  assign n750_o = $unsigned(m_pc) <= $unsigned(4'b1011);
  /* TMS5220.vhd:561:41  */
  assign n751_o = n749_o & n750_o;
  assign n752_o = {n751_o, n670_o, n599_o, n568_o};
  /* TMS5220.vhd:541:33  */
  always @*
    case (n752_o)
      4'b1000: n753_o = m_current_energy;
      4'b0100: n753_o = m_current_energy;
      4'b0010: n753_o = m_current_energy;
      4'b0001: n753_o = n566_o;
      default: n753_o = m_current_energy;
    endcase
  /* TMS5220.vhd:541:33  */
  always @*
    case (n752_o)
      4'b1000: n754_o = m_current_pitch;
      4'b0100: n754_o = m_current_pitch;
      4'b0010: n754_o = n597_o;
      4'b0001: n754_o = m_current_pitch;
      default: n754_o = m_current_pitch;
    endcase
  /* TMS5220.vhd:541:33  */
  always @*
    case (n752_o)
      4'b1000: n755_o = n746_o;
      4'b0100: n755_o = n665_o;
      4'b0010: n755_o = m_current_k;
      4'b0001: n755_o = m_current_k;
      default: n755_o = m_current_k;
    endcase
  /* TMS5220.vhd:539:25  */
  assign n756_o = n538_o ? n753_o : m_current_energy;
  /* TMS5220.vhd:539:25  */
  assign n757_o = n538_o ? n754_o : m_current_pitch;
  /* TMS5220.vhd:539:25  */
  assign n758_o = n538_o ? n755_o : m_current_k;
  /* TMS5220.vhd:536:25  */
  assign n760_o = m_rst ? 14'b00000000000000 : n756_o;
  /* TMS5220.vhd:536:25  */
  assign n762_o = m_rst ? 14'b00000000000000 : n757_o;
  /* TMS5220.vhd:536:25  */
  assign n763_o = m_rst ? m_current_k : n758_o;
  /* TMS5220.vhd:586:58  */
  assign n773_o = m_phi[3];
  /* TMS5220.vhd:586:62  */
  assign n774_o = ~n773_o;
  /* TMS5220.vhd:586:48  */
  assign n775_o = n774_o & m_talkd;
  /* TMS5220.vhd:590:111  */
  assign n776_o = {{18{m_previous_energy[13]}}, m_previous_energy}; // sext
  /* TMS5220.vhd:590:111  */
  assign n777_o = {{18{m_excitation_data[13]}}, m_excitation_data}; // sext
  /* TMS5220.vhd:590:111  */
  assign n778_o = n776_o * n777_o; // smul
  /* TMS5220.vhd:590:83  */
  assign n779_o = n778_o[21:0];  // trunc
  /* TMS5220.vhd:590:71  */
  assign n781_o = $signed(n779_o) >> 31'b0000000000000000000000000000011;
  /* TMS5220.vhd:590:60  */
  assign n783_o = n781_o[12:0];  // trunc
  /* TMS5220.vhd:589:41  */
  assign n785_o = m_t == 5'b00001;
  /* TMS5220.vhd:592:63  */
  assign n786_o = m_u[12:0];
  /* TMS5220.vhd:592:68  */
  assign n787_o = {{19{n786_o[12]}}, n786_o}; // sext
  /* TMS5220.vhd:592:114  */
  assign n788_o = m_current_k[9:0];
  /* TMS5220.vhd:592:119  */
  assign n789_o = {{22{n788_o[9]}}, n788_o}; // sext
  /* TMS5220.vhd:592:124  */
  assign n790_o = m_x[12:0];
  /* TMS5220.vhd:592:119  */
  assign n791_o = {{19{n790_o[12]}}, n790_o}; // sext
  /* TMS5220.vhd:592:119  */
  assign n792_o = n789_o * n791_o; // smul
  /* TMS5220.vhd:592:93  */
  assign n793_o = n792_o[21:0];  // trunc
  /* TMS5220.vhd:592:81  */
  assign n795_o = $signed(n793_o) >> 31'b0000000000000000000000000001001;
  /* TMS5220.vhd:592:70  */
  assign n796_o = {{10{n795_o[21]}}, n795_o}; // sext
  /* TMS5220.vhd:592:68  */
  assign n797_o = n787_o - n796_o;
  /* TMS5220.vhd:592:60  */
  assign n798_o = n797_o[12:0];  // trunc
  /* TMS5220.vhd:591:41  */
  assign n800_o = m_t == 5'b00010;
  /* TMS5220.vhd:595:63  */
  assign n801_o = m_u[25:13];
  /* TMS5220.vhd:595:68  */
  assign n802_o = {{19{n801_o[12]}}, n801_o}; // sext
  /* TMS5220.vhd:595:114  */
  assign n803_o = m_current_k[19:10];
  /* TMS5220.vhd:595:119  */
  assign n804_o = {{22{n803_o[9]}}, n803_o}; // sext
  /* TMS5220.vhd:595:124  */
  assign n805_o = m_x[25:13];
  /* TMS5220.vhd:595:119  */
  assign n806_o = {{19{n805_o[12]}}, n805_o}; // sext
  /* TMS5220.vhd:595:119  */
  assign n807_o = n804_o * n806_o; // smul
  /* TMS5220.vhd:595:93  */
  assign n808_o = n807_o[21:0];  // trunc
  /* TMS5220.vhd:595:81  */
  assign n810_o = $signed(n808_o) >> 31'b0000000000000000000000000001001;
  /* TMS5220.vhd:595:70  */
  assign n811_o = {{10{n810_o[21]}}, n810_o}; // sext
  /* TMS5220.vhd:595:68  */
  assign n812_o = n802_o - n811_o;
  /* TMS5220.vhd:595:60  */
  assign n813_o = n812_o[12:0];  // trunc
  /* TMS5220.vhd:594:41  */
  assign n815_o = m_t == 5'b00011;
  /* TMS5220.vhd:597:63  */
  assign n816_o = m_x[25:13];
  /* TMS5220.vhd:597:68  */
  assign n817_o = {{19{n816_o[12]}}, n816_o}; // sext
  /* TMS5220.vhd:597:114  */
  assign n818_o = m_current_k[19:10];
  /* TMS5220.vhd:597:119  */
  assign n819_o = {{22{n818_o[9]}}, n818_o}; // sext
  /* TMS5220.vhd:597:124  */
  assign n820_o = m_u[38:26];
  /* TMS5220.vhd:597:119  */
  assign n821_o = {{19{n820_o[12]}}, n820_o}; // sext
  /* TMS5220.vhd:597:119  */
  assign n822_o = n819_o * n821_o; // smul
  /* TMS5220.vhd:597:93  */
  assign n823_o = n822_o[21:0];  // trunc
  /* TMS5220.vhd:597:81  */
  assign n825_o = $signed(n823_o) >> 31'b0000000000000000000000000001001;
  /* TMS5220.vhd:597:70  */
  assign n826_o = {{10{n825_o[21]}}, n825_o}; // sext
  /* TMS5220.vhd:597:68  */
  assign n827_o = n817_o + n826_o;
  /* TMS5220.vhd:597:60  */
  assign n828_o = n827_o[12:0];  // trunc
  /* TMS5220.vhd:598:63  */
  assign n829_o = m_u[38:26];
  /* TMS5220.vhd:598:68  */
  assign n830_o = {{19{n829_o[12]}}, n829_o}; // sext
  /* TMS5220.vhd:598:114  */
  assign n831_o = m_current_k[29:20];
  /* TMS5220.vhd:598:119  */
  assign n832_o = {{22{n831_o[9]}}, n831_o}; // sext
  /* TMS5220.vhd:598:124  */
  assign n833_o = m_x[38:26];
  /* TMS5220.vhd:598:119  */
  assign n834_o = {{19{n833_o[12]}}, n833_o}; // sext
  /* TMS5220.vhd:598:119  */
  assign n835_o = n832_o * n834_o; // smul
  /* TMS5220.vhd:598:93  */
  assign n836_o = n835_o[21:0];  // trunc
  /* TMS5220.vhd:598:81  */
  assign n838_o = $signed(n836_o) >> 31'b0000000000000000000000000001001;
  /* TMS5220.vhd:598:70  */
  assign n839_o = {{10{n838_o[21]}}, n838_o}; // sext
  /* TMS5220.vhd:598:68  */
  assign n840_o = n830_o - n839_o;
  /* TMS5220.vhd:598:60  */
  assign n841_o = n840_o[12:0];  // trunc
  /* TMS5220.vhd:596:41  */
  assign n843_o = m_t == 5'b00100;
  /* TMS5220.vhd:600:63  */
  assign n844_o = m_x[38:26];
  /* TMS5220.vhd:600:68  */
  assign n845_o = {{19{n844_o[12]}}, n844_o}; // sext
  /* TMS5220.vhd:600:114  */
  assign n846_o = m_current_k[29:20];
  /* TMS5220.vhd:600:119  */
  assign n847_o = {{22{n846_o[9]}}, n846_o}; // sext
  /* TMS5220.vhd:600:124  */
  assign n848_o = m_u[51:39];
  /* TMS5220.vhd:600:119  */
  assign n849_o = {{19{n848_o[12]}}, n848_o}; // sext
  /* TMS5220.vhd:600:119  */
  assign n850_o = n847_o * n849_o; // smul
  /* TMS5220.vhd:600:93  */
  assign n851_o = n850_o[21:0];  // trunc
  /* TMS5220.vhd:600:81  */
  assign n853_o = $signed(n851_o) >> 31'b0000000000000000000000000001001;
  /* TMS5220.vhd:600:70  */
  assign n854_o = {{10{n853_o[21]}}, n853_o}; // sext
  /* TMS5220.vhd:600:68  */
  assign n855_o = n845_o + n854_o;
  /* TMS5220.vhd:600:60  */
  assign n856_o = n855_o[12:0];  // trunc
  /* TMS5220.vhd:601:63  */
  assign n857_o = m_u[51:39];
  /* TMS5220.vhd:601:68  */
  assign n858_o = {{19{n857_o[12]}}, n857_o}; // sext
  /* TMS5220.vhd:601:114  */
  assign n859_o = m_current_k[39:30];
  /* TMS5220.vhd:601:119  */
  assign n860_o = {{22{n859_o[9]}}, n859_o}; // sext
  /* TMS5220.vhd:601:124  */
  assign n861_o = m_x[51:39];
  /* TMS5220.vhd:601:119  */
  assign n862_o = {{19{n861_o[12]}}, n861_o}; // sext
  /* TMS5220.vhd:601:119  */
  assign n863_o = n860_o * n862_o; // smul
  /* TMS5220.vhd:601:93  */
  assign n864_o = n863_o[21:0];  // trunc
  /* TMS5220.vhd:601:81  */
  assign n866_o = $signed(n864_o) >> 31'b0000000000000000000000000001001;
  /* TMS5220.vhd:601:70  */
  assign n867_o = {{10{n866_o[21]}}, n866_o}; // sext
  /* TMS5220.vhd:601:68  */
  assign n868_o = n858_o - n867_o;
  /* TMS5220.vhd:601:60  */
  assign n869_o = n868_o[12:0];  // trunc
  /* TMS5220.vhd:599:41  */
  assign n871_o = m_t == 5'b00101;
  /* TMS5220.vhd:603:63  */
  assign n872_o = m_x[51:39];
  /* TMS5220.vhd:603:68  */
  assign n873_o = {{19{n872_o[12]}}, n872_o}; // sext
  /* TMS5220.vhd:603:114  */
  assign n874_o = m_current_k[39:30];
  /* TMS5220.vhd:603:119  */
  assign n875_o = {{22{n874_o[9]}}, n874_o}; // sext
  /* TMS5220.vhd:603:124  */
  assign n876_o = m_u[64:52];
  /* TMS5220.vhd:603:119  */
  assign n877_o = {{19{n876_o[12]}}, n876_o}; // sext
  /* TMS5220.vhd:603:119  */
  assign n878_o = n875_o * n877_o; // smul
  /* TMS5220.vhd:603:93  */
  assign n879_o = n878_o[21:0];  // trunc
  /* TMS5220.vhd:603:81  */
  assign n881_o = $signed(n879_o) >> 31'b0000000000000000000000000001001;
  /* TMS5220.vhd:603:70  */
  assign n882_o = {{10{n881_o[21]}}, n881_o}; // sext
  /* TMS5220.vhd:603:68  */
  assign n883_o = n873_o + n882_o;
  /* TMS5220.vhd:603:60  */
  assign n884_o = n883_o[12:0];  // trunc
  /* TMS5220.vhd:604:63  */
  assign n885_o = m_u[64:52];
  /* TMS5220.vhd:604:68  */
  assign n886_o = {{19{n885_o[12]}}, n885_o}; // sext
  /* TMS5220.vhd:604:114  */
  assign n887_o = m_current_k[49:40];
  /* TMS5220.vhd:604:119  */
  assign n888_o = {{22{n887_o[9]}}, n887_o}; // sext
  /* TMS5220.vhd:604:124  */
  assign n889_o = m_x[64:52];
  /* TMS5220.vhd:604:119  */
  assign n890_o = {{19{n889_o[12]}}, n889_o}; // sext
  /* TMS5220.vhd:604:119  */
  assign n891_o = n888_o * n890_o; // smul
  /* TMS5220.vhd:604:93  */
  assign n892_o = n891_o[21:0];  // trunc
  /* TMS5220.vhd:604:81  */
  assign n894_o = $signed(n892_o) >> 31'b0000000000000000000000000001001;
  /* TMS5220.vhd:604:70  */
  assign n895_o = {{10{n894_o[21]}}, n894_o}; // sext
  /* TMS5220.vhd:604:68  */
  assign n896_o = n886_o - n895_o;
  /* TMS5220.vhd:604:60  */
  assign n897_o = n896_o[12:0];  // trunc
  /* TMS5220.vhd:602:41  */
  assign n899_o = m_t == 5'b00110;
  /* TMS5220.vhd:606:63  */
  assign n900_o = m_x[64:52];
  /* TMS5220.vhd:606:68  */
  assign n901_o = {{19{n900_o[12]}}, n900_o}; // sext
  /* TMS5220.vhd:606:114  */
  assign n902_o = m_current_k[49:40];
  /* TMS5220.vhd:606:119  */
  assign n903_o = {{22{n902_o[9]}}, n902_o}; // sext
  /* TMS5220.vhd:606:124  */
  assign n904_o = m_u[77:65];
  /* TMS5220.vhd:606:119  */
  assign n905_o = {{19{n904_o[12]}}, n904_o}; // sext
  /* TMS5220.vhd:606:119  */
  assign n906_o = n903_o * n905_o; // smul
  /* TMS5220.vhd:606:93  */
  assign n907_o = n906_o[21:0];  // trunc
  /* TMS5220.vhd:606:81  */
  assign n909_o = $signed(n907_o) >> 31'b0000000000000000000000000001001;
  /* TMS5220.vhd:606:70  */
  assign n910_o = {{10{n909_o[21]}}, n909_o}; // sext
  /* TMS5220.vhd:606:68  */
  assign n911_o = n901_o + n910_o;
  /* TMS5220.vhd:606:60  */
  assign n912_o = n911_o[12:0];  // trunc
  /* TMS5220.vhd:607:63  */
  assign n913_o = m_u[77:65];
  /* TMS5220.vhd:607:68  */
  assign n914_o = {{19{n913_o[12]}}, n913_o}; // sext
  /* TMS5220.vhd:607:114  */
  assign n915_o = m_current_k[59:50];
  /* TMS5220.vhd:607:119  */
  assign n916_o = {{22{n915_o[9]}}, n915_o}; // sext
  /* TMS5220.vhd:607:124  */
  assign n917_o = m_x[77:65];
  /* TMS5220.vhd:607:119  */
  assign n918_o = {{19{n917_o[12]}}, n917_o}; // sext
  /* TMS5220.vhd:607:119  */
  assign n919_o = n916_o * n918_o; // smul
  /* TMS5220.vhd:607:93  */
  assign n920_o = n919_o[21:0];  // trunc
  /* TMS5220.vhd:607:81  */
  assign n922_o = $signed(n920_o) >> 31'b0000000000000000000000000001001;
  /* TMS5220.vhd:607:70  */
  assign n923_o = {{10{n922_o[21]}}, n922_o}; // sext
  /* TMS5220.vhd:607:68  */
  assign n924_o = n914_o - n923_o;
  /* TMS5220.vhd:607:60  */
  assign n925_o = n924_o[12:0];  // trunc
  /* TMS5220.vhd:605:41  */
  assign n927_o = m_t == 5'b00111;
  /* TMS5220.vhd:609:63  */
  assign n928_o = m_x[77:65];
  /* TMS5220.vhd:609:68  */
  assign n929_o = {{19{n928_o[12]}}, n928_o}; // sext
  /* TMS5220.vhd:609:114  */
  assign n930_o = m_current_k[59:50];
  /* TMS5220.vhd:609:119  */
  assign n931_o = {{22{n930_o[9]}}, n930_o}; // sext
  /* TMS5220.vhd:609:124  */
  assign n932_o = m_u[90:78];
  /* TMS5220.vhd:609:119  */
  assign n933_o = {{19{n932_o[12]}}, n932_o}; // sext
  /* TMS5220.vhd:609:119  */
  assign n934_o = n931_o * n933_o; // smul
  /* TMS5220.vhd:609:93  */
  assign n935_o = n934_o[21:0];  // trunc
  /* TMS5220.vhd:609:81  */
  assign n937_o = $signed(n935_o) >> 31'b0000000000000000000000000001001;
  /* TMS5220.vhd:609:70  */
  assign n938_o = {{10{n937_o[21]}}, n937_o}; // sext
  /* TMS5220.vhd:609:68  */
  assign n939_o = n929_o + n938_o;
  /* TMS5220.vhd:609:60  */
  assign n940_o = n939_o[12:0];  // trunc
  /* TMS5220.vhd:610:63  */
  assign n941_o = m_u[90:78];
  /* TMS5220.vhd:610:68  */
  assign n942_o = {{19{n941_o[12]}}, n941_o}; // sext
  /* TMS5220.vhd:610:114  */
  assign n943_o = m_current_k[69:60];
  /* TMS5220.vhd:610:119  */
  assign n944_o = {{22{n943_o[9]}}, n943_o}; // sext
  /* TMS5220.vhd:610:124  */
  assign n945_o = m_x[90:78];
  /* TMS5220.vhd:610:119  */
  assign n946_o = {{19{n945_o[12]}}, n945_o}; // sext
  /* TMS5220.vhd:610:119  */
  assign n947_o = n944_o * n946_o; // smul
  /* TMS5220.vhd:610:93  */
  assign n948_o = n947_o[21:0];  // trunc
  /* TMS5220.vhd:610:81  */
  assign n950_o = $signed(n948_o) >> 31'b0000000000000000000000000001001;
  /* TMS5220.vhd:610:70  */
  assign n951_o = {{10{n950_o[21]}}, n950_o}; // sext
  /* TMS5220.vhd:610:68  */
  assign n952_o = n942_o - n951_o;
  /* TMS5220.vhd:610:60  */
  assign n953_o = n952_o[12:0];  // trunc
  /* TMS5220.vhd:608:41  */
  assign n955_o = m_t == 5'b01000;
  /* TMS5220.vhd:612:63  */
  assign n956_o = m_x[90:78];
  /* TMS5220.vhd:612:68  */
  assign n957_o = {{19{n956_o[12]}}, n956_o}; // sext
  /* TMS5220.vhd:612:114  */
  assign n958_o = m_current_k[69:60];
  /* TMS5220.vhd:612:119  */
  assign n959_o = {{22{n958_o[9]}}, n958_o}; // sext
  /* TMS5220.vhd:612:124  */
  assign n960_o = m_u[103:91];
  /* TMS5220.vhd:612:119  */
  assign n961_o = {{19{n960_o[12]}}, n960_o}; // sext
  /* TMS5220.vhd:612:119  */
  assign n962_o = n959_o * n961_o; // smul
  /* TMS5220.vhd:612:93  */
  assign n963_o = n962_o[21:0];  // trunc
  /* TMS5220.vhd:612:81  */
  assign n965_o = $signed(n963_o) >> 31'b0000000000000000000000000001001;
  /* TMS5220.vhd:612:70  */
  assign n966_o = {{10{n965_o[21]}}, n965_o}; // sext
  /* TMS5220.vhd:612:68  */
  assign n967_o = n957_o + n966_o;
  /* TMS5220.vhd:612:60  */
  assign n968_o = n967_o[12:0];  // trunc
  /* TMS5220.vhd:613:63  */
  assign n969_o = m_u[103:91];
  /* TMS5220.vhd:613:68  */
  assign n970_o = {{19{n969_o[12]}}, n969_o}; // sext
  /* TMS5220.vhd:613:114  */
  assign n971_o = m_current_k[79:70];
  /* TMS5220.vhd:613:119  */
  assign n972_o = {{22{n971_o[9]}}, n971_o}; // sext
  /* TMS5220.vhd:613:124  */
  assign n973_o = m_x[103:91];
  /* TMS5220.vhd:613:119  */
  assign n974_o = {{19{n973_o[12]}}, n973_o}; // sext
  /* TMS5220.vhd:613:119  */
  assign n975_o = n972_o * n974_o; // smul
  /* TMS5220.vhd:613:93  */
  assign n976_o = n975_o[21:0];  // trunc
  /* TMS5220.vhd:613:81  */
  assign n978_o = $signed(n976_o) >> 31'b0000000000000000000000000001001;
  /* TMS5220.vhd:613:70  */
  assign n979_o = {{10{n978_o[21]}}, n978_o}; // sext
  /* TMS5220.vhd:613:68  */
  assign n980_o = n970_o - n979_o;
  /* TMS5220.vhd:613:60  */
  assign n981_o = n980_o[12:0];  // trunc
  /* TMS5220.vhd:611:41  */
  assign n983_o = m_t == 5'b01001;
  /* TMS5220.vhd:615:63  */
  assign n984_o = m_x[103:91];
  /* TMS5220.vhd:615:68  */
  assign n985_o = {{19{n984_o[12]}}, n984_o}; // sext
  /* TMS5220.vhd:615:114  */
  assign n986_o = m_current_k[79:70];
  /* TMS5220.vhd:615:119  */
  assign n987_o = {{22{n986_o[9]}}, n986_o}; // sext
  /* TMS5220.vhd:615:124  */
  assign n988_o = m_u[116:104];
  /* TMS5220.vhd:615:119  */
  assign n989_o = {{19{n988_o[12]}}, n988_o}; // sext
  /* TMS5220.vhd:615:119  */
  assign n990_o = n987_o * n989_o; // smul
  /* TMS5220.vhd:615:93  */
  assign n991_o = n990_o[21:0];  // trunc
  /* TMS5220.vhd:615:81  */
  assign n993_o = $signed(n991_o) >> 31'b0000000000000000000000000001001;
  /* TMS5220.vhd:615:70  */
  assign n994_o = {{10{n993_o[21]}}, n993_o}; // sext
  /* TMS5220.vhd:615:68  */
  assign n995_o = n985_o + n994_o;
  /* TMS5220.vhd:615:60  */
  assign n996_o = n995_o[12:0];  // trunc
  /* TMS5220.vhd:616:63  */
  assign n997_o = m_u[116:104];
  /* TMS5220.vhd:616:68  */
  assign n998_o = {{19{n997_o[12]}}, n997_o}; // sext
  /* TMS5220.vhd:616:114  */
  assign n999_o = m_current_k[89:80];
  /* TMS5220.vhd:616:119  */
  assign n1000_o = {{22{n999_o[9]}}, n999_o}; // sext
  /* TMS5220.vhd:616:124  */
  assign n1001_o = m_x[116:104];
  /* TMS5220.vhd:616:119  */
  assign n1002_o = {{19{n1001_o[12]}}, n1001_o}; // sext
  /* TMS5220.vhd:616:119  */
  assign n1003_o = n1000_o * n1002_o; // smul
  /* TMS5220.vhd:616:93  */
  assign n1004_o = n1003_o[21:0];  // trunc
  /* TMS5220.vhd:616:81  */
  assign n1006_o = $signed(n1004_o) >> 31'b0000000000000000000000000001001;
  /* TMS5220.vhd:616:70  */
  assign n1007_o = {{10{n1006_o[21]}}, n1006_o}; // sext
  /* TMS5220.vhd:616:68  */
  assign n1008_o = n998_o - n1007_o;
  /* TMS5220.vhd:616:60  */
  assign n1009_o = n1008_o[12:0];  // trunc
  /* TMS5220.vhd:614:41  */
  assign n1011_o = m_t == 5'b01010;
  /* TMS5220.vhd:618:63  */
  assign n1012_o = m_x[116:104];
  /* TMS5220.vhd:618:68  */
  assign n1013_o = {{19{n1012_o[12]}}, n1012_o}; // sext
  /* TMS5220.vhd:618:114  */
  assign n1014_o = m_current_k[89:80];
  /* TMS5220.vhd:618:119  */
  assign n1015_o = {{22{n1014_o[9]}}, n1014_o}; // sext
  /* TMS5220.vhd:618:124  */
  assign n1016_o = m_u[129:117];
  /* TMS5220.vhd:618:119  */
  assign n1017_o = {{19{n1016_o[12]}}, n1016_o}; // sext
  /* TMS5220.vhd:618:119  */
  assign n1018_o = n1015_o * n1017_o; // smul
  /* TMS5220.vhd:618:93  */
  assign n1019_o = n1018_o[21:0];  // trunc
  /* TMS5220.vhd:618:81  */
  assign n1021_o = $signed(n1019_o) >> 31'b0000000000000000000000000001001;
  /* TMS5220.vhd:618:70  */
  assign n1022_o = {{10{n1021_o[21]}}, n1021_o}; // sext
  /* TMS5220.vhd:618:68  */
  assign n1023_o = n1013_o + n1022_o;
  /* TMS5220.vhd:618:60  */
  assign n1024_o = n1023_o[12:0];  // trunc
  /* TMS5220.vhd:619:63  */
  assign n1025_o = m_u[129:117];
  /* TMS5220.vhd:619:68  */
  assign n1026_o = {{19{n1025_o[12]}}, n1025_o}; // sext
  /* TMS5220.vhd:619:114  */
  assign n1027_o = m_current_k[99:90];
  /* TMS5220.vhd:619:119  */
  assign n1028_o = {{22{n1027_o[9]}}, n1027_o}; // sext
  /* TMS5220.vhd:619:124  */
  assign n1029_o = m_x[129:117];
  /* TMS5220.vhd:619:119  */
  assign n1030_o = {{19{n1029_o[12]}}, n1029_o}; // sext
  /* TMS5220.vhd:619:119  */
  assign n1031_o = n1028_o * n1030_o; // smul
  /* TMS5220.vhd:619:93  */
  assign n1032_o = n1031_o[21:0];  // trunc
  /* TMS5220.vhd:619:81  */
  assign n1034_o = $signed(n1032_o) >> 31'b0000000000000000000000000001001;
  /* TMS5220.vhd:619:70  */
  assign n1035_o = {{10{n1034_o[21]}}, n1034_o}; // sext
  /* TMS5220.vhd:619:68  */
  assign n1036_o = n1026_o - n1035_o;
  /* TMS5220.vhd:619:60  */
  assign n1037_o = n1036_o[12:0];  // trunc
  /* TMS5220.vhd:617:41  */
  assign n1039_o = m_t == 5'b01011;
  /* TMS5220.vhd:621:63  */
  assign n1040_o = m_x[129:117];
  /* TMS5220.vhd:621:68  */
  assign n1041_o = {{19{n1040_o[12]}}, n1040_o}; // sext
  /* TMS5220.vhd:621:114  */
  assign n1042_o = m_current_k[99:90];
  /* TMS5220.vhd:621:119  */
  assign n1043_o = {{22{n1042_o[9]}}, n1042_o}; // sext
  /* TMS5220.vhd:621:124  */
  assign n1044_o = m_u[142:130];
  /* TMS5220.vhd:621:119  */
  assign n1045_o = {{19{n1044_o[12]}}, n1044_o}; // sext
  /* TMS5220.vhd:621:119  */
  assign n1046_o = n1043_o * n1045_o; // smul
  /* TMS5220.vhd:621:93  */
  assign n1047_o = n1046_o[21:0];  // trunc
  /* TMS5220.vhd:621:81  */
  assign n1049_o = $signed(n1047_o) >> 31'b0000000000000000000000000001001;
  /* TMS5220.vhd:621:70  */
  assign n1050_o = {{10{n1049_o[21]}}, n1049_o}; // sext
  /* TMS5220.vhd:621:68  */
  assign n1051_o = n1041_o + n1050_o;
  /* TMS5220.vhd:621:60  */
  assign n1052_o = n1051_o[12:0];  // trunc
  /* TMS5220.vhd:622:63  */
  assign n1053_o = m_u[142:130];
  /* TMS5220.vhd:623:67  */
  assign n1054_o = m_u[142:130];
  /* TMS5220.vhd:623:64  */
  assign n1055_o = {{1{n1054_o[12]}}, n1054_o}; // sext
  /* TMS5220.vhd:620:41  */
  assign n1057_o = m_t == 5'b01100;
  assign n1058_o = {n1057_o, n1039_o, n1011_o, n983_o, n955_o, n927_o, n899_o, n871_o, n843_o, n815_o, n800_o, n785_o};
  assign n1059_o = m_u[12:0];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1060_o = n1059_o;
      12'b010000000000: n1060_o = n1059_o;
      12'b001000000000: n1060_o = n1059_o;
      12'b000100000000: n1060_o = n1059_o;
      12'b000010000000: n1060_o = n1059_o;
      12'b000001000000: n1060_o = n1059_o;
      12'b000000100000: n1060_o = n1059_o;
      12'b000000010000: n1060_o = n1059_o;
      12'b000000001000: n1060_o = n1059_o;
      12'b000000000100: n1060_o = n1059_o;
      12'b000000000010: n1060_o = n1059_o;
      12'b000000000001: n1060_o = n783_o;
      default: n1060_o = n1059_o;
    endcase
  assign n1061_o = m_u[25:13];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1062_o = n1061_o;
      12'b010000000000: n1062_o = n1061_o;
      12'b001000000000: n1062_o = n1061_o;
      12'b000100000000: n1062_o = n1061_o;
      12'b000010000000: n1062_o = n1061_o;
      12'b000001000000: n1062_o = n1061_o;
      12'b000000100000: n1062_o = n1061_o;
      12'b000000010000: n1062_o = n1061_o;
      12'b000000001000: n1062_o = n1061_o;
      12'b000000000100: n1062_o = n1061_o;
      12'b000000000010: n1062_o = n798_o;
      12'b000000000001: n1062_o = n1061_o;
      default: n1062_o = n1061_o;
    endcase
  assign n1063_o = m_u[38:26];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1064_o = n1063_o;
      12'b010000000000: n1064_o = n1063_o;
      12'b001000000000: n1064_o = n1063_o;
      12'b000100000000: n1064_o = n1063_o;
      12'b000010000000: n1064_o = n1063_o;
      12'b000001000000: n1064_o = n1063_o;
      12'b000000100000: n1064_o = n1063_o;
      12'b000000010000: n1064_o = n1063_o;
      12'b000000001000: n1064_o = n1063_o;
      12'b000000000100: n1064_o = n813_o;
      12'b000000000010: n1064_o = n1063_o;
      12'b000000000001: n1064_o = n1063_o;
      default: n1064_o = n1063_o;
    endcase
  assign n1065_o = m_u[51:39];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1066_o = n1065_o;
      12'b010000000000: n1066_o = n1065_o;
      12'b001000000000: n1066_o = n1065_o;
      12'b000100000000: n1066_o = n1065_o;
      12'b000010000000: n1066_o = n1065_o;
      12'b000001000000: n1066_o = n1065_o;
      12'b000000100000: n1066_o = n1065_o;
      12'b000000010000: n1066_o = n1065_o;
      12'b000000001000: n1066_o = n841_o;
      12'b000000000100: n1066_o = n1065_o;
      12'b000000000010: n1066_o = n1065_o;
      12'b000000000001: n1066_o = n1065_o;
      default: n1066_o = n1065_o;
    endcase
  assign n1067_o = m_u[64:52];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1068_o = n1067_o;
      12'b010000000000: n1068_o = n1067_o;
      12'b001000000000: n1068_o = n1067_o;
      12'b000100000000: n1068_o = n1067_o;
      12'b000010000000: n1068_o = n1067_o;
      12'b000001000000: n1068_o = n1067_o;
      12'b000000100000: n1068_o = n1067_o;
      12'b000000010000: n1068_o = n869_o;
      12'b000000001000: n1068_o = n1067_o;
      12'b000000000100: n1068_o = n1067_o;
      12'b000000000010: n1068_o = n1067_o;
      12'b000000000001: n1068_o = n1067_o;
      default: n1068_o = n1067_o;
    endcase
  assign n1069_o = m_u[77:65];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1070_o = n1069_o;
      12'b010000000000: n1070_o = n1069_o;
      12'b001000000000: n1070_o = n1069_o;
      12'b000100000000: n1070_o = n1069_o;
      12'b000010000000: n1070_o = n1069_o;
      12'b000001000000: n1070_o = n1069_o;
      12'b000000100000: n1070_o = n897_o;
      12'b000000010000: n1070_o = n1069_o;
      12'b000000001000: n1070_o = n1069_o;
      12'b000000000100: n1070_o = n1069_o;
      12'b000000000010: n1070_o = n1069_o;
      12'b000000000001: n1070_o = n1069_o;
      default: n1070_o = n1069_o;
    endcase
  assign n1071_o = m_u[90:78];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1072_o = n1071_o;
      12'b010000000000: n1072_o = n1071_o;
      12'b001000000000: n1072_o = n1071_o;
      12'b000100000000: n1072_o = n1071_o;
      12'b000010000000: n1072_o = n1071_o;
      12'b000001000000: n1072_o = n925_o;
      12'b000000100000: n1072_o = n1071_o;
      12'b000000010000: n1072_o = n1071_o;
      12'b000000001000: n1072_o = n1071_o;
      12'b000000000100: n1072_o = n1071_o;
      12'b000000000010: n1072_o = n1071_o;
      12'b000000000001: n1072_o = n1071_o;
      default: n1072_o = n1071_o;
    endcase
  assign n1073_o = m_u[103:91];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1074_o = n1073_o;
      12'b010000000000: n1074_o = n1073_o;
      12'b001000000000: n1074_o = n1073_o;
      12'b000100000000: n1074_o = n1073_o;
      12'b000010000000: n1074_o = n953_o;
      12'b000001000000: n1074_o = n1073_o;
      12'b000000100000: n1074_o = n1073_o;
      12'b000000010000: n1074_o = n1073_o;
      12'b000000001000: n1074_o = n1073_o;
      12'b000000000100: n1074_o = n1073_o;
      12'b000000000010: n1074_o = n1073_o;
      12'b000000000001: n1074_o = n1073_o;
      default: n1074_o = n1073_o;
    endcase
  assign n1075_o = m_u[116:104];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1076_o = n1075_o;
      12'b010000000000: n1076_o = n1075_o;
      12'b001000000000: n1076_o = n1075_o;
      12'b000100000000: n1076_o = n981_o;
      12'b000010000000: n1076_o = n1075_o;
      12'b000001000000: n1076_o = n1075_o;
      12'b000000100000: n1076_o = n1075_o;
      12'b000000010000: n1076_o = n1075_o;
      12'b000000001000: n1076_o = n1075_o;
      12'b000000000100: n1076_o = n1075_o;
      12'b000000000010: n1076_o = n1075_o;
      12'b000000000001: n1076_o = n1075_o;
      default: n1076_o = n1075_o;
    endcase
  assign n1077_o = m_u[129:117];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1078_o = n1077_o;
      12'b010000000000: n1078_o = n1077_o;
      12'b001000000000: n1078_o = n1009_o;
      12'b000100000000: n1078_o = n1077_o;
      12'b000010000000: n1078_o = n1077_o;
      12'b000001000000: n1078_o = n1077_o;
      12'b000000100000: n1078_o = n1077_o;
      12'b000000010000: n1078_o = n1077_o;
      12'b000000001000: n1078_o = n1077_o;
      12'b000000000100: n1078_o = n1077_o;
      12'b000000000010: n1078_o = n1077_o;
      12'b000000000001: n1078_o = n1077_o;
      default: n1078_o = n1077_o;
    endcase
  assign n1079_o = m_u[142:130];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1080_o = n1079_o;
      12'b010000000000: n1080_o = n1037_o;
      12'b001000000000: n1080_o = n1079_o;
      12'b000100000000: n1080_o = n1079_o;
      12'b000010000000: n1080_o = n1079_o;
      12'b000001000000: n1080_o = n1079_o;
      12'b000000100000: n1080_o = n1079_o;
      12'b000000010000: n1080_o = n1079_o;
      12'b000000001000: n1080_o = n1079_o;
      12'b000000000100: n1080_o = n1079_o;
      12'b000000000010: n1080_o = n1079_o;
      12'b000000000001: n1080_o = n1079_o;
      default: n1080_o = n1079_o;
    endcase
  assign n1081_o = m_x[12:0];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1082_o = n1081_o;
      12'b010000000000: n1082_o = n1081_o;
      12'b001000000000: n1082_o = n1081_o;
      12'b000100000000: n1082_o = n1081_o;
      12'b000010000000: n1082_o = n1081_o;
      12'b000001000000: n1082_o = n1081_o;
      12'b000000100000: n1082_o = n1081_o;
      12'b000000010000: n1082_o = n1081_o;
      12'b000000001000: n1082_o = n828_o;
      12'b000000000100: n1082_o = n1081_o;
      12'b000000000010: n1082_o = n1081_o;
      12'b000000000001: n1082_o = n1081_o;
      default: n1082_o = n1081_o;
    endcase
  assign n1083_o = m_x[25:13];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1084_o = n1083_o;
      12'b010000000000: n1084_o = n1083_o;
      12'b001000000000: n1084_o = n1083_o;
      12'b000100000000: n1084_o = n1083_o;
      12'b000010000000: n1084_o = n1083_o;
      12'b000001000000: n1084_o = n1083_o;
      12'b000000100000: n1084_o = n1083_o;
      12'b000000010000: n1084_o = n856_o;
      12'b000000001000: n1084_o = n1083_o;
      12'b000000000100: n1084_o = n1083_o;
      12'b000000000010: n1084_o = n1083_o;
      12'b000000000001: n1084_o = n1083_o;
      default: n1084_o = n1083_o;
    endcase
  assign n1085_o = m_x[38:26];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1086_o = n1085_o;
      12'b010000000000: n1086_o = n1085_o;
      12'b001000000000: n1086_o = n1085_o;
      12'b000100000000: n1086_o = n1085_o;
      12'b000010000000: n1086_o = n1085_o;
      12'b000001000000: n1086_o = n1085_o;
      12'b000000100000: n1086_o = n884_o;
      12'b000000010000: n1086_o = n1085_o;
      12'b000000001000: n1086_o = n1085_o;
      12'b000000000100: n1086_o = n1085_o;
      12'b000000000010: n1086_o = n1085_o;
      12'b000000000001: n1086_o = n1085_o;
      default: n1086_o = n1085_o;
    endcase
  assign n1087_o = m_x[51:39];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1088_o = n1087_o;
      12'b010000000000: n1088_o = n1087_o;
      12'b001000000000: n1088_o = n1087_o;
      12'b000100000000: n1088_o = n1087_o;
      12'b000010000000: n1088_o = n1087_o;
      12'b000001000000: n1088_o = n912_o;
      12'b000000100000: n1088_o = n1087_o;
      12'b000000010000: n1088_o = n1087_o;
      12'b000000001000: n1088_o = n1087_o;
      12'b000000000100: n1088_o = n1087_o;
      12'b000000000010: n1088_o = n1087_o;
      12'b000000000001: n1088_o = n1087_o;
      default: n1088_o = n1087_o;
    endcase
  assign n1089_o = m_x[64:52];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1090_o = n1089_o;
      12'b010000000000: n1090_o = n1089_o;
      12'b001000000000: n1090_o = n1089_o;
      12'b000100000000: n1090_o = n1089_o;
      12'b000010000000: n1090_o = n940_o;
      12'b000001000000: n1090_o = n1089_o;
      12'b000000100000: n1090_o = n1089_o;
      12'b000000010000: n1090_o = n1089_o;
      12'b000000001000: n1090_o = n1089_o;
      12'b000000000100: n1090_o = n1089_o;
      12'b000000000010: n1090_o = n1089_o;
      12'b000000000001: n1090_o = n1089_o;
      default: n1090_o = n1089_o;
    endcase
  assign n1091_o = m_x[77:65];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1092_o = n1091_o;
      12'b010000000000: n1092_o = n1091_o;
      12'b001000000000: n1092_o = n1091_o;
      12'b000100000000: n1092_o = n968_o;
      12'b000010000000: n1092_o = n1091_o;
      12'b000001000000: n1092_o = n1091_o;
      12'b000000100000: n1092_o = n1091_o;
      12'b000000010000: n1092_o = n1091_o;
      12'b000000001000: n1092_o = n1091_o;
      12'b000000000100: n1092_o = n1091_o;
      12'b000000000010: n1092_o = n1091_o;
      12'b000000000001: n1092_o = n1091_o;
      default: n1092_o = n1091_o;
    endcase
  assign n1093_o = m_x[90:78];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1094_o = n1093_o;
      12'b010000000000: n1094_o = n1093_o;
      12'b001000000000: n1094_o = n996_o;
      12'b000100000000: n1094_o = n1093_o;
      12'b000010000000: n1094_o = n1093_o;
      12'b000001000000: n1094_o = n1093_o;
      12'b000000100000: n1094_o = n1093_o;
      12'b000000010000: n1094_o = n1093_o;
      12'b000000001000: n1094_o = n1093_o;
      12'b000000000100: n1094_o = n1093_o;
      12'b000000000010: n1094_o = n1093_o;
      12'b000000000001: n1094_o = n1093_o;
      default: n1094_o = n1093_o;
    endcase
  assign n1095_o = m_x[103:91];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1096_o = n1095_o;
      12'b010000000000: n1096_o = n1024_o;
      12'b001000000000: n1096_o = n1095_o;
      12'b000100000000: n1096_o = n1095_o;
      12'b000010000000: n1096_o = n1095_o;
      12'b000001000000: n1096_o = n1095_o;
      12'b000000100000: n1096_o = n1095_o;
      12'b000000010000: n1096_o = n1095_o;
      12'b000000001000: n1096_o = n1095_o;
      12'b000000000100: n1096_o = n1095_o;
      12'b000000000010: n1096_o = n1095_o;
      12'b000000000001: n1096_o = n1095_o;
      default: n1096_o = n1095_o;
    endcase
  assign n1097_o = m_x[116:104];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1098_o = n1052_o;
      12'b010000000000: n1098_o = n1097_o;
      12'b001000000000: n1098_o = n1097_o;
      12'b000100000000: n1098_o = n1097_o;
      12'b000010000000: n1098_o = n1097_o;
      12'b000001000000: n1098_o = n1097_o;
      12'b000000100000: n1098_o = n1097_o;
      12'b000000010000: n1098_o = n1097_o;
      12'b000000001000: n1098_o = n1097_o;
      12'b000000000100: n1098_o = n1097_o;
      12'b000000000010: n1098_o = n1097_o;
      12'b000000000001: n1098_o = n1097_o;
      default: n1098_o = n1097_o;
    endcase
  assign n1099_o = m_x[129:117];
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1100_o = n1053_o;
      12'b010000000000: n1100_o = n1099_o;
      12'b001000000000: n1100_o = n1099_o;
      12'b000100000000: n1100_o = n1099_o;
      12'b000010000000: n1100_o = n1099_o;
      12'b000001000000: n1100_o = n1099_o;
      12'b000000100000: n1100_o = n1099_o;
      12'b000000010000: n1100_o = n1099_o;
      12'b000000001000: n1100_o = n1099_o;
      12'b000000000100: n1100_o = n1099_o;
      12'b000000000010: n1100_o = n1099_o;
      12'b000000000001: n1100_o = n1099_o;
      default: n1100_o = n1099_o;
    endcase
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1101_o = m_previous_energy;
      12'b010000000000: n1101_o = m_previous_energy;
      12'b001000000000: n1101_o = m_previous_energy;
      12'b000100000000: n1101_o = m_previous_energy;
      12'b000010000000: n1101_o = m_previous_energy;
      12'b000001000000: n1101_o = m_previous_energy;
      12'b000000100000: n1101_o = m_previous_energy;
      12'b000000010000: n1101_o = m_previous_energy;
      12'b000000001000: n1101_o = m_previous_energy;
      12'b000000000100: n1101_o = m_previous_energy;
      12'b000000000010: n1101_o = m_current_energy;
      12'b000000000001: n1101_o = m_previous_energy;
      default: n1101_o = m_previous_energy;
    endcase
  /* TMS5220.vhd:588:33  */
  always @*
    case (n1058_o)
      12'b100000000000: n1102_o = n1055_o;
      12'b010000000000: n1102_o = this_sample;
      12'b001000000000: n1102_o = this_sample;
      12'b000100000000: n1102_o = this_sample;
      12'b000010000000: n1102_o = this_sample;
      12'b000001000000: n1102_o = this_sample;
      12'b000000100000: n1102_o = this_sample;
      12'b000000010000: n1102_o = this_sample;
      12'b000000001000: n1102_o = this_sample;
      12'b000000000100: n1102_o = this_sample;
      12'b000000000010: n1102_o = this_sample;
      12'b000000000001: n1102_o = this_sample;
      default: n1102_o = this_sample;
    endcase
  assign n1103_o = {n1080_o, n1078_o, n1076_o, n1074_o, n1072_o, n1070_o, n1068_o, n1066_o, n1064_o, n1062_o, n1060_o};
  /* TMS5220.vhd:586:25  */
  assign n1104_o = n775_o ? n1103_o : m_u;
  assign n1105_o = {n1100_o, n1098_o, n1096_o, n1094_o, n1092_o, n1090_o, n1088_o, n1086_o, n1084_o, n1082_o};
  /* TMS5220.vhd:586:25  */
  assign n1106_o = n775_o ? n1105_o : m_x;
  /* TMS5220.vhd:586:25  */
  assign n1107_o = n775_o ? n1101_o : m_previous_energy;
  /* TMS5220.vhd:586:25  */
  assign n1108_o = n775_o ? n1102_o : this_sample;
  /* TMS5220.vhd:582:25  */
  assign n1110_o = m_rst ? 143'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000 : n1104_o;
  /* TMS5220.vhd:582:25  */
  assign n1112_o = m_rst ? 130'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000 : n1106_o;
  /* TMS5220.vhd:582:25  */
  assign n1114_o = m_rst ? 14'b00000000000000 : n1107_o;
  /* TMS5220.vhd:582:25  */
  assign n1115_o = m_rst ? this_sample : n1108_o;
  /* TMS5220.vhd:635:59  */
  assign n1127_o = ~m_wsn;
  /* TMS5220.vhd:635:48  */
  assign n1128_o = n1127_o & m_wsn_last;
  /* TMS5220.vhd:635:66  */
  assign n1129_o = m_rsn & n1128_o;
  /* TMS5220.vhd:639:44  */
  assign n1130_o = ~m_ddis;
  /* TMS5220.vhd:642:51  */
  assign n1131_o = m_dbi[6:4];
  /* TMS5220.vhd:643:49  */
  assign n1133_o = n1131_o == 3'b000;
  /* TMS5220.vhd:644:49  */
  assign n1135_o = n1131_o == 3'b001;
  /* TMS5220.vhd:646:49  */
  assign n1137_o = n1131_o == 3'b010;
  /* TMS5220.vhd:647:49  */
  assign n1139_o = n1131_o == 3'b011;
  /* TMS5220.vhd:648:49  */
  assign n1141_o = n1131_o == 3'b100;
  /* TMS5220.vhd:649:49  */
  assign n1143_o = n1131_o == 3'b101;
  /* TMS5220.vhd:650:49  */
  assign n1145_o = n1131_o == 3'b110;
  /* TMS5220.vhd:652:49  */
  assign n1147_o = n1131_o == 3'b111;
  assign n1148_o = {n1147_o, n1145_o, n1143_o, n1141_o, n1139_o, n1137_o, n1135_o, n1133_o};
  /* TMS5220.vhd:642:41  */
  always @*
    case (n1148_o)
      8'b10000000: n1151_o = 1'b0;
      8'b01000000: n1151_o = 1'b0;
      8'b00100000: n1151_o = 1'b0;
      8'b00010000: n1151_o = 1'b0;
      8'b00001000: n1151_o = 1'b0;
      8'b00000100: n1151_o = 1'b0;
      8'b00000010: n1151_o = 1'b1;
      8'b00000001: n1151_o = 1'b0;
      default: n1151_o = 1'b0;
    endcase
  /* TMS5220.vhd:642:41  */
  always @*
    case (n1148_o)
      8'b10000000: n1154_o = 1'b1;
      8'b01000000: n1154_o = 1'b0;
      8'b00100000: n1154_o = 1'b0;
      8'b00010000: n1154_o = 1'b0;
      8'b00001000: n1154_o = 1'b0;
      8'b00000100: n1154_o = 1'b0;
      8'b00000010: n1154_o = 1'b0;
      8'b00000001: n1154_o = 1'b0;
      default: n1154_o = 1'b0;
    endcase
  /* TMS5220.vhd:642:41  */
  always @*
    case (n1148_o)
      8'b10000000: n1157_o = 1'b0;
      8'b01000000: n1157_o = 1'b1;
      8'b00100000: n1157_o = 1'b0;
      8'b00010000: n1157_o = 1'b0;
      8'b00001000: n1157_o = 1'b0;
      8'b00000100: n1157_o = 1'b0;
      8'b00000010: n1157_o = 1'b0;
      8'b00000001: n1157_o = 1'b0;
      default: n1157_o = 1'b0;
    endcase
  /* TMS5220.vhd:639:33  */
  assign n1159_o = n1130_o ? n1151_o : 1'b0;
  /* TMS5220.vhd:639:33  */
  assign n1162_o = n1130_o ? n1154_o : 1'b0;
  /* TMS5220.vhd:639:33  */
  assign n1165_o = n1130_o ? n1157_o : 1'b0;
  /* TMS5220.vhd:634:17  */
  assign n1170_o = n1129_o & m_ena;
  /* TMS5220.vhd:634:17  */
  assign n1171_o = n1129_o & m_ena;
  /* TMS5220.vhd:634:17  */
  assign n1172_o = n1129_o & m_ena;
  /* TMS5220.vhd:667:75  */
  assign n1179_o = ~m_talkd;
  /* TMS5220.vhd:667:64  */
  assign n1180_o = n1179_o & m_talkd_last;
  /* TMS5220.vhd:667:42  */
  assign n1181_o = m_rst | n1180_o;
  /* TMS5220.vhd:669:25  */
  assign n1183_o = m_sxt_cmd ? 1'b1 : m_ddis;
  /* TMS5220.vhd:667:25  */
  assign n1185_o = n1181_o ? 1'b0 : n1183_o;
  /* TMS5220.vhd:682:56  */
  assign n1193_o = {29'b0, m_ic};  //  uext
  /* TMS5220.vhd:682:56  */
  assign n1195_o = n1193_o == 32'b00000000000000000000000000000000;
  /* TMS5220.vhd:682:46  */
  assign n1196_o = n1195_o & m_cyca;
  /* TMS5220.vhd:682:71  */
  assign n1197_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:682:71  */
  assign n1199_o = n1197_o == 32'b00000000000000000000000000001100;
  /* TMS5220.vhd:682:61  */
  assign n1200_o = n1199_o & n1196_o;
  /* TMS5220.vhd:682:86  */
  assign n1201_o = {27'b0, m_t};  //  uext
  /* TMS5220.vhd:682:86  */
  assign n1203_o = n1201_o == 32'b00000000000000000000000000010011;
  /* TMS5220.vhd:682:77  */
  assign n1204_o = n1203_o & n1200_o;
  /* TMS5220.vhd:682:102  */
  assign n1205_o = m_phi[2];
  /* TMS5220.vhd:682:106  */
  assign n1206_o = ~n1205_o;
  /* TMS5220.vhd:682:92  */
  assign n1207_o = n1206_o & n1204_o;
  /* TMS5220.vhd:682:113  */
  assign n1208_o = m_talkd & n1207_o;
  /* TMS5220.vhd:684:50  */
  assign n1209_o = ~m_oldp;
  /* TMS5220.vhd:684:88  */
  assign n1210_o = {25'b0, tmp_new_frame_pitch_idx};  //  uext
  /* TMS5220.vhd:684:88  */
  assign n1212_o = n1210_o == 32'b00000000000000000000000000000000;
  /* TMS5220.vhd:684:57  */
  assign n1213_o = n1212_o & n1209_o;
  /* TMS5220.vhd:685:87  */
  assign n1214_o = {25'b0, tmp_new_frame_pitch_idx};  //  uext
  /* TMS5220.vhd:685:87  */
  assign n1216_o = n1214_o != 32'b00000000000000000000000000000000;
  /* TMS5220.vhd:685:57  */
  assign n1217_o = n1216_o & m_oldp;
  /* TMS5220.vhd:684:94  */
  assign n1218_o = n1213_o | n1217_o;
  /* TMS5220.vhd:686:87  */
  assign n1219_o = {28'b0, tmp_new_frame_energy_idx};  //  uext
  /* TMS5220.vhd:686:87  */
  assign n1221_o = n1219_o != 32'b00000000000000000000000000000000;
  /* TMS5220.vhd:686:57  */
  assign n1222_o = n1221_o & m_olde;
  /* TMS5220.vhd:685:94  */
  assign n1223_o = n1218_o | n1222_o;
  /* TMS5220.vhd:687:88  */
  assign n1224_o = {28'b0, tmp_new_frame_energy_idx};  //  uext
  /* TMS5220.vhd:687:88  */
  assign n1226_o = n1224_o == 32'b00000000000000000000000000000000;
  /* TMS5220.vhd:687:57  */
  assign n1227_o = n1226_o & m_oldp;
  /* TMS5220.vhd:686:94  */
  assign n1228_o = n1223_o | n1227_o;
  /* TMS5220.vhd:683:33  */
  assign n1231_o = n1228_o ? 1'b1 : 1'b0;
  /* TMS5220.vhd:682:25  */
  assign n1232_o = n1208_o ? n1231_o : m_inhibit;
  /* TMS5220.vhd:680:25  */
  assign n1234_o = m_rst ? 1'b1 : n1232_o;
  /* TMS5220.vhd:702:54  */
  assign n1240_o = ~m_ddis;
  /* TMS5220.vhd:702:76  */
  assign n1242_o = $unsigned(m_sxt_cmd) <= $unsigned(1'b1);
  /* TMS5220.vhd:702:61  */
  assign n1243_o = n1242_o & n1240_o;
  /* TMS5220.vhd:702:42  */
  assign n1244_o = m_rst | n1243_o;
  /* TMS5220.vhd:703:64  */
  assign n1245_o = ~m_wsn;
  /* TMS5220.vhd:703:53  */
  assign n1246_o = n1245_o & m_wsn_last;
  /* TMS5220.vhd:703:71  */
  assign n1247_o = m_rsn & n1246_o;
  /* TMS5220.vhd:703:89  */
  assign n1248_o = m_ddis & n1247_o;
  /* TMS5220.vhd:703:120  */
  assign n1249_o = ~m_spen;
  /* TMS5220.vhd:703:108  */
  assign n1250_o = n1249_o & n1248_o;
  /* TMS5220.vhd:703:143  */
  assign n1251_o = {24'b0, m_fifo_ptr};  //  uext
  /* TMS5220.vhd:703:143  */
  assign n1253_o = $signed(n1251_o) > $signed(32'b00000000000000000000000001000000);
  /* TMS5220.vhd:703:127  */
  assign n1254_o = n1253_o & n1250_o;
  /* TMS5220.vhd:703:165  */
  assign n1255_o = {24'b0, m_fifo_ptr};  //  uext
  /* TMS5220.vhd:703:165  */
  assign n1257_o = $signed(n1255_o) < $signed(32'b00000000000000000000000001001001);
  /* TMS5220.vhd:703:149  */
  assign n1258_o = n1257_o & n1254_o;
  /* TMS5220.vhd:702:85  */
  assign n1259_o = n1244_o | n1258_o;
  /* TMS5220.vhd:702:25  */
  assign n1261_o = n1259_o ? 1'b1 : m_zpar;
  /* TMS5220.vhd:702:25  */
  assign n1263_o = n1259_o ? 1'b1 : m_uv_zpar;
  /* TMS5220.vhd:708:53  */
  assign n1264_o = {29'b0, m_ic};  //  uext
  /* TMS5220.vhd:708:53  */
  assign n1266_o = n1264_o == 32'b00000000000000000000000000000000;
  /* TMS5220.vhd:708:43  */
  assign n1267_o = n1266_o & m_cyca;
  /* TMS5220.vhd:708:68  */
  assign n1268_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:708:68  */
  assign n1270_o = n1268_o == 32'b00000000000000000000000000001100;
  /* TMS5220.vhd:708:58  */
  assign n1271_o = n1270_o & n1267_o;
  /* TMS5220.vhd:708:83  */
  assign n1272_o = {27'b0, m_t};  //  uext
  /* TMS5220.vhd:708:83  */
  assign n1274_o = n1272_o == 32'b00000000000000000000000000010011;
  /* TMS5220.vhd:708:74  */
  assign n1275_o = n1274_o & n1271_o;
  /* TMS5220.vhd:708:99  */
  assign n1276_o = m_phi[2];
  /* TMS5220.vhd:708:103  */
  assign n1277_o = ~n1276_o;
  /* TMS5220.vhd:708:89  */
  assign n1278_o = n1277_o & n1275_o;
  /* TMS5220.vhd:708:110  */
  assign n1279_o = m_talkd & n1278_o;
  /* TMS5220.vhd:710:61  */
  assign n1280_o = {25'b0, tmp_new_frame_pitch_idx};  //  uext
  /* TMS5220.vhd:710:61  */
  assign n1282_o = n1280_o == 32'b00000000000000000000000000000000;
  /* TMS5220.vhd:710:96  */
  assign n1283_o = {28'b0, tmp_new_frame_energy_idx};  //  uext
  /* TMS5220.vhd:710:96  */
  assign n1285_o = n1283_o != 32'b00000000000000000000000000000000;
  /* TMS5220.vhd:710:66  */
  assign n1286_o = n1285_o & n1282_o;
  /* TMS5220.vhd:710:132  */
  assign n1287_o = {28'b0, tmp_new_frame_energy_idx};  //  uext
  /* TMS5220.vhd:710:132  */
  assign n1289_o = n1287_o != 32'b00000000000000000000000000001111;
  /* TMS5220.vhd:710:102  */
  assign n1290_o = n1289_o & n1286_o;
  /* TMS5220.vhd:710:33  */
  assign n1293_o = n1290_o ? 1'b1 : 1'b0;
  /* TMS5220.vhd:708:25  */
  assign n1295_o = n1279_o ? 1'b0 : n1261_o;
  /* TMS5220.vhd:708:25  */
  assign n1296_o = n1279_o ? n1293_o : n1263_o;
  /* TMS5220.vhd:727:54  */
  assign n1304_o = ~m_ddis;
  /* TMS5220.vhd:727:76  */
  assign n1306_o = $unsigned(m_sxt_cmd) <= $unsigned(1'b1);
  /* TMS5220.vhd:727:61  */
  assign n1307_o = n1306_o & n1304_o;
  /* TMS5220.vhd:727:42  */
  assign n1308_o = m_rst | n1307_o;
  /* TMS5220.vhd:731:46  */
  assign n1309_o = m_wsn_last & m_ddis;
  /* TMS5220.vhd:731:80  */
  assign n1310_o = ~m_wsn;
  /* TMS5220.vhd:731:69  */
  assign n1311_o = n1310_o & n1309_o;
  /* TMS5220.vhd:731:87  */
  assign n1312_o = m_rsn & n1311_o;
  /* TMS5220.vhd:731:121  */
  assign n1313_o = {24'b0, m_fifo_ptr};  //  uext
  /* TMS5220.vhd:731:121  */
  assign n1315_o = $signed(n1313_o) > $signed(32'b00000000000000000000000000000111);
  /* TMS5220.vhd:731:105  */
  assign n1316_o = n1315_o & n1312_o;
  /* TMS5220.vhd:732:50  */
  assign n1317_o = m_dbi[0];
  /* TMS5220.vhd:732:59  */
  assign n1318_o = m_dbi[1];
  /* TMS5220.vhd:732:53  */
  assign n1319_o = {n1317_o, n1318_o};
  /* TMS5220.vhd:732:68  */
  assign n1320_o = m_dbi[2];
  /* TMS5220.vhd:732:62  */
  assign n1321_o = {n1319_o, n1320_o};
  /* TMS5220.vhd:732:77  */
  assign n1322_o = m_dbi[3];
  /* TMS5220.vhd:732:71  */
  assign n1323_o = {n1321_o, n1322_o};
  /* TMS5220.vhd:732:86  */
  assign n1324_o = m_dbi[4];
  /* TMS5220.vhd:732:80  */
  assign n1325_o = {n1323_o, n1324_o};
  /* TMS5220.vhd:732:95  */
  assign n1326_o = m_dbi[5];
  /* TMS5220.vhd:732:89  */
  assign n1327_o = {n1325_o, n1326_o};
  /* TMS5220.vhd:732:104  */
  assign n1328_o = m_dbi[6];
  /* TMS5220.vhd:732:98  */
  assign n1329_o = {n1327_o, n1328_o};
  /* TMS5220.vhd:732:113  */
  assign n1330_o = m_dbi[7];
  /* TMS5220.vhd:732:107  */
  assign n1331_o = {n1329_o, n1330_o};
  /* TMS5220.vhd:731:25  */
  assign n1333_o = n1316_o ? 1'b1 : m_wr_pending;
  /* TMS5220.vhd:731:25  */
  assign n1334_o = n1316_o ? n1331_o : m_wr_reg;
  /* TMS5220.vhd:727:25  */
  assign n1336_o = n1308_o ? 8'b10000000 : m_fifo_ptr;
  /* TMS5220.vhd:727:25  */
  assign n1337_o = n1308_o ? m_wr_pending : n1333_o;
  /* TMS5220.vhd:727:25  */
  assign n1338_o = n1308_o ? m_wr_reg : n1334_o;
  /* TMS5220.vhd:727:25  */
  assign n1340_o = n1308_o ? 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000 : m_fifo;
  /* TMS5220.vhd:736:54  */
  assign n1341_o = ~m_ddis;
  /* TMS5220.vhd:736:76  */
  assign n1343_o = $unsigned(m_sxt_cmd) <= $unsigned(1'b1);
  /* TMS5220.vhd:736:61  */
  assign n1344_o = n1343_o & n1341_o;
  /* TMS5220.vhd:736:42  */
  assign n1345_o = m_rst | n1344_o;
  /* TMS5220.vhd:737:64  */
  assign n1346_o = ~m_wsn;
  /* TMS5220.vhd:737:53  */
  assign n1347_o = n1346_o & m_wsn_last;
  /* TMS5220.vhd:737:71  */
  assign n1348_o = m_rsn & n1347_o;
  /* TMS5220.vhd:737:89  */
  assign n1349_o = m_ddis & n1348_o;
  /* TMS5220.vhd:737:120  */
  assign n1350_o = ~m_spen;
  /* TMS5220.vhd:737:108  */
  assign n1351_o = n1350_o & n1349_o;
  /* TMS5220.vhd:737:143  */
  assign n1352_o = {24'b0, m_fifo_ptr};  //  uext
  /* TMS5220.vhd:737:143  */
  assign n1354_o = $signed(n1352_o) > $signed(32'b00000000000000000000000001000000);
  /* TMS5220.vhd:737:127  */
  assign n1355_o = n1354_o & n1351_o;
  /* TMS5220.vhd:737:165  */
  assign n1356_o = {24'b0, m_fifo_ptr};  //  uext
  /* TMS5220.vhd:737:165  */
  assign n1358_o = $signed(n1356_o) < $signed(32'b00000000000000000000000001001001);
  /* TMS5220.vhd:737:149  */
  assign n1359_o = n1358_o & n1355_o;
  /* TMS5220.vhd:736:85  */
  assign n1360_o = n1345_o | n1359_o;
  /* TMS5220.vhd:745:56  */
  assign n1361_o = {29'b0, m_ic};  //  uext
  /* TMS5220.vhd:745:56  */
  assign n1363_o = n1361_o == 32'b00000000000000000000000000000000;
  /* TMS5220.vhd:745:46  */
  assign n1364_o = n1363_o & m_cyca;
  /* TMS5220.vhd:745:70  */
  assign n1365_o = {27'b0, m_t};  //  uext
  /* TMS5220.vhd:745:70  */
  assign n1367_o = n1365_o == 32'b00000000000000000000000000010011;
  /* TMS5220.vhd:745:61  */
  assign n1368_o = n1367_o & n1364_o;
  /* TMS5220.vhd:745:86  */
  assign n1369_o = m_phi[2];
  /* TMS5220.vhd:745:90  */
  assign n1370_o = ~n1369_o;
  /* TMS5220.vhd:745:76  */
  assign n1371_o = n1370_o & n1368_o;
  /* TMS5220.vhd:745:97  */
  assign n1372_o = m_talkd & n1371_o;
  /* TMS5220.vhd:749:64  */
  assign n1373_o = {24'b0, m_fifo_ptr};  //  uext
  /* TMS5220.vhd:749:64  */
  assign n1375_o = $signed(n1373_o) <= $signed(32'b00000000000000000000000001111100);
  /* TMS5220.vhd:750:82  */
  assign n1376_o = {24'b0, m_fifo_ptr};  //  uext
  /* TMS5220.vhd:750:82  */
  assign n1378_o = n1376_o + 32'b00000000000000000000000000000100;
  /* TMS5220.vhd:750:71  */
  assign n1379_o = n1378_o[7:0];  // trunc
  /* TMS5220.vhd:751:73  */
  assign n1380_o = m_fifo[123:0];
  /* TMS5220.vhd:751:107  */
  assign n1382_o = {n1380_o, 4'b0000};
  /* TMS5220.vhd:752:111  */
  assign n1383_o = m_fifo[127:124];
  /* TMS5220.vhd:754:70  */
  assign n1385_o = m_fifo[127:124];
  /* TMS5220.vhd:754:112  */
  assign n1387_o = n1385_o == 4'b0000;
  /* TMS5220.vhd:756:70  */
  assign n1388_o = m_fifo[127:124];
  /* TMS5220.vhd:756:112  */
  assign n1390_o = n1388_o == 4'b1111;
  /* TMS5220.vhd:756:57  */
  assign n1392_o = n1390_o ? m_new_frame_voiced : 1'b1;
  /* TMS5220.vhd:756:57  */
  assign n1394_o = n1390_o ? m_new_frame_zero : 1'b0;
  /* TMS5220.vhd:756:57  */
  assign n1397_o = n1390_o ? 1'b1 : 1'b0;
  /* TMS5220.vhd:754:57  */
  assign n1398_o = n1387_o ? m_new_frame_voiced : n1392_o;
  /* TMS5220.vhd:754:57  */
  assign n1400_o = n1387_o ? 1'b1 : n1394_o;
  /* TMS5220.vhd:754:57  */
  assign n1401_o = n1387_o ? m_new_frame_stop : n1397_o;
  /* TMS5220.vhd:749:49  */
  assign n1402_o = n1375_o ? n1379_o : n1336_o;
  /* TMS5220.vhd:749:49  */
  assign n1403_o = n1375_o ? n1383_o : tmp_new_frame_energy_idx;
  /* TMS5220.vhd:749:49  */
  assign n1406_o = n1375_o ? 1'b0 : 1'b1;
  /* TMS5220.vhd:749:49  */
  assign n1407_o = n1375_o ? n1398_o : m_new_frame_voiced;
  /* TMS5220.vhd:749:49  */
  assign n1408_o = n1375_o ? n1400_o : m_new_frame_zero;
  /* TMS5220.vhd:749:49  */
  assign n1409_o = n1375_o ? n1401_o : m_new_frame_stop;
  /* TMS5220.vhd:749:49  */
  assign n1410_o = n1375_o ? n1382_o : n1340_o;
  /* TMS5220.vhd:748:41  */
  assign n1412_o = m_pc == 4'b0000;
  /* TMS5220.vhd:767:71  */
  assign n1413_o = ~m_new_frame_zero;
  /* TMS5220.vhd:767:100  */
  assign n1414_o = ~m_new_frame_stop;
  /* TMS5220.vhd:767:78  */
  assign n1415_o = n1414_o & n1413_o;
  /* TMS5220.vhd:768:72  */
  assign n1416_o = {24'b0, m_fifo_ptr};  //  uext
  /* TMS5220.vhd:768:72  */
  assign n1418_o = $signed(n1416_o) <= $signed(32'b00000000000000000000000001111001);
  /* TMS5220.vhd:769:90  */
  assign n1419_o = {24'b0, m_fifo_ptr};  //  uext
  /* TMS5220.vhd:769:90  */
  assign n1421_o = n1419_o + 32'b00000000000000000000000000000110;
  /* TMS5220.vhd:769:99  */
  assign n1423_o = n1421_o + 32'b00000000000000000000000000000001;
  /* TMS5220.vhd:769:79  */
  assign n1424_o = n1423_o[7:0];  // trunc
  /* TMS5220.vhd:770:81  */
  assign n1425_o = m_fifo[120:0];
  /* TMS5220.vhd:770:124  */
  assign n1427_o = {n1425_o, 7'b0000000};
  /* TMS5220.vhd:771:93  */
  assign n1428_o = m_fifo[127];
  /* TMS5220.vhd:772:118  */
  assign n1429_o = m_fifo[126:121];
  /* TMS5220.vhd:772:92  */
  assign n1431_o = {1'b0, n1429_o};  //  uext
  /* TMS5220.vhd:773:75  */
  assign n1432_o = m_fifo[126:121];
  /* TMS5220.vhd:773:135  */
  assign n1434_o = n1432_o == 6'b000000;
  /* TMS5220.vhd:767:49  */
  assign n1436_o = n1452_o ? 1'b0 : m_new_frame_voiced;
  /* TMS5220.vhd:767:49  */
  assign n1438_o = n1453_o ? 1'b1 : m_new_frame_unvoiced;
  /* TMS5220.vhd:767:49  */
  assign n1439_o = n1448_o ? n1424_o : n1336_o;
  /* TMS5220.vhd:767:49  */
  assign n1440_o = n1449_o ? n1431_o : tmp_new_frame_pitch_idx;
  /* TMS5220.vhd:768:57  */
  assign n1443_o = n1418_o ? 1'b0 : 1'b1;
  /* TMS5220.vhd:768:57  */
  assign n1444_o = n1434_o & n1418_o;
  /* TMS5220.vhd:768:57  */
  assign n1445_o = n1434_o & n1418_o;
  /* TMS5220.vhd:767:49  */
  assign n1446_o = n1454_o ? n1428_o : m_new_frame_repeat;
  /* TMS5220.vhd:767:49  */
  assign n1447_o = n1455_o ? n1427_o : n1340_o;
  /* TMS5220.vhd:767:49  */
  assign n1448_o = n1418_o & n1415_o;
  /* TMS5220.vhd:767:49  */
  assign n1449_o = n1418_o & n1415_o;
  /* TMS5220.vhd:767:49  */
  assign n1451_o = n1415_o ? n1443_o : 1'b0;
  /* TMS5220.vhd:767:49  */
  assign n1452_o = n1444_o & n1415_o;
  /* TMS5220.vhd:767:49  */
  assign n1453_o = n1445_o & n1415_o;
  /* TMS5220.vhd:767:49  */
  assign n1454_o = n1418_o & n1415_o;
  /* TMS5220.vhd:767:49  */
  assign n1455_o = n1418_o & n1415_o;
  /* TMS5220.vhd:766:41  */
  assign n1457_o = m_pc == 4'b0001;
  /* TMS5220.vhd:783:73  */
  assign n1458_o = ~m_new_frame_repeat;
  /* TMS5220.vhd:783:112  */
  assign n1459_o = m_new_frame_voiced | m_new_frame_unvoiced;
  /* TMS5220.vhd:783:80  */
  assign n1460_o = n1459_o & n1458_o;
  /* TMS5220.vhd:784:72  */
  assign n1461_o = {24'b0, m_fifo_ptr};  //  uext
  /* TMS5220.vhd:784:98  */
  assign n1462_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:784:98  */
  assign n1464_o = n1462_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:784:98  */
  assign n1465_o = n1464_o[3:0];  // trunc
  /* TMS5220.vhd:784:98  */
  assign n1467_o = 4'b1001 - n1465_o;
  /* TMS5220.vhd:784:85  */
  assign n1471_o = {29'b0, n2273_o};  //  uext
  /* TMS5220.vhd:784:85  */
  assign n1473_o = 32'b00000000000000000000000010000000 - n1471_o;
  /* TMS5220.vhd:784:72  */
  assign n1474_o = $signed(n1461_o) <= $signed(n1473_o);
  /* TMS5220.vhd:785:90  */
  assign n1475_o = {24'b0, m_fifo_ptr};  //  uext
  /* TMS5220.vhd:785:103  */
  assign n1476_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:785:103  */
  assign n1478_o = n1476_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:785:103  */
  assign n1479_o = n1478_o[3:0];  // trunc
  /* TMS5220.vhd:785:103  */
  assign n1481_o = 4'b1001 - n1479_o;
  /* TMS5220.vhd:785:90  */
  assign n1485_o = {29'b0, n2293_o};  //  uext
  /* TMS5220.vhd:785:90  */
  assign n1486_o = n1475_o + n1485_o;
  /* TMS5220.vhd:785:79  */
  assign n1487_o = n1486_o[7:0];  // trunc
  /* TMS5220.vhd:787:81  */
  assign n1488_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:787:81  */
  assign n1490_o = n1488_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:787:81  */
  assign n1491_o = n1490_o[3:0];  // trunc
  /* TMS5220.vhd:787:81  */
  assign n1493_o = 4'b1001 - n1491_o;
  /* TMS5220.vhd:789:97  */
  assign n1497_o = m_fifo[122:0];
  /* TMS5220.vhd:789:126  */
  assign n1499_o = {n1497_o, 5'b00000};
  /* TMS5220.vhd:790:105  */
  assign n1500_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:790:105  */
  assign n1502_o = n1500_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:790:105  */
  assign n1503_o = n1502_o[3:0];  // trunc
  /* TMS5220.vhd:790:105  */
  assign n1505_o = 4'b1001 - n1503_o;
  /* TMS5220.vhd:790:138  */
  assign n1507_o = m_fifo[127:123];
  /* TMS5220.vhd:788:73  */
  assign n1511_o = n2313_o == 3'b101;
  /* TMS5220.vhd:792:97  */
  assign n1512_o = m_fifo[123:0];
  /* TMS5220.vhd:792:126  */
  assign n1514_o = {n1512_o, 4'b0000};
  /* TMS5220.vhd:793:105  */
  assign n1515_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:793:105  */
  assign n1517_o = n1515_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:793:105  */
  assign n1518_o = n1517_o[3:0];  // trunc
  /* TMS5220.vhd:793:105  */
  assign n1520_o = 4'b1001 - n1518_o;
  /* TMS5220.vhd:793:138  */
  assign n1522_o = m_fifo[127:124];
  /* TMS5220.vhd:793:112  */
  assign n1524_o = {1'b0, n1522_o};  //  uext
  /* TMS5220.vhd:791:73  */
  assign n1527_o = n2313_o == 3'b100;
  /* TMS5220.vhd:795:97  */
  assign n1528_o = m_fifo[124:0];
  /* TMS5220.vhd:795:126  */
  assign n1530_o = {n1528_o, 3'b000};
  /* TMS5220.vhd:796:105  */
  assign n1531_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:796:105  */
  assign n1533_o = n1531_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:796:105  */
  assign n1534_o = n1533_o[3:0];  // trunc
  /* TMS5220.vhd:796:105  */
  assign n1536_o = 4'b1001 - n1534_o;
  /* TMS5220.vhd:796:138  */
  assign n1538_o = m_fifo[127:125];
  /* TMS5220.vhd:796:112  */
  assign n1540_o = {2'b0, n1538_o};  //  uext
  assign n1542_o = {n1527_o, n1511_o};
  /* TMS5220.vhd:787:65  */
  always @*
    case (n1542_o)
      2'b10: n1543_o = n2407_o;
      2'b01: n1543_o = n2360_o;
      default: n1543_o = n2454_o;
    endcase
  /* TMS5220.vhd:787:65  */
  always @*
    case (n1542_o)
      2'b10: n1544_o = n1514_o;
      2'b01: n1544_o = n1499_o;
      default: n1544_o = n1530_o;
    endcase
  /* TMS5220.vhd:783:49  */
  assign n1545_o = n1551_o ? n1487_o : n1336_o;
  /* TMS5220.vhd:783:49  */
  assign n1546_o = n1552_o ? n1543_o : tmp_new_frame_k_idx;
  /* TMS5220.vhd:784:57  */
  assign n1549_o = n1474_o ? 1'b0 : 1'b1;
  /* TMS5220.vhd:783:49  */
  assign n1550_o = n1555_o ? n1544_o : n1340_o;
  /* TMS5220.vhd:783:49  */
  assign n1551_o = n1474_o & n1460_o;
  /* TMS5220.vhd:783:49  */
  assign n1552_o = n1474_o & n1460_o;
  /* TMS5220.vhd:783:49  */
  assign n1554_o = n1460_o ? n1549_o : 1'b0;
  /* TMS5220.vhd:783:49  */
  assign n1555_o = n1474_o & n1460_o;
  /* TMS5220.vhd:782:41  */
  assign n1558_o = $unsigned(m_pc) >= $unsigned(4'b0010);
  /* TMS5220.vhd:782:41  */
  assign n1559_o = $unsigned(m_pc) <= $unsigned(4'b0101);
  /* TMS5220.vhd:782:41  */
  assign n1560_o = n1558_o & n1559_o;
  /* TMS5220.vhd:804:73  */
  assign n1561_o = ~m_new_frame_repeat;
  /* TMS5220.vhd:804:80  */
  assign n1562_o = m_new_frame_voiced & n1561_o;
  /* TMS5220.vhd:805:72  */
  assign n1563_o = {24'b0, m_fifo_ptr};  //  uext
  /* TMS5220.vhd:805:98  */
  assign n1564_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:805:98  */
  assign n1566_o = n1564_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:805:98  */
  assign n1567_o = n1566_o[3:0];  // trunc
  /* TMS5220.vhd:805:98  */
  assign n1569_o = 4'b1001 - n1567_o;
  /* TMS5220.vhd:805:85  */
  assign n1573_o = {29'b0, n2474_o};  //  uext
  /* TMS5220.vhd:805:85  */
  assign n1575_o = 32'b00000000000000000000000010000000 - n1573_o;
  /* TMS5220.vhd:805:72  */
  assign n1576_o = $signed(n1563_o) <= $signed(n1575_o);
  /* TMS5220.vhd:806:90  */
  assign n1577_o = {24'b0, m_fifo_ptr};  //  uext
  /* TMS5220.vhd:806:103  */
  assign n1578_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:806:103  */
  assign n1580_o = n1578_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:806:103  */
  assign n1581_o = n1580_o[3:0];  // trunc
  /* TMS5220.vhd:806:103  */
  assign n1583_o = 4'b1001 - n1581_o;
  /* TMS5220.vhd:806:90  */
  assign n1587_o = {29'b0, n2494_o};  //  uext
  /* TMS5220.vhd:806:90  */
  assign n1588_o = n1577_o + n1587_o;
  /* TMS5220.vhd:806:79  */
  assign n1589_o = n1588_o[7:0];  // trunc
  /* TMS5220.vhd:808:81  */
  assign n1590_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:808:81  */
  assign n1592_o = n1590_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:808:81  */
  assign n1593_o = n1592_o[3:0];  // trunc
  /* TMS5220.vhd:808:81  */
  assign n1595_o = 4'b1001 - n1593_o;
  /* TMS5220.vhd:810:97  */
  assign n1599_o = m_fifo[122:0];
  /* TMS5220.vhd:810:126  */
  assign n1601_o = {n1599_o, 5'b00000};
  /* TMS5220.vhd:811:105  */
  assign n1602_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:811:105  */
  assign n1604_o = n1602_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:811:105  */
  assign n1605_o = n1604_o[3:0];  // trunc
  /* TMS5220.vhd:811:105  */
  assign n1607_o = 4'b1001 - n1605_o;
  /* TMS5220.vhd:811:138  */
  assign n1609_o = m_fifo[127:123];
  /* TMS5220.vhd:809:73  */
  assign n1613_o = n2514_o == 3'b101;
  /* TMS5220.vhd:813:97  */
  assign n1614_o = m_fifo[123:0];
  /* TMS5220.vhd:813:126  */
  assign n1616_o = {n1614_o, 4'b0000};
  /* TMS5220.vhd:814:105  */
  assign n1617_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:814:105  */
  assign n1619_o = n1617_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:814:105  */
  assign n1620_o = n1619_o[3:0];  // trunc
  /* TMS5220.vhd:814:105  */
  assign n1622_o = 4'b1001 - n1620_o;
  /* TMS5220.vhd:814:138  */
  assign n1624_o = m_fifo[127:124];
  /* TMS5220.vhd:814:112  */
  assign n1626_o = {1'b0, n1624_o};  //  uext
  /* TMS5220.vhd:812:73  */
  assign n1629_o = n2514_o == 3'b100;
  /* TMS5220.vhd:816:97  */
  assign n1630_o = m_fifo[124:0];
  /* TMS5220.vhd:816:126  */
  assign n1632_o = {n1630_o, 3'b000};
  /* TMS5220.vhd:817:105  */
  assign n1633_o = {28'b0, m_pc};  //  uext
  /* TMS5220.vhd:817:105  */
  assign n1635_o = n1633_o - 32'b00000000000000000000000000000010;
  /* TMS5220.vhd:817:105  */
  assign n1636_o = n1635_o[3:0];  // trunc
  /* TMS5220.vhd:817:105  */
  assign n1638_o = 4'b1001 - n1636_o;
  /* TMS5220.vhd:817:138  */
  assign n1640_o = m_fifo[127:125];
  /* TMS5220.vhd:817:112  */
  assign n1642_o = {2'b0, n1640_o};  //  uext
  assign n1644_o = {n1629_o, n1613_o};
  /* TMS5220.vhd:808:65  */
  always @*
    case (n1644_o)
      2'b10: n1645_o = n2608_o;
      2'b01: n1645_o = n2561_o;
      default: n1645_o = n2655_o;
    endcase
  /* TMS5220.vhd:808:65  */
  always @*
    case (n1644_o)
      2'b10: n1646_o = n1616_o;
      2'b01: n1646_o = n1601_o;
      default: n1646_o = n1632_o;
    endcase
  /* TMS5220.vhd:804:49  */
  assign n1647_o = n1653_o ? n1589_o : n1336_o;
  /* TMS5220.vhd:804:49  */
  assign n1648_o = n1654_o ? n1645_o : tmp_new_frame_k_idx;
  /* TMS5220.vhd:805:57  */
  assign n1651_o = n1576_o ? 1'b0 : 1'b1;
  /* TMS5220.vhd:804:49  */
  assign n1652_o = n1657_o ? n1646_o : n1340_o;
  /* TMS5220.vhd:804:49  */
  assign n1653_o = n1576_o & n1562_o;
  /* TMS5220.vhd:804:49  */
  assign n1654_o = n1576_o & n1562_o;
  /* TMS5220.vhd:804:49  */
  assign n1656_o = n1562_o ? n1651_o : 1'b0;
  /* TMS5220.vhd:804:49  */
  assign n1657_o = n1576_o & n1562_o;
  /* TMS5220.vhd:803:41  */
  assign n1660_o = $unsigned(m_pc) >= $unsigned(4'b0110);
  /* TMS5220.vhd:803:41  */
  assign n1661_o = $unsigned(m_pc) <= $unsigned(4'b1011);
  /* TMS5220.vhd:803:41  */
  assign n1662_o = n1660_o & n1661_o;
  /* TMS5220.vhd:831:94  */
  assign n1663_o = tmp_new_frame_k_idx[49:45];
  /* TMS5220.vhd:832:94  */
  assign n1664_o = tmp_new_frame_k_idx[44:40];
  /* TMS5220.vhd:833:94  */
  assign n1665_o = tmp_new_frame_k_idx[39:35];
  /* TMS5220.vhd:834:94  */
  assign n1666_o = tmp_new_frame_k_idx[34:30];
  /* TMS5220.vhd:835:94  */
  assign n1667_o = tmp_new_frame_k_idx[29:25];
  /* TMS5220.vhd:836:94  */
  assign n1668_o = tmp_new_frame_k_idx[24:20];
  /* TMS5220.vhd:837:94  */
  assign n1669_o = tmp_new_frame_k_idx[19:15];
  /* TMS5220.vhd:838:94  */
  assign n1670_o = tmp_new_frame_k_idx[14:10];
  /* TMS5220.vhd:839:94  */
  assign n1671_o = tmp_new_frame_k_idx[9:5];
  /* TMS5220.vhd:840:94  */
  assign n1672_o = tmp_new_frame_k_idx[4:0];
  /* TMS5220.vhd:824:41  */
  assign n1674_o = m_pc == 4'b1100;
  assign n1675_o = {n1674_o, n1662_o, n1560_o, n1457_o, n1412_o};
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1676_o = n1336_o;
      5'b01000: n1676_o = n1647_o;
      5'b00100: n1676_o = n1545_o;
      5'b00010: n1676_o = n1439_o;
      5'b00001: n1676_o = n1402_o;
      default: n1676_o = n1336_o;
    endcase
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1677_o = tmp_new_frame_energy_idx;
      5'b01000: n1677_o = m_new_frame_energy_idx;
      5'b00100: n1677_o = m_new_frame_energy_idx;
      5'b00010: n1677_o = m_new_frame_energy_idx;
      5'b00001: n1677_o = m_new_frame_energy_idx;
      default: n1677_o = m_new_frame_energy_idx;
    endcase
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1678_o = tmp_new_frame_pitch_idx;
      5'b01000: n1678_o = m_new_frame_pitch_idx;
      5'b00100: n1678_o = m_new_frame_pitch_idx;
      5'b00010: n1678_o = m_new_frame_pitch_idx;
      5'b00001: n1678_o = m_new_frame_pitch_idx;
      default: n1678_o = m_new_frame_pitch_idx;
    endcase
  assign n1679_o = m_new_frame_k_idx[4:0];
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1680_o = n1672_o;
      5'b01000: n1680_o = n1679_o;
      5'b00100: n1680_o = n1679_o;
      5'b00010: n1680_o = n1679_o;
      5'b00001: n1680_o = n1679_o;
      default: n1680_o = n1679_o;
    endcase
  assign n1681_o = m_new_frame_k_idx[9:5];
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1682_o = n1671_o;
      5'b01000: n1682_o = n1681_o;
      5'b00100: n1682_o = n1681_o;
      5'b00010: n1682_o = n1681_o;
      5'b00001: n1682_o = n1681_o;
      default: n1682_o = n1681_o;
    endcase
  assign n1683_o = m_new_frame_k_idx[14:10];
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1684_o = n1670_o;
      5'b01000: n1684_o = n1683_o;
      5'b00100: n1684_o = n1683_o;
      5'b00010: n1684_o = n1683_o;
      5'b00001: n1684_o = n1683_o;
      default: n1684_o = n1683_o;
    endcase
  assign n1685_o = m_new_frame_k_idx[19:15];
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1686_o = n1669_o;
      5'b01000: n1686_o = n1685_o;
      5'b00100: n1686_o = n1685_o;
      5'b00010: n1686_o = n1685_o;
      5'b00001: n1686_o = n1685_o;
      default: n1686_o = n1685_o;
    endcase
  assign n1687_o = m_new_frame_k_idx[24:20];
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1688_o = n1668_o;
      5'b01000: n1688_o = n1687_o;
      5'b00100: n1688_o = n1687_o;
      5'b00010: n1688_o = n1687_o;
      5'b00001: n1688_o = n1687_o;
      default: n1688_o = n1687_o;
    endcase
  assign n1689_o = m_new_frame_k_idx[29:25];
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1690_o = n1667_o;
      5'b01000: n1690_o = n1689_o;
      5'b00100: n1690_o = n1689_o;
      5'b00010: n1690_o = n1689_o;
      5'b00001: n1690_o = n1689_o;
      default: n1690_o = n1689_o;
    endcase
  assign n1691_o = m_new_frame_k_idx[34:30];
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1692_o = n1666_o;
      5'b01000: n1692_o = n1691_o;
      5'b00100: n1692_o = n1691_o;
      5'b00010: n1692_o = n1691_o;
      5'b00001: n1692_o = n1691_o;
      default: n1692_o = n1691_o;
    endcase
  assign n1693_o = m_new_frame_k_idx[39:35];
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1694_o = n1665_o;
      5'b01000: n1694_o = n1693_o;
      5'b00100: n1694_o = n1693_o;
      5'b00010: n1694_o = n1693_o;
      5'b00001: n1694_o = n1693_o;
      default: n1694_o = n1693_o;
    endcase
  assign n1695_o = m_new_frame_k_idx[44:40];
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1696_o = n1664_o;
      5'b01000: n1696_o = n1695_o;
      5'b00100: n1696_o = n1695_o;
      5'b00010: n1696_o = n1695_o;
      5'b00001: n1696_o = n1695_o;
      default: n1696_o = n1695_o;
    endcase
  assign n1697_o = m_new_frame_k_idx[49:45];
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1698_o = n1663_o;
      5'b01000: n1698_o = n1697_o;
      5'b00100: n1698_o = n1697_o;
      5'b00010: n1698_o = n1697_o;
      5'b00001: n1698_o = n1697_o;
      default: n1698_o = n1697_o;
    endcase
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1699_o = tmp_new_frame_energy_idx;
      5'b01000: n1699_o = tmp_new_frame_energy_idx;
      5'b00100: n1699_o = tmp_new_frame_energy_idx;
      5'b00010: n1699_o = tmp_new_frame_energy_idx;
      5'b00001: n1699_o = n1403_o;
      default: n1699_o = tmp_new_frame_energy_idx;
    endcase
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1700_o = tmp_new_frame_pitch_idx;
      5'b01000: n1700_o = tmp_new_frame_pitch_idx;
      5'b00100: n1700_o = tmp_new_frame_pitch_idx;
      5'b00010: n1700_o = n1440_o;
      5'b00001: n1700_o = tmp_new_frame_pitch_idx;
      default: n1700_o = tmp_new_frame_pitch_idx;
    endcase
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1701_o = tmp_new_frame_k_idx;
      5'b01000: n1701_o = n1648_o;
      5'b00100: n1701_o = n1546_o;
      5'b00010: n1701_o = tmp_new_frame_k_idx;
      5'b00001: n1701_o = tmp_new_frame_k_idx;
      default: n1701_o = tmp_new_frame_k_idx;
    endcase
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1703_o = 1'b0;
      5'b01000: n1703_o = n1656_o;
      5'b00100: n1703_o = n1554_o;
      5'b00010: n1703_o = n1451_o;
      5'b00001: n1703_o = n1406_o;
      default: n1703_o = 1'b0;
    endcase
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1705_o = 1'b0;
      5'b01000: n1705_o = m_new_frame_voiced;
      5'b00100: n1705_o = m_new_frame_voiced;
      5'b00010: n1705_o = n1436_o;
      5'b00001: n1705_o = n1407_o;
      default: n1705_o = m_new_frame_voiced;
    endcase
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1707_o = 1'b0;
      5'b01000: n1707_o = m_new_frame_unvoiced;
      5'b00100: n1707_o = m_new_frame_unvoiced;
      5'b00010: n1707_o = n1438_o;
      5'b00001: n1707_o = m_new_frame_unvoiced;
      default: n1707_o = m_new_frame_unvoiced;
    endcase
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1708_o = m_new_frame_repeat;
      5'b01000: n1708_o = m_new_frame_repeat;
      5'b00100: n1708_o = m_new_frame_repeat;
      5'b00010: n1708_o = n1446_o;
      5'b00001: n1708_o = m_new_frame_repeat;
      default: n1708_o = m_new_frame_repeat;
    endcase
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1710_o = 1'b0;
      5'b01000: n1710_o = m_new_frame_zero;
      5'b00100: n1710_o = m_new_frame_zero;
      5'b00010: n1710_o = m_new_frame_zero;
      5'b00001: n1710_o = n1408_o;
      default: n1710_o = m_new_frame_zero;
    endcase
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1712_o = 1'b0;
      5'b01000: n1712_o = m_new_frame_stop;
      5'b00100: n1712_o = m_new_frame_stop;
      5'b00010: n1712_o = m_new_frame_stop;
      5'b00001: n1712_o = n1409_o;
      default: n1712_o = m_new_frame_stop;
    endcase
  /* TMS5220.vhd:747:33  */
  always @*
    case (n1675_o)
      5'b10000: n1713_o = n1340_o;
      5'b01000: n1713_o = n1652_o;
      5'b00100: n1713_o = n1550_o;
      5'b00010: n1713_o = n1447_o;
      5'b00001: n1713_o = n1410_o;
      default: n1713_o = n1340_o;
    endcase
  /* TMS5220.vhd:846:39  */
  assign n1720_o = m_fifo_ptr[6:0];  // trunc
  /* TMS5220.vhd:846:39  */
  assign n1722_o = n1720_o + 7'b1111000;
  /* TMS5220.vhd:847:58  */
  assign n1725_o = {24'b0, m_fifo_ptr};  //  uext
  /* TMS5220.vhd:847:58  */
  assign n1727_o = n1725_o - 32'b00000000000000000000000000001000;
  /* TMS5220.vhd:847:47  */
  assign n1728_o = n1727_o[7:0];  // trunc
  /* TMS5220.vhd:844:25  */
  assign n1729_o = m_wr_pending ? n1728_o : n1336_o;
  /* TMS5220.vhd:844:25  */
  assign n1731_o = m_wr_pending ? 1'b0 : n1337_o;
  /* TMS5220.vhd:844:25  */
  assign n1732_o = m_wr_pending ? n3513_o : n1340_o;
  /* TMS5220.vhd:745:25  */
  assign n1733_o = n1372_o ? n1676_o : n1729_o;
  /* TMS5220.vhd:745:25  */
  assign n1734_o = n1372_o ? n1677_o : m_new_frame_energy_idx;
  /* TMS5220.vhd:745:25  */
  assign n1735_o = n1372_o ? n1678_o : m_new_frame_pitch_idx;
  assign n1736_o = {n1698_o, n1696_o, n1694_o, n1692_o, n1690_o, n1688_o, n1686_o, n1684_o, n1682_o, n1680_o};
  /* TMS5220.vhd:745:25  */
  assign n1737_o = n1372_o ? n1736_o : m_new_frame_k_idx;
  /* TMS5220.vhd:745:25  */
  assign n1738_o = n1372_o ? n1699_o : tmp_new_frame_energy_idx;
  /* TMS5220.vhd:745:25  */
  assign n1739_o = n1372_o ? n1700_o : tmp_new_frame_pitch_idx;
  /* TMS5220.vhd:745:25  */
  assign n1740_o = n1372_o ? n1701_o : tmp_new_frame_k_idx;
  /* TMS5220.vhd:745:25  */
  assign n1742_o = n1372_o ? n1703_o : 1'b0;
  /* TMS5220.vhd:745:25  */
  assign n1743_o = n1372_o ? n1337_o : n1731_o;
  /* TMS5220.vhd:745:25  */
  assign n1744_o = n1372_o ? n1705_o : m_new_frame_voiced;
  /* TMS5220.vhd:745:25  */
  assign n1745_o = n1372_o ? n1707_o : m_new_frame_unvoiced;
  /* TMS5220.vhd:745:25  */
  assign n1746_o = n1372_o ? n1708_o : m_new_frame_repeat;
  /* TMS5220.vhd:745:25  */
  assign n1747_o = n1372_o ? n1710_o : m_new_frame_zero;
  /* TMS5220.vhd:745:25  */
  assign n1748_o = n1372_o ? n1712_o : m_new_frame_stop;
  /* TMS5220.vhd:745:25  */
  assign n1749_o = n1372_o ? n1713_o : n1732_o;
  /* TMS5220.vhd:736:25  */
  assign n1750_o = n1360_o ? n1336_o : n1733_o;
  /* TMS5220.vhd:736:25  */
  assign n1752_o = n1360_o ? 4'b0000 : n1734_o;
  /* TMS5220.vhd:736:25  */
  assign n1754_o = n1360_o ? 7'b0000000 : n1735_o;
  /* TMS5220.vhd:736:25  */
  assign n1756_o = n1360_o ? 50'b00000000000000000000011110111101111001110011100111 : n1737_o;
  /* TMS5220.vhd:736:25  */
  assign n1757_o = n1360_o ? tmp_new_frame_energy_idx : n1738_o;
  /* TMS5220.vhd:736:25  */
  assign n1758_o = n1360_o ? tmp_new_frame_pitch_idx : n1739_o;
  /* TMS5220.vhd:736:25  */
  assign n1760_o = n1360_o ? 50'b00000000000000000000011110111101111001110011100111 : n1740_o;
  /* TMS5220.vhd:736:25  */
  assign n1762_o = n1360_o ? 1'b0 : n1742_o;
  /* TMS5220.vhd:736:25  */
  assign n1764_o = n1360_o ? n1337_o : n1743_o;
  /* TMS5220.vhd:736:25  */
  assign n1765_o = n1360_o ? m_new_frame_voiced : n1744_o;
  /* TMS5220.vhd:736:25  */
  assign n1766_o = n1360_o ? m_new_frame_unvoiced : n1745_o;
  /* TMS5220.vhd:736:25  */
  assign n1767_o = n1360_o ? m_new_frame_repeat : n1746_o;
  /* TMS5220.vhd:736:25  */
  assign n1768_o = n1360_o ? m_new_frame_zero : n1747_o;
  /* TMS5220.vhd:736:25  */
  assign n1769_o = n1360_o ? m_new_frame_stop : n1748_o;
  /* TMS5220.vhd:736:25  */
  assign n1770_o = n1360_o ? n1340_o : n1749_o;
  /* TMS5220.vhd:269:17  */
  assign n1806_o = n168_o ? n150_o : m_ic;
  /* TMS5220.vhd:269:17  */
  always @(posedge m_clk)
    n1807_q <= n1806_o;
  initial
    n1807_q = 3'b000;
  /* TMS5220.vhd:269:17  */
  assign n1808_o = n169_o ? n162_o : m_pc;
  /* TMS5220.vhd:269:17  */
  always @(posedge m_clk)
    n1809_q <= n1808_o;
  initial
    n1809_q = 4'b0000;
  /* TMS5220.vhd:269:17  */
  assign n1810_o = n170_o ? n123_o : m_t;
  /* TMS5220.vhd:269:17  */
  always @(posedge m_clk)
    n1811_q <= n1810_o;
  initial
    n1811_q = 5'b00001;
  /* TMS5220.vhd:722:17  */
  assign n1812_o = m_ena ? n1750_o : m_fifo_ptr;
  /* TMS5220.vhd:722:17  */
  always @(posedge m_clk)
    n1813_q <= n1812_o;
  initial
    n1813_q = 8'b00000000;
  /* TMS5220.vhd:401:17  */
  assign n1814_o = n339_o ? n335_o : m_pitch_count;
  /* TMS5220.vhd:401:17  */
  always @(posedge m_clk)
    n1815_q <= n1814_o;
  initial
    n1815_q = 9'b000000000;
  /* TMS5220.vhd:722:17  */
  assign n1816_o = m_ena ? n1752_o : m_new_frame_energy_idx;
  /* TMS5220.vhd:722:17  */
  always @(posedge m_clk)
    n1817_q <= n1816_o;
  initial
    n1817_q = 4'b0000;
  /* TMS5220.vhd:722:17  */
  assign n1818_o = m_ena ? n1754_o : m_new_frame_pitch_idx;
  /* TMS5220.vhd:722:17  */
  always @(posedge m_clk)
    n1819_q <= n1818_o;
  initial
    n1819_q = 7'b0000000;
  /* TMS5220.vhd:722:17  */
  assign n1820_o = m_ena ? n1756_o : m_new_frame_k_idx;
  /* TMS5220.vhd:722:17  */
  always @(posedge m_clk)
    n1821_q <= n1820_o;
  initial
    n1821_q = 50'b00000000000000000000011110111101111001110011100111;
  /* TMS5220.vhd:722:17  */
  assign n1822_o = m_ena ? n1757_o : tmp_new_frame_energy_idx;
  /* TMS5220.vhd:722:17  */
  always @(posedge m_clk)
    n1823_q <= n1822_o;
  initial
    n1823_q = 4'b0000;
  /* TMS5220.vhd:722:17  */
  assign n1824_o = m_ena ? n1758_o : tmp_new_frame_pitch_idx;
  /* TMS5220.vhd:722:17  */
  always @(posedge m_clk)
    n1825_q <= n1824_o;
  initial
    n1825_q = 7'b0000000;
  /* TMS5220.vhd:722:17  */
  assign n1826_o = m_ena ? n1760_o : tmp_new_frame_k_idx;
  /* TMS5220.vhd:722:17  */
  always @(posedge m_clk)
    n1827_q <= n1826_o;
  initial
    n1827_q = 50'b00000000000000000000011110111101111001110011100111;
  /* TMS5220.vhd:580:17  */
  assign n1828_o = m_ena ? n1110_o : m_u;
  /* TMS5220.vhd:580:17  */
  always @(posedge m_clk)
    n1829_q <= n1828_o;
  initial
    n1829_q = 143'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* TMS5220.vhd:580:17  */
  assign n1830_o = m_ena ? n1112_o : m_x;
  /* TMS5220.vhd:580:17  */
  always @(posedge m_clk)
    n1831_q <= n1830_o;
  initial
    n1831_q = 130'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* TMS5220.vhd:269:17  */
  assign n1832_o = n171_o ? n131_o : m_cyca;
  /* TMS5220.vhd:269:17  */
  always @(posedge m_clk)
    n1833_q <= n1832_o;
  initial
    n1833_q = 1'b1;
  /* TMS5220.vhd:664:17  */
  assign n1834_o = m_ena ? n1185_o : m_ddis;
  /* TMS5220.vhd:664:17  */
  always @(posedge m_clk)
    n1835_q <= n1834_o;
  initial
    n1835_q = 1'b0;
  /* TMS5220.vhd:486:17  */
  assign n1836_o = m_ena ? n478_o : m_olde;
  /* TMS5220.vhd:486:17  */
  always @(posedge m_clk)
    n1837_q <= n1836_o;
  initial
    n1837_q = 1'b0;
  /* TMS5220.vhd:486:17  */
  assign n1838_o = m_ena ? n480_o : m_oldp;
  /* TMS5220.vhd:486:17  */
  always @(posedge m_clk)
    n1839_q <= n1838_o;
  initial
    n1839_q = 1'b0;
  /* TMS5220.vhd:425:17  */
  assign n1840_o = n367_o ? n356_o : m_rdb_clr;
  /* TMS5220.vhd:425:17  */
  always @(posedge m_clk)
    n1841_q <= n1840_o;
  initial
    n1841_q = 1'b0;
  /* TMS5220.vhd:633:17  */
  assign n1842_o = n1170_o ? n1159_o : m_rdb_cmd;
  /* TMS5220.vhd:633:17  */
  always @(posedge m_clk)
    n1843_q <= n1842_o;
  initial
    n1843_q = 1'b0;
  /* TMS5220.vhd:351:17  */
  assign n1844_o = m_ena ? n232_o : m_rdb_flag;
  /* TMS5220.vhd:351:17  */
  always @(posedge m_clk)
    n1845_q <= n1844_o;
  initial
    n1845_q = 1'b0;
  /* TMS5220.vhd:633:17  */
  assign n1846_o = n1171_o ? n1162_o : m_rst_cmd;
  /* TMS5220.vhd:633:17  */
  always @(posedge m_clk)
    n1847_q <= n1846_o;
  initial
    n1847_q = 1'b0;
  /* TMS5220.vhd:633:17  */
  assign n1848_o = n1172_o ? n1165_o : m_sxt_cmd;
  /* TMS5220.vhd:633:17  */
  always @(posedge m_clk)
    n1849_q <= n1848_o;
  initial
    n1849_q = 1'b0;
  /* TMS5220.vhd:425:17  */
  assign n1850_o = m_ena ? m_rsn : m_rsn_last;
  /* TMS5220.vhd:425:17  */
  always @(posedge m_clk)
    n1851_q <= n1850_o;
  initial
    n1851_q = 1'b0;
  /* TMS5220.vhd:470:17  */
  assign n1852_o = m_ena ? n433_o : m_spen;
  /* TMS5220.vhd:470:17  */
  always @(posedge m_clk)
    n1853_q <= n1852_o;
  initial
    n1853_q = 1'b0;
  /* TMS5220.vhd:319:17  */
  assign n1854_o = n195_o ? n204_o : m_t11;
  /* TMS5220.vhd:319:17  */
  always @(negedge m_clk)
    n1855_q <= n1854_o;
  initial
    n1855_q = 1'b0;
  /* TMS5220.vhd:511:17  */
  assign n1856_o = m_ena ? n521_o : m_talk;
  /* TMS5220.vhd:511:17  */
  always @(posedge m_clk)
    n1857_q <= n1856_o;
  initial
    n1857_q = 1'b0;
  /* TMS5220.vhd:364:17  */
  assign n1858_o = m_ena ? m_talk : m_talk_last;
  /* TMS5220.vhd:364:17  */
  always @(posedge m_clk)
    n1859_q <= n1858_o;
  initial
    n1859_q = 1'b0;
  /* TMS5220.vhd:511:17  */
  assign n1860_o = m_ena ? n523_o : m_talkd;
  /* TMS5220.vhd:511:17  */
  always @(posedge m_clk)
    n1861_q <= n1860_o;
  initial
    n1861_q = 1'b0;
  /* TMS5220.vhd:664:17  */
  assign n1862_o = m_ena ? m_talkd : m_talkd_last;
  /* TMS5220.vhd:664:17  */
  always @(posedge m_clk)
    n1863_q <= n1862_o;
  initial
    n1863_q = 1'b0;
  /* TMS5220.vhd:722:17  */
  assign n1864_o = m_ena ? n1762_o : m_uf;
  /* TMS5220.vhd:722:17  */
  always @(posedge m_clk)
    n1865_q <= n1864_o;
  initial
    n1865_q = 1'b0;
  /* TMS5220.vhd:722:17  */
  assign n1866_o = m_ena ? m_wsn : m_wsn_last;
  /* TMS5220.vhd:722:17  */
  always @(posedge m_clk)
    n1867_q <= n1866_o;
  initial
    n1867_q = 1'b0;
  /* TMS5220.vhd:722:17  */
  assign n1868_o = m_ena ? n1764_o : m_wr_pending;
  /* TMS5220.vhd:722:17  */
  always @(posedge m_clk)
    n1869_q <= n1868_o;
  initial
    n1869_q = 1'b0;
  /* TMS5220.vhd:364:17  */
  assign n1870_o = m_ena ? m_buffer_empty : m_buffer_empty_last;
  /* TMS5220.vhd:364:17  */
  always @(posedge m_clk)
    n1871_q <= n1870_o;
  initial
    n1871_q = 1'b0;
  /* TMS5220.vhd:364:17  */
  assign n1872_o = m_ena ? m_buffer_low : m_buffer_low_last;
  /* TMS5220.vhd:364:17  */
  always @(posedge m_clk)
    n1873_q <= n1872_o;
  initial
    n1873_q = 1'b0;
  /* TMS5220.vhd:269:17  */
  assign n1874_o = n172_o ? m_cyca : m_cycb;
  /* TMS5220.vhd:269:17  */
  always @(posedge m_clk)
    n1875_q <= n1874_o;
  initial
    n1875_q = 1'b0;
  /* TMS5220.vhd:678:17  */
  assign n1876_o = m_ena ? n1234_o : m_inhibit;
  /* TMS5220.vhd:678:17  */
  always @(posedge m_clk)
    n1877_q <= n1876_o;
  initial
    n1877_q = 1'b0;
  /* TMS5220.vhd:338:17  */
  assign n1878_o = m_ena ? n222_o : m_io_ready;
  /* TMS5220.vhd:338:17  */
  always @(posedge m_clk)
    n1879_q <= n1878_o;
  initial
    n1879_q = 1'b0;
  /* TMS5220.vhd:364:17  */
  assign n1880_o = m_ena ? n250_o : m_irq_pin;
  /* TMS5220.vhd:364:17  */
  always @(posedge m_clk)
    n1881_q <= n1880_o;
  initial
    n1881_q = 1'b0;
  /* TMS5220.vhd:425:17  */
  assign n1882_o = m_ena ? n364_o : m_irq_pin_clr;
  /* TMS5220.vhd:425:17  */
  always @(posedge m_clk)
    n1883_q <= n1882_o;
  initial
    n1883_q = 1'b0;
  /* TMS5220.vhd:722:17  */
  assign n1884_o = m_ena ? n1765_o : m_new_frame_voiced;
  /* TMS5220.vhd:722:17  */
  always @(posedge m_clk)
    n1885_q <= n1884_o;
  initial
    n1885_q = 1'b0;
  /* TMS5220.vhd:722:17  */
  assign n1886_o = m_ena ? n1766_o : m_new_frame_unvoiced;
  /* TMS5220.vhd:722:17  */
  always @(posedge m_clk)
    n1887_q <= n1886_o;
  initial
    n1887_q = 1'b0;
  /* TMS5220.vhd:722:17  */
  assign n1888_o = m_ena ? n1767_o : m_new_frame_repeat;
  /* TMS5220.vhd:722:17  */
  always @(posedge m_clk)
    n1889_q <= n1888_o;
  initial
    n1889_q = 1'b0;
  /* TMS5220.vhd:722:17  */
  assign n1890_o = m_ena ? n1768_o : m_new_frame_zero;
  /* TMS5220.vhd:722:17  */
  always @(posedge m_clk)
    n1891_q <= n1890_o;
  initial
    n1891_q = 1'b0;
  /* TMS5220.vhd:722:17  */
  assign n1892_o = m_ena ? n1769_o : m_new_frame_stop;
  /* TMS5220.vhd:722:17  */
  always @(posedge m_clk)
    n1893_q <= n1892_o;
  initial
    n1893_q = 1'b0;
  /* TMS5220.vhd:401:17  */
  assign n1894_o = n340_o ? n316_o : m_pitch_zero;
  /* TMS5220.vhd:401:17  */
  always @(posedge m_clk)
    n1895_q <= n1894_o;
  initial
    n1895_q = 1'b0;
  /* TMS5220.vhd:700:17  */
  assign n1896_o = m_ena ? n1295_o : m_zpar;
  /* TMS5220.vhd:700:17  */
  always @(posedge m_clk)
    n1897_q <= n1896_o;
  initial
    n1897_q = 1'b0;
  /* TMS5220.vhd:700:17  */
  assign n1898_o = m_ena ? n1296_o : m_uv_zpar;
  /* TMS5220.vhd:700:17  */
  always @(posedge m_clk)
    n1899_q <= n1898_o;
  initial
    n1899_q = 1'b0;
  /* TMS5220.vhd:269:17  */
  assign n1900_o = m_ena ? n112_o : phictr;
  /* TMS5220.vhd:269:17  */
  always @(posedge m_clk)
    n1901_q <= n1900_o;
  initial
    n1901_q = 2'b00;
  /* TMS5220.vhd:269:17  */
  assign n1902_o = {n190_o, n186_o, n183_o, n181_o};
  /* TMS5220.vhd:722:17  */
  assign n1903_o = m_ena ? n1338_o : m_wr_reg;
  /* TMS5220.vhd:722:17  */
  always @(posedge m_clk)
    n1904_q <= n1903_o;
  initial
    n1904_q = 8'b00000000;
  /* TMS5220.vhd:425:17  */
  assign n1905_o = n370_o ? n361_o : m_dbo;
  /* TMS5220.vhd:425:17  */
  always @(posedge m_clk)
    n1906_q <= n1905_o;
  initial
    n1906_q = 8'b00000000;
  /* TMS5220.vhd:319:17  */
  assign n1907_o = n195_o ? n205_o : m_shift;
  /* TMS5220.vhd:319:17  */
  always @(negedge m_clk)
    n1908_q <= n1907_o;
  initial
    n1908_q = 14'b00000000000000;
  /* TMS5220.vhd:384:17  */
  assign n1909_o = m_ena ? n276_o : m_rng;
  /* TMS5220.vhd:384:17  */
  always @(posedge m_clk)
    n1910_q <= n1909_o;
  initial
    n1910_q = 13'b1111111111111;
  /* TMS5220.vhd:446:17  */
  assign n1911_o = n402_o ? n400_o : m_excitation_data;
  /* TMS5220.vhd:446:17  */
  always @(posedge m_clk)
    n1912_q <= n1911_o;
  initial
    n1912_q = 14'b00000000000000;
  /* TMS5220.vhd:580:17  */
  assign n1913_o = m_ena ? n1114_o : m_previous_energy;
  /* TMS5220.vhd:580:17  */
  always @(posedge m_clk)
    n1914_q <= n1913_o;
  initial
    n1914_q = 14'b00000000000000;
  /* TMS5220.vhd:534:17  */
  assign n1915_o = m_ena ? n760_o : m_current_energy;
  /* TMS5220.vhd:534:17  */
  always @(posedge m_clk)
    n1916_q <= n1915_o;
  initial
    n1916_q = 14'b00000000000000;
  /* TMS5220.vhd:534:17  */
  assign n1917_o = m_ena ? n762_o : m_current_pitch;
  /* TMS5220.vhd:534:17  */
  always @(posedge m_clk)
    n1918_q <= n1917_o;
  initial
    n1918_q = 14'b00000000000000;
  /* TMS5220.vhd:580:17  */
  assign n1919_o = m_ena ? n1115_o : this_sample;
  /* TMS5220.vhd:580:17  */
  always @(posedge m_clk)
    n1920_q <= n1919_o;
  initial
    n1920_q = 14'b00000000000000;
  /* TMS5220.vhd:534:17  */
  assign n1921_o = m_ena ? n763_o : m_current_k;
  /* TMS5220.vhd:534:17  */
  always @(posedge m_clk)
    n1922_q <= n1921_o;
  initial
    n1922_q = 100'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* TMS5220.vhd:722:17  */
  assign n1923_o = m_ena ? n1770_o : m_fifo;
  /* TMS5220.vhd:722:17  */
  always @(posedge m_clk)
    n1924_q <= n1923_o;
  initial
    n1924_q = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* TMS5220.vhd:67:17  */
  reg [6:0] n1925[51:0] ; // memory
  initial begin
    n1925[51] = 7'b0000000;
    n1925[50] = 7'b0000011;
    n1925[49] = 7'b0001111;
    n1925[48] = 7'b0101000;
    n1925[47] = 7'b1001100;
    n1925[46] = 7'b1101100;
    n1925[45] = 7'b1110001;
    n1925[44] = 7'b1010000;
    n1925[43] = 7'b0100101;
    n1925[42] = 7'b0100110;
    n1925[41] = 7'b1001100;
    n1925[40] = 7'b1000100;
    n1925[39] = 7'b0011010;
    n1925[38] = 7'b0110010;
    n1925[37] = 7'b0111011;
    n1925[36] = 7'b0010011;
    n1925[35] = 7'b0110111;
    n1925[34] = 7'b0011010;
    n1925[33] = 7'b0100101;
    n1925[32] = 7'b0011111;
    n1925[31] = 7'b0011101;
    n1925[30] = 7'b0000000;
    n1925[29] = 7'b0000000;
    n1925[28] = 7'b0000000;
    n1925[27] = 7'b0000000;
    n1925[26] = 7'b0000000;
    n1925[25] = 7'b0000000;
    n1925[24] = 7'b0000000;
    n1925[23] = 7'b0000000;
    n1925[22] = 7'b0000000;
    n1925[21] = 7'b0000000;
    n1925[20] = 7'b0000000;
    n1925[19] = 7'b0000000;
    n1925[18] = 7'b0000000;
    n1925[17] = 7'b0000000;
    n1925[16] = 7'b0000000;
    n1925[15] = 7'b0000000;
    n1925[14] = 7'b0000000;
    n1925[13] = 7'b0000000;
    n1925[12] = 7'b0000000;
    n1925[11] = 7'b0000000;
    n1925[10] = 7'b0000000;
    n1925[9] = 7'b0000000;
    n1925[8] = 7'b0000000;
    n1925[7] = 7'b0000000;
    n1925[6] = 7'b0000000;
    n1925[5] = 7'b0000000;
    n1925[4] = 7'b0000000;
    n1925[3] = 7'b0000000;
    n1925[2] = 7'b0000000;
    n1925[1] = 7'b0000000;
    n1925[0] = 7'b0000000;
    end
  assign n1926_data = n1925[n393_o];
  /* TMS5220.vhd:460:81  */
  /* TMS5220.vhd:460:80  */
  reg [6:0] n1927[15:0] ; // memory
  initial begin
    n1927[15] = 7'b0000000;
    n1927[14] = 7'b0000001;
    n1927[13] = 7'b0000010;
    n1927[12] = 7'b0000011;
    n1927[11] = 7'b0000100;
    n1927[10] = 7'b0000110;
    n1927[9] = 7'b0001000;
    n1927[8] = 7'b0001011;
    n1927[7] = 7'b0010000;
    n1927[6] = 7'b0010111;
    n1927[5] = 7'b0100001;
    n1927[4] = 7'b0101111;
    n1927[3] = 7'b0111111;
    n1927[2] = 7'b1010101;
    n1927[1] = 7'b1110010;
    n1927[0] = 7'b0000000;
    end
  assign n1928_data = n1927[n546_o];
  /* TMS5220.vhd:547:102  */
  /* TMS5220.vhd:547:101  */
  reg [7:0] n1929[63:0] ; // memory
  initial begin
    n1929[63] = 8'b00000000;
    n1929[62] = 8'b00001111;
    n1929[61] = 8'b00010000;
    n1929[60] = 8'b00010001;
    n1929[59] = 8'b00010010;
    n1929[58] = 8'b00010011;
    n1929[57] = 8'b00010100;
    n1929[56] = 8'b00010101;
    n1929[55] = 8'b00010110;
    n1929[54] = 8'b00010111;
    n1929[53] = 8'b00011000;
    n1929[52] = 8'b00011001;
    n1929[51] = 8'b00011010;
    n1929[50] = 8'b00011011;
    n1929[49] = 8'b00011100;
    n1929[48] = 8'b00011101;
    n1929[47] = 8'b00011110;
    n1929[46] = 8'b00011111;
    n1929[45] = 8'b00100000;
    n1929[44] = 8'b00100001;
    n1929[43] = 8'b00100010;
    n1929[42] = 8'b00100011;
    n1929[41] = 8'b00100100;
    n1929[40] = 8'b00100101;
    n1929[39] = 8'b00100110;
    n1929[38] = 8'b00100111;
    n1929[37] = 8'b00101000;
    n1929[36] = 8'b00101001;
    n1929[35] = 8'b00101010;
    n1929[34] = 8'b00101100;
    n1929[33] = 8'b00101110;
    n1929[32] = 8'b00110000;
    n1929[31] = 8'b00110010;
    n1929[30] = 8'b00110100;
    n1929[29] = 8'b00110101;
    n1929[28] = 8'b00111000;
    n1929[27] = 8'b00111010;
    n1929[26] = 8'b00111100;
    n1929[25] = 8'b00111110;
    n1929[24] = 8'b01000001;
    n1929[23] = 8'b01000100;
    n1929[22] = 8'b01000110;
    n1929[21] = 8'b01001000;
    n1929[20] = 8'b01001100;
    n1929[19] = 8'b01001110;
    n1929[18] = 8'b01010000;
    n1929[17] = 8'b01010100;
    n1929[16] = 8'b01010110;
    n1929[15] = 8'b01011011;
    n1929[14] = 8'b01011110;
    n1929[13] = 8'b01100010;
    n1929[12] = 8'b01100101;
    n1929[11] = 8'b01101001;
    n1929[10] = 8'b01101101;
    n1929[9] = 8'b01110010;
    n1929[8] = 8'b01110110;
    n1929[7] = 8'b01111010;
    n1929[6] = 8'b01111111;
    n1929[5] = 8'b10000100;
    n1929[4] = 8'b10001001;
    n1929[3] = 8'b10001110;
    n1929[2] = 8'b10010100;
    n1929[1] = 8'b10011001;
    n1929[0] = 8'b10011111;
    end
  assign n1930_data = n1929[n577_o];
  /* TMS5220.vhd:554:101  */
  /* TMS5220.vhd:554:100  */
  reg [9:0] n1931[319:0] ; // memory
  initial begin
    n1931[319] = 10'b1000001011;
    n1931[318] = 10'b1000001110;
    n1931[317] = 10'b1000001111;
    n1931[316] = 10'b1000010001;
    n1931[315] = 10'b1000010011;
    n1931[314] = 10'b1000010101;
    n1931[313] = 10'b1000011000;
    n1931[312] = 10'b1000011110;
    n1931[311] = 10'b1000100010;
    n1931[310] = 10'b1000100110;
    n1931[309] = 10'b1000101011;
    n1931[308] = 10'b1000110000;
    n1931[307] = 10'b1000110101;
    n1931[306] = 10'b1000111100;
    n1931[305] = 10'b1001000011;
    n1931[304] = 10'b1001001011;
    n1931[303] = 10'b1001100100;
    n1931[302] = 10'b1010000100;
    n1931[301] = 10'b1010101101;
    n1931[300] = 10'b1011100000;
    n1931[299] = 10'b1100011101;
    n1931[298] = 10'b1101100010;
    n1931[297] = 10'b1110101111;
    n1931[296] = 10'b1111111111;
    n1931[295] = 10'b0001010000;
    n1931[294] = 10'b0010011101;
    n1931[293] = 10'b0011100010;
    n1931[292] = 10'b0100011111;
    n1931[291] = 10'b0101010001;
    n1931[290] = 10'b0101111011;
    n1931[289] = 10'b0110011011;
    n1931[288] = 10'b0110110100;
    n1931[287] = 10'b1010111000;
    n1931[286] = 10'b1011010001;
    n1931[285] = 10'b1011101110;
    n1931[284] = 10'b1100001100;
    n1931[283] = 10'b1100101101;
    n1931[282] = 10'b1101010001;
    n1931[281] = 10'b1101110110;
    n1931[280] = 10'b1110011101;
    n1931[279] = 10'b1111000101;
    n1931[278] = 10'b1111101110;
    n1931[277] = 10'b0000011000;
    n1931[276] = 10'b0001000000;
    n1931[275] = 10'b0001101001;
    n1931[274] = 10'b0010001111;
    n1931[273] = 10'b0010110100;
    n1931[272] = 10'b0011010111;
    n1931[271] = 10'b0011111000;
    n1931[270] = 10'b0100010110;
    n1931[269] = 10'b0100110010;
    n1931[268] = 10'b0101001011;
    n1931[267] = 10'b0101100010;
    n1931[266] = 10'b0101110110;
    n1931[265] = 10'b0110001000;
    n1931[264] = 10'b0110011000;
    n1931[263] = 10'b0110100110;
    n1931[262] = 10'b0110110011;
    n1931[261] = 10'b0110111101;
    n1931[260] = 10'b0111000111;
    n1931[259] = 10'b0111001111;
    n1931[258] = 10'b0111010110;
    n1931[257] = 10'b0111011100;
    n1931[256] = 10'b0111111010;
    n1931[255] = 10'b1001000111;
    n1931[254] = 10'b1001111101;
    n1931[253] = 10'b1010110011;
    n1931[252] = 10'b1011101001;
    n1931[251] = 10'b1100011111;
    n1931[250] = 10'b1101010101;
    n1931[249] = 10'b1110001011;
    n1931[248] = 10'b1111000001;
    n1931[247] = 10'b1111110111;
    n1931[246] = 10'b0000101101;
    n1931[245] = 10'b0001100010;
    n1931[244] = 10'b0010011000;
    n1931[243] = 10'b0011001110;
    n1931[242] = 10'b0100000100;
    n1931[241] = 10'b0100111010;
    n1931[240] = 10'b0101110000;
    n1931[239] = 10'b0000000000;
    n1931[238] = 10'b0000000000;
    n1931[237] = 10'b0000000000;
    n1931[236] = 10'b0000000000;
    n1931[235] = 10'b0000000000;
    n1931[234] = 10'b0000000000;
    n1931[233] = 10'b0000000000;
    n1931[232] = 10'b0000000000;
    n1931[231] = 10'b0000000000;
    n1931[230] = 10'b0000000000;
    n1931[229] = 10'b0000000000;
    n1931[228] = 10'b0000000000;
    n1931[227] = 10'b0000000000;
    n1931[226] = 10'b0000000000;
    n1931[225] = 10'b0000000000;
    n1931[224] = 10'b0000000000;
    n1931[223] = 10'b1010111000;
    n1931[222] = 10'b1011101111;
    n1931[221] = 10'b1100100111;
    n1931[220] = 10'b1101011111;
    n1931[219] = 10'b1110010110;
    n1931[218] = 10'b1111001110;
    n1931[217] = 10'b0000000101;
    n1931[216] = 10'b0000111101;
    n1931[215] = 10'b0001110100;
    n1931[214] = 10'b0010101100;
    n1931[213] = 10'b0011100100;
    n1931[212] = 10'b0100011011;
    n1931[211] = 10'b0101010011;
    n1931[210] = 10'b0110001010;
    n1931[209] = 10'b0111000010;
    n1931[208] = 10'b0111111010;
    n1931[207] = 10'b0000000000;
    n1931[206] = 10'b0000000000;
    n1931[205] = 10'b0000000000;
    n1931[204] = 10'b0000000000;
    n1931[203] = 10'b0000000000;
    n1931[202] = 10'b0000000000;
    n1931[201] = 10'b0000000000;
    n1931[200] = 10'b0000000000;
    n1931[199] = 10'b0000000000;
    n1931[198] = 10'b0000000000;
    n1931[197] = 10'b0000000000;
    n1931[196] = 10'b0000000000;
    n1931[195] = 10'b0000000000;
    n1931[194] = 10'b0000000000;
    n1931[193] = 10'b0000000000;
    n1931[192] = 10'b0000000000;
    n1931[191] = 10'b1010111000;
    n1931[190] = 10'b1011100110;
    n1931[189] = 10'b1100010101;
    n1931[188] = 10'b1101000011;
    n1931[187] = 10'b1101110010;
    n1931[186] = 10'b1110100000;
    n1931[185] = 10'b1111001110;
    n1931[184] = 10'b1111111101;
    n1931[183] = 10'b0000101011;
    n1931[182] = 10'b0001011010;
    n1931[181] = 10'b0010001000;
    n1931[180] = 10'b0010110110;
    n1931[179] = 10'b0011100101;
    n1931[178] = 10'b0100010011;
    n1931[177] = 10'b0101000010;
    n1931[176] = 10'b0101110000;
    n1931[175] = 10'b0000000000;
    n1931[174] = 10'b0000000000;
    n1931[173] = 10'b0000000000;
    n1931[172] = 10'b0000000000;
    n1931[171] = 10'b0000000000;
    n1931[170] = 10'b0000000000;
    n1931[169] = 10'b0000000000;
    n1931[168] = 10'b0000000000;
    n1931[167] = 10'b0000000000;
    n1931[166] = 10'b0000000000;
    n1931[165] = 10'b0000000000;
    n1931[164] = 10'b0000000000;
    n1931[163] = 10'b0000000000;
    n1931[162] = 10'b0000000000;
    n1931[161] = 10'b0000000000;
    n1931[160] = 10'b0000000000;
    n1931[159] = 10'b1100000000;
    n1931[158] = 10'b1100101100;
    n1931[157] = 10'b1101011000;
    n1931[156] = 10'b1110000101;
    n1931[155] = 10'b1110110001;
    n1931[154] = 10'b1111011101;
    n1931[153] = 10'b0000001010;
    n1931[152] = 10'b0000110110;
    n1931[151] = 10'b0001100010;
    n1931[150] = 10'b0010001111;
    n1931[149] = 10'b0010111011;
    n1931[148] = 10'b0011101000;
    n1931[147] = 10'b0100010100;
    n1931[146] = 10'b0101000000;
    n1931[145] = 10'b0101101101;
    n1931[144] = 10'b0110011001;
    n1931[143] = 10'b0000000000;
    n1931[142] = 10'b0000000000;
    n1931[141] = 10'b0000000000;
    n1931[140] = 10'b0000000000;
    n1931[139] = 10'b0000000000;
    n1931[138] = 10'b0000000000;
    n1931[137] = 10'b0000000000;
    n1931[136] = 10'b0000000000;
    n1931[135] = 10'b0000000000;
    n1931[134] = 10'b0000000000;
    n1931[133] = 10'b0000000000;
    n1931[132] = 10'b0000000000;
    n1931[131] = 10'b0000000000;
    n1931[130] = 10'b0000000000;
    n1931[129] = 10'b0000000000;
    n1931[128] = 10'b0000000000;
    n1931[127] = 10'b1011001100;
    n1931[126] = 10'b1011111100;
    n1931[125] = 10'b1100101100;
    n1931[124] = 10'b1101011100;
    n1931[123] = 10'b1110001011;
    n1931[122] = 10'b1110111011;
    n1931[121] = 10'b1111101011;
    n1931[120] = 10'b0000011011;
    n1931[119] = 10'b0001001011;
    n1931[118] = 10'b0001111010;
    n1931[117] = 10'b0010101010;
    n1931[116] = 10'b0011011010;
    n1931[115] = 10'b0100001010;
    n1931[114] = 10'b0100111010;
    n1931[113] = 10'b0101101001;
    n1931[112] = 10'b0110011001;
    n1931[111] = 10'b0000000000;
    n1931[110] = 10'b0000000000;
    n1931[109] = 10'b0000000000;
    n1931[108] = 10'b0000000000;
    n1931[107] = 10'b0000000000;
    n1931[106] = 10'b0000000000;
    n1931[105] = 10'b0000000000;
    n1931[104] = 10'b0000000000;
    n1931[103] = 10'b0000000000;
    n1931[102] = 10'b0000000000;
    n1931[101] = 10'b0000000000;
    n1931[100] = 10'b0000000000;
    n1931[99] = 10'b0000000000;
    n1931[98] = 10'b0000000000;
    n1931[97] = 10'b0000000000;
    n1931[96] = 10'b0000000000;
    n1931[95] = 10'b1100000000;
    n1931[94] = 10'b1101011111;
    n1931[93] = 10'b1110111110;
    n1931[92] = 10'b0000011101;
    n1931[91] = 10'b0001111100;
    n1931[90] = 10'b0011011011;
    n1931[89] = 10'b0100111010;
    n1931[88] = 10'b0110011001;
    n1931[87] = 10'b0000000000;
    n1931[86] = 10'b0000000000;
    n1931[85] = 10'b0000000000;
    n1931[84] = 10'b0000000000;
    n1931[83] = 10'b0000000000;
    n1931[82] = 10'b0000000000;
    n1931[81] = 10'b0000000000;
    n1931[80] = 10'b0000000000;
    n1931[79] = 10'b0000000000;
    n1931[78] = 10'b0000000000;
    n1931[77] = 10'b0000000000;
    n1931[76] = 10'b0000000000;
    n1931[75] = 10'b0000000000;
    n1931[74] = 10'b0000000000;
    n1931[73] = 10'b0000000000;
    n1931[72] = 10'b0000000000;
    n1931[71] = 10'b0000000000;
    n1931[70] = 10'b0000000000;
    n1931[69] = 10'b0000000000;
    n1931[68] = 10'b0000000000;
    n1931[67] = 10'b0000000000;
    n1931[66] = 10'b0000000000;
    n1931[65] = 10'b0000000000;
    n1931[64] = 10'b0000000000;
    n1931[63] = 10'b1100000000;
    n1931[62] = 10'b1101010000;
    n1931[61] = 10'b1110100000;
    n1931[60] = 10'b1111110001;
    n1931[59] = 10'b0001000001;
    n1931[58] = 10'b0010010010;
    n1931[57] = 10'b0011100010;
    n1931[56] = 10'b0100110011;
    n1931[55] = 10'b0000000000;
    n1931[54] = 10'b0000000000;
    n1931[53] = 10'b0000000000;
    n1931[52] = 10'b0000000000;
    n1931[51] = 10'b0000000000;
    n1931[50] = 10'b0000000000;
    n1931[49] = 10'b0000000000;
    n1931[48] = 10'b0000000000;
    n1931[47] = 10'b0000000000;
    n1931[46] = 10'b0000000000;
    n1931[45] = 10'b0000000000;
    n1931[44] = 10'b0000000000;
    n1931[43] = 10'b0000000000;
    n1931[42] = 10'b0000000000;
    n1931[41] = 10'b0000000000;
    n1931[40] = 10'b0000000000;
    n1931[39] = 10'b0000000000;
    n1931[38] = 10'b0000000000;
    n1931[37] = 10'b0000000000;
    n1931[36] = 10'b0000000000;
    n1931[35] = 10'b0000000000;
    n1931[34] = 10'b0000000000;
    n1931[33] = 10'b0000000000;
    n1931[32] = 10'b0000000000;
    n1931[31] = 10'b1100110011;
    n1931[30] = 10'b1101111100;
    n1931[29] = 10'b1111000101;
    n1931[28] = 10'b0000001110;
    n1931[27] = 10'b0001010111;
    n1931[26] = 10'b0010100000;
    n1931[25] = 10'b0011101010;
    n1931[24] = 10'b0100110011;
    n1931[23] = 10'b0000000000;
    n1931[22] = 10'b0000000000;
    n1931[21] = 10'b0000000000;
    n1931[20] = 10'b0000000000;
    n1931[19] = 10'b0000000000;
    n1931[18] = 10'b0000000000;
    n1931[17] = 10'b0000000000;
    n1931[16] = 10'b0000000000;
    n1931[15] = 10'b0000000000;
    n1931[14] = 10'b0000000000;
    n1931[13] = 10'b0000000000;
    n1931[12] = 10'b0000000000;
    n1931[11] = 10'b0000000000;
    n1931[10] = 10'b0000000000;
    n1931[9] = 10'b0000000000;
    n1931[8] = 10'b0000000000;
    n1931[7] = 10'b0000000000;
    n1931[6] = 10'b0000000000;
    n1931[5] = 10'b0000000000;
    n1931[4] = 10'b0000000000;
    n1931[3] = 10'b0000000000;
    n1931[2] = 10'b0000000000;
    n1931[1] = 10'b0000000000;
    n1931[0] = 10'b0000000000;
    end
  assign n1933_data = n1931[n1932_o];
  /* TMS5220.vhd:66:17  */
  assign n1932_o = {n637_o, n630_o};
  /* TMS5220.vhd:559:125  */
  /* TMS5220.vhd:559:97  */
  reg [9:0] n1934[319:0] ; // memory
  initial begin
    n1934[319] = 10'b1000001011;
    n1934[318] = 10'b1000001110;
    n1934[317] = 10'b1000001111;
    n1934[316] = 10'b1000010001;
    n1934[315] = 10'b1000010011;
    n1934[314] = 10'b1000010101;
    n1934[313] = 10'b1000011000;
    n1934[312] = 10'b1000011110;
    n1934[311] = 10'b1000100010;
    n1934[310] = 10'b1000100110;
    n1934[309] = 10'b1000101011;
    n1934[308] = 10'b1000110000;
    n1934[307] = 10'b1000110101;
    n1934[306] = 10'b1000111100;
    n1934[305] = 10'b1001000011;
    n1934[304] = 10'b1001001011;
    n1934[303] = 10'b1001100100;
    n1934[302] = 10'b1010000100;
    n1934[301] = 10'b1010101101;
    n1934[300] = 10'b1011100000;
    n1934[299] = 10'b1100011101;
    n1934[298] = 10'b1101100010;
    n1934[297] = 10'b1110101111;
    n1934[296] = 10'b1111111111;
    n1934[295] = 10'b0001010000;
    n1934[294] = 10'b0010011101;
    n1934[293] = 10'b0011100010;
    n1934[292] = 10'b0100011111;
    n1934[291] = 10'b0101010001;
    n1934[290] = 10'b0101111011;
    n1934[289] = 10'b0110011011;
    n1934[288] = 10'b0110110100;
    n1934[287] = 10'b1010111000;
    n1934[286] = 10'b1011010001;
    n1934[285] = 10'b1011101110;
    n1934[284] = 10'b1100001100;
    n1934[283] = 10'b1100101101;
    n1934[282] = 10'b1101010001;
    n1934[281] = 10'b1101110110;
    n1934[280] = 10'b1110011101;
    n1934[279] = 10'b1111000101;
    n1934[278] = 10'b1111101110;
    n1934[277] = 10'b0000011000;
    n1934[276] = 10'b0001000000;
    n1934[275] = 10'b0001101001;
    n1934[274] = 10'b0010001111;
    n1934[273] = 10'b0010110100;
    n1934[272] = 10'b0011010111;
    n1934[271] = 10'b0011111000;
    n1934[270] = 10'b0100010110;
    n1934[269] = 10'b0100110010;
    n1934[268] = 10'b0101001011;
    n1934[267] = 10'b0101100010;
    n1934[266] = 10'b0101110110;
    n1934[265] = 10'b0110001000;
    n1934[264] = 10'b0110011000;
    n1934[263] = 10'b0110100110;
    n1934[262] = 10'b0110110011;
    n1934[261] = 10'b0110111101;
    n1934[260] = 10'b0111000111;
    n1934[259] = 10'b0111001111;
    n1934[258] = 10'b0111010110;
    n1934[257] = 10'b0111011100;
    n1934[256] = 10'b0111111010;
    n1934[255] = 10'b1001000111;
    n1934[254] = 10'b1001111101;
    n1934[253] = 10'b1010110011;
    n1934[252] = 10'b1011101001;
    n1934[251] = 10'b1100011111;
    n1934[250] = 10'b1101010101;
    n1934[249] = 10'b1110001011;
    n1934[248] = 10'b1111000001;
    n1934[247] = 10'b1111110111;
    n1934[246] = 10'b0000101101;
    n1934[245] = 10'b0001100010;
    n1934[244] = 10'b0010011000;
    n1934[243] = 10'b0011001110;
    n1934[242] = 10'b0100000100;
    n1934[241] = 10'b0100111010;
    n1934[240] = 10'b0101110000;
    n1934[239] = 10'b0000000000;
    n1934[238] = 10'b0000000000;
    n1934[237] = 10'b0000000000;
    n1934[236] = 10'b0000000000;
    n1934[235] = 10'b0000000000;
    n1934[234] = 10'b0000000000;
    n1934[233] = 10'b0000000000;
    n1934[232] = 10'b0000000000;
    n1934[231] = 10'b0000000000;
    n1934[230] = 10'b0000000000;
    n1934[229] = 10'b0000000000;
    n1934[228] = 10'b0000000000;
    n1934[227] = 10'b0000000000;
    n1934[226] = 10'b0000000000;
    n1934[225] = 10'b0000000000;
    n1934[224] = 10'b0000000000;
    n1934[223] = 10'b1010111000;
    n1934[222] = 10'b1011101111;
    n1934[221] = 10'b1100100111;
    n1934[220] = 10'b1101011111;
    n1934[219] = 10'b1110010110;
    n1934[218] = 10'b1111001110;
    n1934[217] = 10'b0000000101;
    n1934[216] = 10'b0000111101;
    n1934[215] = 10'b0001110100;
    n1934[214] = 10'b0010101100;
    n1934[213] = 10'b0011100100;
    n1934[212] = 10'b0100011011;
    n1934[211] = 10'b0101010011;
    n1934[210] = 10'b0110001010;
    n1934[209] = 10'b0111000010;
    n1934[208] = 10'b0111111010;
    n1934[207] = 10'b0000000000;
    n1934[206] = 10'b0000000000;
    n1934[205] = 10'b0000000000;
    n1934[204] = 10'b0000000000;
    n1934[203] = 10'b0000000000;
    n1934[202] = 10'b0000000000;
    n1934[201] = 10'b0000000000;
    n1934[200] = 10'b0000000000;
    n1934[199] = 10'b0000000000;
    n1934[198] = 10'b0000000000;
    n1934[197] = 10'b0000000000;
    n1934[196] = 10'b0000000000;
    n1934[195] = 10'b0000000000;
    n1934[194] = 10'b0000000000;
    n1934[193] = 10'b0000000000;
    n1934[192] = 10'b0000000000;
    n1934[191] = 10'b1010111000;
    n1934[190] = 10'b1011100110;
    n1934[189] = 10'b1100010101;
    n1934[188] = 10'b1101000011;
    n1934[187] = 10'b1101110010;
    n1934[186] = 10'b1110100000;
    n1934[185] = 10'b1111001110;
    n1934[184] = 10'b1111111101;
    n1934[183] = 10'b0000101011;
    n1934[182] = 10'b0001011010;
    n1934[181] = 10'b0010001000;
    n1934[180] = 10'b0010110110;
    n1934[179] = 10'b0011100101;
    n1934[178] = 10'b0100010011;
    n1934[177] = 10'b0101000010;
    n1934[176] = 10'b0101110000;
    n1934[175] = 10'b0000000000;
    n1934[174] = 10'b0000000000;
    n1934[173] = 10'b0000000000;
    n1934[172] = 10'b0000000000;
    n1934[171] = 10'b0000000000;
    n1934[170] = 10'b0000000000;
    n1934[169] = 10'b0000000000;
    n1934[168] = 10'b0000000000;
    n1934[167] = 10'b0000000000;
    n1934[166] = 10'b0000000000;
    n1934[165] = 10'b0000000000;
    n1934[164] = 10'b0000000000;
    n1934[163] = 10'b0000000000;
    n1934[162] = 10'b0000000000;
    n1934[161] = 10'b0000000000;
    n1934[160] = 10'b0000000000;
    n1934[159] = 10'b1100000000;
    n1934[158] = 10'b1100101100;
    n1934[157] = 10'b1101011000;
    n1934[156] = 10'b1110000101;
    n1934[155] = 10'b1110110001;
    n1934[154] = 10'b1111011101;
    n1934[153] = 10'b0000001010;
    n1934[152] = 10'b0000110110;
    n1934[151] = 10'b0001100010;
    n1934[150] = 10'b0010001111;
    n1934[149] = 10'b0010111011;
    n1934[148] = 10'b0011101000;
    n1934[147] = 10'b0100010100;
    n1934[146] = 10'b0101000000;
    n1934[145] = 10'b0101101101;
    n1934[144] = 10'b0110011001;
    n1934[143] = 10'b0000000000;
    n1934[142] = 10'b0000000000;
    n1934[141] = 10'b0000000000;
    n1934[140] = 10'b0000000000;
    n1934[139] = 10'b0000000000;
    n1934[138] = 10'b0000000000;
    n1934[137] = 10'b0000000000;
    n1934[136] = 10'b0000000000;
    n1934[135] = 10'b0000000000;
    n1934[134] = 10'b0000000000;
    n1934[133] = 10'b0000000000;
    n1934[132] = 10'b0000000000;
    n1934[131] = 10'b0000000000;
    n1934[130] = 10'b0000000000;
    n1934[129] = 10'b0000000000;
    n1934[128] = 10'b0000000000;
    n1934[127] = 10'b1011001100;
    n1934[126] = 10'b1011111100;
    n1934[125] = 10'b1100101100;
    n1934[124] = 10'b1101011100;
    n1934[123] = 10'b1110001011;
    n1934[122] = 10'b1110111011;
    n1934[121] = 10'b1111101011;
    n1934[120] = 10'b0000011011;
    n1934[119] = 10'b0001001011;
    n1934[118] = 10'b0001111010;
    n1934[117] = 10'b0010101010;
    n1934[116] = 10'b0011011010;
    n1934[115] = 10'b0100001010;
    n1934[114] = 10'b0100111010;
    n1934[113] = 10'b0101101001;
    n1934[112] = 10'b0110011001;
    n1934[111] = 10'b0000000000;
    n1934[110] = 10'b0000000000;
    n1934[109] = 10'b0000000000;
    n1934[108] = 10'b0000000000;
    n1934[107] = 10'b0000000000;
    n1934[106] = 10'b0000000000;
    n1934[105] = 10'b0000000000;
    n1934[104] = 10'b0000000000;
    n1934[103] = 10'b0000000000;
    n1934[102] = 10'b0000000000;
    n1934[101] = 10'b0000000000;
    n1934[100] = 10'b0000000000;
    n1934[99] = 10'b0000000000;
    n1934[98] = 10'b0000000000;
    n1934[97] = 10'b0000000000;
    n1934[96] = 10'b0000000000;
    n1934[95] = 10'b1100000000;
    n1934[94] = 10'b1101011111;
    n1934[93] = 10'b1110111110;
    n1934[92] = 10'b0000011101;
    n1934[91] = 10'b0001111100;
    n1934[90] = 10'b0011011011;
    n1934[89] = 10'b0100111010;
    n1934[88] = 10'b0110011001;
    n1934[87] = 10'b0000000000;
    n1934[86] = 10'b0000000000;
    n1934[85] = 10'b0000000000;
    n1934[84] = 10'b0000000000;
    n1934[83] = 10'b0000000000;
    n1934[82] = 10'b0000000000;
    n1934[81] = 10'b0000000000;
    n1934[80] = 10'b0000000000;
    n1934[79] = 10'b0000000000;
    n1934[78] = 10'b0000000000;
    n1934[77] = 10'b0000000000;
    n1934[76] = 10'b0000000000;
    n1934[75] = 10'b0000000000;
    n1934[74] = 10'b0000000000;
    n1934[73] = 10'b0000000000;
    n1934[72] = 10'b0000000000;
    n1934[71] = 10'b0000000000;
    n1934[70] = 10'b0000000000;
    n1934[69] = 10'b0000000000;
    n1934[68] = 10'b0000000000;
    n1934[67] = 10'b0000000000;
    n1934[66] = 10'b0000000000;
    n1934[65] = 10'b0000000000;
    n1934[64] = 10'b0000000000;
    n1934[63] = 10'b1100000000;
    n1934[62] = 10'b1101010000;
    n1934[61] = 10'b1110100000;
    n1934[60] = 10'b1111110001;
    n1934[59] = 10'b0001000001;
    n1934[58] = 10'b0010010010;
    n1934[57] = 10'b0011100010;
    n1934[56] = 10'b0100110011;
    n1934[55] = 10'b0000000000;
    n1934[54] = 10'b0000000000;
    n1934[53] = 10'b0000000000;
    n1934[52] = 10'b0000000000;
    n1934[51] = 10'b0000000000;
    n1934[50] = 10'b0000000000;
    n1934[49] = 10'b0000000000;
    n1934[48] = 10'b0000000000;
    n1934[47] = 10'b0000000000;
    n1934[46] = 10'b0000000000;
    n1934[45] = 10'b0000000000;
    n1934[44] = 10'b0000000000;
    n1934[43] = 10'b0000000000;
    n1934[42] = 10'b0000000000;
    n1934[41] = 10'b0000000000;
    n1934[40] = 10'b0000000000;
    n1934[39] = 10'b0000000000;
    n1934[38] = 10'b0000000000;
    n1934[37] = 10'b0000000000;
    n1934[36] = 10'b0000000000;
    n1934[35] = 10'b0000000000;
    n1934[34] = 10'b0000000000;
    n1934[33] = 10'b0000000000;
    n1934[32] = 10'b0000000000;
    n1934[31] = 10'b1100110011;
    n1934[30] = 10'b1101111100;
    n1934[29] = 10'b1111000101;
    n1934[28] = 10'b0000001110;
    n1934[27] = 10'b0001010111;
    n1934[26] = 10'b0010100000;
    n1934[25] = 10'b0011101010;
    n1934[24] = 10'b0100110011;
    n1934[23] = 10'b0000000000;
    n1934[22] = 10'b0000000000;
    n1934[21] = 10'b0000000000;
    n1934[20] = 10'b0000000000;
    n1934[19] = 10'b0000000000;
    n1934[18] = 10'b0000000000;
    n1934[17] = 10'b0000000000;
    n1934[16] = 10'b0000000000;
    n1934[15] = 10'b0000000000;
    n1934[14] = 10'b0000000000;
    n1934[13] = 10'b0000000000;
    n1934[12] = 10'b0000000000;
    n1934[11] = 10'b0000000000;
    n1934[10] = 10'b0000000000;
    n1934[9] = 10'b0000000000;
    n1934[8] = 10'b0000000000;
    n1934[7] = 10'b0000000000;
    n1934[6] = 10'b0000000000;
    n1934[5] = 10'b0000000000;
    n1934[4] = 10'b0000000000;
    n1934[3] = 10'b0000000000;
    n1934[2] = 10'b0000000000;
    n1934[1] = 10'b0000000000;
    n1934[0] = 10'b0000000000;
    end
  assign n1936_data = n1934[n1935_o];
  /* TMS5220.vhd:559:103  */
  assign n1935_o = {n717_o, n710_o};
  /* TMS5220.vhd:567:133  */
  /* TMS5220.vhd:567:105  */
  assign n1937_o = n557_o[1:0];
  /* TMS5220.vhd:567:111  */
  assign n1938_o = n557_o[3:2];
  /* TMS5220.vhd:567:111  */
  assign n1939_o = n557_o[5:4];
  /* TMS5220.vhd:559:103  */
  assign n1940_o = n557_o[7:6];
  /* TMS5220.vhd:65:17  */
  assign n1941_o = n557_o[9:8];
  /* TMS5220.vhd:64:17  */
  assign n1942_o = n557_o[11:10];
  /* TMS5220.vhd:62:17  */
  assign n1943_o = n557_o[13:12];
  /* TMS5220.vhd:61:17  */
  assign n1944_o = n557_o[15:14];
  /* TMS5220.vhd:547:162  */
  assign n1945_o = n555_o[1:0];
  /* TMS5220.vhd:547:162  */
  always @*
    case (n1945_o)
      2'b00: n1946_o = n1937_o;
      2'b01: n1946_o = n1938_o;
      2'b10: n1946_o = n1939_o;
      2'b11: n1946_o = n1940_o;
    endcase
  /* TMS5220.vhd:547:162  */
  assign n1947_o = n555_o[1:0];
  /* TMS5220.vhd:547:162  */
  always @*
    case (n1947_o)
      2'b00: n1948_o = n1941_o;
      2'b01: n1948_o = n1942_o;
      2'b10: n1948_o = n1943_o;
      2'b11: n1948_o = n1944_o;
    endcase
  /* TMS5220.vhd:547:162  */
  assign n1949_o = n555_o[2];
  /* TMS5220.vhd:547:162  */
  assign n1950_o = n1949_o ? n1948_o : n1946_o;
  /* TMS5220.vhd:547:162  */
  assign n1951_o = n588_o[1:0];
  /* TMS5220.vhd:547:163  */
  assign n1952_o = n588_o[3:2];
  /* TMS5220.vhd:53:17  */
  assign n1953_o = n588_o[5:4];
  /* TMS5220.vhd:52:17  */
  assign n1954_o = n588_o[7:6];
  assign n1955_o = n588_o[9:8];
  /* TMS5220.vhd:722:17  */
  assign n1956_o = n588_o[11:10];
  /* TMS5220.vhd:722:17  */
  assign n1957_o = n588_o[13:12];
  /* TMS5220.vhd:722:17  */
  assign n1958_o = n588_o[15:14];
  /* TMS5220.vhd:554:160  */
  assign n1959_o = n586_o[1:0];
  /* TMS5220.vhd:554:160  */
  always @*
    case (n1959_o)
      2'b00: n1960_o = n1951_o;
      2'b01: n1960_o = n1952_o;
      2'b10: n1960_o = n1953_o;
      2'b11: n1960_o = n1954_o;
    endcase
  /* TMS5220.vhd:554:160  */
  assign n1961_o = n586_o[1:0];
  /* TMS5220.vhd:554:160  */
  always @*
    case (n1961_o)
      2'b00: n1962_o = n1955_o;
      2'b01: n1962_o = n1956_o;
      2'b10: n1962_o = n1957_o;
      2'b11: n1962_o = n1958_o;
    endcase
  /* TMS5220.vhd:554:160  */
  assign n1963_o = n586_o[2];
  /* TMS5220.vhd:554:160  */
  assign n1964_o = n1963_o ? n1962_o : n1960_o;
  /* TMS5220.vhd:554:160  */
  assign n1965_o = m_current_k[9:0];
  /* TMS5220.vhd:554:161  */
  assign n1966_o = m_current_k[19:10];
  /* TMS5220.vhd:722:17  */
  assign n1967_o = m_current_k[29:20];
  /* TMS5220.vhd:722:17  */
  assign n1968_o = m_current_k[39:30];
  /* TMS5220.vhd:722:17  */
  assign n1969_o = m_current_k[49:40];
  /* TMS5220.vhd:722:17  */
  assign n1970_o = m_current_k[59:50];
  /* TMS5220.vhd:722:17  */
  assign n1971_o = m_current_k[69:60];
  /* TMS5220.vhd:722:17  */
  assign n1972_o = m_current_k[79:70];
  /* TMS5220.vhd:722:17  */
  assign n1973_o = m_current_k[89:80];
  /* TMS5220.vhd:722:17  */
  assign n1974_o = m_current_k[99:90];
  /* TMS5220.vhd:558:91  */
  assign n1975_o = n617_o[1:0];
  /* TMS5220.vhd:558:91  */
  always @*
    case (n1975_o)
      2'b00: n1976_o = n1965_o;
      2'b01: n1976_o = n1966_o;
      2'b10: n1976_o = n1967_o;
      2'b11: n1976_o = n1968_o;
    endcase
  /* TMS5220.vhd:558:91  */
  assign n1977_o = n617_o[1:0];
  /* TMS5220.vhd:558:91  */
  always @*
    case (n1977_o)
      2'b00: n1978_o = n1969_o;
      2'b01: n1978_o = n1970_o;
      2'b10: n1978_o = n1971_o;
      2'b11: n1978_o = n1972_o;
    endcase
  /* TMS5220.vhd:846:51  */
  assign n1979_o = n617_o[0];
  /* TMS5220.vhd:558:91  */
  assign n1980_o = n1979_o ? n1974_o : n1973_o;
  /* TMS5220.vhd:846:51  */
  assign n1981_o = n617_o[2];
  /* TMS5220.vhd:558:91  */
  assign n1982_o = n1981_o ? n1978_o : n1976_o;
  /* TMS5220.vhd:814:112  */
  assign n1983_o = n617_o[3];
  /* TMS5220.vhd:558:91  */
  assign n1984_o = n1983_o ? n1980_o : n1982_o;
  /* TMS5220.vhd:558:91  */
  assign n1985_o = m_new_frame_k_idx[4:0];
  /* TMS5220.vhd:558:96  */
  assign n1986_o = m_new_frame_k_idx[9:5];
  /* TMS5220.vhd:796:112  */
  assign n1987_o = m_new_frame_k_idx[14:10];
  /* TMS5220.vhd:793:112  */
  assign n1988_o = m_new_frame_k_idx[19:15];
  /* TMS5220.vhd:790:112  */
  assign n1989_o = m_new_frame_k_idx[24:20];
  /* TMS5220.vhd:772:92  */
  assign n1990_o = m_new_frame_k_idx[29:25];
  /* TMS5220.vhd:752:85  */
  assign n1991_o = m_new_frame_k_idx[34:30];
  /* TMS5220.vhd:720:9  */
  assign n1992_o = m_new_frame_k_idx[39:35];
  assign n1993_o = m_new_frame_k_idx[44:40];
  /* TMS5220.vhd:700:17  */
  assign n1994_o = m_new_frame_k_idx[49:45];
  /* TMS5220.vhd:559:125  */
  assign n1995_o = n626_o[1:0];
  /* TMS5220.vhd:559:125  */
  always @*
    case (n1995_o)
      2'b00: n1996_o = n1985_o;
      2'b01: n1996_o = n1986_o;
      2'b10: n1996_o = n1987_o;
      2'b11: n1996_o = n1988_o;
    endcase
  /* TMS5220.vhd:559:125  */
  assign n1997_o = n626_o[1:0];
  /* TMS5220.vhd:559:125  */
  always @*
    case (n1997_o)
      2'b00: n1998_o = n1989_o;
      2'b01: n1998_o = n1990_o;
      2'b10: n1998_o = n1991_o;
      2'b11: n1998_o = n1992_o;
    endcase
  /* TMS5220.vhd:676:9  */
  assign n1999_o = n626_o[0];
  /* TMS5220.vhd:559:125  */
  assign n2000_o = n1999_o ? n1994_o : n1993_o;
  /* TMS5220.vhd:664:17  */
  assign n2001_o = n626_o[2];
  /* TMS5220.vhd:559:125  */
  assign n2002_o = n2001_o ? n1998_o : n1996_o;
  /* TMS5220.vhd:662:9  */
  assign n2003_o = n626_o[3];
  /* TMS5220.vhd:559:125  */
  assign n2004_o = n2003_o ? n2000_o : n2002_o;
  /* TMS5220.vhd:559:125  */
  assign n2005_o = m_current_k[9:0];
  /* TMS5220.vhd:559:130  */
  assign n2006_o = m_current_k[19:10];
  /* TMS5220.vhd:633:17  */
  assign n2007_o = m_current_k[29:20];
  /* TMS5220.vhd:633:17  */
  assign n2008_o = m_current_k[39:30];
  /* TMS5220.vhd:633:17  */
  assign n2009_o = m_current_k[49:40];
  assign n2010_o = m_current_k[59:50];
  assign n2011_o = m_current_k[69:60];
  assign n2012_o = m_current_k[79:70];
  /* TMS5220.vhd:631:9  */
  assign n2013_o = m_current_k[89:80];
  assign n2014_o = m_current_k[99:90];
  /* TMS5220.vhd:559:149  */
  assign n2015_o = n648_o[1:0];
  /* TMS5220.vhd:559:149  */
  always @*
    case (n2015_o)
      2'b00: n2016_o = n2005_o;
      2'b01: n2016_o = n2006_o;
      2'b10: n2016_o = n2007_o;
      2'b11: n2016_o = n2008_o;
    endcase
  /* TMS5220.vhd:559:149  */
  assign n2017_o = n648_o[1:0];
  /* TMS5220.vhd:559:149  */
  always @*
    case (n2017_o)
      2'b00: n2018_o = n2009_o;
      2'b01: n2018_o = n2010_o;
      2'b10: n2018_o = n2011_o;
      2'b11: n2018_o = n2012_o;
    endcase
  /* TMS5220.vhd:590:60  */
  assign n2019_o = n648_o[0];
  /* TMS5220.vhd:559:149  */
  assign n2020_o = n2019_o ? n2014_o : n2013_o;
  assign n2021_o = n648_o[2];
  /* TMS5220.vhd:559:149  */
  assign n2022_o = n2021_o ? n2018_o : n2016_o;
  /* TMS5220.vhd:534:17  */
  assign n2023_o = n648_o[3];
  /* TMS5220.vhd:559:149  */
  assign n2024_o = n2023_o ? n2020_o : n2022_o;
  /* TMS5220.vhd:559:149  */
  assign n2025_o = n657_o[1:0];
  /* TMS5220.vhd:559:154  */
  assign n2026_o = n657_o[3:2];
  /* TMS5220.vhd:532:9  */
  assign n2027_o = n657_o[5:4];
  assign n2028_o = n657_o[7:6];
  /* TMS5220.vhd:511:17  */
  assign n2029_o = n657_o[9:8];
  /* TMS5220.vhd:511:17  */
  assign n2030_o = n657_o[11:10];
  /* TMS5220.vhd:509:9  */
  assign n2031_o = n657_o[13:12];
  assign n2032_o = n657_o[15:14];
  /* TMS5220.vhd:559:177  */
  assign n2033_o = n655_o[1:0];
  /* TMS5220.vhd:559:177  */
  always @*
    case (n2033_o)
      2'b00: n2034_o = n2025_o;
      2'b01: n2034_o = n2026_o;
      2'b10: n2034_o = n2027_o;
      2'b11: n2034_o = n2028_o;
    endcase
  /* TMS5220.vhd:559:177  */
  assign n2035_o = n655_o[1:0];
  /* TMS5220.vhd:559:177  */
  always @*
    case (n2035_o)
      2'b00: n2036_o = n2029_o;
      2'b01: n2036_o = n2030_o;
      2'b10: n2036_o = n2031_o;
      2'b11: n2036_o = n2032_o;
    endcase
  /* TMS5220.vhd:559:177  */
  assign n2037_o = n655_o[2];
  /* TMS5220.vhd:559:177  */
  assign n2038_o = n2037_o ? n2036_o : n2034_o;
  /* TMS5220.vhd:558:57  */
  assign n2039_o = n610_o[3];
  /* TMS5220.vhd:558:57  */
  assign n2040_o = ~n2039_o;
  /* TMS5220.vhd:558:57  */
  assign n2041_o = n610_o[2];
  /* TMS5220.vhd:558:57  */
  assign n2042_o = ~n2041_o;
  /* TMS5220.vhd:558:57  */
  assign n2043_o = n2040_o & n2042_o;
  /* TMS5220.vhd:558:57  */
  assign n2044_o = n2040_o & n2041_o;
  /* TMS5220.vhd:558:57  */
  assign n2045_o = n2039_o & n2042_o;
  /* TMS5220.vhd:558:57  */
  assign n2046_o = n610_o[1];
  /* TMS5220.vhd:558:57  */
  assign n2047_o = ~n2046_o;
  /* TMS5220.vhd:558:57  */
  assign n2048_o = n2043_o & n2047_o;
  /* TMS5220.vhd:558:57  */
  assign n2049_o = n2043_o & n2046_o;
  /* TMS5220.vhd:558:57  */
  assign n2050_o = n2044_o & n2047_o;
  /* TMS5220.vhd:558:57  */
  assign n2051_o = n2044_o & n2046_o;
  /* TMS5220.vhd:558:57  */
  assign n2052_o = n2045_o & n2047_o;
  /* TMS5220.vhd:558:57  */
  assign n2053_o = n610_o[0];
  /* TMS5220.vhd:558:57  */
  assign n2054_o = ~n2053_o;
  /* TMS5220.vhd:558:57  */
  assign n2055_o = n2048_o & n2054_o;
  /* TMS5220.vhd:558:57  */
  assign n2056_o = n2048_o & n2053_o;
  /* TMS5220.vhd:558:57  */
  assign n2057_o = n2049_o & n2054_o;
  /* TMS5220.vhd:558:57  */
  assign n2058_o = n2049_o & n2053_o;
  /* TMS5220.vhd:558:57  */
  assign n2059_o = n2050_o & n2054_o;
  /* TMS5220.vhd:558:57  */
  assign n2060_o = n2050_o & n2053_o;
  /* TMS5220.vhd:558:57  */
  assign n2061_o = n2051_o & n2054_o;
  /* TMS5220.vhd:558:57  */
  assign n2062_o = n2051_o & n2053_o;
  /* TMS5220.vhd:558:57  */
  assign n2063_o = n2052_o & n2054_o;
  /* TMS5220.vhd:558:57  */
  assign n2064_o = n2052_o & n2053_o;
  /* TMS5220.vhd:351:17  */
  assign n2065_o = m_current_k[9:0];
  /* TMS5220.vhd:558:57  */
  assign n2066_o = n2055_o ? n663_o : n2065_o;
  assign n2067_o = m_current_k[19:10];
  /* TMS5220.vhd:558:57  */
  assign n2068_o = n2056_o ? n663_o : n2067_o;
  /* TMS5220.vhd:336:9  */
  assign n2069_o = m_current_k[29:20];
  /* TMS5220.vhd:558:57  */
  assign n2070_o = n2057_o ? n663_o : n2069_o;
  /* TMS5220.vhd:319:17  */
  assign n2071_o = m_current_k[39:30];
  /* TMS5220.vhd:558:57  */
  assign n2072_o = n2058_o ? n663_o : n2071_o;
  /* TMS5220.vhd:317:9  */
  assign n2073_o = m_current_k[49:40];
  /* TMS5220.vhd:558:57  */
  assign n2074_o = n2059_o ? n663_o : n2073_o;
  assign n2075_o = m_current_k[59:50];
  /* TMS5220.vhd:558:57  */
  assign n2076_o = n2060_o ? n663_o : n2075_o;
  /* TMS5220.vhd:269:17  */
  assign n2077_o = m_current_k[69:60];
  /* TMS5220.vhd:558:57  */
  assign n2078_o = n2061_o ? n663_o : n2077_o;
  /* TMS5220.vhd:269:17  */
  assign n2079_o = m_current_k[79:70];
  /* TMS5220.vhd:558:57  */
  assign n2080_o = n2062_o ? n663_o : n2079_o;
  /* TMS5220.vhd:269:17  */
  assign n2081_o = m_current_k[89:80];
  /* TMS5220.vhd:558:57  */
  assign n2082_o = n2063_o ? n663_o : n2081_o;
  /* TMS5220.vhd:246:31  */
  assign n2083_o = m_current_k[99:90];
  /* TMS5220.vhd:558:57  */
  assign n2084_o = n2064_o ? n663_o : n2083_o;
  assign n2085_o = {n2084_o, n2082_o, n2080_o, n2078_o, n2076_o, n2074_o, n2072_o, n2070_o, n2068_o, n2066_o};
  /* TMS5220.vhd:563:57  */
  assign n2086_o = n676_o[3];
  /* TMS5220.vhd:563:57  */
  assign n2087_o = ~n2086_o;
  /* TMS5220.vhd:563:57  */
  assign n2088_o = n676_o[2];
  /* TMS5220.vhd:563:57  */
  assign n2089_o = ~n2088_o;
  /* TMS5220.vhd:563:57  */
  assign n2090_o = n2087_o & n2089_o;
  /* TMS5220.vhd:563:57  */
  assign n2091_o = n2087_o & n2088_o;
  /* TMS5220.vhd:563:57  */
  assign n2092_o = n2086_o & n2089_o;
  /* TMS5220.vhd:563:57  */
  assign n2093_o = n676_o[1];
  /* TMS5220.vhd:563:57  */
  assign n2094_o = ~n2093_o;
  /* TMS5220.vhd:563:57  */
  assign n2095_o = n2090_o & n2094_o;
  /* TMS5220.vhd:563:57  */
  assign n2096_o = n2090_o & n2093_o;
  /* TMS5220.vhd:563:57  */
  assign n2097_o = n2091_o & n2094_o;
  /* TMS5220.vhd:563:57  */
  assign n2098_o = n2091_o & n2093_o;
  /* TMS5220.vhd:563:57  */
  assign n2099_o = n2092_o & n2094_o;
  /* TMS5220.vhd:563:57  */
  assign n2100_o = n676_o[0];
  /* TMS5220.vhd:563:57  */
  assign n2101_o = ~n2100_o;
  /* TMS5220.vhd:563:57  */
  assign n2102_o = n2095_o & n2101_o;
  /* TMS5220.vhd:563:57  */
  assign n2103_o = n2095_o & n2100_o;
  /* TMS5220.vhd:563:57  */
  assign n2104_o = n2096_o & n2101_o;
  /* TMS5220.vhd:563:57  */
  assign n2105_o = n2096_o & n2100_o;
  /* TMS5220.vhd:563:57  */
  assign n2106_o = n2097_o & n2101_o;
  /* TMS5220.vhd:563:57  */
  assign n2107_o = n2097_o & n2100_o;
  /* TMS5220.vhd:563:57  */
  assign n2108_o = n2098_o & n2101_o;
  /* TMS5220.vhd:563:57  */
  assign n2109_o = n2098_o & n2100_o;
  /* TMS5220.vhd:563:57  */
  assign n2110_o = n2099_o & n2101_o;
  /* TMS5220.vhd:563:57  */
  assign n2111_o = n2099_o & n2100_o;
  assign n2112_o = m_current_k[9:0];
  /* TMS5220.vhd:563:57  */
  assign n2113_o = n2102_o ? 10'b0000000000 : n2112_o;
  assign n2114_o = m_current_k[19:10];
  /* TMS5220.vhd:563:57  */
  assign n2115_o = n2103_o ? 10'b0000000000 : n2114_o;
  assign n2116_o = m_current_k[29:20];
  /* TMS5220.vhd:563:57  */
  assign n2117_o = n2104_o ? 10'b0000000000 : n2116_o;
  assign n2118_o = m_current_k[39:30];
  /* TMS5220.vhd:563:57  */
  assign n2119_o = n2105_o ? 10'b0000000000 : n2118_o;
  assign n2120_o = m_current_k[49:40];
  /* TMS5220.vhd:563:57  */
  assign n2121_o = n2106_o ? 10'b0000000000 : n2120_o;
  assign n2122_o = m_current_k[59:50];
  /* TMS5220.vhd:563:57  */
  assign n2123_o = n2107_o ? 10'b0000000000 : n2122_o;
  assign n2124_o = m_current_k[69:60];
  /* TMS5220.vhd:563:57  */
  assign n2125_o = n2108_o ? 10'b0000000000 : n2124_o;
  assign n2126_o = m_current_k[79:70];
  /* TMS5220.vhd:563:57  */
  assign n2127_o = n2109_o ? 10'b0000000000 : n2126_o;
  assign n2128_o = m_current_k[89:80];
  /* TMS5220.vhd:563:57  */
  assign n2129_o = n2110_o ? 10'b0000000000 : n2128_o;
  assign n2130_o = m_current_k[99:90];
  /* TMS5220.vhd:563:57  */
  assign n2131_o = n2111_o ? 10'b0000000000 : n2130_o;
  assign n2132_o = {n2131_o, n2129_o, n2127_o, n2125_o, n2123_o, n2121_o, n2119_o, n2117_o, n2115_o, n2113_o};
  /* TMS5220.vhd:563:73  */
  assign n2133_o = m_current_k[9:0];
  /* TMS5220.vhd:563:57  */
  assign n2134_o = m_current_k[19:10];
  assign n2135_o = m_current_k[29:20];
  assign n2136_o = m_current_k[39:30];
  assign n2137_o = m_current_k[49:40];
  assign n2138_o = m_current_k[59:50];
  assign n2139_o = m_current_k[69:60];
  assign n2140_o = m_current_k[79:70];
  assign n2141_o = m_current_k[89:80];
  assign n2142_o = m_current_k[99:90];
  /* TMS5220.vhd:566:99  */
  assign n2143_o = n697_o[1:0];
  /* TMS5220.vhd:566:99  */
  always @*
    case (n2143_o)
      2'b00: n2144_o = n2133_o;
      2'b01: n2144_o = n2134_o;
      2'b10: n2144_o = n2135_o;
      2'b11: n2144_o = n2136_o;
    endcase
  /* TMS5220.vhd:566:99  */
  assign n2145_o = n697_o[1:0];
  /* TMS5220.vhd:566:99  */
  always @*
    case (n2145_o)
      2'b00: n2146_o = n2137_o;
      2'b01: n2146_o = n2138_o;
      2'b10: n2146_o = n2139_o;
      2'b11: n2146_o = n2140_o;
    endcase
  assign n2147_o = n697_o[0];
  /* TMS5220.vhd:566:99  */
  assign n2148_o = n2147_o ? n2142_o : n2141_o;
  assign n2149_o = n697_o[2];
  /* TMS5220.vhd:566:99  */
  assign n2150_o = n2149_o ? n2146_o : n2144_o;
  assign n2151_o = n697_o[3];
  /* TMS5220.vhd:566:99  */
  assign n2152_o = n2151_o ? n2148_o : n2150_o;
  /* TMS5220.vhd:566:99  */
  assign n2153_o = m_new_frame_k_idx[4:0];
  /* TMS5220.vhd:566:104  */
  assign n2154_o = m_new_frame_k_idx[9:5];
  assign n2155_o = m_new_frame_k_idx[14:10];
  assign n2156_o = m_new_frame_k_idx[19:15];
  assign n2157_o = m_new_frame_k_idx[24:20];
  assign n2158_o = m_new_frame_k_idx[29:25];
  assign n2159_o = m_new_frame_k_idx[34:30];
  assign n2160_o = m_new_frame_k_idx[39:35];
  assign n2161_o = m_new_frame_k_idx[44:40];
  assign n2162_o = m_new_frame_k_idx[49:45];
  /* TMS5220.vhd:567:133  */
  assign n2163_o = n706_o[1:0];
  /* TMS5220.vhd:567:133  */
  always @*
    case (n2163_o)
      2'b00: n2164_o = n2153_o;
      2'b01: n2164_o = n2154_o;
      2'b10: n2164_o = n2155_o;
      2'b11: n2164_o = n2156_o;
    endcase
  /* TMS5220.vhd:567:133  */
  assign n2165_o = n706_o[1:0];
  /* TMS5220.vhd:567:133  */
  always @*
    case (n2165_o)
      2'b00: n2166_o = n2157_o;
      2'b01: n2166_o = n2158_o;
      2'b10: n2166_o = n2159_o;
      2'b11: n2166_o = n2160_o;
    endcase
  assign n2167_o = n706_o[0];
  /* TMS5220.vhd:567:133  */
  assign n2168_o = n2167_o ? n2162_o : n2161_o;
  assign n2169_o = n706_o[2];
  /* TMS5220.vhd:567:133  */
  assign n2170_o = n2169_o ? n2166_o : n2164_o;
  assign n2171_o = n706_o[3];
  /* TMS5220.vhd:567:133  */
  assign n2172_o = n2171_o ? n2168_o : n2170_o;
  /* TMS5220.vhd:567:133  */
  assign n2173_o = m_current_k[9:0];
  /* TMS5220.vhd:567:138  */
  assign n2174_o = m_current_k[19:10];
  assign n2175_o = m_current_k[29:20];
  assign n2176_o = m_current_k[39:30];
  assign n2177_o = m_current_k[49:40];
  assign n2178_o = m_current_k[59:50];
  assign n2179_o = m_current_k[69:60];
  assign n2180_o = m_current_k[79:70];
  assign n2181_o = m_current_k[89:80];
  assign n2182_o = m_current_k[99:90];
  /* TMS5220.vhd:567:157  */
  assign n2183_o = n728_o[1:0];
  /* TMS5220.vhd:567:157  */
  always @*
    case (n2183_o)
      2'b00: n2184_o = n2173_o;
      2'b01: n2184_o = n2174_o;
      2'b10: n2184_o = n2175_o;
      2'b11: n2184_o = n2176_o;
    endcase
  /* TMS5220.vhd:567:157  */
  assign n2185_o = n728_o[1:0];
  /* TMS5220.vhd:567:157  */
  always @*
    case (n2185_o)
      2'b00: n2186_o = n2177_o;
      2'b01: n2186_o = n2178_o;
      2'b10: n2186_o = n2179_o;
      2'b11: n2186_o = n2180_o;
    endcase
  assign n2187_o = n728_o[0];
  /* TMS5220.vhd:567:157  */
  assign n2188_o = n2187_o ? n2182_o : n2181_o;
  assign n2189_o = n728_o[2];
  /* TMS5220.vhd:567:157  */
  assign n2190_o = n2189_o ? n2186_o : n2184_o;
  assign n2191_o = n728_o[3];
  /* TMS5220.vhd:567:157  */
  assign n2192_o = n2191_o ? n2188_o : n2190_o;
  /* TMS5220.vhd:567:157  */
  assign n2193_o = n737_o[1:0];
  /* TMS5220.vhd:567:162  */
  assign n2194_o = n737_o[3:2];
  assign n2195_o = n737_o[5:4];
  assign n2196_o = n737_o[7:6];
  assign n2197_o = n737_o[9:8];
  assign n2198_o = n737_o[11:10];
  assign n2199_o = n737_o[13:12];
  assign n2200_o = n737_o[15:14];
  /* TMS5220.vhd:567:185  */
  assign n2201_o = n735_o[1:0];
  /* TMS5220.vhd:567:185  */
  always @*
    case (n2201_o)
      2'b00: n2202_o = n2193_o;
      2'b01: n2202_o = n2194_o;
      2'b10: n2202_o = n2195_o;
      2'b11: n2202_o = n2196_o;
    endcase
  /* TMS5220.vhd:567:185  */
  assign n2203_o = n735_o[1:0];
  /* TMS5220.vhd:567:185  */
  always @*
    case (n2203_o)
      2'b00: n2204_o = n2197_o;
      2'b01: n2204_o = n2198_o;
      2'b10: n2204_o = n2199_o;
      2'b11: n2204_o = n2200_o;
    endcase
  /* TMS5220.vhd:567:185  */
  assign n2205_o = n735_o[2];
  /* TMS5220.vhd:567:185  */
  assign n2206_o = n2205_o ? n2204_o : n2202_o;
  /* TMS5220.vhd:566:65  */
  assign n2207_o = n690_o[3];
  /* TMS5220.vhd:566:65  */
  assign n2208_o = ~n2207_o;
  /* TMS5220.vhd:566:65  */
  assign n2209_o = n690_o[2];
  /* TMS5220.vhd:566:65  */
  assign n2210_o = ~n2209_o;
  /* TMS5220.vhd:566:65  */
  assign n2211_o = n2208_o & n2210_o;
  /* TMS5220.vhd:566:65  */
  assign n2212_o = n2208_o & n2209_o;
  /* TMS5220.vhd:566:65  */
  assign n2213_o = n2207_o & n2210_o;
  /* TMS5220.vhd:566:65  */
  assign n2214_o = n690_o[1];
  /* TMS5220.vhd:566:65  */
  assign n2215_o = ~n2214_o;
  /* TMS5220.vhd:566:65  */
  assign n2216_o = n2211_o & n2215_o;
  /* TMS5220.vhd:566:65  */
  assign n2217_o = n2211_o & n2214_o;
  /* TMS5220.vhd:566:65  */
  assign n2218_o = n2212_o & n2215_o;
  /* TMS5220.vhd:566:65  */
  assign n2219_o = n2212_o & n2214_o;
  /* TMS5220.vhd:566:65  */
  assign n2220_o = n2213_o & n2215_o;
  /* TMS5220.vhd:566:65  */
  assign n2221_o = n690_o[0];
  /* TMS5220.vhd:566:65  */
  assign n2222_o = ~n2221_o;
  /* TMS5220.vhd:566:65  */
  assign n2223_o = n2216_o & n2222_o;
  /* TMS5220.vhd:566:65  */
  assign n2224_o = n2216_o & n2221_o;
  /* TMS5220.vhd:566:65  */
  assign n2225_o = n2217_o & n2222_o;
  /* TMS5220.vhd:566:65  */
  assign n2226_o = n2217_o & n2221_o;
  /* TMS5220.vhd:566:65  */
  assign n2227_o = n2218_o & n2222_o;
  /* TMS5220.vhd:566:65  */
  assign n2228_o = n2218_o & n2221_o;
  /* TMS5220.vhd:566:65  */
  assign n2229_o = n2219_o & n2222_o;
  /* TMS5220.vhd:566:65  */
  assign n2230_o = n2219_o & n2221_o;
  /* TMS5220.vhd:566:65  */
  assign n2231_o = n2220_o & n2222_o;
  /* TMS5220.vhd:566:65  */
  assign n2232_o = n2220_o & n2221_o;
  assign n2233_o = m_current_k[9:0];
  /* TMS5220.vhd:566:65  */
  assign n2234_o = n2223_o ? n743_o : n2233_o;
  assign n2235_o = m_current_k[19:10];
  /* TMS5220.vhd:566:65  */
  assign n2236_o = n2224_o ? n743_o : n2235_o;
  assign n2237_o = m_current_k[29:20];
  /* TMS5220.vhd:566:65  */
  assign n2238_o = n2225_o ? n743_o : n2237_o;
  assign n2239_o = m_current_k[39:30];
  /* TMS5220.vhd:566:65  */
  assign n2240_o = n2226_o ? n743_o : n2239_o;
  assign n2241_o = m_current_k[49:40];
  /* TMS5220.vhd:566:65  */
  assign n2242_o = n2227_o ? n743_o : n2241_o;
  assign n2243_o = m_current_k[59:50];
  /* TMS5220.vhd:566:65  */
  assign n2244_o = n2228_o ? n743_o : n2243_o;
  assign n2245_o = m_current_k[69:60];
  /* TMS5220.vhd:566:65  */
  assign n2246_o = n2229_o ? n743_o : n2245_o;
  assign n2247_o = m_current_k[79:70];
  /* TMS5220.vhd:566:65  */
  assign n2248_o = n2230_o ? n743_o : n2247_o;
  assign n2249_o = m_current_k[89:80];
  /* TMS5220.vhd:566:65  */
  assign n2250_o = n2231_o ? n743_o : n2249_o;
  assign n2251_o = m_current_k[99:90];
  /* TMS5220.vhd:566:65  */
  assign n2252_o = n2232_o ? n743_o : n2251_o;
  assign n2253_o = {n2252_o, n2250_o, n2248_o, n2246_o, n2244_o, n2242_o, n2240_o, n2238_o, n2236_o, n2234_o};
  /* TMS5220.vhd:566:81  */
  assign n2254_o = n1469_o[2:0];
  /* TMS5220.vhd:566:65  */
  assign n2255_o = n1469_o[5:3];
  assign n2256_o = n1469_o[8:6];
  assign n2257_o = n1469_o[11:9];
  assign n2258_o = n1469_o[14:12];
  assign n2259_o = n1469_o[17:15];
  assign n2260_o = n1469_o[20:18];
  assign n2261_o = n1469_o[23:21];
  assign n2262_o = n1469_o[26:24];
  assign n2263_o = n1469_o[29:27];
  /* TMS5220.vhd:784:93  */
  assign n2264_o = n1467_o[1:0];
  /* TMS5220.vhd:784:93  */
  always @*
    case (n2264_o)
      2'b00: n2265_o = n2254_o;
      2'b01: n2265_o = n2255_o;
      2'b10: n2265_o = n2256_o;
      2'b11: n2265_o = n2257_o;
    endcase
  /* TMS5220.vhd:784:93  */
  assign n2266_o = n1467_o[1:0];
  /* TMS5220.vhd:784:93  */
  always @*
    case (n2266_o)
      2'b00: n2267_o = n2258_o;
      2'b01: n2267_o = n2259_o;
      2'b10: n2267_o = n2260_o;
      2'b11: n2267_o = n2261_o;
    endcase
  assign n2268_o = n1467_o[0];
  /* TMS5220.vhd:784:93  */
  assign n2269_o = n2268_o ? n2263_o : n2262_o;
  assign n2270_o = n1467_o[2];
  /* TMS5220.vhd:784:93  */
  assign n2271_o = n2270_o ? n2267_o : n2265_o;
  assign n2272_o = n1467_o[3];
  /* TMS5220.vhd:784:93  */
  assign n2273_o = n2272_o ? n2269_o : n2271_o;
  /* TMS5220.vhd:784:93  */
  assign n2274_o = n1483_o[2:0];
  /* TMS5220.vhd:784:98  */
  assign n2275_o = n1483_o[5:3];
  assign n2276_o = n1483_o[8:6];
  assign n2277_o = n1483_o[11:9];
  assign n2278_o = n1483_o[14:12];
  assign n2279_o = n1483_o[17:15];
  assign n2280_o = n1483_o[20:18];
  assign n2281_o = n1483_o[23:21];
  assign n2282_o = n1483_o[26:24];
  assign n2283_o = n1483_o[29:27];
  /* TMS5220.vhd:785:98  */
  assign n2284_o = n1481_o[1:0];
  /* TMS5220.vhd:785:98  */
  always @*
    case (n2284_o)
      2'b00: n2285_o = n2274_o;
      2'b01: n2285_o = n2275_o;
      2'b10: n2285_o = n2276_o;
      2'b11: n2285_o = n2277_o;
    endcase
  /* TMS5220.vhd:785:98  */
  assign n2286_o = n1481_o[1:0];
  /* TMS5220.vhd:785:98  */
  always @*
    case (n2286_o)
      2'b00: n2287_o = n2278_o;
      2'b01: n2287_o = n2279_o;
      2'b10: n2287_o = n2280_o;
      2'b11: n2287_o = n2281_o;
    endcase
  assign n2288_o = n1481_o[0];
  /* TMS5220.vhd:785:98  */
  assign n2289_o = n2288_o ? n2283_o : n2282_o;
  assign n2290_o = n1481_o[2];
  /* TMS5220.vhd:785:98  */
  assign n2291_o = n2290_o ? n2287_o : n2285_o;
  assign n2292_o = n1481_o[3];
  /* TMS5220.vhd:785:98  */
  assign n2293_o = n2292_o ? n2289_o : n2291_o;
  /* TMS5220.vhd:785:98  */
  assign n2294_o = n1495_o[2:0];
  /* TMS5220.vhd:785:103  */
  assign n2295_o = n1495_o[5:3];
  assign n2296_o = n1495_o[8:6];
  assign n2297_o = n1495_o[11:9];
  assign n2298_o = n1495_o[14:12];
  assign n2299_o = n1495_o[17:15];
  assign n2300_o = n1495_o[20:18];
  assign n2301_o = n1495_o[23:21];
  assign n2302_o = n1495_o[26:24];
  assign n2303_o = n1495_o[29:27];
  /* TMS5220.vhd:787:76  */
  assign n2304_o = n1493_o[1:0];
  /* TMS5220.vhd:787:76  */
  always @*
    case (n2304_o)
      2'b00: n2305_o = n2294_o;
      2'b01: n2305_o = n2295_o;
      2'b10: n2305_o = n2296_o;
      2'b11: n2305_o = n2297_o;
    endcase
  /* TMS5220.vhd:787:76  */
  assign n2306_o = n1493_o[1:0];
  /* TMS5220.vhd:787:76  */
  always @*
    case (n2306_o)
      2'b00: n2307_o = n2298_o;
      2'b01: n2307_o = n2299_o;
      2'b10: n2307_o = n2300_o;
      2'b11: n2307_o = n2301_o;
    endcase
  assign n2308_o = n1493_o[0];
  /* TMS5220.vhd:787:76  */
  assign n2309_o = n2308_o ? n2303_o : n2302_o;
  assign n2310_o = n1493_o[2];
  /* TMS5220.vhd:787:76  */
  assign n2311_o = n2310_o ? n2307_o : n2305_o;
  assign n2312_o = n1493_o[3];
  /* TMS5220.vhd:787:76  */
  assign n2313_o = n2312_o ? n2309_o : n2311_o;
  /* TMS5220.vhd:790:81  */
  assign n2314_o = n1505_o[3];
  /* TMS5220.vhd:790:81  */
  assign n2315_o = ~n2314_o;
  /* TMS5220.vhd:790:81  */
  assign n2316_o = n1505_o[2];
  /* TMS5220.vhd:790:81  */
  assign n2317_o = ~n2316_o;
  /* TMS5220.vhd:790:81  */
  assign n2318_o = n2315_o & n2317_o;
  /* TMS5220.vhd:790:81  */
  assign n2319_o = n2315_o & n2316_o;
  /* TMS5220.vhd:790:81  */
  assign n2320_o = n2314_o & n2317_o;
  /* TMS5220.vhd:790:81  */
  assign n2321_o = n1505_o[1];
  /* TMS5220.vhd:790:81  */
  assign n2322_o = ~n2321_o;
  /* TMS5220.vhd:790:81  */
  assign n2323_o = n2318_o & n2322_o;
  /* TMS5220.vhd:790:81  */
  assign n2324_o = n2318_o & n2321_o;
  /* TMS5220.vhd:790:81  */
  assign n2325_o = n2319_o & n2322_o;
  /* TMS5220.vhd:790:81  */
  assign n2326_o = n2319_o & n2321_o;
  /* TMS5220.vhd:790:81  */
  assign n2327_o = n2320_o & n2322_o;
  /* TMS5220.vhd:790:81  */
  assign n2328_o = n1505_o[0];
  /* TMS5220.vhd:790:81  */
  assign n2329_o = ~n2328_o;
  /* TMS5220.vhd:790:81  */
  assign n2330_o = n2323_o & n2329_o;
  /* TMS5220.vhd:790:81  */
  assign n2331_o = n2323_o & n2328_o;
  /* TMS5220.vhd:790:81  */
  assign n2332_o = n2324_o & n2329_o;
  /* TMS5220.vhd:790:81  */
  assign n2333_o = n2324_o & n2328_o;
  /* TMS5220.vhd:790:81  */
  assign n2334_o = n2325_o & n2329_o;
  /* TMS5220.vhd:790:81  */
  assign n2335_o = n2325_o & n2328_o;
  /* TMS5220.vhd:790:81  */
  assign n2336_o = n2326_o & n2329_o;
  /* TMS5220.vhd:790:81  */
  assign n2337_o = n2326_o & n2328_o;
  /* TMS5220.vhd:790:81  */
  assign n2338_o = n2327_o & n2329_o;
  /* TMS5220.vhd:790:81  */
  assign n2339_o = n2327_o & n2328_o;
  assign n2340_o = tmp_new_frame_k_idx[4:0];
  /* TMS5220.vhd:790:81  */
  assign n2341_o = n2330_o ? n1507_o : n2340_o;
  assign n2342_o = tmp_new_frame_k_idx[9:5];
  /* TMS5220.vhd:790:81  */
  assign n2343_o = n2331_o ? n1507_o : n2342_o;
  assign n2344_o = tmp_new_frame_k_idx[14:10];
  /* TMS5220.vhd:790:81  */
  assign n2345_o = n2332_o ? n1507_o : n2344_o;
  assign n2346_o = tmp_new_frame_k_idx[19:15];
  /* TMS5220.vhd:790:81  */
  assign n2347_o = n2333_o ? n1507_o : n2346_o;
  assign n2348_o = tmp_new_frame_k_idx[24:20];
  /* TMS5220.vhd:790:81  */
  assign n2349_o = n2334_o ? n1507_o : n2348_o;
  assign n2350_o = tmp_new_frame_k_idx[29:25];
  /* TMS5220.vhd:790:81  */
  assign n2351_o = n2335_o ? n1507_o : n2350_o;
  assign n2352_o = tmp_new_frame_k_idx[34:30];
  /* TMS5220.vhd:790:81  */
  assign n2353_o = n2336_o ? n1507_o : n2352_o;
  assign n2354_o = tmp_new_frame_k_idx[39:35];
  /* TMS5220.vhd:790:81  */
  assign n2355_o = n2337_o ? n1507_o : n2354_o;
  assign n2356_o = tmp_new_frame_k_idx[44:40];
  /* TMS5220.vhd:790:81  */
  assign n2357_o = n2338_o ? n1507_o : n2356_o;
  assign n2358_o = tmp_new_frame_k_idx[49:45];
  /* TMS5220.vhd:790:81  */
  assign n2359_o = n2339_o ? n1507_o : n2358_o;
  assign n2360_o = {n2359_o, n2357_o, n2355_o, n2353_o, n2351_o, n2349_o, n2347_o, n2345_o, n2343_o, n2341_o};
  /* TMS5220.vhd:793:81  */
  assign n2361_o = n1520_o[3];
  /* TMS5220.vhd:793:81  */
  assign n2362_o = ~n2361_o;
  /* TMS5220.vhd:793:81  */
  assign n2363_o = n1520_o[2];
  /* TMS5220.vhd:793:81  */
  assign n2364_o = ~n2363_o;
  /* TMS5220.vhd:793:81  */
  assign n2365_o = n2362_o & n2364_o;
  /* TMS5220.vhd:793:81  */
  assign n2366_o = n2362_o & n2363_o;
  /* TMS5220.vhd:793:81  */
  assign n2367_o = n2361_o & n2364_o;
  /* TMS5220.vhd:793:81  */
  assign n2368_o = n1520_o[1];
  /* TMS5220.vhd:793:81  */
  assign n2369_o = ~n2368_o;
  /* TMS5220.vhd:793:81  */
  assign n2370_o = n2365_o & n2369_o;
  /* TMS5220.vhd:793:81  */
  assign n2371_o = n2365_o & n2368_o;
  /* TMS5220.vhd:793:81  */
  assign n2372_o = n2366_o & n2369_o;
  /* TMS5220.vhd:793:81  */
  assign n2373_o = n2366_o & n2368_o;
  /* TMS5220.vhd:793:81  */
  assign n2374_o = n2367_o & n2369_o;
  /* TMS5220.vhd:793:81  */
  assign n2375_o = n1520_o[0];
  /* TMS5220.vhd:793:81  */
  assign n2376_o = ~n2375_o;
  /* TMS5220.vhd:793:81  */
  assign n2377_o = n2370_o & n2376_o;
  /* TMS5220.vhd:793:81  */
  assign n2378_o = n2370_o & n2375_o;
  /* TMS5220.vhd:793:81  */
  assign n2379_o = n2371_o & n2376_o;
  /* TMS5220.vhd:793:81  */
  assign n2380_o = n2371_o & n2375_o;
  /* TMS5220.vhd:793:81  */
  assign n2381_o = n2372_o & n2376_o;
  /* TMS5220.vhd:793:81  */
  assign n2382_o = n2372_o & n2375_o;
  /* TMS5220.vhd:793:81  */
  assign n2383_o = n2373_o & n2376_o;
  /* TMS5220.vhd:793:81  */
  assign n2384_o = n2373_o & n2375_o;
  /* TMS5220.vhd:793:81  */
  assign n2385_o = n2374_o & n2376_o;
  /* TMS5220.vhd:793:81  */
  assign n2386_o = n2374_o & n2375_o;
  assign n2387_o = tmp_new_frame_k_idx[4:0];
  /* TMS5220.vhd:793:81  */
  assign n2388_o = n2377_o ? n1524_o : n2387_o;
  assign n2389_o = tmp_new_frame_k_idx[9:5];
  /* TMS5220.vhd:793:81  */
  assign n2390_o = n2378_o ? n1524_o : n2389_o;
  assign n2391_o = tmp_new_frame_k_idx[14:10];
  /* TMS5220.vhd:793:81  */
  assign n2392_o = n2379_o ? n1524_o : n2391_o;
  assign n2393_o = tmp_new_frame_k_idx[19:15];
  /* TMS5220.vhd:793:81  */
  assign n2394_o = n2380_o ? n1524_o : n2393_o;
  assign n2395_o = tmp_new_frame_k_idx[24:20];
  /* TMS5220.vhd:793:81  */
  assign n2396_o = n2381_o ? n1524_o : n2395_o;
  assign n2397_o = tmp_new_frame_k_idx[29:25];
  /* TMS5220.vhd:793:81  */
  assign n2398_o = n2382_o ? n1524_o : n2397_o;
  assign n2399_o = tmp_new_frame_k_idx[34:30];
  /* TMS5220.vhd:793:81  */
  assign n2400_o = n2383_o ? n1524_o : n2399_o;
  assign n2401_o = tmp_new_frame_k_idx[39:35];
  /* TMS5220.vhd:793:81  */
  assign n2402_o = n2384_o ? n1524_o : n2401_o;
  assign n2403_o = tmp_new_frame_k_idx[44:40];
  /* TMS5220.vhd:793:81  */
  assign n2404_o = n2385_o ? n1524_o : n2403_o;
  assign n2405_o = tmp_new_frame_k_idx[49:45];
  /* TMS5220.vhd:793:81  */
  assign n2406_o = n2386_o ? n1524_o : n2405_o;
  assign n2407_o = {n2406_o, n2404_o, n2402_o, n2400_o, n2398_o, n2396_o, n2394_o, n2392_o, n2390_o, n2388_o};
  /* TMS5220.vhd:796:81  */
  assign n2408_o = n1536_o[3];
  /* TMS5220.vhd:796:81  */
  assign n2409_o = ~n2408_o;
  /* TMS5220.vhd:796:81  */
  assign n2410_o = n1536_o[2];
  /* TMS5220.vhd:796:81  */
  assign n2411_o = ~n2410_o;
  /* TMS5220.vhd:796:81  */
  assign n2412_o = n2409_o & n2411_o;
  /* TMS5220.vhd:796:81  */
  assign n2413_o = n2409_o & n2410_o;
  /* TMS5220.vhd:796:81  */
  assign n2414_o = n2408_o & n2411_o;
  /* TMS5220.vhd:796:81  */
  assign n2415_o = n1536_o[1];
  /* TMS5220.vhd:796:81  */
  assign n2416_o = ~n2415_o;
  /* TMS5220.vhd:796:81  */
  assign n2417_o = n2412_o & n2416_o;
  /* TMS5220.vhd:796:81  */
  assign n2418_o = n2412_o & n2415_o;
  /* TMS5220.vhd:796:81  */
  assign n2419_o = n2413_o & n2416_o;
  /* TMS5220.vhd:796:81  */
  assign n2420_o = n2413_o & n2415_o;
  /* TMS5220.vhd:796:81  */
  assign n2421_o = n2414_o & n2416_o;
  /* TMS5220.vhd:796:81  */
  assign n2422_o = n1536_o[0];
  /* TMS5220.vhd:796:81  */
  assign n2423_o = ~n2422_o;
  /* TMS5220.vhd:796:81  */
  assign n2424_o = n2417_o & n2423_o;
  /* TMS5220.vhd:796:81  */
  assign n2425_o = n2417_o & n2422_o;
  /* TMS5220.vhd:796:81  */
  assign n2426_o = n2418_o & n2423_o;
  /* TMS5220.vhd:796:81  */
  assign n2427_o = n2418_o & n2422_o;
  /* TMS5220.vhd:796:81  */
  assign n2428_o = n2419_o & n2423_o;
  /* TMS5220.vhd:796:81  */
  assign n2429_o = n2419_o & n2422_o;
  /* TMS5220.vhd:796:81  */
  assign n2430_o = n2420_o & n2423_o;
  /* TMS5220.vhd:796:81  */
  assign n2431_o = n2420_o & n2422_o;
  /* TMS5220.vhd:796:81  */
  assign n2432_o = n2421_o & n2423_o;
  /* TMS5220.vhd:796:81  */
  assign n2433_o = n2421_o & n2422_o;
  assign n2434_o = tmp_new_frame_k_idx[4:0];
  /* TMS5220.vhd:796:81  */
  assign n2435_o = n2424_o ? n1540_o : n2434_o;
  assign n2436_o = tmp_new_frame_k_idx[9:5];
  /* TMS5220.vhd:796:81  */
  assign n2437_o = n2425_o ? n1540_o : n2436_o;
  assign n2438_o = tmp_new_frame_k_idx[14:10];
  /* TMS5220.vhd:796:81  */
  assign n2439_o = n2426_o ? n1540_o : n2438_o;
  assign n2440_o = tmp_new_frame_k_idx[19:15];
  /* TMS5220.vhd:796:81  */
  assign n2441_o = n2427_o ? n1540_o : n2440_o;
  assign n2442_o = tmp_new_frame_k_idx[24:20];
  /* TMS5220.vhd:796:81  */
  assign n2443_o = n2428_o ? n1540_o : n2442_o;
  assign n2444_o = tmp_new_frame_k_idx[29:25];
  /* TMS5220.vhd:796:81  */
  assign n2445_o = n2429_o ? n1540_o : n2444_o;
  assign n2446_o = tmp_new_frame_k_idx[34:30];
  /* TMS5220.vhd:796:81  */
  assign n2447_o = n2430_o ? n1540_o : n2446_o;
  assign n2448_o = tmp_new_frame_k_idx[39:35];
  /* TMS5220.vhd:796:81  */
  assign n2449_o = n2431_o ? n1540_o : n2448_o;
  assign n2450_o = tmp_new_frame_k_idx[44:40];
  /* TMS5220.vhd:796:81  */
  assign n2451_o = n2432_o ? n1540_o : n2450_o;
  assign n2452_o = tmp_new_frame_k_idx[49:45];
  /* TMS5220.vhd:796:81  */
  assign n2453_o = n2433_o ? n1540_o : n2452_o;
  assign n2454_o = {n2453_o, n2451_o, n2449_o, n2447_o, n2445_o, n2443_o, n2441_o, n2439_o, n2437_o, n2435_o};
  /* TMS5220.vhd:796:105  */
  assign n2455_o = n1571_o[2:0];
  /* TMS5220.vhd:796:81  */
  assign n2456_o = n1571_o[5:3];
  assign n2457_o = n1571_o[8:6];
  assign n2458_o = n1571_o[11:9];
  assign n2459_o = n1571_o[14:12];
  assign n2460_o = n1571_o[17:15];
  assign n2461_o = n1571_o[20:18];
  assign n2462_o = n1571_o[23:21];
  assign n2463_o = n1571_o[26:24];
  assign n2464_o = n1571_o[29:27];
  /* TMS5220.vhd:805:93  */
  assign n2465_o = n1569_o[1:0];
  /* TMS5220.vhd:805:93  */
  always @*
    case (n2465_o)
      2'b00: n2466_o = n2455_o;
      2'b01: n2466_o = n2456_o;
      2'b10: n2466_o = n2457_o;
      2'b11: n2466_o = n2458_o;
    endcase
  /* TMS5220.vhd:805:93  */
  assign n2467_o = n1569_o[1:0];
  /* TMS5220.vhd:805:93  */
  always @*
    case (n2467_o)
      2'b00: n2468_o = n2459_o;
      2'b01: n2468_o = n2460_o;
      2'b10: n2468_o = n2461_o;
      2'b11: n2468_o = n2462_o;
    endcase
  assign n2469_o = n1569_o[0];
  /* TMS5220.vhd:805:93  */
  assign n2470_o = n2469_o ? n2464_o : n2463_o;
  assign n2471_o = n1569_o[2];
  /* TMS5220.vhd:805:93  */
  assign n2472_o = n2471_o ? n2468_o : n2466_o;
  assign n2473_o = n1569_o[3];
  /* TMS5220.vhd:805:93  */
  assign n2474_o = n2473_o ? n2470_o : n2472_o;
  /* TMS5220.vhd:805:93  */
  assign n2475_o = n1585_o[2:0];
  /* TMS5220.vhd:805:98  */
  assign n2476_o = n1585_o[5:3];
  assign n2477_o = n1585_o[8:6];
  assign n2478_o = n1585_o[11:9];
  assign n2479_o = n1585_o[14:12];
  assign n2480_o = n1585_o[17:15];
  assign n2481_o = n1585_o[20:18];
  assign n2482_o = n1585_o[23:21];
  assign n2483_o = n1585_o[26:24];
  assign n2484_o = n1585_o[29:27];
  /* TMS5220.vhd:806:98  */
  assign n2485_o = n1583_o[1:0];
  /* TMS5220.vhd:806:98  */
  always @*
    case (n2485_o)
      2'b00: n2486_o = n2475_o;
      2'b01: n2486_o = n2476_o;
      2'b10: n2486_o = n2477_o;
      2'b11: n2486_o = n2478_o;
    endcase
  /* TMS5220.vhd:806:98  */
  assign n2487_o = n1583_o[1:0];
  /* TMS5220.vhd:806:98  */
  always @*
    case (n2487_o)
      2'b00: n2488_o = n2479_o;
      2'b01: n2488_o = n2480_o;
      2'b10: n2488_o = n2481_o;
      2'b11: n2488_o = n2482_o;
    endcase
  assign n2489_o = n1583_o[0];
  /* TMS5220.vhd:806:98  */
  assign n2490_o = n2489_o ? n2484_o : n2483_o;
  assign n2491_o = n1583_o[2];
  /* TMS5220.vhd:806:98  */
  assign n2492_o = n2491_o ? n2488_o : n2486_o;
  assign n2493_o = n1583_o[3];
  /* TMS5220.vhd:806:98  */
  assign n2494_o = n2493_o ? n2490_o : n2492_o;
  /* TMS5220.vhd:806:98  */
  assign n2495_o = n1597_o[2:0];
  /* TMS5220.vhd:806:103  */
  assign n2496_o = n1597_o[5:3];
  assign n2497_o = n1597_o[8:6];
  assign n2498_o = n1597_o[11:9];
  assign n2499_o = n1597_o[14:12];
  assign n2500_o = n1597_o[17:15];
  assign n2501_o = n1597_o[20:18];
  assign n2502_o = n1597_o[23:21];
  assign n2503_o = n1597_o[26:24];
  assign n2504_o = n1597_o[29:27];
  /* TMS5220.vhd:808:76  */
  assign n2505_o = n1595_o[1:0];
  /* TMS5220.vhd:808:76  */
  always @*
    case (n2505_o)
      2'b00: n2506_o = n2495_o;
      2'b01: n2506_o = n2496_o;
      2'b10: n2506_o = n2497_o;
      2'b11: n2506_o = n2498_o;
    endcase
  /* TMS5220.vhd:808:76  */
  assign n2507_o = n1595_o[1:0];
  /* TMS5220.vhd:808:76  */
  always @*
    case (n2507_o)
      2'b00: n2508_o = n2499_o;
      2'b01: n2508_o = n2500_o;
      2'b10: n2508_o = n2501_o;
      2'b11: n2508_o = n2502_o;
    endcase
  assign n2509_o = n1595_o[0];
  /* TMS5220.vhd:808:76  */
  assign n2510_o = n2509_o ? n2504_o : n2503_o;
  assign n2511_o = n1595_o[2];
  /* TMS5220.vhd:808:76  */
  assign n2512_o = n2511_o ? n2508_o : n2506_o;
  assign n2513_o = n1595_o[3];
  /* TMS5220.vhd:808:76  */
  assign n2514_o = n2513_o ? n2510_o : n2512_o;
  /* TMS5220.vhd:811:81  */
  assign n2515_o = n1607_o[3];
  /* TMS5220.vhd:811:81  */
  assign n2516_o = ~n2515_o;
  /* TMS5220.vhd:811:81  */
  assign n2517_o = n1607_o[2];
  /* TMS5220.vhd:811:81  */
  assign n2518_o = ~n2517_o;
  /* TMS5220.vhd:811:81  */
  assign n2519_o = n2516_o & n2518_o;
  /* TMS5220.vhd:811:81  */
  assign n2520_o = n2516_o & n2517_o;
  /* TMS5220.vhd:811:81  */
  assign n2521_o = n2515_o & n2518_o;
  /* TMS5220.vhd:811:81  */
  assign n2522_o = n1607_o[1];
  /* TMS5220.vhd:811:81  */
  assign n2523_o = ~n2522_o;
  /* TMS5220.vhd:811:81  */
  assign n2524_o = n2519_o & n2523_o;
  /* TMS5220.vhd:811:81  */
  assign n2525_o = n2519_o & n2522_o;
  /* TMS5220.vhd:811:81  */
  assign n2526_o = n2520_o & n2523_o;
  /* TMS5220.vhd:811:81  */
  assign n2527_o = n2520_o & n2522_o;
  /* TMS5220.vhd:811:81  */
  assign n2528_o = n2521_o & n2523_o;
  /* TMS5220.vhd:811:81  */
  assign n2529_o = n1607_o[0];
  /* TMS5220.vhd:811:81  */
  assign n2530_o = ~n2529_o;
  /* TMS5220.vhd:811:81  */
  assign n2531_o = n2524_o & n2530_o;
  /* TMS5220.vhd:811:81  */
  assign n2532_o = n2524_o & n2529_o;
  /* TMS5220.vhd:811:81  */
  assign n2533_o = n2525_o & n2530_o;
  /* TMS5220.vhd:811:81  */
  assign n2534_o = n2525_o & n2529_o;
  /* TMS5220.vhd:811:81  */
  assign n2535_o = n2526_o & n2530_o;
  /* TMS5220.vhd:811:81  */
  assign n2536_o = n2526_o & n2529_o;
  /* TMS5220.vhd:811:81  */
  assign n2537_o = n2527_o & n2530_o;
  /* TMS5220.vhd:811:81  */
  assign n2538_o = n2527_o & n2529_o;
  /* TMS5220.vhd:811:81  */
  assign n2539_o = n2528_o & n2530_o;
  /* TMS5220.vhd:811:81  */
  assign n2540_o = n2528_o & n2529_o;
  assign n2541_o = tmp_new_frame_k_idx[4:0];
  /* TMS5220.vhd:811:81  */
  assign n2542_o = n2531_o ? n1609_o : n2541_o;
  assign n2543_o = tmp_new_frame_k_idx[9:5];
  /* TMS5220.vhd:811:81  */
  assign n2544_o = n2532_o ? n1609_o : n2543_o;
  assign n2545_o = tmp_new_frame_k_idx[14:10];
  /* TMS5220.vhd:811:81  */
  assign n2546_o = n2533_o ? n1609_o : n2545_o;
  assign n2547_o = tmp_new_frame_k_idx[19:15];
  /* TMS5220.vhd:811:81  */
  assign n2548_o = n2534_o ? n1609_o : n2547_o;
  assign n2549_o = tmp_new_frame_k_idx[24:20];
  /* TMS5220.vhd:811:81  */
  assign n2550_o = n2535_o ? n1609_o : n2549_o;
  assign n2551_o = tmp_new_frame_k_idx[29:25];
  /* TMS5220.vhd:811:81  */
  assign n2552_o = n2536_o ? n1609_o : n2551_o;
  assign n2553_o = tmp_new_frame_k_idx[34:30];
  /* TMS5220.vhd:811:81  */
  assign n2554_o = n2537_o ? n1609_o : n2553_o;
  assign n2555_o = tmp_new_frame_k_idx[39:35];
  /* TMS5220.vhd:811:81  */
  assign n2556_o = n2538_o ? n1609_o : n2555_o;
  assign n2557_o = tmp_new_frame_k_idx[44:40];
  /* TMS5220.vhd:811:81  */
  assign n2558_o = n2539_o ? n1609_o : n2557_o;
  assign n2559_o = tmp_new_frame_k_idx[49:45];
  /* TMS5220.vhd:811:81  */
  assign n2560_o = n2540_o ? n1609_o : n2559_o;
  assign n2561_o = {n2560_o, n2558_o, n2556_o, n2554_o, n2552_o, n2550_o, n2548_o, n2546_o, n2544_o, n2542_o};
  /* TMS5220.vhd:814:81  */
  assign n2562_o = n1622_o[3];
  /* TMS5220.vhd:814:81  */
  assign n2563_o = ~n2562_o;
  /* TMS5220.vhd:814:81  */
  assign n2564_o = n1622_o[2];
  /* TMS5220.vhd:814:81  */
  assign n2565_o = ~n2564_o;
  /* TMS5220.vhd:814:81  */
  assign n2566_o = n2563_o & n2565_o;
  /* TMS5220.vhd:814:81  */
  assign n2567_o = n2563_o & n2564_o;
  /* TMS5220.vhd:814:81  */
  assign n2568_o = n2562_o & n2565_o;
  /* TMS5220.vhd:814:81  */
  assign n2569_o = n1622_o[1];
  /* TMS5220.vhd:814:81  */
  assign n2570_o = ~n2569_o;
  /* TMS5220.vhd:814:81  */
  assign n2571_o = n2566_o & n2570_o;
  /* TMS5220.vhd:814:81  */
  assign n2572_o = n2566_o & n2569_o;
  /* TMS5220.vhd:814:81  */
  assign n2573_o = n2567_o & n2570_o;
  /* TMS5220.vhd:814:81  */
  assign n2574_o = n2567_o & n2569_o;
  /* TMS5220.vhd:814:81  */
  assign n2575_o = n2568_o & n2570_o;
  /* TMS5220.vhd:814:81  */
  assign n2576_o = n1622_o[0];
  /* TMS5220.vhd:814:81  */
  assign n2577_o = ~n2576_o;
  /* TMS5220.vhd:814:81  */
  assign n2578_o = n2571_o & n2577_o;
  /* TMS5220.vhd:814:81  */
  assign n2579_o = n2571_o & n2576_o;
  /* TMS5220.vhd:814:81  */
  assign n2580_o = n2572_o & n2577_o;
  /* TMS5220.vhd:814:81  */
  assign n2581_o = n2572_o & n2576_o;
  /* TMS5220.vhd:814:81  */
  assign n2582_o = n2573_o & n2577_o;
  /* TMS5220.vhd:814:81  */
  assign n2583_o = n2573_o & n2576_o;
  /* TMS5220.vhd:814:81  */
  assign n2584_o = n2574_o & n2577_o;
  /* TMS5220.vhd:814:81  */
  assign n2585_o = n2574_o & n2576_o;
  /* TMS5220.vhd:814:81  */
  assign n2586_o = n2575_o & n2577_o;
  /* TMS5220.vhd:814:81  */
  assign n2587_o = n2575_o & n2576_o;
  assign n2588_o = tmp_new_frame_k_idx[4:0];
  /* TMS5220.vhd:814:81  */
  assign n2589_o = n2578_o ? n1626_o : n2588_o;
  assign n2590_o = tmp_new_frame_k_idx[9:5];
  /* TMS5220.vhd:814:81  */
  assign n2591_o = n2579_o ? n1626_o : n2590_o;
  assign n2592_o = tmp_new_frame_k_idx[14:10];
  /* TMS5220.vhd:814:81  */
  assign n2593_o = n2580_o ? n1626_o : n2592_o;
  assign n2594_o = tmp_new_frame_k_idx[19:15];
  /* TMS5220.vhd:814:81  */
  assign n2595_o = n2581_o ? n1626_o : n2594_o;
  assign n2596_o = tmp_new_frame_k_idx[24:20];
  /* TMS5220.vhd:814:81  */
  assign n2597_o = n2582_o ? n1626_o : n2596_o;
  assign n2598_o = tmp_new_frame_k_idx[29:25];
  /* TMS5220.vhd:814:81  */
  assign n2599_o = n2583_o ? n1626_o : n2598_o;
  assign n2600_o = tmp_new_frame_k_idx[34:30];
  /* TMS5220.vhd:814:81  */
  assign n2601_o = n2584_o ? n1626_o : n2600_o;
  assign n2602_o = tmp_new_frame_k_idx[39:35];
  /* TMS5220.vhd:814:81  */
  assign n2603_o = n2585_o ? n1626_o : n2602_o;
  assign n2604_o = tmp_new_frame_k_idx[44:40];
  /* TMS5220.vhd:814:81  */
  assign n2605_o = n2586_o ? n1626_o : n2604_o;
  assign n2606_o = tmp_new_frame_k_idx[49:45];
  /* TMS5220.vhd:814:81  */
  assign n2607_o = n2587_o ? n1626_o : n2606_o;
  assign n2608_o = {n2607_o, n2605_o, n2603_o, n2601_o, n2599_o, n2597_o, n2595_o, n2593_o, n2591_o, n2589_o};
  /* TMS5220.vhd:817:81  */
  assign n2609_o = n1638_o[3];
  /* TMS5220.vhd:817:81  */
  assign n2610_o = ~n2609_o;
  /* TMS5220.vhd:817:81  */
  assign n2611_o = n1638_o[2];
  /* TMS5220.vhd:817:81  */
  assign n2612_o = ~n2611_o;
  /* TMS5220.vhd:817:81  */
  assign n2613_o = n2610_o & n2612_o;
  /* TMS5220.vhd:817:81  */
  assign n2614_o = n2610_o & n2611_o;
  /* TMS5220.vhd:817:81  */
  assign n2615_o = n2609_o & n2612_o;
  /* TMS5220.vhd:817:81  */
  assign n2616_o = n1638_o[1];
  /* TMS5220.vhd:817:81  */
  assign n2617_o = ~n2616_o;
  /* TMS5220.vhd:817:81  */
  assign n2618_o = n2613_o & n2617_o;
  /* TMS5220.vhd:817:81  */
  assign n2619_o = n2613_o & n2616_o;
  /* TMS5220.vhd:817:81  */
  assign n2620_o = n2614_o & n2617_o;
  /* TMS5220.vhd:817:81  */
  assign n2621_o = n2614_o & n2616_o;
  /* TMS5220.vhd:817:81  */
  assign n2622_o = n2615_o & n2617_o;
  /* TMS5220.vhd:817:81  */
  assign n2623_o = n1638_o[0];
  /* TMS5220.vhd:817:81  */
  assign n2624_o = ~n2623_o;
  /* TMS5220.vhd:817:81  */
  assign n2625_o = n2618_o & n2624_o;
  /* TMS5220.vhd:817:81  */
  assign n2626_o = n2618_o & n2623_o;
  /* TMS5220.vhd:817:81  */
  assign n2627_o = n2619_o & n2624_o;
  /* TMS5220.vhd:817:81  */
  assign n2628_o = n2619_o & n2623_o;
  /* TMS5220.vhd:817:81  */
  assign n2629_o = n2620_o & n2624_o;
  /* TMS5220.vhd:817:81  */
  assign n2630_o = n2620_o & n2623_o;
  /* TMS5220.vhd:817:81  */
  assign n2631_o = n2621_o & n2624_o;
  /* TMS5220.vhd:817:81  */
  assign n2632_o = n2621_o & n2623_o;
  /* TMS5220.vhd:817:81  */
  assign n2633_o = n2622_o & n2624_o;
  /* TMS5220.vhd:817:81  */
  assign n2634_o = n2622_o & n2623_o;
  assign n2635_o = tmp_new_frame_k_idx[4:0];
  /* TMS5220.vhd:817:81  */
  assign n2636_o = n2625_o ? n1642_o : n2635_o;
  assign n2637_o = tmp_new_frame_k_idx[9:5];
  /* TMS5220.vhd:817:81  */
  assign n2638_o = n2626_o ? n1642_o : n2637_o;
  assign n2639_o = tmp_new_frame_k_idx[14:10];
  /* TMS5220.vhd:817:81  */
  assign n2640_o = n2627_o ? n1642_o : n2639_o;
  assign n2641_o = tmp_new_frame_k_idx[19:15];
  /* TMS5220.vhd:817:81  */
  assign n2642_o = n2628_o ? n1642_o : n2641_o;
  assign n2643_o = tmp_new_frame_k_idx[24:20];
  /* TMS5220.vhd:817:81  */
  assign n2644_o = n2629_o ? n1642_o : n2643_o;
  assign n2645_o = tmp_new_frame_k_idx[29:25];
  /* TMS5220.vhd:817:81  */
  assign n2646_o = n2630_o ? n1642_o : n2645_o;
  assign n2647_o = tmp_new_frame_k_idx[34:30];
  /* TMS5220.vhd:817:81  */
  assign n2648_o = n2631_o ? n1642_o : n2647_o;
  assign n2649_o = tmp_new_frame_k_idx[39:35];
  /* TMS5220.vhd:817:81  */
  assign n2650_o = n2632_o ? n1642_o : n2649_o;
  assign n2651_o = tmp_new_frame_k_idx[44:40];
  /* TMS5220.vhd:817:81  */
  assign n2652_o = n2633_o ? n1642_o : n2651_o;
  assign n2653_o = tmp_new_frame_k_idx[49:45];
  /* TMS5220.vhd:817:81  */
  assign n2654_o = n2634_o ? n1642_o : n2653_o;
  assign n2655_o = {n2654_o, n2652_o, n2650_o, n2648_o, n2646_o, n2644_o, n2642_o, n2640_o, n2638_o, n2636_o};
  /* TMS5220.vhd:846:33  */
  assign n2656_o = n1722_o[6];
  /* TMS5220.vhd:846:33  */
  assign n2657_o = ~n2656_o;
  /* TMS5220.vhd:846:33  */
  assign n2658_o = n1722_o[5];
  /* TMS5220.vhd:846:33  */
  assign n2659_o = ~n2658_o;
  /* TMS5220.vhd:846:33  */
  assign n2660_o = n2657_o & n2659_o;
  /* TMS5220.vhd:846:33  */
  assign n2661_o = n2657_o & n2658_o;
  /* TMS5220.vhd:846:33  */
  assign n2662_o = n2656_o & n2659_o;
  /* TMS5220.vhd:846:33  */
  assign n2663_o = n2656_o & n2658_o;
  /* TMS5220.vhd:846:33  */
  assign n2664_o = n1722_o[4];
  /* TMS5220.vhd:846:33  */
  assign n2665_o = ~n2664_o;
  /* TMS5220.vhd:846:33  */
  assign n2666_o = n2660_o & n2665_o;
  /* TMS5220.vhd:846:33  */
  assign n2667_o = n2660_o & n2664_o;
  /* TMS5220.vhd:846:33  */
  assign n2668_o = n2661_o & n2665_o;
  /* TMS5220.vhd:846:33  */
  assign n2669_o = n2661_o & n2664_o;
  /* TMS5220.vhd:846:33  */
  assign n2670_o = n2662_o & n2665_o;
  /* TMS5220.vhd:846:33  */
  assign n2671_o = n2662_o & n2664_o;
  /* TMS5220.vhd:846:33  */
  assign n2672_o = n2663_o & n2665_o;
  /* TMS5220.vhd:846:33  */
  assign n2673_o = n2663_o & n2664_o;
  /* TMS5220.vhd:846:33  */
  assign n2674_o = n1722_o[3];
  /* TMS5220.vhd:846:33  */
  assign n2675_o = ~n2674_o;
  /* TMS5220.vhd:846:33  */
  assign n2676_o = n2666_o & n2675_o;
  /* TMS5220.vhd:846:33  */
  assign n2677_o = n2666_o & n2674_o;
  /* TMS5220.vhd:846:33  */
  assign n2678_o = n2667_o & n2675_o;
  /* TMS5220.vhd:846:33  */
  assign n2679_o = n2667_o & n2674_o;
  /* TMS5220.vhd:846:33  */
  assign n2680_o = n2668_o & n2675_o;
  /* TMS5220.vhd:846:33  */
  assign n2681_o = n2668_o & n2674_o;
  /* TMS5220.vhd:846:33  */
  assign n2682_o = n2669_o & n2675_o;
  /* TMS5220.vhd:846:33  */
  assign n2683_o = n2669_o & n2674_o;
  /* TMS5220.vhd:846:33  */
  assign n2684_o = n2670_o & n2675_o;
  /* TMS5220.vhd:846:33  */
  assign n2685_o = n2670_o & n2674_o;
  /* TMS5220.vhd:846:33  */
  assign n2686_o = n2671_o & n2675_o;
  /* TMS5220.vhd:846:33  */
  assign n2687_o = n2671_o & n2674_o;
  /* TMS5220.vhd:846:33  */
  assign n2688_o = n2672_o & n2675_o;
  /* TMS5220.vhd:846:33  */
  assign n2689_o = n2672_o & n2674_o;
  /* TMS5220.vhd:846:33  */
  assign n2690_o = n2673_o & n2675_o;
  /* TMS5220.vhd:846:33  */
  assign n2691_o = n2673_o & n2674_o;
  /* TMS5220.vhd:846:33  */
  assign n2692_o = n1722_o[2];
  /* TMS5220.vhd:846:33  */
  assign n2693_o = ~n2692_o;
  /* TMS5220.vhd:846:33  */
  assign n2694_o = n2676_o & n2693_o;
  /* TMS5220.vhd:846:33  */
  assign n2695_o = n2676_o & n2692_o;
  /* TMS5220.vhd:846:33  */
  assign n2696_o = n2677_o & n2693_o;
  /* TMS5220.vhd:846:33  */
  assign n2697_o = n2677_o & n2692_o;
  /* TMS5220.vhd:846:33  */
  assign n2698_o = n2678_o & n2693_o;
  /* TMS5220.vhd:846:33  */
  assign n2699_o = n2678_o & n2692_o;
  /* TMS5220.vhd:846:33  */
  assign n2700_o = n2679_o & n2693_o;
  /* TMS5220.vhd:846:33  */
  assign n2701_o = n2679_o & n2692_o;
  /* TMS5220.vhd:846:33  */
  assign n2702_o = n2680_o & n2693_o;
  /* TMS5220.vhd:846:33  */
  assign n2703_o = n2680_o & n2692_o;
  /* TMS5220.vhd:846:33  */
  assign n2704_o = n2681_o & n2693_o;
  /* TMS5220.vhd:846:33  */
  assign n2705_o = n2681_o & n2692_o;
  /* TMS5220.vhd:846:33  */
  assign n2706_o = n2682_o & n2693_o;
  /* TMS5220.vhd:846:33  */
  assign n2707_o = n2682_o & n2692_o;
  /* TMS5220.vhd:846:33  */
  assign n2708_o = n2683_o & n2693_o;
  /* TMS5220.vhd:846:33  */
  assign n2709_o = n2683_o & n2692_o;
  /* TMS5220.vhd:846:33  */
  assign n2710_o = n2684_o & n2693_o;
  /* TMS5220.vhd:846:33  */
  assign n2711_o = n2684_o & n2692_o;
  /* TMS5220.vhd:846:33  */
  assign n2712_o = n2685_o & n2693_o;
  /* TMS5220.vhd:846:33  */
  assign n2713_o = n2685_o & n2692_o;
  /* TMS5220.vhd:846:33  */
  assign n2714_o = n2686_o & n2693_o;
  /* TMS5220.vhd:846:33  */
  assign n2715_o = n2686_o & n2692_o;
  /* TMS5220.vhd:846:33  */
  assign n2716_o = n2687_o & n2693_o;
  /* TMS5220.vhd:846:33  */
  assign n2717_o = n2687_o & n2692_o;
  /* TMS5220.vhd:846:33  */
  assign n2718_o = n2688_o & n2693_o;
  /* TMS5220.vhd:846:33  */
  assign n2719_o = n2688_o & n2692_o;
  /* TMS5220.vhd:846:33  */
  assign n2720_o = n2689_o & n2693_o;
  /* TMS5220.vhd:846:33  */
  assign n2721_o = n2689_o & n2692_o;
  /* TMS5220.vhd:846:33  */
  assign n2722_o = n2690_o & n2693_o;
  /* TMS5220.vhd:846:33  */
  assign n2723_o = n2690_o & n2692_o;
  /* TMS5220.vhd:846:33  */
  assign n2724_o = n2691_o & n2693_o;
  /* TMS5220.vhd:846:33  */
  assign n2725_o = n1722_o[1];
  /* TMS5220.vhd:846:33  */
  assign n2726_o = ~n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2727_o = n2694_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2728_o = n2694_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2729_o = n2695_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2730_o = n2695_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2731_o = n2696_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2732_o = n2696_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2733_o = n2697_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2734_o = n2697_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2735_o = n2698_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2736_o = n2698_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2737_o = n2699_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2738_o = n2699_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2739_o = n2700_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2740_o = n2700_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2741_o = n2701_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2742_o = n2701_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2743_o = n2702_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2744_o = n2702_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2745_o = n2703_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2746_o = n2703_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2747_o = n2704_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2748_o = n2704_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2749_o = n2705_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2750_o = n2705_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2751_o = n2706_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2752_o = n2706_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2753_o = n2707_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2754_o = n2707_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2755_o = n2708_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2756_o = n2708_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2757_o = n2709_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2758_o = n2709_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2759_o = n2710_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2760_o = n2710_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2761_o = n2711_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2762_o = n2711_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2763_o = n2712_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2764_o = n2712_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2765_o = n2713_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2766_o = n2713_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2767_o = n2714_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2768_o = n2714_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2769_o = n2715_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2770_o = n2715_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2771_o = n2716_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2772_o = n2716_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2773_o = n2717_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2774_o = n2717_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2775_o = n2718_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2776_o = n2718_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2777_o = n2719_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2778_o = n2719_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2779_o = n2720_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2780_o = n2720_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2781_o = n2721_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2782_o = n2721_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2783_o = n2722_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2784_o = n2722_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2785_o = n2723_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2786_o = n2723_o & n2725_o;
  /* TMS5220.vhd:846:33  */
  assign n2787_o = n2724_o & n2726_o;
  /* TMS5220.vhd:846:33  */
  assign n2788_o = n1722_o[0];
  /* TMS5220.vhd:846:33  */
  assign n2789_o = ~n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2790_o = n2727_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2791_o = n2727_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2792_o = n2728_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2793_o = n2728_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2794_o = n2729_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2795_o = n2729_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2796_o = n2730_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2797_o = n2730_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2798_o = n2731_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2799_o = n2731_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2800_o = n2732_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2801_o = n2732_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2802_o = n2733_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2803_o = n2733_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2804_o = n2734_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2805_o = n2734_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2806_o = n2735_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2807_o = n2735_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2808_o = n2736_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2809_o = n2736_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2810_o = n2737_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2811_o = n2737_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2812_o = n2738_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2813_o = n2738_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2814_o = n2739_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2815_o = n2739_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2816_o = n2740_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2817_o = n2740_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2818_o = n2741_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2819_o = n2741_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2820_o = n2742_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2821_o = n2742_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2822_o = n2743_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2823_o = n2743_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2824_o = n2744_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2825_o = n2744_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2826_o = n2745_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2827_o = n2745_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2828_o = n2746_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2829_o = n2746_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2830_o = n2747_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2831_o = n2747_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2832_o = n2748_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2833_o = n2748_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2834_o = n2749_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2835_o = n2749_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2836_o = n2750_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2837_o = n2750_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2838_o = n2751_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2839_o = n2751_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2840_o = n2752_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2841_o = n2752_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2842_o = n2753_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2843_o = n2753_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2844_o = n2754_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2845_o = n2754_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2846_o = n2755_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2847_o = n2755_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2848_o = n2756_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2849_o = n2756_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2850_o = n2757_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2851_o = n2757_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2852_o = n2758_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2853_o = n2758_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2854_o = n2759_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2855_o = n2759_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2856_o = n2760_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2857_o = n2760_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2858_o = n2761_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2859_o = n2761_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2860_o = n2762_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2861_o = n2762_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2862_o = n2763_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2863_o = n2763_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2864_o = n2764_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2865_o = n2764_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2866_o = n2765_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2867_o = n2765_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2868_o = n2766_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2869_o = n2766_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2870_o = n2767_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2871_o = n2767_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2872_o = n2768_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2873_o = n2768_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2874_o = n2769_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2875_o = n2769_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2876_o = n2770_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2877_o = n2770_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2878_o = n2771_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2879_o = n2771_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2880_o = n2772_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2881_o = n2772_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2882_o = n2773_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2883_o = n2773_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2884_o = n2774_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2885_o = n2774_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2886_o = n2775_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2887_o = n2775_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2888_o = n2776_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2889_o = n2776_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2890_o = n2777_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2891_o = n2777_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2892_o = n2778_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2893_o = n2778_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2894_o = n2779_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2895_o = n2779_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2896_o = n2780_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2897_o = n2780_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2898_o = n2781_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2899_o = n2781_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2900_o = n2782_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2901_o = n2782_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2902_o = n2783_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2903_o = n2783_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2904_o = n2784_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2905_o = n2784_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2906_o = n2785_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2907_o = n2785_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2908_o = n2786_o & n2789_o;
  /* TMS5220.vhd:846:33  */
  assign n2909_o = n2786_o & n2788_o;
  /* TMS5220.vhd:846:33  */
  assign n2910_o = n2787_o & n2789_o;
  assign n2911_o = n1340_o[7:0];
  /* TMS5220.vhd:846:33  */
  assign n2912_o = n2790_o ? m_wr_reg : n2911_o;
  assign n2913_o = n2912_o[0];
  assign n2914_o = n2912_o[7:1];
  assign n2915_o = n1340_o[8];
  assign n2916_o = {n2915_o, n2914_o};
  /* TMS5220.vhd:846:33  */
  assign n2917_o = n2791_o ? m_wr_reg : n2916_o;
  assign n2918_o = n2917_o[0];
  assign n2919_o = n2917_o[7:1];
  assign n2920_o = n1340_o[9];
  assign n2921_o = {n2920_o, n2919_o};
  /* TMS5220.vhd:846:33  */
  assign n2922_o = n2792_o ? m_wr_reg : n2921_o;
  assign n2923_o = n2922_o[0];
  assign n2924_o = n2922_o[7:1];
  assign n2925_o = n1340_o[10];
  assign n2926_o = {n2925_o, n2924_o};
  /* TMS5220.vhd:846:33  */
  assign n2927_o = n2793_o ? m_wr_reg : n2926_o;
  assign n2928_o = n2927_o[0];
  assign n2929_o = n2927_o[7:1];
  assign n2930_o = n1340_o[11];
  assign n2931_o = {n2930_o, n2929_o};
  /* TMS5220.vhd:846:33  */
  assign n2932_o = n2794_o ? m_wr_reg : n2931_o;
  assign n2933_o = n2932_o[0];
  assign n2934_o = n2932_o[7:1];
  assign n2935_o = n1340_o[12];
  assign n2936_o = {n2935_o, n2934_o};
  /* TMS5220.vhd:846:33  */
  assign n2937_o = n2795_o ? m_wr_reg : n2936_o;
  assign n2938_o = n2937_o[0];
  assign n2939_o = n2937_o[7:1];
  assign n2940_o = n1340_o[13];
  assign n2941_o = {n2940_o, n2939_o};
  /* TMS5220.vhd:846:33  */
  assign n2942_o = n2796_o ? m_wr_reg : n2941_o;
  assign n2943_o = n2942_o[0];
  assign n2944_o = n2942_o[7:1];
  assign n2945_o = n1340_o[14];
  assign n2946_o = {n2945_o, n2944_o};
  /* TMS5220.vhd:846:33  */
  assign n2947_o = n2797_o ? m_wr_reg : n2946_o;
  assign n2948_o = n2947_o[0];
  assign n2949_o = n2947_o[7:1];
  assign n2950_o = n1340_o[15];
  assign n2951_o = {n2950_o, n2949_o};
  /* TMS5220.vhd:846:33  */
  assign n2952_o = n2798_o ? m_wr_reg : n2951_o;
  assign n2953_o = n2952_o[0];
  assign n2954_o = n2952_o[7:1];
  assign n2955_o = n1340_o[16];
  assign n2956_o = {n2955_o, n2954_o};
  /* TMS5220.vhd:846:33  */
  assign n2957_o = n2799_o ? m_wr_reg : n2956_o;
  assign n2958_o = n2957_o[0];
  assign n2959_o = n2957_o[7:1];
  assign n2960_o = n1340_o[17];
  assign n2961_o = {n2960_o, n2959_o};
  /* TMS5220.vhd:846:33  */
  assign n2962_o = n2800_o ? m_wr_reg : n2961_o;
  assign n2963_o = n2962_o[0];
  assign n2964_o = n2962_o[7:1];
  assign n2965_o = n1340_o[18];
  assign n2966_o = {n2965_o, n2964_o};
  /* TMS5220.vhd:846:33  */
  assign n2967_o = n2801_o ? m_wr_reg : n2966_o;
  assign n2968_o = n2967_o[0];
  assign n2969_o = n2967_o[7:1];
  assign n2970_o = n1340_o[19];
  assign n2971_o = {n2970_o, n2969_o};
  /* TMS5220.vhd:846:33  */
  assign n2972_o = n2802_o ? m_wr_reg : n2971_o;
  assign n2973_o = n2972_o[0];
  assign n2974_o = n2972_o[7:1];
  assign n2975_o = n1340_o[20];
  assign n2976_o = {n2975_o, n2974_o};
  /* TMS5220.vhd:846:33  */
  assign n2977_o = n2803_o ? m_wr_reg : n2976_o;
  assign n2978_o = n2977_o[0];
  assign n2979_o = n2977_o[7:1];
  assign n2980_o = n1340_o[21];
  assign n2981_o = {n2980_o, n2979_o};
  /* TMS5220.vhd:846:33  */
  assign n2982_o = n2804_o ? m_wr_reg : n2981_o;
  assign n2983_o = n2982_o[0];
  assign n2984_o = n2982_o[7:1];
  assign n2985_o = n1340_o[22];
  assign n2986_o = {n2985_o, n2984_o};
  /* TMS5220.vhd:846:33  */
  assign n2987_o = n2805_o ? m_wr_reg : n2986_o;
  assign n2988_o = n2987_o[0];
  assign n2989_o = n2987_o[7:1];
  assign n2990_o = n1340_o[23];
  assign n2991_o = {n2990_o, n2989_o};
  /* TMS5220.vhd:846:33  */
  assign n2992_o = n2806_o ? m_wr_reg : n2991_o;
  assign n2993_o = n2992_o[0];
  assign n2994_o = n2992_o[7:1];
  assign n2995_o = n1340_o[24];
  assign n2996_o = {n2995_o, n2994_o};
  /* TMS5220.vhd:846:33  */
  assign n2997_o = n2807_o ? m_wr_reg : n2996_o;
  assign n2998_o = n2997_o[0];
  assign n2999_o = n2997_o[7:1];
  assign n3000_o = n1340_o[25];
  assign n3001_o = {n3000_o, n2999_o};
  /* TMS5220.vhd:846:33  */
  assign n3002_o = n2808_o ? m_wr_reg : n3001_o;
  assign n3003_o = n3002_o[0];
  assign n3004_o = n3002_o[7:1];
  assign n3005_o = n1340_o[26];
  assign n3006_o = {n3005_o, n3004_o};
  /* TMS5220.vhd:846:33  */
  assign n3007_o = n2809_o ? m_wr_reg : n3006_o;
  assign n3008_o = n3007_o[0];
  assign n3009_o = n3007_o[7:1];
  assign n3010_o = n1340_o[27];
  assign n3011_o = {n3010_o, n3009_o};
  /* TMS5220.vhd:846:33  */
  assign n3012_o = n2810_o ? m_wr_reg : n3011_o;
  assign n3013_o = n3012_o[0];
  assign n3014_o = n3012_o[7:1];
  assign n3015_o = n1340_o[28];
  assign n3016_o = {n3015_o, n3014_o};
  /* TMS5220.vhd:846:33  */
  assign n3017_o = n2811_o ? m_wr_reg : n3016_o;
  assign n3018_o = n3017_o[0];
  assign n3019_o = n3017_o[7:1];
  assign n3020_o = n1340_o[29];
  assign n3021_o = {n3020_o, n3019_o};
  /* TMS5220.vhd:846:33  */
  assign n3022_o = n2812_o ? m_wr_reg : n3021_o;
  assign n3023_o = n3022_o[0];
  assign n3024_o = n3022_o[7:1];
  assign n3025_o = n1340_o[30];
  assign n3026_o = {n3025_o, n3024_o};
  /* TMS5220.vhd:846:33  */
  assign n3027_o = n2813_o ? m_wr_reg : n3026_o;
  assign n3028_o = n3027_o[0];
  assign n3029_o = n3027_o[7:1];
  assign n3030_o = n1340_o[31];
  assign n3031_o = {n3030_o, n3029_o};
  /* TMS5220.vhd:846:33  */
  assign n3032_o = n2814_o ? m_wr_reg : n3031_o;
  assign n3033_o = n3032_o[0];
  assign n3034_o = n3032_o[7:1];
  assign n3035_o = n1340_o[32];
  assign n3036_o = {n3035_o, n3034_o};
  /* TMS5220.vhd:846:33  */
  assign n3037_o = n2815_o ? m_wr_reg : n3036_o;
  assign n3038_o = n3037_o[0];
  assign n3039_o = n3037_o[7:1];
  assign n3040_o = n1340_o[33];
  assign n3041_o = {n3040_o, n3039_o};
  /* TMS5220.vhd:846:33  */
  assign n3042_o = n2816_o ? m_wr_reg : n3041_o;
  assign n3043_o = n3042_o[0];
  assign n3044_o = n3042_o[7:1];
  assign n3045_o = n1340_o[34];
  assign n3046_o = {n3045_o, n3044_o};
  /* TMS5220.vhd:846:33  */
  assign n3047_o = n2817_o ? m_wr_reg : n3046_o;
  assign n3048_o = n3047_o[0];
  assign n3049_o = n3047_o[7:1];
  assign n3050_o = n1340_o[35];
  assign n3051_o = {n3050_o, n3049_o};
  /* TMS5220.vhd:846:33  */
  assign n3052_o = n2818_o ? m_wr_reg : n3051_o;
  assign n3053_o = n3052_o[0];
  assign n3054_o = n3052_o[7:1];
  assign n3055_o = n1340_o[36];
  assign n3056_o = {n3055_o, n3054_o};
  /* TMS5220.vhd:846:33  */
  assign n3057_o = n2819_o ? m_wr_reg : n3056_o;
  assign n3058_o = n3057_o[0];
  assign n3059_o = n3057_o[7:1];
  assign n3060_o = n1340_o[37];
  assign n3061_o = {n3060_o, n3059_o};
  /* TMS5220.vhd:846:33  */
  assign n3062_o = n2820_o ? m_wr_reg : n3061_o;
  assign n3063_o = n3062_o[0];
  assign n3064_o = n3062_o[7:1];
  assign n3065_o = n1340_o[38];
  assign n3066_o = {n3065_o, n3064_o};
  /* TMS5220.vhd:846:33  */
  assign n3067_o = n2821_o ? m_wr_reg : n3066_o;
  assign n3068_o = n3067_o[0];
  assign n3069_o = n3067_o[7:1];
  assign n3070_o = n1340_o[39];
  assign n3071_o = {n3070_o, n3069_o};
  /* TMS5220.vhd:846:33  */
  assign n3072_o = n2822_o ? m_wr_reg : n3071_o;
  assign n3073_o = n3072_o[0];
  assign n3074_o = n3072_o[7:1];
  assign n3075_o = n1340_o[40];
  assign n3076_o = {n3075_o, n3074_o};
  /* TMS5220.vhd:846:33  */
  assign n3077_o = n2823_o ? m_wr_reg : n3076_o;
  assign n3078_o = n3077_o[0];
  assign n3079_o = n3077_o[7:1];
  assign n3080_o = n1340_o[41];
  assign n3081_o = {n3080_o, n3079_o};
  /* TMS5220.vhd:846:33  */
  assign n3082_o = n2824_o ? m_wr_reg : n3081_o;
  assign n3083_o = n3082_o[0];
  assign n3084_o = n3082_o[7:1];
  assign n3085_o = n1340_o[42];
  assign n3086_o = {n3085_o, n3084_o};
  /* TMS5220.vhd:846:33  */
  assign n3087_o = n2825_o ? m_wr_reg : n3086_o;
  assign n3088_o = n3087_o[0];
  assign n3089_o = n3087_o[7:1];
  assign n3090_o = n1340_o[43];
  assign n3091_o = {n3090_o, n3089_o};
  /* TMS5220.vhd:846:33  */
  assign n3092_o = n2826_o ? m_wr_reg : n3091_o;
  assign n3093_o = n3092_o[0];
  assign n3094_o = n3092_o[7:1];
  assign n3095_o = n1340_o[44];
  assign n3096_o = {n3095_o, n3094_o};
  /* TMS5220.vhd:846:33  */
  assign n3097_o = n2827_o ? m_wr_reg : n3096_o;
  assign n3098_o = n3097_o[0];
  assign n3099_o = n3097_o[7:1];
  assign n3100_o = n1340_o[45];
  assign n3101_o = {n3100_o, n3099_o};
  /* TMS5220.vhd:846:33  */
  assign n3102_o = n2828_o ? m_wr_reg : n3101_o;
  assign n3103_o = n3102_o[0];
  assign n3104_o = n3102_o[7:1];
  assign n3105_o = n1340_o[46];
  assign n3106_o = {n3105_o, n3104_o};
  /* TMS5220.vhd:846:33  */
  assign n3107_o = n2829_o ? m_wr_reg : n3106_o;
  assign n3108_o = n3107_o[0];
  assign n3109_o = n3107_o[7:1];
  assign n3110_o = n1340_o[47];
  assign n3111_o = {n3110_o, n3109_o};
  /* TMS5220.vhd:846:33  */
  assign n3112_o = n2830_o ? m_wr_reg : n3111_o;
  assign n3113_o = n3112_o[0];
  assign n3114_o = n3112_o[7:1];
  assign n3115_o = n1340_o[48];
  assign n3116_o = {n3115_o, n3114_o};
  /* TMS5220.vhd:846:33  */
  assign n3117_o = n2831_o ? m_wr_reg : n3116_o;
  assign n3118_o = n3117_o[0];
  assign n3119_o = n3117_o[7:1];
  assign n3120_o = n1340_o[49];
  assign n3121_o = {n3120_o, n3119_o};
  /* TMS5220.vhd:846:33  */
  assign n3122_o = n2832_o ? m_wr_reg : n3121_o;
  assign n3123_o = n3122_o[0];
  assign n3124_o = n3122_o[7:1];
  assign n3125_o = n1340_o[50];
  assign n3126_o = {n3125_o, n3124_o};
  /* TMS5220.vhd:846:33  */
  assign n3127_o = n2833_o ? m_wr_reg : n3126_o;
  assign n3128_o = n3127_o[0];
  assign n3129_o = n3127_o[7:1];
  assign n3130_o = n1340_o[51];
  assign n3131_o = {n3130_o, n3129_o};
  /* TMS5220.vhd:846:33  */
  assign n3132_o = n2834_o ? m_wr_reg : n3131_o;
  assign n3133_o = n3132_o[0];
  assign n3134_o = n3132_o[7:1];
  assign n3135_o = n1340_o[52];
  assign n3136_o = {n3135_o, n3134_o};
  /* TMS5220.vhd:846:33  */
  assign n3137_o = n2835_o ? m_wr_reg : n3136_o;
  assign n3138_o = n3137_o[0];
  assign n3139_o = n3137_o[7:1];
  assign n3140_o = n1340_o[53];
  assign n3141_o = {n3140_o, n3139_o};
  /* TMS5220.vhd:846:33  */
  assign n3142_o = n2836_o ? m_wr_reg : n3141_o;
  assign n3143_o = n3142_o[0];
  assign n3144_o = n3142_o[7:1];
  assign n3145_o = n1340_o[54];
  assign n3146_o = {n3145_o, n3144_o};
  /* TMS5220.vhd:846:33  */
  assign n3147_o = n2837_o ? m_wr_reg : n3146_o;
  assign n3148_o = n3147_o[0];
  assign n3149_o = n3147_o[7:1];
  assign n3150_o = n1340_o[55];
  assign n3151_o = {n3150_o, n3149_o};
  /* TMS5220.vhd:846:33  */
  assign n3152_o = n2838_o ? m_wr_reg : n3151_o;
  assign n3153_o = n3152_o[0];
  assign n3154_o = n3152_o[7:1];
  assign n3155_o = n1340_o[56];
  assign n3156_o = {n3155_o, n3154_o};
  /* TMS5220.vhd:846:33  */
  assign n3157_o = n2839_o ? m_wr_reg : n3156_o;
  assign n3158_o = n3157_o[0];
  assign n3159_o = n3157_o[7:1];
  assign n3160_o = n1340_o[57];
  assign n3161_o = {n3160_o, n3159_o};
  /* TMS5220.vhd:846:33  */
  assign n3162_o = n2840_o ? m_wr_reg : n3161_o;
  assign n3163_o = n3162_o[0];
  assign n3164_o = n3162_o[7:1];
  assign n3165_o = n1340_o[58];
  assign n3166_o = {n3165_o, n3164_o};
  /* TMS5220.vhd:846:33  */
  assign n3167_o = n2841_o ? m_wr_reg : n3166_o;
  assign n3168_o = n3167_o[0];
  assign n3169_o = n3167_o[7:1];
  assign n3170_o = n1340_o[59];
  assign n3171_o = {n3170_o, n3169_o};
  /* TMS5220.vhd:846:33  */
  assign n3172_o = n2842_o ? m_wr_reg : n3171_o;
  assign n3173_o = n3172_o[0];
  assign n3174_o = n3172_o[7:1];
  assign n3175_o = n1340_o[60];
  assign n3176_o = {n3175_o, n3174_o};
  /* TMS5220.vhd:846:33  */
  assign n3177_o = n2843_o ? m_wr_reg : n3176_o;
  assign n3178_o = n3177_o[0];
  assign n3179_o = n3177_o[7:1];
  assign n3180_o = n1340_o[61];
  assign n3181_o = {n3180_o, n3179_o};
  /* TMS5220.vhd:846:33  */
  assign n3182_o = n2844_o ? m_wr_reg : n3181_o;
  assign n3183_o = n3182_o[0];
  assign n3184_o = n3182_o[7:1];
  assign n3185_o = n1340_o[62];
  assign n3186_o = {n3185_o, n3184_o};
  /* TMS5220.vhd:846:33  */
  assign n3187_o = n2845_o ? m_wr_reg : n3186_o;
  assign n3188_o = n3187_o[0];
  assign n3189_o = n3187_o[7:1];
  assign n3190_o = n1340_o[63];
  assign n3191_o = {n3190_o, n3189_o};
  /* TMS5220.vhd:846:33  */
  assign n3192_o = n2846_o ? m_wr_reg : n3191_o;
  assign n3193_o = n3192_o[0];
  assign n3194_o = n3192_o[7:1];
  assign n3195_o = n1340_o[64];
  assign n3196_o = {n3195_o, n3194_o};
  /* TMS5220.vhd:846:33  */
  assign n3197_o = n2847_o ? m_wr_reg : n3196_o;
  assign n3198_o = n3197_o[0];
  assign n3199_o = n3197_o[7:1];
  assign n3200_o = n1340_o[65];
  assign n3201_o = {n3200_o, n3199_o};
  /* TMS5220.vhd:846:33  */
  assign n3202_o = n2848_o ? m_wr_reg : n3201_o;
  assign n3203_o = n3202_o[0];
  assign n3204_o = n3202_o[7:1];
  assign n3205_o = n1340_o[66];
  assign n3206_o = {n3205_o, n3204_o};
  /* TMS5220.vhd:846:33  */
  assign n3207_o = n2849_o ? m_wr_reg : n3206_o;
  assign n3208_o = n3207_o[0];
  assign n3209_o = n3207_o[7:1];
  assign n3210_o = n1340_o[67];
  assign n3211_o = {n3210_o, n3209_o};
  /* TMS5220.vhd:846:33  */
  assign n3212_o = n2850_o ? m_wr_reg : n3211_o;
  assign n3213_o = n3212_o[0];
  assign n3214_o = n3212_o[7:1];
  assign n3215_o = n1340_o[68];
  assign n3216_o = {n3215_o, n3214_o};
  /* TMS5220.vhd:846:33  */
  assign n3217_o = n2851_o ? m_wr_reg : n3216_o;
  assign n3218_o = n3217_o[0];
  assign n3219_o = n3217_o[7:1];
  assign n3220_o = n1340_o[69];
  assign n3221_o = {n3220_o, n3219_o};
  /* TMS5220.vhd:846:33  */
  assign n3222_o = n2852_o ? m_wr_reg : n3221_o;
  assign n3223_o = n3222_o[0];
  assign n3224_o = n3222_o[7:1];
  assign n3225_o = n1340_o[70];
  assign n3226_o = {n3225_o, n3224_o};
  /* TMS5220.vhd:846:33  */
  assign n3227_o = n2853_o ? m_wr_reg : n3226_o;
  assign n3228_o = n3227_o[0];
  assign n3229_o = n3227_o[7:1];
  assign n3230_o = n1340_o[71];
  assign n3231_o = {n3230_o, n3229_o};
  /* TMS5220.vhd:846:33  */
  assign n3232_o = n2854_o ? m_wr_reg : n3231_o;
  assign n3233_o = n3232_o[0];
  assign n3234_o = n3232_o[7:1];
  assign n3235_o = n1340_o[72];
  assign n3236_o = {n3235_o, n3234_o};
  /* TMS5220.vhd:846:33  */
  assign n3237_o = n2855_o ? m_wr_reg : n3236_o;
  assign n3238_o = n3237_o[0];
  assign n3239_o = n3237_o[7:1];
  assign n3240_o = n1340_o[73];
  assign n3241_o = {n3240_o, n3239_o};
  /* TMS5220.vhd:846:33  */
  assign n3242_o = n2856_o ? m_wr_reg : n3241_o;
  assign n3243_o = n3242_o[0];
  assign n3244_o = n3242_o[7:1];
  assign n3245_o = n1340_o[74];
  assign n3246_o = {n3245_o, n3244_o};
  /* TMS5220.vhd:846:33  */
  assign n3247_o = n2857_o ? m_wr_reg : n3246_o;
  assign n3248_o = n3247_o[0];
  assign n3249_o = n3247_o[7:1];
  assign n3250_o = n1340_o[75];
  assign n3251_o = {n3250_o, n3249_o};
  /* TMS5220.vhd:846:33  */
  assign n3252_o = n2858_o ? m_wr_reg : n3251_o;
  assign n3253_o = n3252_o[0];
  assign n3254_o = n3252_o[7:1];
  assign n3255_o = n1340_o[76];
  assign n3256_o = {n3255_o, n3254_o};
  /* TMS5220.vhd:846:33  */
  assign n3257_o = n2859_o ? m_wr_reg : n3256_o;
  assign n3258_o = n3257_o[0];
  assign n3259_o = n3257_o[7:1];
  assign n3260_o = n1340_o[77];
  assign n3261_o = {n3260_o, n3259_o};
  /* TMS5220.vhd:846:33  */
  assign n3262_o = n2860_o ? m_wr_reg : n3261_o;
  assign n3263_o = n3262_o[0];
  assign n3264_o = n3262_o[7:1];
  assign n3265_o = n1340_o[78];
  assign n3266_o = {n3265_o, n3264_o};
  /* TMS5220.vhd:846:33  */
  assign n3267_o = n2861_o ? m_wr_reg : n3266_o;
  assign n3268_o = n3267_o[0];
  assign n3269_o = n3267_o[7:1];
  assign n3270_o = n1340_o[79];
  assign n3271_o = {n3270_o, n3269_o};
  /* TMS5220.vhd:846:33  */
  assign n3272_o = n2862_o ? m_wr_reg : n3271_o;
  assign n3273_o = n3272_o[0];
  assign n3274_o = n3272_o[7:1];
  assign n3275_o = n1340_o[80];
  assign n3276_o = {n3275_o, n3274_o};
  /* TMS5220.vhd:846:33  */
  assign n3277_o = n2863_o ? m_wr_reg : n3276_o;
  assign n3278_o = n3277_o[0];
  assign n3279_o = n3277_o[7:1];
  assign n3280_o = n1340_o[81];
  assign n3281_o = {n3280_o, n3279_o};
  /* TMS5220.vhd:846:33  */
  assign n3282_o = n2864_o ? m_wr_reg : n3281_o;
  assign n3283_o = n3282_o[0];
  assign n3284_o = n3282_o[7:1];
  assign n3285_o = n1340_o[82];
  assign n3286_o = {n3285_o, n3284_o};
  /* TMS5220.vhd:846:33  */
  assign n3287_o = n2865_o ? m_wr_reg : n3286_o;
  assign n3288_o = n3287_o[0];
  assign n3289_o = n3287_o[7:1];
  assign n3290_o = n1340_o[83];
  assign n3291_o = {n3290_o, n3289_o};
  /* TMS5220.vhd:846:33  */
  assign n3292_o = n2866_o ? m_wr_reg : n3291_o;
  assign n3293_o = n3292_o[0];
  assign n3294_o = n3292_o[7:1];
  assign n3295_o = n1340_o[84];
  assign n3296_o = {n3295_o, n3294_o};
  /* TMS5220.vhd:846:33  */
  assign n3297_o = n2867_o ? m_wr_reg : n3296_o;
  assign n3298_o = n3297_o[0];
  assign n3299_o = n3297_o[7:1];
  assign n3300_o = n1340_o[85];
  assign n3301_o = {n3300_o, n3299_o};
  /* TMS5220.vhd:846:33  */
  assign n3302_o = n2868_o ? m_wr_reg : n3301_o;
  assign n3303_o = n3302_o[0];
  assign n3304_o = n3302_o[7:1];
  assign n3305_o = n1340_o[86];
  assign n3306_o = {n3305_o, n3304_o};
  /* TMS5220.vhd:846:33  */
  assign n3307_o = n2869_o ? m_wr_reg : n3306_o;
  assign n3308_o = n3307_o[0];
  assign n3309_o = n3307_o[7:1];
  assign n3310_o = n1340_o[87];
  assign n3311_o = {n3310_o, n3309_o};
  /* TMS5220.vhd:846:33  */
  assign n3312_o = n2870_o ? m_wr_reg : n3311_o;
  assign n3313_o = n3312_o[0];
  assign n3314_o = n3312_o[7:1];
  assign n3315_o = n1340_o[88];
  assign n3316_o = {n3315_o, n3314_o};
  /* TMS5220.vhd:846:33  */
  assign n3317_o = n2871_o ? m_wr_reg : n3316_o;
  assign n3318_o = n3317_o[0];
  assign n3319_o = n3317_o[7:1];
  assign n3320_o = n1340_o[89];
  assign n3321_o = {n3320_o, n3319_o};
  /* TMS5220.vhd:846:33  */
  assign n3322_o = n2872_o ? m_wr_reg : n3321_o;
  assign n3323_o = n3322_o[0];
  assign n3324_o = n3322_o[7:1];
  assign n3325_o = n1340_o[90];
  assign n3326_o = {n3325_o, n3324_o};
  /* TMS5220.vhd:846:33  */
  assign n3327_o = n2873_o ? m_wr_reg : n3326_o;
  assign n3328_o = n3327_o[0];
  assign n3329_o = n3327_o[7:1];
  assign n3330_o = n1340_o[91];
  assign n3331_o = {n3330_o, n3329_o};
  /* TMS5220.vhd:846:33  */
  assign n3332_o = n2874_o ? m_wr_reg : n3331_o;
  assign n3333_o = n3332_o[0];
  assign n3334_o = n3332_o[7:1];
  assign n3335_o = n1340_o[92];
  assign n3336_o = {n3335_o, n3334_o};
  /* TMS5220.vhd:846:33  */
  assign n3337_o = n2875_o ? m_wr_reg : n3336_o;
  assign n3338_o = n3337_o[0];
  assign n3339_o = n3337_o[7:1];
  assign n3340_o = n1340_o[93];
  assign n3341_o = {n3340_o, n3339_o};
  /* TMS5220.vhd:846:33  */
  assign n3342_o = n2876_o ? m_wr_reg : n3341_o;
  assign n3343_o = n3342_o[0];
  assign n3344_o = n3342_o[7:1];
  assign n3345_o = n1340_o[94];
  assign n3346_o = {n3345_o, n3344_o};
  /* TMS5220.vhd:846:33  */
  assign n3347_o = n2877_o ? m_wr_reg : n3346_o;
  assign n3348_o = n3347_o[0];
  assign n3349_o = n3347_o[7:1];
  assign n3350_o = n1340_o[95];
  assign n3351_o = {n3350_o, n3349_o};
  /* TMS5220.vhd:846:33  */
  assign n3352_o = n2878_o ? m_wr_reg : n3351_o;
  assign n3353_o = n3352_o[0];
  assign n3354_o = n3352_o[7:1];
  assign n3355_o = n1340_o[96];
  assign n3356_o = {n3355_o, n3354_o};
  /* TMS5220.vhd:846:33  */
  assign n3357_o = n2879_o ? m_wr_reg : n3356_o;
  assign n3358_o = n3357_o[0];
  assign n3359_o = n3357_o[7:1];
  assign n3360_o = n1340_o[97];
  assign n3361_o = {n3360_o, n3359_o};
  /* TMS5220.vhd:846:33  */
  assign n3362_o = n2880_o ? m_wr_reg : n3361_o;
  assign n3363_o = n3362_o[0];
  assign n3364_o = n3362_o[7:1];
  assign n3365_o = n1340_o[98];
  assign n3366_o = {n3365_o, n3364_o};
  /* TMS5220.vhd:846:33  */
  assign n3367_o = n2881_o ? m_wr_reg : n3366_o;
  assign n3368_o = n3367_o[0];
  assign n3369_o = n3367_o[7:1];
  assign n3370_o = n1340_o[99];
  assign n3371_o = {n3370_o, n3369_o};
  /* TMS5220.vhd:846:33  */
  assign n3372_o = n2882_o ? m_wr_reg : n3371_o;
  assign n3373_o = n3372_o[0];
  assign n3374_o = n3372_o[7:1];
  assign n3375_o = n1340_o[100];
  assign n3376_o = {n3375_o, n3374_o};
  /* TMS5220.vhd:846:33  */
  assign n3377_o = n2883_o ? m_wr_reg : n3376_o;
  assign n3378_o = n3377_o[0];
  assign n3379_o = n3377_o[7:1];
  assign n3380_o = n1340_o[101];
  assign n3381_o = {n3380_o, n3379_o};
  /* TMS5220.vhd:846:33  */
  assign n3382_o = n2884_o ? m_wr_reg : n3381_o;
  assign n3383_o = n3382_o[0];
  assign n3384_o = n3382_o[7:1];
  assign n3385_o = n1340_o[102];
  assign n3386_o = {n3385_o, n3384_o};
  /* TMS5220.vhd:846:33  */
  assign n3387_o = n2885_o ? m_wr_reg : n3386_o;
  assign n3388_o = n3387_o[0];
  assign n3389_o = n3387_o[7:1];
  assign n3390_o = n1340_o[103];
  assign n3391_o = {n3390_o, n3389_o};
  /* TMS5220.vhd:846:33  */
  assign n3392_o = n2886_o ? m_wr_reg : n3391_o;
  assign n3393_o = n3392_o[0];
  assign n3394_o = n3392_o[7:1];
  assign n3395_o = n1340_o[104];
  assign n3396_o = {n3395_o, n3394_o};
  /* TMS5220.vhd:846:33  */
  assign n3397_o = n2887_o ? m_wr_reg : n3396_o;
  assign n3398_o = n3397_o[0];
  assign n3399_o = n3397_o[7:1];
  assign n3400_o = n1340_o[105];
  assign n3401_o = {n3400_o, n3399_o};
  /* TMS5220.vhd:846:33  */
  assign n3402_o = n2888_o ? m_wr_reg : n3401_o;
  assign n3403_o = n3402_o[0];
  assign n3404_o = n3402_o[7:1];
  assign n3405_o = n1340_o[106];
  assign n3406_o = {n3405_o, n3404_o};
  /* TMS5220.vhd:846:33  */
  assign n3407_o = n2889_o ? m_wr_reg : n3406_o;
  assign n3408_o = n3407_o[0];
  assign n3409_o = n3407_o[7:1];
  assign n3410_o = n1340_o[107];
  assign n3411_o = {n3410_o, n3409_o};
  /* TMS5220.vhd:846:33  */
  assign n3412_o = n2890_o ? m_wr_reg : n3411_o;
  assign n3413_o = n3412_o[0];
  assign n3414_o = n3412_o[7:1];
  assign n3415_o = n1340_o[108];
  assign n3416_o = {n3415_o, n3414_o};
  /* TMS5220.vhd:846:33  */
  assign n3417_o = n2891_o ? m_wr_reg : n3416_o;
  assign n3418_o = n3417_o[0];
  assign n3419_o = n3417_o[7:1];
  assign n3420_o = n1340_o[109];
  assign n3421_o = {n3420_o, n3419_o};
  /* TMS5220.vhd:846:33  */
  assign n3422_o = n2892_o ? m_wr_reg : n3421_o;
  assign n3423_o = n3422_o[0];
  assign n3424_o = n3422_o[7:1];
  assign n3425_o = n1340_o[110];
  assign n3426_o = {n3425_o, n3424_o};
  /* TMS5220.vhd:846:33  */
  assign n3427_o = n2893_o ? m_wr_reg : n3426_o;
  assign n3428_o = n3427_o[0];
  assign n3429_o = n3427_o[7:1];
  assign n3430_o = n1340_o[111];
  assign n3431_o = {n3430_o, n3429_o};
  /* TMS5220.vhd:846:33  */
  assign n3432_o = n2894_o ? m_wr_reg : n3431_o;
  assign n3433_o = n3432_o[0];
  assign n3434_o = n3432_o[7:1];
  assign n3435_o = n1340_o[112];
  assign n3436_o = {n3435_o, n3434_o};
  /* TMS5220.vhd:846:33  */
  assign n3437_o = n2895_o ? m_wr_reg : n3436_o;
  assign n3438_o = n3437_o[0];
  assign n3439_o = n3437_o[7:1];
  assign n3440_o = n1340_o[113];
  assign n3441_o = {n3440_o, n3439_o};
  /* TMS5220.vhd:846:33  */
  assign n3442_o = n2896_o ? m_wr_reg : n3441_o;
  assign n3443_o = n3442_o[0];
  assign n3444_o = n3442_o[7:1];
  assign n3445_o = n1340_o[114];
  assign n3446_o = {n3445_o, n3444_o};
  /* TMS5220.vhd:846:33  */
  assign n3447_o = n2897_o ? m_wr_reg : n3446_o;
  assign n3448_o = n3447_o[0];
  assign n3449_o = n3447_o[7:1];
  assign n3450_o = n1340_o[115];
  assign n3451_o = {n3450_o, n3449_o};
  /* TMS5220.vhd:846:33  */
  assign n3452_o = n2898_o ? m_wr_reg : n3451_o;
  assign n3453_o = n3452_o[0];
  assign n3454_o = n3452_o[7:1];
  assign n3455_o = n1340_o[116];
  assign n3456_o = {n3455_o, n3454_o};
  /* TMS5220.vhd:846:33  */
  assign n3457_o = n2899_o ? m_wr_reg : n3456_o;
  assign n3458_o = n3457_o[0];
  assign n3459_o = n3457_o[7:1];
  assign n3460_o = n1340_o[117];
  assign n3461_o = {n3460_o, n3459_o};
  /* TMS5220.vhd:846:33  */
  assign n3462_o = n2900_o ? m_wr_reg : n3461_o;
  assign n3463_o = n3462_o[0];
  assign n3464_o = n3462_o[7:1];
  assign n3465_o = n1340_o[118];
  assign n3466_o = {n3465_o, n3464_o};
  /* TMS5220.vhd:846:33  */
  assign n3467_o = n2901_o ? m_wr_reg : n3466_o;
  assign n3468_o = n3467_o[0];
  assign n3469_o = n3467_o[7:1];
  assign n3470_o = n1340_o[119];
  assign n3471_o = {n3470_o, n3469_o};
  /* TMS5220.vhd:846:33  */
  assign n3472_o = n2902_o ? m_wr_reg : n3471_o;
  assign n3473_o = n3472_o[0];
  assign n3474_o = n3472_o[7:1];
  assign n3475_o = n1340_o[120];
  assign n3476_o = {n3475_o, n3474_o};
  /* TMS5220.vhd:846:33  */
  assign n3477_o = n2903_o ? m_wr_reg : n3476_o;
  assign n3478_o = n3477_o[0];
  assign n3479_o = n3477_o[7:1];
  assign n3480_o = n1340_o[121];
  assign n3481_o = {n3480_o, n3479_o};
  /* TMS5220.vhd:846:33  */
  assign n3482_o = n2904_o ? m_wr_reg : n3481_o;
  assign n3483_o = n3482_o[0];
  assign n3484_o = n3482_o[7:1];
  assign n3485_o = n1340_o[122];
  assign n3486_o = {n3485_o, n3484_o};
  /* TMS5220.vhd:846:33  */
  assign n3487_o = n2905_o ? m_wr_reg : n3486_o;
  assign n3488_o = n3487_o[0];
  assign n3489_o = n3487_o[7:1];
  assign n3490_o = n1340_o[123];
  assign n3491_o = {n3490_o, n3489_o};
  /* TMS5220.vhd:846:33  */
  assign n3492_o = n2906_o ? m_wr_reg : n3491_o;
  assign n3493_o = n3492_o[0];
  assign n3494_o = n3492_o[7:1];
  assign n3495_o = n1340_o[124];
  assign n3496_o = {n3495_o, n3494_o};
  /* TMS5220.vhd:846:33  */
  assign n3497_o = n2907_o ? m_wr_reg : n3496_o;
  assign n3498_o = n3497_o[0];
  assign n3499_o = n3497_o[7:1];
  assign n3500_o = n1340_o[125];
  assign n3501_o = {n3500_o, n3499_o};
  /* TMS5220.vhd:846:33  */
  assign n3502_o = n2908_o ? m_wr_reg : n3501_o;
  assign n3503_o = n3502_o[0];
  assign n3504_o = n3502_o[7:1];
  assign n3505_o = n1340_o[126];
  assign n3506_o = {n3505_o, n3504_o};
  /* TMS5220.vhd:846:33  */
  assign n3507_o = n2909_o ? m_wr_reg : n3506_o;
  assign n3508_o = n3507_o[0];
  assign n3509_o = n3507_o[7:1];
  assign n3510_o = n1340_o[127];
  assign n3511_o = {n3510_o, n3509_o};
  /* TMS5220.vhd:846:33  */
  assign n3512_o = n2910_o ? m_wr_reg : n3511_o;
  assign n3513_o = {n3512_o, n3508_o, n3503_o, n3498_o, n3493_o, n3488_o, n3483_o, n3478_o, n3473_o, n3468_o, n3463_o, n3458_o, n3453_o, n3448_o, n3443_o, n3438_o, n3433_o, n3428_o, n3423_o, n3418_o, n3413_o, n3408_o, n3403_o, n3398_o, n3393_o, n3388_o, n3383_o, n3378_o, n3373_o, n3368_o, n3363_o, n3358_o, n3353_o, n3348_o, n3343_o, n3338_o, n3333_o, n3328_o, n3323_o, n3318_o, n3313_o, n3308_o, n3303_o, n3298_o, n3293_o, n3288_o, n3283_o, n3278_o, n3273_o, n3268_o, n3263_o, n3258_o, n3253_o, n3248_o, n3243_o, n3238_o, n3233_o, n3228_o, n3223_o, n3218_o, n3213_o, n3208_o, n3203_o, n3198_o, n3193_o, n3188_o, n3183_o, n3178_o, n3173_o, n3168_o, n3163_o, n3158_o, n3153_o, n3148_o, n3143_o, n3138_o, n3133_o, n3128_o, n3123_o, n3118_o, n3113_o, n3108_o, n3103_o, n3098_o, n3093_o, n3088_o, n3083_o, n3078_o, n3073_o, n3068_o, n3063_o, n3058_o, n3053_o, n3048_o, n3043_o, n3038_o, n3033_o, n3028_o, n3023_o, n3018_o, n3013_o, n3008_o, n3003_o, n2998_o, n2993_o, n2988_o, n2983_o, n2978_o, n2973_o, n2968_o, n2963_o, n2958_o, n2953_o, n2948_o, n2943_o, n2938_o, n2933_o, n2928_o, n2923_o, n2918_o, n2913_o};
endmodule

