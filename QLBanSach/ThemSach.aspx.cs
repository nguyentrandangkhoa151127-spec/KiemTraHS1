using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;

namespace QLBanSach
{
    public partial class ThemSach : System.Web.UI.Page
    {
        private readonly string _cs = ConfigurationManager.ConnectionStrings["QLBanSachConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) NapChuDe();
        }

        private void NapChuDe()
        {
            using (var con = new SqlConnection(_cs))
            using (var da = new SqlDataAdapter("SELECT MaCD, TenCD FROM ChuDe", con))
            {
                var dt = new DataTable();
                da.Fill(dt);
                ddlChuDe.DataSource = dt;
                ddlChuDe.DataTextField = "TenCD";
                ddlChuDe.DataValueField = "MaCD";
                ddlChuDe.DataBind();
            }
        }

        protected void btnLuu_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid || !fuHinh.HasFile) return;

            try
            {
                string folder = Server.MapPath("~/Bia_sach/");
                Directory.CreateDirectory(folder);
                string fileName = Path.GetFileName(fuHinh.FileName);
                fuHinh.SaveAs(Path.Combine(folder, fileName));

                using (var con = new SqlConnection(_cs))
                using (var cmd = new SqlCommand(
                    @"INSERT INTO Sach(TenSach, Dongia, MaCD, Hinh, KhuyenMai, NgayCapNhat)
                      VALUES(@TenSach, @Dongia, @MaCD, @Hinh, @KM, GETDATE())", con))
                {
                    cmd.Parameters.AddWithValue("@TenSach", txtTenSach.Text.Trim());
                    cmd.Parameters.AddWithValue("@Dongia", int.Parse(txtDongia.Text.Trim()));
                    cmd.Parameters.AddWithValue("@MaCD", int.Parse(ddlChuDe.SelectedValue));
                    cmd.Parameters.AddWithValue("@Hinh", fileName);
                    cmd.Parameters.AddWithValue("@KM", chkKhuyenMai.Checked);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                lblThongBao.CssClass = "d-block font-weight-bold mb-2 text-success";
                lblThongBao.Text = "Thêm sách mới thành công.";
            }
            catch (Exception ex)
            {
                lblThongBao.CssClass = "d-block font-weight-bold mb-2 text-danger";
                lblThongBao.Text = "Thêm sách thất bại: " + ex.Message;
            }
        }
    }
}