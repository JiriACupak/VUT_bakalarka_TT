# Makefile
# See https://docs.cocotb.org/en/stable/quickstart.html for more info

# defaults
SIM ?= icarus
FST ?= -fst # Use more efficient FST format
TOPLEVEL_LANG ?= verilog
SRC_DIR = $(PWD)/../src
PROJECT_SOURCES = Abs_fourier_block.v Add_13_12b_block.v Central_control_block.v Change_block.v Chip_top.v Code_switch_block.v Comparator.v Delay_block.v Delay_register_12.v Delay_register_num.v Delay_register_step.v Demultiplexor_12_3_block.v Demultiplexor_8_block.v difference_block.v Flip_flop_12_block.v Fourier_block.v Fourier_processing_block.v From_4_to_8.v From_8_to_4.v From_window_register_block.v From_window_register_plc_block.v Hub_block.v Invert_8_block.v IN_block.v Minus_12_fourier_block.v Minus_13_fourier_block.v Minus_13_fourier_tmp_block.v Minus_14_fourier_block.v Minus_15_fourier_block.v Multiplexor_12_3_block.v Multiplexor_8_block.v OUT_block.v Plus_12_block.v Plus_12_fourier_block.v Plus_13_block.v Plus_13_fourier_block.v Plus_13_fourier_tmp_block.v Plus_14_block.v Plus_14_fourier_block.v Plus_15_block.v Plus_15_fourier_block.v Plus_block.v Register_1_block.v Register_4_block.v Register_5_block.v Register_8_block.v Register_change_component_total.v register_difference_block.v Reg_3_block.v Rotate_block.v Shift_block.v Shift_fourier_1_1_block.v Shift_fourier_1_2_block.v Shift_fourier_2_block.v Shift_foutirt_1_3_block.v Smooth_block.v Window_block.v Window_reg_3_block.v Window_reg_block.v

ifneq ($(GATES),yes)

# RTL simulation:
SIM_BUILD				= sim_build/rtl
VERILOG_SOURCES += $(addprefix $(SRC_DIR)/,$(PROJECT_SOURCES))

else

# Gate level simulation:
SIM_BUILD				= sim_build/gl
COMPILE_ARGS    += -DGL_TEST
COMPILE_ARGS    += -DFUNCTIONAL
COMPILE_ARGS    += -DUSE_POWER_PINS
COMPILE_ARGS    += -DSIM
COMPILE_ARGS    += -DUNIT_DELAY=\#1
VERILOG_SOURCES += $(PDK_ROOT)/sky130A/libs.ref/sky130_fd_sc_hd/verilog/primitives.v
VERILOG_SOURCES += $(PDK_ROOT)/sky130A/libs.ref/sky130_fd_sc_hd/verilog/sky130_fd_sc_hd.v

# this gets copied in by the GDS action workflow
VERILOG_SOURCES += $(PWD)/gate_level_netlist.v

endif

# Allow sharing configuration between design and testbench via `include`:
COMPILE_ARGS 		+= -I$(SRC_DIR)

# Include the testbench sources:
VERILOG_SOURCES += $(PWD)/tb.v
TOPLEVEL = tb

# List test modules to run, separated by commas and without the .py suffix:
COCOTB_TEST_MODULES = test

# include cocotb's make rules to take care of the simulator setup
include $(shell cocotb-config --makefiles)/Makefile.sim
