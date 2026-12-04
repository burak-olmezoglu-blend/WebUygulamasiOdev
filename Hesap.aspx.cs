using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace WebUygulamasıOdev
{
    public partial class Hesap : System.Web.UI.Page
    {
        //protected void Page_Init(object sender, EventArgs e)
        //{
        //    if (Session["KullaniciID"] == null)
        //    {
        //        Response.Redirect("~/GirisYap.aspx");
        //    }
        //}

        protected void HesapFormView_DataBound(object sender, EventArgs e)
        {
            if (Session["RolID"] == null)
            {
                ((Label)HesapFormView.FindControl("EmptyLabel")).Text = "HATA ! Hesap Bilgileriniz Getirilemedi. Lütfen Giriş Yaptığınızdan Emin Olunuz. Sorun Devam Ederse Lütfen İletişime Geçiniz. <a href=" + ResolveUrl("~/GirisYap.aspx") + ">Giriş Yap</a>";
                GuncelleCheckBox.Enabled = false;
                GuncelleCheckBox.Font.Underline = false;
                GuncelleCheckBox.Font.Strikeout = true;
                return;
            }

            string rol = Session["RolID"].ToString();

            HesapFormView.FindControl("DogumTarihiTr").Visible = rol == "1";
            HesapFormView.FindControl("KanGrubuTr").Visible = rol == "1";
            HesapFormView.FindControl("AileHekimiTr").Visible = rol == "1";
            HesapFormView.FindControl("BransTr").Visible = rol == "2";
            HesapFormView.FindControl("BirimTr").Visible = rol == "3";
            HesapFormView.FindControl("EczaneAdiTr").Visible = rol == "4";
        }

        protected void GuncelleCheckBox_CheckedChanged(object sender, EventArgs e)
        {
            HesapFormView.Enabled = GuncelleCheckBox.Checked;

            ((LinkButton)HesapFormView.FindControl("UpdateButton")).Font.Strikeout = !HesapFormView.Enabled;
            ((LinkButton)HesapFormView.FindControl("UpdateButton")).Font.Underline = HesapFormView.Enabled;

            ((LinkButton)HesapFormView.FindControl("İptalButton")).Font.Strikeout = !HesapFormView.Enabled;
            ((LinkButton)HesapFormView.FindControl("İptalButton")).Font.Underline = HesapFormView.Enabled;

        }

        protected void İptalButton_Click(object sender, EventArgs e)
        {
            HesapFormView.Enabled = false;
            GuncelleCheckBox.Checked = false;

            HesapFormView.DataBind();

            MesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#B9770E");
            MesajLabel.Text = "Eski bilgileriniz korundu";
        }

        protected void HesapSqlDataSource_Updated(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                SqlException hata = e.Exception as SqlException;
                MesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#C0392B");

                if (hata != null && (hata.Number == 2627 || hata.Number == 2601))
                {
                    MesajLabel.Text = "Bu kullanıcı adı başka bir kullanıcıya ait.";
                }
                else
                {
                    MesajLabel.Text = "Güncelleme sırasında bir hata oluştu.";
                }
            }
            else if (e.AffectedRows == 0)
            {
                MesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#C0392B");
                MesajLabel.Text = "Bilgiler Güncellenmedi. Lütfen Daha Sonra Yeniden Deneyin.";
            }
            else
            {
                MesajLabel.ForeColor = System.Drawing.ColorTranslator.FromHtml("#2E8B57");
                MesajLabel.Text = "Bilgileriniz başarıyla güncellendi.";
                Session["AdSoyad"] = e.Command.Parameters["@Ad"].Value + " " + e.Command.Parameters["@Soyad"].Value;

                GuncelleCheckBox.Checked = false;
                HesapFormView.Enabled = false;
            }
        }


    }
}