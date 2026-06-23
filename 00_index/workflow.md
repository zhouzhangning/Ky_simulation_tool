# Optical Mechanical Learning Workflow

This toolbox is not just a launcher. Use it as a repeatable learning workflow.

## Advanced Diagram Planning

- `solution_diagram_generator_plan.md`: planning document for a high-end 2D/3D machine vision solution diagram generator driven by reusable solution JSON.

## Tool Roles

| Tool | Role | Output |
|---|---|---|
| Ray Optics Simulation | Optical visibility thinking | Lighting scenes, angle notes, glare risk |
| FOV Lens Calculator | Camera/lens early sizing | FOV, working distance, focal length, pixel resolution |
| SolveSpace | Fast mechanical constraint design | Bracket sketches, slots, holes, adjustment range |
| FreeCAD | Full station structure | 3D inspection station model, screenshots, exports |

## Standard Flow

1. Create a practice project.
2. Fill `01_problem.md`.
3. Use FOV Lens Calculator and paste the result into `02_optical_plan.md`.
4. Use Ray Optics and update the lighting/angle decision in `02_optical_plan.md`.
5. Use SolveSpace and save bracket files into `04_solvespace_bracket`.
6. Use FreeCAD and save station model into `05_freecad_station`.
7. Fill `06_review.md`.
8. Update `project_checklist.csv`.

## Available Templates

| Template | Use when |
|---|---|
| `inspection_station` | General optical sorting or machine vision station practice |
| `backlight_inspection` | Edge/profile/size/missing-part detection practice |
| `low_angle_surface_defect` | Scratch/dent/bump/surface texture detection practice |
| `sample_analysis_project` | Real sample analysis, lighting design, mechanical layout, and technical proposal |

## Sample Analysis Proposal Flow

Use this when you want to analyze a real customer sample and produce a technical proposal.

1. Click `Create Sample Analysis` in the toolbox.
2. Open `INPUT_FORM.html` in the generated project.
3. Copy generated recommendations into `01_sample_input.md` and `02_lighting_recommendation.md`.
4. Use FOV Lens Calculator and paste results into `03_fov_lens_result.md`.
5. Use Ray Optics, SolveSpace, and FreeCAD for validation/layout.
6. Fill `04_mechanical_layout.md`, `05_test_plan.md`, and `06_risk_review.md`.
7. Run `generate_proposal.bat`.
8. Review `07_technical_proposal.md` and `07_technical_proposal.html`.

## What Counts As A Good Practice Output

A useful practice project should include:

- One clear material/defect problem.
- At least one Ray Optics scene or screenshot.
- One SolveSpace bracket sketch.
- One FreeCAD station model or layout.
- One review that states what was learned and what still needs verification.

## Industrial Vision Principle

Do not start from algorithms. Start from visibility and stability:

1. Can the feature be made visible?
2. Can the material be fed stably?
3. Can the optical geometry be held mechanically?
4. Can the station be maintained and adjusted?
5. Only then discuss algorithm or recognition method.
