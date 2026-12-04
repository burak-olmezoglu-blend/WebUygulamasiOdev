<%@ Page Title="" Language="C#" MasterPageFile="~/Giris.Master" AutoEventWireup="true" CodeBehind="Hesap.aspx.cs" Inherits="WebUygulamasıOdev.Hesap" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div align="center">
        <asp:Label ID="MesajLabel" runat="server" Font-Bold="True"></asp:Label>
        <asp:FormView ID="HesapFormView" runat="server" CellPadding="4" DataKeyNames="KullaniciID" DataSourceID="HesapSqlDataSource" DefaultMode="Edit" ForeColor="#333333" HeaderText="Hesap Bilgilerim" OnDataBound="HesapFormView_DataBound" HorizontalAlign="Center" Enabled="False" BorderColor="#2A9D8F" BorderWidth="1px">
            <EditItemTemplate>
                <table>
                    <tr>
                        <td width="110">
                            <asp:Label ID="KullaniciIDLabel1" runat="server" Text="Kullanıcı ID"></asp:Label>
                        </td>
                        <td width="200">
                            <asp:Label ID="KullaniciIDLabel2" runat="server" Text='<%# Eval("KullaniciID") %>'></asp:Label>
                        </td>
                        <td></td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="TcLabel" runat="server" Text="T.C"></asp:Label>
                        </td>
                        <td>
                            <asp:TextBox ID="TcTextBox" runat="server" Width="180px" ReadOnly="True" Text='<%# Eval("TC") %>'></asp:TextBox>
                        </td>
                        <td></td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="AdLabel" runat="server" Text="Ad"></asp:Label>
                        </td>
                        <td>
                            <asp:TextBox ID="AdTextBox" runat="server" Width="180px" Text='<%# Bind("Ad") %>'></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="AdRequiredFieldValidator" runat="server" ControlToValidate="AdTextBox" Display="Dynamic" ForeColor="Red">Zorunlu Alan !</asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="SoyadLabel" runat="server" Text="Soyad"></asp:Label>
                        </td>
                        <td>
                            <asp:TextBox ID="SoyadTextBox" runat="server" Width="180px" Text='<%# Bind("Soyad") %>'></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="SoyadRequiredFieldValidator" runat="server" ControlToValidate="SoyadTextBox" Display="Dynamic" ForeColor="Red">Zorunlu Alan !</asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="TelefonLabel" runat="server" Text="Telefon"></asp:Label>
                        </td>
                        <td>
                            <asp:TextBox ID="TelefonTextBox" runat="server" Width="180px" MaxLength="11" TextMode="Phone" Text='<%# Bind("Telefon") %>' oninput="this.value = this.value.replace(/[^0-9]/g, '')"></asp:TextBox>
                        </td>
                        <td></td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="KullaniciAdiLabel" runat="server" Text="Kullanıcı Adı"></asp:Label>
                        </td>
                        <td>
                            <asp:TextBox ID="KullaniciAdiTextBox" runat="server" Width="180px" Text='<%# Bind("KullaniciAdi") %>'></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="KullaniciAdiRequiredFieldValidator" runat="server" ControlToValidate="KullaniciAdiTextBox" Display="Dynamic" ForeColor="Red">Zorunlu Alan !</asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="SifreLabel" runat="server" Text="Şifre"></asp:Label>
                        </td>
                        <td>
                            <asp:TextBox ID="SifreTextBox" runat="server" Width="180px" Text='<%# Bind("Sifre") %>'></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="SifreRequiredFieldValidator" runat="server" ControlToValidate="SifreTextBox" Display="Dynamic" ForeColor="Red">Zorunlu Alan !</asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="RolLabel" runat="server" Text="Rol"></asp:Label>
                        </td>
                        <td>
                            <asp:TextBox ID="RolTextBox" runat="server" Width="180px" ReadOnly="True" Text='<%# Eval("RolAdi") %>'></asp:TextBox>
                        </td>
                        <td></td>
                    </tr>
                    <tr id="BransTr" runat="server" visible="false">
                        <td>
                            <asp:Label ID="BransLabel" runat="server" Text="Branş"></asp:Label>
                        </td>
                        <td>
                            <asp:TextBox ID="BransTextBox" runat="server" Width="180px" Text='<%# Bind("Brans") %>'></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="BransRequiredFieldValidator" runat="server" ControlToValidate="BransTextBox" Display="Dynamic" ForeColor="Red">Zorunlu Alan !</asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr id="EczaneAdiTr" runat="server" visible="false">
                        <td>
                            <asp:Label ID="EczaneAdiLabel" runat="server" Text="Eczane Adı"></asp:Label>
                        </td>
                        <td>
                            <asp:TextBox ID="EczaneAdiTextBox" runat="server" Width="180px" Text='<%# Bind("EczaneAdi") %>'></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="EczaneAdiRequiredFieldValidator" runat="server" ControlToValidate="EczaneAdiTextBox" Display="Dynamic" ForeColor="Red">Zorunlu Alan !</asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr id="BirimTr" runat="server" visible="false">
                        <td>
                            <asp:Label ID="BirimLabel" runat="server" Text="Birim"></asp:Label>
                        </td>
                        <td>
                            <asp:TextBox ID="BirimTextBox" runat="server" Width="180px" Text='<%# Bind("Birim") %>'></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="BirimRequiredFieldValidator" runat="server" ControlToValidate="BirimTextBox" Display="Dynamic" ForeColor="Red">Zorunlu Alan !</asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr id="DogumTarihiTr" runat="server" visible="false">
                        <td>
                            <asp:Label ID="DogumTarihiLabel" runat="server" Text="Doğum Tarihi"></asp:Label>
                        </td>
                        <td>
                            <asp:TextBox ID="DogumTarihiTextBox" runat="server" Width="180px" ReadOnly="True" Text='<%# Eval("DogumTarihi", "{0:dd.MM.yyyy}") %>'></asp:TextBox>
                        </td>
                        <td></td>
                    </tr>
                    <tr id="KanGrubuTr" runat="server" visible="false">
                        <td>
                            <asp:Label ID="KanGrubuLabel" runat="server" Text="Kan Grubu"></asp:Label>
                        </td>
                        <td>
                            <asp:TextBox ID="KanGrubuTextBox" runat="server" Width="180px" ReadOnly="True" Text='<%# Eval("KanGrubu") %>'></asp:TextBox>
                        </td>
                        <td></td>
                    </tr>
                    <tr id="AileHekimiTr" runat="server" visible="false">
                        <td>
                            <asp:Label ID="AileHekimiLabel" runat="server" Text="Aile Hekimi"></asp:Label>
                        </td>
                        <td>
                            <asp:TextBox ID="AileHekimiTextBox" runat="server" Width="180px" ReadOnly="True" Text='<%# Eval("AileHekimi") %>'></asp:TextBox>
                        </td>
                        <td></td>
                    </tr>
                </table>
                <br />
            </EditItemTemplate>
            <EmptyDataRowStyle BackColor="#FDECEA" ForeColor="#C0392B" />
            <EmptyDataTemplate>
                <asp:Label ID="EmptyLabel" runat="server" Font-Bold="True" Font-Size="X-Large" ForeColor="Red" Text="Hata Oldu"></asp:Label>
            </EmptyDataTemplate>
            <FooterStyle BackColor="#2A9D8F" Font-Bold="True" ForeColor="White" />
            <FooterTemplate>
                <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Güncelle" Font-Bold="True" Font-Italic="True" Font-Strikeout="True" Font-Underline="False" ForeColor="White" />
                &nbsp;
                <asp:LinkButton ID="İptalButton" runat="server" OnClick="İptalButton_Click" Font-Bold="True" Font-Italic="True" Font-Strikeout="True" Font-Underline="False" ForeColor="White" CausesValidation="False">İptal Et</asp:LinkButton>
            </FooterTemplate>
            <HeaderStyle BackColor="#2A9D8F" Font-Bold="True" ForeColor="White" HorizontalAlign="Center" VerticalAlign="Middle"  />
            <RowStyle BackColor="White" ForeColor="#264653" />
        </asp:FormView>
        <asp:CheckBox ID="GuncelleCheckBox" runat="server" AutoPostBack="True" OnCheckedChanged="GuncelleCheckBox_CheckedChanged" Text="Bilgileri Güncelle" TextAlign="Left" BorderStyle="Outset" BorderWidth="1px" Font-Bold="True" Font-Italic="True" Font-Overline="False" Font-Strikeout="False" Font-Underline="True" ForeColor="#264653" />
    </div>
    <asp:SqlDataSource ID="HesapSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" OnUpdated="HesapSqlDataSource_Updated"
        SelectCommand="SELECT k.KullaniciID, k.TC, k.Ad, k.Soyad, k.Telefon, k.KullaniciAdi, k.Sifre, k.RolID, r.RolAdi, d.Brans, e.EczaneAdi, l.Birim, h.DogumTarihi, h.KanGrubu, (SELECT dk.Ad + N' ' + dk.Soyad FROM Kullanici dk WHERE dk.KullaniciID = h.DoktorID) AS AileHekimi FROM Kullanici k INNER JOIN Roller r ON r.RolID = k.RolID LEFT JOIN Doktor d ON d.DoktorID = k.KullaniciID LEFT JOIN Eczaci e ON e.EczaciID = k.KullaniciID LEFT JOIN Laborant l ON l.LaborantID = k.KullaniciID LEFT JOIN Hasta h ON h.HastaID = k.KullaniciID WHERE k.KullaniciID = @KullaniciID"
        UpdateCommand="SET XACT_ABORT ON; BEGIN TRANSACTION; UPDATE Kullanici SET Ad = @Ad, Soyad = @Soyad, Telefon = @Telefon, KullaniciAdi = @KullaniciAdi, Sifre = @Sifre WHERE KullaniciID = @KullaniciID; UPDATE Doktor SET Brans = @Brans WHERE DoktorID = @KullaniciID; UPDATE Eczaci SET EczaneAdi = @EczaneAdi WHERE EczaciID = @KullaniciID; UPDATE Laborant SET Birim = @Birim WHERE LaborantID = @KullaniciID; COMMIT TRANSACTION;">
        <SelectParameters>
            <asp:SessionParameter Name="KullaniciID" SessionField="KullaniciID" Type="Int32" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="Ad" Type="String" />
            <asp:Parameter Name="Soyad" Type="String" />
            <asp:Parameter Name="Telefon" Type="String" />
            <asp:Parameter Name="KullaniciAdi" Type="String" />
            <asp:Parameter Name="Sifre" Type="String" />
            <asp:Parameter Name="Brans" Type="String" />
            <asp:Parameter Name="EczaneAdi" Type="String" />
            <asp:Parameter Name="Birim" Type="String" />
            <asp:Parameter Name="KullaniciID" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
