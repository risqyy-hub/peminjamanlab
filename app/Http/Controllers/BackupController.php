<?php
namespace App\Http\Controllers;
use Illuminate\Http\Response;
use Illuminate\Support\Facades\DB;
class BackupController extends Controller {
 public function download(): Response { $tables=['users','kategori','alat','peminjaman','pengembalian','log_aktivitas','unit_alat','peminjaman_unit','opname_sesi','opname_scan'];$sql="-- LABTRACK data backup; database db_peminjaman_alat2\nSET FOREIGN_KEY_CHECKS=0;\n";foreach($tables as $table){$cols=DB::getSchemaBuilder()->getColumnListing($table);$rows=DB::table($table)->get();if(!$rows->count())continue;$quoted=array_map(fn($c)=>'`'.str_replace('`','``',$c).'`',$cols);foreach($rows->chunk(100) as $chunk){$sql.='INSERT INTO `'.$table.'` ('.implode(',',$quoted).") VALUES\n";$values=[];foreach($chunk as $row){$vals=[];foreach($cols as $col){$v=$row->$col;$vals[]=$v===null?'NULL':DB::getPdo()->quote((string)$v);}$values[]='('.implode(',',$vals).')';}$sql.=implode(",\n",$values).";\n";}}$sql.="SET FOREIGN_KEY_CHECKS=1;\n";return response($sql,200,['Content-Type'=>'application/sql; charset=utf-8','Content-Disposition'=>'attachment; filename=labtrack-backup-'.now()->format('Ymd-His').'.sql']); }
}
