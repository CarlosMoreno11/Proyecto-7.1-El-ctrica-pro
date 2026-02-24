[Setup]
AppName=Eléctrica Pro
AppVersion=2.0
DefaultDirName={autopf}\ElectricaPro
; Aquí NO va el bloque de Languages. Solo directivas Key=Value
SetupIconFile=icon.ico
LicenseFile=licencia.txt

[Languages]
; Esta es la sección correcta para la línea 10
name: "spanish"; MessagesFile: "compiler:Languages\Spanish.isl"

[Types]
; Requisito R7c: Tipos de instalación
name: "typical"; Description: "Instalación Típica"
name: "full"; Description: "Instalación Completa"
name: "custom"; Description: "Instalación Personalizada"; Flags: iscustom

[Components]
name: "program"; Description: "Archivos del programa"; Types: typical full custom; Flags: fixed
name: "help"; Description: "Manual de Ayuda HTML"; Types: typical full custom
name: "database"; Description: "Base de Datos con Ejemplos"; Types: full

[Files]
; Requisito R7a: Inventario de componentes
Source: "lib.jar"; DestDir: "{app}"; Components: program; Flags: ignoreversion
Source: "manual.html"; DestDir: "{app}"; Components: help; Flags: ignoreversion
Source: "Factura.db"; DestDir: "{app}"; Components: database; Flags: ignoreversion

[UninstallRun]
; Requisito R7g: Abrir encuesta de satisfacción
Filename: "https://forms.gle/tu_encuesta"; Flags: shellexec