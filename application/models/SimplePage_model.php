<?php
defined('BASEPATH') OR exit('No direct script access allowed');
// Taruh file ini di: application/models/SimplePage_model.php

class SimplePage_model extends CI_Model
{
    protected $table     = 'simple_pages';
    protected $cat_table = 'simple_page_categories';
    protected $row_table = 'simple_page_category_rows';

    // Slug yang boleh dipakai (harus sama dengan yang dipakai di admin & index.html)
    protected $allowed_slugs = ['waterpark', 'thana', 'klene-holland', 'glamping', 'petik'];

    public function __construct()
    {
        parent::__construct();
        $this->load->database();
    }

    private function decorate($row)
    {
        if (!$row) return $row;
        $row['gallery']    = json_decode($row['gallery'] ?? '[]', true) ?: [];
        $row['categories'] = $this->get_categories($row['id']);
        return $row;
    }

    // Ambil 1 halaman berdasarkan slug. Kalau baris belum ada di DB
    // (misal lupa jalankan seed), otomatis dibuatkan baris kosong supaya
    // admin & index.html tidak menerima 404.
    public function get_by_slug($slug)
    {
        if (!in_array($slug, $this->allowed_slugs, true)) return null;

        $row = $this->db->get_where($this->table, ['slug' => $slug])->row_array();
        if (!$row) {
            $this->db->insert($this->table, ['slug' => $slug, 'gallery' => '[]']);
            $row = $this->db->get_where($this->table, ['slug' => $slug])->row_array();
        }
        return $this->decorate($row);
    }

    public function get_categories($simple_page_id)
    {
        $cats = $this->db->where('simple_page_id', $simple_page_id)
                          ->order_by('sort_order', 'ASC')
                          ->get($this->cat_table)
                          ->result_array();
        foreach ($cats as &$c) {
            $c['rows'] = $this->db->where('category_id', $c['id'])
                                   ->order_by('sort_order', 'ASC')
                                   ->get($this->row_table)
                                   ->result_array();
        }
        return $cats;
    }

    // PUT /api/simple-pages/{slug} -- update field + ganti total kategori/baris
    public function update_by_slug($slug, $data)
    {
        if (!in_array($slug, $this->allowed_slugs, true)) return null;

        // pastikan barisnya ada dulu
        $existing = $this->db->get_where($this->table, ['slug' => $slug])->row_array();
        if (!$existing) {
            $this->db->insert($this->table, ['slug' => $slug, 'gallery' => '[]']);
            $existing = $this->db->get_where($this->table, ['slug' => $slug])->row_array();
        }

        $categories = null;
        if (array_key_exists('categories', $data)) {
            $categories = $data['categories'];
            unset($data['categories']);
        }

        if (array_key_exists('gallery', $data)) {
            $data['gallery'] = json_encode(array_values($data['gallery']));
        }

        if (!empty($data)) {
            $this->db->where('id', $existing['id']);
            $this->db->update($this->table, $data);
        }

        if ($categories !== null) {
            $this->save_categories($existing['id'], $categories);
        }

        return $this->get_by_slug($slug);
    }

    // Hapus semua kategori (+ baris ikut lewat FK cascade) punya halaman ini, ganti baru
    public function save_categories($simple_page_id, $categories)
    {
        $oldCatIds = $this->db->select('id')->where('simple_page_id', $simple_page_id)->get($this->cat_table)->result_array();
        if (!empty($oldCatIds)) {
            $ids = array_column($oldCatIds, 'id');
            $this->db->where_in('id', $ids)->delete($this->cat_table);
        }

        foreach ($categories as $ci => $cat) {
            $this->db->insert($this->cat_table, [
                'simple_page_id' => $simple_page_id,
                'title'      => $cat['title'] ?? '',
                'col1_label' => $cat['col1_label'] ?? 'Nama',
                'col2_label' => $cat['col2_label'] ?? 'Keterangan',
                'col3_label' => $cat['col3_label'] ?? 'Info',
                'col4_label' => $cat['col4_label'] ?? 'Catatan',
                'sort_order' => $ci,
            ]);
            $catId = $this->db->insert_id();

            foreach (($cat['rows'] ?? []) as $ri => $row) {
                $this->db->insert($this->row_table, [
                    'category_id' => $catId,
                    'col1'        => $row['col1'] ?? '',
                    'col2'        => $row['col2'] ?? '',
                    'col3'        => $row['col3'] ?? '',
                    'col4'        => $row['col4'] ?? '',
                    'sort_order'  => $ri,
                ]);
            }
        }
    }
}
