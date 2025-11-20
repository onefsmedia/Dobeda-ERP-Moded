<?php

defined('BASEPATH') or exit('No direct script access allowed');

class Sage_desktop extends AdminController
{
    public function index()
    {
        $data['title'] = 'SAGE Desktop Dashboard';
        $this->load->view('dashboard', $data);
    }

    public function settings()
    {
        $data['title'] = 'SAGE Desktop Settings';
        $this->load->view('settings', $data);
    }
}
