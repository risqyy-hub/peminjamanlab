<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;
class Peminjaman extends Model {protected $table='peminjaman';protected $primaryKey='id_peminjaman';protected $guarded=[];public function alat(){return $this->belongsTo(Alat::class,'id_alat','id_alat');}public function peminjam(){return $this->belongsTo(User::class,'id_user','id_user');}public function pengembalian(){return $this->hasOne(Pengembalian::class,'id_peminjaman','id_peminjaman');}public function units(){return $this->belongsToMany(UnitAlat::class,'peminjaman_unit','id_peminjaman','id_unit');}}
