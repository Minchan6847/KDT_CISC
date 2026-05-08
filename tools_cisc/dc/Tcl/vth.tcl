set LVT [format %3.2f [sizeof_collection [get_cells -quiet -hier -filter "is_hierarchical == false && (ref_name =~ *LVT*)"]]]
set RVT [format %3.2f [sizeof_collection [get_cells -quiet -hier -filter "is_hierarchical == false && (ref_name =~ *RVT*)"]]]
set HVT [format %3.2f [sizeof_collection [get_cells -quiet -hier -filter "is_hierarchical == false && (ref_name =~ *HVT*)"]]]

set LVT_per [format %3.2f [expr ($LVT/($LVT + $RVT + $HVT)) * 100]]

set RVT_per [format %3.2f [expr $RVT/($LVT + $RVT + $HVT) * 100]]

set HVT_per [format %3.2f [expr $HVT/($LVT + $RVT + $HVT) * 100]]
puts "LVT_per : $LVT_per%, RVT_per : $RVT_per%, HVT_per : $HVT_per%"



