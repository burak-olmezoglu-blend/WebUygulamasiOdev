using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebUygulamasıOdev
{
    public partial class IlacEkle : System.Web.UI.Page
    {
        protected void IlacEkleFormView_ItemInserted(object sender, FormViewInsertedEventArgs e)
        {
            GridView1.DataBind();
        }
    }
}