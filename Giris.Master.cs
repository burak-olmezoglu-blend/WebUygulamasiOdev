using System;

namespace WebUygulamasıOdev
{
    public partial class Giris : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["KullaniciID"] != null)
            {
                GirisYapHyperLink.Visible = false;
                KayitOlHyperLink.Visible = false;
                CikisYapHyperLink.Visible = true;

                HesapHyperLink.Visible = true;
                HesapHyperLink.Text = "Hesap (" + Session["AdiSoyadi"] + ")";

                RolHyperLink.Visible = true;
            }
            else
            {
                GirisYapHyperLink.Visible = true;
                KayitOlHyperLink.Visible = true;
                CikisYapHyperLink.Visible = false;

                HesapHyperLink.Text = "Hesap";
                HesapHyperLink.Visible = false;

                RolHyperLink.Visible = false;
            }
        }
    }
}