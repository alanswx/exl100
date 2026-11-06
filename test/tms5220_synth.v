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
  wire [1:0] n349_o;
  wire [2:0] n350_o;
  wire [7:0] n352_o;
  wire n355_o;
  wire n358_o;
  wire [7:0] n360_o;
  wire n363_o;
  wire n366_o;
  wire n369_o;
  wire [31:0] n377_o;
  wire n379_o;
  wire n380_o;
  wire n381_o;
  wire n382_o;
  wire n383_o;
  wire [13:0] n386_o;
  wire [31:0] n387_o;
  wire n389_o;
  wire [5:0] n390_o;
  wire [5:0] n392_o;
  wire [13:0] n396_o;
  wire [13:0] n398_o;
  wire [13:0] n399_o;
  wire n401_o;
  wire n406_o;
  wire n407_o;
  wire [31:0] n408_o;
  wire n410_o;
  wire n411_o;
  wire [31:0] n412_o;
  wire n414_o;
  wire n415_o;
  wire [31:0] n416_o;
  wire n418_o;
  wire n419_o;
  wire n420_o;
  wire n421_o;
  wire n422_o;
  wire n423_o;
  wire n424_o;
  wire n425_o;
  wire n426_o;
  wire n428_o;
  wire n430_o;
  wire n432_o;
  wire n438_o;
  wire n439_o;
  wire n440_o;
  wire n441_o;
  wire n442_o;
  wire n443_o;
  wire n444_o;
  wire n445_o;
  wire n446_o;
  wire [31:0] n447_o;
  wire n449_o;
  wire n450_o;
  wire [31:0] n451_o;
  wire n453_o;
  wire n454_o;
  wire [31:0] n455_o;
  wire n457_o;
  wire n458_o;
  wire n459_o;
  wire n460_o;
  wire n461_o;
  wire [31:0] n462_o;
  wire n464_o;
  wire n467_o;
  wire [31:0] n468_o;
  wire n470_o;
  wire n473_o;
  wire n474_o;
  wire n475_o;
  wire n477_o;
  wire n479_o;
  wire [31:0] n487_o;
  wire n489_o;
  wire n490_o;
  wire [31:0] n491_o;
  wire n493_o;
  wire n494_o;
  wire [31:0] n495_o;
  wire n497_o;
  wire n498_o;
  wire n499_o;
  wire n500_o;
  wire n501_o;
  wire n502_o;
  wire n503_o;
  wire n505_o;
  wire [31:0] n506_o;
  wire n508_o;
  wire [31:0] n509_o;
  wire n511_o;
  wire n512_o;
  wire n513_o;
  wire n514_o;
  wire n516_o;
  wire n517_o;
  wire n518_o;
  wire n520_o;
  wire n522_o;
  wire [31:0] n530_o;
  wire n532_o;
  wire n533_o;
  wire n534_o;
  wire n535_o;
  wire n536_o;
  wire n537_o;
  wire n538_o;
  wire [31:0] n539_o;
  wire n541_o;
  wire n542_o;
  wire [31:0] n543_o;
  wire [3:0] n545_o;
  wire [31:0] n549_o;
  wire [31:0] n550_o;
  wire [31:0] n551_o;
  wire [11:0] n552_o;
  wire [2:0] n554_o;
  localparam [15:0] n556_o = 16'b0011111110100101;
  wire [30:0] n558_o;
  wire [11:0] n559_o;
  wire [31:0] n560_o;
  wire [31:0] n561_o;
  wire [13:0] n562_o;
  wire [13:0] n563_o;
  wire [13:0] n565_o;
  wire n567_o;
  wire n568_o;
  wire [31:0] n569_o;
  wire n571_o;
  wire n572_o;
  wire [31:0] n573_o;
  wire [5:0] n574_o;
  wire [5:0] n576_o;
  wire [31:0] n580_o;
  wire [31:0] n581_o;
  wire [31:0] n582_o;
  wire [11:0] n583_o;
  wire [2:0] n585_o;
  localparam [15:0] n587_o = 16'b0011111110100101;
  wire [30:0] n589_o;
  wire [11:0] n590_o;
  wire [31:0] n591_o;
  wire [31:0] n592_o;
  wire [13:0] n593_o;
  wire [13:0] n594_o;
  wire [13:0] n596_o;
  wire n598_o;
  wire n599_o;
  wire [31:0] n600_o;
  wire n602_o;
  wire n603_o;
  wire [31:0] n604_o;
  wire [31:0] n606_o;
  wire [3:0] n607_o;
  wire [3:0] n609_o;
  wire [31:0] n611_o;
  wire [31:0] n613_o;
  wire [3:0] n614_o;
  wire [3:0] n616_o;
  wire [31:0] n619_o;
  wire [31:0] n620_o;
  wire [31:0] n622_o;
  wire [3:0] n623_o;
  wire [3:0] n625_o;
  wire [4:0] n629_o;
  wire [31:0] n631_o;
  wire [31:0] n633_o;
  wire [3:0] n634_o;
  wire [3:0] n636_o;
  wire [31:0] n641_o;
  wire [31:0] n642_o;
  wire [31:0] n644_o;
  wire [3:0] n645_o;
  wire [3:0] n647_o;
  wire [31:0] n650_o;
  wire [31:0] n651_o;
  wire [11:0] n652_o;
  wire [2:0] n654_o;
  localparam [15:0] n656_o = 16'b0011111110100101;
  wire [30:0] n658_o;
  wire [11:0] n659_o;
  wire [31:0] n660_o;
  wire [31:0] n661_o;
  wire [9:0] n662_o;
  wire [99:0] n664_o;
  wire n667_o;
  wire n668_o;
  wire n669_o;
  wire [31:0] n670_o;
  wire [31:0] n672_o;
  wire [3:0] n673_o;
  wire [3:0] n675_o;
  wire n679_o;
  wire [31:0] n680_o;
  wire n682_o;
  wire n683_o;
  wire [31:0] n684_o;
  wire [31:0] n686_o;
  wire [3:0] n687_o;
  wire [3:0] n689_o;
  wire [31:0] n691_o;
  wire [31:0] n693_o;
  wire [3:0] n694_o;
  wire [3:0] n696_o;
  wire [31:0] n699_o;
  wire [31:0] n700_o;
  wire [31:0] n702_o;
  wire [3:0] n703_o;
  wire [3:0] n705_o;
  wire [4:0] n709_o;
  wire [31:0] n711_o;
  wire [31:0] n713_o;
  wire [3:0] n714_o;
  wire [3:0] n716_o;
  wire [31:0] n721_o;
  wire [31:0] n722_o;
  wire [31:0] n724_o;
  wire [3:0] n725_o;
  wire [3:0] n727_o;
  wire [31:0] n730_o;
  wire [31:0] n731_o;
  wire [11:0] n732_o;
  wire [2:0] n734_o;
  localparam [15:0] n736_o = 16'b0011111110100101;
  wire [30:0] n738_o;
  wire [11:0] n739_o;
  wire [31:0] n740_o;
  wire [31:0] n741_o;
  wire [9:0] n742_o;
  wire [99:0] n744_o;
  wire [99:0] n745_o;
  wire n748_o;
  wire n749_o;
  wire n750_o;
  wire [3:0] n751_o;
  reg [13:0] n752_o;
  reg [13:0] n753_o;
  reg [99:0] n754_o;
  wire [13:0] n755_o;
  wire [13:0] n756_o;
  wire [99:0] n757_o;
  wire [13:0] n759_o;
  wire [13:0] n761_o;
  wire [99:0] n762_o;
  wire n772_o;
  wire n773_o;
  wire n774_o;
  wire [31:0] n775_o;
  wire [31:0] n776_o;
  wire [31:0] n777_o;
  wire [21:0] n778_o;
  wire [21:0] n780_o;
  wire [12:0] n782_o;
  wire n784_o;
  wire [12:0] n785_o;
  wire [31:0] n786_o;
  wire [9:0] n787_o;
  wire [31:0] n788_o;
  wire [12:0] n789_o;
  wire [31:0] n790_o;
  wire [31:0] n791_o;
  wire [21:0] n792_o;
  wire [21:0] n794_o;
  wire [31:0] n795_o;
  wire [31:0] n796_o;
  wire [12:0] n797_o;
  wire n799_o;
  wire [12:0] n800_o;
  wire [31:0] n801_o;
  wire [9:0] n802_o;
  wire [31:0] n803_o;
  wire [12:0] n804_o;
  wire [31:0] n805_o;
  wire [31:0] n806_o;
  wire [21:0] n807_o;
  wire [21:0] n809_o;
  wire [31:0] n810_o;
  wire [31:0] n811_o;
  wire [12:0] n812_o;
  wire n814_o;
  wire [12:0] n815_o;
  wire [31:0] n816_o;
  wire [9:0] n817_o;
  wire [31:0] n818_o;
  wire [12:0] n819_o;
  wire [31:0] n820_o;
  wire [31:0] n821_o;
  wire [21:0] n822_o;
  wire [21:0] n824_o;
  wire [31:0] n825_o;
  wire [31:0] n826_o;
  wire [12:0] n827_o;
  wire [12:0] n828_o;
  wire [31:0] n829_o;
  wire [9:0] n830_o;
  wire [31:0] n831_o;
  wire [12:0] n832_o;
  wire [31:0] n833_o;
  wire [31:0] n834_o;
  wire [21:0] n835_o;
  wire [21:0] n837_o;
  wire [31:0] n838_o;
  wire [31:0] n839_o;
  wire [12:0] n840_o;
  wire n842_o;
  wire [12:0] n843_o;
  wire [31:0] n844_o;
  wire [9:0] n845_o;
  wire [31:0] n846_o;
  wire [12:0] n847_o;
  wire [31:0] n848_o;
  wire [31:0] n849_o;
  wire [21:0] n850_o;
  wire [21:0] n852_o;
  wire [31:0] n853_o;
  wire [31:0] n854_o;
  wire [12:0] n855_o;
  wire [12:0] n856_o;
  wire [31:0] n857_o;
  wire [9:0] n858_o;
  wire [31:0] n859_o;
  wire [12:0] n860_o;
  wire [31:0] n861_o;
  wire [31:0] n862_o;
  wire [21:0] n863_o;
  wire [21:0] n865_o;
  wire [31:0] n866_o;
  wire [31:0] n867_o;
  wire [12:0] n868_o;
  wire n870_o;
  wire [12:0] n871_o;
  wire [31:0] n872_o;
  wire [9:0] n873_o;
  wire [31:0] n874_o;
  wire [12:0] n875_o;
  wire [31:0] n876_o;
  wire [31:0] n877_o;
  wire [21:0] n878_o;
  wire [21:0] n880_o;
  wire [31:0] n881_o;
  wire [31:0] n882_o;
  wire [12:0] n883_o;
  wire [12:0] n884_o;
  wire [31:0] n885_o;
  wire [9:0] n886_o;
  wire [31:0] n887_o;
  wire [12:0] n888_o;
  wire [31:0] n889_o;
  wire [31:0] n890_o;
  wire [21:0] n891_o;
  wire [21:0] n893_o;
  wire [31:0] n894_o;
  wire [31:0] n895_o;
  wire [12:0] n896_o;
  wire n898_o;
  wire [12:0] n899_o;
  wire [31:0] n900_o;
  wire [9:0] n901_o;
  wire [31:0] n902_o;
  wire [12:0] n903_o;
  wire [31:0] n904_o;
  wire [31:0] n905_o;
  wire [21:0] n906_o;
  wire [21:0] n908_o;
  wire [31:0] n909_o;
  wire [31:0] n910_o;
  wire [12:0] n911_o;
  wire [12:0] n912_o;
  wire [31:0] n913_o;
  wire [9:0] n914_o;
  wire [31:0] n915_o;
  wire [12:0] n916_o;
  wire [31:0] n917_o;
  wire [31:0] n918_o;
  wire [21:0] n919_o;
  wire [21:0] n921_o;
  wire [31:0] n922_o;
  wire [31:0] n923_o;
  wire [12:0] n924_o;
  wire n926_o;
  wire [12:0] n927_o;
  wire [31:0] n928_o;
  wire [9:0] n929_o;
  wire [31:0] n930_o;
  wire [12:0] n931_o;
  wire [31:0] n932_o;
  wire [31:0] n933_o;
  wire [21:0] n934_o;
  wire [21:0] n936_o;
  wire [31:0] n937_o;
  wire [31:0] n938_o;
  wire [12:0] n939_o;
  wire [12:0] n940_o;
  wire [31:0] n941_o;
  wire [9:0] n942_o;
  wire [31:0] n943_o;
  wire [12:0] n944_o;
  wire [31:0] n945_o;
  wire [31:0] n946_o;
  wire [21:0] n947_o;
  wire [21:0] n949_o;
  wire [31:0] n950_o;
  wire [31:0] n951_o;
  wire [12:0] n952_o;
  wire n954_o;
  wire [12:0] n955_o;
  wire [31:0] n956_o;
  wire [9:0] n957_o;
  wire [31:0] n958_o;
  wire [12:0] n959_o;
  wire [31:0] n960_o;
  wire [31:0] n961_o;
  wire [21:0] n962_o;
  wire [21:0] n964_o;
  wire [31:0] n965_o;
  wire [31:0] n966_o;
  wire [12:0] n967_o;
  wire [12:0] n968_o;
  wire [31:0] n969_o;
  wire [9:0] n970_o;
  wire [31:0] n971_o;
  wire [12:0] n972_o;
  wire [31:0] n973_o;
  wire [31:0] n974_o;
  wire [21:0] n975_o;
  wire [21:0] n977_o;
  wire [31:0] n978_o;
  wire [31:0] n979_o;
  wire [12:0] n980_o;
  wire n982_o;
  wire [12:0] n983_o;
  wire [31:0] n984_o;
  wire [9:0] n985_o;
  wire [31:0] n986_o;
  wire [12:0] n987_o;
  wire [31:0] n988_o;
  wire [31:0] n989_o;
  wire [21:0] n990_o;
  wire [21:0] n992_o;
  wire [31:0] n993_o;
  wire [31:0] n994_o;
  wire [12:0] n995_o;
  wire [12:0] n996_o;
  wire [31:0] n997_o;
  wire [9:0] n998_o;
  wire [31:0] n999_o;
  wire [12:0] n1000_o;
  wire [31:0] n1001_o;
  wire [31:0] n1002_o;
  wire [21:0] n1003_o;
  wire [21:0] n1005_o;
  wire [31:0] n1006_o;
  wire [31:0] n1007_o;
  wire [12:0] n1008_o;
  wire n1010_o;
  wire [12:0] n1011_o;
  wire [31:0] n1012_o;
  wire [9:0] n1013_o;
  wire [31:0] n1014_o;
  wire [12:0] n1015_o;
  wire [31:0] n1016_o;
  wire [31:0] n1017_o;
  wire [21:0] n1018_o;
  wire [21:0] n1020_o;
  wire [31:0] n1021_o;
  wire [31:0] n1022_o;
  wire [12:0] n1023_o;
  wire [12:0] n1024_o;
  wire [31:0] n1025_o;
  wire [9:0] n1026_o;
  wire [31:0] n1027_o;
  wire [12:0] n1028_o;
  wire [31:0] n1029_o;
  wire [31:0] n1030_o;
  wire [21:0] n1031_o;
  wire [21:0] n1033_o;
  wire [31:0] n1034_o;
  wire [31:0] n1035_o;
  wire [12:0] n1036_o;
  wire n1038_o;
  wire [12:0] n1039_o;
  wire [31:0] n1040_o;
  wire [9:0] n1041_o;
  wire [31:0] n1042_o;
  wire [12:0] n1043_o;
  wire [31:0] n1044_o;
  wire [31:0] n1045_o;
  wire [21:0] n1046_o;
  wire [21:0] n1048_o;
  wire [31:0] n1049_o;
  wire [31:0] n1050_o;
  wire [12:0] n1051_o;
  wire [12:0] n1052_o;
  wire [12:0] n1053_o;
  wire [13:0] n1054_o;
  wire n1056_o;
  wire [11:0] n1057_o;
  wire [12:0] n1058_o;
  reg [12:0] n1059_o;
  wire [12:0] n1060_o;
  reg [12:0] n1061_o;
  wire [12:0] n1062_o;
  reg [12:0] n1063_o;
  wire [12:0] n1064_o;
  reg [12:0] n1065_o;
  wire [12:0] n1066_o;
  reg [12:0] n1067_o;
  wire [12:0] n1068_o;
  reg [12:0] n1069_o;
  wire [12:0] n1070_o;
  reg [12:0] n1071_o;
  wire [12:0] n1072_o;
  reg [12:0] n1073_o;
  wire [12:0] n1074_o;
  reg [12:0] n1075_o;
  wire [12:0] n1076_o;
  reg [12:0] n1077_o;
  wire [12:0] n1078_o;
  reg [12:0] n1079_o;
  wire [12:0] n1080_o;
  reg [12:0] n1081_o;
  wire [12:0] n1082_o;
  reg [12:0] n1083_o;
  wire [12:0] n1084_o;
  reg [12:0] n1085_o;
  wire [12:0] n1086_o;
  reg [12:0] n1087_o;
  wire [12:0] n1088_o;
  reg [12:0] n1089_o;
  wire [12:0] n1090_o;
  reg [12:0] n1091_o;
  wire [12:0] n1092_o;
  reg [12:0] n1093_o;
  wire [12:0] n1094_o;
  reg [12:0] n1095_o;
  wire [12:0] n1096_o;
  reg [12:0] n1097_o;
  wire [12:0] n1098_o;
  reg [12:0] n1099_o;
  reg [13:0] n1100_o;
  reg [13:0] n1101_o;
  wire [142:0] n1102_o;
  wire [142:0] n1103_o;
  wire [129:0] n1104_o;
  wire [129:0] n1105_o;
  wire [13:0] n1106_o;
  wire [13:0] n1107_o;
  wire [142:0] n1109_o;
  wire [129:0] n1111_o;
  wire [13:0] n1113_o;
  wire [13:0] n1114_o;
  wire n1126_o;
  wire n1127_o;
  wire n1128_o;
  wire n1129_o;
  wire [2:0] n1130_o;
  wire n1132_o;
  wire n1134_o;
  wire n1136_o;
  wire n1138_o;
  wire n1140_o;
  wire n1142_o;
  wire n1144_o;
  wire n1146_o;
  wire [7:0] n1147_o;
  reg n1150_o;
  reg n1153_o;
  reg n1156_o;
  wire n1158_o;
  wire n1161_o;
  wire n1164_o;
  wire n1169_o;
  wire n1170_o;
  wire n1171_o;
  wire n1178_o;
  wire n1179_o;
  wire n1180_o;
  wire n1182_o;
  wire n1184_o;
  wire [31:0] n1192_o;
  wire n1194_o;
  wire n1195_o;
  wire [31:0] n1196_o;
  wire n1198_o;
  wire n1199_o;
  wire [31:0] n1200_o;
  wire n1202_o;
  wire n1203_o;
  wire n1204_o;
  wire n1205_o;
  wire n1206_o;
  wire n1207_o;
  wire n1208_o;
  wire [31:0] n1209_o;
  wire n1211_o;
  wire n1212_o;
  wire [31:0] n1213_o;
  wire n1215_o;
  wire n1216_o;
  wire n1217_o;
  wire [31:0] n1218_o;
  wire n1220_o;
  wire n1221_o;
  wire n1222_o;
  wire [31:0] n1223_o;
  wire n1225_o;
  wire n1226_o;
  wire n1227_o;
  wire n1230_o;
  wire n1231_o;
  wire n1233_o;
  wire n1239_o;
  wire n1241_o;
  wire n1242_o;
  wire n1243_o;
  wire n1244_o;
  wire n1245_o;
  wire n1246_o;
  wire n1247_o;
  wire n1248_o;
  wire n1249_o;
  wire [31:0] n1250_o;
  wire n1252_o;
  wire n1253_o;
  wire [31:0] n1254_o;
  wire n1256_o;
  wire n1257_o;
  wire n1258_o;
  wire n1260_o;
  wire n1262_o;
  wire [31:0] n1263_o;
  wire n1265_o;
  wire n1266_o;
  wire [31:0] n1267_o;
  wire n1269_o;
  wire n1270_o;
  wire [31:0] n1271_o;
  wire n1273_o;
  wire n1274_o;
  wire n1275_o;
  wire n1276_o;
  wire n1277_o;
  wire n1278_o;
  wire [31:0] n1279_o;
  wire n1281_o;
  wire [31:0] n1282_o;
  wire n1284_o;
  wire n1285_o;
  wire [31:0] n1286_o;
  wire n1288_o;
  wire n1289_o;
  wire n1292_o;
  wire n1294_o;
  wire n1295_o;
  wire n1303_o;
  wire n1305_o;
  wire n1306_o;
  wire n1307_o;
  wire n1308_o;
  wire n1309_o;
  wire n1310_o;
  wire n1311_o;
  wire [31:0] n1312_o;
  wire n1314_o;
  wire n1315_o;
  wire n1316_o;
  wire n1317_o;
  wire [1:0] n1318_o;
  wire n1319_o;
  wire [2:0] n1320_o;
  wire n1321_o;
  wire [3:0] n1322_o;
  wire n1323_o;
  wire [4:0] n1324_o;
  wire n1325_o;
  wire [5:0] n1326_o;
  wire n1327_o;
  wire [6:0] n1328_o;
  wire n1329_o;
  wire [7:0] n1330_o;
  wire n1332_o;
  wire [7:0] n1333_o;
  wire [7:0] n1335_o;
  wire n1336_o;
  wire [7:0] n1337_o;
  wire [127:0] n1339_o;
  wire n1340_o;
  wire n1342_o;
  wire n1343_o;
  wire n1344_o;
  wire n1345_o;
  wire n1346_o;
  wire n1347_o;
  wire n1348_o;
  wire n1349_o;
  wire n1350_o;
  wire [31:0] n1351_o;
  wire n1353_o;
  wire n1354_o;
  wire [31:0] n1355_o;
  wire n1357_o;
  wire n1358_o;
  wire n1359_o;
  wire [31:0] n1360_o;
  wire n1362_o;
  wire n1363_o;
  wire [31:0] n1364_o;
  wire n1366_o;
  wire n1367_o;
  wire n1368_o;
  wire n1369_o;
  wire n1370_o;
  wire n1371_o;
  wire [31:0] n1372_o;
  wire n1374_o;
  wire [31:0] n1375_o;
  wire [31:0] n1377_o;
  wire [7:0] n1378_o;
  wire [123:0] n1379_o;
  wire [127:0] n1381_o;
  wire [3:0] n1382_o;
  wire [3:0] n1384_o;
  wire n1386_o;
  wire [3:0] n1387_o;
  wire n1389_o;
  wire n1391_o;
  wire n1393_o;
  wire n1396_o;
  wire n1397_o;
  wire n1399_o;
  wire n1400_o;
  wire [7:0] n1401_o;
  wire [3:0] n1402_o;
  wire n1405_o;
  wire n1406_o;
  wire n1407_o;
  wire n1408_o;
  wire [127:0] n1409_o;
  wire n1411_o;
  wire n1412_o;
  wire n1413_o;
  wire n1414_o;
  wire [31:0] n1415_o;
  wire n1417_o;
  wire [31:0] n1418_o;
  wire [31:0] n1420_o;
  wire [31:0] n1422_o;
  wire [7:0] n1423_o;
  wire [120:0] n1424_o;
  wire [127:0] n1426_o;
  wire n1427_o;
  wire [5:0] n1428_o;
  wire [6:0] n1430_o;
  wire [5:0] n1431_o;
  wire n1433_o;
  wire n1435_o;
  wire n1437_o;
  wire [7:0] n1438_o;
  wire [6:0] n1439_o;
  wire n1442_o;
  wire n1443_o;
  wire n1444_o;
  wire n1445_o;
  wire [127:0] n1446_o;
  wire n1447_o;
  wire n1448_o;
  wire n1450_o;
  wire n1451_o;
  wire n1452_o;
  wire n1453_o;
  wire n1454_o;
  wire n1456_o;
  wire n1457_o;
  wire n1458_o;
  wire n1459_o;
  wire [31:0] n1460_o;
  wire [31:0] n1461_o;
  wire [31:0] n1463_o;
  wire [3:0] n1464_o;
  wire [3:0] n1466_o;
  localparam [29:0] n1468_o = 30'b101101100100100100100011011011;
  wire [31:0] n1470_o;
  wire [31:0] n1472_o;
  wire n1473_o;
  wire [31:0] n1474_o;
  wire [31:0] n1475_o;
  wire [31:0] n1477_o;
  wire [3:0] n1478_o;
  wire [3:0] n1480_o;
  localparam [29:0] n1482_o = 30'b101101100100100100100011011011;
  wire [31:0] n1484_o;
  wire [31:0] n1485_o;
  wire [7:0] n1486_o;
  wire [31:0] n1487_o;
  wire [31:0] n1489_o;
  wire [3:0] n1490_o;
  wire [3:0] n1492_o;
  localparam [29:0] n1494_o = 30'b101101100100100100100011011011;
  wire [122:0] n1496_o;
  wire [127:0] n1498_o;
  wire [31:0] n1499_o;
  wire [31:0] n1501_o;
  wire [3:0] n1502_o;
  wire [3:0] n1504_o;
  wire [4:0] n1506_o;
  wire n1510_o;
  wire [123:0] n1511_o;
  wire [127:0] n1513_o;
  wire [31:0] n1514_o;
  wire [31:0] n1516_o;
  wire [3:0] n1517_o;
  wire [3:0] n1519_o;
  wire [3:0] n1521_o;
  wire [4:0] n1523_o;
  wire n1526_o;
  wire [124:0] n1527_o;
  wire [127:0] n1529_o;
  wire [31:0] n1530_o;
  wire [31:0] n1532_o;
  wire [3:0] n1533_o;
  wire [3:0] n1535_o;
  wire [2:0] n1537_o;
  wire [4:0] n1539_o;
  wire [1:0] n1541_o;
  reg [49:0] n1542_o;
  reg [127:0] n1543_o;
  wire [7:0] n1544_o;
  wire [49:0] n1545_o;
  wire n1548_o;
  wire [127:0] n1549_o;
  wire n1550_o;
  wire n1551_o;
  wire n1553_o;
  wire n1554_o;
  wire n1557_o;
  wire n1558_o;
  wire n1559_o;
  wire n1560_o;
  wire n1561_o;
  wire [31:0] n1562_o;
  wire [31:0] n1563_o;
  wire [31:0] n1565_o;
  wire [3:0] n1566_o;
  wire [3:0] n1568_o;
  localparam [29:0] n1570_o = 30'b101101100100100100100011011011;
  wire [31:0] n1572_o;
  wire [31:0] n1574_o;
  wire n1575_o;
  wire [31:0] n1576_o;
  wire [31:0] n1577_o;
  wire [31:0] n1579_o;
  wire [3:0] n1580_o;
  wire [3:0] n1582_o;
  localparam [29:0] n1584_o = 30'b101101100100100100100011011011;
  wire [31:0] n1586_o;
  wire [31:0] n1587_o;
  wire [7:0] n1588_o;
  wire [31:0] n1589_o;
  wire [31:0] n1591_o;
  wire [3:0] n1592_o;
  wire [3:0] n1594_o;
  localparam [29:0] n1596_o = 30'b101101100100100100100011011011;
  wire [122:0] n1598_o;
  wire [127:0] n1600_o;
  wire [31:0] n1601_o;
  wire [31:0] n1603_o;
  wire [3:0] n1604_o;
  wire [3:0] n1606_o;
  wire [4:0] n1608_o;
  wire n1612_o;
  wire [123:0] n1613_o;
  wire [127:0] n1615_o;
  wire [31:0] n1616_o;
  wire [31:0] n1618_o;
  wire [3:0] n1619_o;
  wire [3:0] n1621_o;
  wire [3:0] n1623_o;
  wire [4:0] n1625_o;
  wire n1628_o;
  wire [124:0] n1629_o;
  wire [127:0] n1631_o;
  wire [31:0] n1632_o;
  wire [31:0] n1634_o;
  wire [3:0] n1635_o;
  wire [3:0] n1637_o;
  wire [2:0] n1639_o;
  wire [4:0] n1641_o;
  wire [1:0] n1643_o;
  reg [49:0] n1644_o;
  reg [127:0] n1645_o;
  wire [7:0] n1646_o;
  wire [49:0] n1647_o;
  wire n1650_o;
  wire [127:0] n1651_o;
  wire n1652_o;
  wire n1653_o;
  wire n1655_o;
  wire n1656_o;
  wire n1659_o;
  wire n1660_o;
  wire n1661_o;
  wire [4:0] n1662_o;
  wire [4:0] n1663_o;
  wire [4:0] n1664_o;
  wire [4:0] n1665_o;
  wire [4:0] n1666_o;
  wire [4:0] n1667_o;
  wire [4:0] n1668_o;
  wire [4:0] n1669_o;
  wire [4:0] n1670_o;
  wire [4:0] n1671_o;
  wire n1673_o;
  wire [4:0] n1674_o;
  reg [7:0] n1675_o;
  reg [3:0] n1676_o;
  reg [6:0] n1677_o;
  wire [4:0] n1678_o;
  reg [4:0] n1679_o;
  wire [4:0] n1680_o;
  reg [4:0] n1681_o;
  wire [4:0] n1682_o;
  reg [4:0] n1683_o;
  wire [4:0] n1684_o;
  reg [4:0] n1685_o;
  wire [4:0] n1686_o;
  reg [4:0] n1687_o;
  wire [4:0] n1688_o;
  reg [4:0] n1689_o;
  wire [4:0] n1690_o;
  reg [4:0] n1691_o;
  wire [4:0] n1692_o;
  reg [4:0] n1693_o;
  wire [4:0] n1694_o;
  reg [4:0] n1695_o;
  wire [4:0] n1696_o;
  reg [4:0] n1697_o;
  reg [3:0] n1698_o;
  reg [6:0] n1699_o;
  reg [49:0] n1700_o;
  reg n1702_o;
  reg n1704_o;
  reg n1706_o;
  reg n1707_o;
  reg n1709_o;
  reg n1711_o;
  reg [127:0] n1712_o;
  wire [6:0] n1719_o;
  wire [6:0] n1721_o;
  wire [31:0] n1724_o;
  wire [31:0] n1726_o;
  wire [7:0] n1727_o;
  wire [7:0] n1728_o;
  wire n1730_o;
  wire [127:0] n1731_o;
  wire [7:0] n1732_o;
  wire [3:0] n1733_o;
  wire [6:0] n1734_o;
  wire [49:0] n1735_o;
  wire [49:0] n1736_o;
  wire [3:0] n1737_o;
  wire [6:0] n1738_o;
  wire [49:0] n1739_o;
  wire n1741_o;
  wire n1742_o;
  wire n1743_o;
  wire n1744_o;
  wire n1745_o;
  wire n1746_o;
  wire n1747_o;
  wire [127:0] n1748_o;
  wire [7:0] n1749_o;
  wire [3:0] n1751_o;
  wire [6:0] n1753_o;
  wire [49:0] n1755_o;
  wire [3:0] n1756_o;
  wire [6:0] n1757_o;
  wire [49:0] n1759_o;
  wire n1761_o;
  wire n1763_o;
  wire n1764_o;
  wire n1765_o;
  wire n1766_o;
  wire n1767_o;
  wire n1768_o;
  wire [127:0] n1769_o;
  wire [2:0] n1805_o;
  reg [2:0] n1806_q;
  wire [3:0] n1807_o;
  reg [3:0] n1808_q;
  wire [4:0] n1809_o;
  reg [4:0] n1810_q;
  wire [7:0] n1811_o;
  reg [7:0] n1812_q;
  wire [8:0] n1813_o;
  reg [8:0] n1814_q;
  wire [3:0] n1815_o;
  reg [3:0] n1816_q;
  wire [6:0] n1817_o;
  reg [6:0] n1818_q;
  wire [49:0] n1819_o;
  reg [49:0] n1820_q;
  wire [3:0] n1821_o;
  reg [3:0] n1822_q;
  wire [6:0] n1823_o;
  reg [6:0] n1824_q;
  wire [49:0] n1825_o;
  reg [49:0] n1826_q;
  wire [142:0] n1827_o;
  reg [142:0] n1828_q;
  wire [129:0] n1829_o;
  reg [129:0] n1830_q;
  wire n1831_o;
  reg n1832_q;
  wire n1833_o;
  reg n1834_q;
  wire n1835_o;
  reg n1836_q;
  wire n1837_o;
  reg n1838_q;
  wire n1839_o;
  reg n1840_q;
  wire n1841_o;
  reg n1842_q;
  wire n1843_o;
  reg n1844_q;
  wire n1845_o;
  reg n1846_q;
  wire n1847_o;
  reg n1848_q;
  wire n1849_o;
  reg n1850_q;
  wire n1851_o;
  reg n1852_q;
  wire n1853_o;
  reg n1854_q;
  wire n1855_o;
  reg n1856_q;
  wire n1857_o;
  reg n1858_q;
  wire n1859_o;
  reg n1860_q;
  wire n1861_o;
  reg n1862_q;
  wire n1863_o;
  reg n1864_q;
  wire n1865_o;
  reg n1866_q;
  wire n1867_o;
  reg n1868_q;
  wire n1869_o;
  reg n1870_q;
  wire n1871_o;
  reg n1872_q;
  wire n1873_o;
  reg n1874_q;
  wire n1875_o;
  reg n1876_q;
  wire n1877_o;
  reg n1878_q;
  wire n1879_o;
  reg n1880_q;
  wire n1881_o;
  reg n1882_q;
  wire n1883_o;
  reg n1884_q;
  wire n1885_o;
  reg n1886_q;
  wire n1887_o;
  reg n1888_q;
  wire n1889_o;
  reg n1890_q;
  wire n1891_o;
  reg n1892_q;
  wire n1893_o;
  reg n1894_q;
  wire n1895_o;
  reg n1896_q;
  wire n1897_o;
  reg n1898_q;
  wire [1:0] n1899_o;
  reg [1:0] n1900_q;
  wire [3:0] n1901_o;
  wire [7:0] n1902_o;
  reg [7:0] n1903_q;
  wire [7:0] n1904_o;
  reg [7:0] n1905_q;
  wire [13:0] n1906_o;
  reg [13:0] n1907_q;
  wire [12:0] n1908_o;
  reg [12:0] n1909_q;
  wire [13:0] n1910_o;
  reg [13:0] n1911_q;
  wire [13:0] n1912_o;
  reg [13:0] n1913_q;
  wire [13:0] n1914_o;
  reg [13:0] n1915_q;
  wire [13:0] n1916_o;
  reg [13:0] n1917_q;
  wire [13:0] n1918_o;
  reg [13:0] n1919_q;
  wire [99:0] n1920_o;
  reg [99:0] n1921_q;
  wire [127:0] n1922_o;
  reg [127:0] n1923_q;
  wire [6:0] n1925_data; // mem_rd
  wire [6:0] n1927_data; // mem_rd
  wire [7:0] n1929_data; // mem_rd
  wire [8:0] n1931_o;
  wire [9:0] n1932_data; // mem_rd
  wire [8:0] n1934_o;
  wire [9:0] n1935_data; // mem_rd
  wire [1:0] n1936_o;
  wire [1:0] n1937_o;
  wire [1:0] n1938_o;
  wire [1:0] n1939_o;
  wire [1:0] n1940_o;
  wire [1:0] n1941_o;
  wire [1:0] n1942_o;
  wire [1:0] n1943_o;
  wire [1:0] n1944_o;
  reg [1:0] n1945_o;
  wire [1:0] n1946_o;
  reg [1:0] n1947_o;
  wire n1948_o;
  wire [1:0] n1949_o;
  wire [1:0] n1950_o;
  wire [1:0] n1951_o;
  wire [1:0] n1952_o;
  wire [1:0] n1953_o;
  wire [1:0] n1954_o;
  wire [1:0] n1955_o;
  wire [1:0] n1956_o;
  wire [1:0] n1957_o;
  wire [1:0] n1958_o;
  reg [1:0] n1959_o;
  wire [1:0] n1960_o;
  reg [1:0] n1961_o;
  wire n1962_o;
  wire [1:0] n1963_o;
  wire [9:0] n1964_o;
  wire [9:0] n1965_o;
  wire [9:0] n1966_o;
  wire [9:0] n1967_o;
  wire [9:0] n1968_o;
  wire [9:0] n1969_o;
  wire [9:0] n1970_o;
  wire [9:0] n1971_o;
  wire [9:0] n1972_o;
  wire [9:0] n1973_o;
  wire [1:0] n1974_o;
  reg [9:0] n1975_o;
  wire [1:0] n1976_o;
  reg [9:0] n1977_o;
  wire n1978_o;
  wire [9:0] n1979_o;
  wire n1980_o;
  wire [9:0] n1981_o;
  wire n1982_o;
  wire [9:0] n1983_o;
  wire [4:0] n1984_o;
  wire [4:0] n1985_o;
  wire [4:0] n1986_o;
  wire [4:0] n1987_o;
  wire [4:0] n1988_o;
  wire [4:0] n1989_o;
  wire [4:0] n1990_o;
  wire [4:0] n1991_o;
  wire [4:0] n1992_o;
  wire [4:0] n1993_o;
  wire [1:0] n1994_o;
  reg [4:0] n1995_o;
  wire [1:0] n1996_o;
  reg [4:0] n1997_o;
  wire n1998_o;
  wire [4:0] n1999_o;
  wire n2000_o;
  wire [4:0] n2001_o;
  wire n2002_o;
  wire [4:0] n2003_o;
  wire [9:0] n2004_o;
  wire [9:0] n2005_o;
  wire [9:0] n2006_o;
  wire [9:0] n2007_o;
  wire [9:0] n2008_o;
  wire [9:0] n2009_o;
  wire [9:0] n2010_o;
  wire [9:0] n2011_o;
  wire [9:0] n2012_o;
  wire [9:0] n2013_o;
  wire [1:0] n2014_o;
  reg [9:0] n2015_o;
  wire [1:0] n2016_o;
  reg [9:0] n2017_o;
  wire n2018_o;
  wire [9:0] n2019_o;
  wire n2020_o;
  wire [9:0] n2021_o;
  wire n2022_o;
  wire [9:0] n2023_o;
  wire [1:0] n2024_o;
  wire [1:0] n2025_o;
  wire [1:0] n2026_o;
  wire [1:0] n2027_o;
  wire [1:0] n2028_o;
  wire [1:0] n2029_o;
  wire [1:0] n2030_o;
  wire [1:0] n2031_o;
  wire [1:0] n2032_o;
  reg [1:0] n2033_o;
  wire [1:0] n2034_o;
  reg [1:0] n2035_o;
  wire n2036_o;
  wire [1:0] n2037_o;
  wire n2038_o;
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
  wire [9:0] n2064_o;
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
  wire [99:0] n2084_o;
  wire n2085_o;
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
  wire [9:0] n2111_o;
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
  wire [99:0] n2131_o;
  wire [9:0] n2132_o;
  wire [9:0] n2133_o;
  wire [9:0] n2134_o;
  wire [9:0] n2135_o;
  wire [9:0] n2136_o;
  wire [9:0] n2137_o;
  wire [9:0] n2138_o;
  wire [9:0] n2139_o;
  wire [9:0] n2140_o;
  wire [9:0] n2141_o;
  wire [1:0] n2142_o;
  reg [9:0] n2143_o;
  wire [1:0] n2144_o;
  reg [9:0] n2145_o;
  wire n2146_o;
  wire [9:0] n2147_o;
  wire n2148_o;
  wire [9:0] n2149_o;
  wire n2150_o;
  wire [9:0] n2151_o;
  wire [4:0] n2152_o;
  wire [4:0] n2153_o;
  wire [4:0] n2154_o;
  wire [4:0] n2155_o;
  wire [4:0] n2156_o;
  wire [4:0] n2157_o;
  wire [4:0] n2158_o;
  wire [4:0] n2159_o;
  wire [4:0] n2160_o;
  wire [4:0] n2161_o;
  wire [1:0] n2162_o;
  reg [4:0] n2163_o;
  wire [1:0] n2164_o;
  reg [4:0] n2165_o;
  wire n2166_o;
  wire [4:0] n2167_o;
  wire n2168_o;
  wire [4:0] n2169_o;
  wire n2170_o;
  wire [4:0] n2171_o;
  wire [9:0] n2172_o;
  wire [9:0] n2173_o;
  wire [9:0] n2174_o;
  wire [9:0] n2175_o;
  wire [9:0] n2176_o;
  wire [9:0] n2177_o;
  wire [9:0] n2178_o;
  wire [9:0] n2179_o;
  wire [9:0] n2180_o;
  wire [9:0] n2181_o;
  wire [1:0] n2182_o;
  reg [9:0] n2183_o;
  wire [1:0] n2184_o;
  reg [9:0] n2185_o;
  wire n2186_o;
  wire [9:0] n2187_o;
  wire n2188_o;
  wire [9:0] n2189_o;
  wire n2190_o;
  wire [9:0] n2191_o;
  wire [1:0] n2192_o;
  wire [1:0] n2193_o;
  wire [1:0] n2194_o;
  wire [1:0] n2195_o;
  wire [1:0] n2196_o;
  wire [1:0] n2197_o;
  wire [1:0] n2198_o;
  wire [1:0] n2199_o;
  wire [1:0] n2200_o;
  reg [1:0] n2201_o;
  wire [1:0] n2202_o;
  reg [1:0] n2203_o;
  wire n2204_o;
  wire [1:0] n2205_o;
  wire n2206_o;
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
  wire [9:0] n2232_o;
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
  wire [99:0] n2252_o;
  wire [2:0] n2253_o;
  wire [2:0] n2254_o;
  wire [2:0] n2255_o;
  wire [2:0] n2256_o;
  wire [2:0] n2257_o;
  wire [2:0] n2258_o;
  wire [2:0] n2259_o;
  wire [2:0] n2260_o;
  wire [2:0] n2261_o;
  wire [2:0] n2262_o;
  wire [1:0] n2263_o;
  reg [2:0] n2264_o;
  wire [1:0] n2265_o;
  reg [2:0] n2266_o;
  wire n2267_o;
  wire [2:0] n2268_o;
  wire n2269_o;
  wire [2:0] n2270_o;
  wire n2271_o;
  wire [2:0] n2272_o;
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
  wire [1:0] n2283_o;
  reg [2:0] n2284_o;
  wire [1:0] n2285_o;
  reg [2:0] n2286_o;
  wire n2287_o;
  wire [2:0] n2288_o;
  wire n2289_o;
  wire [2:0] n2290_o;
  wire n2291_o;
  wire [2:0] n2292_o;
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
  wire [1:0] n2303_o;
  reg [2:0] n2304_o;
  wire [1:0] n2305_o;
  reg [2:0] n2306_o;
  wire n2307_o;
  wire [2:0] n2308_o;
  wire n2309_o;
  wire [2:0] n2310_o;
  wire n2311_o;
  wire [2:0] n2312_o;
  wire n2313_o;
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
  wire [4:0] n2339_o;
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
  wire [49:0] n2359_o;
  wire n2360_o;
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
  wire [4:0] n2386_o;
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
  wire [49:0] n2406_o;
  wire n2407_o;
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
  wire [4:0] n2433_o;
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
  wire [49:0] n2453_o;
  wire [2:0] n2454_o;
  wire [2:0] n2455_o;
  wire [2:0] n2456_o;
  wire [2:0] n2457_o;
  wire [2:0] n2458_o;
  wire [2:0] n2459_o;
  wire [2:0] n2460_o;
  wire [2:0] n2461_o;
  wire [2:0] n2462_o;
  wire [2:0] n2463_o;
  wire [1:0] n2464_o;
  reg [2:0] n2465_o;
  wire [1:0] n2466_o;
  reg [2:0] n2467_o;
  wire n2468_o;
  wire [2:0] n2469_o;
  wire n2470_o;
  wire [2:0] n2471_o;
  wire n2472_o;
  wire [2:0] n2473_o;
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
  wire [1:0] n2484_o;
  reg [2:0] n2485_o;
  wire [1:0] n2486_o;
  reg [2:0] n2487_o;
  wire n2488_o;
  wire [2:0] n2489_o;
  wire n2490_o;
  wire [2:0] n2491_o;
  wire n2492_o;
  wire [2:0] n2493_o;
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
  wire [1:0] n2504_o;
  reg [2:0] n2505_o;
  wire [1:0] n2506_o;
  reg [2:0] n2507_o;
  wire n2508_o;
  wire [2:0] n2509_o;
  wire n2510_o;
  wire [2:0] n2511_o;
  wire n2512_o;
  wire [2:0] n2513_o;
  wire n2514_o;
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
  wire [4:0] n2540_o;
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
  wire [49:0] n2560_o;
  wire n2561_o;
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
  wire [4:0] n2587_o;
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
  wire [49:0] n2607_o;
  wire n2608_o;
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
  wire [4:0] n2634_o;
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
  wire [49:0] n2654_o;
  wire n2655_o;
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
  wire [7:0] n2910_o;
  wire [7:0] n2911_o;
  wire n2912_o;
  wire [6:0] n2913_o;
  wire n2914_o;
  wire [7:0] n2915_o;
  wire [7:0] n2916_o;
  wire n2917_o;
  wire [6:0] n2918_o;
  wire n2919_o;
  wire [7:0] n2920_o;
  wire [7:0] n2921_o;
  wire n2922_o;
  wire [6:0] n2923_o;
  wire n2924_o;
  wire [7:0] n2925_o;
  wire [7:0] n2926_o;
  wire n2927_o;
  wire [6:0] n2928_o;
  wire n2929_o;
  wire [7:0] n2930_o;
  wire [7:0] n2931_o;
  wire n2932_o;
  wire [6:0] n2933_o;
  wire n2934_o;
  wire [7:0] n2935_o;
  wire [7:0] n2936_o;
  wire n2937_o;
  wire [6:0] n2938_o;
  wire n2939_o;
  wire [7:0] n2940_o;
  wire [7:0] n2941_o;
  wire n2942_o;
  wire [6:0] n2943_o;
  wire n2944_o;
  wire [7:0] n2945_o;
  wire [7:0] n2946_o;
  wire n2947_o;
  wire [6:0] n2948_o;
  wire n2949_o;
  wire [7:0] n2950_o;
  wire [7:0] n2951_o;
  wire n2952_o;
  wire [6:0] n2953_o;
  wire n2954_o;
  wire [7:0] n2955_o;
  wire [7:0] n2956_o;
  wire n2957_o;
  wire [6:0] n2958_o;
  wire n2959_o;
  wire [7:0] n2960_o;
  wire [7:0] n2961_o;
  wire n2962_o;
  wire [6:0] n2963_o;
  wire n2964_o;
  wire [7:0] n2965_o;
  wire [7:0] n2966_o;
  wire n2967_o;
  wire [6:0] n2968_o;
  wire n2969_o;
  wire [7:0] n2970_o;
  wire [7:0] n2971_o;
  wire n2972_o;
  wire [6:0] n2973_o;
  wire n2974_o;
  wire [7:0] n2975_o;
  wire [7:0] n2976_o;
  wire n2977_o;
  wire [6:0] n2978_o;
  wire n2979_o;
  wire [7:0] n2980_o;
  wire [7:0] n2981_o;
  wire n2982_o;
  wire [6:0] n2983_o;
  wire n2984_o;
  wire [7:0] n2985_o;
  wire [7:0] n2986_o;
  wire n2987_o;
  wire [6:0] n2988_o;
  wire n2989_o;
  wire [7:0] n2990_o;
  wire [7:0] n2991_o;
  wire n2992_o;
  wire [6:0] n2993_o;
  wire n2994_o;
  wire [7:0] n2995_o;
  wire [7:0] n2996_o;
  wire n2997_o;
  wire [6:0] n2998_o;
  wire n2999_o;
  wire [7:0] n3000_o;
  wire [7:0] n3001_o;
  wire n3002_o;
  wire [6:0] n3003_o;
  wire n3004_o;
  wire [7:0] n3005_o;
  wire [7:0] n3006_o;
  wire n3007_o;
  wire [6:0] n3008_o;
  wire n3009_o;
  wire [7:0] n3010_o;
  wire [7:0] n3011_o;
  wire n3012_o;
  wire [6:0] n3013_o;
  wire n3014_o;
  wire [7:0] n3015_o;
  wire [7:0] n3016_o;
  wire n3017_o;
  wire [6:0] n3018_o;
  wire n3019_o;
  wire [7:0] n3020_o;
  wire [7:0] n3021_o;
  wire n3022_o;
  wire [6:0] n3023_o;
  wire n3024_o;
  wire [7:0] n3025_o;
  wire [7:0] n3026_o;
  wire n3027_o;
  wire [6:0] n3028_o;
  wire n3029_o;
  wire [7:0] n3030_o;
  wire [7:0] n3031_o;
  wire n3032_o;
  wire [6:0] n3033_o;
  wire n3034_o;
  wire [7:0] n3035_o;
  wire [7:0] n3036_o;
  wire n3037_o;
  wire [6:0] n3038_o;
  wire n3039_o;
  wire [7:0] n3040_o;
  wire [7:0] n3041_o;
  wire n3042_o;
  wire [6:0] n3043_o;
  wire n3044_o;
  wire [7:0] n3045_o;
  wire [7:0] n3046_o;
  wire n3047_o;
  wire [6:0] n3048_o;
  wire n3049_o;
  wire [7:0] n3050_o;
  wire [7:0] n3051_o;
  wire n3052_o;
  wire [6:0] n3053_o;
  wire n3054_o;
  wire [7:0] n3055_o;
  wire [7:0] n3056_o;
  wire n3057_o;
  wire [6:0] n3058_o;
  wire n3059_o;
  wire [7:0] n3060_o;
  wire [7:0] n3061_o;
  wire n3062_o;
  wire [6:0] n3063_o;
  wire n3064_o;
  wire [7:0] n3065_o;
  wire [7:0] n3066_o;
  wire n3067_o;
  wire [6:0] n3068_o;
  wire n3069_o;
  wire [7:0] n3070_o;
  wire [7:0] n3071_o;
  wire n3072_o;
  wire [6:0] n3073_o;
  wire n3074_o;
  wire [7:0] n3075_o;
  wire [7:0] n3076_o;
  wire n3077_o;
  wire [6:0] n3078_o;
  wire n3079_o;
  wire [7:0] n3080_o;
  wire [7:0] n3081_o;
  wire n3082_o;
  wire [6:0] n3083_o;
  wire n3084_o;
  wire [7:0] n3085_o;
  wire [7:0] n3086_o;
  wire n3087_o;
  wire [6:0] n3088_o;
  wire n3089_o;
  wire [7:0] n3090_o;
  wire [7:0] n3091_o;
  wire n3092_o;
  wire [6:0] n3093_o;
  wire n3094_o;
  wire [7:0] n3095_o;
  wire [7:0] n3096_o;
  wire n3097_o;
  wire [6:0] n3098_o;
  wire n3099_o;
  wire [7:0] n3100_o;
  wire [7:0] n3101_o;
  wire n3102_o;
  wire [6:0] n3103_o;
  wire n3104_o;
  wire [7:0] n3105_o;
  wire [7:0] n3106_o;
  wire n3107_o;
  wire [6:0] n3108_o;
  wire n3109_o;
  wire [7:0] n3110_o;
  wire [7:0] n3111_o;
  wire n3112_o;
  wire [6:0] n3113_o;
  wire n3114_o;
  wire [7:0] n3115_o;
  wire [7:0] n3116_o;
  wire n3117_o;
  wire [6:0] n3118_o;
  wire n3119_o;
  wire [7:0] n3120_o;
  wire [7:0] n3121_o;
  wire n3122_o;
  wire [6:0] n3123_o;
  wire n3124_o;
  wire [7:0] n3125_o;
  wire [7:0] n3126_o;
  wire n3127_o;
  wire [6:0] n3128_o;
  wire n3129_o;
  wire [7:0] n3130_o;
  wire [7:0] n3131_o;
  wire n3132_o;
  wire [6:0] n3133_o;
  wire n3134_o;
  wire [7:0] n3135_o;
  wire [7:0] n3136_o;
  wire n3137_o;
  wire [6:0] n3138_o;
  wire n3139_o;
  wire [7:0] n3140_o;
  wire [7:0] n3141_o;
  wire n3142_o;
  wire [6:0] n3143_o;
  wire n3144_o;
  wire [7:0] n3145_o;
  wire [7:0] n3146_o;
  wire n3147_o;
  wire [6:0] n3148_o;
  wire n3149_o;
  wire [7:0] n3150_o;
  wire [7:0] n3151_o;
  wire n3152_o;
  wire [6:0] n3153_o;
  wire n3154_o;
  wire [7:0] n3155_o;
  wire [7:0] n3156_o;
  wire n3157_o;
  wire [6:0] n3158_o;
  wire n3159_o;
  wire [7:0] n3160_o;
  wire [7:0] n3161_o;
  wire n3162_o;
  wire [6:0] n3163_o;
  wire n3164_o;
  wire [7:0] n3165_o;
  wire [7:0] n3166_o;
  wire n3167_o;
  wire [6:0] n3168_o;
  wire n3169_o;
  wire [7:0] n3170_o;
  wire [7:0] n3171_o;
  wire n3172_o;
  wire [6:0] n3173_o;
  wire n3174_o;
  wire [7:0] n3175_o;
  wire [7:0] n3176_o;
  wire n3177_o;
  wire [6:0] n3178_o;
  wire n3179_o;
  wire [7:0] n3180_o;
  wire [7:0] n3181_o;
  wire n3182_o;
  wire [6:0] n3183_o;
  wire n3184_o;
  wire [7:0] n3185_o;
  wire [7:0] n3186_o;
  wire n3187_o;
  wire [6:0] n3188_o;
  wire n3189_o;
  wire [7:0] n3190_o;
  wire [7:0] n3191_o;
  wire n3192_o;
  wire [6:0] n3193_o;
  wire n3194_o;
  wire [7:0] n3195_o;
  wire [7:0] n3196_o;
  wire n3197_o;
  wire [6:0] n3198_o;
  wire n3199_o;
  wire [7:0] n3200_o;
  wire [7:0] n3201_o;
  wire n3202_o;
  wire [6:0] n3203_o;
  wire n3204_o;
  wire [7:0] n3205_o;
  wire [7:0] n3206_o;
  wire n3207_o;
  wire [6:0] n3208_o;
  wire n3209_o;
  wire [7:0] n3210_o;
  wire [7:0] n3211_o;
  wire n3212_o;
  wire [6:0] n3213_o;
  wire n3214_o;
  wire [7:0] n3215_o;
  wire [7:0] n3216_o;
  wire n3217_o;
  wire [6:0] n3218_o;
  wire n3219_o;
  wire [7:0] n3220_o;
  wire [7:0] n3221_o;
  wire n3222_o;
  wire [6:0] n3223_o;
  wire n3224_o;
  wire [7:0] n3225_o;
  wire [7:0] n3226_o;
  wire n3227_o;
  wire [6:0] n3228_o;
  wire n3229_o;
  wire [7:0] n3230_o;
  wire [7:0] n3231_o;
  wire n3232_o;
  wire [6:0] n3233_o;
  wire n3234_o;
  wire [7:0] n3235_o;
  wire [7:0] n3236_o;
  wire n3237_o;
  wire [6:0] n3238_o;
  wire n3239_o;
  wire [7:0] n3240_o;
  wire [7:0] n3241_o;
  wire n3242_o;
  wire [6:0] n3243_o;
  wire n3244_o;
  wire [7:0] n3245_o;
  wire [7:0] n3246_o;
  wire n3247_o;
  wire [6:0] n3248_o;
  wire n3249_o;
  wire [7:0] n3250_o;
  wire [7:0] n3251_o;
  wire n3252_o;
  wire [6:0] n3253_o;
  wire n3254_o;
  wire [7:0] n3255_o;
  wire [7:0] n3256_o;
  wire n3257_o;
  wire [6:0] n3258_o;
  wire n3259_o;
  wire [7:0] n3260_o;
  wire [7:0] n3261_o;
  wire n3262_o;
  wire [6:0] n3263_o;
  wire n3264_o;
  wire [7:0] n3265_o;
  wire [7:0] n3266_o;
  wire n3267_o;
  wire [6:0] n3268_o;
  wire n3269_o;
  wire [7:0] n3270_o;
  wire [7:0] n3271_o;
  wire n3272_o;
  wire [6:0] n3273_o;
  wire n3274_o;
  wire [7:0] n3275_o;
  wire [7:0] n3276_o;
  wire n3277_o;
  wire [6:0] n3278_o;
  wire n3279_o;
  wire [7:0] n3280_o;
  wire [7:0] n3281_o;
  wire n3282_o;
  wire [6:0] n3283_o;
  wire n3284_o;
  wire [7:0] n3285_o;
  wire [7:0] n3286_o;
  wire n3287_o;
  wire [6:0] n3288_o;
  wire n3289_o;
  wire [7:0] n3290_o;
  wire [7:0] n3291_o;
  wire n3292_o;
  wire [6:0] n3293_o;
  wire n3294_o;
  wire [7:0] n3295_o;
  wire [7:0] n3296_o;
  wire n3297_o;
  wire [6:0] n3298_o;
  wire n3299_o;
  wire [7:0] n3300_o;
  wire [7:0] n3301_o;
  wire n3302_o;
  wire [6:0] n3303_o;
  wire n3304_o;
  wire [7:0] n3305_o;
  wire [7:0] n3306_o;
  wire n3307_o;
  wire [6:0] n3308_o;
  wire n3309_o;
  wire [7:0] n3310_o;
  wire [7:0] n3311_o;
  wire n3312_o;
  wire [6:0] n3313_o;
  wire n3314_o;
  wire [7:0] n3315_o;
  wire [7:0] n3316_o;
  wire n3317_o;
  wire [6:0] n3318_o;
  wire n3319_o;
  wire [7:0] n3320_o;
  wire [7:0] n3321_o;
  wire n3322_o;
  wire [6:0] n3323_o;
  wire n3324_o;
  wire [7:0] n3325_o;
  wire [7:0] n3326_o;
  wire n3327_o;
  wire [6:0] n3328_o;
  wire n3329_o;
  wire [7:0] n3330_o;
  wire [7:0] n3331_o;
  wire n3332_o;
  wire [6:0] n3333_o;
  wire n3334_o;
  wire [7:0] n3335_o;
  wire [7:0] n3336_o;
  wire n3337_o;
  wire [6:0] n3338_o;
  wire n3339_o;
  wire [7:0] n3340_o;
  wire [7:0] n3341_o;
  wire n3342_o;
  wire [6:0] n3343_o;
  wire n3344_o;
  wire [7:0] n3345_o;
  wire [7:0] n3346_o;
  wire n3347_o;
  wire [6:0] n3348_o;
  wire n3349_o;
  wire [7:0] n3350_o;
  wire [7:0] n3351_o;
  wire n3352_o;
  wire [6:0] n3353_o;
  wire n3354_o;
  wire [7:0] n3355_o;
  wire [7:0] n3356_o;
  wire n3357_o;
  wire [6:0] n3358_o;
  wire n3359_o;
  wire [7:0] n3360_o;
  wire [7:0] n3361_o;
  wire n3362_o;
  wire [6:0] n3363_o;
  wire n3364_o;
  wire [7:0] n3365_o;
  wire [7:0] n3366_o;
  wire n3367_o;
  wire [6:0] n3368_o;
  wire n3369_o;
  wire [7:0] n3370_o;
  wire [7:0] n3371_o;
  wire n3372_o;
  wire [6:0] n3373_o;
  wire n3374_o;
  wire [7:0] n3375_o;
  wire [7:0] n3376_o;
  wire n3377_o;
  wire [6:0] n3378_o;
  wire n3379_o;
  wire [7:0] n3380_o;
  wire [7:0] n3381_o;
  wire n3382_o;
  wire [6:0] n3383_o;
  wire n3384_o;
  wire [7:0] n3385_o;
  wire [7:0] n3386_o;
  wire n3387_o;
  wire [6:0] n3388_o;
  wire n3389_o;
  wire [7:0] n3390_o;
  wire [7:0] n3391_o;
  wire n3392_o;
  wire [6:0] n3393_o;
  wire n3394_o;
  wire [7:0] n3395_o;
  wire [7:0] n3396_o;
  wire n3397_o;
  wire [6:0] n3398_o;
  wire n3399_o;
  wire [7:0] n3400_o;
  wire [7:0] n3401_o;
  wire n3402_o;
  wire [6:0] n3403_o;
  wire n3404_o;
  wire [7:0] n3405_o;
  wire [7:0] n3406_o;
  wire n3407_o;
  wire [6:0] n3408_o;
  wire n3409_o;
  wire [7:0] n3410_o;
  wire [7:0] n3411_o;
  wire n3412_o;
  wire [6:0] n3413_o;
  wire n3414_o;
  wire [7:0] n3415_o;
  wire [7:0] n3416_o;
  wire n3417_o;
  wire [6:0] n3418_o;
  wire n3419_o;
  wire [7:0] n3420_o;
  wire [7:0] n3421_o;
  wire n3422_o;
  wire [6:0] n3423_o;
  wire n3424_o;
  wire [7:0] n3425_o;
  wire [7:0] n3426_o;
  wire n3427_o;
  wire [6:0] n3428_o;
  wire n3429_o;
  wire [7:0] n3430_o;
  wire [7:0] n3431_o;
  wire n3432_o;
  wire [6:0] n3433_o;
  wire n3434_o;
  wire [7:0] n3435_o;
  wire [7:0] n3436_o;
  wire n3437_o;
  wire [6:0] n3438_o;
  wire n3439_o;
  wire [7:0] n3440_o;
  wire [7:0] n3441_o;
  wire n3442_o;
  wire [6:0] n3443_o;
  wire n3444_o;
  wire [7:0] n3445_o;
  wire [7:0] n3446_o;
  wire n3447_o;
  wire [6:0] n3448_o;
  wire n3449_o;
  wire [7:0] n3450_o;
  wire [7:0] n3451_o;
  wire n3452_o;
  wire [6:0] n3453_o;
  wire n3454_o;
  wire [7:0] n3455_o;
  wire [7:0] n3456_o;
  wire n3457_o;
  wire [6:0] n3458_o;
  wire n3459_o;
  wire [7:0] n3460_o;
  wire [7:0] n3461_o;
  wire n3462_o;
  wire [6:0] n3463_o;
  wire n3464_o;
  wire [7:0] n3465_o;
  wire [7:0] n3466_o;
  wire n3467_o;
  wire [6:0] n3468_o;
  wire n3469_o;
  wire [7:0] n3470_o;
  wire [7:0] n3471_o;
  wire n3472_o;
  wire [6:0] n3473_o;
  wire n3474_o;
  wire [7:0] n3475_o;
  wire [7:0] n3476_o;
  wire n3477_o;
  wire [6:0] n3478_o;
  wire n3479_o;
  wire [7:0] n3480_o;
  wire [7:0] n3481_o;
  wire n3482_o;
  wire [6:0] n3483_o;
  wire n3484_o;
  wire [7:0] n3485_o;
  wire [7:0] n3486_o;
  wire n3487_o;
  wire [6:0] n3488_o;
  wire n3489_o;
  wire [7:0] n3490_o;
  wire [7:0] n3491_o;
  wire n3492_o;
  wire [6:0] n3493_o;
  wire n3494_o;
  wire [7:0] n3495_o;
  wire [7:0] n3496_o;
  wire n3497_o;
  wire [6:0] n3498_o;
  wire n3499_o;
  wire [7:0] n3500_o;
  wire [7:0] n3501_o;
  wire n3502_o;
  wire [6:0] n3503_o;
  wire n3504_o;
  wire [7:0] n3505_o;
  wire [7:0] n3506_o;
  wire n3507_o;
  wire [6:0] n3508_o;
  wire n3509_o;
  wire [7:0] n3510_o;
  wire [7:0] n3511_o;
  wire [127:0] n3512_o;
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
  /* /home/claude/exl100/rtl/TMS5220.vhd:146:16  */
  always @*
    m_ic = n1806_q; // (isignal)
  initial
    m_ic = 3'b000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:147:16  */
  always @*
    m_pc = n1808_q; // (isignal)
  initial
    m_pc = 4'b0000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:148:16  */
  always @*
    m_t = n1810_q; // (isignal)
  initial
    m_t = 5'b00001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:149:16  */
  always @*
    m_fifo_ptr = n1812_q; // (isignal)
  initial
    m_fifo_ptr = 8'b00000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:150:16  */
  always @*
    m_pitch_count = n1814_q; // (isignal)
  initial
    m_pitch_count = 9'b000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:153:16  */
  always @*
    m_new_frame_energy_idx = n1816_q; // (isignal)
  initial
    m_new_frame_energy_idx = 4'b0000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:154:16  */
  always @*
    m_new_frame_pitch_idx = n1818_q; // (isignal)
  initial
    m_new_frame_pitch_idx = 7'b0000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:155:16  */
  always @*
    m_new_frame_k_idx = n1820_q; // (isignal)
  initial
    m_new_frame_k_idx = 50'b00000000000000000000011110111101111001110011100111;
  /* /home/claude/exl100/rtl/TMS5220.vhd:157:16  */
  always @*
    tmp_new_frame_energy_idx = n1822_q; // (isignal)
  initial
    tmp_new_frame_energy_idx = 4'b0000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:158:16  */
  always @*
    tmp_new_frame_pitch_idx = n1824_q; // (isignal)
  initial
    tmp_new_frame_pitch_idx = 7'b0000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:159:16  */
  always @*
    tmp_new_frame_k_idx = n1826_q; // (isignal)
  initial
    tmp_new_frame_k_idx = 50'b00000000000000000000011110111101111001110011100111;
  /* /home/claude/exl100/rtl/TMS5220.vhd:161:16  */
  always @*
    m_u = n1828_q; // (isignal)
  initial
    m_u = 143'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:162:16  */
  always @*
    m_x = n1830_q; // (isignal)
  initial
    m_x = 130'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:165:17  */
  always @*
    m_cyca = n1832_q; // (isignal)
  initial
    m_cyca = 1'b1;
  /* /home/claude/exl100/rtl/TMS5220.vhd:166:17  */
  always @*
    m_rst = n214_o; // (isignal)
  initial
    m_rst = 1'b1;
  /* /home/claude/exl100/rtl/TMS5220.vhd:169:17  */
  always @*
    m_clk = I_OSC; // (isignal)
  initial
    m_clk = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:170:17  */
  always @*
    m_ddis = n1834_q; // (isignal)
  initial
    m_ddis = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:171:17  */
  always @*
    m_ena = I_ENA; // (isignal)
  initial
    m_ena = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:172:17  */
  always @*
    m_olde = n1836_q; // (isignal)
  initial
    m_olde = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:173:17  */
  always @*
    m_oldp = n1838_q; // (isignal)
  initial
    m_oldp = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:174:17  */
  always @*
    m_rdb_clr = n1840_q; // (isignal)
  initial
    m_rdb_clr = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:175:17  */
  always @*
    m_rdb_cmd = n1842_q; // (isignal)
  initial
    m_rdb_cmd = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:176:17  */
  always @*
    m_rdb_flag = n1844_q; // (isignal)
  initial
    m_rdb_flag = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:177:17  */
  always @*
    m_rst_cmd = n1846_q; // (isignal)
  initial
    m_rst_cmd = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:178:17  */
  always @*
    m_sxt_cmd = n1848_q; // (isignal)
  initial
    m_sxt_cmd = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:179:17  */
  always @*
    m_rsn = I_RSn; // (isignal)
  initial
    m_rsn = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:180:17  */
  always @*
    m_rsn_last = n1850_q; // (isignal)
  initial
    m_rsn_last = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:181:17  */
  always @*
    m_spen = n1852_q; // (isignal)
  initial
    m_spen = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:182:17  */
  always @*
    m_t11 = n1854_q; // (isignal)
  initial
    m_t11 = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:183:17  */
  always @*
    m_talk = n1856_q; // (isignal)
  initial
    m_talk = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:184:17  */
  always @*
    m_talk_last = n1858_q; // (isignal)
  initial
    m_talk_last = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:185:17  */
  always @*
    m_talkd = n1860_q; // (isignal)
  initial
    m_talkd = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:186:17  */
  always @*
    m_talkd_last = n1862_q; // (isignal)
  initial
    m_talkd_last = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:187:17  */
  always @*
    m_uf = n1864_q; // (isignal)
  initial
    m_uf = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:188:17  */
  always @*
    m_wsn = I_WSn; // (isignal)
  initial
    m_wsn = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:189:17  */
  always @*
    m_wsn_last = n1866_q; // (isignal)
  initial
    m_wsn_last = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:190:17  */
  always @*
    m_wr_pending = n1868_q; // (isignal)
  initial
    m_wr_pending = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:191:17  */
  always @*
    m_buffer_empty = n107_o; // (isignal)
  initial
    m_buffer_empty = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:192:17  */
  always @*
    m_buffer_empty_last = n1870_q; // (isignal)
  initial
    m_buffer_empty_last = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:193:17  */
  always @*
    m_buffer_low = n101_o; // (isignal)
  initial
    m_buffer_low = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:194:17  */
  always @*
    m_buffer_low_last = n1872_q; // (isignal)
  initial
    m_buffer_low_last = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:195:17  */
  always @*
    m_cycb = n1874_q; // (isignal)
  initial
    m_cycb = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:196:17  */
  always @*
    m_inhibit = n1876_q; // (isignal)
  initial
    m_inhibit = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:197:17  */
  always @*
    m_io_ready = n1878_q; // (isignal)
  initial
    m_io_ready = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:198:17  */
  always @*
    m_irq_pin = n1880_q; // (isignal)
  initial
    m_irq_pin = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:199:17  */
  always @*
    m_irq_pin_clr = n1882_q; // (isignal)
  initial
    m_irq_pin_clr = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:200:17  */
  always @*
    m_new_frame_voiced = n1884_q; // (isignal)
  initial
    m_new_frame_voiced = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:201:17  */
  always @*
    m_new_frame_unvoiced = n1886_q; // (isignal)
  initial
    m_new_frame_unvoiced = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:202:17  */
  always @*
    m_new_frame_repeat = n1888_q; // (isignal)
  initial
    m_new_frame_repeat = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:203:17  */
  always @*
    m_new_frame_zero = n1890_q; // (isignal)
  initial
    m_new_frame_zero = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:204:17  */
  always @*
    m_new_frame_stop = n1892_q; // (isignal)
  initial
    m_new_frame_stop = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:205:17  */
  always @*
    m_pitch_zero = n1894_q; // (isignal)
  initial
    m_pitch_zero = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:206:17  */
  always @*
    m_zpar = n1896_q; // (isignal)
  initial
    m_zpar = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:207:17  */
  always @*
    m_uv_zpar = n1898_q; // (isignal)
  initial
    m_uv_zpar = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:210:17  */
  always @*
    phictr = n1900_q; // (isignal)
  initial
    phictr = 2'b00;
  /* /home/claude/exl100/rtl/TMS5220.vhd:213:17  */
  always @*
    m_phi = n1901_o; // (isignal)
  initial
    m_phi = 4'b0000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:216:17  */
  always @*
    m_wr_reg = n1903_q; // (isignal)
  initial
    m_wr_reg = 8'b00000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:217:17  */
  always @*
    m_dbo = n1905_q; // (isignal)
  initial
    m_dbo = 8'b00000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:218:17  */
  always @*
    m_dbi = I_DBUS; // (isignal)
  initial
    m_dbi = 8'b00000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:221:17  */
  always @*
    m_speech = this_sample; // (isignal)
  initial
    m_speech = 14'b00000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:224:17  */
  always @*
    m_shift = n1907_q; // (isignal)
  initial
    m_shift = 14'b00000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:227:17  */
  always @*
    m_rng = n1909_q; // (isignal)
  initial
    m_rng = 13'b1111111111111;
  /* /home/claude/exl100/rtl/TMS5220.vhd:230:17  */
  always @*
    m_excitation_data = n1911_q; // (isignal)
  initial
    m_excitation_data = 14'b00000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:231:17  */
  always @*
    m_previous_energy = n1913_q; // (isignal)
  initial
    m_previous_energy = 14'b00000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:232:17  */
  always @*
    m_current_energy = n1915_q; // (isignal)
  initial
    m_current_energy = 14'b00000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:233:17  */
  always @*
    m_current_pitch = n1917_q; // (isignal)
  initial
    m_current_pitch = 14'b00000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:234:17  */
  always @*
    this_sample = n1919_q; // (isignal)
  initial
    this_sample = 14'b00000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:237:17  */
  always @*
    m_current_k = n1921_q; // (isignal)
  initial
    m_current_k = 100'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:240:17  */
  always @*
    m_fifo = n1923_q; // (isignal)
  initial
    m_fifo = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:252:41  */
  assign n83_o = ~m_ddis;
  /* /home/claude/exl100/rtl/TMS5220.vhd:252:37  */
  assign n84_o = m_io_ready | n83_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:252:21  */
  assign n85_o = ~n84_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:253:21  */
  assign n86_o = ~m_irq_pin;
  /* /home/claude/exl100/rtl/TMS5220.vhd:265:26  */
  assign n94_o = m_phi[1];
  /* /home/claude/exl100/rtl/TMS5220.vhd:267:28  */
  assign n95_o = m_shift[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:271:47  */
  assign n98_o = {24'b0, m_fifo_ptr};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:271:47  */
  assign n100_o = $signed(n98_o) > $signed(32'b00000000000000000000000001000000);
  /* /home/claude/exl100/rtl/TMS5220.vhd:271:31  */
  assign n101_o = n100_o ? 1'b1 : 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:272:47  */
  assign n104_o = {24'b0, m_fifo_ptr};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:272:47  */
  assign n106_o = n104_o == 32'b00000000000000000000000010000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:272:31  */
  assign n107_o = n106_o ? 1'b1 : 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:279:50  */
  assign n112_o = phictr + 2'b01;
  /* /home/claude/exl100/rtl/TMS5220.vhd:280:44  */
  assign n114_o = phictr == 2'b11;
  /* /home/claude/exl100/rtl/TMS5220.vhd:282:49  */
  assign n115_o = {27'b0, m_t};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:282:49  */
  assign n117_o = n115_o == 32'b00000000000000000000000000010100;
  /* /home/claude/exl100/rtl/TMS5220.vhd:285:60  */
  assign n118_o = {27'b0, m_t};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:285:60  */
  assign n120_o = n118_o + 32'b00000000000000000000000000000001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:285:56  */
  assign n121_o = n120_o[4:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:282:41  */
  assign n123_o = n117_o ? 5'b00001 : n121_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:289:49  */
  assign n124_o = {27'b0, m_t};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:289:49  */
  assign n126_o = n124_o == 32'b00000000000000000000000000010000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:289:65  */
  assign n127_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:289:65  */
  assign n129_o = n127_o != 32'b00000000000000000000000000001100;
  /* /home/claude/exl100/rtl/TMS5220.vhd:289:55  */
  assign n130_o = n129_o & n126_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:290:59  */
  assign n131_o = ~m_cyca;
  /* /home/claude/exl100/rtl/TMS5220.vhd:295:68  */
  assign n134_o = {27'b0, m_t};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:295:68  */
  assign n136_o = n134_o == 32'b00000000000000000000000000010000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:295:59  */
  assign n137_o = n136_o & m_cyca;
  /* /home/claude/exl100/rtl/TMS5220.vhd:295:84  */
  assign n138_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:295:84  */
  assign n140_o = n138_o == 32'b00000000000000000000000000001100;
  /* /home/claude/exl100/rtl/TMS5220.vhd:295:74  */
  assign n141_o = n140_o & n137_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:298:58  */
  assign n142_o = {29'b0, m_ic};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:298:58  */
  assign n144_o = n142_o == 32'b00000000000000000000000000000111;
  /* /home/claude/exl100/rtl/TMS5220.vhd:301:71  */
  assign n145_o = {29'b0, m_ic};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:301:71  */
  assign n147_o = n145_o + 32'b00000000000000000000000000000001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:301:65  */
  assign n148_o = n147_o[2:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:298:49  */
  assign n150_o = n144_o ? 3'b000 : n148_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:303:71  */
  assign n151_o = {27'b0, m_t};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:303:71  */
  assign n153_o = n151_o == 32'b00000000000000000000000000010000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:303:62  */
  assign n154_o = n153_o & m_cycb;
  /* /home/claude/exl100/rtl/TMS5220.vhd:304:62  */
  assign n155_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:304:62  */
  assign n157_o = n155_o + 32'b00000000000000000000000000000001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:304:57  */
  assign n158_o = n157_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:303:41  */
  assign n159_o = n154_o ? n158_o : m_pc;
  /* /home/claude/exl100/rtl/TMS5220.vhd:295:41  */
  assign n162_o = n141_o ? 4'b0000 : n159_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:280:33  */
  assign n163_o = n141_o & n114_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:280:33  */
  assign n166_o = n130_o & n114_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:280:33  */
  assign n167_o = n130_o & n114_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:278:25  */
  assign n168_o = n163_o & m_ena;
  /* /home/claude/exl100/rtl/TMS5220.vhd:278:25  */
  assign n169_o = n114_o & m_ena;
  /* /home/claude/exl100/rtl/TMS5220.vhd:278:25  */
  assign n170_o = n114_o & m_ena;
  /* /home/claude/exl100/rtl/TMS5220.vhd:278:25  */
  assign n171_o = n166_o & m_ena;
  /* /home/claude/exl100/rtl/TMS5220.vhd:278:25  */
  assign n172_o = n167_o & m_ena;
  /* /home/claude/exl100/rtl/TMS5220.vhd:312:32  */
  assign n181_o = phictr[1];
  /* /home/claude/exl100/rtl/TMS5220.vhd:313:32  */
  assign n182_o = phictr[1];
  /* /home/claude/exl100/rtl/TMS5220.vhd:313:22  */
  assign n183_o = ~n182_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:314:32  */
  assign n184_o = phictr[1];
  /* /home/claude/exl100/rtl/TMS5220.vhd:314:46  */
  assign n185_o = phictr[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:314:37  */
  assign n186_o = n184_o | n185_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:315:32  */
  assign n187_o = phictr[1];
  /* /home/claude/exl100/rtl/TMS5220.vhd:315:22  */
  assign n188_o = ~n187_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:315:46  */
  assign n189_o = phictr[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:315:37  */
  assign n190_o = n188_o | n189_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:328:26  */
  assign n194_o = m_phi[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:328:30  */
  assign n195_o = ~n194_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:330:33  */
  assign n196_o = {27'b0, m_t};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:330:33  */
  assign n198_o = n196_o == 32'b00000000000000000000000000001011;
  /* /home/claude/exl100/rtl/TMS5220.vhd:335:57  */
  assign n199_o = m_shift[13:1];
  /* /home/claude/exl100/rtl/TMS5220.vhd:335:48  */
  assign n201_o = {1'b0, n199_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:330:25  */
  assign n204_o = n198_o ? 1'b1 : 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:330:25  */
  assign n205_o = n198_o ? m_speech : n201_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:341:35  */
  assign n211_o = ~m_wsn;
  /* /home/claude/exl100/rtl/TMS5220.vhd:341:51  */
  assign n212_o = ~m_rsn;
  /* /home/claude/exl100/rtl/TMS5220.vhd:341:46  */
  assign n213_o = n211_o & n212_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:341:30  */
  assign n214_o = m_rst_cmd | n213_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:348:40  */
  assign n217_o = {24'b0, m_fifo_ptr};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:348:40  */
  assign n219_o = $signed(n217_o) < $signed(32'b00000000000000000000000000001000);
  /* /home/claude/exl100/rtl/TMS5220.vhd:348:25  */
  assign n222_o = n219_o ? 1'b0 : 1'b1;
  /* /home/claude/exl100/rtl/TMS5220.vhd:361:46  */
  assign n228_o = m_rdb_clr | m_rst;
  /* /home/claude/exl100/rtl/TMS5220.vhd:363:25  */
  assign n230_o = m_rdb_cmd ? 1'b1 : m_rdb_flag;
  /* /home/claude/exl100/rtl/TMS5220.vhd:361:25  */
  assign n232_o = n228_o ? 1'b0 : n230_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:378:79  */
  assign n238_o = ~m_talk;
  /* /home/claude/exl100/rtl/TMS5220.vhd:378:60  */
  assign n239_o = n238_o & m_talk_last;
  /* /home/claude/exl100/rtl/TMS5220.vhd:379:54  */
  assign n240_o = ~m_buffer_low_last;
  /* /home/claude/exl100/rtl/TMS5220.vhd:379:60  */
  assign n241_o = m_buffer_low & n240_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:378:86  */
  assign n242_o = n239_o | n241_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:380:54  */
  assign n243_o = ~m_buffer_empty_last;
  /* /home/claude/exl100/rtl/TMS5220.vhd:380:60  */
  assign n244_o = m_buffer_empty & n243_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:379:86  */
  assign n245_o = n242_o | n244_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:383:53  */
  assign n246_o = m_irq_pin_clr | m_rst;
  /* /home/claude/exl100/rtl/TMS5220.vhd:383:25  */
  assign n248_o = n246_o ? 1'b0 : m_irq_pin;
  /* /home/claude/exl100/rtl/TMS5220.vhd:377:25  */
  assign n250_o = n245_o ? 1'b1 : n248_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:400:39  */
  assign n263_o = phictr == 2'b11;
  /* /home/claude/exl100/rtl/TMS5220.vhd:400:47  */
  assign n264_o = m_talkd & n263_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:401:47  */
  assign n265_o = m_rng[11:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:401:69  */
  assign n266_o = m_rng[12];
  /* /home/claude/exl100/rtl/TMS5220.vhd:401:83  */
  assign n267_o = m_rng[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:401:74  */
  assign n268_o = n266_o ^ n267_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:401:96  */
  assign n269_o = m_rng[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:401:87  */
  assign n270_o = n268_o ^ n269_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:401:109  */
  assign n271_o = m_rng[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:401:100  */
  assign n272_o = n270_o ^ n271_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:401:61  */
  assign n273_o = {n265_o, n272_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:400:25  */
  assign n274_o = n264_o ? n273_o : m_rng;
  /* /home/claude/exl100/rtl/TMS5220.vhd:394:25  */
  assign n276_o = m_rst ? 13'b1111111111111 : n274_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:412:64  */
  assign n282_o = {29'b0, m_ic};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:412:64  */
  assign n284_o = n282_o == 32'b00000000000000000000000000000111;
  /* /home/claude/exl100/rtl/TMS5220.vhd:412:54  */
  assign n285_o = n284_o & m_cyca;
  /* /home/claude/exl100/rtl/TMS5220.vhd:412:79  */
  assign n286_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:412:79  */
  assign n288_o = n286_o == 32'b00000000000000000000000000001100;
  /* /home/claude/exl100/rtl/TMS5220.vhd:412:69  */
  assign n289_o = n288_o & n285_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:412:94  */
  assign n290_o = {27'b0, m_t};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:412:94  */
  assign n292_o = n290_o == 32'b00000000000000000000000000010100;
  /* /home/claude/exl100/rtl/TMS5220.vhd:412:85  */
  assign n293_o = n292_o & n289_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:412:110  */
  assign n294_o = m_phi[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:412:114  */
  assign n295_o = ~n294_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:412:100  */
  assign n296_o = n295_o & n293_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:412:121  */
  assign n297_o = m_inhibit & n296_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:414:64  */
  assign n298_o = {29'b0, m_ic};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:414:64  */
  assign n300_o = n298_o == 32'b00000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:414:54  */
  assign n301_o = n300_o & m_cycb;
  /* /home/claude/exl100/rtl/TMS5220.vhd:414:79  */
  assign n302_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:414:79  */
  assign n304_o = n302_o == 32'b00000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:414:69  */
  assign n305_o = n304_o & n301_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:414:94  */
  assign n306_o = {27'b0, m_t};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:414:94  */
  assign n308_o = n306_o == 32'b00000000000000000000000000010100;
  /* /home/claude/exl100/rtl/TMS5220.vhd:414:85  */
  assign n309_o = n308_o & n305_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:414:110  */
  assign n310_o = m_phi[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:414:114  */
  assign n311_o = ~n310_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:414:100  */
  assign n312_o = n311_o & n309_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:414:33  */
  assign n314_o = n312_o ? 1'b0 : m_pitch_zero;
  /* /home/claude/exl100/rtl/TMS5220.vhd:412:33  */
  assign n316_o = n297_o ? 1'b1 : n314_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:419:44  */
  assign n318_o = phictr == 2'b11;
  /* /home/claude/exl100/rtl/TMS5220.vhd:419:61  */
  assign n319_o = {27'b0, m_t};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:419:61  */
  assign n321_o = n319_o == 32'b00000000000000000000000000010000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:419:52  */
  assign n322_o = n321_o & n318_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:420:58  */
  assign n323_o = {23'b0, m_pitch_count};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:420:58  */
  assign n325_o = n323_o + 32'b00000000000000000000000000000001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:420:61  */
  assign n326_o = {{18{m_current_pitch[13]}}, m_current_pitch}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:420:61  */
  assign n327_o = $signed(n325_o) < $signed(n326_o);
  /* /home/claude/exl100/rtl/TMS5220.vhd:420:98  */
  assign n328_o = ~m_pitch_zero;
  /* /home/claude/exl100/rtl/TMS5220.vhd:420:80  */
  assign n329_o = n328_o & n327_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:421:80  */
  assign n330_o = {23'b0, m_pitch_count};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:421:80  */
  assign n332_o = n330_o + 32'b00000000000000000000000000000001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:421:66  */
  assign n333_o = n332_o[8:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:420:41  */
  assign n335_o = n329_o ? n333_o : 9'b000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:411:25  */
  assign n337_o = n322_o & m_talkd;
  /* /home/claude/exl100/rtl/TMS5220.vhd:410:17  */
  assign n339_o = n337_o & m_ena;
  /* /home/claude/exl100/rtl/TMS5220.vhd:410:17  */
  assign n340_o = m_talkd & m_ena;
  /* /home/claude/exl100/rtl/TMS5220.vhd:438:59  */
  assign n346_o = ~m_rsn;
  /* /home/claude/exl100/rtl/TMS5220.vhd:438:48  */
  assign n347_o = n346_o & m_rsn_last;
  /* /home/claude/exl100/rtl/TMS5220.vhd:438:66  */
  assign n348_o = m_wsn & n347_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:445:65  */
  assign n349_o = {m_spen, m_buffer_low};
  /* /home/claude/exl100/rtl/TMS5220.vhd:445:80  */
  assign n350_o = {n349_o, m_buffer_empty};
  /* /home/claude/exl100/rtl/TMS5220.vhd:445:97  */
  assign n352_o = {n350_o, 5'b00000};
  /* /home/claude/exl100/rtl/TMS5220.vhd:439:33  */
  assign n355_o = m_rdb_flag ? 1'b1 : 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:439:33  */
  assign n358_o = m_rdb_flag ? 1'b0 : 1'b1;
  /* /home/claude/exl100/rtl/TMS5220.vhd:439:33  */
  assign n360_o = m_rdb_flag ? 8'b00000000 : n352_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:438:25  */
  assign n363_o = n348_o ? n358_o : 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:434:17  */
  assign n366_o = n348_o & m_ena;
  /* /home/claude/exl100/rtl/TMS5220.vhd:434:17  */
  assign n369_o = n348_o & m_ena;
  /* /home/claude/exl100/rtl/TMS5220.vhd:457:33  */
  assign n377_o = {27'b0, m_t};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:457:33  */
  assign n379_o = n377_o == 32'b00000000000000000000000000010001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:457:49  */
  assign n380_o = m_phi[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:457:53  */
  assign n381_o = ~n380_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:457:39  */
  assign n382_o = n381_o & n379_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:459:50  */
  assign n383_o = m_rng[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:459:41  */
  assign n386_o = n383_o ? 14'b11111111000000 : 14'b00000001000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:465:59  */
  assign n387_o = {23'b0, m_pitch_count};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:465:59  */
  assign n389_o = $signed(n387_o) > $signed(32'b00000000000000000000000000110011);
  /* /home/claude/exl100/rtl/TMS5220.vhd:468:81  */
  assign n390_o = m_pitch_count[5:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:468:81  */
  assign n392_o = 6'b110011 - n390_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:468:70  */
  assign n396_o = {7'b0, n1925_data};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:465:41  */
  assign n398_o = n389_o ? 14'b00000000000000 : n396_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:458:33  */
  assign n399_o = m_oldp ? n386_o : n398_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:455:17  */
  assign n401_o = n382_o & m_ena;
  /* /home/claude/exl100/rtl/TMS5220.vhd:480:42  */
  assign n406_o = m_rst | m_uf;
  /* /home/claude/exl100/rtl/TMS5220.vhd:482:57  */
  assign n407_o = m_cyca & m_new_frame_stop;
  /* /home/claude/exl100/rtl/TMS5220.vhd:482:86  */
  assign n408_o = {29'b0, m_ic};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:482:86  */
  assign n410_o = n408_o == 32'b00000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:482:76  */
  assign n411_o = n410_o & n407_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:482:101  */
  assign n412_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:482:101  */
  assign n414_o = n412_o == 32'b00000000000000000000000000001100;
  /* /home/claude/exl100/rtl/TMS5220.vhd:482:91  */
  assign n415_o = n414_o & n411_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:482:116  */
  assign n416_o = {27'b0, m_t};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:482:116  */
  assign n418_o = n416_o == 32'b00000000000000000000000000010011;
  /* /home/claude/exl100/rtl/TMS5220.vhd:482:107  */
  assign n419_o = n418_o & n415_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:482:132  */
  assign n420_o = m_phi[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:482:136  */
  assign n421_o = ~n420_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:482:122  */
  assign n422_o = n421_o & n419_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:485:75  */
  assign n423_o = ~m_buffer_low;
  /* /home/claude/exl100/rtl/TMS5220.vhd:485:57  */
  assign n424_o = n423_o & m_buffer_low_last;
  /* /home/claude/exl100/rtl/TMS5220.vhd:485:94  */
  assign n425_o = ~m_spen;
  /* /home/claude/exl100/rtl/TMS5220.vhd:485:82  */
  assign n426_o = n425_o & n424_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:485:25  */
  assign n428_o = n426_o ? 1'b1 : m_spen;
  /* /home/claude/exl100/rtl/TMS5220.vhd:482:25  */
  assign n430_o = n422_o ? 1'b0 : n428_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:480:25  */
  assign n432_o = n406_o ? 1'b0 : n430_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:497:42  */
  assign n438_o = m_rst | m_sxt_cmd;
  /* /home/claude/exl100/rtl/TMS5220.vhd:497:89  */
  assign n439_o = m_ddis & m_wr_pending;
  /* /home/claude/exl100/rtl/TMS5220.vhd:497:120  */
  assign n440_o = ~m_spen;
  /* /home/claude/exl100/rtl/TMS5220.vhd:497:108  */
  assign n441_o = n440_o & n439_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:497:127  */
  assign n442_o = m_buffer_low_last & n441_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:497:175  */
  assign n443_o = ~m_buffer_low;
  /* /home/claude/exl100/rtl/TMS5220.vhd:497:157  */
  assign n444_o = n443_o & n442_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:497:63  */
  assign n445_o = n438_o | n444_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:500:47  */
  assign n446_o = m_cyca & m_talkd;
  /* /home/claude/exl100/rtl/TMS5220.vhd:500:76  */
  assign n447_o = {29'b0, m_ic};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:500:76  */
  assign n449_o = n447_o == 32'b00000000000000000000000000000111;
  /* /home/claude/exl100/rtl/TMS5220.vhd:500:66  */
  assign n450_o = n449_o & n446_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:500:91  */
  assign n451_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:500:91  */
  assign n453_o = n451_o == 32'b00000000000000000000000000001100;
  /* /home/claude/exl100/rtl/TMS5220.vhd:500:81  */
  assign n454_o = n453_o & n450_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:500:106  */
  assign n455_o = {27'b0, m_t};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:500:106  */
  assign n457_o = n455_o == 32'b00000000000000000000000000010100;
  /* /home/claude/exl100/rtl/TMS5220.vhd:500:97  */
  assign n458_o = n457_o & n454_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:500:122  */
  assign n459_o = m_phi[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:500:126  */
  assign n460_o = ~n459_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:500:112  */
  assign n461_o = n460_o & n458_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:501:60  */
  assign n462_o = {28'b0, m_new_frame_energy_idx};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:501:60  */
  assign n464_o = n462_o == 32'b00000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:501:33  */
  assign n467_o = n464_o ? 1'b1 : 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:507:59  */
  assign n468_o = {25'b0, m_new_frame_pitch_idx};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:507:59  */
  assign n470_o = n468_o == 32'b00000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:507:33  */
  assign n473_o = n470_o ? 1'b1 : 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:500:25  */
  assign n474_o = n461_o ? n467_o : m_olde;
  /* /home/claude/exl100/rtl/TMS5220.vhd:500:25  */
  assign n475_o = n461_o ? n473_o : m_oldp;
  /* /home/claude/exl100/rtl/TMS5220.vhd:497:25  */
  assign n477_o = n445_o ? 1'b1 : n474_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:497:25  */
  assign n479_o = n445_o ? 1'b1 : n475_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:525:56  */
  assign n487_o = {29'b0, m_ic};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:525:56  */
  assign n489_o = n487_o == 32'b00000000000000000000000000000111;
  /* /home/claude/exl100/rtl/TMS5220.vhd:525:46  */
  assign n490_o = n489_o & m_cyca;
  /* /home/claude/exl100/rtl/TMS5220.vhd:525:71  */
  assign n491_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:525:71  */
  assign n493_o = n491_o == 32'b00000000000000000000000000001100;
  /* /home/claude/exl100/rtl/TMS5220.vhd:525:61  */
  assign n494_o = n493_o & n490_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:525:86  */
  assign n495_o = {27'b0, m_t};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:525:86  */
  assign n497_o = n495_o == 32'b00000000000000000000000000010000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:525:77  */
  assign n498_o = n497_o & n494_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:525:102  */
  assign n499_o = m_phi[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:525:106  */
  assign n500_o = ~n499_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:525:92  */
  assign n501_o = n500_o & n498_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:528:44  */
  assign n502_o = ~m_talk;
  /* /home/claude/exl100/rtl/TMS5220.vhd:528:51  */
  assign n503_o = m_spen & n502_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:528:33  */
  assign n505_o = n503_o ? 1'b1 : m_talk;
  /* /home/claude/exl100/rtl/TMS5220.vhd:533:37  */
  assign n506_o = {29'b0, m_ic};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:533:37  */
  assign n508_o = n506_o == 32'b00000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:533:52  */
  assign n509_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:533:52  */
  assign n511_o = n509_o == 32'b00000000000000000000000000001100;
  /* /home/claude/exl100/rtl/TMS5220.vhd:533:42  */
  assign n512_o = n511_o & n508_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:533:70  */
  assign n513_o = ~m_spen;
  /* /home/claude/exl100/rtl/TMS5220.vhd:533:58  */
  assign n514_o = n513_o & n512_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:533:25  */
  assign n516_o = n514_o ? 1'b0 : m_talk;
  /* /home/claude/exl100/rtl/TMS5220.vhd:525:25  */
  assign n517_o = n501_o ? n505_o : n516_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:525:25  */
  assign n518_o = n501_o ? m_talk : m_talkd;
  /* /home/claude/exl100/rtl/TMS5220.vhd:522:25  */
  assign n520_o = m_rst ? 1'b0 : n517_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:522:25  */
  assign n522_o = m_rst ? 1'b0 : n518_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:547:55  */
  assign n530_o = {27'b0, m_t};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:547:55  */
  assign n532_o = n530_o == 32'b00000000000000000000000000010100;
  /* /home/claude/exl100/rtl/TMS5220.vhd:547:46  */
  assign n533_o = n532_o & m_cycb;
  /* /home/claude/exl100/rtl/TMS5220.vhd:547:71  */
  assign n534_o = m_phi[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:547:75  */
  assign n535_o = ~n534_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:547:61  */
  assign n536_o = n535_o & n533_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:547:82  */
  assign n537_o = m_talkd & n536_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:553:66  */
  assign n538_o = ~m_inhibit;
  /* /home/claude/exl100/rtl/TMS5220.vhd:553:82  */
  assign n539_o = {29'b0, m_ic};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:553:82  */
  assign n541_o = n539_o == 32'b00000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:553:73  */
  assign n542_o = n538_o | n541_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:554:94  */
  assign n543_o = {{18{m_current_energy[13]}}, m_current_energy}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:555:102  */
  assign n545_o = 4'b1111 - m_new_frame_energy_idx;
  /* /home/claude/exl100/rtl/TMS5220.vhd:555:126  */
  assign n549_o = {25'b0, n1927_data};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:555:126  */
  assign n550_o = {{18{m_current_energy[13]}}, m_current_energy}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:555:126  */
  assign n551_o = n549_o - n550_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:555:80  */
  assign n552_o = n551_o[11:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:555:163  */
  assign n554_o = 3'b111 - m_ic;
  /* /home/claude/exl100/rtl/TMS5220.vhd:555:150  */
  assign n558_o = {29'b0, n1949_o};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:555:68  */
  assign n559_o = $signed(n552_o) >> n558_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:555:57  */
  assign n560_o = {{20{n559_o[11]}}, n559_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:554:94  */
  assign n561_o = n543_o + n560_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:554:77  */
  assign n562_o = n561_o[13:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:553:49  */
  assign n563_o = n542_o ? n562_o : m_current_energy;
  /* /home/claude/exl100/rtl/TMS5220.vhd:551:49  */
  assign n565_o = m_zpar ? 14'b00000000000000 : n563_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:550:41  */
  assign n567_o = m_pc == 4'b0000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:560:66  */
  assign n568_o = ~m_inhibit;
  /* /home/claude/exl100/rtl/TMS5220.vhd:560:82  */
  assign n569_o = {29'b0, m_ic};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:560:82  */
  assign n571_o = n569_o == 32'b00000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:560:73  */
  assign n572_o = n568_o | n571_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:561:92  */
  assign n573_o = {{18{m_current_pitch[13]}}, m_current_pitch}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:562:101  */
  assign n574_o = m_new_frame_pitch_idx[5:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:562:101  */
  assign n576_o = 6'b111111 - n574_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:562:124  */
  assign n580_o = {24'b0, n1929_data};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:562:124  */
  assign n581_o = {{18{m_current_pitch[13]}}, m_current_pitch}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:562:124  */
  assign n582_o = n580_o - n581_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:562:80  */
  assign n583_o = n582_o[11:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:562:161  */
  assign n585_o = 3'b111 - m_ic;
  /* /home/claude/exl100/rtl/TMS5220.vhd:562:148  */
  assign n589_o = {29'b0, n1963_o};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:562:68  */
  assign n590_o = $signed(n583_o) >> n589_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:562:57  */
  assign n591_o = {{20{n590_o[11]}}, n590_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:561:92  */
  assign n592_o = n573_o + n591_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:561:76  */
  assign n593_o = n592_o[13:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:560:49  */
  assign n594_o = n572_o ? n593_o : m_current_pitch;
  /* /home/claude/exl100/rtl/TMS5220.vhd:558:49  */
  assign n596_o = m_zpar ? 14'b00000000000000 : n594_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:557:41  */
  assign n598_o = m_pc == 4'b0001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:565:63  */
  assign n599_o = ~m_inhibit;
  /* /home/claude/exl100/rtl/TMS5220.vhd:565:79  */
  assign n600_o = {29'b0, m_ic};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:565:79  */
  assign n602_o = n600_o == 32'b00000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:565:70  */
  assign n603_o = n599_o | n602_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:73  */
  assign n604_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:73  */
  assign n606_o = n604_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:73  */
  assign n607_o = n606_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:73  */
  assign n609_o = 4'b1001 - n607_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:96  */
  assign n611_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:96  */
  assign n613_o = n611_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:96  */
  assign n614_o = n613_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:96  */
  assign n616_o = 4'b1001 - n614_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:100  */
  assign n619_o = {{22{n1983_o[9]}}, n1983_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:130  */
  assign n620_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:130  */
  assign n622_o = n620_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:130  */
  assign n623_o = n622_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:130  */
  assign n625_o = 4'b1001 - n623_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:125  */
  assign n629_o = 5'b11111 - n2003_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:103  */
  assign n631_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:103  */
  assign n633_o = n631_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:103  */
  assign n634_o = n633_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:103  */
  assign n636_o = 4'b1001 - n634_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:136  */
  assign n641_o = {{22{n1932_data[9]}}, n1932_data}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:154  */
  assign n642_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:154  */
  assign n644_o = n642_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:154  */
  assign n645_o = n644_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:154  */
  assign n647_o = 4'b1001 - n645_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:136  */
  assign n650_o = {{22{n2023_o[9]}}, n2023_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:136  */
  assign n651_o = n641_o - n650_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:80  */
  assign n652_o = n651_o[11:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:178  */
  assign n654_o = 3'b111 - m_ic;
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:165  */
  assign n658_o = {29'b0, n2037_o};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:68  */
  assign n659_o = $signed(n652_o) >> n658_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:57  */
  assign n660_o = {{20{n659_o[11]}}, n659_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:100  */
  assign n661_o = n619_o + n660_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:80  */
  assign n662_o = n661_o[9:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:565:49  */
  assign n664_o = n603_o ? n2084_o : m_current_k;
  /* /home/claude/exl100/rtl/TMS5220.vhd:564:41  */
  assign n667_o = $unsigned(m_pc) >= $unsigned(4'b0010);
  /* /home/claude/exl100/rtl/TMS5220.vhd:564:41  */
  assign n668_o = $unsigned(m_pc) <= $unsigned(4'b0101);
  /* /home/claude/exl100/rtl/TMS5220.vhd:564:41  */
  assign n669_o = n667_o & n668_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:73  */
  assign n670_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:73  */
  assign n672_o = n670_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:73  */
  assign n673_o = n672_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:73  */
  assign n675_o = 4'b1001 - n673_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:573:71  */
  assign n679_o = ~m_inhibit;
  /* /home/claude/exl100/rtl/TMS5220.vhd:573:87  */
  assign n680_o = {29'b0, m_ic};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:573:87  */
  assign n682_o = n680_o == 32'b00000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:573:78  */
  assign n683_o = n679_o | n682_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:81  */
  assign n684_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:81  */
  assign n686_o = n684_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:81  */
  assign n687_o = n686_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:81  */
  assign n689_o = 4'b1001 - n687_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:104  */
  assign n691_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:104  */
  assign n693_o = n691_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:104  */
  assign n694_o = n693_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:104  */
  assign n696_o = 4'b1001 - n694_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:108  */
  assign n699_o = {{22{n2151_o[9]}}, n2151_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:138  */
  assign n700_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:138  */
  assign n702_o = n700_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:138  */
  assign n703_o = n702_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:138  */
  assign n705_o = 4'b1001 - n703_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:133  */
  assign n709_o = 5'b11111 - n2171_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:111  */
  assign n711_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:111  */
  assign n713_o = n711_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:111  */
  assign n714_o = n713_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:111  */
  assign n716_o = 4'b1001 - n714_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:144  */
  assign n721_o = {{22{n1935_data[9]}}, n1935_data}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:162  */
  assign n722_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:162  */
  assign n724_o = n722_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:162  */
  assign n725_o = n724_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:162  */
  assign n727_o = 4'b1001 - n725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:144  */
  assign n730_o = {{22{n2191_o[9]}}, n2191_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:144  */
  assign n731_o = n721_o - n730_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:88  */
  assign n732_o = n731_o[11:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:186  */
  assign n734_o = 3'b111 - m_ic;
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:173  */
  assign n738_o = {29'b0, n2205_o};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:76  */
  assign n739_o = $signed(n732_o) >> n738_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:65  */
  assign n740_o = {{20{n739_o[11]}}, n739_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:108  */
  assign n741_o = n699_o + n740_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:88  */
  assign n742_o = n741_o[9:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:573:57  */
  assign n744_o = n683_o ? n2252_o : m_current_k;
  /* /home/claude/exl100/rtl/TMS5220.vhd:570:49  */
  assign n745_o = m_uv_zpar ? n2131_o : n744_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:569:41  */
  assign n748_o = $unsigned(m_pc) >= $unsigned(4'b0110);
  /* /home/claude/exl100/rtl/TMS5220.vhd:569:41  */
  assign n749_o = $unsigned(m_pc) <= $unsigned(4'b1011);
  /* /home/claude/exl100/rtl/TMS5220.vhd:569:41  */
  assign n750_o = n748_o & n749_o;
  assign n751_o = {n750_o, n669_o, n598_o, n567_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:549:33  */
  always @*
    case (n751_o)
      4'b1000: n752_o = m_current_energy;
      4'b0100: n752_o = m_current_energy;
      4'b0010: n752_o = m_current_energy;
      4'b0001: n752_o = n565_o;
      default: n752_o = m_current_energy;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:549:33  */
  always @*
    case (n751_o)
      4'b1000: n753_o = m_current_pitch;
      4'b0100: n753_o = m_current_pitch;
      4'b0010: n753_o = n596_o;
      4'b0001: n753_o = m_current_pitch;
      default: n753_o = m_current_pitch;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:549:33  */
  always @*
    case (n751_o)
      4'b1000: n754_o = n745_o;
      4'b0100: n754_o = n664_o;
      4'b0010: n754_o = m_current_k;
      4'b0001: n754_o = m_current_k;
      default: n754_o = m_current_k;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:547:25  */
  assign n755_o = n537_o ? n752_o : m_current_energy;
  /* /home/claude/exl100/rtl/TMS5220.vhd:547:25  */
  assign n756_o = n537_o ? n753_o : m_current_pitch;
  /* /home/claude/exl100/rtl/TMS5220.vhd:547:25  */
  assign n757_o = n537_o ? n754_o : m_current_k;
  /* /home/claude/exl100/rtl/TMS5220.vhd:544:25  */
  assign n759_o = m_rst ? 14'b00000000000000 : n755_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:544:25  */
  assign n761_o = m_rst ? 14'b00000000000000 : n756_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:544:25  */
  assign n762_o = m_rst ? m_current_k : n757_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:594:58  */
  assign n772_o = m_phi[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:594:62  */
  assign n773_o = ~n772_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:594:48  */
  assign n774_o = n773_o & m_talkd;
  /* /home/claude/exl100/rtl/TMS5220.vhd:598:111  */
  assign n775_o = {{18{m_previous_energy[13]}}, m_previous_energy}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:598:111  */
  assign n776_o = {{18{m_excitation_data[13]}}, m_excitation_data}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:598:111  */
  assign n777_o = n775_o * n776_o; // smul
  /* /home/claude/exl100/rtl/TMS5220.vhd:598:83  */
  assign n778_o = n777_o[21:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:598:71  */
  assign n780_o = $signed(n778_o) >> 31'b0000000000000000000000000000011;
  /* /home/claude/exl100/rtl/TMS5220.vhd:598:60  */
  assign n782_o = n780_o[12:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:597:41  */
  assign n784_o = m_t == 5'b00001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:600:63  */
  assign n785_o = m_u[12:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:600:68  */
  assign n786_o = {{19{n785_o[12]}}, n785_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:600:114  */
  assign n787_o = m_current_k[9:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:600:119  */
  assign n788_o = {{22{n787_o[9]}}, n787_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:600:124  */
  assign n789_o = m_x[12:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:600:119  */
  assign n790_o = {{19{n789_o[12]}}, n789_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:600:119  */
  assign n791_o = n788_o * n790_o; // smul
  /* /home/claude/exl100/rtl/TMS5220.vhd:600:93  */
  assign n792_o = n791_o[21:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:600:81  */
  assign n794_o = $signed(n792_o) >> 31'b0000000000000000000000000001001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:600:70  */
  assign n795_o = {{10{n794_o[21]}}, n794_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:600:68  */
  assign n796_o = n786_o - n795_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:600:60  */
  assign n797_o = n796_o[12:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:599:41  */
  assign n799_o = m_t == 5'b00010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:603:63  */
  assign n800_o = m_u[25:13];
  /* /home/claude/exl100/rtl/TMS5220.vhd:603:68  */
  assign n801_o = {{19{n800_o[12]}}, n800_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:603:114  */
  assign n802_o = m_current_k[19:10];
  /* /home/claude/exl100/rtl/TMS5220.vhd:603:119  */
  assign n803_o = {{22{n802_o[9]}}, n802_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:603:124  */
  assign n804_o = m_x[25:13];
  /* /home/claude/exl100/rtl/TMS5220.vhd:603:119  */
  assign n805_o = {{19{n804_o[12]}}, n804_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:603:119  */
  assign n806_o = n803_o * n805_o; // smul
  /* /home/claude/exl100/rtl/TMS5220.vhd:603:93  */
  assign n807_o = n806_o[21:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:603:81  */
  assign n809_o = $signed(n807_o) >> 31'b0000000000000000000000000001001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:603:70  */
  assign n810_o = {{10{n809_o[21]}}, n809_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:603:68  */
  assign n811_o = n801_o - n810_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:603:60  */
  assign n812_o = n811_o[12:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:602:41  */
  assign n814_o = m_t == 5'b00011;
  /* /home/claude/exl100/rtl/TMS5220.vhd:605:63  */
  assign n815_o = m_x[25:13];
  /* /home/claude/exl100/rtl/TMS5220.vhd:605:68  */
  assign n816_o = {{19{n815_o[12]}}, n815_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:605:114  */
  assign n817_o = m_current_k[19:10];
  /* /home/claude/exl100/rtl/TMS5220.vhd:605:119  */
  assign n818_o = {{22{n817_o[9]}}, n817_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:605:124  */
  assign n819_o = m_u[38:26];
  /* /home/claude/exl100/rtl/TMS5220.vhd:605:119  */
  assign n820_o = {{19{n819_o[12]}}, n819_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:605:119  */
  assign n821_o = n818_o * n820_o; // smul
  /* /home/claude/exl100/rtl/TMS5220.vhd:605:93  */
  assign n822_o = n821_o[21:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:605:81  */
  assign n824_o = $signed(n822_o) >> 31'b0000000000000000000000000001001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:605:70  */
  assign n825_o = {{10{n824_o[21]}}, n824_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:605:68  */
  assign n826_o = n816_o + n825_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:605:60  */
  assign n827_o = n826_o[12:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:606:63  */
  assign n828_o = m_u[38:26];
  /* /home/claude/exl100/rtl/TMS5220.vhd:606:68  */
  assign n829_o = {{19{n828_o[12]}}, n828_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:606:114  */
  assign n830_o = m_current_k[29:20];
  /* /home/claude/exl100/rtl/TMS5220.vhd:606:119  */
  assign n831_o = {{22{n830_o[9]}}, n830_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:606:124  */
  assign n832_o = m_x[38:26];
  /* /home/claude/exl100/rtl/TMS5220.vhd:606:119  */
  assign n833_o = {{19{n832_o[12]}}, n832_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:606:119  */
  assign n834_o = n831_o * n833_o; // smul
  /* /home/claude/exl100/rtl/TMS5220.vhd:606:93  */
  assign n835_o = n834_o[21:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:606:81  */
  assign n837_o = $signed(n835_o) >> 31'b0000000000000000000000000001001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:606:70  */
  assign n838_o = {{10{n837_o[21]}}, n837_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:606:68  */
  assign n839_o = n829_o - n838_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:606:60  */
  assign n840_o = n839_o[12:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:604:41  */
  assign n842_o = m_t == 5'b00100;
  /* /home/claude/exl100/rtl/TMS5220.vhd:608:63  */
  assign n843_o = m_x[38:26];
  /* /home/claude/exl100/rtl/TMS5220.vhd:608:68  */
  assign n844_o = {{19{n843_o[12]}}, n843_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:608:114  */
  assign n845_o = m_current_k[29:20];
  /* /home/claude/exl100/rtl/TMS5220.vhd:608:119  */
  assign n846_o = {{22{n845_o[9]}}, n845_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:608:124  */
  assign n847_o = m_u[51:39];
  /* /home/claude/exl100/rtl/TMS5220.vhd:608:119  */
  assign n848_o = {{19{n847_o[12]}}, n847_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:608:119  */
  assign n849_o = n846_o * n848_o; // smul
  /* /home/claude/exl100/rtl/TMS5220.vhd:608:93  */
  assign n850_o = n849_o[21:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:608:81  */
  assign n852_o = $signed(n850_o) >> 31'b0000000000000000000000000001001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:608:70  */
  assign n853_o = {{10{n852_o[21]}}, n852_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:608:68  */
  assign n854_o = n844_o + n853_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:608:60  */
  assign n855_o = n854_o[12:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:609:63  */
  assign n856_o = m_u[51:39];
  /* /home/claude/exl100/rtl/TMS5220.vhd:609:68  */
  assign n857_o = {{19{n856_o[12]}}, n856_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:609:114  */
  assign n858_o = m_current_k[39:30];
  /* /home/claude/exl100/rtl/TMS5220.vhd:609:119  */
  assign n859_o = {{22{n858_o[9]}}, n858_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:609:124  */
  assign n860_o = m_x[51:39];
  /* /home/claude/exl100/rtl/TMS5220.vhd:609:119  */
  assign n861_o = {{19{n860_o[12]}}, n860_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:609:119  */
  assign n862_o = n859_o * n861_o; // smul
  /* /home/claude/exl100/rtl/TMS5220.vhd:609:93  */
  assign n863_o = n862_o[21:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:609:81  */
  assign n865_o = $signed(n863_o) >> 31'b0000000000000000000000000001001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:609:70  */
  assign n866_o = {{10{n865_o[21]}}, n865_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:609:68  */
  assign n867_o = n857_o - n866_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:609:60  */
  assign n868_o = n867_o[12:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:607:41  */
  assign n870_o = m_t == 5'b00101;
  /* /home/claude/exl100/rtl/TMS5220.vhd:611:63  */
  assign n871_o = m_x[51:39];
  /* /home/claude/exl100/rtl/TMS5220.vhd:611:68  */
  assign n872_o = {{19{n871_o[12]}}, n871_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:611:114  */
  assign n873_o = m_current_k[39:30];
  /* /home/claude/exl100/rtl/TMS5220.vhd:611:119  */
  assign n874_o = {{22{n873_o[9]}}, n873_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:611:124  */
  assign n875_o = m_u[64:52];
  /* /home/claude/exl100/rtl/TMS5220.vhd:611:119  */
  assign n876_o = {{19{n875_o[12]}}, n875_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:611:119  */
  assign n877_o = n874_o * n876_o; // smul
  /* /home/claude/exl100/rtl/TMS5220.vhd:611:93  */
  assign n878_o = n877_o[21:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:611:81  */
  assign n880_o = $signed(n878_o) >> 31'b0000000000000000000000000001001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:611:70  */
  assign n881_o = {{10{n880_o[21]}}, n880_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:611:68  */
  assign n882_o = n872_o + n881_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:611:60  */
  assign n883_o = n882_o[12:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:612:63  */
  assign n884_o = m_u[64:52];
  /* /home/claude/exl100/rtl/TMS5220.vhd:612:68  */
  assign n885_o = {{19{n884_o[12]}}, n884_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:612:114  */
  assign n886_o = m_current_k[49:40];
  /* /home/claude/exl100/rtl/TMS5220.vhd:612:119  */
  assign n887_o = {{22{n886_o[9]}}, n886_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:612:124  */
  assign n888_o = m_x[64:52];
  /* /home/claude/exl100/rtl/TMS5220.vhd:612:119  */
  assign n889_o = {{19{n888_o[12]}}, n888_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:612:119  */
  assign n890_o = n887_o * n889_o; // smul
  /* /home/claude/exl100/rtl/TMS5220.vhd:612:93  */
  assign n891_o = n890_o[21:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:612:81  */
  assign n893_o = $signed(n891_o) >> 31'b0000000000000000000000000001001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:612:70  */
  assign n894_o = {{10{n893_o[21]}}, n893_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:612:68  */
  assign n895_o = n885_o - n894_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:612:60  */
  assign n896_o = n895_o[12:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:610:41  */
  assign n898_o = m_t == 5'b00110;
  /* /home/claude/exl100/rtl/TMS5220.vhd:614:63  */
  assign n899_o = m_x[64:52];
  /* /home/claude/exl100/rtl/TMS5220.vhd:614:68  */
  assign n900_o = {{19{n899_o[12]}}, n899_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:614:114  */
  assign n901_o = m_current_k[49:40];
  /* /home/claude/exl100/rtl/TMS5220.vhd:614:119  */
  assign n902_o = {{22{n901_o[9]}}, n901_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:614:124  */
  assign n903_o = m_u[77:65];
  /* /home/claude/exl100/rtl/TMS5220.vhd:614:119  */
  assign n904_o = {{19{n903_o[12]}}, n903_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:614:119  */
  assign n905_o = n902_o * n904_o; // smul
  /* /home/claude/exl100/rtl/TMS5220.vhd:614:93  */
  assign n906_o = n905_o[21:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:614:81  */
  assign n908_o = $signed(n906_o) >> 31'b0000000000000000000000000001001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:614:70  */
  assign n909_o = {{10{n908_o[21]}}, n908_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:614:68  */
  assign n910_o = n900_o + n909_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:614:60  */
  assign n911_o = n910_o[12:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:615:63  */
  assign n912_o = m_u[77:65];
  /* /home/claude/exl100/rtl/TMS5220.vhd:615:68  */
  assign n913_o = {{19{n912_o[12]}}, n912_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:615:114  */
  assign n914_o = m_current_k[59:50];
  /* /home/claude/exl100/rtl/TMS5220.vhd:615:119  */
  assign n915_o = {{22{n914_o[9]}}, n914_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:615:124  */
  assign n916_o = m_x[77:65];
  /* /home/claude/exl100/rtl/TMS5220.vhd:615:119  */
  assign n917_o = {{19{n916_o[12]}}, n916_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:615:119  */
  assign n918_o = n915_o * n917_o; // smul
  /* /home/claude/exl100/rtl/TMS5220.vhd:615:93  */
  assign n919_o = n918_o[21:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:615:81  */
  assign n921_o = $signed(n919_o) >> 31'b0000000000000000000000000001001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:615:70  */
  assign n922_o = {{10{n921_o[21]}}, n921_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:615:68  */
  assign n923_o = n913_o - n922_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:615:60  */
  assign n924_o = n923_o[12:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:613:41  */
  assign n926_o = m_t == 5'b00111;
  /* /home/claude/exl100/rtl/TMS5220.vhd:617:63  */
  assign n927_o = m_x[77:65];
  /* /home/claude/exl100/rtl/TMS5220.vhd:617:68  */
  assign n928_o = {{19{n927_o[12]}}, n927_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:617:114  */
  assign n929_o = m_current_k[59:50];
  /* /home/claude/exl100/rtl/TMS5220.vhd:617:119  */
  assign n930_o = {{22{n929_o[9]}}, n929_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:617:124  */
  assign n931_o = m_u[90:78];
  /* /home/claude/exl100/rtl/TMS5220.vhd:617:119  */
  assign n932_o = {{19{n931_o[12]}}, n931_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:617:119  */
  assign n933_o = n930_o * n932_o; // smul
  /* /home/claude/exl100/rtl/TMS5220.vhd:617:93  */
  assign n934_o = n933_o[21:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:617:81  */
  assign n936_o = $signed(n934_o) >> 31'b0000000000000000000000000001001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:617:70  */
  assign n937_o = {{10{n936_o[21]}}, n936_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:617:68  */
  assign n938_o = n928_o + n937_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:617:60  */
  assign n939_o = n938_o[12:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:618:63  */
  assign n940_o = m_u[90:78];
  /* /home/claude/exl100/rtl/TMS5220.vhd:618:68  */
  assign n941_o = {{19{n940_o[12]}}, n940_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:618:114  */
  assign n942_o = m_current_k[69:60];
  /* /home/claude/exl100/rtl/TMS5220.vhd:618:119  */
  assign n943_o = {{22{n942_o[9]}}, n942_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:618:124  */
  assign n944_o = m_x[90:78];
  /* /home/claude/exl100/rtl/TMS5220.vhd:618:119  */
  assign n945_o = {{19{n944_o[12]}}, n944_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:618:119  */
  assign n946_o = n943_o * n945_o; // smul
  /* /home/claude/exl100/rtl/TMS5220.vhd:618:93  */
  assign n947_o = n946_o[21:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:618:81  */
  assign n949_o = $signed(n947_o) >> 31'b0000000000000000000000000001001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:618:70  */
  assign n950_o = {{10{n949_o[21]}}, n949_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:618:68  */
  assign n951_o = n941_o - n950_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:618:60  */
  assign n952_o = n951_o[12:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:616:41  */
  assign n954_o = m_t == 5'b01000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:620:63  */
  assign n955_o = m_x[90:78];
  /* /home/claude/exl100/rtl/TMS5220.vhd:620:68  */
  assign n956_o = {{19{n955_o[12]}}, n955_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:620:114  */
  assign n957_o = m_current_k[69:60];
  /* /home/claude/exl100/rtl/TMS5220.vhd:620:119  */
  assign n958_o = {{22{n957_o[9]}}, n957_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:620:124  */
  assign n959_o = m_u[103:91];
  /* /home/claude/exl100/rtl/TMS5220.vhd:620:119  */
  assign n960_o = {{19{n959_o[12]}}, n959_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:620:119  */
  assign n961_o = n958_o * n960_o; // smul
  /* /home/claude/exl100/rtl/TMS5220.vhd:620:93  */
  assign n962_o = n961_o[21:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:620:81  */
  assign n964_o = $signed(n962_o) >> 31'b0000000000000000000000000001001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:620:70  */
  assign n965_o = {{10{n964_o[21]}}, n964_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:620:68  */
  assign n966_o = n956_o + n965_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:620:60  */
  assign n967_o = n966_o[12:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:621:63  */
  assign n968_o = m_u[103:91];
  /* /home/claude/exl100/rtl/TMS5220.vhd:621:68  */
  assign n969_o = {{19{n968_o[12]}}, n968_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:621:114  */
  assign n970_o = m_current_k[79:70];
  /* /home/claude/exl100/rtl/TMS5220.vhd:621:119  */
  assign n971_o = {{22{n970_o[9]}}, n970_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:621:124  */
  assign n972_o = m_x[103:91];
  /* /home/claude/exl100/rtl/TMS5220.vhd:621:119  */
  assign n973_o = {{19{n972_o[12]}}, n972_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:621:119  */
  assign n974_o = n971_o * n973_o; // smul
  /* /home/claude/exl100/rtl/TMS5220.vhd:621:93  */
  assign n975_o = n974_o[21:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:621:81  */
  assign n977_o = $signed(n975_o) >> 31'b0000000000000000000000000001001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:621:70  */
  assign n978_o = {{10{n977_o[21]}}, n977_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:621:68  */
  assign n979_o = n969_o - n978_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:621:60  */
  assign n980_o = n979_o[12:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:619:41  */
  assign n982_o = m_t == 5'b01001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:623:63  */
  assign n983_o = m_x[103:91];
  /* /home/claude/exl100/rtl/TMS5220.vhd:623:68  */
  assign n984_o = {{19{n983_o[12]}}, n983_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:623:114  */
  assign n985_o = m_current_k[79:70];
  /* /home/claude/exl100/rtl/TMS5220.vhd:623:119  */
  assign n986_o = {{22{n985_o[9]}}, n985_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:623:124  */
  assign n987_o = m_u[116:104];
  /* /home/claude/exl100/rtl/TMS5220.vhd:623:119  */
  assign n988_o = {{19{n987_o[12]}}, n987_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:623:119  */
  assign n989_o = n986_o * n988_o; // smul
  /* /home/claude/exl100/rtl/TMS5220.vhd:623:93  */
  assign n990_o = n989_o[21:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:623:81  */
  assign n992_o = $signed(n990_o) >> 31'b0000000000000000000000000001001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:623:70  */
  assign n993_o = {{10{n992_o[21]}}, n992_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:623:68  */
  assign n994_o = n984_o + n993_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:623:60  */
  assign n995_o = n994_o[12:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:624:63  */
  assign n996_o = m_u[116:104];
  /* /home/claude/exl100/rtl/TMS5220.vhd:624:68  */
  assign n997_o = {{19{n996_o[12]}}, n996_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:624:114  */
  assign n998_o = m_current_k[89:80];
  /* /home/claude/exl100/rtl/TMS5220.vhd:624:119  */
  assign n999_o = {{22{n998_o[9]}}, n998_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:624:124  */
  assign n1000_o = m_x[116:104];
  /* /home/claude/exl100/rtl/TMS5220.vhd:624:119  */
  assign n1001_o = {{19{n1000_o[12]}}, n1000_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:624:119  */
  assign n1002_o = n999_o * n1001_o; // smul
  /* /home/claude/exl100/rtl/TMS5220.vhd:624:93  */
  assign n1003_o = n1002_o[21:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:624:81  */
  assign n1005_o = $signed(n1003_o) >> 31'b0000000000000000000000000001001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:624:70  */
  assign n1006_o = {{10{n1005_o[21]}}, n1005_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:624:68  */
  assign n1007_o = n997_o - n1006_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:624:60  */
  assign n1008_o = n1007_o[12:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:622:41  */
  assign n1010_o = m_t == 5'b01010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:626:63  */
  assign n1011_o = m_x[116:104];
  /* /home/claude/exl100/rtl/TMS5220.vhd:626:68  */
  assign n1012_o = {{19{n1011_o[12]}}, n1011_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:626:114  */
  assign n1013_o = m_current_k[89:80];
  /* /home/claude/exl100/rtl/TMS5220.vhd:626:119  */
  assign n1014_o = {{22{n1013_o[9]}}, n1013_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:626:124  */
  assign n1015_o = m_u[129:117];
  /* /home/claude/exl100/rtl/TMS5220.vhd:626:119  */
  assign n1016_o = {{19{n1015_o[12]}}, n1015_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:626:119  */
  assign n1017_o = n1014_o * n1016_o; // smul
  /* /home/claude/exl100/rtl/TMS5220.vhd:626:93  */
  assign n1018_o = n1017_o[21:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:626:81  */
  assign n1020_o = $signed(n1018_o) >> 31'b0000000000000000000000000001001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:626:70  */
  assign n1021_o = {{10{n1020_o[21]}}, n1020_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:626:68  */
  assign n1022_o = n1012_o + n1021_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:626:60  */
  assign n1023_o = n1022_o[12:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:627:63  */
  assign n1024_o = m_u[129:117];
  /* /home/claude/exl100/rtl/TMS5220.vhd:627:68  */
  assign n1025_o = {{19{n1024_o[12]}}, n1024_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:627:114  */
  assign n1026_o = m_current_k[99:90];
  /* /home/claude/exl100/rtl/TMS5220.vhd:627:119  */
  assign n1027_o = {{22{n1026_o[9]}}, n1026_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:627:124  */
  assign n1028_o = m_x[129:117];
  /* /home/claude/exl100/rtl/TMS5220.vhd:627:119  */
  assign n1029_o = {{19{n1028_o[12]}}, n1028_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:627:119  */
  assign n1030_o = n1027_o * n1029_o; // smul
  /* /home/claude/exl100/rtl/TMS5220.vhd:627:93  */
  assign n1031_o = n1030_o[21:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:627:81  */
  assign n1033_o = $signed(n1031_o) >> 31'b0000000000000000000000000001001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:627:70  */
  assign n1034_o = {{10{n1033_o[21]}}, n1033_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:627:68  */
  assign n1035_o = n1025_o - n1034_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:627:60  */
  assign n1036_o = n1035_o[12:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:625:41  */
  assign n1038_o = m_t == 5'b01011;
  /* /home/claude/exl100/rtl/TMS5220.vhd:629:63  */
  assign n1039_o = m_x[129:117];
  /* /home/claude/exl100/rtl/TMS5220.vhd:629:68  */
  assign n1040_o = {{19{n1039_o[12]}}, n1039_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:629:114  */
  assign n1041_o = m_current_k[99:90];
  /* /home/claude/exl100/rtl/TMS5220.vhd:629:119  */
  assign n1042_o = {{22{n1041_o[9]}}, n1041_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:629:124  */
  assign n1043_o = m_u[142:130];
  /* /home/claude/exl100/rtl/TMS5220.vhd:629:119  */
  assign n1044_o = {{19{n1043_o[12]}}, n1043_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:629:119  */
  assign n1045_o = n1042_o * n1044_o; // smul
  /* /home/claude/exl100/rtl/TMS5220.vhd:629:93  */
  assign n1046_o = n1045_o[21:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:629:81  */
  assign n1048_o = $signed(n1046_o) >> 31'b0000000000000000000000000001001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:629:70  */
  assign n1049_o = {{10{n1048_o[21]}}, n1048_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:629:68  */
  assign n1050_o = n1040_o + n1049_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:629:60  */
  assign n1051_o = n1050_o[12:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:630:63  */
  assign n1052_o = m_u[142:130];
  /* /home/claude/exl100/rtl/TMS5220.vhd:631:67  */
  assign n1053_o = m_u[142:130];
  /* /home/claude/exl100/rtl/TMS5220.vhd:631:64  */
  assign n1054_o = {{1{n1053_o[12]}}, n1053_o}; // sext
  /* /home/claude/exl100/rtl/TMS5220.vhd:628:41  */
  assign n1056_o = m_t == 5'b01100;
  assign n1057_o = {n1056_o, n1038_o, n1010_o, n982_o, n954_o, n926_o, n898_o, n870_o, n842_o, n814_o, n799_o, n784_o};
  assign n1058_o = m_u[12:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1059_o = n1058_o;
      12'b010000000000: n1059_o = n1058_o;
      12'b001000000000: n1059_o = n1058_o;
      12'b000100000000: n1059_o = n1058_o;
      12'b000010000000: n1059_o = n1058_o;
      12'b000001000000: n1059_o = n1058_o;
      12'b000000100000: n1059_o = n1058_o;
      12'b000000010000: n1059_o = n1058_o;
      12'b000000001000: n1059_o = n1058_o;
      12'b000000000100: n1059_o = n1058_o;
      12'b000000000010: n1059_o = n1058_o;
      12'b000000000001: n1059_o = n782_o;
      default: n1059_o = n1058_o;
    endcase
  assign n1060_o = m_u[25:13];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1061_o = n1060_o;
      12'b010000000000: n1061_o = n1060_o;
      12'b001000000000: n1061_o = n1060_o;
      12'b000100000000: n1061_o = n1060_o;
      12'b000010000000: n1061_o = n1060_o;
      12'b000001000000: n1061_o = n1060_o;
      12'b000000100000: n1061_o = n1060_o;
      12'b000000010000: n1061_o = n1060_o;
      12'b000000001000: n1061_o = n1060_o;
      12'b000000000100: n1061_o = n1060_o;
      12'b000000000010: n1061_o = n797_o;
      12'b000000000001: n1061_o = n1060_o;
      default: n1061_o = n1060_o;
    endcase
  assign n1062_o = m_u[38:26];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1063_o = n1062_o;
      12'b010000000000: n1063_o = n1062_o;
      12'b001000000000: n1063_o = n1062_o;
      12'b000100000000: n1063_o = n1062_o;
      12'b000010000000: n1063_o = n1062_o;
      12'b000001000000: n1063_o = n1062_o;
      12'b000000100000: n1063_o = n1062_o;
      12'b000000010000: n1063_o = n1062_o;
      12'b000000001000: n1063_o = n1062_o;
      12'b000000000100: n1063_o = n812_o;
      12'b000000000010: n1063_o = n1062_o;
      12'b000000000001: n1063_o = n1062_o;
      default: n1063_o = n1062_o;
    endcase
  assign n1064_o = m_u[51:39];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1065_o = n1064_o;
      12'b010000000000: n1065_o = n1064_o;
      12'b001000000000: n1065_o = n1064_o;
      12'b000100000000: n1065_o = n1064_o;
      12'b000010000000: n1065_o = n1064_o;
      12'b000001000000: n1065_o = n1064_o;
      12'b000000100000: n1065_o = n1064_o;
      12'b000000010000: n1065_o = n1064_o;
      12'b000000001000: n1065_o = n840_o;
      12'b000000000100: n1065_o = n1064_o;
      12'b000000000010: n1065_o = n1064_o;
      12'b000000000001: n1065_o = n1064_o;
      default: n1065_o = n1064_o;
    endcase
  assign n1066_o = m_u[64:52];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1067_o = n1066_o;
      12'b010000000000: n1067_o = n1066_o;
      12'b001000000000: n1067_o = n1066_o;
      12'b000100000000: n1067_o = n1066_o;
      12'b000010000000: n1067_o = n1066_o;
      12'b000001000000: n1067_o = n1066_o;
      12'b000000100000: n1067_o = n1066_o;
      12'b000000010000: n1067_o = n868_o;
      12'b000000001000: n1067_o = n1066_o;
      12'b000000000100: n1067_o = n1066_o;
      12'b000000000010: n1067_o = n1066_o;
      12'b000000000001: n1067_o = n1066_o;
      default: n1067_o = n1066_o;
    endcase
  assign n1068_o = m_u[77:65];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1069_o = n1068_o;
      12'b010000000000: n1069_o = n1068_o;
      12'b001000000000: n1069_o = n1068_o;
      12'b000100000000: n1069_o = n1068_o;
      12'b000010000000: n1069_o = n1068_o;
      12'b000001000000: n1069_o = n1068_o;
      12'b000000100000: n1069_o = n896_o;
      12'b000000010000: n1069_o = n1068_o;
      12'b000000001000: n1069_o = n1068_o;
      12'b000000000100: n1069_o = n1068_o;
      12'b000000000010: n1069_o = n1068_o;
      12'b000000000001: n1069_o = n1068_o;
      default: n1069_o = n1068_o;
    endcase
  assign n1070_o = m_u[90:78];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1071_o = n1070_o;
      12'b010000000000: n1071_o = n1070_o;
      12'b001000000000: n1071_o = n1070_o;
      12'b000100000000: n1071_o = n1070_o;
      12'b000010000000: n1071_o = n1070_o;
      12'b000001000000: n1071_o = n924_o;
      12'b000000100000: n1071_o = n1070_o;
      12'b000000010000: n1071_o = n1070_o;
      12'b000000001000: n1071_o = n1070_o;
      12'b000000000100: n1071_o = n1070_o;
      12'b000000000010: n1071_o = n1070_o;
      12'b000000000001: n1071_o = n1070_o;
      default: n1071_o = n1070_o;
    endcase
  assign n1072_o = m_u[103:91];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1073_o = n1072_o;
      12'b010000000000: n1073_o = n1072_o;
      12'b001000000000: n1073_o = n1072_o;
      12'b000100000000: n1073_o = n1072_o;
      12'b000010000000: n1073_o = n952_o;
      12'b000001000000: n1073_o = n1072_o;
      12'b000000100000: n1073_o = n1072_o;
      12'b000000010000: n1073_o = n1072_o;
      12'b000000001000: n1073_o = n1072_o;
      12'b000000000100: n1073_o = n1072_o;
      12'b000000000010: n1073_o = n1072_o;
      12'b000000000001: n1073_o = n1072_o;
      default: n1073_o = n1072_o;
    endcase
  assign n1074_o = m_u[116:104];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1075_o = n1074_o;
      12'b010000000000: n1075_o = n1074_o;
      12'b001000000000: n1075_o = n1074_o;
      12'b000100000000: n1075_o = n980_o;
      12'b000010000000: n1075_o = n1074_o;
      12'b000001000000: n1075_o = n1074_o;
      12'b000000100000: n1075_o = n1074_o;
      12'b000000010000: n1075_o = n1074_o;
      12'b000000001000: n1075_o = n1074_o;
      12'b000000000100: n1075_o = n1074_o;
      12'b000000000010: n1075_o = n1074_o;
      12'b000000000001: n1075_o = n1074_o;
      default: n1075_o = n1074_o;
    endcase
  assign n1076_o = m_u[129:117];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1077_o = n1076_o;
      12'b010000000000: n1077_o = n1076_o;
      12'b001000000000: n1077_o = n1008_o;
      12'b000100000000: n1077_o = n1076_o;
      12'b000010000000: n1077_o = n1076_o;
      12'b000001000000: n1077_o = n1076_o;
      12'b000000100000: n1077_o = n1076_o;
      12'b000000010000: n1077_o = n1076_o;
      12'b000000001000: n1077_o = n1076_o;
      12'b000000000100: n1077_o = n1076_o;
      12'b000000000010: n1077_o = n1076_o;
      12'b000000000001: n1077_o = n1076_o;
      default: n1077_o = n1076_o;
    endcase
  assign n1078_o = m_u[142:130];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1079_o = n1078_o;
      12'b010000000000: n1079_o = n1036_o;
      12'b001000000000: n1079_o = n1078_o;
      12'b000100000000: n1079_o = n1078_o;
      12'b000010000000: n1079_o = n1078_o;
      12'b000001000000: n1079_o = n1078_o;
      12'b000000100000: n1079_o = n1078_o;
      12'b000000010000: n1079_o = n1078_o;
      12'b000000001000: n1079_o = n1078_o;
      12'b000000000100: n1079_o = n1078_o;
      12'b000000000010: n1079_o = n1078_o;
      12'b000000000001: n1079_o = n1078_o;
      default: n1079_o = n1078_o;
    endcase
  assign n1080_o = m_x[12:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1081_o = n1080_o;
      12'b010000000000: n1081_o = n1080_o;
      12'b001000000000: n1081_o = n1080_o;
      12'b000100000000: n1081_o = n1080_o;
      12'b000010000000: n1081_o = n1080_o;
      12'b000001000000: n1081_o = n1080_o;
      12'b000000100000: n1081_o = n1080_o;
      12'b000000010000: n1081_o = n1080_o;
      12'b000000001000: n1081_o = n827_o;
      12'b000000000100: n1081_o = n1080_o;
      12'b000000000010: n1081_o = n1080_o;
      12'b000000000001: n1081_o = n1080_o;
      default: n1081_o = n1080_o;
    endcase
  assign n1082_o = m_x[25:13];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1083_o = n1082_o;
      12'b010000000000: n1083_o = n1082_o;
      12'b001000000000: n1083_o = n1082_o;
      12'b000100000000: n1083_o = n1082_o;
      12'b000010000000: n1083_o = n1082_o;
      12'b000001000000: n1083_o = n1082_o;
      12'b000000100000: n1083_o = n1082_o;
      12'b000000010000: n1083_o = n855_o;
      12'b000000001000: n1083_o = n1082_o;
      12'b000000000100: n1083_o = n1082_o;
      12'b000000000010: n1083_o = n1082_o;
      12'b000000000001: n1083_o = n1082_o;
      default: n1083_o = n1082_o;
    endcase
  assign n1084_o = m_x[38:26];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1085_o = n1084_o;
      12'b010000000000: n1085_o = n1084_o;
      12'b001000000000: n1085_o = n1084_o;
      12'b000100000000: n1085_o = n1084_o;
      12'b000010000000: n1085_o = n1084_o;
      12'b000001000000: n1085_o = n1084_o;
      12'b000000100000: n1085_o = n883_o;
      12'b000000010000: n1085_o = n1084_o;
      12'b000000001000: n1085_o = n1084_o;
      12'b000000000100: n1085_o = n1084_o;
      12'b000000000010: n1085_o = n1084_o;
      12'b000000000001: n1085_o = n1084_o;
      default: n1085_o = n1084_o;
    endcase
  assign n1086_o = m_x[51:39];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1087_o = n1086_o;
      12'b010000000000: n1087_o = n1086_o;
      12'b001000000000: n1087_o = n1086_o;
      12'b000100000000: n1087_o = n1086_o;
      12'b000010000000: n1087_o = n1086_o;
      12'b000001000000: n1087_o = n911_o;
      12'b000000100000: n1087_o = n1086_o;
      12'b000000010000: n1087_o = n1086_o;
      12'b000000001000: n1087_o = n1086_o;
      12'b000000000100: n1087_o = n1086_o;
      12'b000000000010: n1087_o = n1086_o;
      12'b000000000001: n1087_o = n1086_o;
      default: n1087_o = n1086_o;
    endcase
  assign n1088_o = m_x[64:52];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1089_o = n1088_o;
      12'b010000000000: n1089_o = n1088_o;
      12'b001000000000: n1089_o = n1088_o;
      12'b000100000000: n1089_o = n1088_o;
      12'b000010000000: n1089_o = n939_o;
      12'b000001000000: n1089_o = n1088_o;
      12'b000000100000: n1089_o = n1088_o;
      12'b000000010000: n1089_o = n1088_o;
      12'b000000001000: n1089_o = n1088_o;
      12'b000000000100: n1089_o = n1088_o;
      12'b000000000010: n1089_o = n1088_o;
      12'b000000000001: n1089_o = n1088_o;
      default: n1089_o = n1088_o;
    endcase
  assign n1090_o = m_x[77:65];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1091_o = n1090_o;
      12'b010000000000: n1091_o = n1090_o;
      12'b001000000000: n1091_o = n1090_o;
      12'b000100000000: n1091_o = n967_o;
      12'b000010000000: n1091_o = n1090_o;
      12'b000001000000: n1091_o = n1090_o;
      12'b000000100000: n1091_o = n1090_o;
      12'b000000010000: n1091_o = n1090_o;
      12'b000000001000: n1091_o = n1090_o;
      12'b000000000100: n1091_o = n1090_o;
      12'b000000000010: n1091_o = n1090_o;
      12'b000000000001: n1091_o = n1090_o;
      default: n1091_o = n1090_o;
    endcase
  assign n1092_o = m_x[90:78];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1093_o = n1092_o;
      12'b010000000000: n1093_o = n1092_o;
      12'b001000000000: n1093_o = n995_o;
      12'b000100000000: n1093_o = n1092_o;
      12'b000010000000: n1093_o = n1092_o;
      12'b000001000000: n1093_o = n1092_o;
      12'b000000100000: n1093_o = n1092_o;
      12'b000000010000: n1093_o = n1092_o;
      12'b000000001000: n1093_o = n1092_o;
      12'b000000000100: n1093_o = n1092_o;
      12'b000000000010: n1093_o = n1092_o;
      12'b000000000001: n1093_o = n1092_o;
      default: n1093_o = n1092_o;
    endcase
  assign n1094_o = m_x[103:91];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1095_o = n1094_o;
      12'b010000000000: n1095_o = n1023_o;
      12'b001000000000: n1095_o = n1094_o;
      12'b000100000000: n1095_o = n1094_o;
      12'b000010000000: n1095_o = n1094_o;
      12'b000001000000: n1095_o = n1094_o;
      12'b000000100000: n1095_o = n1094_o;
      12'b000000010000: n1095_o = n1094_o;
      12'b000000001000: n1095_o = n1094_o;
      12'b000000000100: n1095_o = n1094_o;
      12'b000000000010: n1095_o = n1094_o;
      12'b000000000001: n1095_o = n1094_o;
      default: n1095_o = n1094_o;
    endcase
  assign n1096_o = m_x[116:104];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1097_o = n1051_o;
      12'b010000000000: n1097_o = n1096_o;
      12'b001000000000: n1097_o = n1096_o;
      12'b000100000000: n1097_o = n1096_o;
      12'b000010000000: n1097_o = n1096_o;
      12'b000001000000: n1097_o = n1096_o;
      12'b000000100000: n1097_o = n1096_o;
      12'b000000010000: n1097_o = n1096_o;
      12'b000000001000: n1097_o = n1096_o;
      12'b000000000100: n1097_o = n1096_o;
      12'b000000000010: n1097_o = n1096_o;
      12'b000000000001: n1097_o = n1096_o;
      default: n1097_o = n1096_o;
    endcase
  assign n1098_o = m_x[129:117];
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1099_o = n1052_o;
      12'b010000000000: n1099_o = n1098_o;
      12'b001000000000: n1099_o = n1098_o;
      12'b000100000000: n1099_o = n1098_o;
      12'b000010000000: n1099_o = n1098_o;
      12'b000001000000: n1099_o = n1098_o;
      12'b000000100000: n1099_o = n1098_o;
      12'b000000010000: n1099_o = n1098_o;
      12'b000000001000: n1099_o = n1098_o;
      12'b000000000100: n1099_o = n1098_o;
      12'b000000000010: n1099_o = n1098_o;
      12'b000000000001: n1099_o = n1098_o;
      default: n1099_o = n1098_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1100_o = m_previous_energy;
      12'b010000000000: n1100_o = m_previous_energy;
      12'b001000000000: n1100_o = m_previous_energy;
      12'b000100000000: n1100_o = m_previous_energy;
      12'b000010000000: n1100_o = m_previous_energy;
      12'b000001000000: n1100_o = m_previous_energy;
      12'b000000100000: n1100_o = m_previous_energy;
      12'b000000010000: n1100_o = m_previous_energy;
      12'b000000001000: n1100_o = m_previous_energy;
      12'b000000000100: n1100_o = m_previous_energy;
      12'b000000000010: n1100_o = m_current_energy;
      12'b000000000001: n1100_o = m_previous_energy;
      default: n1100_o = m_previous_energy;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057_o)
      12'b100000000000: n1101_o = n1054_o;
      12'b010000000000: n1101_o = this_sample;
      12'b001000000000: n1101_o = this_sample;
      12'b000100000000: n1101_o = this_sample;
      12'b000010000000: n1101_o = this_sample;
      12'b000001000000: n1101_o = this_sample;
      12'b000000100000: n1101_o = this_sample;
      12'b000000010000: n1101_o = this_sample;
      12'b000000001000: n1101_o = this_sample;
      12'b000000000100: n1101_o = this_sample;
      12'b000000000010: n1101_o = this_sample;
      12'b000000000001: n1101_o = this_sample;
      default: n1101_o = this_sample;
    endcase
  assign n1102_o = {n1079_o, n1077_o, n1075_o, n1073_o, n1071_o, n1069_o, n1067_o, n1065_o, n1063_o, n1061_o, n1059_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:594:25  */
  assign n1103_o = n774_o ? n1102_o : m_u;
  assign n1104_o = {n1099_o, n1097_o, n1095_o, n1093_o, n1091_o, n1089_o, n1087_o, n1085_o, n1083_o, n1081_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:594:25  */
  assign n1105_o = n774_o ? n1104_o : m_x;
  /* /home/claude/exl100/rtl/TMS5220.vhd:594:25  */
  assign n1106_o = n774_o ? n1100_o : m_previous_energy;
  /* /home/claude/exl100/rtl/TMS5220.vhd:594:25  */
  assign n1107_o = n774_o ? n1101_o : this_sample;
  /* /home/claude/exl100/rtl/TMS5220.vhd:590:25  */
  assign n1109_o = m_rst ? 143'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000 : n1103_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:590:25  */
  assign n1111_o = m_rst ? 130'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000 : n1105_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:590:25  */
  assign n1113_o = m_rst ? 14'b00000000000000 : n1106_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:590:25  */
  assign n1114_o = m_rst ? this_sample : n1107_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:643:59  */
  assign n1126_o = ~m_wsn;
  /* /home/claude/exl100/rtl/TMS5220.vhd:643:48  */
  assign n1127_o = n1126_o & m_wsn_last;
  /* /home/claude/exl100/rtl/TMS5220.vhd:643:66  */
  assign n1128_o = m_rsn & n1127_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:647:44  */
  assign n1129_o = ~m_ddis;
  /* /home/claude/exl100/rtl/TMS5220.vhd:650:51  */
  assign n1130_o = m_dbi[6:4];
  /* /home/claude/exl100/rtl/TMS5220.vhd:651:49  */
  assign n1132_o = n1130_o == 3'b000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:652:49  */
  assign n1134_o = n1130_o == 3'b001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:654:49  */
  assign n1136_o = n1130_o == 3'b010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:655:49  */
  assign n1138_o = n1130_o == 3'b011;
  /* /home/claude/exl100/rtl/TMS5220.vhd:656:49  */
  assign n1140_o = n1130_o == 3'b100;
  /* /home/claude/exl100/rtl/TMS5220.vhd:657:49  */
  assign n1142_o = n1130_o == 3'b101;
  /* /home/claude/exl100/rtl/TMS5220.vhd:658:49  */
  assign n1144_o = n1130_o == 3'b110;
  /* /home/claude/exl100/rtl/TMS5220.vhd:660:49  */
  assign n1146_o = n1130_o == 3'b111;
  assign n1147_o = {n1146_o, n1144_o, n1142_o, n1140_o, n1138_o, n1136_o, n1134_o, n1132_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:650:41  */
  always @*
    case (n1147_o)
      8'b10000000: n1150_o = 1'b0;
      8'b01000000: n1150_o = 1'b0;
      8'b00100000: n1150_o = 1'b0;
      8'b00010000: n1150_o = 1'b0;
      8'b00001000: n1150_o = 1'b0;
      8'b00000100: n1150_o = 1'b0;
      8'b00000010: n1150_o = 1'b1;
      8'b00000001: n1150_o = 1'b0;
      default: n1150_o = 1'b0;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:650:41  */
  always @*
    case (n1147_o)
      8'b10000000: n1153_o = 1'b1;
      8'b01000000: n1153_o = 1'b0;
      8'b00100000: n1153_o = 1'b0;
      8'b00010000: n1153_o = 1'b0;
      8'b00001000: n1153_o = 1'b0;
      8'b00000100: n1153_o = 1'b0;
      8'b00000010: n1153_o = 1'b0;
      8'b00000001: n1153_o = 1'b0;
      default: n1153_o = 1'b0;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:650:41  */
  always @*
    case (n1147_o)
      8'b10000000: n1156_o = 1'b0;
      8'b01000000: n1156_o = 1'b1;
      8'b00100000: n1156_o = 1'b0;
      8'b00010000: n1156_o = 1'b0;
      8'b00001000: n1156_o = 1'b0;
      8'b00000100: n1156_o = 1'b0;
      8'b00000010: n1156_o = 1'b0;
      8'b00000001: n1156_o = 1'b0;
      default: n1156_o = 1'b0;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:647:33  */
  assign n1158_o = n1129_o ? n1150_o : 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:647:33  */
  assign n1161_o = n1129_o ? n1153_o : 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:647:33  */
  assign n1164_o = n1129_o ? n1156_o : 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:642:17  */
  assign n1169_o = n1128_o & m_ena;
  /* /home/claude/exl100/rtl/TMS5220.vhd:642:17  */
  assign n1170_o = n1128_o & m_ena;
  /* /home/claude/exl100/rtl/TMS5220.vhd:642:17  */
  assign n1171_o = n1128_o & m_ena;
  /* /home/claude/exl100/rtl/TMS5220.vhd:675:75  */
  assign n1178_o = ~m_talkd;
  /* /home/claude/exl100/rtl/TMS5220.vhd:675:64  */
  assign n1179_o = n1178_o & m_talkd_last;
  /* /home/claude/exl100/rtl/TMS5220.vhd:675:42  */
  assign n1180_o = m_rst | n1179_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:677:25  */
  assign n1182_o = m_sxt_cmd ? 1'b1 : m_ddis;
  /* /home/claude/exl100/rtl/TMS5220.vhd:675:25  */
  assign n1184_o = n1180_o ? 1'b0 : n1182_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:690:56  */
  assign n1192_o = {29'b0, m_ic};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:690:56  */
  assign n1194_o = n1192_o == 32'b00000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:690:46  */
  assign n1195_o = n1194_o & m_cyca;
  /* /home/claude/exl100/rtl/TMS5220.vhd:690:71  */
  assign n1196_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:690:71  */
  assign n1198_o = n1196_o == 32'b00000000000000000000000000001100;
  /* /home/claude/exl100/rtl/TMS5220.vhd:690:61  */
  assign n1199_o = n1198_o & n1195_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:690:86  */
  assign n1200_o = {27'b0, m_t};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:690:86  */
  assign n1202_o = n1200_o == 32'b00000000000000000000000000010011;
  /* /home/claude/exl100/rtl/TMS5220.vhd:690:77  */
  assign n1203_o = n1202_o & n1199_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:690:102  */
  assign n1204_o = m_phi[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:690:106  */
  assign n1205_o = ~n1204_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:690:92  */
  assign n1206_o = n1205_o & n1203_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:690:113  */
  assign n1207_o = m_talkd & n1206_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:692:50  */
  assign n1208_o = ~m_oldp;
  /* /home/claude/exl100/rtl/TMS5220.vhd:692:88  */
  assign n1209_o = {25'b0, tmp_new_frame_pitch_idx};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:692:88  */
  assign n1211_o = n1209_o == 32'b00000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:692:57  */
  assign n1212_o = n1211_o & n1208_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:693:87  */
  assign n1213_o = {25'b0, tmp_new_frame_pitch_idx};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:693:87  */
  assign n1215_o = n1213_o != 32'b00000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:693:57  */
  assign n1216_o = n1215_o & m_oldp;
  /* /home/claude/exl100/rtl/TMS5220.vhd:692:94  */
  assign n1217_o = n1212_o | n1216_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:694:87  */
  assign n1218_o = {28'b0, tmp_new_frame_energy_idx};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:694:87  */
  assign n1220_o = n1218_o != 32'b00000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:694:57  */
  assign n1221_o = n1220_o & m_olde;
  /* /home/claude/exl100/rtl/TMS5220.vhd:693:94  */
  assign n1222_o = n1217_o | n1221_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:695:88  */
  assign n1223_o = {28'b0, tmp_new_frame_energy_idx};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:695:88  */
  assign n1225_o = n1223_o == 32'b00000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:695:57  */
  assign n1226_o = n1225_o & m_oldp;
  /* /home/claude/exl100/rtl/TMS5220.vhd:694:94  */
  assign n1227_o = n1222_o | n1226_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:691:33  */
  assign n1230_o = n1227_o ? 1'b1 : 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:690:25  */
  assign n1231_o = n1207_o ? n1230_o : m_inhibit;
  /* /home/claude/exl100/rtl/TMS5220.vhd:688:25  */
  assign n1233_o = m_rst ? 1'b1 : n1231_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:710:54  */
  assign n1239_o = ~m_ddis;
  /* /home/claude/exl100/rtl/TMS5220.vhd:710:76  */
  assign n1241_o = $unsigned(m_sxt_cmd) <= $unsigned(1'b1);
  /* /home/claude/exl100/rtl/TMS5220.vhd:710:61  */
  assign n1242_o = n1241_o & n1239_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:710:42  */
  assign n1243_o = m_rst | n1242_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:711:64  */
  assign n1244_o = ~m_wsn;
  /* /home/claude/exl100/rtl/TMS5220.vhd:711:53  */
  assign n1245_o = n1244_o & m_wsn_last;
  /* /home/claude/exl100/rtl/TMS5220.vhd:711:71  */
  assign n1246_o = m_rsn & n1245_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:711:89  */
  assign n1247_o = m_ddis & n1246_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:711:120  */
  assign n1248_o = ~m_spen;
  /* /home/claude/exl100/rtl/TMS5220.vhd:711:108  */
  assign n1249_o = n1248_o & n1247_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:711:143  */
  assign n1250_o = {24'b0, m_fifo_ptr};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:711:143  */
  assign n1252_o = $signed(n1250_o) > $signed(32'b00000000000000000000000001000000);
  /* /home/claude/exl100/rtl/TMS5220.vhd:711:127  */
  assign n1253_o = n1252_o & n1249_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:711:165  */
  assign n1254_o = {24'b0, m_fifo_ptr};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:711:165  */
  assign n1256_o = $signed(n1254_o) < $signed(32'b00000000000000000000000001001001);
  /* /home/claude/exl100/rtl/TMS5220.vhd:711:149  */
  assign n1257_o = n1256_o & n1253_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:710:85  */
  assign n1258_o = n1243_o | n1257_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:710:25  */
  assign n1260_o = n1258_o ? 1'b1 : m_zpar;
  /* /home/claude/exl100/rtl/TMS5220.vhd:710:25  */
  assign n1262_o = n1258_o ? 1'b1 : m_uv_zpar;
  /* /home/claude/exl100/rtl/TMS5220.vhd:716:53  */
  assign n1263_o = {29'b0, m_ic};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:716:53  */
  assign n1265_o = n1263_o == 32'b00000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:716:43  */
  assign n1266_o = n1265_o & m_cyca;
  /* /home/claude/exl100/rtl/TMS5220.vhd:716:68  */
  assign n1267_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:716:68  */
  assign n1269_o = n1267_o == 32'b00000000000000000000000000001100;
  /* /home/claude/exl100/rtl/TMS5220.vhd:716:58  */
  assign n1270_o = n1269_o & n1266_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:716:83  */
  assign n1271_o = {27'b0, m_t};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:716:83  */
  assign n1273_o = n1271_o == 32'b00000000000000000000000000010011;
  /* /home/claude/exl100/rtl/TMS5220.vhd:716:74  */
  assign n1274_o = n1273_o & n1270_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:716:99  */
  assign n1275_o = m_phi[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:716:103  */
  assign n1276_o = ~n1275_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:716:89  */
  assign n1277_o = n1276_o & n1274_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:716:110  */
  assign n1278_o = m_talkd & n1277_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:718:61  */
  assign n1279_o = {25'b0, tmp_new_frame_pitch_idx};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:718:61  */
  assign n1281_o = n1279_o == 32'b00000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:718:96  */
  assign n1282_o = {28'b0, tmp_new_frame_energy_idx};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:718:96  */
  assign n1284_o = n1282_o != 32'b00000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:718:66  */
  assign n1285_o = n1284_o & n1281_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:718:132  */
  assign n1286_o = {28'b0, tmp_new_frame_energy_idx};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:718:132  */
  assign n1288_o = n1286_o != 32'b00000000000000000000000000001111;
  /* /home/claude/exl100/rtl/TMS5220.vhd:718:102  */
  assign n1289_o = n1288_o & n1285_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:718:33  */
  assign n1292_o = n1289_o ? 1'b1 : 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:716:25  */
  assign n1294_o = n1278_o ? 1'b0 : n1260_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:716:25  */
  assign n1295_o = n1278_o ? n1292_o : n1262_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:735:54  */
  assign n1303_o = ~m_ddis;
  /* /home/claude/exl100/rtl/TMS5220.vhd:735:76  */
  assign n1305_o = $unsigned(m_sxt_cmd) <= $unsigned(1'b1);
  /* /home/claude/exl100/rtl/TMS5220.vhd:735:61  */
  assign n1306_o = n1305_o & n1303_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:735:42  */
  assign n1307_o = m_rst | n1306_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:739:46  */
  assign n1308_o = m_wsn_last & m_ddis;
  /* /home/claude/exl100/rtl/TMS5220.vhd:739:80  */
  assign n1309_o = ~m_wsn;
  /* /home/claude/exl100/rtl/TMS5220.vhd:739:69  */
  assign n1310_o = n1309_o & n1308_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:739:87  */
  assign n1311_o = m_rsn & n1310_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:739:121  */
  assign n1312_o = {24'b0, m_fifo_ptr};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:739:121  */
  assign n1314_o = $signed(n1312_o) > $signed(32'b00000000000000000000000000000111);
  /* /home/claude/exl100/rtl/TMS5220.vhd:739:105  */
  assign n1315_o = n1314_o & n1311_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:740:50  */
  assign n1316_o = m_dbi[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:740:59  */
  assign n1317_o = m_dbi[1];
  /* /home/claude/exl100/rtl/TMS5220.vhd:740:53  */
  assign n1318_o = {n1316_o, n1317_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:740:68  */
  assign n1319_o = m_dbi[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:740:62  */
  assign n1320_o = {n1318_o, n1319_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:740:77  */
  assign n1321_o = m_dbi[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:740:71  */
  assign n1322_o = {n1320_o, n1321_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:740:86  */
  assign n1323_o = m_dbi[4];
  /* /home/claude/exl100/rtl/TMS5220.vhd:740:80  */
  assign n1324_o = {n1322_o, n1323_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:740:95  */
  assign n1325_o = m_dbi[5];
  /* /home/claude/exl100/rtl/TMS5220.vhd:740:89  */
  assign n1326_o = {n1324_o, n1325_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:740:104  */
  assign n1327_o = m_dbi[6];
  /* /home/claude/exl100/rtl/TMS5220.vhd:740:98  */
  assign n1328_o = {n1326_o, n1327_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:740:113  */
  assign n1329_o = m_dbi[7];
  /* /home/claude/exl100/rtl/TMS5220.vhd:740:107  */
  assign n1330_o = {n1328_o, n1329_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:739:25  */
  assign n1332_o = n1315_o ? 1'b1 : m_wr_pending;
  /* /home/claude/exl100/rtl/TMS5220.vhd:739:25  */
  assign n1333_o = n1315_o ? n1330_o : m_wr_reg;
  /* /home/claude/exl100/rtl/TMS5220.vhd:735:25  */
  assign n1335_o = n1307_o ? 8'b10000000 : m_fifo_ptr;
  /* /home/claude/exl100/rtl/TMS5220.vhd:735:25  */
  assign n1336_o = n1307_o ? m_wr_pending : n1332_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:735:25  */
  assign n1337_o = n1307_o ? m_wr_reg : n1333_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:735:25  */
  assign n1339_o = n1307_o ? 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000 : m_fifo;
  /* /home/claude/exl100/rtl/TMS5220.vhd:744:54  */
  assign n1340_o = ~m_ddis;
  /* /home/claude/exl100/rtl/TMS5220.vhd:744:76  */
  assign n1342_o = $unsigned(m_sxt_cmd) <= $unsigned(1'b1);
  /* /home/claude/exl100/rtl/TMS5220.vhd:744:61  */
  assign n1343_o = n1342_o & n1340_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:744:42  */
  assign n1344_o = m_rst | n1343_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:745:64  */
  assign n1345_o = ~m_wsn;
  /* /home/claude/exl100/rtl/TMS5220.vhd:745:53  */
  assign n1346_o = n1345_o & m_wsn_last;
  /* /home/claude/exl100/rtl/TMS5220.vhd:745:71  */
  assign n1347_o = m_rsn & n1346_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:745:89  */
  assign n1348_o = m_ddis & n1347_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:745:120  */
  assign n1349_o = ~m_spen;
  /* /home/claude/exl100/rtl/TMS5220.vhd:745:108  */
  assign n1350_o = n1349_o & n1348_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:745:143  */
  assign n1351_o = {24'b0, m_fifo_ptr};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:745:143  */
  assign n1353_o = $signed(n1351_o) > $signed(32'b00000000000000000000000001000000);
  /* /home/claude/exl100/rtl/TMS5220.vhd:745:127  */
  assign n1354_o = n1353_o & n1350_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:745:165  */
  assign n1355_o = {24'b0, m_fifo_ptr};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:745:165  */
  assign n1357_o = $signed(n1355_o) < $signed(32'b00000000000000000000000001001001);
  /* /home/claude/exl100/rtl/TMS5220.vhd:745:149  */
  assign n1358_o = n1357_o & n1354_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:744:85  */
  assign n1359_o = n1344_o | n1358_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:56  */
  assign n1360_o = {29'b0, m_ic};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:56  */
  assign n1362_o = n1360_o == 32'b00000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:46  */
  assign n1363_o = n1362_o & m_cyca;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:70  */
  assign n1364_o = {27'b0, m_t};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:70  */
  assign n1366_o = n1364_o == 32'b00000000000000000000000000010011;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:61  */
  assign n1367_o = n1366_o & n1363_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:86  */
  assign n1368_o = m_phi[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:90  */
  assign n1369_o = ~n1368_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:76  */
  assign n1370_o = n1369_o & n1367_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:97  */
  assign n1371_o = m_talkd & n1370_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:757:64  */
  assign n1372_o = {24'b0, m_fifo_ptr};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:757:64  */
  assign n1374_o = $signed(n1372_o) <= $signed(32'b00000000000000000000000001111100);
  /* /home/claude/exl100/rtl/TMS5220.vhd:758:82  */
  assign n1375_o = {24'b0, m_fifo_ptr};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:758:82  */
  assign n1377_o = n1375_o + 32'b00000000000000000000000000000100;
  /* /home/claude/exl100/rtl/TMS5220.vhd:758:71  */
  assign n1378_o = n1377_o[7:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:759:73  */
  assign n1379_o = m_fifo[123:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:759:107  */
  assign n1381_o = {n1379_o, 4'b0000};
  /* /home/claude/exl100/rtl/TMS5220.vhd:760:111  */
  assign n1382_o = m_fifo[127:124];
  /* /home/claude/exl100/rtl/TMS5220.vhd:762:70  */
  assign n1384_o = m_fifo[127:124];
  /* /home/claude/exl100/rtl/TMS5220.vhd:762:112  */
  assign n1386_o = n1384_o == 4'b0000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:764:70  */
  assign n1387_o = m_fifo[127:124];
  /* /home/claude/exl100/rtl/TMS5220.vhd:764:112  */
  assign n1389_o = n1387_o == 4'b1111;
  /* /home/claude/exl100/rtl/TMS5220.vhd:764:57  */
  assign n1391_o = n1389_o ? m_new_frame_voiced : 1'b1;
  /* /home/claude/exl100/rtl/TMS5220.vhd:764:57  */
  assign n1393_o = n1389_o ? m_new_frame_zero : 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:764:57  */
  assign n1396_o = n1389_o ? 1'b1 : 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:762:57  */
  assign n1397_o = n1386_o ? m_new_frame_voiced : n1391_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:762:57  */
  assign n1399_o = n1386_o ? 1'b1 : n1393_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:762:57  */
  assign n1400_o = n1386_o ? m_new_frame_stop : n1396_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:757:49  */
  assign n1401_o = n1374_o ? n1378_o : n1335_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:757:49  */
  assign n1402_o = n1374_o ? n1382_o : tmp_new_frame_energy_idx;
  /* /home/claude/exl100/rtl/TMS5220.vhd:757:49  */
  assign n1405_o = n1374_o ? 1'b0 : 1'b1;
  /* /home/claude/exl100/rtl/TMS5220.vhd:757:49  */
  assign n1406_o = n1374_o ? n1397_o : m_new_frame_voiced;
  /* /home/claude/exl100/rtl/TMS5220.vhd:757:49  */
  assign n1407_o = n1374_o ? n1399_o : m_new_frame_zero;
  /* /home/claude/exl100/rtl/TMS5220.vhd:757:49  */
  assign n1408_o = n1374_o ? n1400_o : m_new_frame_stop;
  /* /home/claude/exl100/rtl/TMS5220.vhd:757:49  */
  assign n1409_o = n1374_o ? n1381_o : n1339_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:756:41  */
  assign n1411_o = m_pc == 4'b0000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:775:71  */
  assign n1412_o = ~m_new_frame_zero;
  /* /home/claude/exl100/rtl/TMS5220.vhd:775:100  */
  assign n1413_o = ~m_new_frame_stop;
  /* /home/claude/exl100/rtl/TMS5220.vhd:775:78  */
  assign n1414_o = n1413_o & n1412_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:776:72  */
  assign n1415_o = {24'b0, m_fifo_ptr};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:776:72  */
  assign n1417_o = $signed(n1415_o) <= $signed(32'b00000000000000000000000001111001);
  /* /home/claude/exl100/rtl/TMS5220.vhd:777:90  */
  assign n1418_o = {24'b0, m_fifo_ptr};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:777:90  */
  assign n1420_o = n1418_o + 32'b00000000000000000000000000000110;
  /* /home/claude/exl100/rtl/TMS5220.vhd:777:99  */
  assign n1422_o = n1420_o + 32'b00000000000000000000000000000001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:777:79  */
  assign n1423_o = n1422_o[7:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:778:81  */
  assign n1424_o = m_fifo[120:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:778:124  */
  assign n1426_o = {n1424_o, 7'b0000000};
  /* /home/claude/exl100/rtl/TMS5220.vhd:779:93  */
  assign n1427_o = m_fifo[127];
  /* /home/claude/exl100/rtl/TMS5220.vhd:780:118  */
  assign n1428_o = m_fifo[126:121];
  /* /home/claude/exl100/rtl/TMS5220.vhd:780:92  */
  assign n1430_o = {1'b0, n1428_o};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:781:75  */
  assign n1431_o = m_fifo[126:121];
  /* /home/claude/exl100/rtl/TMS5220.vhd:781:135  */
  assign n1433_o = n1431_o == 6'b000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:775:49  */
  assign n1435_o = n1451_o ? 1'b0 : m_new_frame_voiced;
  /* /home/claude/exl100/rtl/TMS5220.vhd:775:49  */
  assign n1437_o = n1452_o ? 1'b1 : m_new_frame_unvoiced;
  /* /home/claude/exl100/rtl/TMS5220.vhd:775:49  */
  assign n1438_o = n1447_o ? n1423_o : n1335_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:775:49  */
  assign n1439_o = n1448_o ? n1430_o : tmp_new_frame_pitch_idx;
  /* /home/claude/exl100/rtl/TMS5220.vhd:776:57  */
  assign n1442_o = n1417_o ? 1'b0 : 1'b1;
  /* /home/claude/exl100/rtl/TMS5220.vhd:776:57  */
  assign n1443_o = n1433_o & n1417_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:776:57  */
  assign n1444_o = n1433_o & n1417_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:775:49  */
  assign n1445_o = n1453_o ? n1427_o : m_new_frame_repeat;
  /* /home/claude/exl100/rtl/TMS5220.vhd:775:49  */
  assign n1446_o = n1454_o ? n1426_o : n1339_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:775:49  */
  assign n1447_o = n1417_o & n1414_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:775:49  */
  assign n1448_o = n1417_o & n1414_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:775:49  */
  assign n1450_o = n1414_o ? n1442_o : 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:775:49  */
  assign n1451_o = n1443_o & n1414_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:775:49  */
  assign n1452_o = n1444_o & n1414_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:775:49  */
  assign n1453_o = n1417_o & n1414_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:775:49  */
  assign n1454_o = n1417_o & n1414_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:774:41  */
  assign n1456_o = m_pc == 4'b0001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:791:73  */
  assign n1457_o = ~m_new_frame_repeat;
  /* /home/claude/exl100/rtl/TMS5220.vhd:791:112  */
  assign n1458_o = m_new_frame_voiced | m_new_frame_unvoiced;
  /* /home/claude/exl100/rtl/TMS5220.vhd:791:80  */
  assign n1459_o = n1458_o & n1457_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:792:72  */
  assign n1460_o = {24'b0, m_fifo_ptr};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:792:98  */
  assign n1461_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:792:98  */
  assign n1463_o = n1461_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:792:98  */
  assign n1464_o = n1463_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:792:98  */
  assign n1466_o = 4'b1001 - n1464_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:792:85  */
  assign n1470_o = {29'b0, n2272_o};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:792:85  */
  assign n1472_o = 32'b00000000000000000000000010000000 - n1470_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:792:72  */
  assign n1473_o = $signed(n1460_o) <= $signed(n1472_o);
  /* /home/claude/exl100/rtl/TMS5220.vhd:793:90  */
  assign n1474_o = {24'b0, m_fifo_ptr};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:793:103  */
  assign n1475_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:793:103  */
  assign n1477_o = n1475_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:793:103  */
  assign n1478_o = n1477_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:793:103  */
  assign n1480_o = 4'b1001 - n1478_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:793:90  */
  assign n1484_o = {29'b0, n2292_o};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:793:90  */
  assign n1485_o = n1474_o + n1484_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:793:79  */
  assign n1486_o = n1485_o[7:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:795:81  */
  assign n1487_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:795:81  */
  assign n1489_o = n1487_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:795:81  */
  assign n1490_o = n1489_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:795:81  */
  assign n1492_o = 4'b1001 - n1490_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:797:97  */
  assign n1496_o = m_fifo[122:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:797:126  */
  assign n1498_o = {n1496_o, 5'b00000};
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:105  */
  assign n1499_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:105  */
  assign n1501_o = n1499_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:105  */
  assign n1502_o = n1501_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:105  */
  assign n1504_o = 4'b1001 - n1502_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:138  */
  assign n1506_o = m_fifo[127:123];
  /* /home/claude/exl100/rtl/TMS5220.vhd:796:73  */
  assign n1510_o = n2312_o == 3'b101;
  /* /home/claude/exl100/rtl/TMS5220.vhd:800:97  */
  assign n1511_o = m_fifo[123:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:800:126  */
  assign n1513_o = {n1511_o, 4'b0000};
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:105  */
  assign n1514_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:105  */
  assign n1516_o = n1514_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:105  */
  assign n1517_o = n1516_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:105  */
  assign n1519_o = 4'b1001 - n1517_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:138  */
  assign n1521_o = m_fifo[127:124];
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:112  */
  assign n1523_o = {1'b0, n1521_o};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:799:73  */
  assign n1526_o = n2312_o == 3'b100;
  /* /home/claude/exl100/rtl/TMS5220.vhd:803:97  */
  assign n1527_o = m_fifo[124:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:803:126  */
  assign n1529_o = {n1527_o, 3'b000};
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:105  */
  assign n1530_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:105  */
  assign n1532_o = n1530_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:105  */
  assign n1533_o = n1532_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:105  */
  assign n1535_o = 4'b1001 - n1533_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:138  */
  assign n1537_o = m_fifo[127:125];
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:112  */
  assign n1539_o = {2'b0, n1537_o};  //  uext
  assign n1541_o = {n1526_o, n1510_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:795:65  */
  always @*
    case (n1541_o)
      2'b10: n1542_o = n2406_o;
      2'b01: n1542_o = n2359_o;
      default: n1542_o = n2453_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:795:65  */
  always @*
    case (n1541_o)
      2'b10: n1543_o = n1513_o;
      2'b01: n1543_o = n1498_o;
      default: n1543_o = n1529_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:791:49  */
  assign n1544_o = n1550_o ? n1486_o : n1335_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:791:49  */
  assign n1545_o = n1551_o ? n1542_o : tmp_new_frame_k_idx;
  /* /home/claude/exl100/rtl/TMS5220.vhd:792:57  */
  assign n1548_o = n1473_o ? 1'b0 : 1'b1;
  /* /home/claude/exl100/rtl/TMS5220.vhd:791:49  */
  assign n1549_o = n1554_o ? n1543_o : n1339_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:791:49  */
  assign n1550_o = n1473_o & n1459_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:791:49  */
  assign n1551_o = n1473_o & n1459_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:791:49  */
  assign n1553_o = n1459_o ? n1548_o : 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:791:49  */
  assign n1554_o = n1473_o & n1459_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:790:41  */
  assign n1557_o = $unsigned(m_pc) >= $unsigned(4'b0010);
  /* /home/claude/exl100/rtl/TMS5220.vhd:790:41  */
  assign n1558_o = $unsigned(m_pc) <= $unsigned(4'b0101);
  /* /home/claude/exl100/rtl/TMS5220.vhd:790:41  */
  assign n1559_o = n1557_o & n1558_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:812:73  */
  assign n1560_o = ~m_new_frame_repeat;
  /* /home/claude/exl100/rtl/TMS5220.vhd:812:80  */
  assign n1561_o = m_new_frame_voiced & n1560_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:813:72  */
  assign n1562_o = {24'b0, m_fifo_ptr};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:813:98  */
  assign n1563_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:813:98  */
  assign n1565_o = n1563_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:813:98  */
  assign n1566_o = n1565_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:813:98  */
  assign n1568_o = 4'b1001 - n1566_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:813:85  */
  assign n1572_o = {29'b0, n2473_o};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:813:85  */
  assign n1574_o = 32'b00000000000000000000000010000000 - n1572_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:813:72  */
  assign n1575_o = $signed(n1562_o) <= $signed(n1574_o);
  /* /home/claude/exl100/rtl/TMS5220.vhd:814:90  */
  assign n1576_o = {24'b0, m_fifo_ptr};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:814:103  */
  assign n1577_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:814:103  */
  assign n1579_o = n1577_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:814:103  */
  assign n1580_o = n1579_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:814:103  */
  assign n1582_o = 4'b1001 - n1580_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:814:90  */
  assign n1586_o = {29'b0, n2493_o};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:814:90  */
  assign n1587_o = n1576_o + n1586_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:814:79  */
  assign n1588_o = n1587_o[7:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:816:81  */
  assign n1589_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:816:81  */
  assign n1591_o = n1589_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:816:81  */
  assign n1592_o = n1591_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:816:81  */
  assign n1594_o = 4'b1001 - n1592_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:818:97  */
  assign n1598_o = m_fifo[122:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:818:126  */
  assign n1600_o = {n1598_o, 5'b00000};
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:105  */
  assign n1601_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:105  */
  assign n1603_o = n1601_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:105  */
  assign n1604_o = n1603_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:105  */
  assign n1606_o = 4'b1001 - n1604_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:138  */
  assign n1608_o = m_fifo[127:123];
  /* /home/claude/exl100/rtl/TMS5220.vhd:817:73  */
  assign n1612_o = n2513_o == 3'b101;
  /* /home/claude/exl100/rtl/TMS5220.vhd:821:97  */
  assign n1613_o = m_fifo[123:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:821:126  */
  assign n1615_o = {n1613_o, 4'b0000};
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:105  */
  assign n1616_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:105  */
  assign n1618_o = n1616_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:105  */
  assign n1619_o = n1618_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:105  */
  assign n1621_o = 4'b1001 - n1619_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:138  */
  assign n1623_o = m_fifo[127:124];
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:112  */
  assign n1625_o = {1'b0, n1623_o};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:820:73  */
  assign n1628_o = n2513_o == 3'b100;
  /* /home/claude/exl100/rtl/TMS5220.vhd:824:97  */
  assign n1629_o = m_fifo[124:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:824:126  */
  assign n1631_o = {n1629_o, 3'b000};
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:105  */
  assign n1632_o = {28'b0, m_pc};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:105  */
  assign n1634_o = n1632_o - 32'b00000000000000000000000000000010;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:105  */
  assign n1635_o = n1634_o[3:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:105  */
  assign n1637_o = 4'b1001 - n1635_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:138  */
  assign n1639_o = m_fifo[127:125];
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:112  */
  assign n1641_o = {2'b0, n1639_o};  //  uext
  assign n1643_o = {n1628_o, n1612_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:816:65  */
  always @*
    case (n1643_o)
      2'b10: n1644_o = n2607_o;
      2'b01: n1644_o = n2560_o;
      default: n1644_o = n2654_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:816:65  */
  always @*
    case (n1643_o)
      2'b10: n1645_o = n1615_o;
      2'b01: n1645_o = n1600_o;
      default: n1645_o = n1631_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:812:49  */
  assign n1646_o = n1652_o ? n1588_o : n1335_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:812:49  */
  assign n1647_o = n1653_o ? n1644_o : tmp_new_frame_k_idx;
  /* /home/claude/exl100/rtl/TMS5220.vhd:813:57  */
  assign n1650_o = n1575_o ? 1'b0 : 1'b1;
  /* /home/claude/exl100/rtl/TMS5220.vhd:812:49  */
  assign n1651_o = n1656_o ? n1645_o : n1339_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:812:49  */
  assign n1652_o = n1575_o & n1561_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:812:49  */
  assign n1653_o = n1575_o & n1561_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:812:49  */
  assign n1655_o = n1561_o ? n1650_o : 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:812:49  */
  assign n1656_o = n1575_o & n1561_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:811:41  */
  assign n1659_o = $unsigned(m_pc) >= $unsigned(4'b0110);
  /* /home/claude/exl100/rtl/TMS5220.vhd:811:41  */
  assign n1660_o = $unsigned(m_pc) <= $unsigned(4'b1011);
  /* /home/claude/exl100/rtl/TMS5220.vhd:811:41  */
  assign n1661_o = n1659_o & n1660_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:839:94  */
  assign n1662_o = tmp_new_frame_k_idx[49:45];
  /* /home/claude/exl100/rtl/TMS5220.vhd:840:94  */
  assign n1663_o = tmp_new_frame_k_idx[44:40];
  /* /home/claude/exl100/rtl/TMS5220.vhd:841:94  */
  assign n1664_o = tmp_new_frame_k_idx[39:35];
  /* /home/claude/exl100/rtl/TMS5220.vhd:842:94  */
  assign n1665_o = tmp_new_frame_k_idx[34:30];
  /* /home/claude/exl100/rtl/TMS5220.vhd:843:94  */
  assign n1666_o = tmp_new_frame_k_idx[29:25];
  /* /home/claude/exl100/rtl/TMS5220.vhd:844:94  */
  assign n1667_o = tmp_new_frame_k_idx[24:20];
  /* /home/claude/exl100/rtl/TMS5220.vhd:845:94  */
  assign n1668_o = tmp_new_frame_k_idx[19:15];
  /* /home/claude/exl100/rtl/TMS5220.vhd:846:94  */
  assign n1669_o = tmp_new_frame_k_idx[14:10];
  /* /home/claude/exl100/rtl/TMS5220.vhd:847:94  */
  assign n1670_o = tmp_new_frame_k_idx[9:5];
  /* /home/claude/exl100/rtl/TMS5220.vhd:848:94  */
  assign n1671_o = tmp_new_frame_k_idx[4:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:832:41  */
  assign n1673_o = m_pc == 4'b1100;
  assign n1674_o = {n1673_o, n1661_o, n1559_o, n1456_o, n1411_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1675_o = n1335_o;
      5'b01000: n1675_o = n1646_o;
      5'b00100: n1675_o = n1544_o;
      5'b00010: n1675_o = n1438_o;
      5'b00001: n1675_o = n1401_o;
      default: n1675_o = n1335_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1676_o = tmp_new_frame_energy_idx;
      5'b01000: n1676_o = m_new_frame_energy_idx;
      5'b00100: n1676_o = m_new_frame_energy_idx;
      5'b00010: n1676_o = m_new_frame_energy_idx;
      5'b00001: n1676_o = m_new_frame_energy_idx;
      default: n1676_o = m_new_frame_energy_idx;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1677_o = tmp_new_frame_pitch_idx;
      5'b01000: n1677_o = m_new_frame_pitch_idx;
      5'b00100: n1677_o = m_new_frame_pitch_idx;
      5'b00010: n1677_o = m_new_frame_pitch_idx;
      5'b00001: n1677_o = m_new_frame_pitch_idx;
      default: n1677_o = m_new_frame_pitch_idx;
    endcase
  assign n1678_o = m_new_frame_k_idx[4:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1679_o = n1671_o;
      5'b01000: n1679_o = n1678_o;
      5'b00100: n1679_o = n1678_o;
      5'b00010: n1679_o = n1678_o;
      5'b00001: n1679_o = n1678_o;
      default: n1679_o = n1678_o;
    endcase
  assign n1680_o = m_new_frame_k_idx[9:5];
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1681_o = n1670_o;
      5'b01000: n1681_o = n1680_o;
      5'b00100: n1681_o = n1680_o;
      5'b00010: n1681_o = n1680_o;
      5'b00001: n1681_o = n1680_o;
      default: n1681_o = n1680_o;
    endcase
  assign n1682_o = m_new_frame_k_idx[14:10];
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1683_o = n1669_o;
      5'b01000: n1683_o = n1682_o;
      5'b00100: n1683_o = n1682_o;
      5'b00010: n1683_o = n1682_o;
      5'b00001: n1683_o = n1682_o;
      default: n1683_o = n1682_o;
    endcase
  assign n1684_o = m_new_frame_k_idx[19:15];
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1685_o = n1668_o;
      5'b01000: n1685_o = n1684_o;
      5'b00100: n1685_o = n1684_o;
      5'b00010: n1685_o = n1684_o;
      5'b00001: n1685_o = n1684_o;
      default: n1685_o = n1684_o;
    endcase
  assign n1686_o = m_new_frame_k_idx[24:20];
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1687_o = n1667_o;
      5'b01000: n1687_o = n1686_o;
      5'b00100: n1687_o = n1686_o;
      5'b00010: n1687_o = n1686_o;
      5'b00001: n1687_o = n1686_o;
      default: n1687_o = n1686_o;
    endcase
  assign n1688_o = m_new_frame_k_idx[29:25];
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1689_o = n1666_o;
      5'b01000: n1689_o = n1688_o;
      5'b00100: n1689_o = n1688_o;
      5'b00010: n1689_o = n1688_o;
      5'b00001: n1689_o = n1688_o;
      default: n1689_o = n1688_o;
    endcase
  assign n1690_o = m_new_frame_k_idx[34:30];
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1691_o = n1665_o;
      5'b01000: n1691_o = n1690_o;
      5'b00100: n1691_o = n1690_o;
      5'b00010: n1691_o = n1690_o;
      5'b00001: n1691_o = n1690_o;
      default: n1691_o = n1690_o;
    endcase
  assign n1692_o = m_new_frame_k_idx[39:35];
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1693_o = n1664_o;
      5'b01000: n1693_o = n1692_o;
      5'b00100: n1693_o = n1692_o;
      5'b00010: n1693_o = n1692_o;
      5'b00001: n1693_o = n1692_o;
      default: n1693_o = n1692_o;
    endcase
  assign n1694_o = m_new_frame_k_idx[44:40];
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1695_o = n1663_o;
      5'b01000: n1695_o = n1694_o;
      5'b00100: n1695_o = n1694_o;
      5'b00010: n1695_o = n1694_o;
      5'b00001: n1695_o = n1694_o;
      default: n1695_o = n1694_o;
    endcase
  assign n1696_o = m_new_frame_k_idx[49:45];
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1697_o = n1662_o;
      5'b01000: n1697_o = n1696_o;
      5'b00100: n1697_o = n1696_o;
      5'b00010: n1697_o = n1696_o;
      5'b00001: n1697_o = n1696_o;
      default: n1697_o = n1696_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1698_o = tmp_new_frame_energy_idx;
      5'b01000: n1698_o = tmp_new_frame_energy_idx;
      5'b00100: n1698_o = tmp_new_frame_energy_idx;
      5'b00010: n1698_o = tmp_new_frame_energy_idx;
      5'b00001: n1698_o = n1402_o;
      default: n1698_o = tmp_new_frame_energy_idx;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1699_o = tmp_new_frame_pitch_idx;
      5'b01000: n1699_o = tmp_new_frame_pitch_idx;
      5'b00100: n1699_o = tmp_new_frame_pitch_idx;
      5'b00010: n1699_o = n1439_o;
      5'b00001: n1699_o = tmp_new_frame_pitch_idx;
      default: n1699_o = tmp_new_frame_pitch_idx;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1700_o = tmp_new_frame_k_idx;
      5'b01000: n1700_o = n1647_o;
      5'b00100: n1700_o = n1545_o;
      5'b00010: n1700_o = tmp_new_frame_k_idx;
      5'b00001: n1700_o = tmp_new_frame_k_idx;
      default: n1700_o = tmp_new_frame_k_idx;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1702_o = 1'b0;
      5'b01000: n1702_o = n1655_o;
      5'b00100: n1702_o = n1553_o;
      5'b00010: n1702_o = n1450_o;
      5'b00001: n1702_o = n1405_o;
      default: n1702_o = 1'b0;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1704_o = 1'b0;
      5'b01000: n1704_o = m_new_frame_voiced;
      5'b00100: n1704_o = m_new_frame_voiced;
      5'b00010: n1704_o = n1435_o;
      5'b00001: n1704_o = n1406_o;
      default: n1704_o = m_new_frame_voiced;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1706_o = 1'b0;
      5'b01000: n1706_o = m_new_frame_unvoiced;
      5'b00100: n1706_o = m_new_frame_unvoiced;
      5'b00010: n1706_o = n1437_o;
      5'b00001: n1706_o = m_new_frame_unvoiced;
      default: n1706_o = m_new_frame_unvoiced;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1707_o = m_new_frame_repeat;
      5'b01000: n1707_o = m_new_frame_repeat;
      5'b00100: n1707_o = m_new_frame_repeat;
      5'b00010: n1707_o = n1445_o;
      5'b00001: n1707_o = m_new_frame_repeat;
      default: n1707_o = m_new_frame_repeat;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1709_o = 1'b0;
      5'b01000: n1709_o = m_new_frame_zero;
      5'b00100: n1709_o = m_new_frame_zero;
      5'b00010: n1709_o = m_new_frame_zero;
      5'b00001: n1709_o = n1407_o;
      default: n1709_o = m_new_frame_zero;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1711_o = 1'b0;
      5'b01000: n1711_o = m_new_frame_stop;
      5'b00100: n1711_o = m_new_frame_stop;
      5'b00010: n1711_o = m_new_frame_stop;
      5'b00001: n1711_o = n1408_o;
      default: n1711_o = m_new_frame_stop;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:755:33  */
  always @*
    case (n1674_o)
      5'b10000: n1712_o = n1339_o;
      5'b01000: n1712_o = n1651_o;
      5'b00100: n1712_o = n1549_o;
      5'b00010: n1712_o = n1446_o;
      5'b00001: n1712_o = n1409_o;
      default: n1712_o = n1339_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:39  */
  assign n1719_o = m_fifo_ptr[6:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:39  */
  assign n1721_o = n1719_o + 7'b1111000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:855:58  */
  assign n1724_o = {24'b0, m_fifo_ptr};  //  uext
  /* /home/claude/exl100/rtl/TMS5220.vhd:855:58  */
  assign n1726_o = n1724_o - 32'b00000000000000000000000000001000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:855:47  */
  assign n1727_o = n1726_o[7:0];  // trunc
  /* /home/claude/exl100/rtl/TMS5220.vhd:852:25  */
  assign n1728_o = m_wr_pending ? n1727_o : n1335_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:852:25  */
  assign n1730_o = m_wr_pending ? 1'b0 : n1336_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:852:25  */
  assign n1731_o = m_wr_pending ? n3512_o : n1339_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:25  */
  assign n1732_o = n1371_o ? n1675_o : n1728_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:25  */
  assign n1733_o = n1371_o ? n1676_o : m_new_frame_energy_idx;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:25  */
  assign n1734_o = n1371_o ? n1677_o : m_new_frame_pitch_idx;
  assign n1735_o = {n1697_o, n1695_o, n1693_o, n1691_o, n1689_o, n1687_o, n1685_o, n1683_o, n1681_o, n1679_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:25  */
  assign n1736_o = n1371_o ? n1735_o : m_new_frame_k_idx;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:25  */
  assign n1737_o = n1371_o ? n1698_o : tmp_new_frame_energy_idx;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:25  */
  assign n1738_o = n1371_o ? n1699_o : tmp_new_frame_pitch_idx;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:25  */
  assign n1739_o = n1371_o ? n1700_o : tmp_new_frame_k_idx;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:25  */
  assign n1741_o = n1371_o ? n1702_o : 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:25  */
  assign n1742_o = n1371_o ? n1336_o : n1730_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:25  */
  assign n1743_o = n1371_o ? n1704_o : m_new_frame_voiced;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:25  */
  assign n1744_o = n1371_o ? n1706_o : m_new_frame_unvoiced;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:25  */
  assign n1745_o = n1371_o ? n1707_o : m_new_frame_repeat;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:25  */
  assign n1746_o = n1371_o ? n1709_o : m_new_frame_zero;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:25  */
  assign n1747_o = n1371_o ? n1711_o : m_new_frame_stop;
  /* /home/claude/exl100/rtl/TMS5220.vhd:753:25  */
  assign n1748_o = n1371_o ? n1712_o : n1731_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:744:25  */
  assign n1749_o = n1359_o ? n1335_o : n1732_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:744:25  */
  assign n1751_o = n1359_o ? 4'b0000 : n1733_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:744:25  */
  assign n1753_o = n1359_o ? 7'b0000000 : n1734_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:744:25  */
  assign n1755_o = n1359_o ? 50'b00000000000000000000011110111101111001110011100111 : n1736_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:744:25  */
  assign n1756_o = n1359_o ? tmp_new_frame_energy_idx : n1737_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:744:25  */
  assign n1757_o = n1359_o ? tmp_new_frame_pitch_idx : n1738_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:744:25  */
  assign n1759_o = n1359_o ? 50'b00000000000000000000011110111101111001110011100111 : n1739_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:744:25  */
  assign n1761_o = n1359_o ? 1'b0 : n1741_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:744:25  */
  assign n1763_o = n1359_o ? n1336_o : n1742_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:744:25  */
  assign n1764_o = n1359_o ? m_new_frame_voiced : n1743_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:744:25  */
  assign n1765_o = n1359_o ? m_new_frame_unvoiced : n1744_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:744:25  */
  assign n1766_o = n1359_o ? m_new_frame_repeat : n1745_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:744:25  */
  assign n1767_o = n1359_o ? m_new_frame_zero : n1746_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:744:25  */
  assign n1768_o = n1359_o ? m_new_frame_stop : n1747_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:744:25  */
  assign n1769_o = n1359_o ? n1339_o : n1748_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:277:17  */
  assign n1805_o = n168_o ? n150_o : m_ic;
  /* /home/claude/exl100/rtl/TMS5220.vhd:277:17  */
  always @(posedge m_clk)
    n1806_q <= n1805_o;
  initial
    n1806_q = 3'b000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:277:17  */
  assign n1807_o = n169_o ? n162_o : m_pc;
  /* /home/claude/exl100/rtl/TMS5220.vhd:277:17  */
  always @(posedge m_clk)
    n1808_q <= n1807_o;
  initial
    n1808_q = 4'b0000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:277:17  */
  assign n1809_o = n170_o ? n123_o : m_t;
  /* /home/claude/exl100/rtl/TMS5220.vhd:277:17  */
  always @(posedge m_clk)
    n1810_q <= n1809_o;
  initial
    n1810_q = 5'b00001;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1811_o = m_ena ? n1749_o : m_fifo_ptr;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1812_q <= n1811_o;
  initial
    n1812_q = 8'b00000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:409:17  */
  assign n1813_o = n339_o ? n335_o : m_pitch_count;
  /* /home/claude/exl100/rtl/TMS5220.vhd:409:17  */
  always @(posedge m_clk)
    n1814_q <= n1813_o;
  initial
    n1814_q = 9'b000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1815_o = m_ena ? n1751_o : m_new_frame_energy_idx;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1816_q <= n1815_o;
  initial
    n1816_q = 4'b0000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1817_o = m_ena ? n1753_o : m_new_frame_pitch_idx;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1818_q <= n1817_o;
  initial
    n1818_q = 7'b0000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1819_o = m_ena ? n1755_o : m_new_frame_k_idx;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1820_q <= n1819_o;
  initial
    n1820_q = 50'b00000000000000000000011110111101111001110011100111;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1821_o = m_ena ? n1756_o : tmp_new_frame_energy_idx;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1822_q <= n1821_o;
  initial
    n1822_q = 4'b0000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1823_o = m_ena ? n1757_o : tmp_new_frame_pitch_idx;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1824_q <= n1823_o;
  initial
    n1824_q = 7'b0000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1825_o = m_ena ? n1759_o : tmp_new_frame_k_idx;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1826_q <= n1825_o;
  initial
    n1826_q = 50'b00000000000000000000011110111101111001110011100111;
  /* /home/claude/exl100/rtl/TMS5220.vhd:588:17  */
  assign n1827_o = m_ena ? n1109_o : m_u;
  /* /home/claude/exl100/rtl/TMS5220.vhd:588:17  */
  always @(posedge m_clk)
    n1828_q <= n1827_o;
  initial
    n1828_q = 143'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:588:17  */
  assign n1829_o = m_ena ? n1111_o : m_x;
  /* /home/claude/exl100/rtl/TMS5220.vhd:588:17  */
  always @(posedge m_clk)
    n1830_q <= n1829_o;
  initial
    n1830_q = 130'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:277:17  */
  assign n1831_o = n171_o ? n131_o : m_cyca;
  /* /home/claude/exl100/rtl/TMS5220.vhd:277:17  */
  always @(posedge m_clk)
    n1832_q <= n1831_o;
  initial
    n1832_q = 1'b1;
  /* /home/claude/exl100/rtl/TMS5220.vhd:672:17  */
  assign n1833_o = m_ena ? n1184_o : m_ddis;
  /* /home/claude/exl100/rtl/TMS5220.vhd:672:17  */
  always @(posedge m_clk)
    n1834_q <= n1833_o;
  initial
    n1834_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:494:17  */
  assign n1835_o = m_ena ? n477_o : m_olde;
  /* /home/claude/exl100/rtl/TMS5220.vhd:494:17  */
  always @(posedge m_clk)
    n1836_q <= n1835_o;
  initial
    n1836_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:494:17  */
  assign n1837_o = m_ena ? n479_o : m_oldp;
  /* /home/claude/exl100/rtl/TMS5220.vhd:494:17  */
  always @(posedge m_clk)
    n1838_q <= n1837_o;
  initial
    n1838_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:433:17  */
  assign n1839_o = n366_o ? n355_o : m_rdb_clr;
  /* /home/claude/exl100/rtl/TMS5220.vhd:433:17  */
  always @(posedge m_clk)
    n1840_q <= n1839_o;
  initial
    n1840_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:641:17  */
  assign n1841_o = n1169_o ? n1158_o : m_rdb_cmd;
  /* /home/claude/exl100/rtl/TMS5220.vhd:641:17  */
  always @(posedge m_clk)
    n1842_q <= n1841_o;
  initial
    n1842_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:359:17  */
  assign n1843_o = m_ena ? n232_o : m_rdb_flag;
  /* /home/claude/exl100/rtl/TMS5220.vhd:359:17  */
  always @(posedge m_clk)
    n1844_q <= n1843_o;
  initial
    n1844_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:641:17  */
  assign n1845_o = n1170_o ? n1161_o : m_rst_cmd;
  /* /home/claude/exl100/rtl/TMS5220.vhd:641:17  */
  always @(posedge m_clk)
    n1846_q <= n1845_o;
  initial
    n1846_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:641:17  */
  assign n1847_o = n1171_o ? n1164_o : m_sxt_cmd;
  /* /home/claude/exl100/rtl/TMS5220.vhd:641:17  */
  always @(posedge m_clk)
    n1848_q <= n1847_o;
  initial
    n1848_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:433:17  */
  assign n1849_o = m_ena ? m_rsn : m_rsn_last;
  /* /home/claude/exl100/rtl/TMS5220.vhd:433:17  */
  always @(posedge m_clk)
    n1850_q <= n1849_o;
  initial
    n1850_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:478:17  */
  assign n1851_o = m_ena ? n432_o : m_spen;
  /* /home/claude/exl100/rtl/TMS5220.vhd:478:17  */
  always @(posedge m_clk)
    n1852_q <= n1851_o;
  initial
    n1852_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:327:17  */
  assign n1853_o = n195_o ? n204_o : m_t11;
  /* /home/claude/exl100/rtl/TMS5220.vhd:327:17  */
  always @(negedge m_clk)
    n1854_q <= n1853_o;
  initial
    n1854_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:519:17  */
  assign n1855_o = m_ena ? n520_o : m_talk;
  /* /home/claude/exl100/rtl/TMS5220.vhd:519:17  */
  always @(posedge m_clk)
    n1856_q <= n1855_o;
  initial
    n1856_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:372:17  */
  assign n1857_o = m_ena ? m_talk : m_talk_last;
  /* /home/claude/exl100/rtl/TMS5220.vhd:372:17  */
  always @(posedge m_clk)
    n1858_q <= n1857_o;
  initial
    n1858_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:519:17  */
  assign n1859_o = m_ena ? n522_o : m_talkd;
  /* /home/claude/exl100/rtl/TMS5220.vhd:519:17  */
  always @(posedge m_clk)
    n1860_q <= n1859_o;
  initial
    n1860_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:672:17  */
  assign n1861_o = m_ena ? m_talkd : m_talkd_last;
  /* /home/claude/exl100/rtl/TMS5220.vhd:672:17  */
  always @(posedge m_clk)
    n1862_q <= n1861_o;
  initial
    n1862_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1863_o = m_ena ? n1761_o : m_uf;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1864_q <= n1863_o;
  initial
    n1864_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1865_o = m_ena ? m_wsn : m_wsn_last;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1866_q <= n1865_o;
  initial
    n1866_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1867_o = m_ena ? n1763_o : m_wr_pending;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1868_q <= n1867_o;
  initial
    n1868_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:372:17  */
  assign n1869_o = m_ena ? m_buffer_empty : m_buffer_empty_last;
  /* /home/claude/exl100/rtl/TMS5220.vhd:372:17  */
  always @(posedge m_clk)
    n1870_q <= n1869_o;
  initial
    n1870_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:372:17  */
  assign n1871_o = m_ena ? m_buffer_low : m_buffer_low_last;
  /* /home/claude/exl100/rtl/TMS5220.vhd:372:17  */
  always @(posedge m_clk)
    n1872_q <= n1871_o;
  initial
    n1872_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:277:17  */
  assign n1873_o = n172_o ? m_cyca : m_cycb;
  /* /home/claude/exl100/rtl/TMS5220.vhd:277:17  */
  always @(posedge m_clk)
    n1874_q <= n1873_o;
  initial
    n1874_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:686:17  */
  assign n1875_o = m_ena ? n1233_o : m_inhibit;
  /* /home/claude/exl100/rtl/TMS5220.vhd:686:17  */
  always @(posedge m_clk)
    n1876_q <= n1875_o;
  initial
    n1876_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:346:17  */
  assign n1877_o = m_ena ? n222_o : m_io_ready;
  /* /home/claude/exl100/rtl/TMS5220.vhd:346:17  */
  always @(posedge m_clk)
    n1878_q <= n1877_o;
  initial
    n1878_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:372:17  */
  assign n1879_o = m_ena ? n250_o : m_irq_pin;
  /* /home/claude/exl100/rtl/TMS5220.vhd:372:17  */
  always @(posedge m_clk)
    n1880_q <= n1879_o;
  initial
    n1880_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:433:17  */
  assign n1881_o = m_ena ? n363_o : m_irq_pin_clr;
  /* /home/claude/exl100/rtl/TMS5220.vhd:433:17  */
  always @(posedge m_clk)
    n1882_q <= n1881_o;
  initial
    n1882_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1883_o = m_ena ? n1764_o : m_new_frame_voiced;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1884_q <= n1883_o;
  initial
    n1884_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1885_o = m_ena ? n1765_o : m_new_frame_unvoiced;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1886_q <= n1885_o;
  initial
    n1886_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1887_o = m_ena ? n1766_o : m_new_frame_repeat;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1888_q <= n1887_o;
  initial
    n1888_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1889_o = m_ena ? n1767_o : m_new_frame_zero;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1890_q <= n1889_o;
  initial
    n1890_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1891_o = m_ena ? n1768_o : m_new_frame_stop;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1892_q <= n1891_o;
  initial
    n1892_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:409:17  */
  assign n1893_o = n340_o ? n316_o : m_pitch_zero;
  /* /home/claude/exl100/rtl/TMS5220.vhd:409:17  */
  always @(posedge m_clk)
    n1894_q <= n1893_o;
  initial
    n1894_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:708:17  */
  assign n1895_o = m_ena ? n1294_o : m_zpar;
  /* /home/claude/exl100/rtl/TMS5220.vhd:708:17  */
  always @(posedge m_clk)
    n1896_q <= n1895_o;
  initial
    n1896_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:708:17  */
  assign n1897_o = m_ena ? n1295_o : m_uv_zpar;
  /* /home/claude/exl100/rtl/TMS5220.vhd:708:17  */
  always @(posedge m_clk)
    n1898_q <= n1897_o;
  initial
    n1898_q = 1'b0;
  /* /home/claude/exl100/rtl/TMS5220.vhd:277:17  */
  assign n1899_o = m_ena ? n112_o : phictr;
  /* /home/claude/exl100/rtl/TMS5220.vhd:277:17  */
  always @(posedge m_clk)
    n1900_q <= n1899_o;
  initial
    n1900_q = 2'b00;
  /* /home/claude/exl100/rtl/TMS5220.vhd:277:17  */
  assign n1901_o = {n190_o, n186_o, n183_o, n181_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1902_o = m_ena ? n1337_o : m_wr_reg;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1903_q <= n1902_o;
  initial
    n1903_q = 8'b00000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:433:17  */
  assign n1904_o = n369_o ? n360_o : m_dbo;
  /* /home/claude/exl100/rtl/TMS5220.vhd:433:17  */
  always @(posedge m_clk)
    n1905_q <= n1904_o;
  initial
    n1905_q = 8'b00000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:327:17  */
  assign n1906_o = n195_o ? n205_o : m_shift;
  /* /home/claude/exl100/rtl/TMS5220.vhd:327:17  */
  always @(negedge m_clk)
    n1907_q <= n1906_o;
  initial
    n1907_q = 14'b00000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:392:17  */
  assign n1908_o = m_ena ? n276_o : m_rng;
  /* /home/claude/exl100/rtl/TMS5220.vhd:392:17  */
  always @(posedge m_clk)
    n1909_q <= n1908_o;
  initial
    n1909_q = 13'b1111111111111;
  /* /home/claude/exl100/rtl/TMS5220.vhd:454:17  */
  assign n1910_o = n401_o ? n399_o : m_excitation_data;
  /* /home/claude/exl100/rtl/TMS5220.vhd:454:17  */
  always @(posedge m_clk)
    n1911_q <= n1910_o;
  initial
    n1911_q = 14'b00000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:588:17  */
  assign n1912_o = m_ena ? n1113_o : m_previous_energy;
  /* /home/claude/exl100/rtl/TMS5220.vhd:588:17  */
  always @(posedge m_clk)
    n1913_q <= n1912_o;
  initial
    n1913_q = 14'b00000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:542:17  */
  assign n1914_o = m_ena ? n759_o : m_current_energy;
  /* /home/claude/exl100/rtl/TMS5220.vhd:542:17  */
  always @(posedge m_clk)
    n1915_q <= n1914_o;
  initial
    n1915_q = 14'b00000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:542:17  */
  assign n1916_o = m_ena ? n761_o : m_current_pitch;
  /* /home/claude/exl100/rtl/TMS5220.vhd:542:17  */
  always @(posedge m_clk)
    n1917_q <= n1916_o;
  initial
    n1917_q = 14'b00000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:588:17  */
  assign n1918_o = m_ena ? n1114_o : this_sample;
  /* /home/claude/exl100/rtl/TMS5220.vhd:588:17  */
  always @(posedge m_clk)
    n1919_q <= n1918_o;
  initial
    n1919_q = 14'b00000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:542:17  */
  assign n1920_o = m_ena ? n762_o : m_current_k;
  /* /home/claude/exl100/rtl/TMS5220.vhd:542:17  */
  always @(posedge m_clk)
    n1921_q <= n1920_o;
  initial
    n1921_q = 100'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1922_o = m_ena ? n1769_o : m_fifo;
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1923_q <= n1922_o;
  initial
    n1923_q = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* /home/claude/exl100/rtl/TMS5220.vhd:75:17  */
  reg [6:0] n1924[51:0] ; // memory
  initial begin
    n1924[51] = 7'b0000000;
    n1924[50] = 7'b0000011;
    n1924[49] = 7'b0001111;
    n1924[48] = 7'b0101000;
    n1924[47] = 7'b1001100;
    n1924[46] = 7'b1101100;
    n1924[45] = 7'b1110001;
    n1924[44] = 7'b1010000;
    n1924[43] = 7'b0100101;
    n1924[42] = 7'b0100110;
    n1924[41] = 7'b1001100;
    n1924[40] = 7'b1000100;
    n1924[39] = 7'b0011010;
    n1924[38] = 7'b0110010;
    n1924[37] = 7'b0111011;
    n1924[36] = 7'b0010011;
    n1924[35] = 7'b0110111;
    n1924[34] = 7'b0011010;
    n1924[33] = 7'b0100101;
    n1924[32] = 7'b0011111;
    n1924[31] = 7'b0011101;
    n1924[30] = 7'b0000000;
    n1924[29] = 7'b0000000;
    n1924[28] = 7'b0000000;
    n1924[27] = 7'b0000000;
    n1924[26] = 7'b0000000;
    n1924[25] = 7'b0000000;
    n1924[24] = 7'b0000000;
    n1924[23] = 7'b0000000;
    n1924[22] = 7'b0000000;
    n1924[21] = 7'b0000000;
    n1924[20] = 7'b0000000;
    n1924[19] = 7'b0000000;
    n1924[18] = 7'b0000000;
    n1924[17] = 7'b0000000;
    n1924[16] = 7'b0000000;
    n1924[15] = 7'b0000000;
    n1924[14] = 7'b0000000;
    n1924[13] = 7'b0000000;
    n1924[12] = 7'b0000000;
    n1924[11] = 7'b0000000;
    n1924[10] = 7'b0000000;
    n1924[9] = 7'b0000000;
    n1924[8] = 7'b0000000;
    n1924[7] = 7'b0000000;
    n1924[6] = 7'b0000000;
    n1924[5] = 7'b0000000;
    n1924[4] = 7'b0000000;
    n1924[3] = 7'b0000000;
    n1924[2] = 7'b0000000;
    n1924[1] = 7'b0000000;
    n1924[0] = 7'b0000000;
    end
  assign n1925_data = n1924[n392_o];
  /* /home/claude/exl100/rtl/TMS5220.vhd:468:81  */
  /* /home/claude/exl100/rtl/TMS5220.vhd:468:80  */
  reg [6:0] n1926[15:0] ; // memory
  initial begin
    n1926[15] = 7'b0000000;
    n1926[14] = 7'b0000001;
    n1926[13] = 7'b0000010;
    n1926[12] = 7'b0000011;
    n1926[11] = 7'b0000100;
    n1926[10] = 7'b0000110;
    n1926[9] = 7'b0001000;
    n1926[8] = 7'b0001011;
    n1926[7] = 7'b0010000;
    n1926[6] = 7'b0010111;
    n1926[5] = 7'b0100001;
    n1926[4] = 7'b0101111;
    n1926[3] = 7'b0111111;
    n1926[2] = 7'b1010101;
    n1926[1] = 7'b1110010;
    n1926[0] = 7'b0000000;
    end
  assign n1927_data = n1926[n545_o];
  /* /home/claude/exl100/rtl/TMS5220.vhd:555:102  */
  /* /home/claude/exl100/rtl/TMS5220.vhd:555:101  */
  reg [7:0] n1928[63:0] ; // memory
  initial begin
    n1928[63] = 8'b00000000;
    n1928[62] = 8'b00001111;
    n1928[61] = 8'b00010000;
    n1928[60] = 8'b00010001;
    n1928[59] = 8'b00010010;
    n1928[58] = 8'b00010011;
    n1928[57] = 8'b00010100;
    n1928[56] = 8'b00010101;
    n1928[55] = 8'b00010110;
    n1928[54] = 8'b00010111;
    n1928[53] = 8'b00011000;
    n1928[52] = 8'b00011001;
    n1928[51] = 8'b00011010;
    n1928[50] = 8'b00011011;
    n1928[49] = 8'b00011100;
    n1928[48] = 8'b00011101;
    n1928[47] = 8'b00011110;
    n1928[46] = 8'b00011111;
    n1928[45] = 8'b00100000;
    n1928[44] = 8'b00100001;
    n1928[43] = 8'b00100010;
    n1928[42] = 8'b00100011;
    n1928[41] = 8'b00100100;
    n1928[40] = 8'b00100101;
    n1928[39] = 8'b00100110;
    n1928[38] = 8'b00100111;
    n1928[37] = 8'b00101000;
    n1928[36] = 8'b00101001;
    n1928[35] = 8'b00101010;
    n1928[34] = 8'b00101100;
    n1928[33] = 8'b00101110;
    n1928[32] = 8'b00110000;
    n1928[31] = 8'b00110010;
    n1928[30] = 8'b00110100;
    n1928[29] = 8'b00110101;
    n1928[28] = 8'b00111000;
    n1928[27] = 8'b00111010;
    n1928[26] = 8'b00111100;
    n1928[25] = 8'b00111110;
    n1928[24] = 8'b01000001;
    n1928[23] = 8'b01000100;
    n1928[22] = 8'b01000110;
    n1928[21] = 8'b01001000;
    n1928[20] = 8'b01001100;
    n1928[19] = 8'b01001110;
    n1928[18] = 8'b01010000;
    n1928[17] = 8'b01010100;
    n1928[16] = 8'b01010110;
    n1928[15] = 8'b01011011;
    n1928[14] = 8'b01011110;
    n1928[13] = 8'b01100010;
    n1928[12] = 8'b01100101;
    n1928[11] = 8'b01101001;
    n1928[10] = 8'b01101101;
    n1928[9] = 8'b01110010;
    n1928[8] = 8'b01110110;
    n1928[7] = 8'b01111010;
    n1928[6] = 8'b01111111;
    n1928[5] = 8'b10000100;
    n1928[4] = 8'b10001001;
    n1928[3] = 8'b10001110;
    n1928[2] = 8'b10010100;
    n1928[1] = 8'b10011001;
    n1928[0] = 8'b10011111;
    end
  assign n1929_data = n1928[n576_o];
  /* /home/claude/exl100/rtl/TMS5220.vhd:562:101  */
  /* /home/claude/exl100/rtl/TMS5220.vhd:562:100  */
  reg [9:0] n1930[319:0] ; // memory
  initial begin
    n1930[319] = 10'b1000001011;
    n1930[318] = 10'b1000001110;
    n1930[317] = 10'b1000001111;
    n1930[316] = 10'b1000010001;
    n1930[315] = 10'b1000010011;
    n1930[314] = 10'b1000010101;
    n1930[313] = 10'b1000011000;
    n1930[312] = 10'b1000011110;
    n1930[311] = 10'b1000100010;
    n1930[310] = 10'b1000100110;
    n1930[309] = 10'b1000101011;
    n1930[308] = 10'b1000110000;
    n1930[307] = 10'b1000110101;
    n1930[306] = 10'b1000111100;
    n1930[305] = 10'b1001000011;
    n1930[304] = 10'b1001001011;
    n1930[303] = 10'b1001100100;
    n1930[302] = 10'b1010000100;
    n1930[301] = 10'b1010101101;
    n1930[300] = 10'b1011100000;
    n1930[299] = 10'b1100011101;
    n1930[298] = 10'b1101100010;
    n1930[297] = 10'b1110101111;
    n1930[296] = 10'b1111111111;
    n1930[295] = 10'b0001010000;
    n1930[294] = 10'b0010011101;
    n1930[293] = 10'b0011100010;
    n1930[292] = 10'b0100011111;
    n1930[291] = 10'b0101010001;
    n1930[290] = 10'b0101111011;
    n1930[289] = 10'b0110011011;
    n1930[288] = 10'b0110110100;
    n1930[287] = 10'b1010111000;
    n1930[286] = 10'b1011010001;
    n1930[285] = 10'b1011101110;
    n1930[284] = 10'b1100001100;
    n1930[283] = 10'b1100101101;
    n1930[282] = 10'b1101010001;
    n1930[281] = 10'b1101110110;
    n1930[280] = 10'b1110011101;
    n1930[279] = 10'b1111000101;
    n1930[278] = 10'b1111101110;
    n1930[277] = 10'b0000011000;
    n1930[276] = 10'b0001000000;
    n1930[275] = 10'b0001101001;
    n1930[274] = 10'b0010001111;
    n1930[273] = 10'b0010110100;
    n1930[272] = 10'b0011010111;
    n1930[271] = 10'b0011111000;
    n1930[270] = 10'b0100010110;
    n1930[269] = 10'b0100110010;
    n1930[268] = 10'b0101001011;
    n1930[267] = 10'b0101100010;
    n1930[266] = 10'b0101110110;
    n1930[265] = 10'b0110001000;
    n1930[264] = 10'b0110011000;
    n1930[263] = 10'b0110100110;
    n1930[262] = 10'b0110110011;
    n1930[261] = 10'b0110111101;
    n1930[260] = 10'b0111000111;
    n1930[259] = 10'b0111001111;
    n1930[258] = 10'b0111010110;
    n1930[257] = 10'b0111011100;
    n1930[256] = 10'b0111111010;
    n1930[255] = 10'b1001000111;
    n1930[254] = 10'b1001111101;
    n1930[253] = 10'b1010110011;
    n1930[252] = 10'b1011101001;
    n1930[251] = 10'b1100011111;
    n1930[250] = 10'b1101010101;
    n1930[249] = 10'b1110001011;
    n1930[248] = 10'b1111000001;
    n1930[247] = 10'b1111110111;
    n1930[246] = 10'b0000101101;
    n1930[245] = 10'b0001100010;
    n1930[244] = 10'b0010011000;
    n1930[243] = 10'b0011001110;
    n1930[242] = 10'b0100000100;
    n1930[241] = 10'b0100111010;
    n1930[240] = 10'b0101110000;
    n1930[239] = 10'b0000000000;
    n1930[238] = 10'b0000000000;
    n1930[237] = 10'b0000000000;
    n1930[236] = 10'b0000000000;
    n1930[235] = 10'b0000000000;
    n1930[234] = 10'b0000000000;
    n1930[233] = 10'b0000000000;
    n1930[232] = 10'b0000000000;
    n1930[231] = 10'b0000000000;
    n1930[230] = 10'b0000000000;
    n1930[229] = 10'b0000000000;
    n1930[228] = 10'b0000000000;
    n1930[227] = 10'b0000000000;
    n1930[226] = 10'b0000000000;
    n1930[225] = 10'b0000000000;
    n1930[224] = 10'b0000000000;
    n1930[223] = 10'b1010111000;
    n1930[222] = 10'b1011101111;
    n1930[221] = 10'b1100100111;
    n1930[220] = 10'b1101011111;
    n1930[219] = 10'b1110010110;
    n1930[218] = 10'b1111001110;
    n1930[217] = 10'b0000000101;
    n1930[216] = 10'b0000111101;
    n1930[215] = 10'b0001110100;
    n1930[214] = 10'b0010101100;
    n1930[213] = 10'b0011100100;
    n1930[212] = 10'b0100011011;
    n1930[211] = 10'b0101010011;
    n1930[210] = 10'b0110001010;
    n1930[209] = 10'b0111000010;
    n1930[208] = 10'b0111111010;
    n1930[207] = 10'b0000000000;
    n1930[206] = 10'b0000000000;
    n1930[205] = 10'b0000000000;
    n1930[204] = 10'b0000000000;
    n1930[203] = 10'b0000000000;
    n1930[202] = 10'b0000000000;
    n1930[201] = 10'b0000000000;
    n1930[200] = 10'b0000000000;
    n1930[199] = 10'b0000000000;
    n1930[198] = 10'b0000000000;
    n1930[197] = 10'b0000000000;
    n1930[196] = 10'b0000000000;
    n1930[195] = 10'b0000000000;
    n1930[194] = 10'b0000000000;
    n1930[193] = 10'b0000000000;
    n1930[192] = 10'b0000000000;
    n1930[191] = 10'b1010111000;
    n1930[190] = 10'b1011100110;
    n1930[189] = 10'b1100010101;
    n1930[188] = 10'b1101000011;
    n1930[187] = 10'b1101110010;
    n1930[186] = 10'b1110100000;
    n1930[185] = 10'b1111001110;
    n1930[184] = 10'b1111111101;
    n1930[183] = 10'b0000101011;
    n1930[182] = 10'b0001011010;
    n1930[181] = 10'b0010001000;
    n1930[180] = 10'b0010110110;
    n1930[179] = 10'b0011100101;
    n1930[178] = 10'b0100010011;
    n1930[177] = 10'b0101000010;
    n1930[176] = 10'b0101110000;
    n1930[175] = 10'b0000000000;
    n1930[174] = 10'b0000000000;
    n1930[173] = 10'b0000000000;
    n1930[172] = 10'b0000000000;
    n1930[171] = 10'b0000000000;
    n1930[170] = 10'b0000000000;
    n1930[169] = 10'b0000000000;
    n1930[168] = 10'b0000000000;
    n1930[167] = 10'b0000000000;
    n1930[166] = 10'b0000000000;
    n1930[165] = 10'b0000000000;
    n1930[164] = 10'b0000000000;
    n1930[163] = 10'b0000000000;
    n1930[162] = 10'b0000000000;
    n1930[161] = 10'b0000000000;
    n1930[160] = 10'b0000000000;
    n1930[159] = 10'b1100000000;
    n1930[158] = 10'b1100101100;
    n1930[157] = 10'b1101011000;
    n1930[156] = 10'b1110000101;
    n1930[155] = 10'b1110110001;
    n1930[154] = 10'b1111011101;
    n1930[153] = 10'b0000001010;
    n1930[152] = 10'b0000110110;
    n1930[151] = 10'b0001100010;
    n1930[150] = 10'b0010001111;
    n1930[149] = 10'b0010111011;
    n1930[148] = 10'b0011101000;
    n1930[147] = 10'b0100010100;
    n1930[146] = 10'b0101000000;
    n1930[145] = 10'b0101101101;
    n1930[144] = 10'b0110011001;
    n1930[143] = 10'b0000000000;
    n1930[142] = 10'b0000000000;
    n1930[141] = 10'b0000000000;
    n1930[140] = 10'b0000000000;
    n1930[139] = 10'b0000000000;
    n1930[138] = 10'b0000000000;
    n1930[137] = 10'b0000000000;
    n1930[136] = 10'b0000000000;
    n1930[135] = 10'b0000000000;
    n1930[134] = 10'b0000000000;
    n1930[133] = 10'b0000000000;
    n1930[132] = 10'b0000000000;
    n1930[131] = 10'b0000000000;
    n1930[130] = 10'b0000000000;
    n1930[129] = 10'b0000000000;
    n1930[128] = 10'b0000000000;
    n1930[127] = 10'b1011001100;
    n1930[126] = 10'b1011111100;
    n1930[125] = 10'b1100101100;
    n1930[124] = 10'b1101011100;
    n1930[123] = 10'b1110001011;
    n1930[122] = 10'b1110111011;
    n1930[121] = 10'b1111101011;
    n1930[120] = 10'b0000011011;
    n1930[119] = 10'b0001001011;
    n1930[118] = 10'b0001111010;
    n1930[117] = 10'b0010101010;
    n1930[116] = 10'b0011011010;
    n1930[115] = 10'b0100001010;
    n1930[114] = 10'b0100111010;
    n1930[113] = 10'b0101101001;
    n1930[112] = 10'b0110011001;
    n1930[111] = 10'b0000000000;
    n1930[110] = 10'b0000000000;
    n1930[109] = 10'b0000000000;
    n1930[108] = 10'b0000000000;
    n1930[107] = 10'b0000000000;
    n1930[106] = 10'b0000000000;
    n1930[105] = 10'b0000000000;
    n1930[104] = 10'b0000000000;
    n1930[103] = 10'b0000000000;
    n1930[102] = 10'b0000000000;
    n1930[101] = 10'b0000000000;
    n1930[100] = 10'b0000000000;
    n1930[99] = 10'b0000000000;
    n1930[98] = 10'b0000000000;
    n1930[97] = 10'b0000000000;
    n1930[96] = 10'b0000000000;
    n1930[95] = 10'b1100000000;
    n1930[94] = 10'b1101011111;
    n1930[93] = 10'b1110111110;
    n1930[92] = 10'b0000011101;
    n1930[91] = 10'b0001111100;
    n1930[90] = 10'b0011011011;
    n1930[89] = 10'b0100111010;
    n1930[88] = 10'b0110011001;
    n1930[87] = 10'b0000000000;
    n1930[86] = 10'b0000000000;
    n1930[85] = 10'b0000000000;
    n1930[84] = 10'b0000000000;
    n1930[83] = 10'b0000000000;
    n1930[82] = 10'b0000000000;
    n1930[81] = 10'b0000000000;
    n1930[80] = 10'b0000000000;
    n1930[79] = 10'b0000000000;
    n1930[78] = 10'b0000000000;
    n1930[77] = 10'b0000000000;
    n1930[76] = 10'b0000000000;
    n1930[75] = 10'b0000000000;
    n1930[74] = 10'b0000000000;
    n1930[73] = 10'b0000000000;
    n1930[72] = 10'b0000000000;
    n1930[71] = 10'b0000000000;
    n1930[70] = 10'b0000000000;
    n1930[69] = 10'b0000000000;
    n1930[68] = 10'b0000000000;
    n1930[67] = 10'b0000000000;
    n1930[66] = 10'b0000000000;
    n1930[65] = 10'b0000000000;
    n1930[64] = 10'b0000000000;
    n1930[63] = 10'b1100000000;
    n1930[62] = 10'b1101010000;
    n1930[61] = 10'b1110100000;
    n1930[60] = 10'b1111110001;
    n1930[59] = 10'b0001000001;
    n1930[58] = 10'b0010010010;
    n1930[57] = 10'b0011100010;
    n1930[56] = 10'b0100110011;
    n1930[55] = 10'b0000000000;
    n1930[54] = 10'b0000000000;
    n1930[53] = 10'b0000000000;
    n1930[52] = 10'b0000000000;
    n1930[51] = 10'b0000000000;
    n1930[50] = 10'b0000000000;
    n1930[49] = 10'b0000000000;
    n1930[48] = 10'b0000000000;
    n1930[47] = 10'b0000000000;
    n1930[46] = 10'b0000000000;
    n1930[45] = 10'b0000000000;
    n1930[44] = 10'b0000000000;
    n1930[43] = 10'b0000000000;
    n1930[42] = 10'b0000000000;
    n1930[41] = 10'b0000000000;
    n1930[40] = 10'b0000000000;
    n1930[39] = 10'b0000000000;
    n1930[38] = 10'b0000000000;
    n1930[37] = 10'b0000000000;
    n1930[36] = 10'b0000000000;
    n1930[35] = 10'b0000000000;
    n1930[34] = 10'b0000000000;
    n1930[33] = 10'b0000000000;
    n1930[32] = 10'b0000000000;
    n1930[31] = 10'b1100110011;
    n1930[30] = 10'b1101111100;
    n1930[29] = 10'b1111000101;
    n1930[28] = 10'b0000001110;
    n1930[27] = 10'b0001010111;
    n1930[26] = 10'b0010100000;
    n1930[25] = 10'b0011101010;
    n1930[24] = 10'b0100110011;
    n1930[23] = 10'b0000000000;
    n1930[22] = 10'b0000000000;
    n1930[21] = 10'b0000000000;
    n1930[20] = 10'b0000000000;
    n1930[19] = 10'b0000000000;
    n1930[18] = 10'b0000000000;
    n1930[17] = 10'b0000000000;
    n1930[16] = 10'b0000000000;
    n1930[15] = 10'b0000000000;
    n1930[14] = 10'b0000000000;
    n1930[13] = 10'b0000000000;
    n1930[12] = 10'b0000000000;
    n1930[11] = 10'b0000000000;
    n1930[10] = 10'b0000000000;
    n1930[9] = 10'b0000000000;
    n1930[8] = 10'b0000000000;
    n1930[7] = 10'b0000000000;
    n1930[6] = 10'b0000000000;
    n1930[5] = 10'b0000000000;
    n1930[4] = 10'b0000000000;
    n1930[3] = 10'b0000000000;
    n1930[2] = 10'b0000000000;
    n1930[1] = 10'b0000000000;
    n1930[0] = 10'b0000000000;
    end
  assign n1932_data = n1930[n1931_o];
  /* /home/claude/exl100/rtl/TMS5220.vhd:74:17  */
  assign n1931_o = {n636_o, n629_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:125  */
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:97  */
  reg [9:0] n1933[319:0] ; // memory
  initial begin
    n1933[319] = 10'b1000001011;
    n1933[318] = 10'b1000001110;
    n1933[317] = 10'b1000001111;
    n1933[316] = 10'b1000010001;
    n1933[315] = 10'b1000010011;
    n1933[314] = 10'b1000010101;
    n1933[313] = 10'b1000011000;
    n1933[312] = 10'b1000011110;
    n1933[311] = 10'b1000100010;
    n1933[310] = 10'b1000100110;
    n1933[309] = 10'b1000101011;
    n1933[308] = 10'b1000110000;
    n1933[307] = 10'b1000110101;
    n1933[306] = 10'b1000111100;
    n1933[305] = 10'b1001000011;
    n1933[304] = 10'b1001001011;
    n1933[303] = 10'b1001100100;
    n1933[302] = 10'b1010000100;
    n1933[301] = 10'b1010101101;
    n1933[300] = 10'b1011100000;
    n1933[299] = 10'b1100011101;
    n1933[298] = 10'b1101100010;
    n1933[297] = 10'b1110101111;
    n1933[296] = 10'b1111111111;
    n1933[295] = 10'b0001010000;
    n1933[294] = 10'b0010011101;
    n1933[293] = 10'b0011100010;
    n1933[292] = 10'b0100011111;
    n1933[291] = 10'b0101010001;
    n1933[290] = 10'b0101111011;
    n1933[289] = 10'b0110011011;
    n1933[288] = 10'b0110110100;
    n1933[287] = 10'b1010111000;
    n1933[286] = 10'b1011010001;
    n1933[285] = 10'b1011101110;
    n1933[284] = 10'b1100001100;
    n1933[283] = 10'b1100101101;
    n1933[282] = 10'b1101010001;
    n1933[281] = 10'b1101110110;
    n1933[280] = 10'b1110011101;
    n1933[279] = 10'b1111000101;
    n1933[278] = 10'b1111101110;
    n1933[277] = 10'b0000011000;
    n1933[276] = 10'b0001000000;
    n1933[275] = 10'b0001101001;
    n1933[274] = 10'b0010001111;
    n1933[273] = 10'b0010110100;
    n1933[272] = 10'b0011010111;
    n1933[271] = 10'b0011111000;
    n1933[270] = 10'b0100010110;
    n1933[269] = 10'b0100110010;
    n1933[268] = 10'b0101001011;
    n1933[267] = 10'b0101100010;
    n1933[266] = 10'b0101110110;
    n1933[265] = 10'b0110001000;
    n1933[264] = 10'b0110011000;
    n1933[263] = 10'b0110100110;
    n1933[262] = 10'b0110110011;
    n1933[261] = 10'b0110111101;
    n1933[260] = 10'b0111000111;
    n1933[259] = 10'b0111001111;
    n1933[258] = 10'b0111010110;
    n1933[257] = 10'b0111011100;
    n1933[256] = 10'b0111111010;
    n1933[255] = 10'b1001000111;
    n1933[254] = 10'b1001111101;
    n1933[253] = 10'b1010110011;
    n1933[252] = 10'b1011101001;
    n1933[251] = 10'b1100011111;
    n1933[250] = 10'b1101010101;
    n1933[249] = 10'b1110001011;
    n1933[248] = 10'b1111000001;
    n1933[247] = 10'b1111110111;
    n1933[246] = 10'b0000101101;
    n1933[245] = 10'b0001100010;
    n1933[244] = 10'b0010011000;
    n1933[243] = 10'b0011001110;
    n1933[242] = 10'b0100000100;
    n1933[241] = 10'b0100111010;
    n1933[240] = 10'b0101110000;
    n1933[239] = 10'b0000000000;
    n1933[238] = 10'b0000000000;
    n1933[237] = 10'b0000000000;
    n1933[236] = 10'b0000000000;
    n1933[235] = 10'b0000000000;
    n1933[234] = 10'b0000000000;
    n1933[233] = 10'b0000000000;
    n1933[232] = 10'b0000000000;
    n1933[231] = 10'b0000000000;
    n1933[230] = 10'b0000000000;
    n1933[229] = 10'b0000000000;
    n1933[228] = 10'b0000000000;
    n1933[227] = 10'b0000000000;
    n1933[226] = 10'b0000000000;
    n1933[225] = 10'b0000000000;
    n1933[224] = 10'b0000000000;
    n1933[223] = 10'b1010111000;
    n1933[222] = 10'b1011101111;
    n1933[221] = 10'b1100100111;
    n1933[220] = 10'b1101011111;
    n1933[219] = 10'b1110010110;
    n1933[218] = 10'b1111001110;
    n1933[217] = 10'b0000000101;
    n1933[216] = 10'b0000111101;
    n1933[215] = 10'b0001110100;
    n1933[214] = 10'b0010101100;
    n1933[213] = 10'b0011100100;
    n1933[212] = 10'b0100011011;
    n1933[211] = 10'b0101010011;
    n1933[210] = 10'b0110001010;
    n1933[209] = 10'b0111000010;
    n1933[208] = 10'b0111111010;
    n1933[207] = 10'b0000000000;
    n1933[206] = 10'b0000000000;
    n1933[205] = 10'b0000000000;
    n1933[204] = 10'b0000000000;
    n1933[203] = 10'b0000000000;
    n1933[202] = 10'b0000000000;
    n1933[201] = 10'b0000000000;
    n1933[200] = 10'b0000000000;
    n1933[199] = 10'b0000000000;
    n1933[198] = 10'b0000000000;
    n1933[197] = 10'b0000000000;
    n1933[196] = 10'b0000000000;
    n1933[195] = 10'b0000000000;
    n1933[194] = 10'b0000000000;
    n1933[193] = 10'b0000000000;
    n1933[192] = 10'b0000000000;
    n1933[191] = 10'b1010111000;
    n1933[190] = 10'b1011100110;
    n1933[189] = 10'b1100010101;
    n1933[188] = 10'b1101000011;
    n1933[187] = 10'b1101110010;
    n1933[186] = 10'b1110100000;
    n1933[185] = 10'b1111001110;
    n1933[184] = 10'b1111111101;
    n1933[183] = 10'b0000101011;
    n1933[182] = 10'b0001011010;
    n1933[181] = 10'b0010001000;
    n1933[180] = 10'b0010110110;
    n1933[179] = 10'b0011100101;
    n1933[178] = 10'b0100010011;
    n1933[177] = 10'b0101000010;
    n1933[176] = 10'b0101110000;
    n1933[175] = 10'b0000000000;
    n1933[174] = 10'b0000000000;
    n1933[173] = 10'b0000000000;
    n1933[172] = 10'b0000000000;
    n1933[171] = 10'b0000000000;
    n1933[170] = 10'b0000000000;
    n1933[169] = 10'b0000000000;
    n1933[168] = 10'b0000000000;
    n1933[167] = 10'b0000000000;
    n1933[166] = 10'b0000000000;
    n1933[165] = 10'b0000000000;
    n1933[164] = 10'b0000000000;
    n1933[163] = 10'b0000000000;
    n1933[162] = 10'b0000000000;
    n1933[161] = 10'b0000000000;
    n1933[160] = 10'b0000000000;
    n1933[159] = 10'b1100000000;
    n1933[158] = 10'b1100101100;
    n1933[157] = 10'b1101011000;
    n1933[156] = 10'b1110000101;
    n1933[155] = 10'b1110110001;
    n1933[154] = 10'b1111011101;
    n1933[153] = 10'b0000001010;
    n1933[152] = 10'b0000110110;
    n1933[151] = 10'b0001100010;
    n1933[150] = 10'b0010001111;
    n1933[149] = 10'b0010111011;
    n1933[148] = 10'b0011101000;
    n1933[147] = 10'b0100010100;
    n1933[146] = 10'b0101000000;
    n1933[145] = 10'b0101101101;
    n1933[144] = 10'b0110011001;
    n1933[143] = 10'b0000000000;
    n1933[142] = 10'b0000000000;
    n1933[141] = 10'b0000000000;
    n1933[140] = 10'b0000000000;
    n1933[139] = 10'b0000000000;
    n1933[138] = 10'b0000000000;
    n1933[137] = 10'b0000000000;
    n1933[136] = 10'b0000000000;
    n1933[135] = 10'b0000000000;
    n1933[134] = 10'b0000000000;
    n1933[133] = 10'b0000000000;
    n1933[132] = 10'b0000000000;
    n1933[131] = 10'b0000000000;
    n1933[130] = 10'b0000000000;
    n1933[129] = 10'b0000000000;
    n1933[128] = 10'b0000000000;
    n1933[127] = 10'b1011001100;
    n1933[126] = 10'b1011111100;
    n1933[125] = 10'b1100101100;
    n1933[124] = 10'b1101011100;
    n1933[123] = 10'b1110001011;
    n1933[122] = 10'b1110111011;
    n1933[121] = 10'b1111101011;
    n1933[120] = 10'b0000011011;
    n1933[119] = 10'b0001001011;
    n1933[118] = 10'b0001111010;
    n1933[117] = 10'b0010101010;
    n1933[116] = 10'b0011011010;
    n1933[115] = 10'b0100001010;
    n1933[114] = 10'b0100111010;
    n1933[113] = 10'b0101101001;
    n1933[112] = 10'b0110011001;
    n1933[111] = 10'b0000000000;
    n1933[110] = 10'b0000000000;
    n1933[109] = 10'b0000000000;
    n1933[108] = 10'b0000000000;
    n1933[107] = 10'b0000000000;
    n1933[106] = 10'b0000000000;
    n1933[105] = 10'b0000000000;
    n1933[104] = 10'b0000000000;
    n1933[103] = 10'b0000000000;
    n1933[102] = 10'b0000000000;
    n1933[101] = 10'b0000000000;
    n1933[100] = 10'b0000000000;
    n1933[99] = 10'b0000000000;
    n1933[98] = 10'b0000000000;
    n1933[97] = 10'b0000000000;
    n1933[96] = 10'b0000000000;
    n1933[95] = 10'b1100000000;
    n1933[94] = 10'b1101011111;
    n1933[93] = 10'b1110111110;
    n1933[92] = 10'b0000011101;
    n1933[91] = 10'b0001111100;
    n1933[90] = 10'b0011011011;
    n1933[89] = 10'b0100111010;
    n1933[88] = 10'b0110011001;
    n1933[87] = 10'b0000000000;
    n1933[86] = 10'b0000000000;
    n1933[85] = 10'b0000000000;
    n1933[84] = 10'b0000000000;
    n1933[83] = 10'b0000000000;
    n1933[82] = 10'b0000000000;
    n1933[81] = 10'b0000000000;
    n1933[80] = 10'b0000000000;
    n1933[79] = 10'b0000000000;
    n1933[78] = 10'b0000000000;
    n1933[77] = 10'b0000000000;
    n1933[76] = 10'b0000000000;
    n1933[75] = 10'b0000000000;
    n1933[74] = 10'b0000000000;
    n1933[73] = 10'b0000000000;
    n1933[72] = 10'b0000000000;
    n1933[71] = 10'b0000000000;
    n1933[70] = 10'b0000000000;
    n1933[69] = 10'b0000000000;
    n1933[68] = 10'b0000000000;
    n1933[67] = 10'b0000000000;
    n1933[66] = 10'b0000000000;
    n1933[65] = 10'b0000000000;
    n1933[64] = 10'b0000000000;
    n1933[63] = 10'b1100000000;
    n1933[62] = 10'b1101010000;
    n1933[61] = 10'b1110100000;
    n1933[60] = 10'b1111110001;
    n1933[59] = 10'b0001000001;
    n1933[58] = 10'b0010010010;
    n1933[57] = 10'b0011100010;
    n1933[56] = 10'b0100110011;
    n1933[55] = 10'b0000000000;
    n1933[54] = 10'b0000000000;
    n1933[53] = 10'b0000000000;
    n1933[52] = 10'b0000000000;
    n1933[51] = 10'b0000000000;
    n1933[50] = 10'b0000000000;
    n1933[49] = 10'b0000000000;
    n1933[48] = 10'b0000000000;
    n1933[47] = 10'b0000000000;
    n1933[46] = 10'b0000000000;
    n1933[45] = 10'b0000000000;
    n1933[44] = 10'b0000000000;
    n1933[43] = 10'b0000000000;
    n1933[42] = 10'b0000000000;
    n1933[41] = 10'b0000000000;
    n1933[40] = 10'b0000000000;
    n1933[39] = 10'b0000000000;
    n1933[38] = 10'b0000000000;
    n1933[37] = 10'b0000000000;
    n1933[36] = 10'b0000000000;
    n1933[35] = 10'b0000000000;
    n1933[34] = 10'b0000000000;
    n1933[33] = 10'b0000000000;
    n1933[32] = 10'b0000000000;
    n1933[31] = 10'b1100110011;
    n1933[30] = 10'b1101111100;
    n1933[29] = 10'b1111000101;
    n1933[28] = 10'b0000001110;
    n1933[27] = 10'b0001010111;
    n1933[26] = 10'b0010100000;
    n1933[25] = 10'b0011101010;
    n1933[24] = 10'b0100110011;
    n1933[23] = 10'b0000000000;
    n1933[22] = 10'b0000000000;
    n1933[21] = 10'b0000000000;
    n1933[20] = 10'b0000000000;
    n1933[19] = 10'b0000000000;
    n1933[18] = 10'b0000000000;
    n1933[17] = 10'b0000000000;
    n1933[16] = 10'b0000000000;
    n1933[15] = 10'b0000000000;
    n1933[14] = 10'b0000000000;
    n1933[13] = 10'b0000000000;
    n1933[12] = 10'b0000000000;
    n1933[11] = 10'b0000000000;
    n1933[10] = 10'b0000000000;
    n1933[9] = 10'b0000000000;
    n1933[8] = 10'b0000000000;
    n1933[7] = 10'b0000000000;
    n1933[6] = 10'b0000000000;
    n1933[5] = 10'b0000000000;
    n1933[4] = 10'b0000000000;
    n1933[3] = 10'b0000000000;
    n1933[2] = 10'b0000000000;
    n1933[1] = 10'b0000000000;
    n1933[0] = 10'b0000000000;
    end
  assign n1935_data = n1933[n1934_o];
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:103  */
  assign n1934_o = {n716_o, n709_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:133  */
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:105  */
  assign n1936_o = n556_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:111  */
  assign n1937_o = n556_o[3:2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:111  */
  assign n1938_o = n556_o[5:4];
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:103  */
  assign n1939_o = n556_o[7:6];
  /* /home/claude/exl100/rtl/TMS5220.vhd:73:17  */
  assign n1940_o = n556_o[9:8];
  /* /home/claude/exl100/rtl/TMS5220.vhd:72:17  */
  assign n1941_o = n556_o[11:10];
  /* /home/claude/exl100/rtl/TMS5220.vhd:70:17  */
  assign n1942_o = n556_o[13:12];
  /* /home/claude/exl100/rtl/TMS5220.vhd:69:17  */
  assign n1943_o = n556_o[15:14];
  /* /home/claude/exl100/rtl/TMS5220.vhd:555:162  */
  assign n1944_o = n554_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:555:162  */
  always @*
    case (n1944_o)
      2'b00: n1945_o = n1936_o;
      2'b01: n1945_o = n1937_o;
      2'b10: n1945_o = n1938_o;
      2'b11: n1945_o = n1939_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:555:162  */
  assign n1946_o = n554_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:555:162  */
  always @*
    case (n1946_o)
      2'b00: n1947_o = n1940_o;
      2'b01: n1947_o = n1941_o;
      2'b10: n1947_o = n1942_o;
      2'b11: n1947_o = n1943_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:555:162  */
  assign n1948_o = n554_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:555:162  */
  assign n1949_o = n1948_o ? n1947_o : n1945_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:555:162  */
  assign n1950_o = n587_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:555:163  */
  assign n1951_o = n587_o[3:2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:61:17  */
  assign n1952_o = n587_o[5:4];
  /* /home/claude/exl100/rtl/TMS5220.vhd:60:17  */
  assign n1953_o = n587_o[7:6];
  assign n1954_o = n587_o[9:8];
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1955_o = n587_o[11:10];
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1956_o = n587_o[13:12];
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1957_o = n587_o[15:14];
  /* /home/claude/exl100/rtl/TMS5220.vhd:562:160  */
  assign n1958_o = n585_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:562:160  */
  always @*
    case (n1958_o)
      2'b00: n1959_o = n1950_o;
      2'b01: n1959_o = n1951_o;
      2'b10: n1959_o = n1952_o;
      2'b11: n1959_o = n1953_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:562:160  */
  assign n1960_o = n585_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:562:160  */
  always @*
    case (n1960_o)
      2'b00: n1961_o = n1954_o;
      2'b01: n1961_o = n1955_o;
      2'b10: n1961_o = n1956_o;
      2'b11: n1961_o = n1957_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:562:160  */
  assign n1962_o = n585_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:562:160  */
  assign n1963_o = n1962_o ? n1961_o : n1959_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:562:160  */
  assign n1964_o = m_current_k[9:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:562:161  */
  assign n1965_o = m_current_k[19:10];
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1966_o = m_current_k[29:20];
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1967_o = m_current_k[39:30];
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1968_o = m_current_k[49:40];
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1969_o = m_current_k[59:50];
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1970_o = m_current_k[69:60];
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1971_o = m_current_k[79:70];
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1972_o = m_current_k[89:80];
  /* /home/claude/exl100/rtl/TMS5220.vhd:730:17  */
  assign n1973_o = m_current_k[99:90];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:91  */
  assign n1974_o = n616_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:91  */
  always @*
    case (n1974_o)
      2'b00: n1975_o = n1964_o;
      2'b01: n1975_o = n1965_o;
      2'b10: n1975_o = n1966_o;
      2'b11: n1975_o = n1967_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:91  */
  assign n1976_o = n616_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:91  */
  always @*
    case (n1976_o)
      2'b00: n1977_o = n1968_o;
      2'b01: n1977_o = n1969_o;
      2'b10: n1977_o = n1970_o;
      2'b11: n1977_o = n1971_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:51  */
  assign n1978_o = n616_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:91  */
  assign n1979_o = n1978_o ? n1973_o : n1972_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:51  */
  assign n1980_o = n616_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:91  */
  assign n1981_o = n1980_o ? n1977_o : n1975_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:112  */
  assign n1982_o = n616_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:91  */
  assign n1983_o = n1982_o ? n1979_o : n1981_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:91  */
  assign n1984_o = m_new_frame_k_idx[4:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:96  */
  assign n1985_o = m_new_frame_k_idx[9:5];
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:112  */
  assign n1986_o = m_new_frame_k_idx[14:10];
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:112  */
  assign n1987_o = m_new_frame_k_idx[19:15];
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:112  */
  assign n1988_o = m_new_frame_k_idx[24:20];
  /* /home/claude/exl100/rtl/TMS5220.vhd:780:92  */
  assign n1989_o = m_new_frame_k_idx[29:25];
  /* /home/claude/exl100/rtl/TMS5220.vhd:760:85  */
  assign n1990_o = m_new_frame_k_idx[34:30];
  /* /home/claude/exl100/rtl/TMS5220.vhd:728:9  */
  assign n1991_o = m_new_frame_k_idx[39:35];
  assign n1992_o = m_new_frame_k_idx[44:40];
  /* /home/claude/exl100/rtl/TMS5220.vhd:708:17  */
  assign n1993_o = m_new_frame_k_idx[49:45];
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:125  */
  assign n1994_o = n625_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:125  */
  always @*
    case (n1994_o)
      2'b00: n1995_o = n1984_o;
      2'b01: n1995_o = n1985_o;
      2'b10: n1995_o = n1986_o;
      2'b11: n1995_o = n1987_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:125  */
  assign n1996_o = n625_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:125  */
  always @*
    case (n1996_o)
      2'b00: n1997_o = n1988_o;
      2'b01: n1997_o = n1989_o;
      2'b10: n1997_o = n1990_o;
      2'b11: n1997_o = n1991_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:684:9  */
  assign n1998_o = n625_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:125  */
  assign n1999_o = n1998_o ? n1993_o : n1992_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:672:17  */
  assign n2000_o = n625_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:125  */
  assign n2001_o = n2000_o ? n1997_o : n1995_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:670:9  */
  assign n2002_o = n625_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:125  */
  assign n2003_o = n2002_o ? n1999_o : n2001_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:125  */
  assign n2004_o = m_current_k[9:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:130  */
  assign n2005_o = m_current_k[19:10];
  /* /home/claude/exl100/rtl/TMS5220.vhd:641:17  */
  assign n2006_o = m_current_k[29:20];
  /* /home/claude/exl100/rtl/TMS5220.vhd:641:17  */
  assign n2007_o = m_current_k[39:30];
  /* /home/claude/exl100/rtl/TMS5220.vhd:641:17  */
  assign n2008_o = m_current_k[49:40];
  assign n2009_o = m_current_k[59:50];
  assign n2010_o = m_current_k[69:60];
  assign n2011_o = m_current_k[79:70];
  /* /home/claude/exl100/rtl/TMS5220.vhd:639:9  */
  assign n2012_o = m_current_k[89:80];
  assign n2013_o = m_current_k[99:90];
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:149  */
  assign n2014_o = n647_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:149  */
  always @*
    case (n2014_o)
      2'b00: n2015_o = n2004_o;
      2'b01: n2015_o = n2005_o;
      2'b10: n2015_o = n2006_o;
      2'b11: n2015_o = n2007_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:149  */
  assign n2016_o = n647_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:149  */
  always @*
    case (n2016_o)
      2'b00: n2017_o = n2008_o;
      2'b01: n2017_o = n2009_o;
      2'b10: n2017_o = n2010_o;
      2'b11: n2017_o = n2011_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:598:60  */
  assign n2018_o = n647_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:149  */
  assign n2019_o = n2018_o ? n2013_o : n2012_o;
  assign n2020_o = n647_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:149  */
  assign n2021_o = n2020_o ? n2017_o : n2015_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:542:17  */
  assign n2022_o = n647_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:149  */
  assign n2023_o = n2022_o ? n2019_o : n2021_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:149  */
  assign n2024_o = n656_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:154  */
  assign n2025_o = n656_o[3:2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:540:9  */
  assign n2026_o = n656_o[5:4];
  assign n2027_o = n656_o[7:6];
  /* /home/claude/exl100/rtl/TMS5220.vhd:519:17  */
  assign n2028_o = n656_o[9:8];
  /* /home/claude/exl100/rtl/TMS5220.vhd:519:17  */
  assign n2029_o = n656_o[11:10];
  /* /home/claude/exl100/rtl/TMS5220.vhd:517:9  */
  assign n2030_o = n656_o[13:12];
  assign n2031_o = n656_o[15:14];
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:177  */
  assign n2032_o = n654_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:177  */
  always @*
    case (n2032_o)
      2'b00: n2033_o = n2024_o;
      2'b01: n2033_o = n2025_o;
      2'b10: n2033_o = n2026_o;
      2'b11: n2033_o = n2027_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:177  */
  assign n2034_o = n654_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:177  */
  always @*
    case (n2034_o)
      2'b00: n2035_o = n2028_o;
      2'b01: n2035_o = n2029_o;
      2'b10: n2035_o = n2030_o;
      2'b11: n2035_o = n2031_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:177  */
  assign n2036_o = n654_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:567:177  */
  assign n2037_o = n2036_o ? n2035_o : n2033_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2038_o = n609_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2039_o = ~n2038_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2040_o = n609_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2041_o = ~n2040_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2042_o = n2039_o & n2041_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2043_o = n2039_o & n2040_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2044_o = n2038_o & n2041_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2045_o = n609_o[1];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2046_o = ~n2045_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2047_o = n2042_o & n2046_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2048_o = n2042_o & n2045_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2049_o = n2043_o & n2046_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2050_o = n2043_o & n2045_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2051_o = n2044_o & n2046_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2052_o = n609_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2053_o = ~n2052_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2054_o = n2047_o & n2053_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2055_o = n2047_o & n2052_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2056_o = n2048_o & n2053_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2057_o = n2048_o & n2052_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2058_o = n2049_o & n2053_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2059_o = n2049_o & n2052_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2060_o = n2050_o & n2053_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2061_o = n2050_o & n2052_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2062_o = n2051_o & n2053_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2063_o = n2051_o & n2052_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:359:17  */
  assign n2064_o = m_current_k[9:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2065_o = n2054_o ? n662_o : n2064_o;
  assign n2066_o = m_current_k[19:10];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2067_o = n2055_o ? n662_o : n2066_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:344:9  */
  assign n2068_o = m_current_k[29:20];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2069_o = n2056_o ? n662_o : n2068_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:327:17  */
  assign n2070_o = m_current_k[39:30];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2071_o = n2057_o ? n662_o : n2070_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:325:9  */
  assign n2072_o = m_current_k[49:40];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2073_o = n2058_o ? n662_o : n2072_o;
  assign n2074_o = m_current_k[59:50];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2075_o = n2059_o ? n662_o : n2074_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:277:17  */
  assign n2076_o = m_current_k[69:60];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2077_o = n2060_o ? n662_o : n2076_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:277:17  */
  assign n2078_o = m_current_k[79:70];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2079_o = n2061_o ? n662_o : n2078_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:277:17  */
  assign n2080_o = m_current_k[89:80];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2081_o = n2062_o ? n662_o : n2080_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:254:31  */
  assign n2082_o = m_current_k[99:90];
  /* /home/claude/exl100/rtl/TMS5220.vhd:566:57  */
  assign n2083_o = n2063_o ? n662_o : n2082_o;
  assign n2084_o = {n2083_o, n2081_o, n2079_o, n2077_o, n2075_o, n2073_o, n2071_o, n2069_o, n2067_o, n2065_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2085_o = n675_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2086_o = ~n2085_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2087_o = n675_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2088_o = ~n2087_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2089_o = n2086_o & n2088_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2090_o = n2086_o & n2087_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2091_o = n2085_o & n2088_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2092_o = n675_o[1];
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2093_o = ~n2092_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2094_o = n2089_o & n2093_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2095_o = n2089_o & n2092_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2096_o = n2090_o & n2093_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2097_o = n2090_o & n2092_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2098_o = n2091_o & n2093_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2099_o = n675_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2100_o = ~n2099_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2101_o = n2094_o & n2100_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2102_o = n2094_o & n2099_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2103_o = n2095_o & n2100_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2104_o = n2095_o & n2099_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2105_o = n2096_o & n2100_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2106_o = n2096_o & n2099_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2107_o = n2097_o & n2100_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2108_o = n2097_o & n2099_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2109_o = n2098_o & n2100_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2110_o = n2098_o & n2099_o;
  assign n2111_o = m_current_k[9:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2112_o = n2101_o ? 10'b0000000000 : n2111_o;
  assign n2113_o = m_current_k[19:10];
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2114_o = n2102_o ? 10'b0000000000 : n2113_o;
  assign n2115_o = m_current_k[29:20];
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2116_o = n2103_o ? 10'b0000000000 : n2115_o;
  assign n2117_o = m_current_k[39:30];
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2118_o = n2104_o ? 10'b0000000000 : n2117_o;
  assign n2119_o = m_current_k[49:40];
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2120_o = n2105_o ? 10'b0000000000 : n2119_o;
  assign n2121_o = m_current_k[59:50];
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2122_o = n2106_o ? 10'b0000000000 : n2121_o;
  assign n2123_o = m_current_k[69:60];
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2124_o = n2107_o ? 10'b0000000000 : n2123_o;
  assign n2125_o = m_current_k[79:70];
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2126_o = n2108_o ? 10'b0000000000 : n2125_o;
  assign n2127_o = m_current_k[89:80];
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2128_o = n2109_o ? 10'b0000000000 : n2127_o;
  assign n2129_o = m_current_k[99:90];
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2130_o = n2110_o ? 10'b0000000000 : n2129_o;
  assign n2131_o = {n2130_o, n2128_o, n2126_o, n2124_o, n2122_o, n2120_o, n2118_o, n2116_o, n2114_o, n2112_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:73  */
  assign n2132_o = m_current_k[9:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:571:57  */
  assign n2133_o = m_current_k[19:10];
  assign n2134_o = m_current_k[29:20];
  assign n2135_o = m_current_k[39:30];
  assign n2136_o = m_current_k[49:40];
  assign n2137_o = m_current_k[59:50];
  assign n2138_o = m_current_k[69:60];
  assign n2139_o = m_current_k[79:70];
  assign n2140_o = m_current_k[89:80];
  assign n2141_o = m_current_k[99:90];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:99  */
  assign n2142_o = n696_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:99  */
  always @*
    case (n2142_o)
      2'b00: n2143_o = n2132_o;
      2'b01: n2143_o = n2133_o;
      2'b10: n2143_o = n2134_o;
      2'b11: n2143_o = n2135_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:99  */
  assign n2144_o = n696_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:99  */
  always @*
    case (n2144_o)
      2'b00: n2145_o = n2136_o;
      2'b01: n2145_o = n2137_o;
      2'b10: n2145_o = n2138_o;
      2'b11: n2145_o = n2139_o;
    endcase
  assign n2146_o = n696_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:99  */
  assign n2147_o = n2146_o ? n2141_o : n2140_o;
  assign n2148_o = n696_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:99  */
  assign n2149_o = n2148_o ? n2145_o : n2143_o;
  assign n2150_o = n696_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:99  */
  assign n2151_o = n2150_o ? n2147_o : n2149_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:99  */
  assign n2152_o = m_new_frame_k_idx[4:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:104  */
  assign n2153_o = m_new_frame_k_idx[9:5];
  assign n2154_o = m_new_frame_k_idx[14:10];
  assign n2155_o = m_new_frame_k_idx[19:15];
  assign n2156_o = m_new_frame_k_idx[24:20];
  assign n2157_o = m_new_frame_k_idx[29:25];
  assign n2158_o = m_new_frame_k_idx[34:30];
  assign n2159_o = m_new_frame_k_idx[39:35];
  assign n2160_o = m_new_frame_k_idx[44:40];
  assign n2161_o = m_new_frame_k_idx[49:45];
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:133  */
  assign n2162_o = n705_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:133  */
  always @*
    case (n2162_o)
      2'b00: n2163_o = n2152_o;
      2'b01: n2163_o = n2153_o;
      2'b10: n2163_o = n2154_o;
      2'b11: n2163_o = n2155_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:133  */
  assign n2164_o = n705_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:133  */
  always @*
    case (n2164_o)
      2'b00: n2165_o = n2156_o;
      2'b01: n2165_o = n2157_o;
      2'b10: n2165_o = n2158_o;
      2'b11: n2165_o = n2159_o;
    endcase
  assign n2166_o = n705_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:133  */
  assign n2167_o = n2166_o ? n2161_o : n2160_o;
  assign n2168_o = n705_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:133  */
  assign n2169_o = n2168_o ? n2165_o : n2163_o;
  assign n2170_o = n705_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:133  */
  assign n2171_o = n2170_o ? n2167_o : n2169_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:133  */
  assign n2172_o = m_current_k[9:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:138  */
  assign n2173_o = m_current_k[19:10];
  assign n2174_o = m_current_k[29:20];
  assign n2175_o = m_current_k[39:30];
  assign n2176_o = m_current_k[49:40];
  assign n2177_o = m_current_k[59:50];
  assign n2178_o = m_current_k[69:60];
  assign n2179_o = m_current_k[79:70];
  assign n2180_o = m_current_k[89:80];
  assign n2181_o = m_current_k[99:90];
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:157  */
  assign n2182_o = n727_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:157  */
  always @*
    case (n2182_o)
      2'b00: n2183_o = n2172_o;
      2'b01: n2183_o = n2173_o;
      2'b10: n2183_o = n2174_o;
      2'b11: n2183_o = n2175_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:157  */
  assign n2184_o = n727_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:157  */
  always @*
    case (n2184_o)
      2'b00: n2185_o = n2176_o;
      2'b01: n2185_o = n2177_o;
      2'b10: n2185_o = n2178_o;
      2'b11: n2185_o = n2179_o;
    endcase
  assign n2186_o = n727_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:157  */
  assign n2187_o = n2186_o ? n2181_o : n2180_o;
  assign n2188_o = n727_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:157  */
  assign n2189_o = n2188_o ? n2185_o : n2183_o;
  assign n2190_o = n727_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:157  */
  assign n2191_o = n2190_o ? n2187_o : n2189_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:157  */
  assign n2192_o = n736_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:162  */
  assign n2193_o = n736_o[3:2];
  assign n2194_o = n736_o[5:4];
  assign n2195_o = n736_o[7:6];
  assign n2196_o = n736_o[9:8];
  assign n2197_o = n736_o[11:10];
  assign n2198_o = n736_o[13:12];
  assign n2199_o = n736_o[15:14];
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:185  */
  assign n2200_o = n734_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:185  */
  always @*
    case (n2200_o)
      2'b00: n2201_o = n2192_o;
      2'b01: n2201_o = n2193_o;
      2'b10: n2201_o = n2194_o;
      2'b11: n2201_o = n2195_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:185  */
  assign n2202_o = n734_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:185  */
  always @*
    case (n2202_o)
      2'b00: n2203_o = n2196_o;
      2'b01: n2203_o = n2197_o;
      2'b10: n2203_o = n2198_o;
      2'b11: n2203_o = n2199_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:185  */
  assign n2204_o = n734_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:575:185  */
  assign n2205_o = n2204_o ? n2203_o : n2201_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2206_o = n689_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2207_o = ~n2206_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2208_o = n689_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2209_o = ~n2208_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2210_o = n2207_o & n2209_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2211_o = n2207_o & n2208_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2212_o = n2206_o & n2209_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2213_o = n689_o[1];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2214_o = ~n2213_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2215_o = n2210_o & n2214_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2216_o = n2210_o & n2213_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2217_o = n2211_o & n2214_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2218_o = n2211_o & n2213_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2219_o = n2212_o & n2214_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2220_o = n689_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2221_o = ~n2220_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2222_o = n2215_o & n2221_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2223_o = n2215_o & n2220_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2224_o = n2216_o & n2221_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2225_o = n2216_o & n2220_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2226_o = n2217_o & n2221_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2227_o = n2217_o & n2220_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2228_o = n2218_o & n2221_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2229_o = n2218_o & n2220_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2230_o = n2219_o & n2221_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2231_o = n2219_o & n2220_o;
  assign n2232_o = m_current_k[9:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2233_o = n2222_o ? n742_o : n2232_o;
  assign n2234_o = m_current_k[19:10];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2235_o = n2223_o ? n742_o : n2234_o;
  assign n2236_o = m_current_k[29:20];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2237_o = n2224_o ? n742_o : n2236_o;
  assign n2238_o = m_current_k[39:30];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2239_o = n2225_o ? n742_o : n2238_o;
  assign n2240_o = m_current_k[49:40];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2241_o = n2226_o ? n742_o : n2240_o;
  assign n2242_o = m_current_k[59:50];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2243_o = n2227_o ? n742_o : n2242_o;
  assign n2244_o = m_current_k[69:60];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2245_o = n2228_o ? n742_o : n2244_o;
  assign n2246_o = m_current_k[79:70];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2247_o = n2229_o ? n742_o : n2246_o;
  assign n2248_o = m_current_k[89:80];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2249_o = n2230_o ? n742_o : n2248_o;
  assign n2250_o = m_current_k[99:90];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2251_o = n2231_o ? n742_o : n2250_o;
  assign n2252_o = {n2251_o, n2249_o, n2247_o, n2245_o, n2243_o, n2241_o, n2239_o, n2237_o, n2235_o, n2233_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:81  */
  assign n2253_o = n1468_o[2:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:574:65  */
  assign n2254_o = n1468_o[5:3];
  assign n2255_o = n1468_o[8:6];
  assign n2256_o = n1468_o[11:9];
  assign n2257_o = n1468_o[14:12];
  assign n2258_o = n1468_o[17:15];
  assign n2259_o = n1468_o[20:18];
  assign n2260_o = n1468_o[23:21];
  assign n2261_o = n1468_o[26:24];
  assign n2262_o = n1468_o[29:27];
  /* /home/claude/exl100/rtl/TMS5220.vhd:792:93  */
  assign n2263_o = n1466_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:792:93  */
  always @*
    case (n2263_o)
      2'b00: n2264_o = n2253_o;
      2'b01: n2264_o = n2254_o;
      2'b10: n2264_o = n2255_o;
      2'b11: n2264_o = n2256_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:792:93  */
  assign n2265_o = n1466_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:792:93  */
  always @*
    case (n2265_o)
      2'b00: n2266_o = n2257_o;
      2'b01: n2266_o = n2258_o;
      2'b10: n2266_o = n2259_o;
      2'b11: n2266_o = n2260_o;
    endcase
  assign n2267_o = n1466_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:792:93  */
  assign n2268_o = n2267_o ? n2262_o : n2261_o;
  assign n2269_o = n1466_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:792:93  */
  assign n2270_o = n2269_o ? n2266_o : n2264_o;
  assign n2271_o = n1466_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:792:93  */
  assign n2272_o = n2271_o ? n2268_o : n2270_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:792:93  */
  assign n2273_o = n1482_o[2:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:792:98  */
  assign n2274_o = n1482_o[5:3];
  assign n2275_o = n1482_o[8:6];
  assign n2276_o = n1482_o[11:9];
  assign n2277_o = n1482_o[14:12];
  assign n2278_o = n1482_o[17:15];
  assign n2279_o = n1482_o[20:18];
  assign n2280_o = n1482_o[23:21];
  assign n2281_o = n1482_o[26:24];
  assign n2282_o = n1482_o[29:27];
  /* /home/claude/exl100/rtl/TMS5220.vhd:793:98  */
  assign n2283_o = n1480_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:793:98  */
  always @*
    case (n2283_o)
      2'b00: n2284_o = n2273_o;
      2'b01: n2284_o = n2274_o;
      2'b10: n2284_o = n2275_o;
      2'b11: n2284_o = n2276_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:793:98  */
  assign n2285_o = n1480_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:793:98  */
  always @*
    case (n2285_o)
      2'b00: n2286_o = n2277_o;
      2'b01: n2286_o = n2278_o;
      2'b10: n2286_o = n2279_o;
      2'b11: n2286_o = n2280_o;
    endcase
  assign n2287_o = n1480_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:793:98  */
  assign n2288_o = n2287_o ? n2282_o : n2281_o;
  assign n2289_o = n1480_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:793:98  */
  assign n2290_o = n2289_o ? n2286_o : n2284_o;
  assign n2291_o = n1480_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:793:98  */
  assign n2292_o = n2291_o ? n2288_o : n2290_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:793:98  */
  assign n2293_o = n1494_o[2:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:793:103  */
  assign n2294_o = n1494_o[5:3];
  assign n2295_o = n1494_o[8:6];
  assign n2296_o = n1494_o[11:9];
  assign n2297_o = n1494_o[14:12];
  assign n2298_o = n1494_o[17:15];
  assign n2299_o = n1494_o[20:18];
  assign n2300_o = n1494_o[23:21];
  assign n2301_o = n1494_o[26:24];
  assign n2302_o = n1494_o[29:27];
  /* /home/claude/exl100/rtl/TMS5220.vhd:795:76  */
  assign n2303_o = n1492_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:795:76  */
  always @*
    case (n2303_o)
      2'b00: n2304_o = n2293_o;
      2'b01: n2304_o = n2294_o;
      2'b10: n2304_o = n2295_o;
      2'b11: n2304_o = n2296_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:795:76  */
  assign n2305_o = n1492_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:795:76  */
  always @*
    case (n2305_o)
      2'b00: n2306_o = n2297_o;
      2'b01: n2306_o = n2298_o;
      2'b10: n2306_o = n2299_o;
      2'b11: n2306_o = n2300_o;
    endcase
  assign n2307_o = n1492_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:795:76  */
  assign n2308_o = n2307_o ? n2302_o : n2301_o;
  assign n2309_o = n1492_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:795:76  */
  assign n2310_o = n2309_o ? n2306_o : n2304_o;
  assign n2311_o = n1492_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:795:76  */
  assign n2312_o = n2311_o ? n2308_o : n2310_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2313_o = n1504_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2314_o = ~n2313_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2315_o = n1504_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2316_o = ~n2315_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2317_o = n2314_o & n2316_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2318_o = n2314_o & n2315_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2319_o = n2313_o & n2316_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2320_o = n1504_o[1];
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2321_o = ~n2320_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2322_o = n2317_o & n2321_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2323_o = n2317_o & n2320_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2324_o = n2318_o & n2321_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2325_o = n2318_o & n2320_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2326_o = n2319_o & n2321_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2327_o = n1504_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2328_o = ~n2327_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2329_o = n2322_o & n2328_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2330_o = n2322_o & n2327_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2331_o = n2323_o & n2328_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2332_o = n2323_o & n2327_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2333_o = n2324_o & n2328_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2334_o = n2324_o & n2327_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2335_o = n2325_o & n2328_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2336_o = n2325_o & n2327_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2337_o = n2326_o & n2328_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2338_o = n2326_o & n2327_o;
  assign n2339_o = tmp_new_frame_k_idx[4:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2340_o = n2329_o ? n1506_o : n2339_o;
  assign n2341_o = tmp_new_frame_k_idx[9:5];
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2342_o = n2330_o ? n1506_o : n2341_o;
  assign n2343_o = tmp_new_frame_k_idx[14:10];
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2344_o = n2331_o ? n1506_o : n2343_o;
  assign n2345_o = tmp_new_frame_k_idx[19:15];
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2346_o = n2332_o ? n1506_o : n2345_o;
  assign n2347_o = tmp_new_frame_k_idx[24:20];
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2348_o = n2333_o ? n1506_o : n2347_o;
  assign n2349_o = tmp_new_frame_k_idx[29:25];
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2350_o = n2334_o ? n1506_o : n2349_o;
  assign n2351_o = tmp_new_frame_k_idx[34:30];
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2352_o = n2335_o ? n1506_o : n2351_o;
  assign n2353_o = tmp_new_frame_k_idx[39:35];
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2354_o = n2336_o ? n1506_o : n2353_o;
  assign n2355_o = tmp_new_frame_k_idx[44:40];
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2356_o = n2337_o ? n1506_o : n2355_o;
  assign n2357_o = tmp_new_frame_k_idx[49:45];
  /* /home/claude/exl100/rtl/TMS5220.vhd:798:81  */
  assign n2358_o = n2338_o ? n1506_o : n2357_o;
  assign n2359_o = {n2358_o, n2356_o, n2354_o, n2352_o, n2350_o, n2348_o, n2346_o, n2344_o, n2342_o, n2340_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2360_o = n1519_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2361_o = ~n2360_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2362_o = n1519_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2363_o = ~n2362_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2364_o = n2361_o & n2363_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2365_o = n2361_o & n2362_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2366_o = n2360_o & n2363_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2367_o = n1519_o[1];
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2368_o = ~n2367_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2369_o = n2364_o & n2368_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2370_o = n2364_o & n2367_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2371_o = n2365_o & n2368_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2372_o = n2365_o & n2367_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2373_o = n2366_o & n2368_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2374_o = n1519_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2375_o = ~n2374_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2376_o = n2369_o & n2375_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2377_o = n2369_o & n2374_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2378_o = n2370_o & n2375_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2379_o = n2370_o & n2374_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2380_o = n2371_o & n2375_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2381_o = n2371_o & n2374_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2382_o = n2372_o & n2375_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2383_o = n2372_o & n2374_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2384_o = n2373_o & n2375_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2385_o = n2373_o & n2374_o;
  assign n2386_o = tmp_new_frame_k_idx[4:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2387_o = n2376_o ? n1523_o : n2386_o;
  assign n2388_o = tmp_new_frame_k_idx[9:5];
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2389_o = n2377_o ? n1523_o : n2388_o;
  assign n2390_o = tmp_new_frame_k_idx[14:10];
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2391_o = n2378_o ? n1523_o : n2390_o;
  assign n2392_o = tmp_new_frame_k_idx[19:15];
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2393_o = n2379_o ? n1523_o : n2392_o;
  assign n2394_o = tmp_new_frame_k_idx[24:20];
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2395_o = n2380_o ? n1523_o : n2394_o;
  assign n2396_o = tmp_new_frame_k_idx[29:25];
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2397_o = n2381_o ? n1523_o : n2396_o;
  assign n2398_o = tmp_new_frame_k_idx[34:30];
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2399_o = n2382_o ? n1523_o : n2398_o;
  assign n2400_o = tmp_new_frame_k_idx[39:35];
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2401_o = n2383_o ? n1523_o : n2400_o;
  assign n2402_o = tmp_new_frame_k_idx[44:40];
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2403_o = n2384_o ? n1523_o : n2402_o;
  assign n2404_o = tmp_new_frame_k_idx[49:45];
  /* /home/claude/exl100/rtl/TMS5220.vhd:801:81  */
  assign n2405_o = n2385_o ? n1523_o : n2404_o;
  assign n2406_o = {n2405_o, n2403_o, n2401_o, n2399_o, n2397_o, n2395_o, n2393_o, n2391_o, n2389_o, n2387_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2407_o = n1535_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2408_o = ~n2407_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2409_o = n1535_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2410_o = ~n2409_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2411_o = n2408_o & n2410_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2412_o = n2408_o & n2409_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2413_o = n2407_o & n2410_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2414_o = n1535_o[1];
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2415_o = ~n2414_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2416_o = n2411_o & n2415_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2417_o = n2411_o & n2414_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2418_o = n2412_o & n2415_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2419_o = n2412_o & n2414_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2420_o = n2413_o & n2415_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2421_o = n1535_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2422_o = ~n2421_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2423_o = n2416_o & n2422_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2424_o = n2416_o & n2421_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2425_o = n2417_o & n2422_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2426_o = n2417_o & n2421_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2427_o = n2418_o & n2422_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2428_o = n2418_o & n2421_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2429_o = n2419_o & n2422_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2430_o = n2419_o & n2421_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2431_o = n2420_o & n2422_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2432_o = n2420_o & n2421_o;
  assign n2433_o = tmp_new_frame_k_idx[4:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2434_o = n2423_o ? n1539_o : n2433_o;
  assign n2435_o = tmp_new_frame_k_idx[9:5];
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2436_o = n2424_o ? n1539_o : n2435_o;
  assign n2437_o = tmp_new_frame_k_idx[14:10];
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2438_o = n2425_o ? n1539_o : n2437_o;
  assign n2439_o = tmp_new_frame_k_idx[19:15];
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2440_o = n2426_o ? n1539_o : n2439_o;
  assign n2441_o = tmp_new_frame_k_idx[24:20];
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2442_o = n2427_o ? n1539_o : n2441_o;
  assign n2443_o = tmp_new_frame_k_idx[29:25];
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2444_o = n2428_o ? n1539_o : n2443_o;
  assign n2445_o = tmp_new_frame_k_idx[34:30];
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2446_o = n2429_o ? n1539_o : n2445_o;
  assign n2447_o = tmp_new_frame_k_idx[39:35];
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2448_o = n2430_o ? n1539_o : n2447_o;
  assign n2449_o = tmp_new_frame_k_idx[44:40];
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2450_o = n2431_o ? n1539_o : n2449_o;
  assign n2451_o = tmp_new_frame_k_idx[49:45];
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2452_o = n2432_o ? n1539_o : n2451_o;
  assign n2453_o = {n2452_o, n2450_o, n2448_o, n2446_o, n2444_o, n2442_o, n2440_o, n2438_o, n2436_o, n2434_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:105  */
  assign n2454_o = n1570_o[2:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:804:81  */
  assign n2455_o = n1570_o[5:3];
  assign n2456_o = n1570_o[8:6];
  assign n2457_o = n1570_o[11:9];
  assign n2458_o = n1570_o[14:12];
  assign n2459_o = n1570_o[17:15];
  assign n2460_o = n1570_o[20:18];
  assign n2461_o = n1570_o[23:21];
  assign n2462_o = n1570_o[26:24];
  assign n2463_o = n1570_o[29:27];
  /* /home/claude/exl100/rtl/TMS5220.vhd:813:93  */
  assign n2464_o = n1568_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:813:93  */
  always @*
    case (n2464_o)
      2'b00: n2465_o = n2454_o;
      2'b01: n2465_o = n2455_o;
      2'b10: n2465_o = n2456_o;
      2'b11: n2465_o = n2457_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:813:93  */
  assign n2466_o = n1568_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:813:93  */
  always @*
    case (n2466_o)
      2'b00: n2467_o = n2458_o;
      2'b01: n2467_o = n2459_o;
      2'b10: n2467_o = n2460_o;
      2'b11: n2467_o = n2461_o;
    endcase
  assign n2468_o = n1568_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:813:93  */
  assign n2469_o = n2468_o ? n2463_o : n2462_o;
  assign n2470_o = n1568_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:813:93  */
  assign n2471_o = n2470_o ? n2467_o : n2465_o;
  assign n2472_o = n1568_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:813:93  */
  assign n2473_o = n2472_o ? n2469_o : n2471_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:813:93  */
  assign n2474_o = n1584_o[2:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:813:98  */
  assign n2475_o = n1584_o[5:3];
  assign n2476_o = n1584_o[8:6];
  assign n2477_o = n1584_o[11:9];
  assign n2478_o = n1584_o[14:12];
  assign n2479_o = n1584_o[17:15];
  assign n2480_o = n1584_o[20:18];
  assign n2481_o = n1584_o[23:21];
  assign n2482_o = n1584_o[26:24];
  assign n2483_o = n1584_o[29:27];
  /* /home/claude/exl100/rtl/TMS5220.vhd:814:98  */
  assign n2484_o = n1582_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:814:98  */
  always @*
    case (n2484_o)
      2'b00: n2485_o = n2474_o;
      2'b01: n2485_o = n2475_o;
      2'b10: n2485_o = n2476_o;
      2'b11: n2485_o = n2477_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:814:98  */
  assign n2486_o = n1582_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:814:98  */
  always @*
    case (n2486_o)
      2'b00: n2487_o = n2478_o;
      2'b01: n2487_o = n2479_o;
      2'b10: n2487_o = n2480_o;
      2'b11: n2487_o = n2481_o;
    endcase
  assign n2488_o = n1582_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:814:98  */
  assign n2489_o = n2488_o ? n2483_o : n2482_o;
  assign n2490_o = n1582_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:814:98  */
  assign n2491_o = n2490_o ? n2487_o : n2485_o;
  assign n2492_o = n1582_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:814:98  */
  assign n2493_o = n2492_o ? n2489_o : n2491_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:814:98  */
  assign n2494_o = n1596_o[2:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:814:103  */
  assign n2495_o = n1596_o[5:3];
  assign n2496_o = n1596_o[8:6];
  assign n2497_o = n1596_o[11:9];
  assign n2498_o = n1596_o[14:12];
  assign n2499_o = n1596_o[17:15];
  assign n2500_o = n1596_o[20:18];
  assign n2501_o = n1596_o[23:21];
  assign n2502_o = n1596_o[26:24];
  assign n2503_o = n1596_o[29:27];
  /* /home/claude/exl100/rtl/TMS5220.vhd:816:76  */
  assign n2504_o = n1594_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:816:76  */
  always @*
    case (n2504_o)
      2'b00: n2505_o = n2494_o;
      2'b01: n2505_o = n2495_o;
      2'b10: n2505_o = n2496_o;
      2'b11: n2505_o = n2497_o;
    endcase
  /* /home/claude/exl100/rtl/TMS5220.vhd:816:76  */
  assign n2506_o = n1594_o[1:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:816:76  */
  always @*
    case (n2506_o)
      2'b00: n2507_o = n2498_o;
      2'b01: n2507_o = n2499_o;
      2'b10: n2507_o = n2500_o;
      2'b11: n2507_o = n2501_o;
    endcase
  assign n2508_o = n1594_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:816:76  */
  assign n2509_o = n2508_o ? n2503_o : n2502_o;
  assign n2510_o = n1594_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:816:76  */
  assign n2511_o = n2510_o ? n2507_o : n2505_o;
  assign n2512_o = n1594_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:816:76  */
  assign n2513_o = n2512_o ? n2509_o : n2511_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2514_o = n1606_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2515_o = ~n2514_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2516_o = n1606_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2517_o = ~n2516_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2518_o = n2515_o & n2517_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2519_o = n2515_o & n2516_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2520_o = n2514_o & n2517_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2521_o = n1606_o[1];
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2522_o = ~n2521_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2523_o = n2518_o & n2522_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2524_o = n2518_o & n2521_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2525_o = n2519_o & n2522_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2526_o = n2519_o & n2521_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2527_o = n2520_o & n2522_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2528_o = n1606_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2529_o = ~n2528_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2530_o = n2523_o & n2529_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2531_o = n2523_o & n2528_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2532_o = n2524_o & n2529_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2533_o = n2524_o & n2528_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2534_o = n2525_o & n2529_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2535_o = n2525_o & n2528_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2536_o = n2526_o & n2529_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2537_o = n2526_o & n2528_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2538_o = n2527_o & n2529_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2539_o = n2527_o & n2528_o;
  assign n2540_o = tmp_new_frame_k_idx[4:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2541_o = n2530_o ? n1608_o : n2540_o;
  assign n2542_o = tmp_new_frame_k_idx[9:5];
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2543_o = n2531_o ? n1608_o : n2542_o;
  assign n2544_o = tmp_new_frame_k_idx[14:10];
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2545_o = n2532_o ? n1608_o : n2544_o;
  assign n2546_o = tmp_new_frame_k_idx[19:15];
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2547_o = n2533_o ? n1608_o : n2546_o;
  assign n2548_o = tmp_new_frame_k_idx[24:20];
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2549_o = n2534_o ? n1608_o : n2548_o;
  assign n2550_o = tmp_new_frame_k_idx[29:25];
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2551_o = n2535_o ? n1608_o : n2550_o;
  assign n2552_o = tmp_new_frame_k_idx[34:30];
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2553_o = n2536_o ? n1608_o : n2552_o;
  assign n2554_o = tmp_new_frame_k_idx[39:35];
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2555_o = n2537_o ? n1608_o : n2554_o;
  assign n2556_o = tmp_new_frame_k_idx[44:40];
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2557_o = n2538_o ? n1608_o : n2556_o;
  assign n2558_o = tmp_new_frame_k_idx[49:45];
  /* /home/claude/exl100/rtl/TMS5220.vhd:819:81  */
  assign n2559_o = n2539_o ? n1608_o : n2558_o;
  assign n2560_o = {n2559_o, n2557_o, n2555_o, n2553_o, n2551_o, n2549_o, n2547_o, n2545_o, n2543_o, n2541_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2561_o = n1621_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2562_o = ~n2561_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2563_o = n1621_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2564_o = ~n2563_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2565_o = n2562_o & n2564_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2566_o = n2562_o & n2563_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2567_o = n2561_o & n2564_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2568_o = n1621_o[1];
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2569_o = ~n2568_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2570_o = n2565_o & n2569_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2571_o = n2565_o & n2568_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2572_o = n2566_o & n2569_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2573_o = n2566_o & n2568_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2574_o = n2567_o & n2569_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2575_o = n1621_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2576_o = ~n2575_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2577_o = n2570_o & n2576_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2578_o = n2570_o & n2575_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2579_o = n2571_o & n2576_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2580_o = n2571_o & n2575_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2581_o = n2572_o & n2576_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2582_o = n2572_o & n2575_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2583_o = n2573_o & n2576_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2584_o = n2573_o & n2575_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2585_o = n2574_o & n2576_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2586_o = n2574_o & n2575_o;
  assign n2587_o = tmp_new_frame_k_idx[4:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2588_o = n2577_o ? n1625_o : n2587_o;
  assign n2589_o = tmp_new_frame_k_idx[9:5];
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2590_o = n2578_o ? n1625_o : n2589_o;
  assign n2591_o = tmp_new_frame_k_idx[14:10];
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2592_o = n2579_o ? n1625_o : n2591_o;
  assign n2593_o = tmp_new_frame_k_idx[19:15];
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2594_o = n2580_o ? n1625_o : n2593_o;
  assign n2595_o = tmp_new_frame_k_idx[24:20];
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2596_o = n2581_o ? n1625_o : n2595_o;
  assign n2597_o = tmp_new_frame_k_idx[29:25];
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2598_o = n2582_o ? n1625_o : n2597_o;
  assign n2599_o = tmp_new_frame_k_idx[34:30];
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2600_o = n2583_o ? n1625_o : n2599_o;
  assign n2601_o = tmp_new_frame_k_idx[39:35];
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2602_o = n2584_o ? n1625_o : n2601_o;
  assign n2603_o = tmp_new_frame_k_idx[44:40];
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2604_o = n2585_o ? n1625_o : n2603_o;
  assign n2605_o = tmp_new_frame_k_idx[49:45];
  /* /home/claude/exl100/rtl/TMS5220.vhd:822:81  */
  assign n2606_o = n2586_o ? n1625_o : n2605_o;
  assign n2607_o = {n2606_o, n2604_o, n2602_o, n2600_o, n2598_o, n2596_o, n2594_o, n2592_o, n2590_o, n2588_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2608_o = n1637_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2609_o = ~n2608_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2610_o = n1637_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2611_o = ~n2610_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2612_o = n2609_o & n2611_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2613_o = n2609_o & n2610_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2614_o = n2608_o & n2611_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2615_o = n1637_o[1];
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2616_o = ~n2615_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2617_o = n2612_o & n2616_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2618_o = n2612_o & n2615_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2619_o = n2613_o & n2616_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2620_o = n2613_o & n2615_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2621_o = n2614_o & n2616_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2622_o = n1637_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2623_o = ~n2622_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2624_o = n2617_o & n2623_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2625_o = n2617_o & n2622_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2626_o = n2618_o & n2623_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2627_o = n2618_o & n2622_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2628_o = n2619_o & n2623_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2629_o = n2619_o & n2622_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2630_o = n2620_o & n2623_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2631_o = n2620_o & n2622_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2632_o = n2621_o & n2623_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2633_o = n2621_o & n2622_o;
  assign n2634_o = tmp_new_frame_k_idx[4:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2635_o = n2624_o ? n1641_o : n2634_o;
  assign n2636_o = tmp_new_frame_k_idx[9:5];
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2637_o = n2625_o ? n1641_o : n2636_o;
  assign n2638_o = tmp_new_frame_k_idx[14:10];
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2639_o = n2626_o ? n1641_o : n2638_o;
  assign n2640_o = tmp_new_frame_k_idx[19:15];
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2641_o = n2627_o ? n1641_o : n2640_o;
  assign n2642_o = tmp_new_frame_k_idx[24:20];
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2643_o = n2628_o ? n1641_o : n2642_o;
  assign n2644_o = tmp_new_frame_k_idx[29:25];
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2645_o = n2629_o ? n1641_o : n2644_o;
  assign n2646_o = tmp_new_frame_k_idx[34:30];
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2647_o = n2630_o ? n1641_o : n2646_o;
  assign n2648_o = tmp_new_frame_k_idx[39:35];
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2649_o = n2631_o ? n1641_o : n2648_o;
  assign n2650_o = tmp_new_frame_k_idx[44:40];
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2651_o = n2632_o ? n1641_o : n2650_o;
  assign n2652_o = tmp_new_frame_k_idx[49:45];
  /* /home/claude/exl100/rtl/TMS5220.vhd:825:81  */
  assign n2653_o = n2633_o ? n1641_o : n2652_o;
  assign n2654_o = {n2653_o, n2651_o, n2649_o, n2647_o, n2645_o, n2643_o, n2641_o, n2639_o, n2637_o, n2635_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2655_o = n1721_o[6];
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2656_o = ~n2655_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2657_o = n1721_o[5];
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2658_o = ~n2657_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2659_o = n2656_o & n2658_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2660_o = n2656_o & n2657_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2661_o = n2655_o & n2658_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2662_o = n2655_o & n2657_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2663_o = n1721_o[4];
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2664_o = ~n2663_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2665_o = n2659_o & n2664_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2666_o = n2659_o & n2663_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2667_o = n2660_o & n2664_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2668_o = n2660_o & n2663_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2669_o = n2661_o & n2664_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2670_o = n2661_o & n2663_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2671_o = n2662_o & n2664_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2672_o = n2662_o & n2663_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2673_o = n1721_o[3];
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2674_o = ~n2673_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2675_o = n2665_o & n2674_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2676_o = n2665_o & n2673_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2677_o = n2666_o & n2674_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2678_o = n2666_o & n2673_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2679_o = n2667_o & n2674_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2680_o = n2667_o & n2673_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2681_o = n2668_o & n2674_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2682_o = n2668_o & n2673_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2683_o = n2669_o & n2674_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2684_o = n2669_o & n2673_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2685_o = n2670_o & n2674_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2686_o = n2670_o & n2673_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2687_o = n2671_o & n2674_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2688_o = n2671_o & n2673_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2689_o = n2672_o & n2674_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2690_o = n2672_o & n2673_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2691_o = n1721_o[2];
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2692_o = ~n2691_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2693_o = n2675_o & n2692_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2694_o = n2675_o & n2691_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2695_o = n2676_o & n2692_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2696_o = n2676_o & n2691_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2697_o = n2677_o & n2692_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2698_o = n2677_o & n2691_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2699_o = n2678_o & n2692_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2700_o = n2678_o & n2691_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2701_o = n2679_o & n2692_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2702_o = n2679_o & n2691_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2703_o = n2680_o & n2692_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2704_o = n2680_o & n2691_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2705_o = n2681_o & n2692_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2706_o = n2681_o & n2691_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2707_o = n2682_o & n2692_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2708_o = n2682_o & n2691_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2709_o = n2683_o & n2692_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2710_o = n2683_o & n2691_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2711_o = n2684_o & n2692_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2712_o = n2684_o & n2691_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2713_o = n2685_o & n2692_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2714_o = n2685_o & n2691_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2715_o = n2686_o & n2692_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2716_o = n2686_o & n2691_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2717_o = n2687_o & n2692_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2718_o = n2687_o & n2691_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2719_o = n2688_o & n2692_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2720_o = n2688_o & n2691_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2721_o = n2689_o & n2692_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2722_o = n2689_o & n2691_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2723_o = n2690_o & n2692_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2724_o = n1721_o[1];
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2725_o = ~n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2726_o = n2693_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2727_o = n2693_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2728_o = n2694_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2729_o = n2694_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2730_o = n2695_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2731_o = n2695_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2732_o = n2696_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2733_o = n2696_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2734_o = n2697_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2735_o = n2697_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2736_o = n2698_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2737_o = n2698_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2738_o = n2699_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2739_o = n2699_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2740_o = n2700_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2741_o = n2700_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2742_o = n2701_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2743_o = n2701_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2744_o = n2702_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2745_o = n2702_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2746_o = n2703_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2747_o = n2703_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2748_o = n2704_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2749_o = n2704_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2750_o = n2705_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2751_o = n2705_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2752_o = n2706_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2753_o = n2706_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2754_o = n2707_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2755_o = n2707_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2756_o = n2708_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2757_o = n2708_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2758_o = n2709_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2759_o = n2709_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2760_o = n2710_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2761_o = n2710_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2762_o = n2711_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2763_o = n2711_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2764_o = n2712_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2765_o = n2712_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2766_o = n2713_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2767_o = n2713_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2768_o = n2714_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2769_o = n2714_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2770_o = n2715_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2771_o = n2715_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2772_o = n2716_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2773_o = n2716_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2774_o = n2717_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2775_o = n2717_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2776_o = n2718_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2777_o = n2718_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2778_o = n2719_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2779_o = n2719_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2780_o = n2720_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2781_o = n2720_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2782_o = n2721_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2783_o = n2721_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2784_o = n2722_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2785_o = n2722_o & n2724_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2786_o = n2723_o & n2725_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2787_o = n1721_o[0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2788_o = ~n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2789_o = n2726_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2790_o = n2726_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2791_o = n2727_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2792_o = n2727_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2793_o = n2728_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2794_o = n2728_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2795_o = n2729_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2796_o = n2729_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2797_o = n2730_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2798_o = n2730_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2799_o = n2731_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2800_o = n2731_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2801_o = n2732_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2802_o = n2732_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2803_o = n2733_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2804_o = n2733_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2805_o = n2734_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2806_o = n2734_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2807_o = n2735_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2808_o = n2735_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2809_o = n2736_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2810_o = n2736_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2811_o = n2737_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2812_o = n2737_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2813_o = n2738_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2814_o = n2738_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2815_o = n2739_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2816_o = n2739_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2817_o = n2740_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2818_o = n2740_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2819_o = n2741_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2820_o = n2741_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2821_o = n2742_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2822_o = n2742_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2823_o = n2743_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2824_o = n2743_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2825_o = n2744_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2826_o = n2744_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2827_o = n2745_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2828_o = n2745_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2829_o = n2746_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2830_o = n2746_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2831_o = n2747_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2832_o = n2747_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2833_o = n2748_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2834_o = n2748_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2835_o = n2749_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2836_o = n2749_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2837_o = n2750_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2838_o = n2750_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2839_o = n2751_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2840_o = n2751_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2841_o = n2752_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2842_o = n2752_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2843_o = n2753_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2844_o = n2753_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2845_o = n2754_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2846_o = n2754_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2847_o = n2755_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2848_o = n2755_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2849_o = n2756_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2850_o = n2756_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2851_o = n2757_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2852_o = n2757_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2853_o = n2758_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2854_o = n2758_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2855_o = n2759_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2856_o = n2759_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2857_o = n2760_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2858_o = n2760_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2859_o = n2761_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2860_o = n2761_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2861_o = n2762_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2862_o = n2762_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2863_o = n2763_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2864_o = n2763_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2865_o = n2764_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2866_o = n2764_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2867_o = n2765_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2868_o = n2765_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2869_o = n2766_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2870_o = n2766_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2871_o = n2767_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2872_o = n2767_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2873_o = n2768_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2874_o = n2768_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2875_o = n2769_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2876_o = n2769_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2877_o = n2770_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2878_o = n2770_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2879_o = n2771_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2880_o = n2771_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2881_o = n2772_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2882_o = n2772_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2883_o = n2773_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2884_o = n2773_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2885_o = n2774_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2886_o = n2774_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2887_o = n2775_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2888_o = n2775_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2889_o = n2776_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2890_o = n2776_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2891_o = n2777_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2892_o = n2777_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2893_o = n2778_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2894_o = n2778_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2895_o = n2779_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2896_o = n2779_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2897_o = n2780_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2898_o = n2780_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2899_o = n2781_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2900_o = n2781_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2901_o = n2782_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2902_o = n2782_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2903_o = n2783_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2904_o = n2783_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2905_o = n2784_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2906_o = n2784_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2907_o = n2785_o & n2788_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2908_o = n2785_o & n2787_o;
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2909_o = n2786_o & n2788_o;
  assign n2910_o = n1339_o[7:0];
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2911_o = n2789_o ? m_wr_reg : n2910_o;
  assign n2912_o = n2911_o[0];
  assign n2913_o = n2911_o[7:1];
  assign n2914_o = n1339_o[8];
  assign n2915_o = {n2914_o, n2913_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2916_o = n2790_o ? m_wr_reg : n2915_o;
  assign n2917_o = n2916_o[0];
  assign n2918_o = n2916_o[7:1];
  assign n2919_o = n1339_o[9];
  assign n2920_o = {n2919_o, n2918_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2921_o = n2791_o ? m_wr_reg : n2920_o;
  assign n2922_o = n2921_o[0];
  assign n2923_o = n2921_o[7:1];
  assign n2924_o = n1339_o[10];
  assign n2925_o = {n2924_o, n2923_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2926_o = n2792_o ? m_wr_reg : n2925_o;
  assign n2927_o = n2926_o[0];
  assign n2928_o = n2926_o[7:1];
  assign n2929_o = n1339_o[11];
  assign n2930_o = {n2929_o, n2928_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2931_o = n2793_o ? m_wr_reg : n2930_o;
  assign n2932_o = n2931_o[0];
  assign n2933_o = n2931_o[7:1];
  assign n2934_o = n1339_o[12];
  assign n2935_o = {n2934_o, n2933_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2936_o = n2794_o ? m_wr_reg : n2935_o;
  assign n2937_o = n2936_o[0];
  assign n2938_o = n2936_o[7:1];
  assign n2939_o = n1339_o[13];
  assign n2940_o = {n2939_o, n2938_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2941_o = n2795_o ? m_wr_reg : n2940_o;
  assign n2942_o = n2941_o[0];
  assign n2943_o = n2941_o[7:1];
  assign n2944_o = n1339_o[14];
  assign n2945_o = {n2944_o, n2943_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2946_o = n2796_o ? m_wr_reg : n2945_o;
  assign n2947_o = n2946_o[0];
  assign n2948_o = n2946_o[7:1];
  assign n2949_o = n1339_o[15];
  assign n2950_o = {n2949_o, n2948_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2951_o = n2797_o ? m_wr_reg : n2950_o;
  assign n2952_o = n2951_o[0];
  assign n2953_o = n2951_o[7:1];
  assign n2954_o = n1339_o[16];
  assign n2955_o = {n2954_o, n2953_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2956_o = n2798_o ? m_wr_reg : n2955_o;
  assign n2957_o = n2956_o[0];
  assign n2958_o = n2956_o[7:1];
  assign n2959_o = n1339_o[17];
  assign n2960_o = {n2959_o, n2958_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2961_o = n2799_o ? m_wr_reg : n2960_o;
  assign n2962_o = n2961_o[0];
  assign n2963_o = n2961_o[7:1];
  assign n2964_o = n1339_o[18];
  assign n2965_o = {n2964_o, n2963_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2966_o = n2800_o ? m_wr_reg : n2965_o;
  assign n2967_o = n2966_o[0];
  assign n2968_o = n2966_o[7:1];
  assign n2969_o = n1339_o[19];
  assign n2970_o = {n2969_o, n2968_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2971_o = n2801_o ? m_wr_reg : n2970_o;
  assign n2972_o = n2971_o[0];
  assign n2973_o = n2971_o[7:1];
  assign n2974_o = n1339_o[20];
  assign n2975_o = {n2974_o, n2973_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2976_o = n2802_o ? m_wr_reg : n2975_o;
  assign n2977_o = n2976_o[0];
  assign n2978_o = n2976_o[7:1];
  assign n2979_o = n1339_o[21];
  assign n2980_o = {n2979_o, n2978_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2981_o = n2803_o ? m_wr_reg : n2980_o;
  assign n2982_o = n2981_o[0];
  assign n2983_o = n2981_o[7:1];
  assign n2984_o = n1339_o[22];
  assign n2985_o = {n2984_o, n2983_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2986_o = n2804_o ? m_wr_reg : n2985_o;
  assign n2987_o = n2986_o[0];
  assign n2988_o = n2986_o[7:1];
  assign n2989_o = n1339_o[23];
  assign n2990_o = {n2989_o, n2988_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2991_o = n2805_o ? m_wr_reg : n2990_o;
  assign n2992_o = n2991_o[0];
  assign n2993_o = n2991_o[7:1];
  assign n2994_o = n1339_o[24];
  assign n2995_o = {n2994_o, n2993_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n2996_o = n2806_o ? m_wr_reg : n2995_o;
  assign n2997_o = n2996_o[0];
  assign n2998_o = n2996_o[7:1];
  assign n2999_o = n1339_o[25];
  assign n3000_o = {n2999_o, n2998_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3001_o = n2807_o ? m_wr_reg : n3000_o;
  assign n3002_o = n3001_o[0];
  assign n3003_o = n3001_o[7:1];
  assign n3004_o = n1339_o[26];
  assign n3005_o = {n3004_o, n3003_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3006_o = n2808_o ? m_wr_reg : n3005_o;
  assign n3007_o = n3006_o[0];
  assign n3008_o = n3006_o[7:1];
  assign n3009_o = n1339_o[27];
  assign n3010_o = {n3009_o, n3008_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3011_o = n2809_o ? m_wr_reg : n3010_o;
  assign n3012_o = n3011_o[0];
  assign n3013_o = n3011_o[7:1];
  assign n3014_o = n1339_o[28];
  assign n3015_o = {n3014_o, n3013_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3016_o = n2810_o ? m_wr_reg : n3015_o;
  assign n3017_o = n3016_o[0];
  assign n3018_o = n3016_o[7:1];
  assign n3019_o = n1339_o[29];
  assign n3020_o = {n3019_o, n3018_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3021_o = n2811_o ? m_wr_reg : n3020_o;
  assign n3022_o = n3021_o[0];
  assign n3023_o = n3021_o[7:1];
  assign n3024_o = n1339_o[30];
  assign n3025_o = {n3024_o, n3023_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3026_o = n2812_o ? m_wr_reg : n3025_o;
  assign n3027_o = n3026_o[0];
  assign n3028_o = n3026_o[7:1];
  assign n3029_o = n1339_o[31];
  assign n3030_o = {n3029_o, n3028_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3031_o = n2813_o ? m_wr_reg : n3030_o;
  assign n3032_o = n3031_o[0];
  assign n3033_o = n3031_o[7:1];
  assign n3034_o = n1339_o[32];
  assign n3035_o = {n3034_o, n3033_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3036_o = n2814_o ? m_wr_reg : n3035_o;
  assign n3037_o = n3036_o[0];
  assign n3038_o = n3036_o[7:1];
  assign n3039_o = n1339_o[33];
  assign n3040_o = {n3039_o, n3038_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3041_o = n2815_o ? m_wr_reg : n3040_o;
  assign n3042_o = n3041_o[0];
  assign n3043_o = n3041_o[7:1];
  assign n3044_o = n1339_o[34];
  assign n3045_o = {n3044_o, n3043_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3046_o = n2816_o ? m_wr_reg : n3045_o;
  assign n3047_o = n3046_o[0];
  assign n3048_o = n3046_o[7:1];
  assign n3049_o = n1339_o[35];
  assign n3050_o = {n3049_o, n3048_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3051_o = n2817_o ? m_wr_reg : n3050_o;
  assign n3052_o = n3051_o[0];
  assign n3053_o = n3051_o[7:1];
  assign n3054_o = n1339_o[36];
  assign n3055_o = {n3054_o, n3053_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3056_o = n2818_o ? m_wr_reg : n3055_o;
  assign n3057_o = n3056_o[0];
  assign n3058_o = n3056_o[7:1];
  assign n3059_o = n1339_o[37];
  assign n3060_o = {n3059_o, n3058_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3061_o = n2819_o ? m_wr_reg : n3060_o;
  assign n3062_o = n3061_o[0];
  assign n3063_o = n3061_o[7:1];
  assign n3064_o = n1339_o[38];
  assign n3065_o = {n3064_o, n3063_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3066_o = n2820_o ? m_wr_reg : n3065_o;
  assign n3067_o = n3066_o[0];
  assign n3068_o = n3066_o[7:1];
  assign n3069_o = n1339_o[39];
  assign n3070_o = {n3069_o, n3068_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3071_o = n2821_o ? m_wr_reg : n3070_o;
  assign n3072_o = n3071_o[0];
  assign n3073_o = n3071_o[7:1];
  assign n3074_o = n1339_o[40];
  assign n3075_o = {n3074_o, n3073_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3076_o = n2822_o ? m_wr_reg : n3075_o;
  assign n3077_o = n3076_o[0];
  assign n3078_o = n3076_o[7:1];
  assign n3079_o = n1339_o[41];
  assign n3080_o = {n3079_o, n3078_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3081_o = n2823_o ? m_wr_reg : n3080_o;
  assign n3082_o = n3081_o[0];
  assign n3083_o = n3081_o[7:1];
  assign n3084_o = n1339_o[42];
  assign n3085_o = {n3084_o, n3083_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3086_o = n2824_o ? m_wr_reg : n3085_o;
  assign n3087_o = n3086_o[0];
  assign n3088_o = n3086_o[7:1];
  assign n3089_o = n1339_o[43];
  assign n3090_o = {n3089_o, n3088_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3091_o = n2825_o ? m_wr_reg : n3090_o;
  assign n3092_o = n3091_o[0];
  assign n3093_o = n3091_o[7:1];
  assign n3094_o = n1339_o[44];
  assign n3095_o = {n3094_o, n3093_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3096_o = n2826_o ? m_wr_reg : n3095_o;
  assign n3097_o = n3096_o[0];
  assign n3098_o = n3096_o[7:1];
  assign n3099_o = n1339_o[45];
  assign n3100_o = {n3099_o, n3098_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3101_o = n2827_o ? m_wr_reg : n3100_o;
  assign n3102_o = n3101_o[0];
  assign n3103_o = n3101_o[7:1];
  assign n3104_o = n1339_o[46];
  assign n3105_o = {n3104_o, n3103_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3106_o = n2828_o ? m_wr_reg : n3105_o;
  assign n3107_o = n3106_o[0];
  assign n3108_o = n3106_o[7:1];
  assign n3109_o = n1339_o[47];
  assign n3110_o = {n3109_o, n3108_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3111_o = n2829_o ? m_wr_reg : n3110_o;
  assign n3112_o = n3111_o[0];
  assign n3113_o = n3111_o[7:1];
  assign n3114_o = n1339_o[48];
  assign n3115_o = {n3114_o, n3113_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3116_o = n2830_o ? m_wr_reg : n3115_o;
  assign n3117_o = n3116_o[0];
  assign n3118_o = n3116_o[7:1];
  assign n3119_o = n1339_o[49];
  assign n3120_o = {n3119_o, n3118_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3121_o = n2831_o ? m_wr_reg : n3120_o;
  assign n3122_o = n3121_o[0];
  assign n3123_o = n3121_o[7:1];
  assign n3124_o = n1339_o[50];
  assign n3125_o = {n3124_o, n3123_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3126_o = n2832_o ? m_wr_reg : n3125_o;
  assign n3127_o = n3126_o[0];
  assign n3128_o = n3126_o[7:1];
  assign n3129_o = n1339_o[51];
  assign n3130_o = {n3129_o, n3128_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3131_o = n2833_o ? m_wr_reg : n3130_o;
  assign n3132_o = n3131_o[0];
  assign n3133_o = n3131_o[7:1];
  assign n3134_o = n1339_o[52];
  assign n3135_o = {n3134_o, n3133_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3136_o = n2834_o ? m_wr_reg : n3135_o;
  assign n3137_o = n3136_o[0];
  assign n3138_o = n3136_o[7:1];
  assign n3139_o = n1339_o[53];
  assign n3140_o = {n3139_o, n3138_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3141_o = n2835_o ? m_wr_reg : n3140_o;
  assign n3142_o = n3141_o[0];
  assign n3143_o = n3141_o[7:1];
  assign n3144_o = n1339_o[54];
  assign n3145_o = {n3144_o, n3143_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3146_o = n2836_o ? m_wr_reg : n3145_o;
  assign n3147_o = n3146_o[0];
  assign n3148_o = n3146_o[7:1];
  assign n3149_o = n1339_o[55];
  assign n3150_o = {n3149_o, n3148_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3151_o = n2837_o ? m_wr_reg : n3150_o;
  assign n3152_o = n3151_o[0];
  assign n3153_o = n3151_o[7:1];
  assign n3154_o = n1339_o[56];
  assign n3155_o = {n3154_o, n3153_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3156_o = n2838_o ? m_wr_reg : n3155_o;
  assign n3157_o = n3156_o[0];
  assign n3158_o = n3156_o[7:1];
  assign n3159_o = n1339_o[57];
  assign n3160_o = {n3159_o, n3158_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3161_o = n2839_o ? m_wr_reg : n3160_o;
  assign n3162_o = n3161_o[0];
  assign n3163_o = n3161_o[7:1];
  assign n3164_o = n1339_o[58];
  assign n3165_o = {n3164_o, n3163_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3166_o = n2840_o ? m_wr_reg : n3165_o;
  assign n3167_o = n3166_o[0];
  assign n3168_o = n3166_o[7:1];
  assign n3169_o = n1339_o[59];
  assign n3170_o = {n3169_o, n3168_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3171_o = n2841_o ? m_wr_reg : n3170_o;
  assign n3172_o = n3171_o[0];
  assign n3173_o = n3171_o[7:1];
  assign n3174_o = n1339_o[60];
  assign n3175_o = {n3174_o, n3173_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3176_o = n2842_o ? m_wr_reg : n3175_o;
  assign n3177_o = n3176_o[0];
  assign n3178_o = n3176_o[7:1];
  assign n3179_o = n1339_o[61];
  assign n3180_o = {n3179_o, n3178_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3181_o = n2843_o ? m_wr_reg : n3180_o;
  assign n3182_o = n3181_o[0];
  assign n3183_o = n3181_o[7:1];
  assign n3184_o = n1339_o[62];
  assign n3185_o = {n3184_o, n3183_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3186_o = n2844_o ? m_wr_reg : n3185_o;
  assign n3187_o = n3186_o[0];
  assign n3188_o = n3186_o[7:1];
  assign n3189_o = n1339_o[63];
  assign n3190_o = {n3189_o, n3188_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3191_o = n2845_o ? m_wr_reg : n3190_o;
  assign n3192_o = n3191_o[0];
  assign n3193_o = n3191_o[7:1];
  assign n3194_o = n1339_o[64];
  assign n3195_o = {n3194_o, n3193_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3196_o = n2846_o ? m_wr_reg : n3195_o;
  assign n3197_o = n3196_o[0];
  assign n3198_o = n3196_o[7:1];
  assign n3199_o = n1339_o[65];
  assign n3200_o = {n3199_o, n3198_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3201_o = n2847_o ? m_wr_reg : n3200_o;
  assign n3202_o = n3201_o[0];
  assign n3203_o = n3201_o[7:1];
  assign n3204_o = n1339_o[66];
  assign n3205_o = {n3204_o, n3203_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3206_o = n2848_o ? m_wr_reg : n3205_o;
  assign n3207_o = n3206_o[0];
  assign n3208_o = n3206_o[7:1];
  assign n3209_o = n1339_o[67];
  assign n3210_o = {n3209_o, n3208_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3211_o = n2849_o ? m_wr_reg : n3210_o;
  assign n3212_o = n3211_o[0];
  assign n3213_o = n3211_o[7:1];
  assign n3214_o = n1339_o[68];
  assign n3215_o = {n3214_o, n3213_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3216_o = n2850_o ? m_wr_reg : n3215_o;
  assign n3217_o = n3216_o[0];
  assign n3218_o = n3216_o[7:1];
  assign n3219_o = n1339_o[69];
  assign n3220_o = {n3219_o, n3218_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3221_o = n2851_o ? m_wr_reg : n3220_o;
  assign n3222_o = n3221_o[0];
  assign n3223_o = n3221_o[7:1];
  assign n3224_o = n1339_o[70];
  assign n3225_o = {n3224_o, n3223_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3226_o = n2852_o ? m_wr_reg : n3225_o;
  assign n3227_o = n3226_o[0];
  assign n3228_o = n3226_o[7:1];
  assign n3229_o = n1339_o[71];
  assign n3230_o = {n3229_o, n3228_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3231_o = n2853_o ? m_wr_reg : n3230_o;
  assign n3232_o = n3231_o[0];
  assign n3233_o = n3231_o[7:1];
  assign n3234_o = n1339_o[72];
  assign n3235_o = {n3234_o, n3233_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3236_o = n2854_o ? m_wr_reg : n3235_o;
  assign n3237_o = n3236_o[0];
  assign n3238_o = n3236_o[7:1];
  assign n3239_o = n1339_o[73];
  assign n3240_o = {n3239_o, n3238_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3241_o = n2855_o ? m_wr_reg : n3240_o;
  assign n3242_o = n3241_o[0];
  assign n3243_o = n3241_o[7:1];
  assign n3244_o = n1339_o[74];
  assign n3245_o = {n3244_o, n3243_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3246_o = n2856_o ? m_wr_reg : n3245_o;
  assign n3247_o = n3246_o[0];
  assign n3248_o = n3246_o[7:1];
  assign n3249_o = n1339_o[75];
  assign n3250_o = {n3249_o, n3248_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3251_o = n2857_o ? m_wr_reg : n3250_o;
  assign n3252_o = n3251_o[0];
  assign n3253_o = n3251_o[7:1];
  assign n3254_o = n1339_o[76];
  assign n3255_o = {n3254_o, n3253_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3256_o = n2858_o ? m_wr_reg : n3255_o;
  assign n3257_o = n3256_o[0];
  assign n3258_o = n3256_o[7:1];
  assign n3259_o = n1339_o[77];
  assign n3260_o = {n3259_o, n3258_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3261_o = n2859_o ? m_wr_reg : n3260_o;
  assign n3262_o = n3261_o[0];
  assign n3263_o = n3261_o[7:1];
  assign n3264_o = n1339_o[78];
  assign n3265_o = {n3264_o, n3263_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3266_o = n2860_o ? m_wr_reg : n3265_o;
  assign n3267_o = n3266_o[0];
  assign n3268_o = n3266_o[7:1];
  assign n3269_o = n1339_o[79];
  assign n3270_o = {n3269_o, n3268_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3271_o = n2861_o ? m_wr_reg : n3270_o;
  assign n3272_o = n3271_o[0];
  assign n3273_o = n3271_o[7:1];
  assign n3274_o = n1339_o[80];
  assign n3275_o = {n3274_o, n3273_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3276_o = n2862_o ? m_wr_reg : n3275_o;
  assign n3277_o = n3276_o[0];
  assign n3278_o = n3276_o[7:1];
  assign n3279_o = n1339_o[81];
  assign n3280_o = {n3279_o, n3278_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3281_o = n2863_o ? m_wr_reg : n3280_o;
  assign n3282_o = n3281_o[0];
  assign n3283_o = n3281_o[7:1];
  assign n3284_o = n1339_o[82];
  assign n3285_o = {n3284_o, n3283_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3286_o = n2864_o ? m_wr_reg : n3285_o;
  assign n3287_o = n3286_o[0];
  assign n3288_o = n3286_o[7:1];
  assign n3289_o = n1339_o[83];
  assign n3290_o = {n3289_o, n3288_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3291_o = n2865_o ? m_wr_reg : n3290_o;
  assign n3292_o = n3291_o[0];
  assign n3293_o = n3291_o[7:1];
  assign n3294_o = n1339_o[84];
  assign n3295_o = {n3294_o, n3293_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3296_o = n2866_o ? m_wr_reg : n3295_o;
  assign n3297_o = n3296_o[0];
  assign n3298_o = n3296_o[7:1];
  assign n3299_o = n1339_o[85];
  assign n3300_o = {n3299_o, n3298_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3301_o = n2867_o ? m_wr_reg : n3300_o;
  assign n3302_o = n3301_o[0];
  assign n3303_o = n3301_o[7:1];
  assign n3304_o = n1339_o[86];
  assign n3305_o = {n3304_o, n3303_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3306_o = n2868_o ? m_wr_reg : n3305_o;
  assign n3307_o = n3306_o[0];
  assign n3308_o = n3306_o[7:1];
  assign n3309_o = n1339_o[87];
  assign n3310_o = {n3309_o, n3308_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3311_o = n2869_o ? m_wr_reg : n3310_o;
  assign n3312_o = n3311_o[0];
  assign n3313_o = n3311_o[7:1];
  assign n3314_o = n1339_o[88];
  assign n3315_o = {n3314_o, n3313_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3316_o = n2870_o ? m_wr_reg : n3315_o;
  assign n3317_o = n3316_o[0];
  assign n3318_o = n3316_o[7:1];
  assign n3319_o = n1339_o[89];
  assign n3320_o = {n3319_o, n3318_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3321_o = n2871_o ? m_wr_reg : n3320_o;
  assign n3322_o = n3321_o[0];
  assign n3323_o = n3321_o[7:1];
  assign n3324_o = n1339_o[90];
  assign n3325_o = {n3324_o, n3323_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3326_o = n2872_o ? m_wr_reg : n3325_o;
  assign n3327_o = n3326_o[0];
  assign n3328_o = n3326_o[7:1];
  assign n3329_o = n1339_o[91];
  assign n3330_o = {n3329_o, n3328_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3331_o = n2873_o ? m_wr_reg : n3330_o;
  assign n3332_o = n3331_o[0];
  assign n3333_o = n3331_o[7:1];
  assign n3334_o = n1339_o[92];
  assign n3335_o = {n3334_o, n3333_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3336_o = n2874_o ? m_wr_reg : n3335_o;
  assign n3337_o = n3336_o[0];
  assign n3338_o = n3336_o[7:1];
  assign n3339_o = n1339_o[93];
  assign n3340_o = {n3339_o, n3338_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3341_o = n2875_o ? m_wr_reg : n3340_o;
  assign n3342_o = n3341_o[0];
  assign n3343_o = n3341_o[7:1];
  assign n3344_o = n1339_o[94];
  assign n3345_o = {n3344_o, n3343_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3346_o = n2876_o ? m_wr_reg : n3345_o;
  assign n3347_o = n3346_o[0];
  assign n3348_o = n3346_o[7:1];
  assign n3349_o = n1339_o[95];
  assign n3350_o = {n3349_o, n3348_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3351_o = n2877_o ? m_wr_reg : n3350_o;
  assign n3352_o = n3351_o[0];
  assign n3353_o = n3351_o[7:1];
  assign n3354_o = n1339_o[96];
  assign n3355_o = {n3354_o, n3353_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3356_o = n2878_o ? m_wr_reg : n3355_o;
  assign n3357_o = n3356_o[0];
  assign n3358_o = n3356_o[7:1];
  assign n3359_o = n1339_o[97];
  assign n3360_o = {n3359_o, n3358_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3361_o = n2879_o ? m_wr_reg : n3360_o;
  assign n3362_o = n3361_o[0];
  assign n3363_o = n3361_o[7:1];
  assign n3364_o = n1339_o[98];
  assign n3365_o = {n3364_o, n3363_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3366_o = n2880_o ? m_wr_reg : n3365_o;
  assign n3367_o = n3366_o[0];
  assign n3368_o = n3366_o[7:1];
  assign n3369_o = n1339_o[99];
  assign n3370_o = {n3369_o, n3368_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3371_o = n2881_o ? m_wr_reg : n3370_o;
  assign n3372_o = n3371_o[0];
  assign n3373_o = n3371_o[7:1];
  assign n3374_o = n1339_o[100];
  assign n3375_o = {n3374_o, n3373_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3376_o = n2882_o ? m_wr_reg : n3375_o;
  assign n3377_o = n3376_o[0];
  assign n3378_o = n3376_o[7:1];
  assign n3379_o = n1339_o[101];
  assign n3380_o = {n3379_o, n3378_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3381_o = n2883_o ? m_wr_reg : n3380_o;
  assign n3382_o = n3381_o[0];
  assign n3383_o = n3381_o[7:1];
  assign n3384_o = n1339_o[102];
  assign n3385_o = {n3384_o, n3383_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3386_o = n2884_o ? m_wr_reg : n3385_o;
  assign n3387_o = n3386_o[0];
  assign n3388_o = n3386_o[7:1];
  assign n3389_o = n1339_o[103];
  assign n3390_o = {n3389_o, n3388_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3391_o = n2885_o ? m_wr_reg : n3390_o;
  assign n3392_o = n3391_o[0];
  assign n3393_o = n3391_o[7:1];
  assign n3394_o = n1339_o[104];
  assign n3395_o = {n3394_o, n3393_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3396_o = n2886_o ? m_wr_reg : n3395_o;
  assign n3397_o = n3396_o[0];
  assign n3398_o = n3396_o[7:1];
  assign n3399_o = n1339_o[105];
  assign n3400_o = {n3399_o, n3398_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3401_o = n2887_o ? m_wr_reg : n3400_o;
  assign n3402_o = n3401_o[0];
  assign n3403_o = n3401_o[7:1];
  assign n3404_o = n1339_o[106];
  assign n3405_o = {n3404_o, n3403_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3406_o = n2888_o ? m_wr_reg : n3405_o;
  assign n3407_o = n3406_o[0];
  assign n3408_o = n3406_o[7:1];
  assign n3409_o = n1339_o[107];
  assign n3410_o = {n3409_o, n3408_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3411_o = n2889_o ? m_wr_reg : n3410_o;
  assign n3412_o = n3411_o[0];
  assign n3413_o = n3411_o[7:1];
  assign n3414_o = n1339_o[108];
  assign n3415_o = {n3414_o, n3413_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3416_o = n2890_o ? m_wr_reg : n3415_o;
  assign n3417_o = n3416_o[0];
  assign n3418_o = n3416_o[7:1];
  assign n3419_o = n1339_o[109];
  assign n3420_o = {n3419_o, n3418_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3421_o = n2891_o ? m_wr_reg : n3420_o;
  assign n3422_o = n3421_o[0];
  assign n3423_o = n3421_o[7:1];
  assign n3424_o = n1339_o[110];
  assign n3425_o = {n3424_o, n3423_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3426_o = n2892_o ? m_wr_reg : n3425_o;
  assign n3427_o = n3426_o[0];
  assign n3428_o = n3426_o[7:1];
  assign n3429_o = n1339_o[111];
  assign n3430_o = {n3429_o, n3428_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3431_o = n2893_o ? m_wr_reg : n3430_o;
  assign n3432_o = n3431_o[0];
  assign n3433_o = n3431_o[7:1];
  assign n3434_o = n1339_o[112];
  assign n3435_o = {n3434_o, n3433_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3436_o = n2894_o ? m_wr_reg : n3435_o;
  assign n3437_o = n3436_o[0];
  assign n3438_o = n3436_o[7:1];
  assign n3439_o = n1339_o[113];
  assign n3440_o = {n3439_o, n3438_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3441_o = n2895_o ? m_wr_reg : n3440_o;
  assign n3442_o = n3441_o[0];
  assign n3443_o = n3441_o[7:1];
  assign n3444_o = n1339_o[114];
  assign n3445_o = {n3444_o, n3443_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3446_o = n2896_o ? m_wr_reg : n3445_o;
  assign n3447_o = n3446_o[0];
  assign n3448_o = n3446_o[7:1];
  assign n3449_o = n1339_o[115];
  assign n3450_o = {n3449_o, n3448_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3451_o = n2897_o ? m_wr_reg : n3450_o;
  assign n3452_o = n3451_o[0];
  assign n3453_o = n3451_o[7:1];
  assign n3454_o = n1339_o[116];
  assign n3455_o = {n3454_o, n3453_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3456_o = n2898_o ? m_wr_reg : n3455_o;
  assign n3457_o = n3456_o[0];
  assign n3458_o = n3456_o[7:1];
  assign n3459_o = n1339_o[117];
  assign n3460_o = {n3459_o, n3458_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3461_o = n2899_o ? m_wr_reg : n3460_o;
  assign n3462_o = n3461_o[0];
  assign n3463_o = n3461_o[7:1];
  assign n3464_o = n1339_o[118];
  assign n3465_o = {n3464_o, n3463_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3466_o = n2900_o ? m_wr_reg : n3465_o;
  assign n3467_o = n3466_o[0];
  assign n3468_o = n3466_o[7:1];
  assign n3469_o = n1339_o[119];
  assign n3470_o = {n3469_o, n3468_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3471_o = n2901_o ? m_wr_reg : n3470_o;
  assign n3472_o = n3471_o[0];
  assign n3473_o = n3471_o[7:1];
  assign n3474_o = n1339_o[120];
  assign n3475_o = {n3474_o, n3473_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3476_o = n2902_o ? m_wr_reg : n3475_o;
  assign n3477_o = n3476_o[0];
  assign n3478_o = n3476_o[7:1];
  assign n3479_o = n1339_o[121];
  assign n3480_o = {n3479_o, n3478_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3481_o = n2903_o ? m_wr_reg : n3480_o;
  assign n3482_o = n3481_o[0];
  assign n3483_o = n3481_o[7:1];
  assign n3484_o = n1339_o[122];
  assign n3485_o = {n3484_o, n3483_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3486_o = n2904_o ? m_wr_reg : n3485_o;
  assign n3487_o = n3486_o[0];
  assign n3488_o = n3486_o[7:1];
  assign n3489_o = n1339_o[123];
  assign n3490_o = {n3489_o, n3488_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3491_o = n2905_o ? m_wr_reg : n3490_o;
  assign n3492_o = n3491_o[0];
  assign n3493_o = n3491_o[7:1];
  assign n3494_o = n1339_o[124];
  assign n3495_o = {n3494_o, n3493_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3496_o = n2906_o ? m_wr_reg : n3495_o;
  assign n3497_o = n3496_o[0];
  assign n3498_o = n3496_o[7:1];
  assign n3499_o = n1339_o[125];
  assign n3500_o = {n3499_o, n3498_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3501_o = n2907_o ? m_wr_reg : n3500_o;
  assign n3502_o = n3501_o[0];
  assign n3503_o = n3501_o[7:1];
  assign n3504_o = n1339_o[126];
  assign n3505_o = {n3504_o, n3503_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3506_o = n2908_o ? m_wr_reg : n3505_o;
  assign n3507_o = n3506_o[0];
  assign n3508_o = n3506_o[7:1];
  assign n3509_o = n1339_o[127];
  assign n3510_o = {n3509_o, n3508_o};
  /* /home/claude/exl100/rtl/TMS5220.vhd:854:33  */
  assign n3511_o = n2909_o ? m_wr_reg : n3510_o;
  assign n3512_o = {n3511_o, n3507_o, n3502_o, n3497_o, n3492_o, n3487_o, n3482_o, n3477_o, n3472_o, n3467_o, n3462_o, n3457_o, n3452_o, n3447_o, n3442_o, n3437_o, n3432_o, n3427_o, n3422_o, n3417_o, n3412_o, n3407_o, n3402_o, n3397_o, n3392_o, n3387_o, n3382_o, n3377_o, n3372_o, n3367_o, n3362_o, n3357_o, n3352_o, n3347_o, n3342_o, n3337_o, n3332_o, n3327_o, n3322_o, n3317_o, n3312_o, n3307_o, n3302_o, n3297_o, n3292_o, n3287_o, n3282_o, n3277_o, n3272_o, n3267_o, n3262_o, n3257_o, n3252_o, n3247_o, n3242_o, n3237_o, n3232_o, n3227_o, n3222_o, n3217_o, n3212_o, n3207_o, n3202_o, n3197_o, n3192_o, n3187_o, n3182_o, n3177_o, n3172_o, n3167_o, n3162_o, n3157_o, n3152_o, n3147_o, n3142_o, n3137_o, n3132_o, n3127_o, n3122_o, n3117_o, n3112_o, n3107_o, n3102_o, n3097_o, n3092_o, n3087_o, n3082_o, n3077_o, n3072_o, n3067_o, n3062_o, n3057_o, n3052_o, n3047_o, n3042_o, n3037_o, n3032_o, n3027_o, n3022_o, n3017_o, n3012_o, n3007_o, n3002_o, n2997_o, n2992_o, n2987_o, n2982_o, n2977_o, n2972_o, n2967_o, n2962_o, n2957_o, n2952_o, n2947_o, n2942_o, n2937_o, n2932_o, n2927_o, n2922_o, n2917_o, n2912_o};
endmodule

