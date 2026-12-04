<%@ Page Title="" Language="C#" MasterPageFile="~/Doktor.master" AutoEventWireup="true" CodeBehind="ReceteYaz.aspx.cs" Inherits="WebUygulamasıOdev.ReceteYaz" %>

<asp:Content ID="Content1" ContentPlaceHolderID="DoktorContentPlaceHolder" runat="server">

    <div align="center">
        <asp:Label ID="MesajLabel" runat="server" Text=""></asp:Label>
    </div>

    <asp:SqlDataSource ID="ReceteYazFormViewSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" InsertCommand="INSERT INTO Recete(HastaID, DoktorID, IlacID, Doz, Sure, Tarih) VALUES (@HastaID, @DoktorID, @IlacID, @Doz, @Sure, GETDATE())" SelectCommand="SELECT Recete.* FROM Recete" OnInserted="ReceteYazFormViewSqlDataSource_Inserted">
        <InsertParameters>
            <asp:Parameter Name="HastaID" />
            <asp:Parameter Name="DoktorID" />
            <asp:Parameter Name="IlacID" />
            <asp:Parameter Name="Doz" />
            <asp:Parameter Name="Sure" />
        </InsertParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="IlacIDDropDownListSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" SelectCommand="SELECT [IlacID], [Ad] FROM [Ilac]"></asp:SqlDataSource>
    <asp:SqlDataSource ID="HastaIDDropDownListSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" SelectCommand="SELECT Hasta.HastaID, Kullanici.Ad + ' ' + Kullanici.Soyad AS AdSoyad FROM Hasta INNER JOIN Kullanici ON Hasta.HastaID = Kullanici.KullaniciID WHERE (Hasta.DoktorID = @DoktorID)">
        <SelectParameters>
            <asp:SessionParameter Name="DoktorID" SessionField="KullaniciID" />
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:FormView ID="ReceteYazFormView" runat="server" CellPadding="4" CellSpacing="2" DataKeyNames="ReceteID" DataSourceID="ReceteYazFormViewSqlDataSource" DefaultMode="Insert" HorizontalAlign="Center" BorderColor="#2A9D8F" BorderWidth="1px" GridLines="Both" HeaderText="Reçete Yaz">
        <EmptyDataRowStyle Wrap="False" />
        <FooterStyle BackColor="#2A9D8F" Font-Bold="True" ForeColor="White" />
        <HeaderStyle BackColor="#2A9D8F" Font-Bold="True" ForeColor="White" HorizontalAlign="Center" />
        <InsertItemTemplate>
            <table>
                <tr>
                    <td>
                        <asp:Label ID="HastaIDLabel" runat="server" Text="HastaID"></asp:Label>
                    </td>
                    <td>
                        <asp:DropDownList ID="HastaIDDropDownList" runat="server" DataSourceID="HastaIDDropDownListSqlDataSource" DataTextField="AdSoyad" DataValueField="HastaID" SelectedValue='<%# Bind("HastaID") %>'>
                        </asp:DropDownList>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="HastaIDRequiredFieldValidator" runat="server" ErrorMessage="RequiredFieldValidator" ForeColor="Red" ControlToValidate="HastaIDDropDownList">Zorunlu Alan !</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="DoktorIDLabel" runat="server" Text="DoktorID"></asp:Label>
                    </td>
                    <td>
                        <asp:Label ID="DoktorIDValueLabel" runat="server" OnLoad="DoktorIDValueLabel_Load" Text='<%# Bind("DoktorID") %>'></asp:Label>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="IlacIDLabel" runat="server" Text="İlaçID"></asp:Label>
                    </td>
                    <td>
                        <asp:DropDownList ID="IlacIDDropDownList" runat="server" DataSourceID="IlacIDDropDownListSqlDataSource" DataTextField="Ad" DataValueField="IlacID" SelectedValue='<%# Bind("IlacID") %>'>
                        </asp:DropDownList>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="IlacIDRequiredFieldValidator" runat="server" ErrorMessage="RequiredFieldValidator" ForeColor="Red" ControlToValidate="IlacIDDropDownList">Zorunlu Alan !</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label1" runat="server" Text="Doz"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="DozTextBox" runat="server" Text='<%# Bind("Doz") %>'></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="DozRequiredFieldValidator" runat="server" ErrorMessage="RequiredFieldValidator" ForeColor="Red" ControlToValidate="DozTextBox">Zorunlu Alan !</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label2" runat="server" Text="Süre"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="SureTextBox" runat="server" Text='<%# Bind("Sure") %>'></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="SureRequiredFieldValidator" runat="server" ErrorMessage="RequiredFieldValidator" ForeColor="Red" ControlToValidate="SureTextBox">Zorunlu Alan !</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td align="right">
                        <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Ekle" />
                        <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="İptal" />
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
            </table>
            <br />
            &nbsp;
        </InsertItemTemplate>
    </asp:FormView>
</asp:Content>
