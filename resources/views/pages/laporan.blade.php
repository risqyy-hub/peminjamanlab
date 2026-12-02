@extends('layouts.app')
@section('title', 'Laporan')
@section('content')
    <div class="row g-3 mb-3">
        @foreach ([['Total transaksi', $stats['transaksi']], ['Denda terkumpul', 'Rp '.number_format($stats['denda'], 0, ',', '.')], ['Pengembalian terlambat', $stats['terlambat']], ['Unit kondisi rusak', $stats['rusak']]] as [$label, $value])
            <div class="col-md-3">
                <div class="cardx">
                    <div class="eyebrow">{{ $label }}</div>
                    <div class="section-title mt-2">{{ $value }}</div>
                </div>
            </div>
        @endforeach
    </div>

    <section class="cardx mb-3">
        <form method="get" class="row g-2 align-items-center">
            <div class="col-12 col-md-6 col-xl-2">
                <input class="form-control" type="date" name="dari" value="{{ request('dari') }}">
            </div>
            <div class="col-12 col-md-6 col-xl-2">
                <input class="form-control" type="date" name="sampai" value="{{ request('sampai') }}">
            </div>
            <div class="col-12 col-md-6 col-xl-3">
                <select class="form-select" name="status">
                    <option value="">Semua status</option>
                    @foreach (['menunggu', 'disetujui', 'ditolak', 'dikembalikan'] as $status)
                        <option @selected(request('status') === $status)>{{ $status }}</option>
                    @endforeach
                </select>
            </div>
            <div class="col-12 col-xl-5">
                <div class="d-flex flex-wrap gap-2">
                    <button class="btn btn-orange flex-grow-1 text-nowrap">Filter</button>
                    <a class="btn btn-outline-muted flex-grow-1 text-nowrap" href="{{ route('laporan.export') }}">Unduh CSV</a>
                    @if (auth()->user()->role === 'admin')
                        <a class="btn btn-outline-muted flex-grow-1 text-nowrap" href="{{ route('backup.download') }}">Backup .sql</a>
                    @endif
                    <button class="btn btn-outline-muted flex-grow-1 text-nowrap" type="button" onclick="print()">Print</button>
                </div>
            </div>
        </form>
    </section>

    <section class="cardx">
        <div class="table-responsive">
            <table class="table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Peminjam</th>
                        <th>Alat</th>
                        <th>Status</th>
                        <th>Kembali</th>
                        <th>Terlambat</th>
                        <th>Denda</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach ($items as $peminjaman)
                        <tr>
                            <td>{{ $peminjaman->id_peminjaman }}</td>
                            <td>{{ $peminjaman->peminjam?->nama_lengkap }}</td>
                            <td>{{ $peminjaman->alat?->nama_alat }}</td>
                            <td>{{ ucfirst($peminjaman->status) }}</td>
                            <td>{{ $peminjaman->pengembalian?->tgl_kembali ?? '—' }}</td>
                            <td>{{ $peminjaman->pengembalian?->hari_terlambat ?? 0 }}</td>
                            <td>Rp {{ number_format($peminjaman->pengembalian?->denda ?? 0, 0, ',', '.') }}</td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
        {{ $items->links() }}
    </section>
@endsection
