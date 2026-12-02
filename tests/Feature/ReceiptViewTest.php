<?php
namespace Tests\Feature;

use App\Models\Alat;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Tests\TestCase;

class ReceiptViewTest extends TestCase
{
    use RefreshDatabase;

    public function test_receipt_page_renders_date_columns_stored_as_strings(): void
    {
        $category = DB::table('kategori')->insertGetId(['nama_kategori' => 'Komputer']);
        $borrower = User::create(['nama_lengkap' => 'Siswa Uji', 'username' => 'siswa-uji', 'password' => Hash::make('password'), 'role' => 'peminjam', 'status' => 'aktif']);
        $staff = User::create(['nama_lengkap' => 'Petugas Uji', 'username' => 'petugas-uji', 'password' => Hash::make('password'), 'role' => 'petugas', 'status' => 'aktif']);
        $alat = Alat::create(['id_kategori' => $category, 'kode_alat' => 'ALT-UJI', 'nama_alat' => 'Laptop Uji', 'stok' => 1, 'kondisi' => 'baik']);
        $id = DB::table('peminjaman')->insertGetId(['id_user' => $borrower->id_user, 'id_alat' => $alat->id_alat, 'id_petugas' => $staff->id_user, 'jumlah' => 1, 'tgl_pengajuan' => today()->toDateString(), 'tgl_pinjam' => today()->toDateString(), 'tgl_kembali_rencana' => today()->addDays(2)->toDateString(), 'status' => 'disetujui', 'created_at' => now(), 'updated_at' => now()]);
        DB::table('unit_alat')->insert(['id_alat' => $alat->id_alat, 'kode_aset' => 'UJI-0001', 'status_unit' => 'dipinjam', 'kondisi' => 'baik']);
        $this->actingAs($staff)->get("/peminjaman/$id/bukti")
            ->assertOk()
            ->assertSee('Laptop Uji')
            ->assertSee('Rencana kembali')
            ->assertSee('Cetak struk 78 mm')
            ->assertSee('Unduh PDF');
        $this->actingAs($staff)->get("/peminjaman/$id/bukti/pdf")
            ->assertOk()
            ->assertHeader('content-type', 'application/pdf');
    }
}
