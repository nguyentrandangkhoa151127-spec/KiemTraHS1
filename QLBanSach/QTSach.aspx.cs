using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace QLBanSach
{
    public partial class QTSach : System.Web.UI.Page
    {
        private readonly string _cs = ConfigurationManager.ConnectionStrings["QLBanSachConnectionString"].ConnectionString;

        private void NapDuLieu()
        {
            using (var con = new SqlConnection(_cs))
            using (var cmd = new SqlCommand(
                "SELECT MaSach, TenSach, Dongia, Hinh, KhuyenMai FROM Sach WHERE TenSach LIKE @kw ORDER BY MaSach DESC", con))
            {
                cmd.Parameters.AddWithValue("@kw", "%" + txtTim.Text.Trim() + "%");
                var dt = new DataTable();
                new SqlDataAdapter(cmd).Fill(dt);

                lblThongBao.Text = dt.Rows.Count == 0 ? "Tìm kiếm không có kết quả nào" : "";
                gvSach.DataSource = dt;
                gvSach.DataBind();
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) NapDuLieu();
        }

        protected void btnTraCuu_Click(object sender, EventArgs e)
        {
            gvSach.PageIndex = 0;
            NapDuLieu();
        }

        protected void gvSach_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvSach.PageIndex = e.NewPageIndex;
            NapDuLieu();
        }

        protected void gvSach_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvSach.EditIndex = e.NewEditIndex;
            NapDuLieu();
        }

        protected void gvSach_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvSach.EditIndex = -1;
            NapDuLieu();
        }

        protected void gvSach_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int maSach = Convert.ToInt32(gvSach.DataKeys[e.RowIndex].Value);
            var row = gvSach.Rows[e.RowIndex];

            string tenSach = ((TextBox)row.FindControl("txtTenSach")).Text.Trim();
            int donGia = int.Parse(((TextBox)row.FindControl("txtDongia")).Text.Trim());
            bool km = ((CheckBox)row.FindControl("chkKM")).Checked;

            using (var con = new SqlConnection(_cs))
            using (var cmd = new SqlCommand(
                "UPDATE Sach SET TenSach=@TenSach, Dongia=@Dongia, KhuyenMai=@KM, NgayCapNhat=GETDATE() WHERE MaSach=@MaSach", con))
            {
                cmd.Parameters.AddWithValue("@TenSach", tenSach);
                cmd.Parameters.AddWithValue("@Dongia", donGia);
                cmd.Parameters.AddWithValue("@KM", km);
                cmd.Parameters.AddWithValue("@MaSach", maSach);
                con.Open();
                cmd.ExecuteNonQuery();
            }

            gvSach.EditIndex = -1;
            NapDuLieu();
        }

        protected void gvSach_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int maSach = Convert.ToInt32(gvSach.DataKeys[e.RowIndex].Value);
            using (var con = new SqlConnection(_cs))
            using (var cmd = new SqlCommand("DELETE FROM Sach WHERE MaSach=@MaSach", con))
            {
                cmd.Parameters.AddWithValue("@MaSach", maSach);
                con.Open();
                cmd.ExecuteNonQuery();
            }
            NapDuLieu();
        }
    }
}