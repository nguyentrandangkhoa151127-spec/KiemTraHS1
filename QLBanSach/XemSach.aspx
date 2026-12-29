<%@ Page Title="Xem sách" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="XemSach.aspx.cs" Inherits="QLBanSach.XemSach" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
    <h3>Trang xem sách</h3>
    <hr />

    <div class="alert alert-info">
        <div class="form-inline justify-content-center">
            <label class="font-weight-bold">Chủ đề</label>
            <asp:DropDownList ID="ddlChuDe" CssClass="form-control ml-2" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlChuDe_SelectedIndexChanged" />
        </div>
    </div>

    <div class="row mt-2">
        <asp:Repeater ID="rptSach" runat="server">
            <ItemTemplate>
                <div class="col-md-4">
                    <div class="card mb-2">
                        <div class="card-header">
                            <img class="img-fluid" src='<%# ResolveUrl("~/Bia_sach/" + Eval("Hinh")) %>' alt='<%# Eval("TenSach") %>' />
                        </div>
                        <div class="card-body">
                            Tên sách: <span class="font-weight-bold"><%# Eval("TenSach") %></span>
                            <br />
                            Giá bán: <span class="price"><%# string.Format("{0:N0} VNĐ", Eval("Dongia")) %></span>
                            <br />
                        </div>
                        <div class="card-footer text-center">
                            <a href='<%# "ChiTietSach.aspx?id=" + Eval("MaSach") %>' class="btn btn-success mr-3">Xem chi tiết</a>
                            <a href='<%# "DatMua.aspx?id=" + Eval("MaSach") %>' class="btn btn-info">Đặt mua</a>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
</asp:Content>