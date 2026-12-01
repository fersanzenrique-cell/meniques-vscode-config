# meniques-vscode-config

Configuración de VS Code compartible, en la misma línea que `meniques-nvim-config` y `meniques-emacs`.

## Qué incluye

- `vscode/settings.json`: ajustes sin datos personales (sin conexiones a bases de datos, sin rutas de compilador ni hosts SSH).
- `vscode/extensions.txt`: extensiones que uso.
- `scripts/instalar.ps1`: copia los ajustes (con copia de seguridad del tuyo) e instala las extensiones.
- `containers/<asignatura>/.devcontainer/`: entornos de desarrollo por asignatura de 2º DAM.

## Qué NO incluye

- **Plugin llama-vscode** (LlamaCpp): tiene perfiles con rutas y puertos de mi máquina. Se configura aparte.
- **Android / Programación multimedia (Moviles)**: Android Studio sigue siendo la herramienta para apps Android; el emulador necesita aceleración por hardware y no encaja en un contenedor.

## Contenedores

| Asignatura | Estado |
|---|---|
| Acceso a Datos | Java 21 |
| Procesos | Java 21 |
| Interfaces | .NET 9 (solo compilar; WinForms no se ejecuta en Linux) |
| Ampliación de interfaces | Pendiente de definir stack |
| Sistemas de Gestión Empresarial | Pendiente de definir stack |

## Instalar

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\instalar.ps1
```

Requiere la extensión Dev Containers y Docker en ejecución para los contenedores.
