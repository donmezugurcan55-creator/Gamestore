<!DOCTYPE html>
<html lang="tr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>İndir – GameStore</title>
<link href="https://fonts.googleapis.com/css2?family=Rajdhani:wght@500;600;700&family=Nunito:wght@400;600;700&display=swap" rel="stylesheet">
<style>
  :root {
    --bg: #0d0f1a;
    --card-bg: #151829;
    --nav-bg: #0a0c16;
    --accent: #6c5ce7;
    --accent2: #00cec9;
    --text: #e8eaf6;
    --muted: #8b90b0;
    --border: rgba(108,92,231,0.2);
    --tag-bg: rgba(255,255,255,0.08);
  }

  * { margin:0; padding:0; box-sizing:border-box; }

  body {
    background: var(--bg);
    color: var(--text);
    font-family: 'Nunito', sans-serif;
    min-height: 100vh;
  }

  /* NAV */
  nav {
    background: var(--nav-bg);
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 40px;
    height: 64px;
    border-bottom: 1px solid var(--border);
    position: sticky;
    top: 0;
    z-index: 100;
  }
  .logo { display:flex; align-items:center; gap:10px; text-decoration:none; }
  .logo-icon {
    width: 36px; height: 36px;
    background: var(--accent);
    border-radius: 10px;
    display: flex; align-items:center; justify-content:center;
    font-size: 18px;
  }
  .logo-text { font-family:'Rajdhani',sans-serif; font-size:20px; font-weight:700; color:var(--text); }
  .logo-sub { font-size:11px; color:var(--muted); display:block; line-height:1; }
  nav ul { display:flex; gap:28px; list-style:none; }
  nav ul a { color:var(--muted); text-decoration:none; font-size:14px; font-weight:600; transition:.2s; }
  nav ul a:hover { color:var(--text); }
  nav ul a.active { color:var(--text); border-bottom: 2px solid var(--accent); padding-bottom:2px; }
  .nav-right { display:flex; align-items:center; gap:12px; }
  .search {
    background: rgba(255,255,255,0.06);
    border: 1px solid var(--border);
    border-radius: 8px;
    padding: 8px 14px;
    color: var(--text);
    font-size:13px;
    width: 220px;
    outline:none;
    font-family:'Nunito',sans-serif;
  }
  .search::placeholder { color:var(--muted); }
  .btn-login {
    padding: 8px 18px;
    border: 1px solid var(--border);
    border-radius: 8px;
    background: transparent;
    color: var(--text);
    font-size:13px; font-weight:600;
    cursor:pointer;
    font-family:'Nunito',sans-serif;
    transition:.2s;
    text-decoration:none;
  }
  .btn-login:hover { background: rgba(255,255,255,0.06); }
  .btn-lib {
    padding: 8px 18px;
    border-radius: 8px;
    background: var(--accent);
    color:#fff;
    font-size:13px; font-weight:700;
    border:none;
    font-family:'Nunito',sans-serif;
    transition:.2s;
    text-decoration:none;
    display:inline-block;
  }
  .btn-lib:hover { background: #7c6df0; }

  .breadcrumb-bar {
    background: rgba(255,255,255,0.02);
    border-bottom: 1px solid var(--border);
    padding: 10px 40px;
    display: flex;
    align-items: center;
    gap: 8px;
    font-size: 13px;
    color: var(--muted);
  }
  .breadcrumb-bar a { color: var(--muted); text-decoration:none; transition:.2s; }
  .breadcrumb-bar a:hover { color: var(--text); }
  .breadcrumb-bar .sep { opacity:.4; }
  .breadcrumb-bar .current { color: var(--text); font-weight:700; }

  .dl-body { max-width: 960px; margin: 0 auto; padding: 48px 24px 100px; }

  .game-list-title {
    font-family:'Rajdhani',sans-serif;
    font-size:28px; font-weight:700;
    margin-bottom:8px;
  }
  .game-list-sub { color:var(--muted); font-size:14px; margin-bottom:32px; }

  .game-list-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 16px;
  }

  .game-list-item {
    background: var(--card-bg);
    border: 1px solid var(--border);
    border-radius: 14px;
    padding: 20px;
    display:flex; align-items:center; gap:16px;
    text-decoration:none;
    transition: transform .2s, box-shadow .2s, border-color .2s;
    cursor:pointer;
  }
  .game-list-item:hover {
    transform: translateY(-3px);
    box-shadow: 0 10px 32px rgba(108,92,231,0.2);
    border-color: var(--accent);
  }
  .game-list-emoji { font-size:40px; min-width:52px; text-align:center; }
  .game-list-info .name { font-family:'Rajdhani',sans-serif; font-size:20px; font-weight:700; color:var(--text); }
  .game-list-info .meta { font-size:12px; color:var(--muted); margin-top:3px; }
  .game-list-info .size { font-size:12px; color:var(--accent2); margin-top:3px; font-weight:700; }
  .game-list-arrow { margin-left:auto; color:var(--muted); font-size:18px; }


  #detail-view { display:none; }

  .dl-hero {
    display: flex;
    gap: 36px;
    margin-bottom: 48px;
    align-items: flex-start;
  }
  .dl-cover {
    width: 260px; min-width: 260px; height: 340px;
    border-radius: 16px;
    background: linear-gradient(135deg, #1a1d2e, #0d0f1a);
    display:flex; align-items:center; justify-content:center;
    font-size:80px;
    border: 1px solid var(--border);
    flex-shrink:0;
  }

  .dl-info { flex:1; }
  .dl-badge {
    display:inline-block;
    background: rgba(108,92,231,0.18);
    color: #a89cf7;
    border-radius: 6px;
    padding: 4px 12px;
    font-size:12px; font-weight:700;
    margin-bottom:14px;
    border: 1px solid rgba(108,92,231,0.3);
  }
  .dl-title { font-family:'Rajdhani',sans-serif; font-size:44px; font-weight:700; line-height:1.1; margin-bottom:10px; }
  .dl-meta { color:var(--muted); font-size:13px; margin-bottom:18px; }
  .dl-desc { color:#b0b4cc; line-height:1.7; font-size:14px; margin-bottom:28px; }

  .dl-specs { display:grid; grid-template-columns:1fr 1fr; gap:10px; margin-bottom:28px; }
  .spec-item {
    background: rgba(255,255,255,0.04);
    border: 1px solid var(--border);
    border-radius:10px;
    padding: 12px 16px;
  }
  .spec-label { font-size:11px; color:var(--muted); font-weight:700; text-transform:uppercase; letter-spacing:.5px; margin-bottom:4px; }
  .spec-value { font-size:14px; font-weight:600; }

  .dl-actions { display:flex; gap:12px; flex-wrap:wrap; }

  .btn-main-dl {
    background: var(--accent);
    color:#fff;
    border:none;
    border-radius:10px;
    padding: 14px 32px;
    font-size:16px; font-weight:700;
    cursor:pointer;
    font-family:'Nunito',sans-serif;
    display:flex; align-items:center; gap:10px;
    transition:.2s;
  }
  .btn-main-dl:hover:not(:disabled) { background:#7c6df0; transform:translateY(-2px); }
  .btn-main-dl:disabled { opacity:.7; cursor:default; }

  .btn-wishlist {
    background: rgba(255,255,255,0.06);
    border: 1px solid var(--border);
    border-radius:10px;
    padding: 14px 24px;
    font-size:15px; font-weight:700;
    color:var(--text);
    cursor:pointer;
    font-family:'Nunito',sans-serif;
    transition:.2s;
  }
  .btn-wishlist:hover { background: rgba(255,255,255,0.11); }

  #dl-progress-section { display:none; margin-top:28px; }
  .progress-label { font-size:13px; color:var(--muted); margin-bottom:8px; display:flex; justify-content:space-between; }
  .progress-bar-bg { background: rgba(255,255,255,0.08); border-radius:99px; height:10px; overflow:hidden; }
  .progress-bar-fill {
    height:100%;
    background: linear-gradient(90deg, var(--accent), var(--accent2));
    border-radius:99px;
    width:0%;
    transition: width .5s ease;
  }
  .progress-status { font-size:12px; color:var(--accent2); margin-top:8px; font-weight:700; }

  #dl-success { display:none; margin-top:24px; }
  .success-box {
    background: rgba(0,206,201,0.08);
    border: 1px solid rgba(0,206,201,0.3);
    border-radius:12px;
    padding:20px 24px;
    display:flex; align-items:center; gap:16px;
  }
  .success-icon { font-size:32px; }
  .success-text .title { font-weight:700; font-size:15px; color:#00cec9; }
  .success-text .sub { font-size:13px; color:var(--muted); margin-top:3px; }

  .reqs-section { margin-top:48px; }
  .reqs-title { font-family:'Rajdhani',sans-serif; font-size:22px; font-weight:700; margin-bottom:16px; padding-bottom:10px; border-bottom:1px solid var(--border); }
  .reqs-grid { display:grid; grid-template-columns:1fr 1fr; gap:16px; }
  .req-box { background: var(--card-bg); border:1px solid var(--border); border-radius:12px; padding:20px; }
  .req-box-title { font-weight:700; font-size:14px; margin-bottom:14px; color:var(--accent2); }
  .req-row { display:flex; gap:8px; font-size:13px; margin-bottom:8px; }
  .req-key { color:var(--muted); min-width:90px; font-weight:600; }
  .req-val { color:var(--text); }

  
  .other-section { margin-top:60px; }
  .other-title { font-family:'Rajdhani',sans-serif; font-size:22px; font-weight:700; margin-bottom:16px; padding-bottom:10px; border-bottom:1px solid var(--border); }
  .other-grid { display:grid; grid-template-columns:repeat(4,1fr); gap:12px; }
  .other-card {
    background: var(--card-bg);
    border: 1px solid var(--border);
    border-radius:10px;
    padding:14px;
    text-align:center;
    text-decoration:none;
    transition:.2s;
    display:block;
  }
  .other-card:hover { border-color:var(--accent); transform:translateY(-3px); }
  .other-emoji { font-size:32px; margin-bottom:6px; }
  .other-name { font-family:'Rajdhani',sans-serif; font-size:14px; font-weight:700; color:var(--text); }
  .other-tag { font-size:11px; color:var(--muted); margin-top:2px; }

  @media (max-width:900px) {
    .dl-hero { flex-direction:column; }
    .dl-cover { width:100%; min-width:unset; height:220px; }
    .reqs-grid { grid-template-columns:1fr; }
    .dl-specs { grid-template-columns:1fr; }
    .game-list-grid { grid-template-columns:1fr; }
    .other-grid { grid-template-columns:repeat(2,1fr); }
    nav ul { display:none; }
  }
</style>
</head>
<body>


<nav>
  <a class="logo" href="/index.aspx">
    <div class="logo-icon">🎮</div>
    <div>
      <div class="logo-text">GameStore</div>
      <span class="logo-sub">Epic Oyun Merkezi</span>
    </div>
  </a>
  <ul>
    <li><a href="/index.aspx">Anasayfa</a></li>
    <li><a href="/Duyuru.aspx">Duyurular</a></li>
    <li><a href="/iletisim.aspx">İletişim</a></li>
    <li><a href="/İndir.aspx" class="active">İndir</a></li>
  </ul>
  <div class="nav-right">
    <input class="search" type="text" placeholder="🔍 Oyun ara... (GTA, FIFA, PUBG)">
    <a class="btn-login" href="#">Giriş</a>
    <a class="btn-lib" href="#">Kütüphane</a>
  </div>
</nav>


<div class="breadcrumb-bar">
  <a href="/index.aspx">Anasayfa</a>
  <span class="sep">›</span>
  <a href="/İndir.aspx">İndir</a>
  <span class="sep" id="bc-sep" style="display:none">›</span>
  <span class="current" id="bc-game" style="display:none"></span>
</div>

<!-- BODY -->
<div class="dl-body">

  <!-- LIST VIEW: no ?id param -->
  <div id="list-view">
    <div class="game-list-title">Tüm Oyunlar</div>
    <div class="game-list-sub">Bir oyun seç ve indirmeye başla</div>
    <div class="game-list-grid" id="list-grid"></div>
  </div>

  <!-- DETAIL VIEW: ?id=X -->
  <div id="detail-view">
    <div class="dl-hero">
      <div class="dl-cover" id="dl-cover">🎮</div>
      <div class="dl-info">
        <div class="dl-badge" id="dl-badge">Kategori</div>
        <div class="dl-title" id="dl-title">Oyun Adı</div>
        <div class="dl-meta" id="dl-meta">—</div>
        <div class="dl-desc" id="dl-desc">—</div>

        <div class="dl-specs">
          <div class="spec-item">
            <div class="spec-label">Dosya Boyutu</div>
            <div class="spec-value" id="dl-size">—</div>
          </div>
          <div class="spec-item">
            <div class="spec-label">Sürüm</div>
            <div class="spec-value" id="dl-version">—</div>
          </div>
          <div class="spec-item">
            <div class="spec-label">Platform</div>
            <div class="spec-value" id="dl-platform">—</div>
          </div>
          <div class="spec-item">
            <div class="spec-label">Dil</div>
            <div class="spec-value" id="dl-lang">—</div>
          </div>
        </div>

        <div class="dl-actions">
          <button class="btn-main-dl" id="dl-btn" onclick="startDownload()">⬇️ İndir</button>
          <button class="btn-wishlist">🤍 İstek Listesi</button>
        </div>

        <div id="dl-progress-section">
          <div class="progress-label">
            <span>İndiriliyor...</span>
            <span id="dl-percent">0%</span>
          </div>
          <div class="progress-bar-bg">
            <div class="progress-bar-fill" id="dl-bar"></div>
          </div>
          <div class="progress-status" id="dl-status">Bağlanıyor...</div>
        </div>

        <div id="dl-success">
          <div class="success-box">
            <div class="success-icon">✅</div>
            <div class="success-text">
              <div class="title">İndirme Tamamlandı!</div>
              <div class="sub" id="dl-success-msg">Oyun kütüphanenize eklendi.</div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div class="reqs-section">
      <div class="reqs-title">Sistem Gereksinimleri</div>
      <div class="reqs-grid">
        <div class="req-box">
          <div class="req-box-title">🟢 Minimum</div>
          <div id="dl-min-reqs"></div>
        </div>
        <div class="req-box">
          <div class="req-box-title">⚡ Önerilen</div>
          <div id="dl-rec-reqs"></div>
        </div>
      </div>
    </div>

    <div class="other-section">
      <div class="other-title">Diğer Oyunlar</div>
      <div class="other-grid" id="other-grid"></div>
    </div>
  </div>

</div><!-- /dl-body -->

<script>
const games = [
  {
    id:1, title:"GTA V", tag:"Açık Dünya", emoji:"🏙️",
    badge:"Açık Dünya",
    developer:"Rockstar Games · 2013 · PC, PS5, Xbox",
    desc:"Los Santos'un geniş ve canlı dünyasında suç imparatorluğunu yönet. Üç farklı karakter arasında geçiş yap, çılgın görevler üstlen ve çevrimiçi modda arkadaşlarınla oyna.",
    size:"95 GB", version:"1.67", platform:"PC / PS5 / Xbox", lang:"Türkçe dahil 13 dil",
    minReqs:[["İşlemci","Intel Core i5-3470"],["RAM","8 GB"],["Ekran Kartı","GTX 660 2GB"],["Depolama","72 GB"]],
    recReqs:[["İşlemci","Intel Core i7-8700K"],["RAM","16 GB"],["Ekran Kartı","RTX 3070"],["Depolama","72 GB SSD"]],
  },
  {
    id:2, title:"Call of Duty", tag:"FPS", emoji:"🔫",
    badge:"FPS / Aksiyon",
    developer:"Activision · 2024 · PC, Console",
    desc:"Black Ops 7 ile seri yeni bir çığır açıyor. Karanlık operasyonlar, hızlı tempolu çok oyunculu modlar ve derin hikaye kampanyası sizi bekliyor.",
    size:"125 GB", version:"Black Ops 7", platform:"PC / PS5 / Xbox", lang:"Türkçe, İngilizce",
    minReqs:[["İşlemci","Intel Core i5-6600K"],["RAM","8 GB"],["Ekran Kartı","GTX 1060"],["Depolama","125 GB SSD"]],
    recReqs:[["İşlemci","Intel Core i7-9700K"],["RAM","16 GB"],["Ekran Kartı","RTX 3080"],["Depolama","125 GB NVMe"]],
  },
  {
    id:3, title:"Valorant", tag:"Rekabetçi", emoji:"🎯",
    badge:"Taktiksel FPS",
    developer:"Riot Games · 2020 · PC",
    desc:"5v5 taktiksel nişancı oyununda eşsiz ajan yeteneklerini kullan, takımınla strateji geliştir ve rakiplerine karşı üstünlük sağla. Tamamen ücretsiz!",
    size:"22 GB", version:"9.0", platform:"PC", lang:"Türkçe dahil 16 dil",
    minReqs:[["İşlemci","Intel Core i3-370M"],["RAM","4 GB"],["Ekran Kartı","Intel HD 3000"],["Depolama","15 GB"]],
    recReqs:[["İşlemci","Intel Core i5-4460"],["RAM","8 GB"],["Ekran Kartı","GTX 1050 Ti"],["Depolama","25 GB SSD"]],
  },
  {
    id:4, title:"PUBG", tag:"Battle Royale", emoji:"🪖",
    badge:"Battle Royale",
    developer:"Krafton · 2017 · PC, Mobile",
    desc:"100 oyuncunun adaya indiği, son hayatta kalan kazanır mücadelesinde taktik ve reflekslerinle hayatta kal. Gerçekçi silah fiziği ve geniş haritalar seni bekliyor.",
    size:"40 GB", version:"30.2", platform:"PC / Mobile", lang:"Türkçe, İngilizce +",
    minReqs:[["İşlemci","Intel Core i5-4430"],["RAM","8 GB"],["Ekran Kartı","GTX 960"],["Depolama","40 GB"]],
    recReqs:[["İşlemci","Intel Core i7-4770"],["RAM","16 GB"],["Ekran Kartı","GTX 1060"],["Depolama","40 GB SSD"]],
  },
  {
    id:5, title:"RDR 2", tag:"Hikaye", emoji:"🤠",
    badge:"Açık Dünya / Hikaye",
    developer:"Rockstar Games · 2018 · PC, Console",
    desc:"Batı'nın sona ermekte olduğu 1899 yılında kovboy Arthur Morgan'ın destansı hikayesini yaşa. Nefes kesici grafikler ve derinlikli hikaye anlatımıyla bir başyapıt.",
    size:"150 GB", version:"1.0.1491.50", platform:"PC / PS4 / Xbox", lang:"Türkçe altyazı",
    minReqs:[["İşlemci","Intel Core i5-2500K"],["RAM","8 GB"],["Ekran Kartı","GTX 770 2GB"],["Depolama","150 GB"]],
    recReqs:[["İşlemci","Intel Core i7-4770K"],["RAM","16 GB"],["Ekran Kartı","GTX 1060 6GB"],["Depolama","150 GB SSD"]],
  },
  {
    id:6, title:"Cyberpunk 2077", tag:"RPG", emoji:"🤖",
    badge:"Açık Dünya RPG",
    developer:"CD Projekt RED · 2020 · PC, Console",
    desc:"Night City'nin karanlık sokaklarında V olarak geleceği şekillendir. Derin karakter özelleştirmesi, çarpıcı grafikler ve adrenalin dolu aksiyon.",
    size:"70 GB", version:"2.2 Phantom Liberty", platform:"PC / PS5 / Xbox", lang:"Türkçe dahil 18 dil",
    minReqs:[["İşlemci","Intel Core i7-6700K"],["RAM","12 GB"],["Ekran Kartı","GTX 1060 6GB"],["Depolama","70 GB SSD"]],
    recReqs:[["İşlemci","Intel Core i7-12700"],["RAM","16 GB"],["Ekran Kartı","RTX 3080"],["Depolama","70 GB NVMe"]],
  },
  {
    id:7, title:"FIFA 23", tag:"Spor", emoji:"⚽",
    badge:"Spor / Futbol",
    developer:"EA Sports · 2022 · PC, Console",
    desc:"Dünyada en çok satılan futbol simulasyonu. HyperMotion2 teknolojisiyle gerçekçi oyun deneyimi, devasa lisanslı kulüp ve lig koleksiyonu ile en iyi FIFA deneyimi.",
    size:"50 GB", version:"FIFA 23", platform:"PC / PS5 / Xbox", lang:"Türkçe dahil 20 dil",
    minReqs:[["İşlemci","Intel Core i5-6600k"],["RAM","8 GB"],["Ekran Kartı","GTX 1050 Ti"],["Depolama","50 GB"]],
    recReqs:[["İşlemci","Intel Core i7-6700"],["RAM","12 GB"],["Ekran Kartı","RTX 2070"],["Depolama","50 GB SSD"]],
  },
  {
    id:8, title:"God of War", tag:"Aksiyon", emoji:"⚔️",
    badge:"Aksiyon / Macera",
    developer:"Santa Monica Studio · 2022 · PC",
    desc:"Kratos ve oğlu Atreus'un İskandinav mitolojisindeki epik yolculuğuna katıl. Ragnarök'te dokuz alem boyunca savaş, bulmacalar çöz ve unutulmaz bir hikaye yaşa.",
    size:"45 GB", version:"Ragnarök", platform:"PC / PS5", lang:"Türkçe dahil 14 dil",
    minReqs:[["İşlemci","Intel Core i5-6600k"],["RAM","8 GB"],["Ekran Kartı","GTX 1060 6GB"],["Depolama","45 GB SSD"]],
    recReqs:[["İşlemci","Intel Core i9-9900K"],["RAM","16 GB"],["Ekran Kartı","RTX 3080"],["Depolama","45 GB NVMe"]],
  },
];

// --- Read ?id from URL ---
function getParam(name) {
  return new URLSearchParams(window.location.search).get(name);
}

const gameId = parseInt(getParam('id'));
const currentGame = games.find(g => g.id === gameId);

if (currentGame) {
  // Show detail view
  document.getElementById('list-view').style.display = 'none';
  document.getElementById('detail-view').style.display = 'block';

  // Breadcrumb
  document.getElementById('bc-sep').style.display = 'inline';
  document.getElementById('bc-game').style.display = 'inline';
  document.getElementById('bc-game').textContent = currentGame.title;
  document.title = currentGame.title + ' – İndir – GameStore';

  // Fill detail
  document.getElementById('dl-cover').textContent = currentGame.emoji;
  document.getElementById('dl-badge').textContent = currentGame.badge;
  document.getElementById('dl-title').textContent = currentGame.title;
  document.getElementById('dl-meta').textContent = currentGame.developer;
  document.getElementById('dl-desc').textContent = currentGame.desc;
  document.getElementById('dl-size').textContent = currentGame.size;
  document.getElementById('dl-version').textContent = currentGame.version;
  document.getElementById('dl-platform').textContent = currentGame.platform;
  document.getElementById('dl-lang').textContent = currentGame.lang;

  document.getElementById('dl-min-reqs').innerHTML =
    currentGame.minReqs.map(r=>`<div class="req-row"><span class="req-key">${r[0]}</span><span class="req-val">${r[1]}</span></div>`).join('');
  document.getElementById('dl-rec-reqs').innerHTML =
    currentGame.recReqs.map(r=>`<div class="req-row"><span class="req-key">${r[0]}</span><span class="req-val">${r[1]}</span></div>`).join('');

  const others = games.filter(g => g.id !== currentGame.id);
  document.getElementById('other-grid').innerHTML = others.map(g => `
    <a class="other-card" href="/İndir.aspx?id=${g.id}">
      <div class="other-emoji">${g.emoji}</div>
      <div class="other-name">${g.title}</div>
      <div class="other-tag">${g.tag}</div>
    </a>
  `).join('');

} else {
  // Show list view
  document.getElementById('list-view').style.display = 'block';
  document.getElementById('detail-view').style.display = 'none';
  document.title = 'İndir – GameStore';

  const listGrid = document.getElementById('list-grid');
  listGrid.innerHTML = games.map(g => `
    <a class="game-list-item" href="/İndir.aspx?id=${g.id}">
      <div class="game-list-emoji">${g.emoji}</div>
      <div class="game-list-info">
        <div class="name">${g.title}</div>
        <div class="meta">${g.tag} · ${g.developer ? g.developer.split('·')[0].trim() : ''}</div>
        <div class="size">📦 ${g.size}</div>
      </div>
      <div class="game-list-arrow">›</div>
    </a>
  `).join('');
}

// --- Download simulation ---
let dlTimer = null;
function startDownload() {
  const btn = document.getElementById('dl-btn');
  const prog = document.getElementById('dl-progress-section');
  const bar = document.getElementById('dl-bar');
  const pct = document.getElementById('dl-percent');
  const status = document.getElementById('dl-status');
  const success = document.getElementById('dl-success');

  btn.disabled = true;
  btn.textContent = '⏳ Başlatılıyor...';
  prog.style.display = 'block';
  success.style.display = 'none';

  const steps = [
    {p:5,  s:"Sunucuya bağlanıyor..."},
    {p:15, s:"Dosyalar doğrulanıyor..."},
    {p:28, s:"İndiriliyor... (28%)"},
    {p:42, s:"İndiriliyor... (42%)"},
    {p:58, s:"İndiriliyor... (58%)"},
    {p:72, s:"İndiriliyor... (72%)"},
    {p:85, s:"Son parçalar alınıyor..."},
    {p:95, s:"Dosyalar yazılıyor..."},
    {p:100, s:"Tamamlandı!"},
  ];

  let i = 0;
  if (dlTimer) clearInterval(dlTimer);
  dlTimer = setInterval(() => {
    if (i >= steps.length) { clearInterval(dlTimer); return; }
    const st = steps[i++];
    bar.style.width = st.p + '%';
    pct.textContent = st.p + '%';
    status.textContent = st.s;
    if (st.p === 100) {
      clearInterval(dlTimer);
      setTimeout(() => {
        prog.style.display = 'none';
        success.style.display = 'block';
        document.getElementById('dl-success-msg').textContent =
          `${currentGame.title} kütüphanenize eklendi. İyi oyunlar!`;
        btn.textContent = '✅ İndirildi';
      }, 600);
    }
  }, 700);
}
</script>
</body>
</html>
