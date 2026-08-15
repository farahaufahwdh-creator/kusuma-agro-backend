<?php
defined('BASEPATH') OR exit('No direct script access allowed');
// Taruh file ini (rename jadi Simplepages.php -- huruf besar cuma di awal!)
// di: application/controllers/api/Simplepages.php

class Simplepages extends CI_Controller
{
    public function __construct()
    {
        parent::__construct();
        $this->load->model('SimplePage_model');

        header('Access-Control-Allow-Origin: *');
        header('Access-Control-Allow-Methods: GET, PUT, OPTIONS');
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
        foreach (['hero_title', 'hero_sub', 'hero_image', 'about_title', 'about_image', 'about_p1', 'about_p2',
                   'hours_sunrise_open', 'hours_sunrise_close', 'hours_sunset_open', 'hours_sunset_close'] as $f) {
            if (array_key_exists($f, $input)) $data[$f] = $input[$f];
        }
        if (array_key_exists('categories', $input)) $data['categories'] = $input['categories'];
        if (array_key_exists('gallery', $input))    $data['gallery']    = $input['gallery'];
        return $data;
    }

    // GET  /api/simple-pages/{slug}   -> ambil 1 halaman (waterpark/thana/klene-holland/glamping)
    // PUT  /api/simple-pages/{slug}   -> update halaman (+ replace total kategori & gallery)
    public function index($slug = null)
    {
        if (!$slug) {
            return $this->json(['error' => 'Slug halaman wajib diisi, contoh: /api/simple-pages/waterpark'], 400);
        }

        if ($this->input->method() === 'get') {
            $page = $this->SimplePage_model->get_by_slug($slug);
            if (!$page) return $this->json(['error' => 'Halaman tidak dikenal: ' . $slug], 404);
            return $this->json($page);
        }

        if ($this->input->method() === 'put' || $this->input->method() === 'post') {
            $input = $this->get_json_body();
            $data = $this->extract_fields($input);
            $page = $this->SimplePage_model->update_by_slug($slug, $data);
            if (!$page) return $this->json(['error' => 'Halaman tidak dikenal: ' . $slug], 404);
            return $this->json($page);
        }
    }
}
