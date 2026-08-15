<?php
defined('BASEPATH') OR exit('No direct script access allowed');
// Taruh file ini di: application/controllers/api/Signatureproducts.php
// (huruf besar cuma di awal! penting untuk server Linux yang case-sensitive)

class Signatureproducts extends CI_Controller
{
    public function __construct()
    {
        parent::__construct();
        $this->load->model('SignatureProduct_model');

        header('Access-Control-Allow-Origin: *');
        header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS');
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

    private function get_json_body()
    {
        return json_decode(file_get_contents('php://input'), true) ?? [];
    }

    private function extract_fields($input)
    {
        $data = [];
        foreach ([
            'name', 'slug', 'badge', 'effective_date', 'operating_hours_text',
            'image_url', 'short_desc', 'link_url', 'cart_subtitle', 'min_pax_note'
        ] as $f) {
            if (array_key_exists($f, $input)) $data[$f] = $input[$f];
        }
        if (array_key_exists('price', $input)) $data['price'] = (int)$input['price'];
        if (array_key_exists('display_order', $input)) $data['display_order'] = (int)$input['display_order'];
        if (array_key_exists('rows', $input)) $data['rows'] = $input['rows'];
        if (array_key_exists('gallery_images', $input)) $data['gallery_images'] = $input['gallery_images'];
        return $data;
    }

    // GET    /api/signature-products        -> daftar semua produk, urut display_order
    // GET    /api/signature-products/(id)   -> satu produk
    // POST   /api/signature-products        -> tambah produk baru
    // PUT    /api/signature-products/(id)   -> update produk
    // DELETE /api/signature-products/(id)   -> hapus produk
    public function index($id = null)
    {
        // Kalau tabelnya belum ada (migrasi signature_products_migration.sql
        // belum dijalankan), kembalikan pesan yang jelas alih-alih 500 kosong.
        if (!$this->db->table_exists('signature_products')) {
            return $this->json([
                'error' => 'Tabel signature_products belum ada di database. Jalankan file signature_products_migration.sql dulu, lalu coba lagi.'
            ], 500);
        }

        try {
            if ($this->input->method() === 'get') {
                if ($id) {
                    $p = $this->SignatureProduct_model->get_by_id($id);
                    if (!$p) return $this->json(['error' => 'Produk tidak ditemukan'], 404);
                    return $this->json($p);
                }
                return $this->json($this->SignatureProduct_model->get_all());
            }

            if ($this->input->method() === 'post') return $this->create();
            if ($this->input->method() === 'put') return $this->update($id);
            if ($this->input->method() === 'delete') return $this->delete($id);
        } catch (Exception $e) {
            return $this->json(['error' => 'Server error: ' . $e->getMessage()], 500);
        }
    }

    public function create()
    {
        $input = $this->get_json_body();
        $data = $this->extract_fields($input);
        $data['name'] = $data['name'] ?? '';
        $data['slug'] = (!empty($data['slug'])) ? $data['slug'] : ('signature-' . time());
        $data['operating_hours_text'] = $data['operating_hours_text'] ?? 'Buka Setiap Hari (08:00 - 16:00 WIB)';

        $newId = $this->SignatureProduct_model->create($data);
        return $this->json($this->SignatureProduct_model->get_by_id($newId), 201);
    }

    public function update($id)
    {
        $input = $this->get_json_body();
        $data = $this->extract_fields($input);

        $this->SignatureProduct_model->update($id, $data);
        return $this->json($this->SignatureProduct_model->get_by_id($id));
    }

    public function delete($id)
    {
        $this->SignatureProduct_model->delete($id);
        return $this->json(['success' => true]);
    }
}
