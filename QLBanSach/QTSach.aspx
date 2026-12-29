<%@ Page Title="Quản lý sách" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="QTSach.aspx.cs" Inherits="QLBanSach.QTSach" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <div class="form-inline">
            <label class="mr-2 font-weight-bold">Tựa sách</label>
            <asp:TextBox ID="txtTim" runat="server" CssClass="form-control mr-2" placeholder="Nhập tựa sách cần tìm" />
            <asp:Button ID="btnTraCuu" runat="server" Text="Tra cứu" CssClass="btn btn-info" OnClick="btnTraCuu_Click" />
        </div>
        <a href="ThemSach.aspx" class="btn btn-success">Thêm sách mới</a>
    </div>

    <asp:Label ID="lblThongBao" runat="server" CssClass="text-danger font-weight-bold d-block mb-2" />

    <asp:GridView ID="gvSach" runat="server" CssClass="table table-bordered text-center align-middle"
        AutoGenerateColumns="False" DataKeyNames="MaSach"
        AllowPaging="True" PageSize="4"
        OnPageIndexChanging="gvSach_PageIndexChanging"
        OnRowEditing="gvSach_RowEditing"
        OnRowCancelingEdit="gvSach_RowCancelingEdit"
        OnRowUpdating="gvSach_RowUpdating"
        OnRowDeleting="gvSach_RowDeleting">
        <HeaderStyle BackColor="#8B0000" ForeColor="White" />
        <PagerStyle BackColor="#FFFACD" HorizontalAlign="Center" />
        <Columns>
            <asp:TemplateField HeaderText="Tựa sách">
                <ItemTemplate><%# Eval("TenSach") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtTenSach" runat="server" CssClass="form-control" Text='<%# Bind("TenSach") %>' />
                </EditItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Ảnh bìa">
                <ItemTemplate>
                    <img src='<%# ResolveUrl("~/Bia_sach/" + Eval("Hinh")) %>' style="width:65px;height:85px;object-fit:cover;" />
                </ItemTemplate>
                <EditItemTemplate>
                    <img src='<%# ResolveUrl("~/Bia_sach/" + Eval("Hinh")) %>' style="width:65px;height:85px;object-fit:cover;" />
                </EditItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Đơn giá">
                <ItemTemplate><%# string.Format("{0:N0} đồng", Eval("Dongia")) %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtDongia" runat="server" CssClass="form-control" Text='<%# Bind("Dongia") %>' />
                </EditItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Khuyến mãi">
                <ItemTemplate><%# Convert.ToBoolean(Eval("KhuyenMai")) ? "X" : "" %></ItemTemplate>
                <EditItemTemplate>
                    <asp:CheckBox ID="chkKM" runat="server" Checked='<%# Bind("KhuyenMai") %>' />
                </EditItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Chọn thao tác">
                <ItemTemplate>
                    <asp:LinkButton ID="btnSua" runat="server" CommandName="Edit" CssClass="btn btn-info btn-sm">Sửa</asp:LinkButton>
                    <asp:LinkButton ID="btnXoa" runat="server" CommandName="Delete" CssClass="btn btn-danger btn-sm"
                        OnClientClick="return confirm('Bạn có chắc muốn xoá sách này?');">Xoá</asp:LinkButton>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:LinkButton ID="btnGhi" runat="server" CommandName="Update" CssClass="btn btn-primary btn-sm">Ghi</asp:LinkButton>
                    <asp:LinkButton ID="btnHuy" runat="server" CommandName="Cancel" CssClass="btn btn-secondary btn-sm">Không</asp:LinkButton>
                </EditItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
</asp:Content>