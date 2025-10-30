using DMS.Tools;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.Common;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ELOBCM.CommonForm
{
    public partial class DraftPKSME : System.Web.UI.Page
    {
        #region static vars
        private static string Q_GETDATAPK = "EXEC USP_PK_SME @1";
        private static string Q_GETDATAJAMINAN = "EXEC SP_JAMINANPK @1";
        #endregion

        #region Private Variables
        private int dbtimeout;
        private string ConnString, Regno, cpid, curef, ctCode;
        private DMS.Tools.DbConnection conn;
        private object[] par;
        #endregion

        public static class FormatHelper
        {
            public static string FormatTanggalIndonesia(string tanggalDb)
            {
                if (DateTime.TryParseExact(tanggalDb, "dd/MM/yyyy",
                    CultureInfo.InvariantCulture, DateTimeStyles.None, out DateTime tgl))
                {
                    return tgl.ToString("dd MMMM yyyy", new CultureInfo("id-ID"));
                }
                return "[Tanggal tidak valid]";
            }

            public static string GetDayNameIndonesia(DateTime date)
            {
                string[] dayNames = { "Minggu", "Senin", "Selasa", "Rabu", "Kamis", "Jumat", "Sabtu" };
                return dayNames[(int)date.DayOfWeek];
            }
        }

        private string SafeUpper(string input)
        {
            return string.IsNullOrEmpty(input) ? "" : input.ToUpper();
        }

        private void SetLabel(Label lbl, string value)
        {
            if (string.IsNullOrEmpty(value))
            {
                lbl.Text = "[auto]";
                lbl.ForeColor = System.Drawing.Color.Red;
            }
            else
            {
                lbl.Text = value;
                lbl.ForeColor = System.Drawing.Color.Blue;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                dbtimeout = int.Parse(Session["dbTimeOut"].ToString());
                ConnString = Session["ConnString"].ToString();
                Regno = Request.QueryString["regno"];
                cpid = Request.QueryString["cpid"];
                curef = Request.QueryString["curef"];

                ViewDataPK();
            }
        }

        private void ViewDataPK()
        {
            using (conn = new DMS.Tools.DbConnection((string)Session["ConnString"]))
            {
                object[] par = new object[] { cpid };
                conn.ExecReader(Q_GETDATAPK, par, dbtimeout);
                
                if (conn.hasRow())
                {
                    // Set Nomor Perjanjian Kredit
                    SetLabel(Lbl_NoPK, conn.GetFieldValue("DP_PKNO"));
                    SetLabel(Lbl_maxKredit, conn.GetFieldValue("DP_LIMIT"));

                    // Set Tanggal Perjanjian
                    DateTime today = DateTime.Now;
                    Lbl_Dday.Text = FormatHelper.GetDayNameIndonesia(today);
                    Lbl_DDate.Text = today.ToString("dd MMMM yyyy", new CultureInfo("id-ID"));

                    // Pihak I - BNI
                    SetLabel(Lbl_namaPemimpin, conn.GetFieldValue("DP_NAMA_PEMIMPIN"));
                    SetLabel(Lbl_jabatanPemimpin, conn.GetFieldValue("DP_JABATAN_PEMIMPIN"));

                    // Pihak II - Debitur / PENERIMA KREDIT
                    SetLabel(Lbl_namaDebitur, SafeUpper(conn.GetFieldValue("DP_NAMA_DEBITUR")));
                    SetLabel(Lbl_tempatLahir, conn.GetFieldValue("DP_TEMPAT_LAHIR"));
                    SetLabel(Lbl_tglLahir, conn.GetFieldValue("DP_TGL_LAHIR"));
                    SetLabel(Lbl_jabatanDebitur, conn.GetFieldValue("DP_JABATAN_DEBITUR"));
                    SetLabel(Lbl_namaPerseroan, SafeUpper(conn.GetFieldValue("DP_NAMA_PERSEROAN")));
                    SetLabel(Lbl_alamatPerseroan, conn.GetFieldValue("DP_ALAMAT_PERSEROAN"));

                    // Surat Permohonan
                    SetLabel(Lbl_noSurat, conn.GetFieldValue("DP_NO_SURAT"));
                    SetLabel(Lbl_jenisKredit, conn.GetFieldValue("DP_JENIS_KREDIT"));
                    SetLabel(Lbl_tujuanKredit, conn.GetFieldValue("DP_TUJUAN_KREDIT"));

                    // Surat Keputusan Kredit
                    SetLabel(Lbl_noSKK, conn.GetFieldValue("DP_NO_SKK"));
                    SetLabel(Lbl_tglSKK, FormatHelper.FormatTanggalIndonesia(conn.GetFieldValue("DP_TGL_SKK")));

                    // Bentuk dan Maksimum Kredit
                    SetLabel(Lbl_bentukKredit, conn.GetFieldValue("DP_BENTUK_KREDIT"));
                    SetLabel(Lbl_maxKreditAngka, conn.GetFieldValue("DP_LIMIT"));
                    SetLabel(Lbl_maxKreditTerbilang, conn.GetFieldValue("DP_LIMIT_TERBILANG"));
                    SetLabel(Lbl_bentukKredit2, conn.GetFieldValue("DP_BENTUK_KREDIT"));
                    SetLabel(Lbl_tujuanKredit2, conn.GetFieldValue("DP_TUJUAN_KREDIT"));
                    SetLabel(Lbl_maxKreditAmount, conn.GetFieldValue("DP_LIMIT"));
                    SetLabel(Lbl_maxKreditAmount_Terbilang, conn.GetFieldValue("DP_LIMIT_TERBILANG"));

                    // Jangka Waktu
                    SetLabel(Lbl_jangkaWaktuAngka, conn.GetFieldValue("DP_JANGKA_WAKTU"));
                    SetLabel(Lbl_jangkaWaktuTerbilang, conn.GetFieldValue("DP_JANGKA_WAKTU_TERBILANG"));
                    SetLabel(Lbl_jangkaWaktuAwal, FormatHelper.FormatTanggalIndonesia(conn.GetFieldValue("DP_JANGKA_WAKTU_AWAL")));
                    SetLabel(Lbl_jangkaWaktuAkhir, FormatHelper.FormatTanggalIndonesia(conn.GetFieldValue("DP_JANGKA_WAKTU_AKHIR")));

                    // Provisi dan Biaya Administrasi
                    SetLabel(Lbl_provisiAngka, conn.GetFieldValue("DP_PROVISI"));
                    SetLabel(Lbl_provisiTerbilang, conn.GetFieldValue("DP_PROVISI_TERBILANG"));
                    SetLabel(Lbl_biayaAdminAngka, conn.GetFieldValue("DP_BIAYA_ADMIN"));
                    SetLabel(Lbl_biayaAdminTerbilang, conn.GetFieldValue("DP_BIAYA_ADMIN_TERBILANG"));

                    // Cabang BNI
                    SetLabel(Lbl_namaCabang, conn.GetFieldValue("DP_CABANG_NAME"));
                    SetLabel(Lbl_namaCabangEscrow, conn.GetFieldValue("DP_CABANG_NAME"));
                    SetLabel(Lbl_namaCabangPinjaman, conn.GetFieldValue("DP_CABANG_NAME"));

                    // Suku Bunga
                    SetLabel(Lbl_sukuBungaAngka, conn.GetFieldValue("DP_SUKU_BUNGA"));
                    SetLabel(Lbl_sukuBungaTerbilang, conn.GetFieldValue("DP_SUKU_BUNGA_TERBILANG"));

                    // DSRA Top-up
                    SetLabel(Lbl_topupDSRA, conn.GetFieldValue("DP_TOPUP_DSRA"));
                    SetLabel(Lbl_topupDSRATerbilang, conn.GetFieldValue("DP_TOPUP_DSRA_TERBILANG"));

                    // Syarat Penarikan
                    SetLabel(Lbl_syaratPenarikan1, conn.GetFieldValue("DP_SYARAT_PENARIKAN"));
                }
                conn.ClearData();
                conn.CloseConnection();
            }
        }

        private void ViewDataJaminan()
        {
            using (conn = new DMS.Tools.DbConnection((string)Session["ConnString"]))
            {
                object[] par = new object[] { curef };
                conn.ExecReader(Q_GETDATAJAMINAN, par, dbtimeout);
                
                if (conn.hasRow())
                {
                    // Proses data Agunan/Jaminan
                    // Dapat dikembangkan lebih lanjut sesuai kebutuhan
                }
                conn.ClearData();
                conn.CloseConnection();
            }
        }
    }
}
