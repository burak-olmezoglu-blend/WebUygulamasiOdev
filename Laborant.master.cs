using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebUygulamasıOdev
{
    public partial class Laborant : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            int rol = (int)Session["KullaniciID"];

            if (Session["RolID"] == null || Session["RolID"].ToString() != "3")
            {
                Response.Redirect("Giris.aspx");
                return;
            }


            KarsilamaLabel.Text = Session["AdiSoyadi"].ToString() + " Hoşgeldiniz.";
        }
    }
}