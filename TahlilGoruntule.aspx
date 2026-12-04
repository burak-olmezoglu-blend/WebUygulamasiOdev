<%@ Page Title="" Language="C#" MasterPageFile="~/Hasta.master" AutoEventWireup="true" CodeBehind="TahlilGoruntule.aspx.cs" Inherits="WebUygulamasıOdev.TahlilGoruntule" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HastaPlaceHolder" runat="server">
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4" CellSpacing="2" DataSourceID="TahlilGoruntuleGridViewSqlDataSource" HorizontalAlign="Center" AllowPaging="True" AllowSorting="True" BorderColor="#2A9D8F" BorderWidth="1px">

        <HeaderStyle BackColor="#2A9D8F" Font-Bold="True" ForeColor="White" />
        <PagerSettings Mode="NumericFirstLast" />
        <PagerStyle BackColor="#D5EEEA" ForeColor="#1F7A70" HorizontalAlign="Center" />
        <RowStyle BackColor="White" ForeColor="#264653" />

        <Columns>
            <asp:BoundField DataField="TahlilAdi" HeaderText="Tahlil Adı" SortExpression="TahlilAdi" />
            <asp:BoundField DataField="Sonuc" HeaderText="Sonuç" SortExpression="Sonuc" />
            <asp:BoundField DataField="Tarih" HeaderText="Tarih" SortExpression="Tarih" />
        </Columns>

        <EmptyDataTemplate>
            <asp:Label ID="EmptyDataLabel" runat="server" Font-Bold="True" Font-Italic="True" ForeColor="#B9770E" Text="Sistemde Kayıtlı Bir Tahliliniz Bulunamamştır"></asp:Label>
        </EmptyDataTemplate>

    </asp:GridView>

    <asp:SqlDataSource ID="TahlilGoruntuleGridViewSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" SelectCommand="SELECT TahlilAdi, Sonuc, Tarih FROM Tahlil WHERE (HastaID = @HastaID) ORDER BY Tarih DESC">
        <SelectParameters>
            <asp:SessionParameter Name="HastaID" SessionField="KullaniciID" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
