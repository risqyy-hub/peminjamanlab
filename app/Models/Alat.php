<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;
class Alat extends Model { protected $table='alat'; protected $primaryKey='id_alat'; protected $guarded=[]; public function kategori(){return $this->belongsTo(Kategori::class,'id_kategori','id_kategori');} public function units(){return $this->hasMany(UnitAlat::class,'id_alat','id_alat');} public function peminjaman(){return $this->hasMany(Peminjaman::class,'id_alat','id_alat');} }
