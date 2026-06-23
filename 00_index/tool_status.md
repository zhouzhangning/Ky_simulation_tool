# Tool Status

Updated: 2026-06-21

| Tool | Status | Local path | Notes |
|---|---|---|---|
| SolveSpace | Deployed | `01_SolveSpace\solvespace_x64.exe` | Official v3.2 Windows x64 exe downloaded. |
| FreeCAD | Installed | `C:\Program Files\FreeCAD 1.0\bin\freecad.exe` | Installed through Chocolatey package `freecad 1.0.2.1`; toolbox launch script detects it. |
| Ray Optics Simulation | Deployed | `03_Ray_Optics_Simulation\ray-optics` | GitHub repo cloned, npm dependencies installed, simulator build verified. |
| FOV Lens Calculator | Deployed | `04_FOV_Lens_Calculator\fov_lens_calculator_zh.html` | Local Chinese calculator for FOV, focal length, pixel resolution, and defect pixel count. |
| Practice project generator | Deployed | `create_practice_project.bat` | Creates structured learning projects from templates. |
| Sample analysis project generator | Deployed | `create_sample_analysis_project.bat` | Creates sample analysis, lighting design, mechanical layout, risk review, and proposal projects. |

Security note: Ray Optics is installed as a local learning tool. Do not expose its dev server to public networks.

Main entry:

`D:\test\optical_mechanical_toolbox\start_toolbox.bat`

Do not launch tools from the HTML page. Browsers block local script execution from `file://` pages. Use the batch entry above or `start_toolbox_gui.bat`.
