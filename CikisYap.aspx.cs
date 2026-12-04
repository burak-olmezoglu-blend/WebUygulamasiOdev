using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebUygulamasıOdev
{
    public partial class CikisYap : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["KullaniciID"] != null)
            {
                Session.Clear();
                Session.Abandon();
                MesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#2E8B57");
                MesajLabel.Text = "Çıkış yapıldı. Ana sayfaya yönlendiriliyorsunuz.";
            }
            else
            {
                Session.Clear();
                Session.Abandon();
                MesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#B9770E");
                MesajLabel.Text = "Zaten çıkış yapılmış. Ana sayfaya yönlendiriliyorsunuz.";
            }

            Response.AddHeader("Refresh", "2;url=" + ResolveUrl("~/GirisYap.aspx"));
        }
    }
}