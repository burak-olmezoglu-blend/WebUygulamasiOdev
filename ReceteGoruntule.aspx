<%@ Page Title="" Language="C#" MasterPageFile="~/Hasta.master" AutoEventWireup="true" CodeBehind="ReceteGoruntule.aspx.cs" Inherits="WebUygulamasıOdev.ReceteGoruntule" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HastaPlaceHolder" runat="server">
    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" CellPadding="4" CellSpacing="2" DataSourceID="ReceteGoruntuleGridViewSqlDataSource" HorizontalAlign="Center" BorderColor="#2A9D8F" BorderWidth="1px">

        <HeaderStyle BackColor="#2A9D8F" Font-Bold="True" ForeColor="White" />
        <PagerSettings Mode="NumericFirstLast" />
        <PagerStyle BackColor="#D5EEEA" ForeColor="#1F7A70" HorizontalAlign="Center" />
        <RowStyle BackColor="White" ForeColor="#264653" />

        <Columns>
            <asp:BoundField DataField="DoktorAdSoyad" HeaderText="Doktor" ReadOnly="True" SortExpression="DoktorAdSoyad" />
            <asp:BoundField DataField="Ad" HeaderText="İlacın Adı" SortExpression="Ad" />
            <asp:BoundField DataField="EtkenMadde" HeaderText="Etken Madde" SortExpression="EtkenMadde" />
            <asp:BoundField DataField="Doz" HeaderText="Doz" SortExpression="Doz" />
            <asp:BoundField DataField="Sure" HeaderText="Sure" SortExpression="Sure" />
            <asp:BoundField DataField="Tarih" HeaderText="Tarih" SortExpression="Tarih" />
            <asp:CheckBoxField DataField="Verildi" HeaderText="Verildi Mi" SortExpression="Verildi" />
            <asp:BoundField DataField="VerilmeTarihi" HeaderText="VerilmeTarihi" SortExpression="VerilmeTarihi" />
        </Columns>
        <EmptyDataTemplate>
            <asp:Label ID="EmptyDataLabel" runat="server" Font-Bold="True" Font-Italic="True" ForeColor="#B9770E" Text="Sistemde Kayıtlı Bir Reçeteniz Bulunamamştır"></asp:Label>
        </EmptyDataTemplate>
    </asp:GridView>
    <asp:SqlDataSource ID="ReceteGoruntuleGridViewSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" SelectCommand="SELECT Recete.Doz, Recete.Sure, Recete.Tarih, Recete.Verildi, Recete.VerilmeTarihi, Kullanici.Ad + ' ' + Kullanici.Soyad AS DoktorAdSoyad, Ilac.Ad, Ilac.EtkenMadde FROM Recete INNER JOIN Kullanici ON Recete.DoktorID = Kullanici.KullaniciID INNER JOIN Ilac ON Recete.IlacID = Ilac.IlacID WHERE (Recete.HastaID = @HastaID) ORDER BY Recete.Tarih DESC">
        <SelectParameters>
            <asp:SessionParameter Name="HastaID" SessionField="KullaniciID" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
