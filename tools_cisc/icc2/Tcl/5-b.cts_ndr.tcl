#==================================================================================#
# CTS NDRs
#==================================================================================#

set CTS_NDR_MIN_ROUTING_LAYER "M3"
set CTS_NDR_MAX_ROUTING_LAYER "M4"
set CTS_LEAF_NDR_MIN_ROUTING_LAYER "M1"
set CTS_LEAF_NDR_MAX_ROUTING_LAYER "M4"
set CTS_NDR_RULE_NAME "cts_w2_s2_vlg"
set CTS_LEAF_NDR_RULE_NAME "cts_w1_s2"

# for all(root, internal segments, sink)
if { $CTS_NDR_RULE_NAME != "" } {
  remove_routing_rules $CTS_NDR_RULE_NAME > /dev/null

  create_routing_rule $CTS_NDR_RULE_NAME \
    -default_reference_rule \
    -widths { M1 0.1 M2 0.11 M3 0.11 M4 0.11 } \
    -spacings { M2 0.16 M3 0.45 M4 0.45 } \
    -taper_distance 0.4 \
    -driver_taper_distance 0.4 \
    -cuts { \
			{ VIA1 {V1LG 1} } \
			{ VIA2 {V2LG 1} } \
			{ VIA3 {V3LG 1} } \
		}

  set_clock_routing_rules -rules $CTS_NDR_RULE_NAME \
    -min_routing_layer $CTS_NDR_MIN_ROUTING_LAYER \
    -max_routing_layer $CTS_NDR_MAX_ROUTING_LAYER
}
#			{ VIA1 {VIA12LG 1} } \
			{ VIA2 {VIA23LG 1} } \
			{ VIA3 {VIA34LG 1} } \
# for sink segments(override $CTS_NDR_RULE_NAME)
#if {$CTS_LEAF_NDR_RULE_NAME != ""} {
#	remove_routing_rules $CTS_LEAF_NDR_RULE_NAME > /dev/null

#	create_routing_rule $CTS_LEAF_NDR_RULE_NAME \
		-default_reference_rule \
		-spacings { M2 0.16 M3 0.45 M4 0.45 }

#	set_clock_routing_rules -net_type sink -rules $CTS_LEAF_NDR_RULE_NAME \
		-min_routing_layer $CTS_LEAF_NDR_MIN_ROUTING_LAYER \
		-max_routing_layer $CTS_LEAF_NDR_MAX_ROUTING_LAYER
#}
