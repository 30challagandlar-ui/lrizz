cat > /mnt/user-data/outputs/jjk_game.html << 'ENDOFFILE'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>CURSED STICKS: Jujutsu Showdown</title>
<style>
*{margin:0;padding:0;box-sizing:border-box}
body{background:#000;overflow:hidden;font-family:'Georgia',serif;user-select:none}
canvas{display:block}
</style>
</head>
<body>
<canvas id="c"></canvas>
<script>
const canvas=document.getElementById('c');
const ctx=canvas.getContext('2d');
canvas.width=window.innerWidth;
canvas.height=window.innerHeight;
const W=canvas.width,H=canvas.height;
const GY=H*0.80;
const S=Math.min(W/1280,H/720);

const CHARS=[
  {name:"Itadori Yuji",type:"sorcerer",grade:"Special",col:"#ff6b6b",acc:"#ff2244",sp:8,pw:9,df:7,ce:6,t1:{n:"Divergent Fist",k:"乖離拳",c:20,d:1.5},t2:{n:"Manji Kick",k:"卍蹴り",c:30,d:2.0},t3:{n:"Black Flash",k:"黒閃",c:45,d:3.2},dom:{n:"Limitless Fury",k:"無限怒り"}},
  {name:"Megumi Fushiguro",type:"sorcerer",grade:"Grade 1",col:"#4a90d9",acc:"#00aaff",sp:7,pw:7,df:8,ce:7,t1:{n:"Divine Dogs",k:"神犬",c:20,d:1.4},t2:{n:"Toad Shadow",k:"蝦蟇",c:30,d:1.8},t3:{n:"Eight-Handled Sword",k:"八握剣",c:45,d:2.8},dom:{n:"Chimera Shadow Garden",k:"嵌合暗翳庭"}},
  {name:"Nobara Kugisaki",type:"sorcerer",grade:"Grade 3",col:"#f4a261",acc:"#ff7700",sp:6,pw:8,df:6,ce:7,t1:{n:"Straw Doll",k:"藁人形",c:20,d:1.6},t2:{n:"Resonance",k:"共鳴り",c:30,d:2.2},t3:{n:"Hairpin",k:"髪留め",c:40,d:2.6},dom:{n:"Hairpin Garden",k:"髪留め庭"}},
  {name:"Satoru Gojo",type:"sorcerer",grade:"Special",col:"#a8e6cf",acc:"#00ffaa",sp:10,pw:10,df:10,ce:10,t1:{n:"Infinity",k:"無量空処",c:15,d:1.2},t2:{n:"Red",k:"蒼",c:35,d:2.5},t3:{n:"Purple",k:"虚式茈",c:60,d:4.5},dom:{n:"Infinite Void",k:"無量空処"}},
  {name:"Nanami Kento",type:"sorcerer",grade:"Grade 1",col:"#d4a574",acc:"#ffcc44",sp:6,pw:8,df:9,ce:7,t1:{n:"Ratio Technique",k:"十劃呪法",c:25,d:1.8},t2:{n:"Overtime",k:"時間外労働",c:35,d:2.4},t3:{n:"Collapse",k:"崩壊",c:45,d:3.0},dom:{n:"Time Ratio Domain",k:"時間比率域"}},
  {name:"Maki Zenin",type:"sorcerer",grade:"Grade 4",col:"#66bb6a",acc:"#00ff44",sp:9,pw:9,df:8,ce:1,t1:{n:"Polearm Strike",k:"薙刀打",c:10,d:1.7},t2:{n:"Dragon Bone",k:"龍骨",c:20,d:2.3},t3:{n:"Playful Cloud",k:"遊雲",c:35,d:3.5},dom:{n:"Heavenly Restriction",k:"天与呪縛"}},
  {name:"Toge Inumaki",type:"sorcerer",grade:"Semi-1",col:"#ce93d8",acc:"#dd00ff",sp:6,pw:9,df:5,ce:8,t1:{n:"Bleed",k:"爆ぜろ",c:20,d:1.8},t2:{n:"Dont Move",k:"動くな",c:25,d:1.5},t3:{n:"Die",k:"死ね",c:50,d:3.8},dom:{n:"Cursed Speech Domain",k:"呪言の領域"}},
  {name:"Panda",type:"sorcerer",grade:"Grade 2",col:"#b0bec5",acc:"#888888",sp:6,pw:7,df:9,ce:6,t1:{n:"Panda Punch",k:"パンダ拳",c:20,d:1.6},t2:{n:"Gorilla Mode",k:"ゴリラ",c:35,d:2.5},t3:{n:"Cannon",k:"大砲",c:45,d:3.0},dom:{n:"Cursed Corpse Domain",k:"呪骸の領域"}},
  {name:"Yuta Okkotsu",type:"sorcerer",grade:"Special",col:"#80cbc4",acc:"#00eedd",sp:8,pw:10,df:8,ce:9,t1:{n:"Copy",k:"コピー",c:25,d:1.8},t2:{n:"Rika Slash",k:"リカ斬り",c:35,d:2.6},t3:{n:"Rika Unleash",k:"リカ解放",c:55,d:4.0},dom:{n:"True Mutual Love",k:"真の相愛"}},
  {name:"Aoi Todo",type:"sorcerer",grade:"Grade 1",col:"#ef9a9a",acc:"#ff3366",sp:8,pw:9,df:8,ce:7,t1:{n:"Boogie Woogie",k:"ブギウギ",c:20,d:1.5},t2:{n:"Phantom Fist",k:"幻の拳",c:30,d:2.0},t3:{n:"Ultimate Fist",k:"究極拳",c:45,d:3.0},dom:{n:"Best Friend Domain",k:"親友の領域"}},
  {name:"Mai Zenin",type:"sorcerer",grade:"Grade 3",col:"#f48fb1",acc:"#ff6699",sp:7,pw:6,df:6,ce:6,t1:{n:"Rifle Shot",k:"ライフル",c:20,d:1.5},t2:{n:"Construct",k:"構築術式",c:30,d:2.0},t3:{n:"Last Bullet",k:"最後の弾",c:50,d:3.5},dom:{n:"Construction Domain",k:"構築の領域"}},
  {name:"Kinji Hakari",type:"sorcerer",grade:"Grade 1",col:"#fff176",acc:"#ffee00",sp:7,pw:8,df:7,ce:9,t1:{n:"Jackpot",k:"大当たり",c:20,d:1.8},t2:{n:"Idle Death Gamble",k:"怠惰な死",c:35,d:2.5},t3:{n:"Jackpot Rush",k:"大当たり突進",c:50,d:4.0},dom:{n:"Idle Death Gamble",k:"怠惰なる死のギャンブル"}},
  {name:"Choso",type:"sorcerer",grade:"Special",col:"#b71c1c",acc:"#ff0000",sp:7,pw:9,df:7,ce:8,t1:{n:"Piercing Blood",k:"穿血",c:20,d:1.8},t2:{n:"Blood Meteorite",k:"赤鱗躍動",c:35,d:2.8},t3:{n:"Convergence",k:"赤鱗",c:50,d:3.5},dom:{n:"Blood Ocean Domain",k:"血海の領域"}},
  {name:"Uraume",type:"sorcerer",grade:"Grade 1",col:"#80d8ff",acc:"#00ccff",sp:7,pw:8,df:7,ce:8,t1:{n:"Ice Formation",k:"氷結陣",c:20,d:1.6},t2:{n:"Frost Calm",k:"霜穏",c:35,d:2.2},t3:{n:"Reverse Hail",k:"逆霰",c:50,d:3.2},dom:{n:"Frozen Eternity",k:"凍結永遠"}},
  {name:"Yuki Tsukumo",type:"sorcerer",grade:"Special",col:"#e1bee7",acc:"#cc44ff",sp:8,pw:10,df:8,ce:9,t1:{n:"Star Rage",k:"星怒り",c:25,d:1.8},t2:{n:"Garuda Strike",k:"ガルーダ打ち",c:35,d:2.5},t3:{n:"Black Hole",k:"ブラックホール",c:55,d:4.5},dom:{n:"Star Rage Domain",k:"星の怒りの領域"}},
  {name:"Hajime Kashimo",type:"sorcerer",grade:"Special",col:"#ffe082",acc:"#ffaa00",sp:9,pw:10,df:7,ce:9,t1:{n:"Thunderclap",k:"雷鳴",c:20,d:2.0},t2:{n:"Lightning Body",k:"雷体",c:35,d:2.8},t3:{n:"Giga Electric",k:"超電気",c:55,d:4.0},dom:{n:"Electric Rampage",k:"電気暴走"}},
  {name:"Hiromi Higuruma",type:"sorcerer",grade:"Grade 1",col:"#90caf9",acc:"#4499ff",sp:6,pw:8,df:8,ce:8,t1:{n:"Gavel Strike",k:"鎚打ち",c:20,d:1.6},t2:{n:"Death Sentence",k:"死刑判決",c:35,d:2.5},t3:{n:"Executioner Sword",k:"処刑人の剣",c:50,d:3.8},dom:{n:"Deadly Sentencing",k:"死刑判決の領域"}},
  {name:"Naoya Zenin",type:"sorcerer",grade:"Grade 1",col:"#ffab40",acc:"#ff6600",sp:10,pw:8,df:6,ce:7,t1:{n:"Speed Blitz",k:"速度突進",c:20,d:1.5},t2:{n:"Projection Sorcery",k:"投射呪法",c:30,d:2.0},t3:{n:"Framecut",k:"コマ切り",c:45,d:3.2},dom:{n:"Projection Domain",k:"投射の領域"}},
  {name:"Noritoshi Kamo",type:"sorcerer",grade:"Grade 1",col:"#ef5350",acc:"#cc0000",sp:7,pw:7,df:7,ce:8,t1:{n:"Blood Manip",k:"赤血操術",c:20,d:1.6},t2:{n:"Crimson Binding",k:"赤縛",c:30,d:2.0},t3:{n:"Red Scale",k:"赤鱗躍動",c:45,d:2.8},dom:{n:"Crimson Domain",k:"赤の領域"}},
  {name:"Mei Mei",type:"sorcerer",grade:"Grade 1",col:"#bcaaa4",acc:"#aa8877",sp:7,pw:8,df:7,ce:7,t1:{n:"Crow Strike",k:"烏打ち",c:20,d:1.6},t2:{n:"Bird Strike",k:"烏翔撃",c:30,d:2.2},t3:{n:"Crow Explosion",k:"烏爆発",c:45,d:3.0},dom:{n:"Murder of Crows",k:"烏の群れ"}},
  {name:"Takuma Ino",type:"sorcerer",grade:"Grade 2",col:"#a5d6a7",acc:"#44bb44",sp:6,pw:7,df:7,ce:6,t1:{n:"Cursed Arm",k:"呪腕",c:20,d:1.5},t2:{n:"Scale Throw",k:"鱗投げ",c:30,d:2.0},t3:{n:"Scale Rush",k:"鱗突進",c:40,d:2.8},dom:{n:"Scale Domain",k:"鱗の領域"}},
  {name:"Fumihiko Takaba",type:"sorcerer",grade:"Grade 2",col:"#fff9c4",acc:"#ffff00",sp:6,pw:6,df:6,ce:6,t1:{n:"Comedy",k:"コメディ",c:20,d:1.2},t2:{n:"Punchline",k:"オチ",c:30,d:1.8},t3:{n:"Stand Up",k:"一人芸",c:45,d:2.5},dom:{n:"Comedian Domain",k:"コメディアンの領域"}},
  {name:"Hana Kurusu",type:"sorcerer",grade:"Grade 1",col:"#f8bbd0",acc:"#ff88aa",sp:7,pw:7,df:7,ce:8,t1:{n:"Angel Wings",k:"天使の羽",c:20,d:1.5},t2:{n:"Spear of Heaven",k:"天の槍",c:30,d:2.2},t3:{n:"Jacobs Ladder",k:"ヤコブの梯",c:50,d:3.5},dom:{n:"Heavenly Domain",k:"天国の領域"}},
  {name:"Pseudo-Geto",type:"sorcerer",grade:"Special",col:"#6a1b9a",acc:"#9900cc",sp:7,pw:9,df:8,ce:9,t1:{n:"Curse Control",k:"呪霊操術",c:20,d:1.6},t2:{n:"Max Uzumaki",k:"最大禍螺廻旋",c:40,d:3.0},t3:{n:"Brain Control",k:"脳髄操作",c:55,d:3.8},dom:{n:"Uzumaki Domain",k:"禍螺廻旋の領域"}},
  {name:"Gojo (Young)",type:"sorcerer",grade:"Student",col:"#80cfc4",acc:"#00ddbb",sp:9,pw:8,df:8,ce:8,t1:{n:"Crude Blue",k:"蒼荒",c:20,d:1.5},t2:{n:"Six Eyes Flash",k:"六眼閃",c:30,d:2.0},t3:{n:"Early Purple",k:"初期茈",c:50,d:3.5},dom:{n:"Early Void",k:"初期空"}},
  {name:"Nanami (Young)",type:"sorcerer",grade:"Student",col:"#d4b896",acc:"#bb8855",sp:6,pw:7,df:7,ce:6,t1:{n:"Clean Ratio",k:"純粋十劃",c:20,d:1.6},t2:{n:"Salaryman Fist",k:"社畜拳",c:30,d:2.0},t3:{n:"Overtime Burst",k:"時間外爆",c:40,d:2.8},dom:{n:"Early Ratio Domain",k:"十劃の原形"}},
  {name:"Haibara Yu",type:"sorcerer",grade:"Grade 2",col:"#dce775",acc:"#aacc00",sp:7,pw:6,df:6,ce:6,t1:{n:"Healing Burst",k:"回復爆発",c:20,d:1.4},t2:{n:"Light Slash",k:"光斬り",c:25,d:1.8},t3:{n:"Final Reverse",k:"最後の反転",c:40,d:2.5},dom:{n:"Gentle Domain",k:"優しい領域"}},
  {name:"Kasumi Miwa",type:"sorcerer",grade:"Grade 3",col:"#b3e5fc",acc:"#0099dd",sp:7,pw:6,df:6,ce:6,t1:{n:"New Shadow Iaido",k:"新陰抜刀術",c:20,d:1.5},t2:{n:"Simple Domain",k:"単純領域",c:25,d:1.4},t3:{n:"Three Flash",k:"三線閃",c:40,d:2.6},dom:{n:"New Shadow Domain",k:"新陰の領域"}},
  {name:"Kirara Hoshi",type:"sorcerer",grade:"Grade 1",col:"#ffe0b2",acc:"#ff9900",sp:7,pw:7,df:7,ce:7,t1:{n:"Star Pull",k:"星引き",c:20,d:1.5},t2:{n:"Magnetic Force",k:"磁力",c:30,d:2.0},t3:{n:"Constellation Crash",k:"星座衝突",c:45,d:3.0},dom:{n:"Star Map Domain",k:"星図の領域"}},
  {name:"Takako Uro",type:"sorcerer",grade:"Special",col:"#e6ee9c",acc:"#ccdd00",sp:9,pw:9,df:8,ce:9,t1:{n:"Sky Slash",k:"天空斬り",c:20,d:1.8},t2:{n:"Skin Shed",k:"脱皮",c:35,d:2.5},t3:{n:"Inverted Heaven",k:"逆天",c:50,d:3.8},dom:{n:"Cloud Cluster Domain",k:"雲塊の領域"}},
  {name:"Ishigori Ryu",type:"sorcerer",grade:"Special",col:"#ff7043",acc:"#dd4400",sp:8,pw:10,df:8,ce:9,t1:{n:"Cursed Lightning",k:"呪雷",c:25,d:2.0},t2:{n:"Thunder Rod",k:"雷棒",c:35,d:2.8},t3:{n:"Storm of Fury",k:"怒りの嵐",c:55,d:4.2},dom:{n:"Thunder Domain",k:"雷の領域"}},
  {name:"Momo Nishimiya",type:"sorcerer",grade:"Grade 3",col:"#ffcc80",acc:"#ff8800",sp:7,pw:6,df:6,ce:6,t1:{n:"Broom Sweep",k:"箒掃き",c:15,d:1.3},t2:{n:"Wind Blast",k:"風爆発",c:25,d:1.8},t3:{n:"Cyclone",k:"竜巻",c:40,d:2.5},dom:{n:"Wind Domain",k:"風の領域"}},
  {name:"Kusakabe",type:"sorcerer",grade:"Grade 1",col:"#546e7a",acc:"#445566",sp:6,pw:7,df:8,ce:7,t1:{n:"Simple Domain",k:"単純領域",c:15,d:1.3},t2:{n:"Sword Draw",k:"刀抜き",c:25,d:1.8},t3:{n:"Kendo Rush",k:"剣道突進",c:40,d:2.6},dom:{n:"Simple Domain Expand",k:"単純領域展開"}},
  {name:"Utahime Iori",type:"sorcerer",grade:"Semi-1",col:"#f48fb1",acc:"#ee4488",sp:6,pw:7,df:7,ce:7,t1:{n:"Solo Forbidden Zone",k:"独処禁域",c:20,d:1.5},t2:{n:"Chant",k:"詠唱",c:30,d:2.0},t3:{n:"Final Melody",k:"最終旋律",c:45,d:3.0},dom:{n:"Solo Concert Domain",k:"独唱の領域"}},
  {name:"Masamichi Yaga",type:"sorcerer",grade:"Special",col:"#78909c",acc:"#556677",sp:5,pw:8,df:8,ce:8,t1:{n:"Puppet Release",k:"人形解放",c:20,d:1.6},t2:{n:"Cursed Corpse",k:"呪骸",c:30,d:2.2},t3:{n:"Panda Evolution",k:"パンダ進化",c:50,d:3.5},dom:{n:"Puppet Domain",k:"人形の領域"}},
  {name:"Reggie Star",type:"sorcerer",grade:"Grade 1",col:"#a1887f",acc:"#886655",sp:7,pw:7,df:7,ce:7,t1:{n:"Contract Slash",k:"契約斬り",c:20,d:1.5},t2:{n:"Receipt Bind",k:"領収縛り",c:30,d:2.0},t3:{n:"Final Invoice",k:"最終請求書",c:45,d:2.8},dom:{n:"Contract Domain",k:"契約の領域"}},
  {name:"Charles Bernard",type:"sorcerer",grade:"Grade 2",col:"#ffab91",acc:"#ff5533",sp:6,pw:6,df:6,ce:7,t1:{n:"Manga Panel",k:"コマ",c:20,d:1.4},t2:{n:"Foresight Strike",k:"予知打ち",c:30,d:2.0},t3:{n:"Future Edit",k:"未来編集",c:45,d:2.8},dom:{n:"Manga Domain",k:"漫画の領域"}},
  {name:"Iori Hazenoki",type:"sorcerer",grade:"Grade 1",col:"#ef9a9a",acc:"#cc3344",sp:8,pw:8,df:6,ce:7,t1:{n:"Body Explosion",k:"体爆発",c:20,d:1.8},t2:{n:"Limb Bomb",k:"四肢爆弾",c:30,d:2.4},t3:{n:"Full Detonate",k:"全爆",c:50,d:3.5},dom:{n:"Explosion Domain",k:"爆発の領域"}},
  {name:"Ogi Zenin",type:"sorcerer",grade:"Grade 1",col:"#80deea",acc:"#00bbcc",sp:7,pw:8,df:7,ce:7,t1:{n:"Zenin Sword Art",k:"禅院剣術",c:20,d:1.6},t2:{n:"Flash Cut",k:"閃斬",c:30,d:2.2},t3:{n:"Hurricane Cut",k:"颶風斬",c:45,d:3.0},dom:{n:"Zenin Domain",k:"禅院の領域"}},
  {name:"Noritoshi Kamo (Heian)",type:"sorcerer",grade:"Special",col:"#b71c1c",acc:"#ff0000",sp:8,pw:9,df:7,ce:9,t1:{n:"Ancient Blood Art",k:"古代赤血術",c:20,d:1.8},t2:{n:"Cursed Womb Arts",k:"呪胎九相図",c:35,d:2.8},t3:{n:"Nine Phases",k:"九相",c:55,d:4.0},dom:{n:"Ancient Blood Domain",k:"古代血の領域"}},
  {name:"Dhruv Lakdawalla",type:"sorcerer",grade:"Grade 1",col:"#80cbc4",acc:"#009988",sp:7,pw:7,df:7,ce:7,t1:{n:"Muscle Burst",k:"筋肉爆発",c:20,d:1.6},t2:{n:"Power Slam",k:"力打ち",c:30,d:2.2},t3:{n:"Titan Force",k:"巨人力",c:45,d:3.0},dom:{n:"Physical Domain",k:"肉体の領域"}},
  {name:"Yorozu",type:"sorcerer",grade:"Special",col:"#b2ebf2",acc:"#00ccdd",sp:8,pw:9,df:8,ce:9,t1:{n:"Myriad Weapons",k:"万の武器",c:20,d:1.7},t2:{n:"Construct Web",k:"構築の網",c:35,d:2.5},t3:{n:"Perfect Armor",k:"完全鎧",c:50,d:3.5},dom:{n:"Myriad Domain",k:"万の領域"}},
  {name:"Ui Ui",type:"sorcerer",grade:"Grade 4",col:"#e1bee7",acc:"#bb66cc",sp:5,pw:4,df:5,ce:5,t1:{n:"Small Teleport",k:"小転移",c:15,d:1.0},t2:{n:"Big Teleport",k:"大転移",c:25,d:1.5},t3:{n:"Mass Teleport",k:"大量転移",c:40,d:2.0},dom:{n:"Teleport Domain",k:"転移の領域"}},
  {name:"Momo Nishimiya Jr",type:"sorcerer",grade:"Grade 3",col:"#ffcdd2",acc:"#ff8888",sp:6,pw:6,df:6,ce:6,t1:{n:"Allure",k:"魅惑",c:15,d:1.2},t2:{n:"Charm Slash",k:"魅力斬り",c:25,d:1.8},t3:{n:"Fatal Charm",k:"致命的魅力",c:40,d:2.5},dom:{n:"Charm Domain",k:"魅力の領域"}},
  {name:"Tsumiki Fushiguro",type:"sorcerer",grade:"Special",col:"#f3e5f5",acc:"#cc88ff",sp:6,pw:7,df:7,ce:8,t1:{n:"Vessel Power",k:"器の力",c:20,d:1.5},t2:{n:"Cursed Domain",k:"呪われた域",c:30,d:2.2},t3:{n:"Awakened Strike",k:"覚醒打ち",c:45,d:3.2},dom:{n:"Awakened Domain",k:"覚醒の領域"}},
  {name:"Shoko Ieiri",type:"sorcerer",grade:"Grade 1",col:"#ffcdd2",acc:"#ee3366",sp:5,pw:5,df:8,ce:9,t1:{n:"Reverse Curse",k:"反転術式",c:15,d:1.0},t2:{n:"Healing Burst",k:"回復爆発",c:30,d:1.5},t3:{n:"Full Reverse",k:"完全反転",c:50,d:2.5},dom:{n:"Healing Domain",k:"回復の領域"}},
  {name:"Kiyotaka Ijichi",type:"sorcerer",grade:"Grade 4",col:"#b0bec5",acc:"#778899",sp:4,pw:4,df:5,ce:5,t1:{n:"Barrier Setup",k:"結界設置",c:15,d:1.0},t2:{n:"Communication",k:"連絡",c:20,d:1.2},t3:{n:"Tactical Support",k:"戦術支援",c:30,d:1.8},dom:{n:"Support Domain",k:"支援の領域"}},
  {name:"Mechamaru",type:"sorcerer",grade:"Grade 2",col:"#b0bec5",acc:"#556677",sp:5,pw:8,df:9,ce:8,t1:{n:"Cannon Arm",k:"砲腕",c:20,d:1.6},t2:{n:"Ultra Cannon",k:"超大砲",c:35,d:2.5},t3:{n:"Ultra Shield",k:"超盾",c:40,d:2.0},dom:{n:"Puppet Domain",k:"機械の領域"}},
  {name:"Larue",type:"sorcerer",grade:"Grade 1",col:"#ffcc02",acc:"#ddaa00",sp:7,pw:7,df:7,ce:7,t1:{n:"Gravity Shift",k:"重力変換",c:20,d:1.5},t2:{n:"Weight Drop",k:"重量落下",c:30,d:2.0},t3:{n:"Gravity Crush",k:"重力粉砕",c:45,d:3.0},dom:{n:"Gravity Domain",k:"重力の領域"}},
  {name:"Heavenly Restriction User",type:"sorcerer",grade:"Grade 1",col:"#e8f5e9",acc:"#44cc44",sp:10,pw:9,df:10,ce:0,t1:{n:"Zero-Curse Fist",k:"無呪拳",c:5,d:2.0},t2:{n:"Pure Body",k:"純粋体",c:10,d:2.5},t3:{n:"Human Peak",k:"人間の頂点",c:20,d:3.5},dom:{n:"Restriction Domain",k:"縛りの領域"}},
  {name:"Anti-Curse Sniper",type:"sorcerer",grade:"Grade 2",col:"#fce4ec",acc:"#ee1155",sp:6,pw:7,df:6,ce:7,t1:{n:"Cursed Shot",k:"呪弾",c:20,d:1.5},t2:{n:"Sniper Art",k:"狙撃術",c:30,d:2.0},t3:{n:"Headshot",k:"ヘッドショット",c:45,d:3.2},dom:{n:"Sniper Domain",k:"狙撃の領域"}},
  {name:"Barrier Expert",type:"sorcerer",grade:"Grade 1",col:"#e8eaf6",acc:"#5566ee",sp:5,pw:6,df:10,ce:8,t1:{n:"Curtain",k:"幕",c:15,d:1.0},t2:{n:"Anti-Domain Barrier",k:"反領域結界",c:25,d:1.4},t3:{n:"Absolute Barrier",k:"絶対結界",c:50,d:2.0},dom:{n:"Fortress Domain",k:"城塞の領域"}},
  {name:"Cursed Tool Specialist",type:"sorcerer",grade:"Grade 2",col:"#fafafa",acc:"#ccaa44",sp:6,pw:8,df:7,ce:6,t1:{n:"Tool Draw",k:"呪具抜刀",c:20,d:1.6},t2:{n:"Dual Wield",k:"二刀流",c:30,d:2.2},t3:{n:"Tool Barrage",k:"呪具連撃",c:45,d:3.0},dom:{n:"Tool Domain",k:"呪具の領域"}},
  {name:"Binding Vow Master",type:"sorcerer",grade:"Grade 1",col:"#ffe082",acc:"#ddaa00",sp:6,pw:8,df:7,ce:9,t1:{n:"Vow Strike",k:"誓約打ち",c:20,d:1.7},t2:{n:"Double Vow",k:"二重誓約",c:30,d:2.5},t3:{n:"Ultimate Vow",k:"究極誓約",c:55,d:4.0},dom:{n:"Vow Domain",k:"誓約の領域"}},
  {name:"Ancient Sorcerer Ghost",type:"sorcerer",grade:"Special",col:"#e8eaf6",acc:"#9999ff",sp:7,pw:9,df:8,ce:9,t1:{n:"Ancient Strike",k:"古代打ち",c:20,d:1.7},t2:{n:"Era Shift",k:"時代変換",c:35,d:2.5},t3:{n:"Void of Ages",k:"時代の虚無",c:55,d:4.0},dom:{n:"Ancient Domain",k:"古代の領域"}},
  {name:"Sorcerer Agent Alpha",type:"sorcerer",grade:"Grade 2",col:"#f5f5f5",acc:"#999999",sp:7,pw:6,df:6,ce:6,t1:{n:"Mission Strike",k:"任務打ち",c:15,d:1.3},t2:{n:"Field Art",k:"現場術",c:25,d:1.7},t3:{n:"Tactical Blast",k:"戦術爆発",c:40,d:2.5},dom:{n:"Field Domain",k:"現場の領域"}},
  {name:"Sorcerer Agent Beta",type:"sorcerer",grade:"Grade 2",col:"#e8eaf6",acc:"#8877ee",sp:7,pw:6,df:6,ce:6,t1:{n:"Recon Strike",k:"偵察打ち",c:15,d:1.3},t2:{n:"Shadow Move",k:"影動",c:25,d:1.7},t3:{n:"Ambush",k:"奇襲",c:40,d:2.5},dom:{n:"Shadow Domain",k:"影の領域"}},
  {name:"Geto (Young)",type:"sorcerer",grade:"Student",col:"#6a1b9a",acc:"#8800cc",sp:7,pw:8,df:8,ce:8,t1:{n:"Early Curse Control",k:"初期呪霊操術",c:20,d:1.5},t2:{n:"Curse Absorb",k:"呪霊吸収",c:30,d:2.0},t3:{n:"Maximum Proto",k:"最大原型",c:50,d:3.2},dom:{n:"Early Maximum Domain",k:"初期最大の領域"}},
  {name:"Rin Amai",type:"sorcerer",grade:"Grade 3",col:"#b2dfdb",acc:"#009977",sp:7,pw:6,df:6,ce:6,t1:{n:"Water Slice",k:"水斬り",c:15,d:1.3},t2:{n:"Flow Strike",k:"流打ち",c:25,d:1.7},t3:{n:"Torrent",k:"奔流",c:40,d:2.5},dom:{n:"Water Domain",k:"水の領域"}},
  {name:"Niji Ebina",type:"sorcerer",grade:"Grade 2",col:"#b3e5fc",acc:"#0077cc",sp:7,pw:7,df:6,ce:7,t1:{n:"Rainbow Art",k:"虹術",c:20,d:1.4},t2:{n:"Color Bind",k:"色縛り",c:30,d:1.8},t3:{n:"Prismatic Blast",k:"虹爆発",c:45,d:2.8},dom:{n:"Rainbow Domain",k:"虹の領域"}},
  {name:"Ranta Zenin",type:"sorcerer",grade:"Grade 2",col:"#cfd8dc",acc:"#778899",sp:6,pw:7,df:7,ce:6,t1:{n:"Zenin Art",k:"禅院術",c:20,d:1.5},t2:{n:"Side Slash",k:"横斬り",c:30,d:2.0},t3:{n:"Zenin Rush",k:"禅院突進",c:40,d:2.6},dom:{n:"Side Domain",k:"側の領域"}},
  {name:"Jinichi Zenin",type:"sorcerer",grade:"Grade 1",col:"#ce93d8",acc:"#9933cc",sp:6,pw:8,df:8,ce:7,t1:{n:"Clan Authority",k:"宗家権威",c:20,d:1.5},t2:{n:"Zenin Fist",k:"禅院拳",c:30,d:2.0},t3:{n:"Patriarch Strike",k:"当主打ち",c:45,d:3.0},dom:{n:"Clan Domain",k:"一族の領域"}},
  {name:"Ozawa Manami",type:"sorcerer",grade:"Grade 2",col:"#dcedc8",acc:"#66bb00",sp:6,pw:6,df:6,ce:6,t1:{n:"Tracking Art",k:"追跡術",c:15,d:1.3},t2:{n:"Hunter Slash",k:"猟師斬り",c:25,d:1.7},t3:{n:"Snare Trap",k:"罠",c:40,d:2.4},dom:{n:"Tracking Domain",k:"追跡の領域"}},
  {name:"Hazing Sorcerer",type:"sorcerer",grade:"Grade 3",col:"#fff3e0",acc:"#ff9955",sp:6,pw:6,df:6,ce:6,t1:{n:"Curse Flare",k:"呪炎",c:15,d:1.3},t2:{n:"Spirit Blast",k:"霊爆",c:25,d:1.8},t3:{n:"Astral Strike",k:"星打ち",c:40,d:2.5},dom:{n:"Astral Domain",k:"星の領域"}},
  {name:"Mirror Sorcerer",type:"sorcerer",grade:"Grade 2",col:"#e0f2f1",acc:"#00bfa5",sp:7,pw:7,df:7,ce:7,t1:{n:"Reflection",k:"反射",c:20,d:1.5},t2:{n:"Mirror Slash",k:"鏡斬り",c:30,d:2.0},t3:{n:"Shattering Mirror",k:"鏡粉砕",c:45,d:3.0},dom:{n:"Mirror Domain",k:"鏡の領域"}},
  {name:"Sound Sorcerer",type:"sorcerer",grade:"Grade 1",col:"#fce4ec",acc:"#ff4488",sp:7,pw:8,df:6,ce:7,t1:{n:"Sound Wave",k:"音波",c:20,d:1.6},t2:{n:"Sonic Blast",k:"音速爆発",c:30,d:2.2},t3:{n:"Silent Killer",k:"無音殺し",c:50,d:3.5},dom:{n:"Sound Domain",k:"音の領域"}},
  {name:"Ink Sorcerer",type:"sorcerer",grade:"Grade 2",col:"#212121",acc:"#555555",sp:6,pw:7,df:6,ce:7,t1:{n:"Ink Slash",k:"墨斬り",c:20,d:1.5},t2:{n:"Calligraphy",k:"書道",c:30,d:2.0},t3:{n:"Ink Flood",k:"墨洪水",c:45,d:3.0},dom:{n:"Ink Domain",k:"墨の領域"}},
  {name:"Ghost Sorcerer",type:"sorcerer",grade:"Grade 1",col:"#e8eaf6",acc:"#7777ff",sp:8,pw:7,df:6,ce:8,t1:{n:"Phase Through",k:"透過",c:15,d:1.4},t2:{n:"Ghost Slash",k:"幽霊斬り",c:28,d:2.0},t3:{n:"Haunting",k:"幽霊憑依",c:45,d:3.2},dom:{n:"Ghost Domain",k:"幽霊の領域"}},
  {name:"Thunder Sorcerer",type:"sorcerer",grade:"Grade 2",col:"#fff9c4",acc:"#ffcc00",sp:8,pw:7,df:6,ce:7,t1:{n:"Static",k:"静電気",c:15,d:1.4},t2:{n:"Volt Kick",k:"電圧蹴り",c:28,d:2.0},t3:{n:"Thunder God",k:"雷神",c:50,d:3.5},dom:{n:"Storm Domain",k:"嵐の領域"}},
  {name:"Lava Sorcerer",type:"sorcerer",grade:"Grade 1",col:"#ff7043",acc:"#cc3300",sp:6,pw:9,df:6,ce:7,t1:{n:"Lava Touch",k:"溶岩触れ",c:20,d:1.7},t2:{n:"Magma Burst",k:"マグマ爆発",c:35,d:2.5},t3:{n:"Volcano Art",k:"火山術",c:50,d:3.8},dom:{n:"Lava Domain",k:"溶岩の領域"}},
  // CURSES
  {name:"Ryomen Sukuna",type:"curse",grade:"Special",col:"#ff1a1a",acc:"#ff0000",sp:10,pw:10,df:10,ce:10,t1:{n:"Dismantle",k:"解",c:20,d:2.0},t2:{n:"Cleave",k:"捌",c:30,d:3.0},t3:{n:"Malevolent Shrine",k:"伏魔御廚子",c:60,d:5.0},dom:{n:"Malevolent Shrine",k:"伏魔御廚子"}},
  {name:"Mahito",type:"curse",grade:"Special",col:"#9e9e9e",acc:"#ffffff",sp:8,pw:9,df:7,ce:9,t1:{n:"Body Distort",k:"体捩り",c:20,d:1.8},t2:{n:"Self Embodiment",k:"自己身体",c:35,d:2.8},t3:{n:"Polymorphic Soul",k:"多形性の魂",c:55,d:4.0},dom:{n:"Self Embodiment of Perfection",k:"完成の自己身体の固定"}},
  {name:"Jogo",type:"curse",grade:"Special",col:"#ff5722",acc:"#ff3300",sp:7,pw:9,df:7,ce:9,t1:{n:"Ember Insects",k:"灰燼虫",c:20,d:1.8},t2:{n:"Volcano",k:"火山",c:35,d:2.8},t3:{n:"Maximum Meteor",k:"最大隕",c:60,d:4.5},dom:{n:"Coffin of Iron Mountain",k:"蓋棺鉄囲山"}},
  {name:"Hanami",type:"curse",grade:"Special",col:"#4caf50",acc:"#00cc44",sp:7,pw:8,df:9,ce:8,t1:{n:"Flower Blossoms",k:"生花",c:20,d:1.7},t2:{n:"Wooden Beams",k:"木棒",c:30,d:2.2},t3:{n:"Deep Forest",k:"深林",c:50,d:3.5},dom:{n:"Flower Field Domain",k:"花畑の領域"}},
  {name:"Dagon",type:"curse",grade:"Special",col:"#006994",acc:"#0044cc",sp:7,pw:8,df:8,ce:9,t1:{n:"Sea Serpent",k:"海蛇",c:20,d:1.7},t2:{n:"Horizons Nest",k:"水平線の巣",c:35,d:2.5},t3:{n:"Tidal Swarm",k:"潮流群れ",c:55,d:3.8},dom:{n:"Horizon of Captivating Skandha",k:"蕩蕩たる蕩"}},
  {name:"Smallpox Deity",type:"curse",grade:"Special",col:"#8bc34a",acc:"#77aa00",sp:5,pw:9,df:6,ce:8,t1:{n:"Pox Mark",k:"痘痕",c:20,d:1.8},t2:{n:"Plague Coffin",k:"疫病棺",c:35,d:2.8},t3:{n:"Plague Domain",k:"疫病域",c:55,d:4.0},dom:{n:"Smallpox Sanctum",k:"疱瘡神の境内"}},
  {name:"Finger Bearer",type:"curse",grade:"Grade 1",col:"#795548",acc:"#553322",sp:7,pw:8,df:7,ce:8,t1:{n:"Finger Slash",k:"指斬り",c:20,d:1.8},t2:{n:"Sukuna Fragment",k:"宿儺の欠片",c:35,d:2.5},t3:{n:"Curse Surge",k:"呪力急増",c:50,d:3.5},dom:{n:"Fragment Domain",k:"欠片の領域"}},
  {name:"Rika (Queen of Curses)",type:"curse",grade:"Special",col:"#e91e63",acc:"#ff1166",sp:8,pw:10,df:9,ce:10,t1:{n:"Curse Touch",k:"呪い触れ",c:20,d:2.0},t2:{n:"Love Bind",k:"愛縛",c:35,d:3.0},t3:{n:"True Rika",k:"本物のリカ",c:60,d:5.0},dom:{n:"Queen of Curses Domain",k:"呪いの女王の領域"}},
  {name:"Kurourushi",type:"curse",grade:"Special",col:"#212121",acc:"#777777",sp:9,pw:8,df:7,ce:8,t1:{n:"Cockroach Swarm",k:"蟑螂群れ",c:20,d:1.7},t2:{n:"Shadow Scurry",k:"影走り",c:30,d:2.2},t3:{n:"Infest",k:"寄生",c:50,d:3.5},dom:{n:"Roach King Domain",k:"蟑螂王の領域"}},
  {name:"Grasshopper Curse",type:"curse",grade:"Grade 2",col:"#558b2f",acc:"#33aa00",sp:9,pw:6,df:5,ce:6,t1:{n:"Leap Strike",k:"跳び打ち",c:15,d:1.4},t2:{n:"Locust Swarm",k:"蝗群れ",c:25,d:1.9},t3:{n:"Plague Hop",k:"疫病跳び",c:40,d:2.6},dom:{n:"Swarm Domain",k:"群れの領域"}},
  {name:"Fly Head",type:"curse",grade:"Grade 2",col:"#607d8b",acc:"#445566",sp:7,pw:6,df:5,ce:6,t1:{n:"Head Slam",k:"頭叩き",c:15,d:1.4},t2:{n:"Fly Swarm",k:"蝿群れ",c:25,d:1.8},t3:{n:"Maggot Burst",k:"蛆爆発",c:40,d:2.5},dom:{n:"Fly Domain",k:"蝿の領域"}},
  {name:"King of Oil",type:"curse",grade:"Grade 1",col:"#5d4037",acc:"#8b4513",sp:5,pw:7,df:8,ce:7,t1:{n:"Oil Splash",k:"油浴び",c:20,d:1.5},t2:{n:"Ignite",k:"点火",c:30,d:2.2},t3:{n:"Oil Inferno",k:"油地獄",c:50,d:3.2},dom:{n:"Oil Domain",k:"油の領域"}},
  {name:"Rot Curse",type:"curse",grade:"Grade 1",col:"#827717",acc:"#aaaa00",sp:5,pw:7,df:6,ce:7,t1:{n:"Decay Touch",k:"腐敗触れ",c:20,d:1.6},t2:{n:"Rot Wave",k:"腐敗波",c:30,d:2.0},t3:{n:"Total Decay",k:"完全腐敗",c:50,d:3.0},dom:{n:"Decay Domain",k:"腐敗の領域"}},
  {name:"Eye Socket Horror",type:"curse",grade:"Grade 1",col:"#311b92",acc:"#6600aa",sp:7,pw:7,df:5,ce:7,t1:{n:"Evil Eye",k:"邪眼",c:20,d:1.5},t2:{n:"Stare Paralyze",k:"視線麻痺",c:30,d:2.0},t3:{n:"Void Gaze",k:"虚無の視線",c:45,d:3.0},dom:{n:"Gaze Domain",k:"視線の領域"}},
  {name:"Worm Tide",type:"curse",grade:"Grade 1",col:"#4e342e",acc:"#774422",sp:6,pw:7,df:6,ce:7,t1:{n:"Worm Bite",k:"虫噛み",c:15,d:1.4},t2:{n:"Infestation",k:"侵食",c:30,d:2.0},t3:{n:"Worm Flood",k:"虫洪水",c:45,d:2.8},dom:{n:"Worm Domain",k:"虫の領域"}},
  {name:"Thundercloud Wraith",type:"curse",grade:"Grade 1",col:"#37474f",acc:"#7799bb",sp:7,pw:8,df:6,ce:8,t1:{n:"Static Shock",k:"静電気",c:20,d:1.6},t2:{n:"Thunder Crash",k:"雷撃",c:30,d:2.4},t3:{n:"Storm Wraith",k:"嵐の霊",c:50,d:3.5},dom:{n:"Storm Domain",k:"嵐の領域"}},
  {name:"Root Devourer",type:"curse",grade:"Grade 1",col:"#1b5e20",acc:"#006600",sp:5,pw:7,df:8,ce:7,t1:{n:"Root Grab",k:"根掴み",c:20,d:1.5},t2:{n:"Ground Spike",k:"地刺し",c:30,d:2.0},t3:{n:"Earth Devour",k:"地喰い",c:45,d:3.0},dom:{n:"Root Domain",k:"根の領域"}},
  {name:"Bone Marrow Beast",type:"curse",grade:"Grade 1",col:"#eceff1",acc:"#ccddee",sp:6,pw:8,df:7,ce:7,t1:{n:"Bone Shard",k:"骨片",c:20,d:1.6},t2:{n:"Marrow Spike",k:"髄刺し",c:30,d:2.2},t3:{n:"Skeletal Burst",k:"骨格爆発",c:45,d:3.2},dom:{n:"Bone Domain",k:"骨の領域"}},
  {name:"Flame Skull",type:"curse",grade:"Grade 1",col:"#ff6f00",acc:"#ff4400",sp:7,pw:8,df:6,ce:7,t1:{n:"Skull Fire",k:"頭蓋火",c:20,d:1.7},t2:{n:"Inferno Bite",k:"地獄噛み",c:30,d:2.3},t3:{n:"Hellfire Burst",k:"地獄火",c:50,d:3.5},dom:{n:"Hellfire Domain",k:"地獄火の領域"}},
  {name:"Tendril Phantom",type:"curse",grade:"Grade 1",col:"#4a148c",acc:"#8800ff",sp:7,pw:7,df:7,ce:8,t1:{n:"Tendril Grab",k:"触手掴み",c:20,d:1.5},t2:{n:"Wrap Crush",k:"包み潰し",c:30,d:2.2},t3:{n:"Phantom Web",k:"幻の網",c:45,d:3.0},dom:{n:"Tendril Domain",k:"触手の領域"}},
  {name:"Void Specter",type:"curse",grade:"Grade 2",col:"#263238",acc:"#556677",sp:7,pw:7,df:7,ce:8,t1:{n:"Void Touch",k:"虚無触れ",c:20,d:1.5},t2:{n:"Phase Shift",k:"位相変換",c:30,d:2.0},t3:{n:"Void Collapse",k:"虚無崩壊",c:50,d:3.5},dom:{n:"Void Domain",k:"虚無の領域"}},
  {name:"Iron Fist Ogre",type:"curse",grade:"Grade 2",col:"#78909c",acc:"#aabbcc",sp:5,pw:9,df:8,ce:6,t1:{n:"Iron Slam",k:"鉄叩き",c:20,d:1.8},t2:{n:"Ogre Crush",k:"鬼潰し",c:30,d:2.5},t3:{n:"Iron Ogre Rage",k:"鉄鬼の怒り",c:45,d:3.5},dom:{n:"Iron Ogre Domain",k:"鉄鬼の領域"}},
  {name:"Nue",type:"curse",grade:"Grade 2",col:"#616161",acc:"#888888",sp:8,pw:7,df:6,ce:7,t1:{n:"Thunder Wing",k:"雷翼",c:20,d:1.6},t2:{n:"Chimera Slash",k:"合成獣斬り",c:30,d:2.2},t3:{n:"Nue Storm",k:"鵺嵐",c:45,d:3.0},dom:{n:"Nue Domain",k:"鵺の領域"}},
  {name:"Max Elephant",type:"curse",grade:"Grade 2",col:"#90a4ae",acc:"#778899",sp:4,pw:9,df:9,ce:7,t1:{n:"Trunk Slam",k:"象鼻叩き",c:20,d:1.8},t2:{n:"Water Blast",k:"水爆発",c:30,d:2.3},t3:{n:"Elephant Rampage",k:"象暴走",c:50,d:3.8},dom:{n:"Elephant Domain",k:"象の領域"}},
  {name:"Great Serpent",type:"curse",grade:"Grade 2",col:"#2e7d32",acc:"#00aa22",sp:7,pw:7,df:7,ce:7,t1:{n:"Serpent Bite",k:"蛇噛み",c:20,d:1.6},t2:{n:"Constrict",k:"締め付け",c:30,d:2.2},t3:{n:"Venom Surge",k:"毒急増",c:45,d:3.0},dom:{n:"Serpent Domain",k:"大蛇の領域"}},
];

let particles=[],kanjiEffects=[],domainActive=null;
let shakeT=0,shakeM=0;
let state='MENU',selP1=-1,selP2=-1,selectingP=1,winner='';
let hoveredIdx=-1,selectScroll=0,selectTab='sorcerer';
let menuT=0;
let bgStars=Array.from({length:100},()=>({x:Math.random()*W,y:Math.random()*H,r:Math.random()*1.5+0.5,a:Math.random()}));

function spawnP(x,y,col,n=8,spd=4){
  for(let i=0;i<n;i++){
    let a=Math.random()*Math.PI*2,s=spd*(0.5+Math.random());
    particles.push({x,y,vx:Math.cos(a)*s,vy:Math.sin(a)*s-2,life:1,col,sz:3+Math.random()*4});
  }
}
function spawnTrail(x,y,col){
  for(let i=0;i<3;i++)
    particles.push({x:x+(Math.random()-0.5)*10,y:y+(Math.random()-0.5)*10,vx:(Math.random()-0.5)*2,vy:-1-Math.random()*2,life:0.7,col,sz:2+Math.random()*3});
}
function updateP(){
  particles=particles.filter(p=>{p.x+=p.vx;p.y+=p.vy;p.vy+=0.15;p.life-=0.025;return p.life>0;});
}
function drawP(){
  particles.forEach(p=>{
    ctx.save();ctx.globalAlpha=p.life;ctx.shadowBlur=8;ctx.shadowColor=p.col;
    ctx.fillStyle=p.col;ctx.beginPath();ctx.arc(p.x,p.y,p.sz*p.life,0,Math.PI*2);ctx.fill();ctx.restore();
  });
}
function showKanji(txt,k,x,y,col){kanjiEffects.push({txt,k,x,y,col,life:1.0,vy:-1.5});}
function updateK(){kanjiEffects=kanjiEffects.filter(k=>{k.y+=k.vy;k.life-=0.016;return k.life>0;});}
function drawK(){
  kanjiEffects.forEach(k=>{
    ctx.save();ctx.globalAlpha=k.life;ctx.shadowBlur=20;ctx.shadowColor=k.col;
    ctx.fillStyle=k.col;ctx.font=`bold ${Math.floor(30*S)}px serif`;ctx.textAlign='center';
    ctx.fillText(k.k,k.x,k.y);
    ctx.font=`${Math.floor(13*S)}px serif`;ctx.fillStyle='#fff';
    ctx.fillText(k.txt,k.x,k.y+22*S);ctx.restore();
  });
}

const rawK={};
document.addEventListener('keydown',e=>{rawK[e.key]=true;e.preventDefault&&e.preventDefault();});
document.addEventListener('keyup',e=>{rawK[e.key]=false;});
const pressed={};
function justPressed(key){if(rawK[key]&&!pressed[key]){pressed[key]=true;return true;}if(!rawK[key])pressed[key]=false;return false;}
function getPK(){
  return{left:rawK['ArrowLeft']||rawK['a'],right:rawK['ArrowRight']||rawK['d'],up:rawK['ArrowUp']||rawK['w'],
    down:rawK['ArrowDown']||rawK['s'],j:rawK['j'],k:rawK['k'],q:rawK['q'],e:rawK['e'],r:rawK['r'],f:rawK['f']};
}

class Fighter{
  constructor(data,x,fr,isAI){
    this.data=data;this.x=x;this.y=GY;this.vx=0;this.vy=0;this.onGround=true;
    this.facingRight=fr;this.isAI=isAI;this.hp=1000;this.maxHp=1000;
    this.ce=0;this.maxCE=100;this.animState='idle';this.animT=0;
    this.atkCD=0;this.spCD=0;this.hurtT=0;this.blocking=false;
    this.domActive=false;this.domTimer=0;this.dead=false;
    this.aiState='approach';this.aiTimer=0;this.inv=0;this.hitStun=0;
  }
  get spd(){return(3+this.data.sp*0.45)*S;}
  update(enemy,pk){
    if(this.dead)return;
    this.animT++;
    if(this.atkCD>0)this.atkCD--;if(this.spCD>0)this.spCD--;
    if(this.hurtT>0)this.hurtT--;if(this.inv>0)this.inv--;
    if(this.hitStun>0){this.hitStun--;return;}
    this.ce=Math.min(this.maxCE,this.ce+this.data.ce*0.005);
    if(this.domActive){this.domTimer--;if(this.domTimer<=0){this.domActive=false;domainActive=null;}}
    this.isAI?this.doAI(enemy):this.doInput(pk,enemy);
    this.x+=this.vx;this.y+=this.vy;this.vy+=0.6*S;
    if(this.y>=GY){this.y=GY;this.vy=0;this.onGround=true;}else this.onGround=false;
    this.x=Math.max(40*S,Math.min(W-40*S,this.x));this.vx*=0.8;
    if(Math.abs(this.vx)<0.5)this.facingRight=this.x<enemy.x;
    if(this.hurtT>5)this.animState='hurt';
    else if(!this.onGround)this.animState='jump';
    else if(Math.abs(this.vx)>1)this.animState='run';
    else this.animState='idle';
  }
  doInput(pk,enemy){
    if(this.hurtT>0)return;
    this.blocking=!!(pk.down&&this.onGround);
    if(pk.left)this.vx-=this.spd*0.3;if(pk.right)this.vx+=this.spd*0.3;
    this.vx=Math.max(-this.spd,Math.min(this.spd,this.vx));
    if(pk.up&&this.onGround){this.vy=-14*S;this.onGround=false;}
    if(pk.j&&this.atkCD<=0)this.doAtk(enemy,'light');
    if(pk.k&&this.atkCD<=0)this.doAtk(enemy,'heavy');
    if(pk.q&&this.spCD<=0&&this.ce>=this.data.t1.c)this.doSp(enemy,1);
    if(pk.e&&this.spCD<=0&&this.ce>=this.data.t2.c)this.doSp(enemy,2);
    if(pk.r&&this.spCD<=0&&this.ce>=this.data.t3.c)this.doSp(enemy,3);
    if(pk.f&&this.ce>=100&&!this.domActive)this.doDom();
  }
  doAI(enemy){
    this.aiTimer--;
    const dx=enemy.x-this.x,dist=Math.abs(dx),hp=this.hp/this.maxHp;
    if(this.aiTimer<=0){
      if(hp<0.3)this.aiState='retreat';
      else if(this.ce>=100&&!this.domActive)this.aiState='domain';
      else if(this.ce>=this.data.t3.c&&Math.random()<0.25)this.aiState='sp3';
      else if(this.ce>=this.data.t2.c&&Math.random()<0.3)this.aiState='sp2';
      else if(this.ce>=this.data.t1.c&&Math.random()<0.4)this.aiState='sp1';
      else if(dist<120*S)this.aiState='attack';
      else this.aiState='approach';
      this.aiTimer=15+Math.floor(Math.random()*25);
    }
    const dir=dx>0?1:-1,reach=100*S;
    if(this.aiState==='approach'||this.aiState==='attack'){
      if(dist>reach)this.vx+=dir*this.spd*0.25;
      else{this.vx*=0.5;if(this.atkCD<=0&&Math.random()<0.2)this.doAtk(enemy,'light');if(this.atkCD<=0&&Math.random()<0.1)this.doAtk(enemy,'heavy');}
      if(Math.random()<0.015&&this.onGround)this.vy=-14*S;
    }
    if(this.aiState==='retreat')this.vx-=dir*this.spd*0.3;
    if(this.aiState==='sp1'&&this.spCD<=0)this.doSp(enemy,1);
    if(this.aiState==='sp2'&&this.spCD<=0)this.doSp(enemy,2);
    if(this.aiState==='sp3'&&this.spCD<=0)this.doSp(enemy,3);
    if(this.aiState==='domain'&&this.ce>=100)this.doDom();
    this.blocking=(dist<80*S&&Math.random()<0.12);
  }
  doAtk(enemy,type){
    const dx=Math.abs(enemy.x-this.x),reach=type==='heavy'?130*S:100*S;
    if(dx>reach)return;
    let dmg=(type==='light'?30:55)*(this.data.pw/5)*(this.domActive?1.5:1);
    if(enemy.blocking)dmg*=0.2;
    enemy.takeDmg(dmg,this.data.acc);
    this.ce=Math.min(100,this.ce+8);
    this.atkCD=type==='light'?22:40;this.animState='attack';
    spawnP(enemy.x,enemy.y-40*S,this.data.acc,type==='heavy'?12:5);
    if(type==='heavy'){shakeT=12;shakeM=4;showKanji('HIT','打',enemy.x,enemy.y-80*S,this.data.acc);}
  }
  doSp(enemy,slot){
    const tech=[null,this.data.t1,this.data.t2,this.data.t3][slot];
    this.ce-=tech.c;
    let dmg=80*tech.d*(this.data.pw/5)*(this.domActive?1.5:1);
    const dx=Math.abs(enemy.x-this.x);
    if(dx<220*S){if(enemy.blocking)dmg*=0.3;enemy.takeDmg(dmg,this.data.acc);shakeT=14;shakeM=slot===3?10:6;}
    spawnP(enemy.x,enemy.y-50*S,this.data.acc,20+slot*8,9);
    showKanji(tech.n,tech.k,(this.x+enemy.x)/2,GY-100*S,this.data.acc);
    this.spCD=slot===3?90:slot===2?60:40;this.animState='special';
    this.vx+=(enemy.x>this.x?1:-1)*5*S;
  }
  doDom(){
    this.ce=0;this.domActive=true;this.domTimer=300;
    domainActive={char:this.data,owner:this};
    showKanji(this.data.dom.n,this.data.dom.k,W/2,H/2-50,this.data.acc);
    shakeT=20;shakeM=15;spawnP(this.x,this.y-50*S,this.data.acc,40,12);
  }
  takeDmg(dmg,col){
    if(this.inv>0||this.dead)return;
    dmg=Math.floor(dmg*(1-(this.data.df/20)));
    this.hp=Math.max(0,this.hp-dmg);this.hurtT=20;this.hitStun=8;this.inv=12;
    spawnP(this.x,this.y-50*S,'#ff0000',8);
    if(this.hp<=0){this.dead=true;this.animState='death';}
  }
  draw(){
    const t=this.animT,f=this.facingRight?1:-1,cx=this.x,sy=S;
    let cy=this.y,bob=0;
    if(this.animState==='idle')bob=Math.sin(t*0.08)*3*sy;
    ctx.save();ctx.translate(cx,cy+bob);
    if(this.inv>0&&this.inv%4<2)ctx.globalAlpha=0.5;
    if(this.domActive||this.ce>80){ctx.shadowBlur=this.domActive?35:15;ctx.shadowColor=this.data.acc;}
    const col=this.data.col,acc=this.data.acc;
    const hr=12*sy,bTop=-55*sy,bBot=-15*sy;
    let lhx=-18*sy,lhy=-10*sy,rhx=18*sy,rhy=-10*sy;
    let lfx=-12*sy,lfy=0,rfx=12*sy,rfy=0;
    let lkx=-15*sy,lky=-20*sy,rkx=15*sy,rky=-20*sy,lean=0;
    if(this.animState==='run'){
      const ph=Math.sin(t*0.25);
      lhx=f*(5+ph*15)*sy;lhy=(-20+Math.abs(ph)*10)*sy;rhx=-f*(5+ph*15)*sy;rhy=(-20-Math.abs(ph)*10)*sy;
      lfx=f*ph*18*sy;lfy=(-ph>0?-15:0)*sy;rfx=-f*ph*18*sy;rfy=(ph>0?-15:0)*sy;
      lkx=f*ph*12*sy;lky=-22*sy;rkx=-f*ph*12*sy;rky=-22*sy;
    }else if(this.animState==='jump'){
      lhx=-20*sy;lhy=-35*sy;rhx=20*sy;rhy=-35*sy;lfx=-14*sy;lfy=-20*sy;rfx=14*sy;rfy=-20*sy;lkx=-18*sy;lky=-30*sy;rkx=18*sy;rky=-30*sy;
    }else if(this.animState==='attack'||this.animState==='special'){
      const p=Math.min(1,(this.atkCD||this.spCD||0)/40);
      rhx=f*(30+p*20)*sy;rhy=-30*sy;lhx=-f*10*sy;lhy=-20*sy;lean=f*0.15;
    }else if(this.animState==='hurt'){lean=-f*0.2;lhx=-f*5*sy;lhy=-5*sy;rhx=f*5*sy;rhy=-5*sy;}
    else if(this.animState==='death')ctx.rotate(f*0.6);
    ctx.rotate(lean);
    ctx.beginPath();ctx.arc(0,bTop-hr,hr,0,Math.PI*2);ctx.strokeStyle=col;ctx.lineWidth=3*sy;ctx.stroke();
    ctx.save();ctx.globalAlpha*=0.15;ctx.fillStyle=col;ctx.fill();ctx.restore();
    ctx.beginPath();ctx.moveTo(0,bTop);ctx.lineTo(0,bBot);ctx.strokeStyle=col;ctx.lineWidth=3*sy;ctx.stroke();
    const sY=-42*sy;
    ctx.beginPath();ctx.moveTo(0,sY);ctx.lineTo(lhx,lhy);ctx.strokeStyle=col;ctx.lineWidth=2.5*sy;ctx.stroke();
    ctx.beginPath();ctx.moveTo(0,sY);ctx.lineTo(rhx,rhy);ctx.strokeStyle=col;ctx.lineWidth=2.5*sy;ctx.stroke();
    ctx.beginPath();ctx.moveTo(0,bBot);ctx.lineTo(lkx,lky);ctx.lineTo(lfx,lfy);ctx.strokeStyle=col;ctx.lineWidth=2.5*sy;ctx.stroke();
    ctx.beginPath();ctx.moveTo(0,bBot);ctx.lineTo(rkx,rky);ctx.lineTo(rfx,rfy);ctx.strokeStyle=col;ctx.lineWidth=2.5*sy;ctx.stroke();
    if(this.ce>50||this.domActive)spawnTrail(cx,cy-30*sy,acc);
    ctx.restore();
    const bw=100*sy,bh=8*sy,bx=cx-bw/2,by=cy-95*sy;
    ctx.fillStyle='#111';ctx.fillRect(bx,by,bw,bh);
    const hp=this.hp/this.maxHp,hpC=hp>0.5?'#00ff88':hp>0.25?'#ffcc00':'#ff2222';
    ctx.fillStyle=hpC;ctx.fillRect(bx,by,bw*hp,bh);
    ctx.strokeStyle='#444';ctx.lineWidth=1;ctx.strokeRect(bx,by,bw,bh);
    const cy2=by+bh+2;ctx.fillStyle='#111';ctx.fillRect(bx,cy2,bw,4*sy);
    ctx.fillStyle=acc;ctx.shadowBlur=6;ctx.shadowColor=acc;ctx.fillRect(bx,cy2,bw*(this.ce/100),4*sy);ctx.shadowBlur=0;
    if(this.blocking){ctx.save();ctx.strokeStyle='#aaddff';ctx.lineWidth=2*sy;ctx.shadowBlur=10;ctx.shadowColor='#aaddff';ctx.beginPath();ctx.arc(cx,cy-35*sy,25*sy,0,Math.PI*2);ctx.stroke();ctx.restore();}
  }
}

let F1=null,F2=null,battleT=0,roundStartT=0;

function initBattle(){
  F1=new Fighter(CHARS[selP1],W*0.25,true,false);
  F2=new Fighter(CHARS[selP2],W*0.75,false,true);
  battleT=0;roundStartT=90;particles=[];kanjiEffects=[];domainActive=null;state='BATTLE';
}

function rr(x,y,w,h,r){ctx.moveTo(x+r,y);ctx.lineTo(x+w-r,y);ctx.arcTo(x+w,y,x+w,y+r,r);ctx.lineTo(x+w,y+h-r);ctx.arcTo(x+w,y+h,x+w-r,y+h,r);ctx.lineTo(x+r,y+h);ctx.arcTo(x,y+h,x,y+h-r,r);ctx.lineTo(x,y+r);ctx.arcTo(x,y,x+r,y,r);ctx.closePath();}

function drawBG(){
  const g=ctx.createRadialGradient(W/2,H/2,0,W/2,H/2,W);g.addColorStop(0,'#0a0010');g.addColorStop(1,'#000');
  ctx.fillStyle=g;ctx.fillRect(0,0,W,H);
  bgStars.forEach(s=>{s.a+=0.004;ctx.fillStyle=`rgba(255,255,255,${0.2+Math.sin(s.a)*0.15})`;ctx.beginPath();ctx.arc(s.x,s.y,s.r,0,Math.PI*2);ctx.fill();});
  const gg=ctx.createLinearGradient(0,GY,0,GY+40*S);gg.addColorStop(0,'#1a0030');gg.addColorStop(1,'#000');
  ctx.fillStyle=gg;ctx.fillRect(0,GY,W,H-GY);
  ctx.strokeStyle='#4400aa';ctx.lineWidth=2;ctx.shadowBlur=10;ctx.shadowColor='#4400aa';
  ctx.beginPath();ctx.moveTo(0,GY);ctx.lineTo(W,GY);ctx.stroke();ctx.shadowBlur=0;
}

function drawDomain(){
  if(!domainActive)return;
  const o=domainActive;
  ctx.save();ctx.globalAlpha=0.3;ctx.fillStyle=o.char.acc;ctx.fillRect(0,0,W,H);
  ctx.globalAlpha=0.06;
  for(let i=0;i<15;i++){ctx.font=`bold ${60+Math.random()*50}px serif`;ctx.fillStyle=o.char.acc;ctx.fillText(o.char.dom.k,Math.random()*W,Math.random()*H);}
  ctx.restore();
}

function drawMenu(){
  menuT++;
  ctx.fillStyle='#000';ctx.fillRect(0,0,W,H);
  for(let i=0;i<12;i++){
    const a=menuT*0.005+i*(Math.PI*2/12),r=200*S+Math.sin(menuT*0.03+i)*80*S;
    const x=W/2+Math.cos(a)*r,y=H/2+Math.sin(a)*r*0.5;
    ctx.beginPath();ctx.arc(x,y,4*S,0,Math.PI*2);ctx.fillStyle=`hsla(${i*30+menuT*0.5},100%,60%,0.5)`;
    ctx.shadowBlur=20;ctx.shadowColor=`hsl(${i*30+menuT*0.5},100%,60%)`;ctx.fill();
  }ctx.shadowBlur=0;
  ['呪','術','廻','戦','領','域','展','開','不','滅'].forEach((k,i)=>{
    ctx.font=`${Math.floor(45*S)}px serif`;ctx.fillStyle=`rgba(80,0,150,${0.12+Math.sin(menuT*0.02+i)*0.04})`;
    ctx.textAlign='center';ctx.fillText(k,(i/9)*W,H*0.12+Math.sin(menuT*0.015+i)*25*S);
  });
  ctx.textAlign='center';
  ctx.font=`bold ${Math.floor(70*S)}px serif`;ctx.shadowBlur=40;ctx.shadowColor='#8800ff';ctx.fillStyle='#fff';ctx.fillText('呪術廻戦',W/2,H*0.32);
  ctx.shadowBlur=20;ctx.shadowColor='#ff2244';ctx.font=`bold ${Math.floor(34*S)}px serif`;ctx.fillStyle='#ff4466';ctx.fillText('CURSED STICKS',W/2,H*0.32+48*S);
  ctx.shadowBlur=8;ctx.shadowColor='#aaa';ctx.font=`${Math.floor(16*S)}px serif`;ctx.fillStyle='#aaa';ctx.fillText('JUJUTSU SHOWDOWN',W/2,H*0.32+76*S);ctx.shadowBlur=0;
  ctx.font=`${Math.floor(13*S)}px serif`;ctx.fillStyle='#555';ctx.fillText('100 Characters · Curses · Domain Expansion · AI Opponent',W/2,H*0.56);
  const bw=230*S,bh=54*S,bx=W/2-bw/2,by=H*0.65,bg=Math.sin(menuT*0.05)*0.3+0.7;
  ctx.shadowBlur=25*bg;ctx.shadowColor='#aa00ff';ctx.fillStyle='#1a0030';ctx.strokeStyle='#8800ff';ctx.lineWidth=2;
  ctx.beginPath();rr(bx,by,bw,bh,10*S);ctx.fill();ctx.stroke();ctx.shadowBlur=0;
  ctx.fillStyle='#fff';ctx.font=`bold ${Math.floor(20*S)}px serif`;ctx.fillText('▶  SELECT FIGHTER',W/2,by+bh*0.63);
  ctx.font=`${Math.floor(11*S)}px monospace`;ctx.fillStyle='#444';ctx.fillText('PRESS ENTER OR CLICK',W/2,H*0.82);
}

function getFiltered(){return CHARS.filter(c=>c.type===selectTab);}
function getCardAt(mx,my){
  const fl=getFiltered(),cols=5,cw=Math.floor((W-60*S)/cols),ch=78*S,sy=118*S-selectScroll;
  for(let i=0;i<fl.length;i++){const col=i%cols,row=Math.floor(i/cols),cx=30*S+col*cw,cy=sy+row*ch;if(mx>cx&&mx<cx+cw-6*S&&my>cy&&my<cy+ch-6*S)return i;}
  return -1;
}

canvas.addEventListener('mousemove',e=>{
  if(state!=='SELECT')return;
  const r=canvas.getBoundingClientRect();hoveredIdx=getCardAt(e.clientX-r.left,e.clientY-r.top);
});
canvas.addEventListener('click',e=>{
  const r=canvas.getBoundingClientRect(),mx=e.clientX-r.left,my=e.clientY-r.top;
  if(state==='MENU'){state='SELECT';selectingP=1;selP1=-1;selP2=-1;selectScroll=0;selectTab='sorcerer';}
  else if(state==='SELECT'){
    const tabY=58*S,tabH=30*S,stW=140*S,csW=120*S,stX=W/2-stW-5*S,csX=W/2+5*S;
    if(my>tabY&&my<tabY+tabH){if(mx>stX&&mx<stX+stW){selectTab='sorcerer';selectScroll=0;}if(mx>csX&&mx<csX+csW){selectTab='curse';selectScroll=0;}}
    const idx=getCardAt(mx,my);
    if(idx>=0){
      const ci=CHARS.indexOf(getFiltered()[idx]);
      if(selectingP===1){selP1=ci;selectingP=2;selectScroll=0;selectTab='sorcerer';}
      else{selP2=ci;initBattle();}
    }
  }else if(state==='GAMEOVER'){state='SELECT';selectingP=1;selP1=-1;selP2=-1;selectScroll=0;}
});
canvas.addEventListener('wheel',e=>{if(state==='SELECT')selectScroll=Math.max(0,selectScroll+e.deltaY);});
document.addEventListener('keydown',e=>{
  if(e.key==='Enter'||e.key===' '){
    if(state==='MENU'){state='SELECT';selectingP=1;selP1=-1;selP2=-1;selectScroll=0;selectTab='sorcerer';}
    else if(state==='GAMEOVER'){state='SELECT';selectingP=1;selP1=-1;selP2=-1;selectScroll=0;}
  }
});

function miniStick(x,y,col,acc,sc){
  ctx.save();ctx.translate(x,y);ctx.strokeStyle=col;ctx.lineWidth=2;ctx.shadowBlur=5;ctx.shadowColor=acc;
  ctx.beginPath();ctx.arc(0,-sc,sc*0.45,0,Math.PI*2);ctx.stroke();
  ctx.beginPath();ctx.moveTo(0,-sc*0.55);ctx.lineTo(0,sc*0.1);ctx.stroke();
  ctx.beginPath();ctx.moveTo(0,-sc*0.3);ctx.lineTo(-sc*0.5,-sc*0.1);ctx.stroke();
  ctx.beginPath();ctx.moveTo(0,-sc*0.3);ctx.lineTo(sc*0.5,-sc*0.1);ctx.stroke();
  ctx.beginPath();ctx.moveTo(0,sc*0.1);ctx.lineTo(-sc*0.4,sc*0.7);ctx.stroke();
  ctx.beginPath();ctx.moveTo(0,sc*0.1);ctx.lineTo(sc*0.4,sc*0.7);ctx.stroke();
  ctx.restore();
}

function drawSelect(){
  ctx.fillStyle='#050010';ctx.fillRect(0,0,W,H);
  ctx.textAlign='center';ctx.font=`bold ${Math.floor(22*S)}px serif`;ctx.shadowBlur=12;ctx.shadowColor='#8800ff';ctx.fillStyle='#fff';
  ctx.fillText(selectingP===1?'PLAYER 1 — CHOOSE YOUR FIGHTER':'CHOOSE YOUR OPPONENT (AI)' ,W/2,33*S);ctx.shadowBlur=0;
  const tabY=58*S,tabH=30*S,stW=140*S,csW=120*S,stX=W/2-stW-5*S,csX=W/2+5*S;
  const sc=CHARS.filter(c=>c.type==='sorcerer').length,cc=CHARS.filter(c=>c.type==='curse').length;
  ['sorcerer','curse'].forEach((tab,i)=>{
    const bx=i===0?stX:csX,bw=i===0?stW:csW,isA=selectTab===tab;
    ctx.fillStyle=isA?'#2d0088':'#0e0020';ctx.strokeStyle=isA?'#7700ff':'#333';ctx.lineWidth=1.5;
    ctx.beginPath();rr(bx,tabY,bw,tabH,6*S);ctx.fill();ctx.stroke();
    ctx.fillStyle=isA?'#fff':'#555';ctx.font=`${Math.floor(12*S)}px serif`;ctx.textAlign='center';
    ctx.fillText(tab==='sorcerer'?`SORCERERS (${sc})`:`CURSES (${cc})`,bx+bw/2,tabY+tabH*0.65);
  });
  const fl=getFiltered(),cols=5,cw=Math.floor((W-60*S)/cols),ch=78*S,sy=118*S-selectScroll;
  ctx.save();ctx.beginPath();ctx.rect(0,108*S,W,H-118*S);ctx.clip();
  fl.forEach((char,i)=>{
    const col=i%cols,row=Math.floor(i/cols),cx=30*S+col*cw,cy=sy+row*ch;
    const isH=hoveredIdx===i,isP=CHARS.indexOf(char)===selP1;
    ctx.fillStyle=isP?'#180038':isH?'#0c001a':'#07000f';
    ctx.strokeStyle=isP?char.acc:isH?char.col:'#1a1a2a';ctx.lineWidth=isP||isH?2:1;
    if(isH||isP){ctx.shadowBlur=12;ctx.shadowColor=char.acc;}
    ctx.beginPath();rr(cx,cy,cw-6*S,ch-6*S,6*S);ctx.fill();ctx.stroke();ctx.shadowBlur=0;
    miniStick(cx+22*S,cy+ch/2-4*S,char.col,char.acc,17*S);
    ctx.fillStyle=char.col;ctx.font=`bold ${Math.floor(10.5*S)}px serif`;ctx.textAlign='left';
    ctx.shadowBlur=isH?6:0;ctx.shadowColor=char.acc;
    ctx.save();ctx.rect(cx+38*S,cy,cw-48*S,ch);ctx.clip();ctx.fillText(char.name,cx+38*S,cy+18*S);ctx.restore();
    ctx.font=`${Math.floor(8.5*S)}px serif`;ctx.fillStyle='#555';ctx.fillText(char.grade,cx+38*S,cy+30*S);
    [char.sp,char.pw,char.df,char.ce].forEach((v,si)=>{
      const sw=((cw-50*S)/4)-2*S,sx2=cx+38*S+si*(sw+2*S),sy2=cy+42*S;
      ctx.fillStyle='#111';ctx.fillRect(sx2,sy2,sw,5*S);
      ctx.fillStyle=['#00ffaa','#ff4444','#4488ff','#aa44ff'][si];ctx.fillRect(sx2,sy2,sw*(v/10),5*S);
    });
    ctx.shadowBlur=0;
  });
  ctx.restore();
  ctx.textAlign='left';ctx.font=`${Math.floor(8.5*S)}px monospace`;
  ['SPD','PWR','DEF','CE'].forEach((lb,i)=>{ctx.fillStyle=['#00ffaa','#ff4444','#4488ff','#aa44ff'][i];ctx.fillText(lb,W-195*S+i*47*S,H-10*S);});
  if(selP1>=0&&selectingP===2){ctx.font=`${Math.floor(10*S)}px serif`;ctx.fillStyle='#666';ctx.fillText('P1: '+CHARS[selP1].name,18*S,H-10*S);}
}

function drawHUD(){
  if(!F1||!F2)return;
  const tl=Math.max(0,Math.floor((3600-battleT)/60));
  ctx.fillStyle='#fff';ctx.font=`bold ${Math.floor(30*S)}px serif`;ctx.textAlign='center';
  ctx.shadowBlur=10;ctx.shadowColor='#aa00ff';ctx.fillText(roundStartT>0?'FIGHT!':tl,W/2,48*S);ctx.shadowBlur=0;
  ctx.font=`bold ${Math.floor(14*S)}px serif`;ctx.textAlign='left';ctx.fillStyle=F1.data.col;ctx.shadowBlur=8;ctx.shadowColor=F1.data.acc;ctx.fillText(F1.data.name,18*S,28*S);
  ctx.textAlign='right';ctx.fillStyle=F2.data.col;ctx.shadowColor=F2.data.acc;ctx.fillText(F2.data.name,W-18*S,28*S);ctx.shadowBlur=0;
  ctx.font=`${Math.floor(10*S)}px serif`;ctx.textAlign='left';ctx.fillStyle='#666';ctx.fillText(F1.data.grade+' | '+F1.data.type.toUpperCase(),18*S,42*S);
  ctx.textAlign='right';ctx.fillText(F2.data.grade+' | '+F2.data.type.toUpperCase(),W-18*S,42*S);
  ctx.textAlign='center';ctx.font=`${Math.floor(10*S)}px monospace`;ctx.fillStyle='#444';
  ctx.fillText('MOVE:←→↑↓  LIGHT:J  HEAVY:K  TECH1:Q  TECH2:E  TECH3:R  DOMAIN:F(CE=MAX)',W/2,H-8*S);
}

function drawGO(){
  ctx.fillStyle='rgba(0,0,0,0.85)';ctx.fillRect(0,0,W,H);
  ctx.textAlign='center';
  const wc=winner==='P1'?F1.data:F2.data;
  ctx.shadowBlur=40;ctx.shadowColor=wc.acc;ctx.font=`bold ${Math.floor(75*S)}px serif`;ctx.fillStyle='#fff';
  ctx.fillText(winner==='P1'?'SORCERER WINS':'CURSE WINS',W/2,H*0.35);
  ctx.shadowBlur=10;ctx.font=`${Math.floor(26*S)}px serif`;ctx.fillStyle=wc.col;ctx.fillText(wc.name,W/2,H*0.47);ctx.shadowBlur=0;
  ctx.font=`${Math.floor(13*S)}px serif`;ctx.fillStyle='#555';ctx.fillText('CLICK OR PRESS ENTER TO PLAY AGAIN',W/2,H*0.63);
}

function loop(){
  requestAnimationFrame(loop);
  let sx=0,sy=0;
  if(shakeT>0){sx=(Math.random()-0.5)*shakeM*S;sy=(Math.random()-0.5)*shakeM*S;shakeT--;shakeM*=0.85;}
  ctx.save();ctx.translate(sx,sy);
  if(state==='MENU'){drawMenu();if(justPressed('Enter')||justPressed(' ')){state='SELECT';selectingP=1;selP1=-1;selP2=-1;selectScroll=0;selectTab='sorcerer';}}
  else if(state==='SELECT')drawSelect();
  else if(state==='BATTLE'){
    drawBG();drawDomain();updateP();updateK();battleT++;
    if(roundStartT>0)roundStartT--;
    if(roundStartT<=0){
      const pk=getPK();F1.update(F2,pk);F2.update(F1,{});
      if(battleT>=3600){winner=F1.hp>=F2.hp?'P1':'P2';state='GAMEOVER';}
      if(F1.dead){winner='P2';state='GAMEOVER';}
      if(F2.dead){winner='P1';state='GAMEOVER';}
    }
    drawP();F1.draw();F2.draw();drawK();drawHUD();
  }else if(state==='GAMEOVER'){drawBG();if(F1)F1.draw();if(F2)F2.draw();drawP();drawGO();}
  ctx.restore();
}
loop();
</script>
</body>
</html>
ENDOFFILE
echo "Done"
Output

Done
