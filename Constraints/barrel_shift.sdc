
# Virtual clock
create_clock -name VCLK -period 10

# Input delay
set_input_delay -clock VCLK -max 1.0 [get_ports {i[*] shamt[*] mode}]

# Output delay
set_output_delay -clock VCLK -max 1.0 [get_ports {y[*]}]

# Input transition
set_input_transition 0.1 [get_ports {i[*] shamt[*] mode}]

# Output load
set_load 0.05 [get_ports {y[*]}]
