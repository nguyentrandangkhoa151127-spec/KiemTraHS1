<%@ Page Title="Thêm sách" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="ThemSach.aspx.cs" Inherits="QLBanSach.ThemSach" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
    <h4 class="mb-3">Thêm sách mới</h4>

    <asp:ValidationSummary ID="vsLoi" runat="server" CssClass="alert alert-danger" HeaderText="Vui lòng kiểm tra:" />
    <asp:Label ID="lblThongBao" runat="server" CssClass="d-block font-weight-bold mb-2" />

    <div class="form-group">
        <label class="font-weight-bold">Tên sách</label>
        <asp:TextBox ID="txtTenSach" runat="server" CssClass="form-control" />
        <asp:RequiredFieldValidator ID="rfvTen" runat="server" ControlToValidate="txtTenSach"
            ErrorMessage="Tên sách không được rỗng" Display="None" />
    </div>

    <div class="form-group">
        <label class="font-weight-bold">Đơn giá</label>
        <asp:TextBox ID="txtDongia" runat="server" CssClass="form-control" />
        <asp:RequiredFieldValidator ID="rfvGia" runat="server" ControlToValidate="txtDongia"
            ErrorMessage="Đơn giá không được rỗng" Display="None" />
        <asp:CompareValidator ID="cvGia" runat="server" ControlToValidate="txtDongia"
            Operator="GreaterThan" Type="Integer" ValueToCompare="0"
            ErrorMessage="Đơn giá phải là số nguyên lớn hơn 0" Display="None" />
    </div>

    <div class="form-group">
        <label class="font-weight-bold">Chủ đề</label>
        <asp:DropDownList ID="ddlChuDe" runat="server" CssClass="form-control" />
    </div>

    <div class="form-group">
        <label class="font-weight-bold">Ảnh bìa sách</label>
        <asp:FileUpload ID="fuHinh" runat="server" CssClass="form-control-file" />
        <asp:RequiredFieldValidator ID="rfvHinh" runat="server" ControlToValidate="fuHinh"
            ErrorMessage="Ảnh bìa không được bỏ trống" Display="None" />
    </div>

    <div class="form-group form-check">
        <asp:CheckBox ID="chkKhuyenMai" runat="server" CssClass="form-check-input" Checked="true" />
        <label class="form-check-label font-weight-bold">Khuyến mãi</label>
    </div>

    <asp:Button ID="btnLuu" runat="server" Text="Lưu" CssClass="btn btn-success" OnClick="btnLuu_Click" />
    <a href="QTSach.aspx" class="btn btn-secondary ml-2">Quay lại</a>
</asp:Content>