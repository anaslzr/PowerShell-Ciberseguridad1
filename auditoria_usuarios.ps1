# Obtener todos los usuarios locales
$usuario = Get-LocalUser

# Arreglamos listas vacías para guardar resultados
$sinLogon = @()
$conLogon = @()

# Recorrer cada usuario y clasificar según haya iniciado sesión o no
foreach ($u in $usuario) {
    if (-not $u.LastLogon) {
        # Nunca inició sesión
        $sinLogon += "$($u.Name) Estado: $($u.Enabled), Último acceso = NUNCA"
    } else {
        # Sí inició sesión
        $conLogon += "$($u.Name) Estado: $($u.Enabled), Último acceso = $($u.LastLogon)"
    }
}

# Ruta base correcta para guardar los archivos
$ruta = "$env:USERPROFILE\OneDrive\Documentos\FCFM"

# Crear la carpeta si no existe
if (-not (Test-Path $ruta)) {
    New-Item -Path $ruta -ItemType Directory | Out-Null
}

# Guardar en archivos separados
$sinLogon | Out-File -FilePath "$ruta\usuarios_sin_logon.txt"
$conLogon | Out-File -FilePath "$ruta\usuarios_con_logon.txt"

# Mostrar en pantalla
Write-Output "`nUsuarios que NUNCA han iniciado sesión:"
$sinLogon | ForEach-Object { Write-Output $_ }

Write-Output "`nUsuarios que SÍ han iniciado sesión:"
$conLogon | ForEach-Object { Write-Output $_ }