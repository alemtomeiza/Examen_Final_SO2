<?php
class Database {
    private static $instance = null;

    public static function getConnection() {
        if (self::$instance === null) {
            $host = 'db';
            $db   = 'laboratorio_db';
            $user = 'root';
            $pass = 'rootpassword';

            try {
                self::$instance = new PDO("mysql:host=$host;dbname=$db", $user, $pass);
                self::$instance->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
            } catch (PDOException $e) {
                die("Error de conexión: " . $e->getMessage());
            }
        }
        return self::$instance;
    }
}
