<?php
namespace App\Services;
use App\Models\LogAktivitas;
class ActivityLogger { public static function record(?int $user, string $action, string $details=''): void { LogAktivitas::create(['id_user'=>$user,'aktivitas'=>$action,'keterangan'=>$details,'waktu'=>now()]); } }
