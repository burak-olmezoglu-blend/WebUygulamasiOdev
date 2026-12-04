using System;

namespace WebUygulamasıOdev
{
    public partial class Yonlendirme : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["KullaniciID"] == null)
            {
                MesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#B9770E");
                MesajLabel.Text = "Giriş yapmanız gerekiyor! Giriş sayfasına yönlendiriliyorsunuz...";
                Response.AddHeader("Refresh", "2;url=" + ResolveUrl("~/GirisYap.aspx"));
            }
            else
            {
                //MesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#2E8B57");
                //MesajLabel.Text = "Giriş başarılı! Yönlendiriliyorsunuz...";

                var rol = Session["RolID"].ToString();

                switch (rol)
                {
                    case "1":
                        Response.AddHeader("Refresh", "0;url=" + ResolveUrl("~/HastaGiris.aspx"));
                        break;
                    case "2":
                        Response.AddHeader("Refresh", "0;url=" + ResolveUrl("~/DoktorGiris.aspx"));
                        break;
                    case "3":
                        Response.AddHeader("Refresh", "0;url=" + ResolveUrl("~/LaborantGiris.aspx"));
                        break;
                    case "4":
                        Response.AddHeader("Refresh", "0;url=" + ResolveUrl("~/EczaneGiris.aspx"));
                        break;
                    default:
                        MesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#C0392B");
                        MesajLabel.Text = "Geçersiz rol! Lütfen giriş yapın.";
                        Response.AddHeader("Refresh", "2;url=" + ResolveUrl("~/GirisYap.aspx"));
                        break;
                }
            }
        }
    }
}