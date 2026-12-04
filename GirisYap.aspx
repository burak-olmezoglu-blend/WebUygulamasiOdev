<%@ Page Title="" Language="C#" MasterPageFile="~/Giris.Master" AutoEventWireup="true" CodeBehind="GirisYap.aspx.cs" Inherits="WebUygulamasıOdev.GirisYap" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div align="center">

        <asp:Label ID="MesajLabel" runat="server" Font-Bold="True" Font-Size="Large"></asp:Label>

        <asp:FormView ID="FormView1" runat="server" BorderColor="#2A9D8F" BorderWidth="1px" CellPadding="4" HeaderText="Giriş Yap" DefaultMode="Insert">
            <FooterStyle BackColor="#2A9D8F" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#2A9D8F" Font-Bold="True" ForeColor="White" />
            <InsertItemTemplate>
                <table>
                    <tr>
                        <td>
                            <asp:Label ID="KullaniciAdiLabel" runat="server" Text="Kullanıcı Adı"></asp:Label>
                        </td>
                        <td>
                            <asp:TextBox ID="KullaniciAdiTextBox" runat="server"></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="KullaniciAdiRequiredFieldValidator" runat="server" ControlToValidate="KullaniciAdiTextBox" ForeColor="Red">Zorunlu Alan!</asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="SifreLabel" runat="server" Text="Şifre"></asp:Label>
                        </td>
                        <td>
                            <asp:TextBox ID="SifreTextBox" runat="server" TextMode="Password"></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="SifreRequiredFieldValidator" runat="server" ControlToValidate="SifreTextBox" ForeColor="Red">Zorunlu Alan!</asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td valign="top">
                            <asp:Label ID="RolLabel" runat="server" Text="Rol"></asp:Label>
                        </td>
                        <td>
                            <asp:RadioButtonList ID="RollerRadioButtonList" runat="server" DataSourceID="RadioButtonListSqlDataSource" DataTextField="RolAdi" DataValueField="RolID">
                            </asp:RadioButtonList>
                        </td>
                        <td valign="top">
                            <asp:RequiredFieldValidator ID="RolRequiredFieldValidator" runat="server" ControlToValidate="RollerRadioButtonList" ForeColor="Red">Zorunlu Alan!</asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td>&nbsp;</td>
                        <td align="right">
                            <asp:Button ID="GirisYapButton" runat="server" BackColor="#2A9D8F" ForeColor="White" OnClick="GirisYapButton_Click" Text="Giriş Yap" />
                        </td>
                        <td>&nbsp;</td>
                    </tr>
                    <tr>
                        <td colspan="3" align="center">
                            <asp:HyperLink ID="KayitOlHyperLink" runat="server" NavigateUrl="~/KayitOl.aspx">Üye değil misiniz? Kayıt olmak için tıklayın</asp:HyperLink>
                        </td>
                    </tr>
                </table>

                <asp:SqlDataSource ID="RadioButtonListSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" SelectCommand="SELECT * FROM [Roller]"></asp:SqlDataSource>

                <asp:SqlDataSource ID="SqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" SelectCommand="SELECT KullaniciID, Ad, Soyad, RolID FROM Kullanici WHERE KullaniciAdi = @KullaniciAdi AND Sifre = @Sifre AND RolID = @RolID">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="KullaniciAdiTextBox" Name="KullaniciAdi" PropertyName="Text" Type="String" />
                        <asp:ControlParameter ControlID="SifreTextBox" Name="Sifre" PropertyName="Text" Type="String" />
                        <asp:ControlParameter ControlID="RollerRadioButtonList" Name="RolID" PropertyName="SelectedValue" Type="Int32" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </InsertItemTemplate>
            <RowStyle BackColor="White" ForeColor="#264653" />
        </asp:FormView>
    </div>
</asp:Content>
