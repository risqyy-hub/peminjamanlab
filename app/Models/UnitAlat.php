<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;
class UnitAlat extends Model {protected $table='unit_alat';protected $primaryKey='id_unit';protected $guarded=[];public function alat(){return $this->belongsTo(Alat::class,'id_alat','id_alat');}}
