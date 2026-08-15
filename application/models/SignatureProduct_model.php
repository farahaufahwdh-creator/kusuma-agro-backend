<?php
defined('BASEPATH') OR exit('No direct script access allowed');
// Taruh file ini di: application/models/SignatureProduct_model.php

class SignatureProduct_model extends CI_Model
{
    protected $table = 'signature_products';
    protected $rows_table = 'signature_price_rows';
    protected $images_table = 'signature_product_images';

    public function __construct()
    {
        parent::__construct();
        $this->load->database();
    }

    public function get_all()
    {
        $items = $this->db->order_by('display_order', 'ASC')->get($this->table)->result_array();

        foreach ($items as &$item) {
            $item['rows'] = $this->get_rows($item['id']);
            $item['gallery_images'] = $this->get_gallery($item['id']);
        }

        return $items;
    }

    public function get_by_id($id)
    {
        $item = $this->db->get_where($this->table, ['id' => $id])->row_array();
        if ($item) {
            $item['rows'] = $this->get_rows($id);
            $item['gallery_images'] = $this->get_gallery($id);
        }
        return $item;
    }

    public function get_rows($signature_product_id)
    {
        if (!$this->db->table_exists($this->rows_table)) return [];

        return $this->db->where('signature_product_id', $signature_product_id)
                         ->order_by('sort_order', 'ASC')
                         ->get($this->rows_table)
                         ->result_array();
    }

    public function get_gallery($signature_product_id)
    {
        if (!$this->db->table_exists($this->images_table)) return [];

        $images = $this->db->where('signature_product_id', $signature_product_id)
                            ->order_by('sort_order', 'ASC')
                            ->get($this->images_table)
                            ->result_array();

        return array_column($images, 'image_url');
    }

    public function create($data)
    {
        $rows = $data['rows'] ?? [];
        unset($data['rows']);

        $gallery = $data['gallery_images'] ?? null;
        unset($data['gallery_images']);

        $this->db->insert($this->table, $data);
        $id = $this->db->insert_id();

        $this->save_rows($id, $rows);
        if ($gallery !== null) $this->save_gallery($id, $gallery);
        return $id;
    }

    public function update($id, $data)
    {
        $rows = null;
        if (array_key_exists('rows', $data)) {
            $rows = $data['rows'];
            unset($data['rows']);
        }

        $gallery = null;
        if (array_key_exists('gallery_images', $data)) {
            $gallery = $data['gallery_images'];
            unset($data['gallery_images']);
        }

        if (!empty($data)) {
            $this->db->where('id', $id);
            $this->db->update($this->table, $data);
        }

        if ($rows !== null) {
            $this->save_rows($id, $rows);
        }
        if ($gallery !== null) {
            $this->save_gallery($id, $gallery);
        }

        return true;
    }

    // Hapus semua baris harga lama punya produk ini, ganti dengan baris baru
    // (dikirim sebagai array `rows` dari form admin, urutan array = urutan tampil)
    public function save_rows($signature_product_id, $rows)
    {
        if (!$this->db->table_exists($this->rows_table)) return;

        $this->db->where('signature_product_id', $signature_product_id)->delete($this->rows_table);

        foreach (array_values($rows) as $i => $row) {
            $name = trim((string)($row['item_name'] ?? ''));
            if ($name === '') continue;

            $this->db->insert($this->rows_table, [
                'signature_product_id' => $signature_product_id,
                'item_name'            => $name,
                'price'                => (int)($row['price'] ?? 0),
                'facility_desc'        => $row['facility_desc'] ?? '',
                'sort_order'           => $i,
            ]);
        }
    }

    // Ganti total foto galeri tambahan (tabel signature_product_images) punya produk ini.
    public function save_gallery($signature_product_id, $urls)
    {
        if (!$this->db->table_exists($this->images_table)) return;

        $this->db->where('signature_product_id', $signature_product_id)->delete($this->images_table);

        foreach (array_values($urls) as $i => $url) {
            $url = trim((string)$url);
            if ($url === '') continue;
            $this->db->insert($this->images_table, [
                'signature_product_id' => $signature_product_id,
                'image_url'            => $url,
                'sort_order'           => $i,
            ]);
        }
    }

    public function delete($id)
    {
        $this->db->where('id', $id);
        return $this->db->delete($this->table);
        // signature_price_rows & signature_product_images ikut terhapus
        // otomatis (FOREIGN KEY ON DELETE CASCADE)
    }
}
