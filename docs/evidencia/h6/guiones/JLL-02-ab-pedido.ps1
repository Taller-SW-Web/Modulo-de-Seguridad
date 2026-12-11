# H6-JLL-02: comprobación A/B de la integración real con Marketplace (G1) y Ventas (G5).
# Dos sesiones (cuenta A = titular del pedido, cuenta B = segunda cuenta) consultan un
# único pedido existente con operaciones no mutantes: solo GET de listado y detalle.
# No imprime contraseñas ni tokens: solo estados HTTP, códigos de error, conteos,
# cabeceras públicas y el pedidoId.
# Uso: powershell -ExecutionPolicy Bypass -File JLL-02-ab-pedido.ps1
# Necesita: dos cuentas CLIENTE sin MFA y un pedidoId vigente acordado con G5
# (p. ej. PED-2026-00092 de la prueba A/B de H5). Las credenciales se toman de las
# variables de entorno JLL_CUENTA_A_CORREO / JLL_CUENTA_A_CLAVE /
# JLL_CUENTA_B_CORREO / JLL_CUENTA_B_CLAVE; sin ellas se piden por teclado.
# Nunca quedan en Git ni en la salida.
param(
    [string]$G7 = 'https://g7-auth-service.onrender.com/api/v1',
    [string]$Ventas = 'https://g5-api-gateway.onrender.com/api/v1',
    [string]$Bff = 'https://g1-marketplace-backend.onrender.com/api/v1',
    [string]$Pedido = 'PED-2026-00092'
)
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

function Plano([Security.SecureString]$s) {
    $p = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($s)
    try { [Runtime.InteropServices.Marshal]::PtrToStringBSTR($p) } finally { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($p) }
}

function AhoraLima {
    (Get-Date).ToUniversalTime().AddHours(-5).ToString('yyyy-MM-dd HH:mm:ss')
}

function Llamar([string]$metodo, [string]$ruta, [hashtable]$cuerpo, [string]$acceso) {
    $opc = @{ UseBasicParsing = $true; Method = $metodo; Uri = $ruta }
    if ($cuerpo) { $opc.ContentType = 'application/json; charset=utf-8'; $opc.Body = [Text.Encoding]::UTF8.GetBytes(($cuerpo | ConvertTo-Json -Compress)) }
    if ($acceso) { $opc.Headers = @{ Authorization = "Bearer $acceso" } }
    try {
        $r = Invoke-WebRequest @opc
        $estado = [int]$r.StatusCode; $texto = $r.Content; $fuente = $r.Headers['X-Orders-Source']
    } catch {
        $resp = $_.Exception.Response
        if ($null -eq $resp) { throw }
        $estado = [int]$resp.StatusCode
        $texto = if ($_.ErrorDetails -and $_.ErrorDetails.Message) { $_.ErrorDetails.Message } else { (New-Object IO.StreamReader($resp.GetResponseStream())).ReadToEnd() }
        $fuente = $null
    }
    $obj = $null
    if ($texto) { try { $obj = $texto | ConvertFrom-Json } catch { } }
    [pscustomobject]@{ Estado = $estado; Cuerpo = $obj; Fuente = $fuente }
}

$filas = New-Object System.Collections.Generic.List[object]

function Registrar([string]$servicio, [string]$paso, [string]$esperado, [string]$obtenido, [bool]$ok) {
    $marca = if ($ok) { 'OK ' } else { 'DIF' }
    # Write-Host en vez de salida del pipeline: si no, la cadena se colaría en el
    # valor que devuelven las funciones que la llaman (p. ej. Login).
    ('{0} | {1} | {2,-11} | {3,-40} | esperado: {4,-26} | obtenido: {5}' -f $marca, (AhoraLima), $servicio, $paso, $esperado, $obtenido) | Write-Host
    $filas.Add([pscustomobject]@{ Servicio = $servicio; Paso = $paso; Esperado = $esperado; Obtenido = $obtenido; Ok = $ok }) | Out-Null
}

function EnCuerpo($r) {
    if ($null -eq $r.Cuerpo) { return '' }
    $r.Cuerpo | ConvertTo-Json -Compress -Depth 8
}

function IdsEnCuerpo($r) {
    # Identificadores de pedido que trae el listado (sanitizados: solo el id).
    $ids = [regex]::Matches((EnCuerpo $r), 'PED-\d{4}-\d+') | ForEach-Object { $_.Value } | Select-Object -Unique | Select-Object -First 5
    if ($ids) { 'ids=[' + ($ids -join ', ') + ']' } else { 'ids=[]' }
}

function Login([string]$etiqueta, [string]$correo, [string]$clave) {
    $r = Llamar 'POST' "$G7/auth/login" @{ correo = $correo; contrasena = $clave }
    if ($r.Estado -ne 200 -or -not $r.Cuerpo.accessToken) {
        Registrar 'G7' "login cuenta $etiqueta" '200 con accessToken' "$($r.Estado) sin accessToken" $false
        return $null
    }
    Registrar 'G7' "login cuenta $etiqueta" '200 con accessToken' '200 con accessToken' $true
    return $r.Cuerpo.accessToken
}

Write-Host "Inicio: $(AhoraLima) hora de Lima"
Write-Host "G7: $G7"
Write-Host "Ventas (G5): $Ventas"
Write-Host "Marketplace (G1): $Bff"
Write-Host "Pedido: $Pedido`n"

$correoA = if ($env:JLL_CUENTA_A_CORREO) { $env:JLL_CUENTA_A_CORREO } else { Read-Host 'Correo de la cuenta A (titular del pedido)' }
$claveA = if ($env:JLL_CUENTA_A_CLAVE) { $env:JLL_CUENTA_A_CLAVE } else { Plano (Read-Host 'Contraseña de A (no se muestra)' -AsSecureString) }
$correoB = if ($env:JLL_CUENTA_B_CORREO) { $env:JLL_CUENTA_B_CORREO } else { Read-Host 'Correo de la cuenta B (segunda cuenta)' }
$claveB = if ($env:JLL_CUENTA_B_CLAVE) { $env:JLL_CUENTA_B_CLAVE } else { Plano (Read-Host 'Contraseña de B (no se muestra)' -AsSecureString) }

$accesoA = Login 'A' $correoA $claveA
$accesoB = Login 'B' $correoB $claveB
if (-not $accesoA -or -not $accesoB) {
    Write-Host "`nSin las dos sesiones: revisa las cuentas (CLIENTE, ACTIVA, sin MFA)."
    exit 1
}

# --- Ventas (G5): contrato §1.4b /pedidos/me filtra por sub; §1.3 detalle responde 403 al no titular.
try {
    $r = Llamar 'GET' "$Ventas/pedidos/me" $null $accesoA
    $dentroA = (EnCuerpo $r) -match "\b$([regex]::Escape($Pedido))\b"
    $totalA = if ($r.Cuerpo -and $null -ne $r.Cuerpo.total) { $r.Cuerpo.total } else { '?' }
    Registrar 'Ventas' 'listado de A' '200 con el pedido' "$($r.Estado) total=$totalA $(if ($dentroA) { 'pedido presente' } else { 'pedido ausente' }) $(IdsEnCuerpo $r)" ($r.Estado -eq 200 -and $dentroA)

    $r = Llamar 'GET' "$Ventas/pedidos/me" $null $accesoB
    $dentroB = (EnCuerpo $r) -match "\b$([regex]::Escape($Pedido))\b"
    $totalB = if ($r.Cuerpo -and $null -ne $r.Cuerpo.total) { $r.Cuerpo.total } else { '?' }
    Registrar 'Ventas' 'listado de B' '200 sin el pedido' "$($r.Estado) total=$totalB $(if ($dentroB) { 'pedido presente' } else { 'pedido ausente' }) $(IdsEnCuerpo $r)" ($r.Estado -eq 200 -and -not $dentroB)

    $r = Llamar 'GET' "$Ventas/pedidos/$Pedido" $null $accesoA
    Registrar 'Ventas' 'detalle para A' '200' "$($r.Estado) $(if ($r.Cuerpo -and $r.Cuerpo.pedidoId) { $r.Cuerpo.pedidoId } else { '-' })" ($r.Estado -eq 200)

    $r = Llamar 'GET' "$Ventas/pedidos/$Pedido" $null $accesoB
    Registrar 'Ventas' 'detalle para B' '403 (no titular)' "$($r.Estado) $(if ($r.Cuerpo -and $r.Cuerpo.codigo) { $r.Cuerpo.codigo } elseif ($r.Cuerpo -and $r.Cuerpo.code) { $r.Cuerpo.code } else { '-' })" ($r.Estado -eq 403)
} catch {
    Write-Host "ERR  | $(AhoraLima) | Ventas    | servicio inaccesible: $($_.Exception.Message)"
}

# --- Marketplace (G1): BFF con AuthGuard sobre la identidad G7; oculta la existencia del pedido a B.
try {
    $r = Llamar 'GET' "$Bff/orders/me" $null $accesoA
    $dentroA = (EnCuerpo $r) -match "\b$([regex]::Escape($Pedido))\b"
    Registrar 'Marketplace' 'listado de A' '200 con el pedido' "$($r.Estado) $(if ($r.Fuente) { "fuente=$($r.Fuente)" } else { '-' }) $(if ($dentroA) { 'pedido presente' } else { 'pedido ausente' }) $(IdsEnCuerpo $r)" ($r.Estado -eq 200 -and $dentroA)

    $r = Llamar 'GET' "$Bff/orders/me" $null $accesoB
    $dentroB = (EnCuerpo $r) -match "\b$([regex]::Escape($Pedido))\b"
    Registrar 'Marketplace' 'listado de B' '200 sin el pedido' "$($r.Estado) $(if ($r.Fuente) { "fuente=$($r.Fuente)" } else { '-' }) $(if ($dentroB) { 'pedido presente' } else { 'pedido ausente' }) $(IdsEnCuerpo $r)" ($r.Estado -eq 200 -and -not $dentroB)

    $r = Llamar 'GET' "$Bff/orders/$Pedido" $null $accesoA
    Registrar 'Marketplace' 'detalle para A' '200' "$($r.Estado)" ($r.Estado -eq 200)

    $r = Llamar 'GET' "$Bff/orders/$Pedido" $null $accesoB
    # El BFF vigente responde 404 ORDER_NOT_AVAILABLE para no revelar la existencia;
    # la denegación de Ventas (403) es la del contrato. Ambas cuentan como denegado.
    $denegado = $r.Estado -eq 403 -or ($r.Estado -eq 404 -and (EnCuerpo $r) -match 'ORDER_NOT_AVAILABLE')
    $codigo = if ($r.Cuerpo -and $r.Cuerpo.error -and $r.Cuerpo.error.code) { $r.Cuerpo.error.code } elseif ($r.Cuerpo -and $r.Cuerpo.code) { $r.Cuerpo.code } else { '-' }
    Registrar 'Marketplace' 'detalle para B' 'denegado (403 u ORDER_NOT_AVAILABLE)' "$($r.Estado) $codigo" $denegado
} catch {
    Write-Host "ERR  | $(AhoraLima) | Marketplace | servicio inaccesible: $($_.Exception.Message)"
}

$mal = @($filas | Where-Object { -not $_.Ok }).Count
Write-Host "`nResumen: $($filas.Count) comprobaciones | $($filas.Count - $mal) OK | $mal DIF"
Write-Host "Pedido $Pedido | G7/G5/G1 en vivo | fin $(AhoraLima) hora de Lima"
$claveA = $null; $claveB = $null; $accesoA = $null; $accesoB = $null
if ($mal -gt 0) { exit 2 }
