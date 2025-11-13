# Building Code Analysis Report

This project is an HTML template for a **Building Code Analysis Report**.  
It’s designed to be filled out for a specific project, then exported/printed as a formatted report.

## Purpose

This document represents the **end goal of the “report” feature** of our compliance analysis pipeline.  

- It provides a concrete target for what the pipeline should ultimately generate for users.
- The structure and fields in these sections will be used to **define and refine a deeper internal schema** for code-compliance data (e.g., entities like occupancies, stories, fire-resistance assemblies, fixtures, etc.).
- As we iterate on the pipeline, we can map intermediate data models and APIs directly to the elements and tables in this template.

Think of this repository as both:
1. The canonical “spec” for the final rendered report, and  
2. A design reference for the underlying data model.

---

## File Structure

```text
├── build_report.sh        # Optional helper script to assemble the full report
├── full_report.html       # Final compiled report (output)
├── sections/              # Individual section templates
│   ├── accessibility.html
│   ├── fire_protection_systems.html
│   ├── fire_resistance.html
│   ├── general_code_information.html
│   ├── height_and_area.html
│   ├── means_of_egress.html
│   ├── plumbing_fixtures.html
│   └── special_requirements.html
└── styles.css             # Shared styling for all sections
```

Each file in `sections/` is a standalone HTML fragment with a root `<div id="...">` and headings that correspond to a section of the report. The main document (`full_report.html`) brings all of these sections together and includes a clickable index at the top.

---

## Sections Overview

Each section follows the same basic pattern:

- A wrapping `<div id="section_name">` for anchoring and navigation.
- A top-level `<h2>` for the section title.
- `<h3>`/`<h4>` for subsections.
- Tables and lists that mirror the layout of the original printed templates.
- **Instruction paragraphs**:  
  These are wrapped in `<p class="instruction">...</p>` and are meant for the person preparing the report, not the final reader.

Main sections:

1. `general_code_information`  
   - Project title, adopted codes, reference documents, construction type, sprinklers, basements, hazardous materials, flood/climate info, and occupancy classifications.

2. `special_requirements`  
   - Covered/open mall buildings, high-rise requirements, atriums, parking garages, and stage information.

3. `height_and_area`  
   - Actual floor areas, grade plane, allowable heights (stories & feet), actual height checks, allowable areas, frontage and mixed occupancy calculations, and total building area equations.

4. `fire_resistance`  
   - Fire-resistance rating tables for structural frame, walls, floors, roofs; fire areas, occupancy separations, control areas, corridors, residential separations, special applications, exterior wall openings, and interior opening protection.

5. `means_of_egress`  
   - Occupant load calculations (including malls and fixed seating), exit widths, detailed egress tables, separation of exit points, egress width tables, refuge areas, smoke compartments, dead-end corridors, emergency escape openings, and accessible means of egress.

6. `plumbing_fixtures`  
   - Fixture calculations and compliance tables for water closets, lavatories, drinking fountains, bathtubs/showers, clothes washer connections, and in-unit fixtures.

7. `fire_protection_systems`  
   - Hazard classifications, fire extinguisher layout (Class A, B, and K), design references for sprinklers, standpipes, fire alarm/detection, smoke control, smoke/heat removal, vent calculations, stage ventilation, and high-rise smoke removal.

8. `accessibility`  
   - Parking and passenger loading, accessible dwelling/sleeping unit counts and locations by group, accessible assembly seating, and detailed lists of Type A / Type B unit requirements.

---

## Index / Navigation

At the top of `full_report.html`, a `<nav>` block provides an index with links to each major section:

```html
<nav id="report_index" class="report-index">
  <h1>Building Code Analysis Report</h1>
  <h2>Index</h2>
  <ul>
    <li><a href="#general_code_information">General Code Information</a></li>
    <li><a href="#special_requirements">Special Requirements</a></li>
    <li><a href="#height_and_area">Height and Area</a></li>
    <li><a href="#fire_resistance">Fire Resistance</a></li>
    <li><a href="#means_of_egress">Means of Egress</a></li>
    <li><a href="#plumbing_fixtures">Plumbing Fixtures</a></li>
    <li><a href="#fire_protection_systems">Fire Protection Systems</a></li>
    <li><a href="#accessibility">Accessibility</a></li>
  </ul>
</nav>
```

Each list item’s `href` matches the `id` of the corresponding section `<div>`.

---

## Styles

All visual formatting lives in `styles.css`.  
Typical things to style there:

- Page margins, fonts, and heading hierarchy (`h1`/`h2`/`h3`/`h4`).
- Table borders, cell padding, caption styles.
- The index (`.report-index`).
- Instructional text via `.instruction` (for example, to make it light gray or italic so it’s clearly “author-only” content).

---

## Using the Template

1. **Open `full_report.html` in a browser**  
   You can view the entire report as a single page.

2. **Fill in placeholders**  
   - Replace angle-bracket placeholders like `&lt;Project Title&gt;`, `&lt;Insert sheet number&gt;`, `&lt;Number&gt;`, etc.
   - Replace bracket options like `[Yes] [No]` by keeping the applicable choice and deleting the others.
   - Complete the tables with project-specific data.

3. **Clean up instructions**  
   - Remove any `<p class="instruction">...</p>` paragraphs before issuing the final document (or hide them via CSS if you want an “author view” and a “print view”).

4. **Add / remove subsections**  
   - If a special requirement (for example, “High-Rise” or “Stages”) doesn’t apply, delete the corresponding heading and content.
   - For repeating elements (stories, occupancies, rooms, etc.), copy the table rows or bullet structures as indicated in the instruction paragraphs.

---

## Building the Full Report (Optional)

If you want to assemble `full_report.html` from the individual section files automatically, you can use `build_report.sh`:

```bash
./build_report.sh
```

A typical script might:

1. Write the document preamble (`<!DOCTYPE html>`, `<html>`, `<head>`, link to `styles.css`, `<body>`).
2. Concatenate all `sections/*.html` in the desired order.
3. Close the `</body>` and `</html>` tags.

Adjust `build_report.sh` if you change section order or add/remove sections.

---

## Printing / Exporting

Once filled out:

1. Open `full_report.html` in your browser.
2. Use the browser’s **Print** dialog.
3. Choose **Save as PDF** (or your print target).
4. Check that page breaks and table borders look correct; tweak `styles.css` (e.g., `@page`, `page-break-inside`) if needed.

---

## Notes

- The template is **code-versioned** by design: treat it like source code for your standard code analysis report.
- You can clone/duplicate this repo per project to maintain a clear history of changes.
- The structure is intentionally verbose to mirror the original book/pdf templates and to make it easy for reviewers and the pipeline to map data directly to IBC references.
