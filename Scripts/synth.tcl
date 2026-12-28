
# Read RTL design
read_verilog ../Design/barrel_shift.v

# Select top-level module
hierarchy -check -top barrel_shift

# Perform synthesis without generic ABC mapping
synth -top barrel_shift -noabc

# Technology mapping using Nangate library
abc -liberty ../Libraries/NangateOpenCellLibrary_typical.lib

# Clean unused logic
clean

# Check design
check

# Display mapped cell statistics
stat -liberty ../Libraries/NangateOpenCellLibrary_typical.lib

# Generate mapped netlist
write_verilog -noattr ../Design/Net_list.v
