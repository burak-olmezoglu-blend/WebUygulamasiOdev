<%@ Page Title="" Language="C#" MasterPageFile="~/Giris.Master" AutoEventWireup="true" CodeBehind="KayitOl.aspx.cs" Inherits="WebUygulamasıOdev.KayitOl" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style2 {
            height: 22px;
        }

        .auto-style38 {
            height: 80px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div align="center">
        <asp:Label ID="MesajLabel" runat="server" Font-Bold="True" Font-Size="Large"></asp:Label>
    </div>
    <asp:FormView ID="FormView1" runat="server" DataSourceID="FormViewSqlDataSource" DefaultMode="Insert" EmptyDataText="boş data" CellPadding="4" ForeColor="#333333" BorderColor="#2A9D8F" BorderWidth="1px" HeaderText="Kayıt Ol" HorizontalAlign="Center">
        <EditRowStyle BackColor="White" ForeColor="#264653" />
        <EmptyDataRowStyle BackColor="#FDECEA" ForeColor="#C0392B" />
        <FooterStyle BackColor="#2A9D8F" Font-Bold="True" ForeColor="White" />
        <HeaderStyle BackColor="#2A9D8F" Font-Bold="True" ForeColor="White" HorizontalAlign="Center" VerticalAlign="Middle" />
        <InsertItemTemplate>
            <table>
                <tr>
                    <td width="140">
                        <asp:Label ID="YildizLabel6" runat="server" ForeColor="#990000" Text="*"></asp:Label>
                        <asp:Label ID="RolLabel" runat="server" Text="Rol"></asp:Label>
                    </td>
                    <td width="220">
                        <asp:DropDownList ID="RolDropDownList" runat="server" Width="200px" AppendDataBoundItems="True" AutoPostBack="True" CausesValidation="False" DataSourceID="RolDropDownListSqlDataSource" DataTextField="RolAdi" DataValueField="RolID" SelectedValue='<%# Bind("RolID") %>' OnSelectedIndexChanged="RolDropDownList_SelectedIndexChanged">
                            <asp:ListItem Value="-1">-- Rol Seçiniz --</asp:ListItem>
                        </asp:DropDownList>
                        <asp:SqlDataSource ID="RolDropDownListSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" ProviderName="<%$ ConnectionStrings:HastaBilgiDBConnectionString.ProviderName %>" SelectCommand="SELECT * FROM [Roller]"></asp:SqlDataSource>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RolRequiredFieldValidator" runat="server" ControlToValidate="RolDropDownList" Display="Dynamic" ErrorMessage="Rol kısmı boş bırakılamaz !" ForeColor="Red" InitialValue="-1">Bu alan boş bırakılamaz !</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="YildizLabel1" runat="server" ForeColor="#990000" Text="*"></asp:Label>
                        <asp:Label ID="TCLabel" runat="server" Text="T.C"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TCTextBox" runat="server" Width="200px" MaxLength="11" Text='<%# Bind("TC") %>' AutoPostBack="True" OnTextChanged="TCTextBox_TextChanged"></asp:TextBox>
                        <asp:SqlDataSource ID="TcSorguSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" SelectCommand="SELECT KullaniciAdi FROM Kullanici WHERE (TC = @TC)">
                            <SelectParameters>
                                <asp:ControlParameter ControlID="TCTextBox" Name="TC" PropertyName="Text" Type="String" />
                            </SelectParameters>
                        </asp:SqlDataSource>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="TCRequiredFieldValidator" runat="server" ControlToValidate="TCTextBox" Display="Dynamic" ErrorMessage="T.C kısmı boş bırakılamaz !" ForeColor="Red" SetFocusOnError="True">Bu alan boş bırakılamaz !</asp:RequiredFieldValidator>
                        <asp:Label ID="TcMesajLabel" runat="server" Font-Bold="True"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="YildizLabel2" runat="server" ForeColor="#990000" Text="*"></asp:Label>
                        <asp:Label ID="AdLabel" runat="server" Text="Ad"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="AdTextBox" runat="server" Width="200px" Text='<%# Bind("Ad") %>'></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="AdRequiredFieldValidator" runat="server" ControlToValidate="AdTextBox" Display="Dynamic" ErrorMessage="Ad kısmı boş bırakılamaz !" ForeColor="Red" SetFocusOnError="True">Bu alan boş bırakılamaz !</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="YildizLabel3" runat="server" ForeColor="#990000" Text="*"></asp:Label>
                        <asp:Label ID="SoyadLabel" runat="server" Text="Soyad"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="SoyadTextBox" runat="server" Width="200px" Text='<%# Bind("Soyad") %>'></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="SoyadRequiredFieldValidator" runat="server" ControlToValidate="SoyadTextBox" Display="Dynamic" ErrorMessage="Soyad kısmı boş bırakılamaz !" ForeColor="Red" SetFocusOnError="True">Bu alan boş bırakılamaz !</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="TelefonLabel" runat="server" Text="Telefon"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TelefonTextBox" runat="server" Width="200px" TextMode="Phone" Text='<%# Bind("Telefon") %>'></asp:TextBox>
                    </td>
                    <td></td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="YildizLabel7" runat="server" ForeColor="#990000" Text="*"></asp:Label>
                        <asp:Label ID="KullaniciAdiLabel" runat="server" Text="Kullanıcı Adı"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="KullaniciAdiTextBox" runat="server" Width="200px" Text='<%# Bind("KullaniciAdi") %>' AutoPostBack="True" OnTextChanged="KullaniciAdiTextBox_TextChanged"></asp:TextBox>
                        <asp:SqlDataSource ID="KullaniciAdiSorguSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" SelectCommand="SELECT KullaniciAdi FROM Kullanici WHERE (KullaniciAdi = @KullaniciAdi)">
                            <SelectParameters>
                                <asp:ControlParameter ControlID="KullaniciAdiTextBox" Name="KullaniciAdi" PropertyName="Text" Type="String" />
                            </SelectParameters>
                        </asp:SqlDataSource>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="KullaniciAdiRequiredFieldValidator" runat="server" ControlToValidate="KullaniciAdiTextBox" Display="Dynamic" ErrorMessage="Kullanıcı adı kısmı boş bırakılamaz !" ForeColor="Red" SetFocusOnError="True">Bu alan boş bırakılamaz !</asp:RequiredFieldValidator>
                        <asp:Label ID="KullaniciAdiMesajLabel" runat="server" Font-Bold="True"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="YildizLabel4" runat="server" ForeColor="#990000" Text="*"></asp:Label>
                        <asp:Label ID="SifreLabel" runat="server" Text="Şifre"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="SifreTextBox" runat="server" Width="200px" TextMode="Password" Text='<%# Bind("Sifre") %>'></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="SifreRequiredFieldValidator" runat="server" ControlToValidate="SifreTextBox" Display="Dynamic" ErrorMessage="Şifre kısmı boş bırakılamaz !" ForeColor="Red" SetFocusOnError="True">Bu alan boş bırakılamaz !</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="YildizLabel5" runat="server" ForeColor="#990000" Text="*"></asp:Label>
                        <asp:Label ID="SifreTekrarLabel" runat="server" Text="Şifre Tekrar"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="SifreTekrarTextBox" runat="server" Width="200px" TextMode="Password"></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="SifreTekrarRequiredFieldValidator" runat="server" ControlToValidate="SifreTekrarTextBox" Display="Dynamic" ErrorMessage="Şifre tekrar kısmı boş bırakılamaz !" ForeColor="Red" SetFocusOnError="True">Bu alan boş bırakılamaz !</asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="SifreTekrarCompareValidator" runat="server" ControlToCompare="SifreTextBox" ControlToValidate="SifreTekrarTextBox" Display="Dynamic" ErrorMessage="Şifre tekrar ile şifre kısmındaki şifreler aynı olmalıdır!" ForeColor="Red" SetFocusOnError="True">İki şifre aynı değil !</asp:CompareValidator>
                    </td>
                </tr>
                <tr>
                    <td colspan="3">
                        <hr />
                    </td>
                    <td></td>
                    <td></td>
                </tr>
                <tr id="BransSatir" runat="server" visible="false">
                    <td>
                        <asp:Label ID="BransYildizLabel" runat="server" ForeColor="#990000" Text="*"></asp:Label>
                        <asp:Label ID="BransLabel" runat="server" Text="Branş"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="BransTextBox" runat="server" Width="200px" Text='<%# Bind("Brans") %>'></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="BransRequiredFieldValidator" runat="server" ControlToValidate="BransTextBox" Display="Dynamic" ErrorMessage="Branş kısmı boş bırakılamaz !" ForeColor="Red" SetFocusOnError="True">Bu alan boş bırakılamaz !</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr id="BirimSatir" runat="server" visible="false">
                    <td>
                        <asp:Label ID="BirimYildizLabel" runat="server" ForeColor="#990000" Text="*"></asp:Label>
                        <asp:Label ID="BirimLabel" runat="server" Text="Birim"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="BirimTextBox" runat="server" Width="200px" Text='<%# Bind("Birim") %>'></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="BirimRequiredFieldValidator" runat="server" ControlToValidate="BirimTextBox" Display="Dynamic" ErrorMessage="Birim kısmı boş bırakılamaz !" ForeColor="Red" SetFocusOnError="True">Bu alan boş bırakılamaz !</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr id="EczaneAdiSatir" runat="server" visible="false">
                    <td>
                        <asp:Label ID="EczaneAdiYildizLabel" runat="server" ForeColor="#990000" Text="*"></asp:Label>
                        <asp:Label ID="EczaneAdiLabel" runat="server" Text="Eczane Adı"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="EczaneAdiTextBox" runat="server" Width="200px" Text='<%# Bind("EczaneAdi") %>'></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="EczaneAdiRequiredFieldValidator" runat="server" ControlToValidate="EczaneAdiTextBox" Display="Dynamic" ErrorMessage="Eczane adı kısmı boş bırakılamaz !" ForeColor="Red" SetFocusOnError="True">Bu alan boş bırakılamaz !</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr id="DogumTarihiSatir" runat="server" visible="false">
                    <td>
                        <asp:Label ID="DogumTarihiYildizLabel" runat="server" ForeColor="#990000" Text="*"></asp:Label>
                        <asp:Label ID="DogumTarihiLabel" runat="server" Text="Doğum tarihi"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="DogumTarihiTextBox" runat="server" Width="200px" TextMode="Date" Text='<%# Bind("DogumTarihi") %>'></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="DogumTarihiRequiredFieldValidator" runat="server" ControlToValidate="DogumTarihiTextBox" Display="Dynamic" ErrorMessage="Doğum tarihi kısmı boş bırakılamaz !" ForeColor="Red" SetFocusOnError="True">Bu alan boş bırakılamaz !</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr id="KanGrubuSatir" runat="server" visible="false">
                    <td>
                        <asp:Label ID="KanGrubuYildizLabel" runat="server" ForeColor="#990000" Text="*"></asp:Label>
                        <asp:Label ID="KanGrubuLabel" runat="server" Text="Kan Grubu"></asp:Label>
                    </td>
                    <td>
                        <asp:DropDownList ID="KanGrubuDropDownList" runat="server" Width="200px" SelectedValue='<%# Bind("KanGrubu") %>'>
                            <asp:ListItem Selected="True" Value="-1">-- Kan Grubu Seçiniz --</asp:ListItem>
                            <asp:ListItem Value="AB+">AB Rh (+)</asp:ListItem>
                            <asp:ListItem Value="AB-">AB Rh (-)</asp:ListItem>
                            <asp:ListItem Value="A+">A Rh (+)</asp:ListItem>
                            <asp:ListItem Value="A-">A Rh (-)</asp:ListItem>
                            <asp:ListItem Value="B+">B Rh (+)</asp:ListItem>
                            <asp:ListItem Value="B-">B Rh (-)</asp:ListItem>
                            <asp:ListItem Value="0+">0 Rh (+)</asp:ListItem>
                            <asp:ListItem Value="0-">0 Rh (-)</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="KanGrubuRequiredFieldValidator" runat="server" ControlToValidate="KanGrubuDropDownList" Display="Dynamic" ErrorMessage="Kan grubu kısmı boş bırakılamaz !" ForeColor="Red" InitialValue="-1" SetFocusOnError="True">Bu alan boş bırakılamaz !</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr id="AileHekimiSatir" runat="server" visible="false">
                    <td>
                        <asp:Label ID="AileHekimiYildizLabel" runat="server" ForeColor="#990000" Text="*"></asp:Label>
                        <asp:Label ID="AileHekimiLabel" runat="server" Text="Aile Hekimi"></asp:Label>
                    </td>
                    <td>
                        <asp:DropDownList ID="AileHekimiDropDownList" runat="server" Width="200px" AppendDataBoundItems="True" DataSourceID="DoktorSqlDataSource" DataTextField="AdSoyad" DataValueField="DoktorID" SelectedValue='<%# Bind("DoktorID") %>'>
                            <asp:ListItem Selected="True" Value="-1">-- Aile Hekimi Seçiniz --</asp:ListItem>
                        </asp:DropDownList>
                        <asp:SqlDataSource ID="DoktorSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" SelectCommand="SELECT d.DoktorID, k.Ad + N' ' + k.Soyad + N' - ' + d.Brans AS AdSoyad FROM Doktor AS d INNER JOIN Kullanici AS k ON k.KullaniciID = d.DoktorID"></asp:SqlDataSource>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="AileHekimiRequiredFieldValidator" runat="server" ControlToValidate="AileHekimiDropDownList" Display="Dynamic" ErrorMessage="Doktor kısmı boş bırakılamaz !" ForeColor="Red" InitialValue="-1" SetFocusOnError="True">Bu alan boş bırakılamaz !</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td></td>
                    <td align="right">
                        <asp:Button ID="KayitOlButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Kayıt Ol" BackColor="#2A9D8F" ForeColor="White" />
                    </td>
                    <td></td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <asp:ValidationSummary ID="ValidationSummary" runat="server" HeaderText="Kayıt Olmak İçin Önce Bu Hataları Giderin" BorderColor="#2A9D8F" BorderWidth="1px" />
                    </td>
                    <td></td>
                </tr>
            </table>
            <br />
            &nbsp;
        </InsertItemTemplate>
        <InsertRowStyle BackColor="White" ForeColor="#264653" />
        <PagerStyle BackColor="#FFCC66" ForeColor="#333333" HorizontalAlign="Center" />
        <RowStyle BackColor="White" ForeColor="#333333" />
    </asp:FormView>
    <asp:SqlDataSource ID="FormViewSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" InsertCommand="KayitOl" InsertCommandType="StoredProcedure" SelectCommand="SELECT * FROM [Kullanici]" OnInserted="FormViewSqlDataSource_Inserted">
        <InsertParameters>
            <asp:Parameter Name="TC" Type="String" />
            <asp:Parameter Name="Ad" Type="String" />
            <asp:Parameter Name="Soyad" Type="String" />
            <asp:Parameter Name="Telefon" Type="String" />
            <asp:Parameter Name="KullaniciAdi" Type="String" />
            <asp:Parameter Name="Sifre" Type="String" />
            <asp:Parameter Name="RolID" Type="Int32" />
            <asp:Parameter DbType="Date" Name="DogumTarihi" />
            <asp:Parameter Name="KanGrubu" Type="String" />
            <asp:Parameter Name="DoktorID" Type="Int32" />
            <asp:Parameter Name="Brans" Type="String" />
            <asp:Parameter Name="Birim" Type="String" />
            <asp:Parameter Name="EczaneAdi" Type="String" />
        </InsertParameters>
    </asp:SqlDataSource>
</asp:Content>
