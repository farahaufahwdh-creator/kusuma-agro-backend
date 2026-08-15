<?php
defined('BASEPATH') OR exit('No direct script access allowed');
// application/controllers/api/Upload.php
// Endpoint ini yang dipanggil tombol "Upload" di Admin Panel (pkg-image-file,
// fb-image-file, dll lewat uploadAndFill()/idUploadAndFill()). Sebelumnya
// belum ada file controller-nya sama sekali walau sudah didaftarkan di
// routes.php ($route['api/upload']), jadi setiap upload foto akan gagal 404.

class Upload extends CI_Controller
{
    public function __construct()
    {
        parent::__construct();

        header('Access-Control-Allow-Origin: *');
        header('Access-Control-Allow-Methods: POST, OPTIONS');
        header('Access-Control-Allow-Headers: Content-Type, Authorization');

        if ($this->input->method() === 'options') {
            http_response_code(200);
            exit();
        }
    }

    private function json($data, $code = 200)
    {
        http_response_code($code);
        header('Content-Type: application/json');
        echo json_encode($data);
    }

    // POST /api/upload  (multipart/form-data, field file: "image", opsional field teks: "folder")
    // Balikan: { success: true, path: "uploads/xxx.jpg" } -- path RELATIF terhadap root situs backend.
    // Front-end (admin & kusuma id) sendiri yang menempelkan origin di depannya (apiOrigin() + '/' + path).
    public function index()
    {
        if ($this->input->method() !== 'post') {
            return $this->json(['success' => false, 'error' => 'Metode tidak diizinkan, gunakan POST'], 405);
        }

        if (empty($_FILES['image']['name'])) {
            return $this->json(['success' => false, 'error' => 'Tidak ada file terkirim (field harus bernama "image")'], 400);
        }

        // Sub-folder opsional (dipakai Kusuma ID: idUploadAndFill mengirim field "folder")
        $subfolderRaw = $this->input->post('folder');
        $subfolder = $subfolderRaw ? preg_replace('/[^a-zA-Z0-9_-]/', '', $subfolderRaw) : '';

        $uploadDir = FCPATH . 'uploads/' . ($subfolder ? $subfolder . '/' : '');
        if (!is_dir($uploadDir)) {
            mkdir($uploadDir, 0755, true);
        }

        $config['upload_path']   = $uploadDir;
        $config['allowed_types'] = 'jpg|jpeg|png|gif|webp';
        $config['max_size']      = 4096; // KB (~4MB)
        $config['encrypt_name']  = true;

        $this->load->library('upload', $config);

        if (!$this->upload->do_upload('image')) {
            return $this->json(['success' => false, 'error' => strip_tags($this->upload->display_errors())], 400);
        }

        $fileData = $this->upload->data();
        $relativePath = 'uploads/' . ($subfolder ? $subfolder . '/' : '') . $fileData['file_name'];

        return $this->json(['success' => true, 'path' => $relativePath]);
    }
}
