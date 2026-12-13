AHIM — DECEMBER 2026 DATA UPDATE  (real plant data: keep on your computer, never upload to GitHub)
=================================================================================================

WHAT IS NEW
  inputs\Vessels_Tanks_Inspection_Summary_Dec2026.xlsx
      25 CM Inspect tank external reports (3-11 Dec), 24 tanks. Tags corrected to Pronto plant items.
      Sheets: Vessel Register, Action Register (116 NOT OK + 12 comment-only findings),
      To_Verify (84 items written under OK/N/A with text repeated on 3+ tanks: NOT imported as findings),
      Data Quality (record errors for the inspectors / reviewer).
  inputs\Vessels_Tanks_Statutory_Inspection_Summary_Sep2026_Rev2.xlsx
      Same as Rev1 with 6 tags corrected to Pronto (310-VT-358 > 320-VT-358, 320-396 > 320-VT-396,
      320-392 > 320-ME-392, 310-ME-374 > 320-ME-374, 310-ME-377 > 320-ME-377, 320-INT-335 > 320-VT-335).
      REMOVE Rev1 from your inputs folder.
  inputs\AHIM_Records_Dec2026.xlsx
      Sulphur furnace 780-FS-927 IR trend (10 surveys, 6-Oct to 12-Dec), 1080 calciner IR baseline,
      3 CM Inspect gearbox reports (3 Dec), Tag_Aliases sheet.
  inputs\AHIM_Inputs_RCA_Dec2026.xlsx
      RCA 610-PC-602/603 underflow pumps + actions a-k. Your AHIM_Inputs_Master.xlsx is NOT changed.
  inputs\Pronto_WO_Export_2026-12-13.xlsx
      Your Pronto export (14,305 WOs, 27-May to 19-Jan) as .xlsx. AHIM reads it directly.
  tools\scripts\import_cm_workbook.py      reads the two new input types, tag aliases, newest inspection wins
  RUN_MONTHLY_UPDATE.bat, HOW_TO_UPDATE.txt  pass AHIM_Records*.xlsx and Pronto_WO*.xlsx

HOW TO APPLY (5 minutes)
  1. Copy the 5 files from this "inputs" folder into your kit "inputs" folder.
     Delete Vessels_Tanks_Statutory_Inspection_Summary_Sep2026_Rev1.xlsx from inputs.
  2. Put your CM workbook CM_Monthly_Report_Final_05_October_IR.xlsx in inputs (keep only this CM workbook).
  3. Replace tools\scripts\import_cm_workbook.py, RUN_MONTHLY_UPDATE.bat and HOW_TO_UPDATE.txt with these.
  4. Close Excel, double-click RUN_MONTHLY_UPDATE.bat. Your own edits in my_data\AHIM_Data.xlsx are kept.
  5. GitHub (code only): upload tools\scripts\import_cm_workbook.py to the repo (flat layout: repo root).

TO CONFIRM (also listed in Import_Review and the Data Quality sheet)
  - Criticality of 780-FS-927 sulphur furnace set to C1 provisionally.
  - Tags 120-VT-462 (> 420-VT-462) and 421-VT-433 (> 420-VT-433) on the 3-Dec reports.
  - 810-BT-027 is not in Pronto; its report is identical to 810-BT-026.
  - Sep summary: 320-390 named "ACI VT" (Dec: ACI VT = 320-VT-394) and 320-VT-373 "ELUV 8" (not in Pronto).
  - 420 PJ 434 gearbox report not loaded: equipment off line (28 of 37 N/A) and WO 32205 is for 420-AB-423.
  - Master Statutory sheet: update Last inspection / Next due for the 6 tanks re-inspected in December.
