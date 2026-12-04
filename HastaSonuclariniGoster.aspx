<%@ Page Title="" Language="C#" MasterPageFile="~/Doktor.master" AutoEventWireup="true" CodeBehind="HastaSonuclariniGoster.aspx.cs" Inherits="WebUygulamasıOdev.HastaSonuclariniGoster" %>

<asp:Content ID="Content1" ContentPlaceHolderID="DoktorContentPlaceHolder" runat="server">
    <table align="center">
        <tr>
            <td align="center">
                <asp:Label ID="HastalarLabel" runat="server" Text="Hastalarım" Font-Bold="True" Font-Size="Large" ForeColor="#1F7A70"></asp:Label>
            </td>
        </tr>
        <tr>
            <td align="center">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="HastaID" DataSourceID="GridViewSqlDataSource" CellPadding="6" BorderColor="#2A9D8F" BorderWidth="1px" HorizontalAlign="Center" AllowPaging="True" AllowSorting="True">
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" SelectText="Seç" />
                        <asp:BoundField DataField="AdSoyad" HeaderText="Ad Soyad" ReadOnly="True" SortExpression="AdSoyad" />
                        <asp:BoundField DataField="DogumTarihi" HeaderText="Doğum Tarihi" SortExpression="DogumTarihi" DataFormatString="{0:dd.MM.yyyy}" />
                        <asp:BoundField DataField="KanGrubu" HeaderText="Kan Grubu" SortExpression="KanGrubu" />
                    </Columns>
                    <HeaderStyle BackColor="#2A9D8F" Font-Bold="True" ForeColor="White" />
                    <PagerSettings Mode="NumericFirstLast" />
                    <PagerStyle BackColor="#D5EEEA" ForeColor="#1F7A70" HorizontalAlign="Center" />
                    <RowStyle BackColor="White" ForeColor="#264653" />
                    <SelectedRowStyle BackColor="#D5EEEA" Font-Bold="True" ForeColor="#1F7A70" />
                    <EmptyDataTemplate>
                        <div align="center">
                            <asp:Label ID="Label1" runat="server" ForeColor="#B9770E" Text="Sizi seçen bir hasta yok" Font-Bold="True"></asp:Label>
                        </div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td align="center">
                <asp:Label ID="TanilarLabel" runat="server" Text="Tanılar" Font-Bold="True" Font-Size="Large" ForeColor="#1F7A70"></asp:Label>
            </td>
        </tr>
        <tr>
            <td align="center">
                <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" DataKeyNames="TaniID" DataSourceID="GridSqlDataSource1" CellPadding="6" BorderColor="#2A9D8F" BorderWidth="1px" HorizontalAlign="Center" AllowPaging="True" AllowSorting="True">
                    <Columns>
                        <asp:BoundField DataField="HastalikAdi" HeaderText="Hastalık" SortExpression="HastalikAdi" />
                        <asp:BoundField DataField="DoktorAdSoyad" HeaderText="Doktor" SortExpression="DoktorAdSoyad" />
                        <asp:BoundField DataField="Tarih" HeaderText="Tarih" SortExpression="Tarih" DataFormatString="{0:dd.MM.yyyy}" />
                    </Columns>
                    <HeaderStyle BackColor="#2A9D8F" Font-Bold="True" ForeColor="White" />
                    <PagerSettings Mode="NumericFirstLast" />
                    <PagerStyle BackColor="#D5EEEA" ForeColor="#1F7A70" HorizontalAlign="Center" />
                    <RowStyle BackColor="White" ForeColor="#264653" />
                    <EmptyDataTemplate>
                        <div align="center">
                            <asp:Label ID="Label2" runat="server" Font-Bold="True" ForeColor="#B9770E" Text="Önce bir hasta seçmelisiniz veya hastanın tanısı yok"></asp:Label>
                        </div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td align="center">
                <asp:Label ID="TahlillerLabel" runat="server" Text="Tahliller" Font-Bold="True" Font-Size="Large" ForeColor="#1F7A70"></asp:Label>
            </td>
        </tr>
        <tr>
            <td align="center">
                <asp:GridView ID="GridView3" runat="server" AutoGenerateColumns="False" DataKeyNames="TahlilID" DataSourceID="GridViewSqlDataSource3" CellPadding="6" BorderColor="#2A9D8F" BorderWidth="1px" HorizontalAlign="Center" AllowPaging="True" AllowSorting="True">
                    <Columns>
                        <asp:BoundField DataField="TahlilAdi" HeaderText="Tahlil" SortExpression="TahlilAdi" />
                        <asp:BoundField DataField="Sonuc" HeaderText="Sonuç" SortExpression="Sonuc" />
                        <asp:BoundField DataField="LaborantAdSoyad" HeaderText="Laborant" SortExpression="LaborantAdSoyad" />
                        <asp:BoundField DataField="Tarih" HeaderText="Tarih" SortExpression="Tarih" DataFormatString="{0:dd.MM.yyyy}" />
                    </Columns>
                    <HeaderStyle BackColor="#2A9D8F" Font-Bold="True" ForeColor="White" />
                    <PagerSettings Mode="NumericFirstLast" />
                    <PagerStyle BackColor="#D5EEEA" ForeColor="#1F7A70" HorizontalAlign="Center" />
                    <RowStyle BackColor="White" ForeColor="#264653" />
                    <EmptyDataTemplate>
                        <div align="center">
                            <asp:Label ID="Label3" runat="server" Font-Bold="True" ForeColor="#B9770E" Text="Önce bir hasta seçmelisiniz veya hastanın tahlili yok"></asp:Label>
                        </div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td align="center">
                <asp:Label ID="ReceteLabel" runat="server" Text="Reçeteler" Font-Bold="True" Font-Size="Large" ForeColor="#1F7A70"></asp:Label>
            </td>
        </tr>
        <tr>
            <td align="center">
                <asp:GridView ID="GridView4" runat="server" AutoGenerateColumns="False" DataKeyNames="ReceteID" DataSourceID="GridViewSqlDataSource4" CellPadding="6" BorderColor="#2A9D8F" BorderWidth="1px" HorizontalAlign="Center" AllowPaging="True" AllowSorting="True">
                    <Columns>
                        <asp:BoundField DataField="Ad" HeaderText="İlaç" SortExpression="Ad" />
                        <asp:BoundField DataField="Doz" HeaderText="Doz" SortExpression="Doz" />
                        <asp:BoundField DataField="Sure" HeaderText="Süre" SortExpression="Sure" />
                        <asp:BoundField DataField="Tarih" HeaderText="Tarih" SortExpression="Tarih" DataFormatString="{0:dd.MM.yyyy}" />
                        <asp:CheckBoxField DataField="Verildi" HeaderText="Verildi" SortExpression="Verildi" />
                        <asp:BoundField DataField="VerilmeTarihi" HeaderText="Verilme Tarihi" SortExpression="VerilmeTarihi" DataFormatString="{0:dd.MM.yyyy}" />
                    </Columns>
                    <HeaderStyle BackColor="#2A9D8F" Font-Bold="True" ForeColor="White" />
                    <PagerSettings Mode="NumericFirstLast" />
                    <PagerStyle BackColor="#D5EEEA" ForeColor="#1F7A70" HorizontalAlign="Center" />
                    <RowStyle BackColor="White" ForeColor="#264653" />
                    <EmptyDataTemplate>
                        <div align="center">
                            <asp:Label ID="Label4" runat="server" Font-Bold="True" ForeColor="#B9770E" Text="Önce bir hasta seçmelisiniz veya hastanın reçetesi yok"></asp:Label>
                        </div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </td>
        </tr>
    </table>

    <asp:SqlDataSource ID="GridViewSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" SelectCommand="SELECT Hasta.HastaID, Kullanici.Ad + ' ' + Kullanici.Soyad AS AdSoyad, Hasta.DogumTarihi, Hasta.KanGrubu FROM Hasta INNER JOIN Kullanici ON Hasta.HastaID = Kullanici.KullaniciID WHERE (Hasta.DoktorID = @DoktorID)">
        <SelectParameters>
            <asp:SessionParameter Name="DoktorID" SessionField="KullaniciID" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="GridSqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" SelectCommand="SELECT Tani.TaniID, Hastalik.Ad AS HastalikAdi, Kullanici.Ad + ' ' + Kullanici.Soyad AS DoktorAdSoyad, Tani.Tarih FROM Tani INNER JOIN Hastalik ON Tani.HastalikID = Hastalik.HastalikID INNER JOIN Kullanici ON Tani.DoktorID = Kullanici.KullaniciID WHERE (Tani.HastaID = @HastaID)">
        <SelectParameters>
            <asp:ControlParameter ControlID="GridView1" Name="HastaID" PropertyName="SelectedValue" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="GridViewSqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" SelectCommand="SELECT Tahlil.TahlilID, Tahlil.TahlilAdi, Tahlil.Sonuc, Kullanici.Ad + ' ' + Kullanici.Soyad AS LaborantAdSoyad, Tahlil.Tarih FROM Tahlil INNER JOIN Kullanici ON Tahlil.LaborantID = Kullanici.KullaniciID WHERE (Tahlil.HastaID = @HastaID)">
        <SelectParameters>
            <asp:ControlParameter ControlID="GridView1" Name="HastaID" PropertyName="SelectedValue" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="GridViewSqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" SelectCommand="SELECT Recete.ReceteID, Ilac.Ad, Recete.Doz, Recete.Sure, Recete.Tarih, Recete.Verildi, Recete.VerilmeTarihi FROM Recete INNER JOIN Ilac ON Recete.IlacID = Ilac.IlacID WHERE (Recete.HastaID = @HastaID)">
        <SelectParameters>
            <asp:ControlParameter ControlID="GridView1" Name="HastaID" PropertyName="SelectedValue" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
