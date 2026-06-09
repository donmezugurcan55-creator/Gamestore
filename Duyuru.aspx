<%@ Page Language="C#" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>GameStore - Duyurular</title>

    <style>
        body {
            background: #0f172a;
            color: white;
            font-family: Arial;
            margin: 0;
            padding: 40px;
        }

        h1 {
            margin-bottom: 30px;
        }

        .grid {
            display: grid;
            grid-template-columns: repeat(3,1fr);
            gap: 20px;
        }

        .card {
            background: #020617;
            padding: 20px;
            border-radius: 10px;
            border: 1px solid #1e293b;
            transition: 0.3s;
        }

        .card:hover {
            transform: scale(1.03);
            background: #1e293b;
        }

        .card h3 {
            color: #6366f1;
            margin-bottom: 10px;
        }

        .card p {
            color: #cbd5f5;
            font-size: 14px;
        }

        .date {
            font-size: 12px;
            color: #94a3b8;
            margin-top: 10px;
            display: block;
        }
    </style>

</head>

<body>

<h1>📢 GameStore Duyurular</h1>

<div class="grid">

<%
try
{
    string baglanti = "Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=Duyuru;Integrated Security=True";

    using (SqlConnection conn = new SqlConnection(baglanti))
    {
        conn.Open();

        using (SqlCommand cmd = new SqlCommand("SELECT * FROM dbo.Table_1 ORDER BY Tarih DESC", conn))
        {
            using (SqlDataReader dr = cmd.ExecuteReader())
            {
                if (!dr.HasRows)
                {
                    Response.Write("<p>Hiç duyuru yok.</p>");
                }

                while (dr.Read())
                {
%>

<div class="card">
    <h3><%= dr["Baslik"] %></h3>
    <p><%= dr["Icerik"] %></p>
    <span class="date">
        <%= Convert.ToDateTime(dr["Tarih"]).ToString("dd.MM.yyyy HH:mm") %>
    </span>
</div>

<%
                }
            }
        }
    }
}
catch(Exception ex)
{
%>
<div style="color:red">
    HATA: <%= ex.Message %>
</div>
<%
}
%>

</div>

</body>
</html>