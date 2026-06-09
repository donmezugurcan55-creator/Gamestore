<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>İletişim - GameStore</title>
    <link rel="stylesheet" href="Style.css">
</head>
<body class="contact-page">

    <header class="topbar">
        <div class="topbar-inner">
            <div class="brand">
                <div class="logo">🎮</div>
                <div class="brand-text">
                    <b>GameStore</b>
                    <span>Epic Oyun Merkezi</span>
                </div>
            </div>

           <nav class="nav">
   <a href="/index.aspx">Anasayfa</a>
   <a href="/Duyuru.aspx">Duyurular</a>
   <a href="/iletisim.aspx">İletişim</a>
    <a href="/İndir.aspx">İndir</a>
</nav>
        </div>
    </header>

    <main class="contact-wrapper">
        <div class="contact-container">
            <p class="contact-small">BİZE ULAŞ</p>
            <h1>İletişim</h1>
            <p class="contact-text">Soruların, önerilerin veya iş birliği tekliflerin için bize mesaj bırak.</p>

            <form action="https://formsubmit.co/ugurcandonmez7@gmail.com" method="POST">
                <input type="hidden" name="_captcha" value="false">
                <input type="hidden" name="_subject" value="GameStore Yeni Mesaj">
                <input type="hidden" name="_template" value="table">

                <input type="text" name="Ad" placeholder="Adınız" required>
                <input type="email" name="Email" placeholder="Email adresiniz" required>
                <textarea name="Mesaj" placeholder="Mesajınız" required></textarea>
                <button type="submit">Mesaj Gönder</button>
            </form>
        </div>
    </main>

</body>
</html>