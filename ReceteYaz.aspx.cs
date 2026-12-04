using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebUygulamasıOdev
{
    public partial class ReceteYaz : System.Web.UI.Page
    {
        protected void DoktorIDValueLabel_Load(object sender, EventArgs e)
        {
            (sender as Label).Text = Session["KullaniciID"].ToString();
        }


        protected void ReceteYazFormViewSqlDataSource_Inserted(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                MesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#C0392B");
                MesajLabel.Text = "Hata Meydana Geldi. HATA KODU: " + e.Exception.ToString();
            }
            else if (e.AffectedRows == 0)
            {
                MesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#C0392B");
                MesajLabel.Text = "Reçete Eklenemedi.";
            }
            else
            {
                MesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#2E8B57");
                MesajLabel.Text = "Reçete başarıyla yazıldı.";
            }
        }
    }
}