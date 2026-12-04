using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebUygulamasıOdev
{
    public partial class KayitOl : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                Validate();
            }
        }
        protected void RolDropDownList_SelectedIndexChanged(object sender, EventArgs e)
        {
            string rol = ((DropDownList)sender).SelectedValue;

            FormView1.FindControl("DogumTarihiSatir").Visible = rol == "1";
            FormView1.FindControl("KanGrubuSatir").Visible = rol == "1";
            FormView1.FindControl("AileHekimiSatir").Visible = rol == "1";
            FormView1.FindControl("BransSatir").Visible = rol == "2";
            FormView1.FindControl("BirimSatir").Visible = rol == "3";
            FormView1.FindControl("EczaneAdiSatir").Visible = rol == "4";
        }

        protected void FormViewSqlDataSource_Inserted(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                MesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#C0392B");

                e.ExceptionHandled = true;

                SqlException hata = e.Exception as SqlException;
                if (hata != null && (hata.Number == 2627 || hata.Number == 2601))
                {
                    MesajLabel.Text = "Bu T.C veya kullanıcı adı zaten kayıtlı, kayıt eklenmedi.";
                }
                else
                {
                    MesajLabel.Text = "Kayıt sırasında bir hata oluştu, lütfen tekrar deneyin." + e.Exception.Message;
                }
            }
            else if (e.AffectedRows == 0)
            {
                MesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#C0392B");
                MesajLabel.Text = "Kayıt Eklenemedi.";
            }
            else
            {
                MesajLabel.Text = "";
                MesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#2E8B57");
                MesajLabel.Text = "Kayıt başarılı! Giriş sayfasına yönlendiriliyorsunuz...";
                Response.AddHeader("Refresh", "2;url=" + ResolveUrl("~/GirisYap.aspx"));
            }
        }

        protected void TCTextBox_TextChanged(object sender, EventArgs e)
        {
            SqlDataSource kaynak = FormView1.FindControl("TcSorguSqlDataSource") as SqlDataSource;

            TextBox tcTextBox = FormView1.FindControl("TCTextBox") as TextBox;
            Button kayitOlButon = FormView1.FindControl("KayitOlButton") as Button;
            Label tcMesajLabel = FormView1.FindControl("TcMesajLabel") as Label;

            if (tcTextBox.Text.Length < 11)
            {
                if (tcTextBox.Text.Length != 0)
                {
                    tcMesajLabel.ForeColor = System.Drawing.Color.Red;
                    tcMesajLabel.Text = "Geçerli Bir TC Girin Lütfen";
                }
                else
                {
                    tcMesajLabel.Text = "";
                }

                kayitOlButon.Enabled = false;
                return;
            }

            DataView cevap = kaynak.Select(DataSourceSelectArguments.Empty) as DataView;
            if (cevap != null && cevap.Count != 0)
            {
                kayitOlButon.Enabled = false;
                tcMesajLabel.ForeColor = System.Drawing.Color.Red;
                tcMesajLabel.Text = "Bu TC İle Zaten Bir Kullanıcı Kayıtlı !";
            }
            else
            {
                kayitOlButon.Enabled = true;
                tcMesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#2E8B57");
                tcMesajLabel.Text = "Bu TC İle Kayıt Olunabilir";
            }
        }

        protected void KullaniciAdiTextBox_TextChanged(object sender, EventArgs e)
        {
            SqlDataSource kaynak = FormView1.FindControl("KullaniciAdiSorguSqlDataSource") as SqlDataSource;

            Button kayitOlButon = FormView1.FindControl("KayitOlButton") as Button;
            Label kullaniciAdiMesajLabel = FormView1.FindControl("KullaniciAdiMesajLabel") as Label;
            TextBox kullaniciAdiTextBox = FormView1.FindControl("KullaniciAdiTextBox") as TextBox;

            if (kullaniciAdiTextBox.Text.Length == 0)
            {
                kullaniciAdiMesajLabel.Text = "";
                return;
            }

            DataView cevap = kaynak.Select(DataSourceSelectArguments.Empty) as DataView;

            if (cevap != null && cevap.Count != 0)
            {
                kayitOlButon.Enabled = false;
                kullaniciAdiMesajLabel.ForeColor = System.Drawing.Color.Red;
                kullaniciAdiMesajLabel.Text = "Bu KullaniciAdi İle Zaten Bir Kullanıcı Kayıtlı !";
            }
            else
            {
                kayitOlButon.Enabled = true;
                kullaniciAdiMesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#2E8B57");
                kullaniciAdiMesajLabel.Text = "Bu Kullanıcı Adı Alınabilir";
            }
        }


    }
}