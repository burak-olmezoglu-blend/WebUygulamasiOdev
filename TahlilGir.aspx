<%@ Page Title="" Language="C#" MasterPageFile="~/Laborant.master" AutoEventWireup="true" CodeBehind="TahlilGir.aspx.cs" Inherits="WebUygulamasıOdev.TahlilGir" %>

<asp:Content ID="Content1" ContentPlaceHolderID="LaborantContentPlaceHolder" runat="server">

    <div align="center">
        <asp:Label ID="MesajLabel" runat="server" Font-Bold="True" Font-Italic="True"></asp:Label>
    </div>

    <asp:FormView ID="FormView1" runat="server" DataKeyNames="KullaniciID,TahlilID" DataSourceID="TahlilGirFormViewSqlDataSource" DefaultMode="Insert" HorizontalAlign="Center" BorderColor="#2A9D8F" BorderWidth="1px" GridLines="Both" HeaderText="Tahlil Ekle">
        <HeaderStyle Font-Bold="True" Font-Italic="False" HorizontalAlign="Center" BackColor="#2A9D8F" ForeColor="White" />
        <InsertItemTemplate>
            <table>
                <tr>
                    <td>
                        <asp:Label ID="TcLabel" runat="server" Text="TC"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TcTextBox" runat="server" AutoPostBack="True" MaxLength="11" Text='<%# Bind("TC") %>' OnTextChanged="TcTextBox_TextChanged"></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TcTextBox" ErrorMessage="RequiredFieldValidator" ForeColor="Red">Zorunlu Alan !</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td style="height: 61px">
                        <asp:Label ID="HastaVarMiLabel" runat="server" Text="Hasta Var Mı ?"></asp:Label>
                    </td>
                    <td style="height: 61px">
                        <asp:TextBox ID="HastaVarMiTextBox" runat="server" ReadOnly="True" Text='<%# Bind("HastaID") %>'></asp:TextBox>
                    </td>
                    <td style="height: 61px">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="HastaVarMiTextBox" ErrorMessage="RequiredFieldValidator" ForeColor="Red">Zorunlu Alan !</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td style="height: 23px">
                        <asp:Label ID="TahlilAdiLabel" runat="server" Text="Tahlil Adı"></asp:Label>
                    </td>
                    <td style="height: 23px">
                        <asp:TextBox ID="TahlilAdiTextBox" runat="server" Text='<%# Bind("TahlilAdi") %>' Enabled="False"></asp:TextBox>
                    </td>
                    <td style="height: 23px">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="RequiredFieldValidator" ControlToValidate="TahlilAdiTextBox" ForeColor="Red">Zorunlu Alan !</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="SonucLabel" runat="server" Text="Sonuç"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="SonucTextBox" runat="server" Text='<%# Bind("Sonuc") %>' TextMode="MultiLine" Enabled="False"></asp:TextBox>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td align="right">
                        <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Ekle" Enabled="False" />
                        &nbsp;
                        <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="İptal" Enabled="False" /></td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <asp:SqlDataSource ID="TcSorgulaSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" SelectCommand="SELECT Kullanici.TC FROM Kullanici INNER JOIN Hasta ON Kullanici.KullaniciID = Hasta.HastaID WHERE (Kullanici.TC = @TC)">
                            <SelectParameters>
                                <asp:ControlParameter ControlID="TcTextBox" Name="TC" PropertyName="Text" />
                            </SelectParameters>
                        </asp:SqlDataSource>
                    </td>
                    <td align="right"></td>
                    <td>&nbsp;</td>
                </tr>
            </table>
        </InsertItemTemplate>
        <InsertRowStyle ForeColor="#264653" HorizontalAlign="Left" />
    </asp:FormView>

    <asp:SqlDataSource ID="TahlilGirFormViewSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" InsertCommand="INSERT INTO Tahlil(HastaID, LaborantID, Sonuc, TahlilAdi, Tarih) SELECT Kullanici.KullaniciID, @LaborantID AS Expr1, @Sonuc AS Expr2, @TahlilAdi AS Expr3, GETDATE() AS Expr4 FROM Kullanici INNER JOIN Hasta ON Kullanici.KullaniciID = Hasta.HastaID WHERE (Kullanici.TC = @TC)" SelectCommand="SELECT Kullanici.KullaniciID FROM Kullanici INNER JOIN Hasta ON Hasta.HastaID = Kullanici.KullaniciID WHERE (Kullanici.TC = @TC)" UpdateCommand="UPDATE Tahlil SET HastaID = @HastaID, LaborantID = @LaborantID, TahlilAdi = @TahlilAdi, Sonuc = @Sonuc, Tarih = GETDATE() FROM Tahlil INNER JOIN Kullanici ON Tahlil.HastaID = Kullanici.KullaniciID WHERE (Kullanici.TC = @TC)" OnInserted="TahlilGirFormViewSqlDataSource_Inserted">
        <InsertParameters>
            <asp:SessionParameter Name="LaborantID" SessionField="KullaniciID" Type="Int32" />
            <asp:Parameter Name="Sonuc" />
            <asp:Parameter Name="TahlilAdi" />
            <asp:Parameter Name="TC" />
        </InsertParameters>
    </asp:SqlDataSource>
</asp:Content>
