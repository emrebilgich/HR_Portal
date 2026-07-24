# HR Portal - PostgreSQL

Bu proje, bir şirketin departman, personel, proje atamaları ve yıllık izin taleplerini yönetmek amacıyla **PostgreSQL** kullanılarak  tasarlanmış ilişkisel veritabanı mimarisidir. 

## 🗄️ Veritabanı Şeması

1.  **departments:** Şirket içi departmanlar.
2.  **job_titles:** Unvanlar ve açıklamaları.
3.  **employees:** Temel personel bilgileri ve hiyerarşi (manager_id).
4.  **projects:** Şirket projeleri.
5.  **employee_projects:** Çoka-çok proje atamalarını tutan tablo.
6.  **leave_types:** İzin tipleri (Yıllık, Mazeret vb) ve default hak edişler.
7.  **leave_balances:** Personel bazlı yıllık bazda izin hak edişleri ve kalan gün takibi.
8.  **leave_requests:** Tarih kontrollü izin talepleri.
9.  **employee_history:** Güvenlik ve geçmiş takibi için log tablosu.
