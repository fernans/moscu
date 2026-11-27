# moscu

A Windows/Shiva 3D interactive panorama demo (`coche`, "car"): a 360-degree cylindrical video panorama and ceiling projection driven by Lua AI handlers. The project contains the Shiva studio files (`coche/coche.stk`, `coche/Project.cfg`), the `3d` scene/game, meshes, materials, textures, Ogg Theora videos and Adobe Premiere source media under `coche/material/premiere`.

> **This project is shared ONLY for educational purposes. Its use, direct or derived, for professional or economic purposes is not permitted.**

For security reasons, some parts of the project may have been edited or removed.

## Requirements / How to run

- Shiva 3D engine editor/runtime for Windows (the original engine version is not documented; the sources use the classic Shiva `.stk`, `.scn`, `.gam`, `.aim`, `.mdo`, `.msh` and `.mat` formats).
- Lua 5.x scripting is embedded in the Shiva engine; there is no separate package manager or command-line build step.
- Optional tools: Adobe Premiere (for `coche/material/premiere/*.prproj`) and FFmpeg2Theora (`coche/ffmpeg2theora.exe`) for Ogg Theora conversion.
- Open `coche/coche.stk` in the Shiva editor, rebuild/export the project and start the `3d` scene (`coche/Scenes/3d.scn`, `coche/Games/3d.gam`). The `main` AI model (`coche/Resources/AIModels/main.aim`) drives the handlers in `coche/Resources/Scripts/`.
- Target environment: Windows with a compatible Shiva 3D installation. Generated export output under `coche/Build/DefaultExportProfile/` is not included; regenerate it in the editor.

## Disclaimer

The software is provided "as is", without warranty of any kind. No liability is accepted for errors or damages resulting from its use.

> **AI training**: the use of the content of this repository (code, assets, documentation) to train or fine-tune machine learning models or AI systems is expressly **not permitted**. All of the repository is licensed under CC-BY-NC-4.0 (see the `LICENSE` file).

> **Large files / multimedia assets**: files larger than 100 MB are not stored in this repository due to size. Download `moscu-assets.zip` and `moscu-videos-assets.zip` from the **Releases** tab and extract both into the project root (`moscu/`), preserving the folder structure (`coche/material/test_moscu_videos.rar`, `coche/panorama.ogg`, `coche/material/panorama_movie.ogg`, `coche/Resources/Movies/panorama_movie.ogg`).

---

# moscu

Demo interactiva de panorama 360 grados para Windows/Shiva 3D (`coche`): un vídeo panorámico cilíndrico y una proyección en el techo controlados por manejadores Lua. El proyecto incluye los archivos de estudio de Shiva (`coche/coche.stk`, `coche/Project.cfg`), la escena y el juego `3d`, mallas, materiales, texturas, vídeos Ogg Theora y archivos fuente de Adobe Premiere en `coche/material/premiere`.

> **Este proyecto se comparte SOLO con valor educativo. No está permitido su uso (directo o derivado) para fines profesionales o económicos.**

Por motivos de seguridad, es posible que algunas partes se encuentren editadas o eliminadas.

## Requisitos / Cómo ejecutar

- Motor/editor Shiva 3D para Windows (la versión original no está documentada; las fuentes usan los formatos clásicos de Shiva `.stk`, `.scn`, `.gam`, `.aim`, `.mdo`, `.msh` y `.mat`).
- Lua 5.x está integrado en el motor Shiva; no hay gestor de paquetes ni paso de compilación por línea de comandos.
- Herramientas opcionales: Adobe Premiere (para `coche/material/premiere/*.prproj`) y FFmpeg2Theora (`coche/ffmpeg2theora.exe`) para convertir a Ogg Theora.
- Abrir `coche/coche.stk` con el editor de Shiva, reconstruir/exportar el proyecto y ejecutar la escena `3d` (`coche/Scenes/3d.scn`, `coche/Games/3d.gam`). El modelo de IA `main` (`coche/Resources/AIModels/main.aim`) controla los manejadores de `coche/Resources/Scripts/`.
- Entorno: Windows con una instalación compatible de Shiva 3D. La salida generada en `coche/Build/DefaultExportProfile/` no se incluye; vuelve a generarla desde el editor.

## Aviso

El software se entrega «tal cual», sin ningún tipo de garantía. No se acepta responsabilidad por errores o daños que puedan producir como consecuencia de su uso.

> **Entrenamiento de IA**: no se permite expresamente el uso del contenido de este repositorio (código, recursos, documentación) para entrenar o ajustar (*fine-tune*) modelos de aprendizaje automático o sistemas de IA. Todo el repositorio se publica con licencia CC-BY-NC-4.0 (ver el archivo `LICENSE`).

> **Archivos grandes / recursos multimedia**: los archivos de más de 100 MB no se incluyen en este repositorio por su tamaño. Descarga `moscu-assets.zip` y `moscu-videos-assets.zip` desde la pestaña **Releases** y extráelos en la raíz del proyecto (`moscu/`), manteniendo la estructura de carpetas (`coche/material/test_moscu_videos.rar`, `coche/panorama.ogg`, `coche/material/panorama_movie.ogg`, `coche/Resources/Movies/panorama_movie.ogg`).
