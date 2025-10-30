<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DraftPKSME.aspx.cs" Inherits="ELOBCM.CommonForm.DraftPKSME" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="head1" runat="server">
    <title>Perjanjian Kredit SME</title>
    <style type="text/css">
        BODY
        {
            font-family: Arial;
            font-size: 11pt;
        }
        TD
        {
            font-family: Arial;
            font-size: 11pt;
        }
        .styleJustify
        {
            text-align: justify;
        }
        .styleLeft
        {
            text-align: left;
        }
        .styleCenter
        {
            text-align: center;
        }
        li
        {
            margin-left: -10px;
            text-align: justify;
        }
        ol li
        {
            padding-bottom: 0px;
        }
        p.TableParagraph
        {
            margin-bottom: .0001pt;
            font-size: 11pt;
            font-family: "Arial";
            margin-left: 0in;
            margin-right: 0in;
            margin-top: 0in;
        }
        p.tabIndent
        {
            text-indent: 30px;
        }
        .addEnter
        {
            font-family: Arial;
            margin-bottom: 10px;
        }
        .Box2
        {
            width: 100%;
            margin: 1cm auto;
            background-color: white;
        }
        .A4Paper
        {
            width: 21cm;
            height: 29.7cm;
            margin: 2.54cm 2cm 0.62cm 2.75cm;
        }
        A:link
        {
            color: blue;
        }
    </style>
</head>
<body language="javascript" leftmargin="50" topmargin="0" ms_positioning="GridLayout">
    <form id="form1" runat="server">
        <table id="MainTable" border="0" cellspacing="0" cellpadding="1" width="610" align="center">
            <tr id="tr_print" runat="server">
                <td colspan="2">
                </td>
            </tr>
            <tr>
                <td>
                    <table width="100%">
                        <tr style="font-weight: bold;">
                            <td class="styleCenter">
                                PERJANJIAN KREDIT
                                <p>
                                    Nomor : &nbsp;<asp:Label ID="Lbl_NoPK" runat="server"></asp:Label>
                                </p>
                                <p>
                                    Kredit SME Non-Revolving Maksimum&nbsp;<asp:Label ID="Lbl_maxKredit" runat="server"></asp:Label>
                                </p>
                            </td>
                        </tr>
                    </table>
                    <span> Pada hari ini &nbsp;<asp:Label ID="Lbl_Dday" runat="server"></asp:Label> tanggal&nbsp;<asp:Label ID="Lbl_DDate" runat="server"></asp:Label>, yang bertanda tangan di bawah ini :</span>
                    <table style="margin-top: 10px; margin-bottom:10px" class="styleJustify"> 
                        <tr>
                            <td>
                            </td>
                        </tr>
                        <tr> 
                            <td style="width: 30px; vertical-align: top; font-weight: bold;">I</td>
                            <td>
                                &nbsp;<asp:Label ID="Lbl_namaPemimpin" runat="server"></asp:Label>, 
                                selaku &nbsp;<asp:Label ID="Lbl_jabatanPemimpin" runat="server"></asp:Label> 
                                PT Bank Negara Indonesia (Persero) Tbk, 
                                dalam hal ini bertindak dalam jabatannya tersebut, dengan demikian berwenang bertindak untuk dan 
                                atas nama PT Bank Negara Indonesia (Persero) Tbk berkedudukan dan berkantor pusat 
                                di Jakarta Pusat, dengan alamat Jalan Jenderal Sudirman Kavling 1, untuk selanjutnya disebut <strong>BNI</strong>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top; font-weight: bold;">II</td>
                            <td>
                                &nbsp;<asp:Label ID="Lbl_namaDebitur" runat="server"></asp:Label>, 
                                lahir di &nbsp;<asp:Label ID="Lbl_tempatLahir" runat="server"></asp:Label>, 
                                pada tanggal &nbsp;<asp:Label ID="Lbl_tglLahir" runat="server"></asp:Label>,
                                selaku &nbsp;<asp:Label ID="Lbl_jabatanDebitur" runat="server"></asp:Label> 
                                dari Perseroan Terbatas &nbsp;<asp:Label ID="Lbl_namaPerseroan" runat="server"></asp:Label>,
                                berkedudukan di &nbsp;<asp:Label ID="Lbl_alamatPerseroan" runat="server"></asp:Label>,
                                untuk selanjutnya disebut <strong>PENERIMA KREDIT</strong>
                            </td>
                        </tr>
                    </table>
                    <div style="margin-bottom: 10px;">
                         BNI dan PENERIMA KREDIT, secara bersama-sama untuk selanjutnya disebut "<strong>Para Pihak</strong>" dan secara terpisah disebut "<strong>Pihak</strong>"
                    </div>
                    <div style="margin-bottom: 10px;">
                        Para Pihak, terlebih dahulu menerangkan bahwa:
                    </div>
                    <table style="margin-top: 10px; margin-bottom:10px" class="styleJustify">
                        <tr>
                            <td style="width: 30px; vertical-align: top">1.</td>
                            <td>Bahwa PENERIMA KREDIT melalui Surat Nomor &nbsp;<asp:Label ID="Lbl_noSurat" runat="server"></asp:Label> 
                                telah mengajukan permohonan untuk memperoleh Fasilitas Kredit kepada BNI berupa &nbsp;<asp:Label ID="Lbl_jenisKredit" runat="server"></asp:Label> 
                                untuk &nbsp;<asp:Label ID="Lbl_tujuanKredit" runat="server"></asp:Label>.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">2.</td>
                            <td>BNI berdasarkan Surat Keputusan Kredit (SKK) Nomor &nbsp;<asp:Label ID="Lbl_noSKK" runat="server"></asp:Label>  
                                tanggal &nbsp;<asp:Label ID="Lbl_tglSKK" runat="server"></asp:Label>, 
                                yang merupakan bagian yang tidak terpisahkan dari Perjanjian Kredit ini, telah menyetujui permohonan 
                                PENERIMA KREDIT sebagaimana dimaksud pada butir 1 di atas yang diajukan oleh PENERIMA KREDIT, 
                                berupa &nbsp;<asp:Label ID="Lbl_bentukKredit" runat="server"></asp:Label> 
                                dengan maksimum sebesar &nbsp;<asp:Label ID="Lbl_maxKreditAngka" runat="server"></asp:Label> 
                                (terbilang &nbsp;<asp:Label ID="Lbl_maxKreditTerbilang" runat="server"></asp:Label>), yang akan didudukan pada Perjanjian ini.</td>
                        </tr>
                    </table>
                    <div style="margin-bottom: 10px;">
                        Berdasarkan hal-hal tersebut di atas, Para Pihak dengan ini sepakat dan setuju untuk
                        mengadakan Perjanjian Kredit dengan ketentuan-ketentuan dan syarat-syarat sebagai berikut:
                    </div>
                    
                    <table width="100%">
                         <tr style="font-weight: bold;">
                             <td class="styleCenter">
                                 Pasal 1
                                 <br /> DEFINISI
                             </td>
                         </tr>
                    </table>
                    <div style="margin-bottom: 10px; margin-top: 10px;">
                        Dalam Perjanjian Kredit ini yang dimaksud dengan:
                    </div>
                    <table style="margin-top: 10px; margin-bottom:10px" class="styleJustify">
                        <tr>
                            <td style="width: 30px; vertical-align: top">1.</td>
                            <td><strong>"Afiliasi"</strong> berarti (i) terkait dengan pihak mana pun yang secara langsung ataupun tidak langsung mengendalikan atau dikendalikan, atau berada dalam suatu pengendalian yang sama dengan PENERIMA KREDIT atau (ii) terkait dengan anak perusahaan, suatu perusahaan yang dimiliki atau dikendalikan oleh suatu perusahaan induk atau anak perusahaan lain mana pun dari perusahaan induk tersebut.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">2.</td>
                            <td><strong>"Agunan"</strong> berarti jaminan yang diserahkan PENERIMA KREDIT dan/atau pihak ketiga kepada BNI yang diikat dengan hak jaminan atau diikat dengan bentuk lainnya yang disepakati oleh Para Pihak, yang dimaksudkan untuk menjamin pelunasan Utang.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">3.</td>
                            <td><strong>"Angsuran"</strong> berarti sejumlah uang yang wajib dibayar setiap periode oleh PENERIMA KREDIT kepada BNI sebagai pembayaran kembali Baki Debet, sebagaimana dimaksud dalam Pasal 9 ayat (2) Perjanjian Kredit.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">4.</td>
                            <td><strong>"Baki Debet"</strong> berarti jumlah pokok Kredit yang telah ditarik dan belum dibayar kembali oleh PENERIMA KREDIT kepada BNI.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">5.</td>
                            <td><strong>"Biaya Administrasi"</strong> berarti biaya yang wajib dibayar oleh PENERIMA KREDIT kepada BNI atas pelaksanaan penatausahaan dokumen dan pemberian informasi oleh BNI kepada PENERIMA KREDIT untuk keperluan pengajuan Kredit baru, perpanjangan atau penambahan maksimum Kredit.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">6.</td>
                            <td><strong>"Break Cost"</strong> berarti selisih antara seluruh bunga yang seharusnya diterima oleh BNI terhitung sejak tanggal pembayaran dipercepat dilakukan sampai dengan tanggal jatuh tempo Kredit dibandingkan dengan jumlah bunga yang akan diterima oleh BNI melalui penempatan dana antar bank sebesar jumlah Baki Debet yang dilakukan pembayaran dipercepat.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">7.</td>
                            <td><strong>"Bunga"</strong> berarti bunga Kredit yaitu sejumlah uang yang wajib dibayar secara berkala oleh PENERIMA KREDIT kepada BNI atas penggunaan fasilitas Kredit, sebagaimana dimaksud Pasal 10 Perjanjian Kredit.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">8.</td>
                            <td><strong>"Cross Collateral"</strong> berarti sifat saling menanggung atas Agunan untuk menjamin kewajiban pembayaran yang timbul berdasarkan Perjanjian Kredit dan/atau perjanjian lainnya antara BNI dengan PENERIMA KREDIT dan/atau Afiliasi PENERIMA KREDIT yang telah ada atau yang akan dibuat di kemudian hari.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">9.</td>
                            <td><strong>"Current Ratio"</strong> berarti perbandingan antara aset lancar dan hutang lancar pada Laporan Keuangan Home Statement atau audited perusahaan PENERIMA KREDIT.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">10.</td>
                            <td><strong>"Dana Debt Service Reserve Account" atau disingkat "Dana DSRA"</strong> berarti dana yang wajib dicadangkan oleh PENERIMA KREDIT di Rekening Escrow.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">11.</td>
                            <td><strong>"Debt Equity Ratio"</strong> berarti perbandingan antara Total Hutang dengan Modal.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">12.</td>
                            <td><strong>"Debt Service Coverage Ratio"</strong> berarti perbandingan EBITDA dengan kewajiban angsuran jatuh tempo dan bunga pada Laporan Keuangan Home Statement atau audited perusahaan PENERIMA KREDIT.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">13.</td>
                            <td><strong>"Denda"</strong> berarti sejumlah uang yang harus dibayar oleh PENERIMA KREDIT kepada BNI karena tidak dipenuhinya kewajiban PENERIMA KREDIT berdasarkan Perjanjian Kredit.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">14.</td>
                            <td><strong>"Denda Tunggakan"</strong> berarti denda yang wajib dibayar oleh PENERIMA KREDIT kepada BNI atas adanya Tunggakan.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">15.</td>
                            <td><strong>"Earning Before Interest, Taxes, Depreciation, and Amortization" atau disingkat "EBITDA"</strong> berarti pendapatan sebelum bunga, pajak, depresiasi, dan amortisasi.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">16.</td>
                            <td><strong>"Hari Kalender"</strong> adalah setiap hari tanpa terkecuali dalam 1 (satu) tahun Gregorian Calendar yaitu hari Senin, Selasa, Rabu, Kamis, Jumat, Sabtu, dan Minggu.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">17.</td>
                            <td><strong>"Hari Kerja"</strong> berarti hari-hari dimana BNI beroperasi untuk menjalankan usahanya dan pada saat itu Bank Indonesia buka untuk menyelenggarakan kliring antar bank.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">18.</td>
                            <td><strong>"Jangka Waktu Penarikan"</strong> berarti batas waktu yang ditetapkan dan disediakan oleh BNI kepada PENERIMA KREDIT untuk dapat melakukan penarikan Kredit.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">19.</td>
                            <td><strong>"Keadaan Cedera Janji (Wanprestasi)"</strong> berarti Keadaan Cedera Janji (Wanprestasi) sebagaimana dimaksud pada Pasal 23 ayat (1) Perjanjian Kredit ini.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">20.</td>
                            <td><strong>"Kendali (Kontrol)"</strong> berarti suatu kondisi dimana suatu pihak Afiliasi yang memiliki kuasa secara langsung atau tidak langsung, untuk: (a) mengeluarkan atau mengendalikan lebih dari 50% (lima puluh persen) dari jumlah maksimum suara yang dapat dikeluarkan pada suatu rapat umum pemegang saham; (b) menunjuk atau memberhentikan semua, atau mayoritas, direktur atau pejabat lainnya yang setara dari suatu pihak; atau (c) memberikan arahan yang terkait dengan kebijakan operasional dan finansial yang wajib dipatuhi oleh direktur atau pejabat lain yang setara dari pihak yang memiliki lebih dari 50% (lima puluh persen) dari modal yang disetor dan ditempatkan.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">21.</td>
                            <td><strong>"Kredit"</strong> berarti fasilitas Kredit sesuai dengan peraturan perundang-undangan di bidang perbankan, yang disediakan oleh BNI kepada PENERIMA KREDIT, sebagaimana dimaksud Pasal 3 Perjanjian Kredit, yang dapat dipergunakan oleh PENERIMA KREDIT setelah dipenuhinya syarat-syarat penarikan Kredit.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">22.</td>
                            <td><strong>"Maksimum Kredit"</strong> berarti jumlah tertinggi dari Kredit yang dapat ditarik oleh PENERIMA KREDIT, sebagaimana dimaksud pada Pasal 2 Perjanjian Kredit ini, apabila PENERIMA KREDIT telah memenuhi semua syarat yang ditetapkan oleh BNI.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">23.</td>
                            <td><strong>"Perjanjian Kredit"</strong> berarti Perjanjian ini berikut seluruh penambahan, perubahan, perpanjangan dan/atau pembaharuannya yang disepakati di kemudian hari oleh Para Pihak.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">24.</td>
                            <td><strong>"Provisi"</strong> berarti biaya yang wajib dibayar oleh PENERIMA KREDIT kepada BNI sehubungan dengan penyediaan Kredit.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">25.</td>
                            <td><strong>"Rekening Afiliasi"</strong> berarti rekening giro atas nama PENERIMA KREDIT yang dibuka di BNI Kantor Cabang &nbsp;<asp:Label ID="Lbl_namaCabang" runat="server"></asp:Label>.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">26.</td>
                            <td><strong>"Rekening Escrow"</strong> berarti rekening giro atas nama PENERIMA KREDIT yang dibuka di BNI Kantor Cabang &nbsp;<asp:Label ID="Lbl_namaCabangEscrow" runat="server"></asp:Label>, yang tidak diterbitkan cek/bilyet giro sesuai dengan ketentuan yang berlaku di BNI, antara lain untuk keperluan menampung Dana DSRA.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">27.</td>
                            <td><strong>"Rekening Pinjaman"</strong> berarti rekening yang dibuka oleh BNI untuk mencatat dan mengadministrasikan pencairan fasilitas Kredit dan pembayaran kewajiban PENERIMA KREDIT.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">28.</td>
                            <td><strong>"Sifat Kredit Non-Revolving"</strong> berarti Kredit yang diberikan BNI kepada PENERIMA KREDIT dimana PENERIMA KREDIT tidak dapat melakukan penarikan kembali atas jumlah Baki Debet yang telah dibayarkan.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">29.</td>
                            <td><strong>"Suku Bunga"</strong> berarti tarif Bunga dalam bentuk persentase yang berlaku di BNI dari waktu ke waktu.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">30.</td>
                            <td><strong>"Tunggakan"</strong> berarti kewajiban pembayaran oleh PENERIMA KREDIT yang belum dilunasi pada saat kewajiban tersebut jatuh tempo berdasarkan Perjanjian Kredit baik berupa pembayaran Baki Debet, Bunga, Denda, dan/atau biaya-biaya yang terutang lainnya.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">31.</td>
                            <td><strong>"Utang"</strong> berarti seluruh jumlah uang yang telah jatuh tempo dan wajib dibayar pada suatu waktu oleh PENERIMA KREDIT kepada BNI berdasarkan Perjanjian Kredit yang meliputi Baki Debet, Bunga, Denda, Break Cost dan/atau biaya-biaya yang terutang lainnya yang wajib dibayar oleh PENERIMA KREDIT kepada BNI.</td>
                        </tr>
                    </table>

                    <table width="100%">
                         <tr style="font-weight: bold;">
                             <td class="styleCenter">
                                 Pasal 2
                                 <br /> MAKSIMUM KREDIT
                             </td>
                         </tr>
                    </table>
                    <div style="margin-bottom: 10px; margin-top: 10px;">
                        Maksimum Kredit yang diberikan BNI kepada PENERIMA KREDIT adalah sebesar 
                        Rp &nbsp;<asp:Label ID="Lbl_maxKreditAmount" runat="server"></asp:Label>
                        (terbilang &nbsp;<asp:Label ID="Lbl_maxKreditAmount_Terbilang" runat="server"></asp:Label> Rupiah).
                    </div>

                    <table width="100%">
                         <tr style="font-weight: bold;">
                             <td class="styleCenter">
                                 Pasal 3
                                 <br /> BENTUK DAN TUJUAN KREDIT
                             </td>
                         </tr>
                    </table>
                    <div style="margin-bottom: 10px; margin-top: 10px;">
                        BNI memberikan fasilitas Kredit kepada PENERIMA KREDIT berupa &nbsp;<asp:Label ID="Lbl_bentukKredit2" runat="server"></asp:Label>
                        dengan tujuan untuk membiayai &nbsp;<asp:Label ID="Lbl_tujuanKredit2" runat="server"></asp:Label>.
                    </div>

                    <table width="100%">
                         <tr style="font-weight: bold;">
                             <td class="styleCenter">
                                 Pasal 4
                                 <br /> SIFAT KREDIT
                             </td>
                         </tr>
                    </table>
                    <div style="margin-bottom: 10px; margin-top: 10px;">
                        Bentuk / sifat Kredit adalah Non-Revolving.
                    </div>

                    <table width="100%">
                         <tr style="font-weight: bold;">
                             <td class="styleCenter">
                                 Pasal 5
                                 <br /> JANGKA WAKTU
                             </td>
                         </tr>
                    </table>
                    <table style="margin-top: 10px; margin-bottom:10px" class="styleJustify">
                        <tr>
                            <td style="width: 30px; vertical-align: top">(1)</td>
                            <td>Jangka Waktu Kredit adalah &nbsp;<asp:Label ID="Lbl_jangkaWaktuAngka" runat="server"></asp:Label> 
                                (terbilang &nbsp;<asp:Label ID="Lbl_jangkaWaktuTerbilang" runat="server"></asp:Label>) 
                                sejak penandatanganan Perjanjian Kredit, atau terhitung sejak tanggal &nbsp;<asp:Label ID="Lbl_jangkaWaktuAwal" runat="server"></asp:Label> 
                                sampai dengan tanggal &nbsp;<asp:Label ID="Lbl_jangkaWaktuAkhir" runat="server"></asp:Label>.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(2)</td>
                            <td>Jangka Waktu Penarikan Kredit (Availability Period) adalah selama 12 (dua belas) bulan.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(3)</td>
                            <td>Pembayaran Baki Debet dilakukan sesuai jadwal sebagaimana dimaksud pada Lampiran II Perjanjian Kredit ini.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(4)</td>
                            <td>Dengan tetap memperhatikan dan tanpa mengesampingkan jadwal pembayaran sebagaimana dimaksud pada ayat (3) Pasal ini, 
                                PENERIMA KREDIT wajib membayar kepada BNI secara seketika dan sekaligus seluruh Utang dan biaya-biaya lainnya yang 
                                harus dibayar oleh PENERIMA KREDIT kepada BNI saat terjadinya pengakhiran Kredit sebagaimana dimaksud dalam Pasal 24 ayat (1) Perjanjian Kredit ini.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(5)</td>
                            <td>Jika tanggal kewajiban pembayaran Utang yang timbul dari Perjanjian Kredit jatuh pada hari di luar Hari Kerja, 
                                maka PENERIMA KREDIT wajib melakukan pembayaran Utang selambat-lambatnya pada 1 (satu) Hari Kerja sebelumnya.</td>
                        </tr>
                    </table>

                    <table width="100%">
                         <tr style="font-weight: bold;">
                             <td class="styleCenter">
                                 Pasal 6
                                 <br /> BIAYA ADMINISTRASI, PROVISI, DAN BIAYA LAIN
                             </td>
                         </tr>
                    </table>
                    <table style="margin-top: 10px; margin-bottom:10px" class="styleJustify">
                        <tr>
                            <td style="width: 30px; vertical-align: top">(1)</td>
                            <td>Atas Kredit yang diberikan oleh BNI, PENERIMA KREDIT wajib membayar Provisi dengan ketentuan sebagai berikut:
                                <br/><br/>
                                a. Provisi harus dibayar oleh PENERIMA KREDIT sekaligus pada saat ditandatanganinya Perjanjian Kredit.
                                <br/><br/>
                                b. Provisi tidak dapat diminta kembali oleh PENERIMA KREDIT sekalipun pada akhirnya Kredit tidak jadi dipergunakan.
                                <br/><br/>
                                c. Provisi dikenakan sebesar &nbsp;<asp:Label ID="Lbl_provisiAngka" runat="server"></asp:Label>% 
                                (terbilang &nbsp;<asp:Label ID="Lbl_provisiTerbilang" runat="server"></asp:Label> persen) per tahun 
                                dihitung dari Maksimum Kredit sebagaimana dimaksud Pasal 2 Perjanjian Kredit ini.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(2)</td>
                            <td>Biaya Administrasi atas pemberian Kredit adalah sebesar Rp &nbsp;<asp:Label ID="Lbl_biayaAdminAngka" runat="server"></asp:Label> 
                                (terbilang &nbsp;<asp:Label ID="Lbl_biayaAdminTerbilang" runat="server"></asp:Label> Rupiah) 
                                yang harus dibayar PENERIMA KREDIT pada saat Perjanjian Kredit ditandatangani.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(3)</td>
                            <td>Biaya Administrasi tidak dapat diminta kembali oleh PENERIMA KREDIT sekalipun pada akhirnya Kredit tidak jadi dipergunakan.</td>
                        </tr>
                    </table>

                    <table width="100%">
                         <tr style="font-weight: bold;">
                             <td class="styleCenter">
                                 Pasal 7
                                 <br /> BIAYA
                             </td>
                         </tr>
                    </table>
                    <div style="margin-bottom: 10px; margin-top: 10px;">
                        Semua biaya yang timbul karena dan untuk pelaksanaan Perjanjian Kredit ini menjadi beban dan wajib dibayar oleh PENERIMA KREDIT, 
                        termasuk namun tidak terbatas pada biaya yang timbul sehubungan dengan pembuatan, pengikatan, pendaftaran, dan/atau 
                        penyempurnaan atas pengikatan Agunan, atau dokumen lain yang dibuat sehubungan dengan Perjanjian Kredit, pembayaran Utang, 
                        biaya penggunaan jasa konsultan, biaya Notaris, biaya lainnya, ongkos-ongkos, dan/atau pengeluaran-pengeluaran lain yang telah 
                        dibayar oleh BNI untuk melindungi atau melaksanakan hak-haknya berdasarkan Perjanjian Kredit dan/atau perjanjian pengikatan atas Agunan 
                        (termasuk pajak-pajak, bea-bea dan pungutan-pungutan yang wajib dibayar sesuai dengan peraturan yang berlaku) sepenuhnya menjadi beban PENERIMA KREDIT.
                    </div>

                    <table width="100%">
                         <tr style="font-weight: bold;">
                             <td class="styleCenter">
                                 Pasal 8
                                 <br /> PENARIKAN KREDIT
                             </td>
                         </tr>
                    </table>
                    <table style="margin-top: 10px; margin-bottom:10px" class="styleJustify">
                        <tr>
                            <td style="width: 30px; vertical-align: top">(1)</td>
                            <td>PENERIMA KREDIT dapat melakukan penarikan Kredit dan BNI akan menyediakan Kredit sebagaimana dimaksud dalam Perjanjian Kredit ini, 
                                apabila pada tanggal penarikan Kredit yang diajukan: &nbsp;<asp:Label ID="Lbl_syaratPenarikan1" runat="server"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(2)</td>
                            <td>PENERIMA KREDIT dapat melakukan penarikan Kredit setiap saat selama Jangka Waktu Penarikan apabila PENERIMA KREDIT 
                                telah memenuhi syarat-syarat penarikan Kredit sebagaimana dimaksud pada ayat (1) Pasal ini, dengan menyampaikan Surat 
                                Permohonan Pencairan Kredit kepada BNI yang tidak dapat dibatalkan kembali selambat-lambatnya 3 (tiga) hari kerja sebelum 
                                tanggal pencairan fasilitas Kredit yang dikehendaki.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(3)</td>
                            <td>Penarikan Kredit dilakukan dengan cara BNI memindahbukukan dana Kredit dari Rekening Pinjaman ke dalam Rekening Afiliasi 
                                untuk dapat digunakan oleh PENERIMA KREDIT sesuai dengan tujuan pemberian Kredit berdasarkan Perjanjian Kredit ini.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(4)</td>
                            <td>Penarikan Kredit hanya dapat dilakukan pada Hari Kerja dalam Jangka Waktu Penarikan sepanjang tidak melebihi jumlah Maksimum Kredit 
                                sebagaimana dimaksud pada Pasal 2 Perjanjian Kredit. BNI tidak berkewajiban untuk menyetujui penarikan Kredit yang diajukan oleh PENERIMA KREDIT, 
                                apabila permintaan penarikan Kredit dilakukan setelah terlampauinya Jangka Waktu Penarikan, tanpa adanya kewajiban dari BNI untuk memberitahukan 
                                tidak dipenuhinya permintaan penarikan Kredit tersebut.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(5)</td>
                            <td>PENERIMA KREDIT tidak dapat melakukan penarikan kembali atas jumlah Kredit yang telah ditarik walaupun atas jumlah penarikan Kredit 
                                tersebut telah dilunasi oleh PENERIMA KREDIT.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(6)</td>
                            <td>Tunduk pada syarat-syarat yang berlaku pada Perjanjian Kredit, fasilitas Kredit yang diberikan oleh BNI kepada PENERIMA KREDIT adalah 
                                secara tidak terikat. BNI dapat membatalkan fasilitas Kredit yang belum ditarik (undrawn balance) sewaktu-waktu, apabila berdasarkan 
                                penilaian BNI, kualitas kredit PENERIMA KREDIT menurun menjadi kurang lancar, diragukan, atau macet, atau apabila hal tersebut akan 
                                mengakibatkan terjadinya pelanggaran terhadap ketentuan/peraturan perundang-undangan yang berlaku termasuk pada ketentuan tentang 
                                Batas Maksimum Pemberian Kredit (BMPK).
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(7)</td>
                            <td>BNI dapat menolak penarikan Kredit apabila PENERIMA KREDIT dan/atau Afiliasi dari PENERIMA KREDIT tidak berada pada kualitas 
                                Kredit lancar (kolektibilitas 1) berdasarkan Sistem Layanan Informasi Keuangan (SLIK) Otoritas Jasa Keuangan.
                            </td>
                        </tr>
                    </table>

                    <table width="100%">
                         <tr style="font-weight: bold;">
                             <td class="styleCenter">
                                 Pasal 9
                                 <br /> PEMBAYARAN KEMBALI BAKI DEBET
                             </td>
                         </tr>
                    </table>
                    <table style="margin-top: 10px; margin-bottom:10px" class="styleJustify">
                        <tr>
                            <td style="width: 30px; vertical-align: top">(1)</td>
                            <td>PENERIMA KREDIT wajib melakukan pembayaran kembali atas Baki Debet.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(2)</td>
                            <td>PENERIMA KREDIT wajib melakukan pembayaran Angsuran kepada BNI sesuai dengan jadwal pembayaran Baki Debet sebagaimana dimaksud pada 
                                Pasal 5 ayat (3) Perjanjian Kredit ini, yang merupakan satu kesatuan dan bagian yang tidak terpisahkan dari Perjanjian Kredit ini. 
                                Jumlah pembayaran Angsuran yang telah dibayarkan oleh PENERIMA KREDIT, tidak dapat ditarik kembali atau dipergunakan kembali dengan alasan apapun.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(3)</td>
                            <td>Pembayaran Angsuran dilakukan oleh PENERIMA KREDIT dengan cara menyediakan dana pada Rekening Afiliasi minimal sebesar 1 (satu) kali 
                                kewajiban Angsuran pada bulan berjalan ditambah saldo minimum rekening Afiliasi, yang wajib tersedia selambat-lambatnya 7 (tujuh) Hari Kerja 
                                sebelum / pada tanggal pembayaran sebagaimana dimaksud pada Pasal 5 ayat (3) Perjanjian Kredit ini, dan lebih lanjut BNI akan melakukan 
                                pendebetan untuk keperluan pembayaran Baki Debet yang jatuh tempo berdasarkan Perjanjian Kredit ini.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(4)</td>
                            <td>Percepatan Pembayaran Wajib: PENERIMA KREDIT harus melakukan Percepatan Pembayaran Wajib dalam hal terjadinya peristiwa-peristiwa tertentu 
                                sebagaimana diatur dalam Pasal 9 ayat (4) Perjanjian Kredit ini.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(5)</td>
                            <td>Prepayment (Percepatan Pembayaran): PENERIMA KREDIT dapat melakukan pembayaran kembali seluruh maupun sebagian pinjaman lebih cepat 
                                dari tanggal jatuh tempo, dengan ketentuan sebagaimana diatur dalam Perjanjian Kredit ini.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(6)</td>
                            <td>PENERIMA KREDIT diperkenankan melakukan pelunasan dipercepat, baik sebagian maupun seluruhnya atas setiap jumlah uang yang 
                                terhutang kepada BNI sebelum jangka waktu Kredit berakhir dengan pemberitahuan tertulis terlebih dahulu selambat-lambatnya 
                                10 (sepuluh) hari Kerja sebelum tanggal rencana pelaksanaan pelunasan dipercepat, dengan ketentuan sebagaimana diatur dalam Perjanjian Kredit ini.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(7)</td>
                            <td>Semua kewajiban pembayaran uang berdasarkan Perjanjian Kredit ini dilakukan dalam mata uang yang sama dengan mata uang Kredit.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(8)</td>
                            <td>Pembukuan dan catatan-catatan yang ada pada BNI merupakan bukti yang cukup dan mengikat Para Pihak atas jumlah Utang PENERIMA KREDIT 
                                berdasarkan Perjanjian Kredit ini.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(9)</td>
                            <td>Untuk lebih menjamin kewajiban pembayaran Angsuran, sejak tanggal penandatanganan Perjanjian Kredit ini sampai dengan Utang PENERIMA KREDIT 
                                kepada BNI dinyatakan lunas oleh BNI, PENERIMA KREDIT wajib untuk menyediakan Dana DSRA dalam Rekening Afiliasi minimal sebanyak 1 (satu) 
                                kali angsuran bunga dan 1 (satu) kali angsuran pokok triwulanan untuk selanjutnya diblokir oleh BNI.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(10)</td>
                            <td>Dalam hal dana sebagaimana dimaksud dalam ayat (3) Pasal ini tidak dapat atau tidak cukup untuk memenuhi pembayaran kewajiban Angsuran, 
                                maka dengan atau tanpa permohonan PENERIMA KREDIT, BNI dapat dan oleh karenanya dengan ini diberikan kuasa oleh PENERIMA KREDIT untuk 
                                melakukan pendebetan atas Dana DSRA guna pemenuhan pembayaran kewajiban Angsuran.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(11)</td>
                            <td>Dalam hal BNI telah melakukan pendebetan atas Dana DSRA, PENERIMA KREDIT wajib menyediakan kembali Dana DSRA atas Angsuran sesuai jumlah 
                                yang ditetapkan dalam ayat (9) Pasal ini selambat-lambatnya &nbsp;<asp:Label ID="Lbl_topupDSRA" runat="server"></asp:Label> 
                                (terbilang &nbsp;<asp:Label ID="Lbl_topupDSRATerbilang" runat="server"></asp:Label>) Hari Kalender setelah Dana DSRA didebet oleh BNI.
                            </td>
                        </tr>
                    </table>

                    <table width="100%">
                         <tr style="font-weight: bold;">
                             <td class="styleCenter">
                                 Pasal 10
                                 <br /> BUNGA
                             </td>
                         </tr>
                    </table>
                    <table style="margin-top: 10px; margin-bottom:10px" class="styleJustify">
                        <tr>
                            <td style="width: 30px; vertical-align: top">(1)</td>
                            <td>PENERIMA KREDIT wajib membayar Bunga kepada BNI dengan Suku Bunga sebesar 
                                &nbsp;<asp:Label ID="Lbl_sukuBungaAngka" runat="server"></asp:Label> 
                                (terbilang &nbsp;<asp:Label ID="Lbl_sukuBungaTerbilang" runat="server"></asp:Label> persen).
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(2)</td>
                            <td>Besarnya Suku Bunga sebagaimana dimaksud pada ayat (1) Pasal ini sewaktu-waktu dapat ditinjau kembali untuk disesuaikan dengan tarif 
                                Suku Bunga yang berlaku di BNI dari waktu ke waktu yang akan diberitahukan secara tertulis oleh BNI kepada PENERIMA KREDIT antara lain 
                                dalam bentuk rekening koran, surat pemberitahuan tertulis lainnya, atau pemberitahuan secara elektronik yang merupakan satu kesatuan 
                                yang tidak terpisahkan dari Perjanjian Kredit ini.
                            </td>
                        </tr>
                    </table>

                    <table width="100%">
                         <tr style="font-weight: bold;">
                             <td class="styleCenter">
                                 Pasal 11
                                 <br /> DENDA TUNGGAKAN DAN DENDA LAINNYA
                             </td>
                         </tr>
                    </table>
                    <table style="margin-top: 10px; margin-bottom:10px" class="styleJustify">
                        <tr>
                            <td style="width: 30px; vertical-align: top">(1)</td>
                            <td>Apabila PENERIMA KREDIT memiliki Tunggakan, maka PENERIMA KREDIT dikenakan Denda Tunggakan sebesar 
                                2% (dua persen) per tahun di atas Suku Bunga yang berlaku, yang dihitung sejak terjadinya Tunggakan sampai dengan 
                                tanggal BNI menerima pembayaran Tunggakan tersebut dari PENERIMA KREDIT.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(2)</td>
                            <td>Setiap jumlah yang tidak dibayarkan (termasuk namun tidak terbatas pada biaya yang belum dibayarkan, Bunga dan/ atau 
                                pembayaran kembali jumlah pokok akan dikenakan Suku Bunga Cidera Janji sebesar 2% (dua persen) per tahun di atas 
                                Suku Bunga yang berlaku, yang diperhitungkan setelah tanggal jatuh tempo pembayaran sampai dengan tanggal aktual pembayaran 
                                jumlah yang tertunggak.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(3)</td>
                            <td>Perhitungan Denda tersebut pada ayat (1) dan (2) Pasal ini dilakukan secara harian atas dasar pembagi tetap, yaitu 
                                360 (tiga ratus enam puluh) Hari Kalender dalam setahun.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(4)</td>
                            <td>BNI melakukan pembebanan atas Denda sebagaimana dimaksud pada ayat (1) dan (2) Pasal ini dengan mendebet dana pada 
                                Rekening Afiliasi atau rekening lain yang ditunjuk oleh PENERIMA KREDIT.
                            </td>
                        </tr>
                    </table>

                    <table width="100%">
                         <tr style="font-weight: bold;">
                             <td class="styleCenter">
                                 Pasal 12
                                 <br /> PERHITUNGAN DAN PEMBAYARAN BUNGA
                             </td>
                         </tr>
                    </table>
                    <table style="margin-top: 10px; margin-bottom:10px" class="styleJustify">
                        <tr>
                            <td style="width: 30px; vertical-align: top">(1)</td>
                            <td>Perhitungan atas Bunga dilakukan setiap bulannya yang diperhitungkan sejak tanggal 26 bulan sebelumnya sampai dengan tanggal 26 bulan berjalan.</td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(2)</td>
                            <td>Perhitungan Bunga untuk setiap periode berlakunya suku Bunga sebagaimana dimaksud ayat (1) Pasal ini dilakukan secara harian atas 
                                dasar pembagi tetap 360 (tiga ratus enam puluh) hari dalam setahun dan dihitung dari Baki Debet.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(3)</td>
                            <td>Pembayaran Bunga wajib dilakukan oleh PENERIMA KREDIT pada tanggal 25 (dua puluh lima) setiap bulannya dengan cara menyediakan 
                                Dana DSPA / dana 1 (satu) kali perkiraan Bunga berjalan selambat-lambatnya 7 (tujuh) Hari Kerja sebelum tanggal pembebanan Bunga pada 
                                Rekening Afiliasi, untuk selanjutnya didebet oleh BNI.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(4)</td>
                            <td>Untuk lebih menjamin kewajiban pembayaran Bunga, sejak tanggal penandatanganan Perjanjian Kredit ini sampai dengan Utang PENERIMA KREDIT 
                                kepada BNI dinyatakan lunas oleh BNI, PENERIMA KREDIT wajib untuk menyediakan Dana DSRA dalam Rekening Afiliasi minimal sebanyak 1 (satu) 
                                kali angsuran bunga dan 1 (satu) kali angsuran pokok triwulanan (Jumlah Minimum DSRA) untuk selanjutnya diblokir oleh BNI.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(5)</td>
                            <td>Dalam hal dana DSPA/dana sebagaimana dimaksud dalam ayat (3) Pasal ini tidak dapat atau tidak cukup untuk memenuhi pembayaran kewajiban 
                                Bunga terutang, maka dengan atau tanpa permohonan PENERIMA KREDIT, BNI dapat dan oleh karenanya dengan ini diberikan kuasa oleh PENERIMA KREDIT 
                                untuk melakukan pendebetan atas Dana DSRA guna pemenuhan pembayaran kewajiban Bunga terutang.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(6)</td>
                            <td>Dalam hal BNI telah melakukan pendebetan atas Dana DSRA, PENERIMA KREDIT wajib menyediakan kembali Dana DSRA atas Bunga sesuai jumlah 
                                yang ditetapkan dalam ayat (4) Pasal ini selambat-lambatnya 1 (satu) Hari Kalender setelah Dana DSRA didebet oleh BNI.
                            </td>
                        </tr>
                    </table>

                    <table width="100%">
                         <tr style="font-weight: bold;">
                             <td class="styleCenter">
                                 Pasal 13
                                 <br /> LARANGAN KELEBIHAN PENARIKAN
                             </td>
                         </tr>
                    </table>
                    <div style="margin-bottom: 10px; margin-top: 10px;">
                        Tanpa persetujuan tertulis dari BNI, PENERIMA KREDIT dilarang untuk menarik Kredit melampaui Maksimum Kredit sebagaimana ditentukan dalam Pasal 2 Perjanjian Kredit ini.
                    </div>

                    <table width="100%">
                         <tr style="font-weight: bold;">
                             <td class="styleCenter">
                                 Pasal 14
                                 <br /> PENYELENGGARAAN REKENING PINJAMAN
                             </td>
                         </tr>
                    </table>
                    <table style="margin-top: 10px; margin-bottom:10px" class="styleJustify">
                        <tr>
                            <td style="width: 30px; vertical-align: top">(1)</td>
                            <td>Untuk pelaksanaan Perjanjian Kredit ini, BNI membuka dan menyelenggarakan Rekening Pinjaman melalui Kantor BNI Cabang 
                                &nbsp;<asp:Label ID="Lbl_namaCabangPinjaman" runat="server"></asp:Label> dan/atau cabang lain yang ditunjuk oleh BNI. 
                                Dengan ditandatanganinya Perjanjian Kredit ini, maka PENERIMA KREDIT dengan ini memberikan kuasa kepada BNI untuk membuka Rekening Pinjaman.
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30px; vertical-align: top">(2)</td>
                            <td>Untuk keperluan penarikan Kredit, PENERIMA KREDIT wajib membuka Rekening Giro di BNI.</td>
                        </tr>
                    </table>

                    <table width="100%">
                         <tr style="font-weight: bold;">
                             <td class="styleCenter">
                                 Pasal 15
                                 <br /> KUASA BANK ATAS REKENING PENERIMA KREDIT
                             </td>
                         </tr>
                    </table>
                    <div style="margin-bottom: 10px; margin-top: 10px;">
                        PENERIMA KREDIT dengan ini memberikan kuasa kepada BNI, kuasa mana merupakan bagian yang tidak terpisahkan dari Perjanjian Kredit ini, 
                        yang tidak akan berakhir oleh sebab-sebab apa pun, termasuk akan tetapi tidak terbatas pada sebab-sebab yang ditentukan dalam Pasal 1813, 
                        Pasal 1814 dan Pasal 1816 Kitab Undang-Undang Hukum Perdata Republik Indonesia, untuk sewaktu-waktu tanpa memerlukan persetujuan terlebih dahulu 
                        dari PENERIMA KREDIT untuk membebani dan/atau mendebet Rekening Afiliasi dan/atau Rekening Pinjaman dan/atau rekening lain milik PENERIMA KREDIT 
                        yang ada pada BNI, termasuk memindahbukukan dana dari Rekening Afiliasi ke rekening pihak ketiga atau rekening lain yang ditunjuk yang terdapat di BNI 
                        dan membayar Angsuran, Bunga, Tunggakan, Denda, Denda Tunggakan, premi asuransi, biaya-biaya pengikatan barang Agunan, Biaya Administrasi dan 
                        biaya lainnya, yang timbul karena dan untuk pelaksanaan Perjanjian Kredit.
                    </div>

                    <p style="text-align: center; font-weight: bold; margin-top: 30px;">---SISA ISI PERJANJIAN DAN PASAL SELANJUTNYA DILANJUTKAN DI HALAMAN BERIKUTNYA---</p>
                    <p style="text-align: center; margin-top: 30px;">Pasal 16 s/d Pasal 37 serta Lampiran I dan II</p>
                    <p style="text-align: center; margin-top: 20px; font-style: italic;">Dokumen ini adalah versi ringkas. Untuk versi lengkap, lihat file asli.</p>

                </td>
            </tr>
        </table>
    </form>
</body>
</html>
