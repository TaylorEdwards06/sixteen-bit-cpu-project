onerror {quit -code 1 -f}
onbreak {resume}

set project_root [file normalize [file join [file dirname [info script]] ..]]
cd $project_root

if {![file isdirectory work]} {
    vlib work
}

vlog -sv -work work \
    [file join $project_root rtl pipeline_register.sv] \
    [file join $project_root tests tb_pipeline_register.sv]

vsim -voptargs=+acc -onfinish stop work.tb_pipeline_register
run -all

set passed [string trim [examine -radix binary sim:/tb_pipeline_register/test_passed]]
if {$passed ne "1" && $passed ne "1'b1"} {
    echo "Pipeline-register exercise did not complete successfully."
    quit -code 1 -f
}

quit -code 0 -f
