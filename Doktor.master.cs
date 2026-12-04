using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebUygulamasıOdev
{
    public partial class Doktor : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["RolID"] == null || Session["RolID"].ToString() != "2")
            {
                Response.Redirect("Giris.aspx");
                return;
            }

            KarsilamaLabel.Text = "Hoşgeldiniz, " + Session["AdiSoyadi"].ToString();
        }
    }
}