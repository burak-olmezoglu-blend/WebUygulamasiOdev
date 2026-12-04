<%@ Page Title="" Language="C#" MasterPageFile="~/Hasta.master" AutoEventWireup="true" CodeBehind="TaniGoruntule.aspx.cs" Inherits="WebUygulamasıOdev.TaniGoruntule" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HastaPlaceHolder" runat="server">
    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" CellPadding="4" CellSpacing="2" DataSourceID="TanilarimiGoruntuleGridViewSqlDataSource" HorizontalAlign="Center" BorderColor="#2A9D8F" BorderWidth="1px">

        <HeaderStyle BackColor="#2A9D8F" Font-Bold="True" ForeColor="White" />
        <PagerSettings Mode="NumericFirstLast" />
        <PagerStyle BackColor="#D5EEEA" ForeColor="#1F7A70" HorizontalAlign="Center" />
        <RowStyle BackColor="White" ForeColor="#264653" />

        <Columns>
            <asp:BoundField DataField="Ad" HeaderText="Hastalık Adı" SortExpression="Ad" />
            <asp:BoundField DataField="Aciklama" HeaderText="Hastalk Açıklaması" SortExpression="Aciklama" />
            <asp:BoundField DataField="Tarih" HeaderText="Tarih" SortExpression="Tarih" />
            <asp:BoundField DataField="DoktorAdSoyad" HeaderText="Doktor" ReadOnly="True" SortExpression="DoktorAdSoyad" />
        </Columns>

        <EmptyDataTemplate>
            <asp:Label ID="EmptyDataLabel" runat="server" Font-Bold="True" Font-Italic="True" ForeColor="#B9770E" Text="Sistemde Kayıtlı Bir Tanınınz Bulunamamıştır"></asp:Label>
        </EmptyDataTemplate>

    </asp:GridView>

    <asp:SqlDataSource ID="TanilarimiGoruntuleGridViewSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" SelectCommand="SELECT Hastalik.Ad, Hastalik.Aciklama, Tani.Tarih, Kullanici.Ad + ' ' + Kullanici.Soyad AS DoktorAdSoyad FROM Tani INNER JOIN Hastalik ON Tani.HastalikID = Hastalik.HastalikID INNER JOIN Doktor ON Tani.DoktorID = Doktor.DoktorID INNER JOIN Kullanici ON Tani.DoktorID = Kullanici.KullaniciID WHERE (Tani.HastaID = @HastaID) ORDER BY Tani.Tarih DESC">
        <SelectParameters>
            <asp:SessionParameter Name="HastaID" SessionField="KullaniciID" />
        </SelectParameters>
    </asp:SqlDataSource>

</asp:Content>
