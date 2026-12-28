
# Read standard-cell library
read_liberty ../Libraries/NangateOpenCellLibrary_typical.lib

# Read mapped netlist
read_verilog ../Design/Net_list.v

# Link design
link_design barrel_shift

# Read timing constraints
read_sdc ../Constraints/barrel_shift.sdc

# Generate timing reports
report_checks -path_delay max > ../Reports/timing_report.txt

report_worst_slack -max > ../Reports/worst_slack.txt

report_tns > ../Reports/tns_report.txt
