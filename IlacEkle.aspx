<%@ Page Title="" Language="C#" MasterPageFile="~/Eczaci.master" AutoEventWireup="true" CodeBehind="IlacEkle.aspx.cs" Inherits="WebUygulamasıOdev.IlacEkle" %>


<asp:Content ID="Content1" ContentPlaceHolderID="EczaciContentPlaceHolder" runat="server">
    <table align="center">
        <tr align="center">
            <td>
                <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" CellPadding="4" CellSpacing="2" DataKeyNames="IlacID" DataSourceID="GridViewSqlDataSource" HorizontalAlign="Center">
                    <Columns>
                        <asp:CommandField CausesValidation="False" ShowDeleteButton="True" ShowEditButton="True" />
                        <asp:BoundField DataField="IlacID" HeaderText="IlacID" InsertVisible="False" ReadOnly="True" SortExpression="IlacID" Visible="False" />
                        <asp:BoundField DataField="Ad" HeaderText="Ad" SortExpression="Ad" />
                        <asp:BoundField DataField="EtkenMadde" HeaderText="Etken Madde" SortExpression="EtkenMadde" />
                    </Columns>
                    <EmptyDataRowStyle BorderColor="#E9A23B" BorderWidth="1px" Font-Bold="True" ForeColor="#B9770E" HorizontalAlign="Center" />
                    <EmptyDataTemplate>
                        <asp:Label ID="GridViewEmptyDataLabel" runat="server" Text="Herhangi Bir İlaç Bilgisi Bulunamamıştır"></asp:Label>
                    </EmptyDataTemplate>
                    <PagerSettings Mode="NumericFirstLast" />
                    <PagerStyle BackColor="#D5EEEA" Font-Bold="False" ForeColor="#1F7A70" HorizontalAlign="Center" />
                    <RowStyle BorderColor="#2A9D8F" BorderWidth="1px" ForeColor="#264653" />
                </asp:GridView>
            </td>
        </tr>
        <tr align="center">
            <td>
                <asp:FormView ID="IlacEkleFormView" runat="server" CellPadding="4" CellSpacing="2" DataKeyNames="IlacID" DataSourceID="GridViewSqlDataSource" DefaultMode="Insert" HorizontalAlign="Center" GridLines="Both" OnItemInserted="IlacEkleFormView_ItemInserted">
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
                                    <asp:RequiredFieldValidator ID="AdRequiredFieldValidator" runat="server" ErrorMessage="RequiredFieldValidator" ForeColor="Red" ValidationGroup="IlacEkleValidationGroup" ControlToValidate="AdTextBox">Zorunlu Alan!</asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="EtkenMaddeLabel" runat="server" Text="Etkin madde"></asp:Label>
                                </td>
                                <td>
                                    <asp:TextBox ID="EtkinMaddeTextBox" runat="server" Text='<%# Bind("EtkenMadde") %>'></asp:TextBox>
                                </td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td>&nbsp;</td>
                                <td align="right">
                                    <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Ekle" ValidationGroup="IlacEkleValidationGroup" />
                                    &nbsp;
                                    <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="İptal" />
                                </td>
                                <td>&nbsp;</td>
                            </tr>
                        </table>
                    </InsertItemTemplate>
                    <RowStyle BorderColor="#2A9D8F" BorderWidth="1px" ForeColor="#264653" />
                </asp:FormView>
            </td>
        </tr>
        <tr align="center">
            <td>
                <asp:SqlDataSource ID="GridViewSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HastaBilgiDBConnectionString %>" DeleteCommand="DELETE FROM [Ilac] WHERE [IlacID] = @IlacID" InsertCommand="INSERT INTO [Ilac] ([Ad], [EtkenMadde]) VALUES (@Ad, @EtkenMadde)" SelectCommand="SELECT * FROM [Ilac]" UpdateCommand="UPDATE [Ilac] SET [Ad] = @Ad, [EtkenMadde] = @EtkenMadde WHERE [IlacID] = @IlacID">
                    <DeleteParameters>
                        <asp:Parameter Name="IlacID" Type="Int32" />
                    </DeleteParameters>
                    <InsertParameters>
                        <asp:Parameter Name="Ad" Type="String" />
                        <asp:Parameter Name="EtkenMadde" Type="String" />
                    </InsertParameters>
                    <UpdateParameters>
                        <asp:Parameter Name="Ad" Type="String" />
                        <asp:Parameter Name="EtkenMadde" Type="String" />
                        <asp:Parameter Name="IlacID" Type="Int32" />
                    </UpdateParameters>
                </asp:SqlDataSource>
            </td>
        </tr>
    </table>
</asp:Content>
