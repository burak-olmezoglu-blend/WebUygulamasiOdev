using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebUygulamasıOdev
{
    public partial class GirisYap : System.Web.UI.Page
    {
        protected void GirisYapButton_Click(object sender, EventArgs e)
        {

            DataView sonuc = (((SqlDataSource)FormView1.FindControl("SqlDataSource")).Select(DataSourceSelectArguments.Empty)) as DataView;

            if (sonuc != null && sonuc.Count > 0)
            {

                DataRowView kullanici = sonuc[0];

                Session["KullaniciID"] = kullanici["KullaniciID"];
                Session["RolID"] = kullanici["RolID"];
                Session["AdiSoyadi"] = kullanici["Ad"] + " " + kullanici["Soyad"];

                MesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#2E8B57");
                MesajLabel.Text = "Giriş başarılı! Yönlendiriliyorsunuz...";

                Response.AddHeader("Refresh", "2;url=" + ResolveUrl("~/Yonlendirme.aspx"));
            }
            else
            {
                MesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#C0392B");
                MesajLabel.Text = "Kullanıcı adı, şifre veya rol hatalı!";
            }
        }
    }
}