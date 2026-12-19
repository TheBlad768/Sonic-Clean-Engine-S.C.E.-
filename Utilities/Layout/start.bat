@echo off
layout_convert.py --format sce --primary "Primary.unc" --chunks "Act 1 Secondary.unc" "Act 2 Secondary.unc" "Act 3 Secondary.unc" --layouts "1.unc" "2.unc" "3.unc" --max-height 512
pause
