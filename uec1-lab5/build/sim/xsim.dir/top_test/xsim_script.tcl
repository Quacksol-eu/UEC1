set_param project.enableReportConfiguration 0
load_feature core
current_fileset
xsim {top_test} -autoloadwcfg -tclbatch {/home/student/ksolecki/Desktop/code/uec1-lab5/sim/top/commands.tcl}
