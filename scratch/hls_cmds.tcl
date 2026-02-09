puts "Tcl commands containing bind:";
puts [lsort [info commands *bind*]]
puts "Tcl commands containing directive:";
puts [lrange [lsort [info commands set_directive_*]] 0 200]
exit
