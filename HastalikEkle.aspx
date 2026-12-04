<%@ Page Title="" Language="C#" MasterPageFile="~/Doktor.master" AutoEventWireup="true" CodeBehind="HastalikEkle.aspx.cs" Inherits="WebUygulamasıOdev.HastalikEkle" %>

<asp:Content ID="Content1" ContentPlaceHolderID="DoktorContentPlaceHolder" runat="server">


    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" CellPadding="4" CellSpacing="2" DataKeyNames="HastalikID" DataSourceID="HastaliklarGridViewSqlDataSource" HorizontalAlign="Center" VerticalAlign="Middle" valign="Middle" BorderColor="#2A9D8F" BorderWidth="1px">
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" CausesValidation="False" HeaderText="Düzenle" />
            <asp:BoundField DataField="HastalikID" HeaderText="HastalikID" InsertVisible="False" ReadOnly="True" SortExpression="HastalikID" Visible="False" />
            <asp:BoundField DataField="Ad" HeaderText="Ad" SortExpression="Ad" />
            <asp:BoundField DataField="Aciklama" HeaderText="Açıklama" SortExpression="Aciklama" />
        </Columns>
        <EmptyDataRowStyle BorderColor="#E9A23B" BorderWidth="1px" Font-Bold="True" ForeColor="#B9770E" HorizontalAlign="Center" VerticalAlign="Middle" />
        <EmptyDataTemplate>
            <asp:Label ID="EmptyDataLabel" runat="server" Text="Hiçbir Hastalık Bulunamadı"></asp:Label>
        </EmptyDataTemplate>
        <HeaderStyle BackColor="#2A9D8F" Font-Bold="True" ForeColor="White" />
        <PagerSettings Mode="NumericFirstLast" />
        <PagerStyle BackColor="#D5EEEA" Font-Bold="True" ForeColor="#1F7A70" HorizontalAlign="Center" />
        <RowStyle ForeColor="#264653" />
    </asp:GridView>

    &nbsp;
    &nbsp;

    <asp:FormView ID="HastalikFormView" runat="server" AllowPaging="True" BorderColor="#2A9D8F" BorderWidth="1px" CellPadding="4" CellSpacing="2" DataKeyNames="HastalikID" DataSourceID="FormViewSqlDataSource" DefaultMode="Insert" GridLines="Both" HeaderText="Hastalık Ekle" HorizontalAlign="Center">
        <FooterStyle BackColor="#2A9D8F" Font-Bold="True" ForeColor="Red" HorizontalAlign="Center" />
        <FooterTemplate>
            <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Font-Bold="True" ForeColor="White" Text="Ekle" ValidationGroup="HastalikEkle" />
            &nbsp;
            <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Font-Bold="True" ForeColor="White" Text="İptal" />
        </FooterTemplate>
        <HeaderStyle BackColor="#2A9D8F" Font-Bold="True" ForeColor="White" HorizontalAlign="Center" VerticalAlign="Middle" />
        <InsertItemTemplate>
            <table class="auto-style1">
                <tr>
                    <td>
                        <asp:Label ID="AdLabel" runat="server" Text="Ad"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="AdTextBox" runat="server" Text='<%# Bind("Ad") %>'></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="AdRequiredFieldValidator" runat="server" ErrorMessage="RequiredFieldValidator" ForeColor="Red" ControlToValidate="AdTextBox" ValidationGroup="HastalikEkle">Zorunlu Alan!</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="AciklamaLabel" runat="server" Text="Açıklama"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="AciklamaTextBox" runat="server" Text='<%# Bind("Aciklama") %>'></asp:TextBox>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
            </table>
        </InsertItemTemplate>
        <RowStyle ForeColor="#264653" />
    </asp:FormView>


    <asp:SqlDataSource ID="HastaliklarGridViewSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" DeleteCommand="DELETE FROM [Hastalik] WHERE [HastalikID] = @HastalikID" InsertCommand="INSERT INTO [Hastalik] ([Ad], [Aciklama]) VALUES (@Ad, @Aciklama)" SelectCommand="SELECT * FROM [Hastalik]" UpdateCommand="UPDATE [Hastalik] SET [Ad] = @Ad, [Aciklama] = @Aciklama WHERE [HastalikID] = @HastalikID">
        <DeleteParameters>
            <asp:Parameter Name="HastalikID" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="Ad" Type="String" />
            <asp:Parameter Name="Aciklama" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="Ad" Type="String" />
            <asp:Parameter Name="Aciklama" Type="String" />
            <asp:Parameter Name="HastalikID" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="FormViewSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" DeleteCommand="DELETE FROM [Hastalik] WHERE [HastalikID] = @HastalikID" InsertCommand="INSERT INTO [Hastalik] ([Ad], [Aciklama]) VALUES (@Ad, @Aciklama)" SelectCommand="SELECT * FROM [Hastalik]" UpdateCommand="UPDATE [Hastalik] SET [Ad] = @Ad, [Aciklama] = @Aciklama WHERE [HastalikID] = @HastalikID" OnInserted="FormViewSqlDataSource_Inserted">
        <DeleteParameters>
            <asp:Parameter Name="HastalikID" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="Ad" Type="String" />
            <asp:Parameter Name="Aciklama" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="Ad" Type="String" />
            <asp:Parameter Name="Aciklama" Type="String" />
            <asp:Parameter Name="HastalikID" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
