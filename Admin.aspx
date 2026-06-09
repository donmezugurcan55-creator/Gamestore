<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Admin.aspx.cs" Inherits="WebApplication18.Admin" %>

<!DOCTYPE html>
<html lang="tr">
<head runat="server">
    <meta charset="UTF-8">
    <title>GameStore Gelişmiş Admin Paneli</title>
    <style>
        body{ margin:0; font-family: Arial, sans-serif; background:#0f172a; color:white; }
        .admin-container{ display:flex; }
        .sidebar{ width:240px; background:#020617; height:100vh; padding:20px; position: fixed; box-shadow: 4px 0 10px rgba(0,0,0,0.3); z-index: 999; }
        .sidebar h2 { font-size: 20px; border-bottom: 2px solid #1e293b; padding-bottom: 15px; margin-bottom: 20px; color: #38bdf8; }
        .sidebar ul{ list-style:none; padding:0; margin:0; }
        .sidebar li{ padding:0; cursor:pointer; border-radius:8px; transition:0.3s; margin-bottom:8px; display: flex; align-items: center; overflow: hidden; }
        .sidebar li:hover{ background:#1e293b; }
        .sidebar li a, .sidebar li span { display: flex; width: 100%; padding: 12px 15px; color: white; text-decoration: none; align-items: center; gap: 10px; user-select: none; font-size: 14px; }
        .nav-home { background: #1e293b; border: 1px solid #334155; font-weight: bold; margin-bottom: 25px !important; }
        .nav-home a { color: #22c55e !important; }
        .nav-home:hover { background: #22c55e !important; }
        .nav-home:hover a { color: white !important; }
        .content{ flex:1; padding:25px; margin-left: 280px; }
        .panel{ animation: fade 0.3s; }
        @keyframes fade{ from{opacity:0} to{opacity:1} }
        .myInput{ display:block; margin:10px 0; padding:10px; width:100%; max-width:400px; border:none; border-radius:6px; background:#1e293b; color:white; font-family:inherit; }
        .myTxtArea{ display:block; margin:10px 0; padding:10px; width:100%; max-width:400px; height:100px; border:none; border-radius:6px; background:#1e293b; color:white; font-family:inherit; resize:none; }
        .myBtn{ padding:10px 20px; background:#38bdf8; border:none; cursor:pointer; border-radius:6px; color:#0f172a; font-weight:bold; transition: 0.2s; }
        .myBtn:hover{ background:#0ea5e9; }
        .msg{ margin-top:10px; display:block; font-weight:bold; }
        .oyun-tablo { width: 100%; border-collapse: collapse; margin-top: 20px; background: #1e293b; border-radius: 8px; overflow: hidden; font-size: 14px; }
        .oyun-tablo th, .oyun-tablo td { padding: 12px; text-align: left; border-bottom: 1px solid #334155; }
        .oyun-tablo th { background: #020617; color: #38bdf8; }
        .game-img { width: 50px; height: 50px; object-fit: cover; border-radius: 6px; background: #334155; }
        .btn-link { color: #38bdf8; text-decoration: none; font-weight: bold; }
        .btn-link:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="admin-container">
            <aside class="sidebar">
                <h2>Farazi Panel 🎮</h2>
                <ul>
                    <li class="nav-home"><a href="index.aspx">🏠 Ana Sayfaya Git</a></li> 
                    <li onclick="show('dashboard')"><span>📊 Dashboard</span></li>
                    <li onclick="show('games')"><span>➕ Oyun Ekle</span></li>
                    <li onclick="show('list-games')"><span>📋 Oyunları Listele</span></li>
                    <li onclick="show('announcements')"><span>📢 Duyuru Yayınla</span></li>
                    <li onclick="show('messages')"><span>📩 İletişim Mesajları</span></li>
                </ul>
            </aside>

            <main class="content">
                <section id="dashboard" class="panel">
                    <h1>Yönetim Paneline Hoş Geldin 👋</h1>
                    <p>Oyunları, duyuruları ve gelen kullanıcı mesajlarını bu panel üzerinden kontrol edebilirsin.</p>
                </section>

                <section id="games" class="panel" style="display:none;">
                    <h1>Yeni Oyun Ekle</h1>
                    <asp:TextBox ID="txtAd" runat="server" placeholder="Oyun Adı" CssClass="myInput"></asp:TextBox>
                    <asp:TextBox ID="txtResim" runat="server" placeholder="Resim URL" CssClass="myInput"></asp:TextBox>
                    <asp:TextBox ID="txtLink" runat="server" placeholder="İndirme Linki" CssClass="myInput"></asp:TextBox>
                    
                    <asp:Button ID="btnYeniOyunKayit" runat="server" Text="Oyunu Veritabanına Kaydet" CssClass="myBtn" OnClick="OyunKaydetmeFonksiyonu" />
                    <asp:Label ID="lblDurum" runat="server" CssClass="msg"></asp:Label>
                </section>

                <section id="list-games" class="panel" style="display:none;">
                    <h1>Kayıtlı Oyunlar</h1>
                    <table class="oyun-tablo">
                        <thead>
                            <tr>
                                <th>Görsel</th>
                                <th>Oyun Adı</th>
                                <th>İndirme Linki</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptOyunlar" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td><img src='<%# Eval("Resim") %>' class="game-img" onerror="this.src='https://placehold.co/50x50?text=No+Image';" /></td>
                                        <td><strong><%# Eval("Ad") %></strong></td>
                                        <td><a href='<%# Eval("IndirmeLinki") %>' target="_blank" class="btn-link">Git / İndir</a></td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </section>

                <section id="announcements" class="panel" style="display:none;">
                    <h1>Yeni Duyuru Ekle</h1>
                    <asp:TextBox ID="txtDuyuruBaslik" runat="server" placeholder="Duyuru Başlığı" CssClass="myInput"></asp:TextBox>
                    <asp:TextBox ID="txtDuyuruIcerik" runat="server" TextMode="MultiLine" placeholder="Duyuru Metni..." CssClass="myTxtArea"></asp:TextBox>
                    
                    <asp:Button ID="btnDuyuruKaydet" runat="server" Text="Duyuruyu Yayınla" CssClass="myBtn" OnClick="DuyuruKaydetmeFonksiyonu" />
                    <asp:Label ID="lblDuyuruMesaj" runat="server" CssClass="msg"></asp:Label>

                    <h2 style="margin-top: 40px;">Geçmiş Duyurular</h2>
                    <table class="oyun-tablo">
                        <thead>
                            <tr>
                                <th>Başlık</th>
                                <th>Duyuru İçeriği</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptDuyurular" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td style="color: #38bdf8; font-weight: bold;"><%# Eval("Baslik") %></td>
                                        <td><%# Eval("Icerik") %></td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </section>

                <section id="messages" class="panel" style="display:none;">
                    <h1>Gelen İletişim Mesajları</h1>
                    <p>Kullanıcıların web sitenizdeki iletişim formundan gönderdiği mesajlar burada listelenir.</p>
                    <table class="oyun-tablo">
                        <thead>
                            <tr>
                                <th>Ad Soyad</th>
                                <th>E-Posta</th>
                                <th>Mesaj</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptMesajlar" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td style="font-weight: bold; color: #22c55e;"><%# Eval("AdSoyad") %></td>
                                        <td><%# Eval("Email") %></td>
                                        <td><%# Eval("Mesaj") %></td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </section>
            </main>
        </div>

        <script>
            function show(id) {
                document.querySelectorAll(".panel").forEach(p => p.style.display = "none");
                document.getElementById(id).style.display = "block";
                localStorage.setItem("activePanel", id);
            }
            window.onload = function () {
                let active = localStorage.getItem("activePanel") || "dashboard";
                if (active === 'nav-home') active = 'dashboard';
                show(active);
            }
        </script>
    </form>
</body>
</html>