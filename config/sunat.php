<?php

return [

    /*
    |--------------------------------------------------------------------------
    | Certificado digital SUNAT (PEM)
    |--------------------------------------------------------------------------
    |
    | Orden de búsqueda del certificado (ver App\Services\SunatCertificate):
    |   1. SUNAT_CERTIFICATE_PATH (si está definido en el entorno)
    |   2. Secret File de Render: /etc/secrets/certificado.pem
    |   3. Ruta local: storage/app/public/certificado/certificado.pem
    |
    | La contraseña del certificado NO se define aquí: se mantiene en la columna
    | certificado_password de la empresa. Nunca versionar el .pem.
    |
    */

    'certificate_path' => env('SUNAT_CERTIFICATE_PATH'),

    'render_certificate_path' => '/etc/secrets/certificado.pem',

];
