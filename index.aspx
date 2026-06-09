<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="WebApplication18.index" %>

<!DOCTYPE html>
<html lang="tr">
<head runat="server">
    <meta charset="UTF-8">
    <title>GameStore - Epic Oyun Merkezi</title>
    <style>
        body { margin: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #0b0f19; color: #f8fafc; padding: 0 40px 40px 40px; }
        
        /* Navbar */
        .navbar { display: flex; justify-content: space-between; align-items: center; padding: 20px 0; background: #0b0f19; }
        .brand-zone { display: flex; align-items: center; gap: 12px; }
        .brand-logo { font-size: 28px; background: #3b82f6; padding: 8px 12px; border-radius: 12px; }
        .brand-text h2 { margin: 0; font-size: 20px; font-weight: bold; }
        .brand-text span { font-size: 12px; color: #64748b; }
        
        .nav-links { display: flex; list-style: none; gap: 30px; margin: 0; padding: 0; }
        .nav-links a { color: #94a3b8; text-decoration: none; font-weight: 500; font-size: 15px; }
        .nav-links a:hover, .nav-links .active { color: #ffffff; }
        
        .search-auth { display: flex; align-items: center; gap: 15px; }
        .search-box { padding: 10px 16px; background: #1e293b; border: 1px solid #334155; border-radius: 20px; color: white; width: 220px; }
        .btn-library { background: #2563eb; color: white; text-decoration: none; padding: 10px 20px; border-radius: 20px; font-weight: 600; }
        .btn-admin { background: #1e293b; border: 1px solid #334155; color: #38bdf8; text-decoration: none; padding: 9px 15px; border-radius: 20px; font-weight: 600; }

        /* Gelişmiş Optimize Slider */
        .slider-container { width: 100%; position: relative; margin-bottom: 40px; margin-top: 20px; border-radius: 24px; overflow: hidden; height: 440px; box-shadow: 0 10px 30px rgba(0,0,0,0.5); }
        .slider-wrapper { display: flex; width: 100%; height: 100%; transition: transform 0.6s cubic-bezier(0.25, 1, 0.5, 1); }
        
        /* Fotoğrafların basık veya bozuk durmasını önleyen kritik ayarlar */
        .slide-item { min-width: 100%; height: 100%; background-size: cover; background-position: center center; background-repeat: no-repeat; display: flex; align-items: center; padding: 0 80px; box-sizing: border-box; position: relative; }
        
        /* Resimlerin üzerine şık koyu sinematik katman */
        .slide-item::before { content: ''; position: absolute; top: 0; left: 0; width: 100%; height: 100%; background: linear-gradient(90deg, rgba(11,15,25,0.95) 0%, rgba(11,15,25,0.6) 40%, rgba(11,15,25,0.1) 100%); z-index: 1; }
        
        .slide-content { position: relative; z-index: 2; max-width: 600px; }
        .badge-mode { background: #2563eb; padding: 6px 14px; border-radius: 20px; font-size: 11px; font-weight: bold; color: #ffffff; display: inline-block; margin-bottom: 20px; letter-spacing: 1px; box-shadow: 0 2px 8px rgba(37, 99, 235, 0.4); }
        .slide-content h1 { font-size: 52px; margin: 0 0 15px 0; font-weight: 800; color: #ffffff; text-shadow: 0 4px 12px rgba(0,0,0,0.6); letter-spacing: -0.5px; }
        .slide-content p { color: #cbd5e1; font-size: 16px; margin: 0 0 35px 0; line-height: 1.6; text-shadow: 0 2px 4px rgba(0,0,0,0.5); }
        .btn-slide-download { background: #2563eb; color: white; text-decoration: none; padding: 14px 36px; border-radius: 14px; font-weight: bold; display: inline-block; transition: all 0.2s ease; box-shadow: 0 4px 15px rgba(37, 99, 235, 0.4); }
        .btn-slide-download:hover { background: #1d4ed8; transform: translateY(-2px); box-shadow: 0 6px 20px rgba(37, 99, 235, 0.6); }

        /* Yön Okları */
        .slider-btn { position: absolute; top: 50%; transform: translateY(-50%); background: rgba(30, 41, 59, 0.6); border: 1px solid rgba(255,255,255,0.08); color: white; width: 48px; height: 48px; border-radius: 50%; font-size: 18px; cursor: pointer; z-index: 10; display: flex; align-items: center; justify-content: center; transition: all 0.2s; backdrop-filter: blur(8px); }
        .slider-btn:hover { background: #2563eb; border-color: #2563eb; color: white; }
        .slider-btn.prev { left: 25px; }
        .slider-btn.next { right: 25px; }

        /* Popüler Oyunlar Başlıkları */
        .section-title { font-size: 24px; font-weight: 700; margin-top: 40px; }
        .section-subtitle { color: #64748b; font-size: 14px; margin-bottom: 25px; }
        
        /* Yenilenen Modern Kart Grid Yapısı */
        .games-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(260px, 1fr)); gap: 24px; }
        .game-card { background: #151a26; border: 1px solid #1f2736; border-radius: 20px; overflow: hidden; display: flex; flex-direction: column; transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1); box-shadow: 0 4px 20px rgba(0,0,0,0.2); }
        
        /* Kartların Üzerine Gelindiğinde Parlama ve Yükselme Efekti */
        .game-card:hover { transform: translateY(-8px); border-color: #3b82f6; box-shadow: 0 12px 30px rgba(59, 130, 246, 0.2); }
        
        /* Fotoğraf Sığdırma Ayarı */
        .game-card img { width: 100%; height: 230px; object-fit: cover; object-position: center; border-bottom: 1px solid #1f2736; transition: transform 0.5s ease; }
        .game-card:hover img { transform: scale(1.03); }
        
        /* Detaylar & Buton Alanı */
        .game-details { padding: 20px; flex: 1; display: flex; flex-direction: column; justify-content: space-between; }
        .game-details h3 { margin: 0 0 8px 0; font-size: 18px; font-weight: 700; color: #ffffff; }
        
        /* WhatsApp Görselindeki gibi Kategori Tagı */
        .game-tag { display: inline-block; background: #1e293b; color: #94a3b8; font-size: 12px; padding: 4px 12px; border-radius: 12px; margin-bottom: 18px; font-weight: 500; width: fit-content; }
        
        /* Yenilenen İndir Buton Stili */
        .download-btn { display: block; text-align: center; padding: 12px; background: #2563eb; color: white; text-decoration: none; font-weight: 600; border-radius: 14px; transition: background 0.2s; font-size: 14px; }
        .download-btn:hover { background: #1d4ed8; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        
        <header class="navbar">
            <div class="brand-zone">
                <div class="brand-logo">🎮</div>
                <div class="brand-text">
                    <h2>GameStore</h2>
                    <span>Epic Oyun Merkezi</span>
                </div>
            </div>
            <ul class="nav-links">
                <li><a href="index.aspx" class="active">Anasayfa</a></li>
                <li><a href="iletisim.aspx">İletişim</a></li>
                <li><a href="Duyuru.aspx">Duyurular</a></li>
                <li><a href="İndir.aspx">İndir</a></li>
            </ul>
            <div class="search-auth">
                <input type="text" class="search-box" placeholder="Oyun ara..." />
                <a href="Admin.aspx" class="btn-admin">⚙️ Panel</a>
                <a href="index.aspx" class="btn-library">Kütüphane</a>
            </div>
        </header>

        <div class="slider-container">
            <button type="button" class="slider-btn prev" onclick="moveSlide(-1)">❮</button>
            <button type="button" class="slider-btn next" onclick="moveSlide(1)">❯</button>
            
            <div class="slider-wrapper" id="sliderWrapper">
                <asp:Repeater ID="rptSlider" runat="server">
                    <ItemTemplate>
                        <div class="slide-item" style="background-image: url('<%# Eval("Resim") %>');">
                            <div class="slide-content">
                                <span class="badge-mode">🔥 ÖNE ÇIKAN</span>
                                <h1><%# Eval("Baslik") %></h1>
                                <p><%# Eval("Aciklama") %></p>
                                <div class="slider-actions">
                                    <a href='<%# Eval("Link") %>' target="_blank" class="btn-slide-download">Hemen Oyna</a>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>

        <div class="section-title">Popüler Oyunlar</div>
        <div class="section-subtitle">En çok indirilenler ve en çok oynananlar</div>

        <div class="games-grid">
            <asp:Repeater ID="rptAnaSayfaOyunlar" runat="server">
                <ItemTemplate>
                    <div class="game-card">
                        <img src='<%# Eval("Resim") %>' alt="Oyun Resmi" onerror="this.src='https://placehold.co/300x230?text=Görsel+Yok';" />
                        <div class="game-details">
                            <div>
                                <h3><%# Eval("Ad") %></h3>
                                <div class="game-tag">Popüler</div>
                            </div>
                            <a href='<%# Eval("IndirmeLinki") %>' target="_blank" class="download-btn">İndir</a>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

    </form>

    <script>
        let currentIdx = 0;
        function moveSlide(direction) {
            const wrapper = document.getElementById('sliderWrapper');
            const totalSlides = wrapper.children.length;
            if (totalSlides === 0) return;

            currentIdx += direction;
            if (currentIdx >= totalSlides) { currentIdx = 0; }
            else if (currentIdx < 0) { currentIdx = totalSlides - 1; }

            wrapper.style.transform = `translateX(-${currentIdx * 100}%)`;
        }
     
        setInterval(() => moveSlide(1), 5000);
    </script>
</body>
</html>