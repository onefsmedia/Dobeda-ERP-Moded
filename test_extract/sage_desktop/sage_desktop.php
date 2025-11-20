<?php

defined('BASEPATH') or exit('No direct script access allowed');

/*
Module Name: SAGE Desktop Integration
Description: Sync with SAGE 50/50cloud/200/300 via ODBC
Version: 1.0.1
Requires at least: 2.3.*
*/

define('SAGE_DESKTOP_MODULE_NAME', 'sage_desktop');

register_activation_hook(SAGE_DESKTOP_MODULE_NAME, 'sage_desktop_activation_hook');

function sage_desktop_activation_hook()
{
    $CI = &get_instance();
    require_once(__DIR__ . '/install.php');
}

hooks()->add_action('admin_init', 'sage_desktop_init_menu');

function sage_desktop_init_menu()
{
    $CI = &get_instance();

    $CI->app_menu->add_sidebar_menu_item('sage_desktop', [
        'name'     => 'SAGE Desktop',
        'icon'     => 'fa fa-calculator',
        'position' => 30,
    ]);

    $CI->app_menu->add_sidebar_children_item('sage_desktop', [
        'slug'     => 'sage_desktop_dashboard',
        'name'     => 'Dashboard',
        'href'     => admin_url('sage_desktop'),
        'position' => 1,
    ]);

    $CI->app_menu->add_sidebar_children_item('sage_desktop', [
        'slug'     => 'sage_desktop_settings',
        'name'     => 'Settings',
        'href'     => admin_url('sage_desktop/settings'),
        'position' => 2,
    ]);
}
