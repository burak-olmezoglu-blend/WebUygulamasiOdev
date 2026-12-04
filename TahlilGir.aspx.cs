using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebUygulamasıOdev
{
    public partial class TahlilGir : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void TcTextBox_TextChanged(object sender, EventArgs e)
        {

            TextBox HastaVarMiTextBox = FormView1.FindControl("HastaVarMiTextBox") as TextBox;
            TextBox TahlilAdi = FormView1.FindControl("TahlilAdiTextBox") as TextBox;
            TextBox sonuc = FormView1.FindControl("SonucTextBox") as TextBox;
            LinkButton ekle = FormView1.FindControl("InsertButton") as LinkButton;
            LinkButton iptal = FormView1.FindControl("InsertCancelButton") as LinkButton;

            DataView cevap = (FormView1.FindControl("TcSorgulaSqlDataSource") as SqlDataSource).Select(DataSourceSelectArguments.Empty) as DataView;

            if (cevap != null && cevap.Count > 0)
            {
                HastaVarMiTextBox.Text = "Hasta bulundu.";
                TahlilAdi.Enabled = true;
                sonuc.Enabled = true;
                ekle.Enabled = true;
                iptal.Enabled = true;
            }
            else
            {
                HastaVarMiTextBox.Text = "Hasta bulunamadı.";
                TahlilAdi.Enabled = false;
                sonuc.Enabled = false;
                ekle.Enabled = false;
                iptal.Enabled = false;
            }
        }

        protected void TahlilGirFormViewSqlDataSource_Inserted(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                MesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#C0392B");
                MesajLabel.Text = "Tahlil Eklenirken Bir Hata Meydana Geldi Lütfen Daha Sonra Yeniden Deneyin ! HATA KODU: " + e.Exception.ToString();
            }
            else if (e.AffectedRows == 0)
            {
                MesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#C0392B");
                MesajLabel.Text = "Tahlil Eklenemedi. Bu TC ile kayıtlı hasta bulunamadı !";
            }
            else
            {
                MesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#2E8B57");
                MesajLabel.Text = "Tahlil Başarıyla Eklendi";
            }
        }
    }
}