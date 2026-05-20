<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\User;
use App\Models\Absensi;
use Illuminate\Support\Facades\Hash;

class ApiController extends Controller
{
    public function register(Request $request)
    {
        $user = User::create([
            'name' => $request->name,
            'email' => $request->email,
            'password' => Hash::make($request->password),
            'role' => $request->role,
            'nis' => $request->nis
        ]);
        return response()->json($user, 201);
    }

    public function login(Request $request)
    {
        $user = User::where('email', $request->email)->first();

        if (!$user) {
            return response()->json(['msg' => 'Email tidak ditemukan'], 401);
        }

        if (!Hash::check($request->password, $user->password)) {
            return response()->json(['msg' => 'Password salah'], 401);
        }

        return response()->json([
            'status' => 'success',
            'user' => $user
        ], 200);
    }

    public function storeAbsen(Request $request)
    {
        $absen = Absensi::create([
            'user_id' => $request->user_id,
            'tanggal' => now()->format('Y-m-d'),
            'status' => $request->status,
            'keterangan' => $request->keterangan
        ]);
        return response()->json($absen, 200);
    }

    public function rekapUstadz()
    {
        return response()->json(Absensi::with('user')->orderBy('id', 'desc')->get(), 200);
    }

    public function rekapSantri($id)
    {
        return response()->json(Absensi::with('user')->where('user_id', $id)->orderBy('id', 'desc')->get(), 200);
    }
}
