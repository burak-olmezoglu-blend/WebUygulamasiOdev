using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebUygulamasıOdev
{
    public partial class HastalikEkle : System.Web.UI.Page
    {
        protected void FormViewSqlDataSource_Inserted(object sender, SqlDataSourceStatusEventArgs e)
        {
            GridView1.DataBind();
        }
    }
}