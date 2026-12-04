using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebUygulamasıOdev
{
    public partial class ReceteOku : System.Web.UI.Page
    {
        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow && ((e.Row.RowState & DataControlRowState.Edit) > 0))
            {
                CheckBox verildiCheckBox = (CheckBox)e.Row.Cells[7].Controls[0];

                if (verildiCheckBox != null && verildiCheckBox.Checked)
                {
                    verildiCheckBox.Enabled = false;
                    verildiCheckBox.ForeColor = System.Drawing.Color.Red;
                    verildiCheckBox.Text = "Bunu Değiştiremessiniz !";
                }
            }
        }
    }
}