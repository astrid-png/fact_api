<?php

namespace App\Services;

/**
 * Resuelve la ruta del certificado PEM de SUNAT según el entorno.
 */
class SunatCertificate
{
    /**
     * Devuelve la primera ruta existente entre: SUNAT_CERTIFICATE_PATH,
     * el Secret File de Render y la ruta local en storage.
     * Si ninguna existe, devuelve la ruta local para que el error
     * "no encontrado" siga siendo el mismo de antes.
     */
    public static function path(): string
    {
        $local = storage_path('app/public/certificado/certificado.pem');

        $candidates = array_filter([
            config('sunat.certificate_path'),
            config('sunat.render_certificate_path'),
            $local,
        ]);

        foreach ($candidates as $candidate) {
            if (is_file($candidate)) {
                return $candidate;
            }
        }

        return $local;
    }
}
