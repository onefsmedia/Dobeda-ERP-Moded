<?php

defined('BASEPATH') or exit('No direct script access allowed');

/*
Module Name: SAGE Test
Description: Test module for SAGE integration
Version: 1.0.0
Requires at least: 2.3.*
*/

define('SAGE_TEST_MODULE_NAME', 'sage_test');

register_activation_hook(SAGE_TEST_MODULE_NAME, 'sage_test_activation_hook');

function sage_test_activation_hook()
{
    $CI = &get_instance();
    require_once(__DIR__ . '/install.php');
}
