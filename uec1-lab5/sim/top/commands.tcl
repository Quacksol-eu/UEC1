# Save the complete design hierarchy in the waveform database.
log_wave -r /

# Run the top-level testbench for one complete display refresh cycle.
run all

# Add top-level and internal signals to the waveform.
add_wave -r /
