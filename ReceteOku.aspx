<%@ Page Title="" Language="C#" MasterPageFile="~/Eczaci.master" AutoEventWireup="true" CodeBehind="ReceteOku.aspx.cs" Inherits="WebUygulamasıOdev.ReceteOku" %>

<asp:Content ID="Content1" ContentPlaceHolderID="EczaciContentPlaceHolder" runat="server">
    <asp:SqlDataSource ID="GridViewSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" SelectCommand="SELECT Recete.ReceteID, Ilac.Ad AS IlacAdi, Recete.Doz, Recete.Sure, Recete.Tarih, Doktor.Ad + ' ' + Doktor.Soyad AS DoktorAdSoyad, Recete.Verildi, Recete.VerilmeTarihi FROM Recete INNER JOIN Kullanici AS Hasta ON Recete.HastaID = Hasta.KullaniciID INNER JOIN Kullanici AS Doktor ON Recete.DoktorID = Doktor.KullaniciID INNER JOIN Ilac ON Recete.IlacID = Ilac.IlacID WHERE (Hasta.TC = @TC) ORDER BY Recete.Tarih DESC" UpdateCommand="UPDATE Recete SET Verildi = 1, EczaciID = @EczaciID, VerilmeTarihi = GETDATE() WHERE (ReceteID = @ReceteID) AND (Verildi = 0)">
        <SelectParameters>
            <asp:ControlParameter ControlID="TcTextBox" Name="TC" PropertyName="Text" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="EczaciID" />
            <asp:Parameter Name="ReceteID" />
        </UpdateParameters>
    </asp:SqlDataSource>
    <table align="center">
        <tr>
            <td align="center">
                <asp:Label ID="TcLabel" runat="server" Text="T.C Numarası:"></asp:Label>
                &nbsp;
                <asp:TextBox ID="TcTextBox" runat="server" MaxLength="11" TextMode="Number"></asp:TextBox>
                &nbsp;
                <asp:Button ID="TcButton" runat="server" Text="Ara" />
            </td>
        </tr>
        <tr>
            <td align="center">
                <asp:GridView ID="GridView1" runat="server" DataSourceID="GridViewSqlDataSource" CellPadding="4" CellSpacing="2" HorizontalAlign="Center" AutoGenerateColumns="False" DataKeyNames="ReceteID" AllowPaging="True" AllowSorting="True" EmptyDataText="Veri yok" OnRowDataBound="GridView1_RowDataBound">

                    <HeaderStyle BackColor="#2A9D8F" Font-Bold="True" ForeColor="White" />
                    <PagerSettings Mode="NumericFirstLast" />
                    <PagerStyle BackColor="#D5EEEA" ForeColor="#1F7A70" HorizontalAlign="Center" />
                    <RowStyle BackColor="White" ForeColor="#264653" />

                    <Columns>
                        <asp:CommandField ShowEditButton="True" />
                        <asp:BoundField DataField="ReceteID" HeaderText="ReceteID" InsertVisible="False" ReadOnly="True" SortExpression="ReceteID" Visible="False" />
                        <asp:BoundField DataField="IlacAdi" HeaderText="IlacAdi" SortExpression="IlacAdi" ReadOnly="True" />
                        <asp:BoundField DataField="Doz" HeaderText="Doz" SortExpression="Doz" ReadOnly="True" />
                        <asp:BoundField DataField="Sure" HeaderText="Sure" SortExpression="Sure" ReadOnly="True" />
                        <asp:BoundField DataField="Tarih" HeaderText="Tarih" SortExpression="Tarih" ReadOnly="True" />
                        <asp:BoundField DataField="DoktorAdSoyad" HeaderText="DoktorAdSoyad" ReadOnly="True" SortExpression="DoktorAdSoyad" Visible="False" />
                        <asp:CheckBoxField DataField="Verildi" HeaderText="Verildi" SortExpression="Verildi">
                            <ItemStyle BackColor="#CCCCCC" HorizontalAlign="Center" />
                        </asp:CheckBoxField>
                        <asp:BoundField DataField="VerilmeTarihi" HeaderText="VerilmeTarihi" SortExpression="VerilmeTarihi" ReadOnly="True" />
                    </Columns>
                    <EmptyDataTemplate>
                        <asp:Label ID="EmptyDataLabel" runat="server" Font-Bold="True" ForeColor="#B9770E">Girilen T.C Numarasına Ait Bir Kayıt Bulunamadı</asp:Label>
                    </EmptyDataTemplate>
                    <PagerSettings Mode="NumericFirstLast" />
                </asp:GridView>
            </td>
        </tr>
    </table>
</asp:Content>
