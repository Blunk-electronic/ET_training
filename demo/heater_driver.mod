-- SYSTEM ET module
-- date 2026-12-28T08:06:18
-- ====================================================================================================

[META BEGIN]
	[SCHEMATIC BEGIN]
		company "Blunk electronic"
		customer "classified"
		partcode NCC-1701-D
		drawing_number DR34/7
		revision 0.3
		drawn_by "Mario Blunk"
		drawn_date 2020-12-11
		checked_by "Sergey Komarov"
		checked_date 2021-01-01
		approved_by "Steve Carpenter"
		approved_date 2021-01-03
		[PREFERRED_LIBRARIES BEGIN]
			path $HOME/git/BEL/ET_component_library/devices/
		[PREFERRED_LIBRARIES END]
	[SCHEMATIC END]
	[BOARD BEGIN]
		company "Blunk electronic"
		customer "classified"
		partcode NCC-1701-E
		drawing_number LY426
		revision 0.1
		drawn_by "Mario Blunk"
		drawn_date 2020-12-21
		checked_by "Dimitry Mishin"
		checked_date 2021-03-04
		approved_by "Tatjana Philipowa"
		approved_date 2021-03-05
		[PREFERRED_LIBRARIES BEGIN]
			path $HOME/git/BEL/ET_component_library/packages/
		[PREFERRED_LIBRARIES END]
	[BOARD END]
[META END]
----------------------------------------------------------------------------------------------------
[RULES BEGIN]
	layout pcb-design-rules/JLP_ML4_standard.dru
[RULES END]
----------------------------------------------------------------------------------------------------
[NET_CLASSES BEGIN]
	[NET_CLASS BEGIN]
		name HC
		description "high current"
		clearance  0.5000
		track_width_min  0.5000
		via_drill_min  0.4000
		via_restring_min  0.4000
		micro_via_drill_min  0.1000
		micro_via_restring_min  0.1000
	[NET_CLASS END]
	[NET_CLASS BEGIN]
		name HV
		description "high voltage"
		clearance  1.0000
		track_width_min  0.5000
		via_drill_min  0.4000
		via_restring_min  0.4000
		micro_via_drill_min  0.1000
		micro_via_restring_min  0.1000
	[NET_CLASS END]
[NET_CLASSES END]
----------------------------------------------------------------------------------------------------
[DRAWING_GRID BEGIN]
	[SCHEMATIC BEGIN]
		on_off on
		spacing x  2.50 y  2.50
		style dots
	[SCHEMATIC END]
	[BOARD BEGIN]
		on_off on
		spacing x  1.0000 y  1.0000
		style dots
	[BOARD END]
[DRAWING_GRID END]
----------------------------------------------------------------------------------------------------
[BOARD_LAYER_STACK BEGIN]
	conductor   1 0.0350
	dielectric  1 0.2500
	conductor   2 0.0180
	dielectric  2 1.4000
	conductor   3 0.0180
	dielectric  3 0.2500
	conductor  4 0.0350 -- bottom signal layer
[BOARD_LAYER_STACK END]
----------------------------------------------------------------------------------------------------
[NETS BEGIN]
	[NET BEGIN]
		name ADC_IN_LOW
		class default
		scope  local
		[STRANDS BEGIN]
			[STRAND BEGIN]
				position sheet  1 x  120.00 y  75.00
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  120.00 y  75.00
						end   x  142.50 y  75.00
						[LABELS BEGIN]
							[LABEL BEGIN]
								position x  127.50 y  75.50
								rotation  0.0
								size  1.30
							[LABEL END]
						[LABELS END]
						[PORTS BEGIN]
							A device R5 unit 1 port 2
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
		[STRANDS END]
		[ROUTE BEGIN]
		[ROUTE END]
	[NET END]

	[NET BEGIN]
		name AGND
		class default
		scope  local
		[STRANDS BEGIN]
			[STRAND BEGIN]
				position sheet  1 x  100.00 y  75.00
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  100.00 y  75.00
						end   x  110.00 y  75.00
						[LABELS BEGIN]
							[LABEL BEGIN]
								position x  105.00 y  75.50
								rotation  0.0
								size  1.30
							[LABEL END]
						[LABELS END]
						[PORTS BEGIN]
							B device R5 unit 1 port 1
							A netchanger 2 port master
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
		[STRANDS END]
		[ROUTE BEGIN]
			[LINE BEGIN]
				start x  18.0000 y  7.0000
				end x  18.0000 y  5.0000
				layer 1
				width  0.3000
			[LINE END]
			[LINE BEGIN]
				start x  18.0000 y  5.0000
				end x  14.0000 y  5.0000
				layer 1
				width  0.3000
			[LINE END]
			[LINE BEGIN]
				start x  14.0000 y  5.0000
				end x  12.0000 y  5.0000
				layer 1
				width  0.3000
			[LINE END]
			[VIA BEGIN]
				category THROUGH
				position x  18.0000 y  7.0000 rotation  0.0000000
				diameter  0.6000
				restring_outer  0.3500
				restring_inner  0.3000
			[VIA END]
			[ZONE BEGIN]
				easing_style none
				easing_radius  0.0000
				width  0.3000
				isolation  0.3000
				priority  0
				layer 1
				fill_style solid
				connection thermal
				pad_technology smt_and_tht
				relief_width_min  0.3100
				relief_gap_max  0.4000
				[CONTOURS BEGIN]
					[LINE BEGIN]
						start x  15.0000 y  0.0000
						end x  40.0000 y  0.0000
					[LINE END]
					[LINE BEGIN]
						start x  40.0000 y  0.0000
						end x  40.0000 y  15.0000
					[LINE END]
					[LINE BEGIN]
						start x  40.0000 y  15.0000
						end x  15.0000 y  15.0000
					[LINE END]
					[LINE BEGIN]
						start x  15.0000 y  15.0000
						end x  15.0000 y  0.0000
					[LINE END]
				[CONTOURS END]
			[ZONE END]
		[ROUTE END]
	[NET END]

	[NET BEGIN]
		name CLK
		class default
		scope  local
		[STRANDS BEGIN]
			[STRAND BEGIN]
				position sheet  5 x  77.50 y  90.00
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  77.50 y  90.00
						end   x  77.50 y  95.00
						[PORTS BEGIN]
							A device R4 unit 1 port 1
						[PORTS END]
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  77.50 y  95.00
						end   x  97.50 y  95.00
						[LABELS BEGIN]
							[LABEL BEGIN]
								position x  90.00 y  95.50
								rotation  0.0
								size  1.30
							[LABEL END]
						[LABELS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
		[STRANDS END]
		[ROUTE BEGIN]
		[ROUTE END]
	[NET END]

	[NET BEGIN]
		name GND
		class default
		scope  local
		[STRANDS BEGIN]
			[STRAND BEGIN]
				position sheet  1 x  77.50 y  72.50
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  72.50 y  97.50
						end   x  77.50 y  97.50
						[LABELS BEGIN]
							[LABEL BEGIN]
								position x  72.50 y  98.00
								rotation  0.0
								size  1.30
							[LABEL END]
						[LABELS END]
						[PORTS BEGIN]
							A device X2 unit 1 port 1
						[PORTS END]
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  77.50 y  97.50
						end   x  77.50 y  92.50
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  77.50 y  97.50
						end   x  77.50 y  117.50
						[JUNCTIONS BEGIN]
							A 
						[JUNCTIONS END]
						[PORTS BEGIN]
							B device C1 unit 1 port 2
						[PORTS END]
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  77.50 y  92.50
						end   x  77.50 y  75.00
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  77.50 y  75.00
						end   x  77.50 y  72.50
						[PORTS BEGIN]
							B device PWR1 unit 1 port GND
						[PORTS END]
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  77.50 y  75.00
						end   x  85.00 y  75.00
						[LABELS BEGIN]
							[LABEL BEGIN]
								position x  80.00 y  75.50
								rotation  0.0
								size  1.30
							[LABEL END]
						[LABELS END]
						[JUNCTIONS BEGIN]
							A 
						[JUNCTIONS END]
						[PORTS BEGIN]
							B netchanger 2 port slave
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
			[STRAND BEGIN]
				position sheet  1 x  90.00 y  92.50
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  90.00 y  105.00
						end   x  90.00 y  92.50
						[PORTS BEGIN]
							A device LED1 unit 1 port C
							B device PWR2 unit 1 port GND
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
			[STRAND BEGIN]
				position sheet  3 x  80.00 y  92.50
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  80.00 y  100.00
						end   x  80.00 y  92.50
						[LABELS BEGIN]
							[LABEL BEGIN]
								position x  79.50 y  95.00
								rotation  90.0
								size  1.30
							[LABEL END]
						[LABELS END]
						[PORTS BEGIN]
							A device IC1 unit P port GND
							B device PWR4 unit 1 port GND
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
			[STRAND BEGIN]
				position sheet  3 x  107.50 y  92.50
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  107.50 y  105.00
						end   x  107.50 y  92.50
						[LABELS BEGIN]
							[LABEL BEGIN]
								position x  107.00 y  95.00
								rotation  90.0
								size  1.30
							[LABEL END]
						[LABELS END]
						[PORTS BEGIN]
							A device C2 unit 1 port 2
							B device PWR5 unit 1 port GND
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
			[STRAND BEGIN]
				position sheet  1 x  150.00 y  92.50
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  150.00 y  95.00
						end   x  150.00 y  92.50
						[PORTS BEGIN]
							A device T1 unit 1 port E
							B device PWR6 unit 1 port GND
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
			[STRAND BEGIN]
				position sheet  5 x  77.50 y  75.00
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  77.50 y  80.00
						end   x  77.50 y  75.00
						[PORTS BEGIN]
							A device R4 unit 1 port 2
							B device PWR7 unit 1 port GND
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
		[STRANDS END]
		[ROUTE BEGIN]
			[LINE BEGIN]
				start x  5.0000 y  7.5000
				end x  5.0000 y  12.5000
				layer 1
				width  1.0000
			[LINE END]
			[LINE BEGIN]
				start x  5.0000 y  21.0780
				end x  5.0000 y  14.0000
				layer 1
				width  0.1500
			[LINE END]
			[LINE BEGIN]
				start x  5.0000 y  12.5000
				end x  5.0000 y  14.0000
				layer 1
				width  0.1500
			[LINE END]
			[LINE BEGIN]
				start x  27.0750 y  17.1900
				end x  28.8100 y  17.1900
				layer 1
				width  0.1500
			[LINE END]
			[LINE BEGIN]
				start x  28.8100 y  17.1900
				end x  29.0000 y  17.0000
				layer 1
				width  0.1500
			[LINE END]
			[LINE BEGIN]
				start x  5.0000 y  14.0000
				end x  7.0000 y  14.0000
				layer 4
				width  0.1500
			[LINE END]
			[LINE BEGIN]
				start x  7.0000 y  14.0000
				end x  8.2500 y  15.2500
				layer 4
				width  0.1500
			[LINE END]
			[LINE BEGIN]
				start x  5.0000 y  7.5000
				end x  9.0000 y  7.5000
				layer 1
				width  0.3000
			[LINE END]
			[LINE BEGIN]
				start x  9.0000 y  7.5000
				end x  9.5000 y  7.0000
				layer 1
				width  0.3000
			[LINE END]
			[LINE BEGIN]
				start x  9.5000 y  7.0000
				end x  9.5000 y  5.5000
				layer 1
				width  0.3000
			[LINE END]
			[LINE BEGIN]
				start x  9.5000 y  5.5000
				end x  10.0000 y  5.0000
				layer 1
				width  0.3000
			[LINE END]
			[LINE BEGIN]
				start x  10.0000 y  5.0000
				end x  11.0000 y  5.0000
				layer 1
				width  0.3000
			[LINE END]
			[LINE BEGIN]
				start x  27.0750 y  17.1900
				end x  12.0000 y  17.1900
				layer 1
				width  0.3000
			[LINE END]
			[LINE BEGIN]
				start x  12.0000 y  17.1900
				end x  12.0000 y  17.0000
				layer 1
				width  0.3000
			[LINE END]
			[LINE BEGIN]
				start x  11.0000 y  5.0000
				end x  12.0000 y  5.0000
				layer 1
				width  0.3000
			[LINE END]
			[VIA BEGIN]
				category THROUGH
				position x  5.0000 y  14.0000 rotation  0.0000000
				diameter  0.6000
				restring_outer  0.3500
				restring_inner  0.3000
			[VIA END]
			[VIA BEGIN]
				category THROUGH
				position x  29.0000 y  17.0000 rotation  0.0000000
				diameter  0.3000
				restring_outer  0.3500
				restring_inner  0.3000
			[VIA END]
			[VIA BEGIN]
				category THROUGH
				position x  2.0000 y  2.0000 rotation  0.0000000
				diameter  0.6000
				restring_outer  0.3500
				restring_inner  0.3000
			[VIA END]
			[VIA BEGIN]
				category BLIND_DRILLED_FROM_TOP
				position x  4.0000 y  2.0000 rotation  0.0000000
				diameter  0.6000
				restring_outer  0.3500
				destination 2
				restring_inner  0.3000
			[VIA END]
			[VIA BEGIN]
				category BLIND_DRILLED_FROM_BOTTOM
				position x  6.0000 y  2.0000 rotation  0.0000000
				diameter  0.6000
				restring_outer  0.3500
				destination 3
				restring_inner  0.3000
			[VIA END]
			[VIA BEGIN]
				category BURIED
				position x  8.0000 y  2.0000 rotation  0.0000000
				diameter  0.6000
				layers 2 3
				restring_inner  0.3000
			[VIA END]
			[ZONE BEGIN]
				easing_style none
				easing_radius  0.0000
				width  0.3000
				isolation  0.3000
				priority  0
				layer 1
				fill_style solid
				connection thermal
				pad_technology smt_and_tht
				relief_width_min  0.3100
				relief_gap_max  0.4000
				[CONTOURS BEGIN]
					[LINE BEGIN]
						start x -1.0000 y  36.0000
						end x  101.0000 y  36.0000
					[LINE END]
					[LINE BEGIN]
						start x  101.0000 y  36.0000
						end x  101.0000 y  60.0000
					[LINE END]
					[LINE BEGIN]
						start x  101.0000 y  60.0000
						end x -1.0000 y  60.0000
					[LINE END]
					[LINE BEGIN]
						start x -1.0000 y  60.0000
						end x -1.0000 y  36.0000
					[LINE END]
				[CONTOURS END]
			[ZONE END]
		[ROUTE END]
	[NET END]

	[NET BEGIN]
		name HEATER_C
		class default
		scope  local
		[STRANDS BEGIN]
			[STRAND BEGIN]
				position sheet  1 x  135.00 y  112.50
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  135.00 y  112.50
						end   x  150.00 y  112.50
						[LABELS BEGIN]
							[LABEL BEGIN]
								position x  140.00 y  113.00
								rotation  0.0
								size  1.30
							[LABEL END]
						[LABELS END]
						[PORTS BEGIN]
							A netchanger 1 port master
						[PORTS END]
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  150.00 y  112.50
						end   x  150.00 y  105.00
						[PORTS BEGIN]
							B device T1 unit 1 port C
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
		[STRANDS END]
		[ROUTE BEGIN]
			[LINE BEGIN]
				start x  80.0000 y  33.0000
				end x  80.0000 y  37.0000
				layer 1
				width  0.5000
			[LINE END]
			[LINE BEGIN]
				start x  80.0000 y  37.0000
				end x  78.0000 y  39.0000
				layer 1
				width  0.5000
			[LINE END]
			[LINE BEGIN]
				start x  78.0000 y  39.0000
				end x  72.0000 y  39.0000
				layer 1
				width  0.5000
			[LINE END]
		[ROUTE END]
	[NET END]

	[NET BEGIN]
		name HEATER_L
		class default
		scope  local
		[STRANDS BEGIN]
			[STRAND BEGIN]
				position sheet  1 x  105.00 y  112.50
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  105.00 y  117.50
						end   x  105.00 y  112.50
						[PORTS BEGIN]
							A device R2 unit 1 port 2
						[PORTS END]
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  105.00 y  112.50
						end   x  120.00 y  112.50
						[LABELS BEGIN]
							[LABEL BEGIN]
								position x  107.50 y  113.00
								rotation  0.0
								size  1.30
							[LABEL END]
						[LABELS END]
						[PORTS BEGIN]
							B netchanger 1 port slave
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
		[STRANDS END]
		[ROUTE BEGIN]
			[LINE BEGIN]
				start x  63.0000 y  39.0000
				end x  67.0000 y  39.0000
				layer 1
				width  0.5000
			[LINE END]
		[ROUTE END]
	[NET END]

	[NET BEGIN]
		name HV_IN
		class HV
		scope  local
		[STRANDS BEGIN]
			[STRAND BEGIN]
				position sheet  4 x  65.00 y  135.00
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  65.00 y  135.00
						end   x  80.00 y  135.00
						[LABELS BEGIN]
							[LABEL BEGIN]
								position x  70.00 y  135.50
								rotation  0.0
								size  1.30
							[LABEL END]
						[LABELS END]
						[PORTS BEGIN]
							A device X5 unit 1 port 1
							B netchanger 3 port master
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
		[STRANDS END]
		[ROUTE BEGIN]
		[ROUTE END]
	[NET END]

	[NET BEGIN]
		name HV_OUT
		class HV
		scope  local
		[STRANDS BEGIN]
			[STRAND BEGIN]
				position sheet  4 x  65.00 y  107.50
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  80.00 y  107.50
						end   x  65.00 y  107.50
						[LABELS BEGIN]
							[LABEL BEGIN]
								position x  67.50 y  108.00
								rotation  0.0
								size  1.30
							[LABEL END]
						[LABELS END]
						[PORTS BEGIN]
							B device X6 unit 1 port 1
							A netchanger 4 port master
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
		[STRANDS END]
		[ROUTE BEGIN]
		[ROUTE END]
	[NET END]

	[NET BEGIN]
		name P5
		class default
		scope  local
		[STRANDS BEGIN]
			[STRAND BEGIN]
				position sheet  3 x  80.00 y  120.00
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  107.50 y  135.00
						end   x  107.50 y  115.00
						[PORTS BEGIN]
							B device C2 unit 1 port 1
						[PORTS END]
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  65.00 y  135.00
						end   x  80.00 y  135.00
						[LABELS BEGIN]
							[LABEL BEGIN]
								position x  67.50 y  135.50
								rotation  0.0
								size  1.30
							[LABEL END]
						[LABELS END]
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  80.00 y  135.00
						end   x  107.50 y  135.00
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  80.00 y  135.00
						end   x  80.00 y  120.00
						[JUNCTIONS BEGIN]
							A 
						[JUNCTIONS END]
						[PORTS BEGIN]
							B device IC1 unit P port VCC
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
			[STRAND BEGIN]
				position sheet  1 x  77.50 y  127.50
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  90.00 y  135.00
						end   x  90.00 y  127.50
						[JUNCTIONS BEGIN]
							A 
						[JUNCTIONS END]
						[PORTS BEGIN]
							B device R1 unit 1 port 1
						[PORTS END]
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  72.50 y  135.00
						end   x  77.50 y  135.00
						[LABELS BEGIN]
							[LABEL BEGIN]
								position x  72.50 y  135.50
								rotation  0.0
								size  1.30
							[LABEL END]
						[LABELS END]
						[PORTS BEGIN]
							A device X1 unit 1 port 1
						[PORTS END]
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  77.50 y  135.00
						end   x  90.00 y  135.00
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  77.50 y  135.00
						end   x  77.50 y  127.50
						[JUNCTIONS BEGIN]
							A 
						[JUNCTIONS END]
						[PORTS BEGIN]
							B device C1 unit 1 port 1
						[PORTS END]
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  90.00 y  135.00
						end   x  105.00 y  135.00
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  105.00 y  135.00
						end   x  142.50 y  135.00
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  105.00 y  135.00
						end   x  105.00 y  127.50
						[JUNCTIONS BEGIN]
							A 
						[JUNCTIONS END]
						[PORTS BEGIN]
							B device R2 unit 1 port 1
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
		[STRANDS END]
		[ROUTE BEGIN]
			[LINE BEGIN]
				start x  5.0000 y  23.9220
				end x  5.0000 y  30.0000
				layer 1
				width  0.1500
			[LINE END]
			[LINE BEGIN]
				start x  4.3166 y  39.3401
				end x  3.0000 y  38.0235
				layer 1
				width  0.1500
			[LINE END]
			[LINE BEGIN]
				start x  3.0000 y  38.0235
				end x  3.0000 y  33.0000
				layer 1
				width  0.1500
			[LINE END]
			[LINE BEGIN]
				start x  5.0000 y  30.0000
				end x  5.0000 y  32.2500
				layer 1
				width  0.1500
			[LINE END]
			[LINE BEGIN]
				start x  5.0000 y  32.2500
				end x  4.2500 y  33.0000
				layer 1
				width  0.1500
			[LINE END]
			[LINE BEGIN]
				start x  4.2500 y  33.0000
				end x  3.0000 y  33.0000
				layer 1
				width  0.1500
			[LINE END]
		[ROUTE END]
	[NET END]

	[NET BEGIN]
		name PROT_1
		class default
		scope  local
		[STRANDS BEGIN]
			[STRAND BEGIN]
				position sheet  4 x  95.00 y  135.00
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  95.00 y  135.00
						end   x  110.00 y  135.00
						[LABELS BEGIN]
							[LABEL BEGIN]
								position x  97.50 y  135.50
								rotation  0.0
								size  1.30
							[LABEL END]
						[LABELS END]
						[PORTS BEGIN]
							A netchanger 3 port slave
						[PORTS END]
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  110.00 y  135.00
						end   x  110.00 y  127.50
						[PORTS BEGIN]
							B device R3 unit 1 port 1
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
		[STRANDS END]
		[ROUTE BEGIN]
		[ROUTE END]
	[NET END]

	[NET BEGIN]
		name PROT_2
		class default
		scope  local
		[STRANDS BEGIN]
			[STRAND BEGIN]
				position sheet  4 x  95.00 y  107.50
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  95.00 y  107.50
						end   x  110.00 y  107.50
						[LABELS BEGIN]
							[LABEL BEGIN]
								position x  97.50 y  108.00
								rotation  0.0
								size  1.30
							[LABEL END]
						[LABELS END]
						[PORTS BEGIN]
							A netchanger 4 port slave
						[PORTS END]
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  110.00 y  107.50
						end   x  110.00 y  117.50
						[PORTS BEGIN]
							B device R3 unit 1 port 2
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
		[STRANDS END]
		[ROUTE BEGIN]
		[ROUTE END]
	[NET END]

	[NET BEGIN]
		name PWR_ON_LED_A
		class default
		scope  local
		[STRANDS BEGIN]
			[STRAND BEGIN]
				position sheet  1 x  90.00 y  115.00
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  90.00 y  117.50
						end   x  90.00 y  115.00
						[PORTS BEGIN]
							A device R1 unit 1 port 2
							B device LED1 unit 1 port A
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
		[STRANDS END]
		[ROUTE BEGIN]
			[LINE BEGIN]
				start x  9.3166 y  44.3401
				end x  9.3166 y  44.3166
				layer 1
				width  0.1500
			[LINE END]
			[LINE BEGIN]
				start x  9.3166 y  44.3166
				end x  5.7500 y  40.7500
				layer 1
				width  0.1500
			[LINE END]
		[ROUTE END]
	[NET END]

	[NET BEGIN]
		name Q
		class default
		scope  local
		[STRANDS BEGIN]
			[STRAND BEGIN]
				position sheet  2 x  95.00 y  107.50
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  75.00 y  135.00
						end   x  70.00 y  135.00
						[PORTS BEGIN]
							A device IC1 unit A port I2
						[PORTS END]
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  70.00 y  135.00
						end   x  70.00 y  127.50
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  70.00 y  127.50
						end   x  97.50 y  117.50
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  97.50 y  117.50
						end   x  97.50 y  107.50
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  97.50 y  107.50
						end   x  95.00 y  107.50
						[PORTS BEGIN]
							B device IC1 unit D port O
						[PORTS END]
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  97.50 y  107.50
						end   x  105.00 y  107.50
						[CONNECTORS BEGIN]
							B direction passive
						[CONNECTORS END]
						[JUNCTIONS BEGIN]
							A 
						[JUNCTIONS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
		[STRANDS END]
		[ROUTE BEGIN]
		[ROUTE END]
	[NET END]

	[NET BEGIN]
		name Q_N
		class default
		scope  local
		[STRANDS BEGIN]
			[STRAND BEGIN]
				position sheet  2 x  70.00 y  112.50
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  75.00 y  112.50
						end   x  70.00 y  112.50
						[PORTS BEGIN]
							A device IC1 unit D port I1
						[PORTS END]
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  70.00 y  112.50
						end   x  70.00 y  120.00
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  70.00 y  120.00
						end   x  97.50 y  127.50
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  97.50 y  127.50
						end   x  97.50 y  140.00
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  97.50 y  140.00
						end   x  95.00 y  140.00
						[PORTS BEGIN]
							B device IC1 unit A port O
						[PORTS END]
					[SEGMENT END]
					[SEGMENT BEGIN]
						start x  97.50 y  140.00
						end   x  105.00 y  140.00
						[CONNECTORS BEGIN]
							B direction passive
						[CONNECTORS END]
						[JUNCTIONS BEGIN]
							A 
						[JUNCTIONS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
		[STRANDS END]
		[ROUTE BEGIN]
		[ROUTE END]
	[NET END]

	[NET BEGIN]
		name RESET_N
		class default
		scope  local
		[STRANDS BEGIN]
			[STRAND BEGIN]
				position sheet  2 x  62.50 y  102.50
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  75.00 y  102.50
						end   x  62.50 y  102.50
						[LABELS BEGIN]
							[LABEL BEGIN]
								position x  65.00 y  103.00
								rotation  0.0
								size  1.30
							[LABEL END]
						[LABELS END]
						[PORTS BEGIN]
							A device IC1 unit D port I2
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
			[STRAND BEGIN]
				position sheet  2 x  27.50 y  155.00
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  27.50 y  155.00
						end   x  45.00 y  155.00
						[LABELS BEGIN]
							[LABEL BEGIN]
								position x  35.00 y  155.50
								rotation  0.0
								size  1.30
							[LABEL END]
						[LABELS END]
						[PORTS BEGIN]
							A device X4 unit 1 port 1
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
		[STRANDS END]
		[ROUTE BEGIN]
		[ROUTE END]
	[NET END]

	[NET BEGIN]
		name SET_N
		class default
		scope  local
		[STRANDS BEGIN]
			[STRAND BEGIN]
				position sheet  2 x  62.50 y  145.00
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  75.00 y  145.00
						end   x  62.50 y  145.00
						[LABELS BEGIN]
							[LABEL BEGIN]
								position x  65.00 y  145.50
								rotation  0.0
								size  1.30
							[LABEL END]
						[LABELS END]
						[PORTS BEGIN]
							A device IC1 unit A port I1
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
			[STRAND BEGIN]
				position sheet  2 x  27.50 y  172.50
				[SEGMENTS BEGIN]
					[SEGMENT BEGIN]
						start x  27.50 y  172.50
						end   x  45.00 y  172.50
						[LABELS BEGIN]
							[LABEL BEGIN]
								position x  35.00 y  173.00
								rotation  0.0
								size  1.30
							[LABEL END]
						[LABELS END]
						[PORTS BEGIN]
							A device X3 unit 1 port 1
						[PORTS END]
					[SEGMENT END]
				[SEGMENTS END]
			[STRAND END]
		[STRANDS END]
		[ROUTE BEGIN]
		[ROUTE END]
	[NET END]

[NETS END]
----------------------------------------------------------------------------------------------------
[DRAWING_FRAMES BEGIN]
	[SCHEMATIC BEGIN]
		template dummy_frame.frs
		[SHEET_DESCRIPTIONS BEGIN]
			[SHEET BEGIN]
				number  1
				category PRODUCT
				text "Power Supply"
			[SHEET END]
			[SHEET BEGIN]
				number  2
				category DEVELOPMENT
				text "Logic Block"
			[SHEET END]
			[SHEET BEGIN]
				number  3
				category ROUTING
				text "Logic Block Power Decoupling"
			[SHEET END]
			[SHEET BEGIN]
				number  4
				category PRODUCT
				text "High Voltage / ESD protection"
			[SHEET END]
		[SHEET_DESCRIPTIONS END]
	[SCHEMATIC END]
	[BOARD BEGIN]
		template dummy_frame.frb
		position x -60 y -80
	[BOARD END]
[DRAWING_FRAMES END]
----------------------------------------------------------------------------------------------------
[TEXTS BEGIN]
[TEXTS END]
----------------------------------------------------------------------------------------------------
[SUBMODULES BEGIN]
[SUBMODULES END]
----------------------------------------------------------------------------------------------------
[DEVICES BEGIN]
	[DEVICE BEGIN]
		name C1
		appearance PCB
		model ../../ET_component_library/devices/passive/capacitors/C_pol.dev
		value 10u
		variant S_1206
		partcode C_PAC_S_1206_VAL_10u
		[PACKAGE BEGIN]
			position x  5.0000 y  22.5000 rotation  0.0000000 face  top
			[PLACEHOLDERS BEGIN]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning name
					anchor relative
					position x  2.6000 y  0.0000 rotation  90.0000000 face  top
					size  1.2000
					linewidth  0.1500
					alignment horizontal center vertical bottom
				[PLACEHOLDER END]
				[PLACEHOLDER BEGIN]
					layer assy_doc
					meaning value
					anchor relative
					position x  4.2000 y  0.0000 rotation  90.0000000 face  top
					size  1.2000
					linewidth  0.1500
					alignment horizontal center vertical bottom
				[PLACEHOLDER END]
			[PLACEHOLDERS END]
		[PACKAGE END]
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  1 x  77.50 y  122.50 rotation  0.0
				mirrored no
				[PLACEHOLDERS BEGIN]
					[PLACEHOLDER BEGIN]
						meaning name
						position x  1.60 y  2.00
						size  1.20
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning value
						position x  1.60 y -2.50
						size  1.20
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning purpose
						position x  0.00 y  0.00
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
				[PLACEHOLDERS END]
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name C2
		appearance PCB
		model ../../ET_component_library/devices/passive/capacitors/C.dev
		value 100n
		variant S_0805
		partcode C_PAC_S_0805_VAL_100n
		[PACKAGE BEGIN]
			position x  30.0000 y  28.0000 rotation  270.0000000 face  top
			[PLACEHOLDERS BEGIN]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning name
					anchor relative
					position x  2.2000 y  0.0000 rotation  90.0000000 face  top
					size  1.2000
					linewidth  0.1500
					alignment horizontal center vertical bottom
				[PLACEHOLDER END]
				[PLACEHOLDER BEGIN]
					layer assy_doc
					meaning value
					anchor relative
					position x  3.8000 y  0.0000 rotation  90.0000000 face  top
					size  1.2000
					linewidth  0.1500
					alignment horizontal center vertical bottom
				[PLACEHOLDER END]
			[PLACEHOLDERS END]
		[PACKAGE END]
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  3 x  107.50 y  110.00 rotation  0.0
				mirrored no
				[PLACEHOLDERS BEGIN]
					[PLACEHOLDER BEGIN]
						meaning name
						position x  1.60 y  1.00
						size  1.20
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning value
						position x  1.60 y -2.50
						size  1.20
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning purpose
						position x  0.00 y  0.00
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
				[PLACEHOLDERS END]
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name IC1
		appearance PCB
		model ../../ET_component_library/devices/active/logic/7400_ext.dev
		value 7400
		variant D
		partcode IC_PAC_S_SO14_VAL_7400
		[PACKAGE BEGIN]
			position x  30.0000 y  21.0000 rotation  0.0000000 face  top
			[PLACEHOLDERS BEGIN]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning name
					anchor relative
					position x -2.0000 y -6.0000 rotation  0.0000000 face  top
					size  1.0000
					linewidth  0.1500
					alignment horizontal right vertical bottom
				[PLACEHOLDER END]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning value
					anchor relative
					position x -2.0000 y -8.0000 rotation  0.0000000 face  top
					size  1.0000
					linewidth  0.1500
					alignment horizontal center vertical bottom
				[PLACEHOLDER END]
			[PLACEHOLDERS END]
		[PACKAGE END]
		[UNITS BEGIN]
			[UNIT BEGIN]
				name A
				position sheet  2 x  85.00 y  140.00 rotation  0.0
				mirrored no
				[PLACEHOLDERS BEGIN]
					[PLACEHOLDER BEGIN]
						meaning name
						position x -3.00 y -9.00
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning value
						position x -3.00 y -11.00
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning purpose
						position x  0.00 y  0.00
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
				[PLACEHOLDERS END]
			[UNIT END]
			[UNIT BEGIN]
				name D
				position sheet  2 x  85.00 y  107.50 rotation  0.0
				mirrored no
				[PLACEHOLDERS BEGIN]
					[PLACEHOLDER BEGIN]
						meaning name
						position x -3.00 y -9.00
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning value
						position x -3.00 y -11.00
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning purpose
						position x  0.00 y  0.00
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
				[PLACEHOLDERS END]
			[UNIT END]
			[UNIT BEGIN]
				name P
				position sheet  3 x  80.00 y  110.00 rotation  0.0
				mirrored no
				[PLACEHOLDERS BEGIN]
					[PLACEHOLDER BEGIN]
						meaning name
						position x  5.20 y  2.50
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning value
						position x  5.20 y -2.50
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning purpose
						position x  0.00 y  0.00
						size  1.30
						rotation  0.0
						alignment horizontal center vertical center
					[PLACEHOLDER END]
				[PLACEHOLDERS END]
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name LED1
		appearance PCB
		model ../../ET_component_library/devices/active/opto/led-single.dev
		value green
		variant S_0805
		partcode LED_PAC_S_0805_VAL_green
		purpose "PWR ON"
		[PACKAGE BEGIN]
			position x  10.0000 y  45.0000 rotation  134.0000000 face  top
			[PLACEHOLDERS BEGIN]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning name
					anchor relative
					position x  2.2000 y  0.0000 rotation  90.0000000 face  top
					size  1.2000
					linewidth  0.1500
					alignment horizontal center vertical bottom
				[PLACEHOLDER END]
				[PLACEHOLDER BEGIN]
					layer assy_doc
					meaning value
					anchor relative
					position x  3.8000 y  0.0000 rotation  90.0000000 face  top
					size  1.2000
					linewidth  0.1500
					alignment horizontal center vertical bottom
				[PLACEHOLDER END]
			[PLACEHOLDERS END]
		[PACKAGE END]
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  1 x  90.00 y  110.00 rotation  0.0
				mirrored no
				[PLACEHOLDERS BEGIN]
					[PLACEHOLDER BEGIN]
						meaning name
						position x  2.00 y  1.00
						size  1.20
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning value
						position x  2.00 y -1.00
						size  1.20
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning purpose
						position x  2.00 y -3.00
						size  1.20
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
				[PLACEHOLDERS END]
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name PWR1
		appearance VIRTUAL
		model ../../ET_component_library/devices/supply/gnd.dev
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  1 x  77.50 y  67.50 rotation  0.0
				mirrored no
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name PWR2
		appearance VIRTUAL
		model ../../ET_component_library/devices/supply/gnd.dev
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  1 x  90.00 y  87.50 rotation  0.0
				mirrored no
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name PWR4
		appearance VIRTUAL
		model ../../ET_component_library/devices/supply/gnd.dev
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  3 x  80.00 y  87.50 rotation  0.0
				mirrored no
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name PWR5
		appearance VIRTUAL
		model ../../ET_component_library/devices/supply/gnd.dev
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  3 x  107.50 y  87.50 rotation  0.0
				mirrored no
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name PWR6
		appearance VIRTUAL
		model ../../ET_component_library/devices/supply/gnd.dev
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  1 x  150.00 y  87.50 rotation  0.0
				mirrored no
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name PWR7
		appearance VIRTUAL
		model ../../ET_component_library/devices/supply/gnd.dev
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  5 x  77.50 y  70.00 rotation  0.0
				mirrored no
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name R1
		appearance PCB
		model ../../ET_component_library/devices/passive/resistors/R.dev
		value 1k
		variant S_0805
		partcode R_PAC_S_0805_VAL_1k
		[PACKAGE BEGIN]
			position x  5.0000 y  40.0000 rotation  134.0000000 face  top
			[PLACEHOLDERS BEGIN]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning name
					anchor relative
					position x  2.2000 y  0.0000 rotation  90.0000000 face  top
					size  1.2000
					linewidth  0.1500
					alignment horizontal center vertical bottom
				[PLACEHOLDER END]
				[PLACEHOLDER BEGIN]
					layer assy_doc
					meaning value
					anchor relative
					position x  3.8000 y  0.0000 rotation  90.0000000 face  top
					size  1.2000
					linewidth  0.1500
					alignment horizontal center vertical bottom
				[PLACEHOLDER END]
			[PLACEHOLDERS END]
		[PACKAGE END]
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  1 x  90.00 y  122.50 rotation  0.0
				mirrored no
				[PLACEHOLDERS BEGIN]
					[PLACEHOLDER BEGIN]
						meaning name
						position x  1.60 y  1.00
						size  1.20
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning value
						position x  1.60 y -1.00
						size  1.20
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning purpose
						position x  0.00 y  0.00
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
				[PLACEHOLDERS END]
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name R2
		appearance PCB
		model ../../ET_component_library/devices/passive/resistors/R.dev
		value 100R
		variant T_0207
		partcode R_PAC_T_0207_pitch_12mm_VAL_4k7
		[PACKAGE BEGIN]
			position x  63.0000 y  33.0000 rotation  90.0000000 face  top
			[PLACEHOLDERS BEGIN]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning name
					anchor absolute
					position x  66.0000 y  29.0000 rotation  0.0000000 face  top
					size  1.0000
					linewidth  0.1500
					alignment horizontal left vertical center
				[PLACEHOLDER END]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning purpose
					anchor relative
					position x  0.0000 y -6.0000 rotation  0.0000000 face  top
					size  1.0000
					linewidth  0.1500
					alignment horizontal left vertical center
				[PLACEHOLDER END]
				[PLACEHOLDER BEGIN]
					layer assy_doc
					meaning value
					anchor absolute
					position x  64.0000 y  30.0000 rotation  0.0000000 face  top
					size  1.0000
					linewidth  0.1500
					alignment horizontal left vertical center
				[PLACEHOLDER END]
			[PLACEHOLDERS END]
		[PACKAGE END]
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  1 x  105.00 y  122.50 rotation  0.0
				mirrored no
				[PLACEHOLDERS BEGIN]
					[PLACEHOLDER BEGIN]
						meaning name
						position x  1.60 y  1.00
						size  1.20
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning value
						position x  1.60 y -1.00
						size  1.20
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning purpose
						position x  0.00 y  0.00
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
				[PLACEHOLDERS END]
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name R3
		appearance PCB
		model ../../ET_component_library/devices/passive/resistors/R.dev
		value 1M
		variant T_0207
		partcode R_PAC_T_0207_pitch_12mm_VAL_1M
		purpose "ESD protection"
		[PACKAGE BEGIN]
			position x  85.0000 y  12.5000 rotation  270.0000000 face  top
			[PLACEHOLDERS BEGIN]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning name
					anchor relative
					position x  0.0000 y -3.0000 rotation  0.0000000 face  top
					size  1.0000
					linewidth  0.1500
					alignment horizontal left vertical center
				[PLACEHOLDER END]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning purpose
					anchor relative
					position x  0.0000 y -6.0000 rotation  0.0000000 face  top
					size  1.0000
					linewidth  0.1500
					alignment horizontal left vertical center
				[PLACEHOLDER END]
				[PLACEHOLDER BEGIN]
					layer assy_doc
					meaning value
					anchor relative
					position x  0.0000 y -4.5000 rotation  0.0000000 face  top
					size  1.0000
					linewidth  0.1500
					alignment horizontal left vertical center
				[PLACEHOLDER END]
			[PLACEHOLDERS END]
		[PACKAGE END]
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  4 x  110.00 y  122.50 rotation  0.0
				mirrored no
				[PLACEHOLDERS BEGIN]
					[PLACEHOLDER BEGIN]
						meaning name
						position x  2.50 y  0.00
						size  1.20
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning value
						position x  2.50 y -2.50
						size  1.20
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning purpose
						position x  2.50 y -5.00
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
				[PLACEHOLDERS END]
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name R4
		appearance PCB
		model ../../ET_component_library/devices/passive/resistors/R.dev
		variant S_0805
		[PACKAGE BEGIN]
			position x  16.0000 y  21.0000 rotation  0.0000000 face  top
			[PLACEHOLDERS BEGIN]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning name
					anchor relative
					position x  2.2000 y  1.0000 rotation  90.0000000 face  top
					size  1.2000
					linewidth  0.1500
					alignment horizontal center vertical bottom
				[PLACEHOLDER END]
				[PLACEHOLDER BEGIN]
					layer assy_doc
					meaning value
					anchor relative
					position x  3.8000 y  0.0000 rotation  90.0000000 face  top
					size  1.2000
					linewidth  0.1500
					alignment horizontal center vertical bottom
				[PLACEHOLDER END]
			[PLACEHOLDERS END]
		[PACKAGE END]
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  5 x  77.50 y  85.00 rotation  0.0
				mirrored no
				[PLACEHOLDERS BEGIN]
					[PLACEHOLDER BEGIN]
						meaning name
						position x  1.60 y  1.00
						size  1.20
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning value
						position x  1.60 y -1.00
						size  1.20
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning purpose
						position x  0.00 y  0.00
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
				[PLACEHOLDERS END]
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name R5
		appearance PCB
		model ../../ET_component_library/devices/passive/resistors/R.dev
		value 22R
		variant S_0805
		partcode R_PAC_S_0805_VAL_1k
		[PACKAGE BEGIN]
			position x  18.0000 y  4.0000 rotation  0.0000000 face  top
			[PLACEHOLDERS BEGIN]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning name
					anchor relative
					position x  2.2000 y  0.0000 rotation  90.0000000 face  top
					size  1.2000
					linewidth  0.1500
					alignment horizontal center vertical bottom
				[PLACEHOLDER END]
				[PLACEHOLDER BEGIN]
					layer assy_doc
					meaning value
					anchor relative
					position x  3.8000 y  0.0000 rotation  90.0000000 face  top
					size  1.2000
					linewidth  0.1500
					alignment horizontal center vertical bottom
				[PLACEHOLDER END]
			[PLACEHOLDERS END]
		[PACKAGE END]
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  1 x  115.00 y  75.00 rotation  90.0
				mirrored no
				[PLACEHOLDERS BEGIN]
					[PLACEHOLDER BEGIN]
						meaning name
						position x -1.00 y  1.60
						size  1.20
						rotation  90.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning value
						position x  1.00 y  1.60
						size  1.20
						rotation  90.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning purpose
						position x  0.00 y  0.00
						size  1.30
						rotation  90.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
				[PLACEHOLDERS END]
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name T1
		appearance PCB
		model ../../ET_component_library/devices/active/transistor/npn.dev
		value BD136
		variant T_TO220H
		[PACKAGE BEGIN]
			position x  80.0000 y  33.0000 rotation  0.0000000 face  top
			[PLACEHOLDERS BEGIN]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning name
					anchor relative
					position x  0.0000 y -5.5000 rotation  0.0000000 face  top
					size  1.5000
					linewidth  0.1500
					alignment horizontal center vertical bottom
				[PLACEHOLDER END]
				[PLACEHOLDER BEGIN]
					layer assy_doc
					meaning value
					anchor relative
					position x  0.0000 y -7.5000 rotation  0.0000000 face  top
					size  1.5000
					linewidth  0.1500
					alignment horizontal center vertical bottom
				[PLACEHOLDER END]
			[PLACEHOLDERS END]
		[PACKAGE END]
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  1 x  150.00 y  100.00 rotation  0.0
				mirrored no
				[PLACEHOLDERS BEGIN]
					[PLACEHOLDER BEGIN]
						meaning name
						position x  2.00 y  1.00
						size  1.20
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning value
						position x  2.00 y -1.00
						size  1.20
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning purpose
						position x  0.00 y  0.00
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
				[PLACEHOLDERS END]
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name X1
		appearance PCB
		model ../../ET_component_library/devices/passive/connectors/X_male_single.dev
		variant T_male_blade
		partcode X_PAC_T_male_blade_single
		[PACKAGE BEGIN]
			position x  5.0000 y  30.0000 rotation  0.0000000 face  top
			[PLACEHOLDERS BEGIN]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning name
					anchor relative
					position x  3.5000 y  0.0000 rotation  0.0000000 face  top
					size  1.5000
					linewidth  0.1500
					alignment horizontal left vertical center
				[PLACEHOLDER END]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning purpose
					anchor relative
					position x  3.5000 y -2.0000 rotation  0.0000000 face  top
					size  1.5000
					linewidth  0.1500
					alignment horizontal left vertical center
				[PLACEHOLDER END]
			[PLACEHOLDERS END]
		[PACKAGE END]
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  1 x  70.00 y  135.00 rotation  0.0
				mirrored no
				[PLACEHOLDERS BEGIN]
					[PLACEHOLDER BEGIN]
						meaning name
						position x  0.00 y -1.50
						size  1.20
						rotation  0.0
						alignment horizontal left vertical center
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning value
						position x  0.00 y  0.00
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning purpose
						position x  0.00 y -3.00
						size  1.20
						rotation  0.0
						alignment horizontal left vertical center
					[PLACEHOLDER END]
				[PLACEHOLDERS END]
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name X2
		appearance PCB
		model ../../ET_component_library/devices/passive/connectors/X_male_single.dev
		variant T_male_blade
		partcode X_PAC_T_male_blade_single
		[PACKAGE BEGIN]
			position x  5.0000 y  7.5000 rotation  0.0000000 face  top
			[PLACEHOLDERS BEGIN]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning name
					anchor relative
					position x  3.5000 y  0.0000 rotation  0.0000000 face  top
					size  1.5000
					linewidth  0.1500
					alignment horizontal left vertical center
				[PLACEHOLDER END]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning purpose
					anchor relative
					position x  3.5000 y -2.0000 rotation  0.0000000 face  top
					size  1.5000
					linewidth  0.1500
					alignment horizontal left vertical center
				[PLACEHOLDER END]
			[PLACEHOLDERS END]
		[PACKAGE END]
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  1 x  70.00 y  97.50 rotation  0.0
				mirrored no
				[PLACEHOLDERS BEGIN]
					[PLACEHOLDER BEGIN]
						meaning name
						position x  0.00 y -1.50
						size  1.20
						rotation  0.0
						alignment horizontal left vertical center
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning value
						position x  0.00 y  0.00
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning purpose
						position x  0.00 y -3.00
						size  1.20
						rotation  0.0
						alignment horizontal left vertical center
					[PLACEHOLDER END]
				[PLACEHOLDERS END]
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name X3
		appearance PCB
		model ../../ET_component_library/devices/passive/connectors/X_male_single.dev
		variant T_male_blade
		partcode X_PAC_T_male_blade_single
		purpose "SET"
		[PACKAGE BEGIN]
			position x  47.5000 y  5.0000 rotation  90.0000000 face  top
			[PLACEHOLDERS BEGIN]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning name
					anchor relative
					position x  3.5000 y  0.0000 rotation  0.0000000 face  top
					size  1.5000
					linewidth  0.1500
					alignment horizontal left vertical center
				[PLACEHOLDER END]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning purpose
					anchor relative
					position x  3.5000 y -2.0000 rotation  0.0000000 face  top
					size  1.5000
					linewidth  0.1500
					alignment horizontal left vertical center
				[PLACEHOLDER END]
			[PLACEHOLDERS END]
		[PACKAGE END]
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  2 x  25.00 y  172.50 rotation  0.0
				mirrored no
				[PLACEHOLDERS BEGIN]
					[PLACEHOLDER BEGIN]
						meaning name
						position x  0.00 y -1.50
						size  1.20
						rotation  0.0
						alignment horizontal left vertical center
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning value
						position x  0.00 y  0.00
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning purpose
						position x  0.00 y -3.00
						size  1.20
						rotation  0.0
						alignment horizontal left vertical center
					[PLACEHOLDER END]
				[PLACEHOLDERS END]
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name X4
		appearance PCB
		model ../../ET_component_library/devices/passive/connectors/X_male_single.dev
		variant T_male_blade
		partcode X_PAC_T_male_blade_single
		purpose "RESET"
		[PACKAGE BEGIN]
			position x  57.5000 y  5.0000 rotation  90.0000000 face  top
			[PLACEHOLDERS BEGIN]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning name
					anchor relative
					position x  3.5000 y  0.0000 rotation  0.0000000 face  top
					size  1.5000
					linewidth  0.1500
					alignment horizontal left vertical center
				[PLACEHOLDER END]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning purpose
					anchor relative
					position x  3.5000 y -2.0000 rotation  0.0000000 face  top
					size  1.5000
					linewidth  0.1500
					alignment horizontal left vertical center
				[PLACEHOLDER END]
			[PLACEHOLDERS END]
		[PACKAGE END]
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  2 x  25.00 y  155.00 rotation  0.0
				mirrored no
				[PLACEHOLDERS BEGIN]
					[PLACEHOLDER BEGIN]
						meaning name
						position x  0.00 y -1.50
						size  1.20
						rotation  0.0
						alignment horizontal left vertical center
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning value
						position x  0.00 y  0.00
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning purpose
						position x  0.00 y -3.00
						size  1.20
						rotation  0.0
						alignment horizontal left vertical center
					[PLACEHOLDER END]
				[PLACEHOLDERS END]
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name X5
		appearance PCB
		model ../../ET_component_library/devices/passive/connectors/X_male_single.dev
		variant T_male_blade
		partcode X_PAC_T_male_blade_single
		purpose "HV_P"
		[PACKAGE BEGIN]
			position x  95.0000 y  22.5000 rotation  180.0000000 face  top
			[PLACEHOLDERS BEGIN]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning name
					anchor absolute
					position x  92.5000 y  20.0000 rotation  180.0000000 face  top
					size  1.5000
					linewidth  0.1500
					alignment horizontal left vertical center
				[PLACEHOLDER END]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning purpose
					anchor relative
					position x  3.5000 y -2.0000 rotation  0.0000000 face  top
					size  1.5000
					linewidth  0.1500
					alignment horizontal left vertical center
				[PLACEHOLDER END]
			[PLACEHOLDERS END]
		[PACKAGE END]
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  4 x  62.50 y  135.00 rotation  0.0
				mirrored no
				[PLACEHOLDERS BEGIN]
					[PLACEHOLDER BEGIN]
						meaning name
						position x  0.00 y -1.50
						size  1.20
						rotation  0.0
						alignment horizontal left vertical center
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning value
						position x  0.00 y  0.00
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning purpose
						position x  0.00 y -3.00
						size  1.20
						rotation  0.0
						alignment horizontal left vertical center
					[PLACEHOLDER END]
				[PLACEHOLDERS END]
			[UNIT END]
		[UNITS END]
	[DEVICE END]

	[DEVICE BEGIN]
		name X6
		appearance PCB
		model ../../ET_component_library/devices/passive/connectors/X_male_single.dev
		variant T_male_blade
		partcode X_PAC_T_male_blade_single
		purpose "HV_N"
		[PACKAGE BEGIN]
			position x  95.0000 y  10.0000 rotation  180.0000000 face  top
			[PLACEHOLDERS BEGIN]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning name
					anchor absolute
					position x  92.5000 y  7.5000 rotation  180.0000000 face  top
					size  1.5000
					linewidth  0.1500
					alignment horizontal left vertical center
				[PLACEHOLDER END]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning purpose
					anchor relative
					position x  3.5000 y -2.0000 rotation  0.0000000 face  top
					size  1.5000
					linewidth  0.1500
					alignment horizontal left vertical center
				[PLACEHOLDER END]
			[PLACEHOLDERS END]
		[PACKAGE END]
		[UNITS BEGIN]
			[UNIT BEGIN]
				name 1
				position sheet  4 x  62.50 y  107.50 rotation  0.0
				mirrored no
				[PLACEHOLDERS BEGIN]
					[PLACEHOLDER BEGIN]
						meaning name
						position x  0.00 y -1.50
						size  1.20
						rotation  0.0
						alignment horizontal left vertical center
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning value
						position x  0.00 y  0.00
						size  1.30
						rotation  0.0
						alignment horizontal left vertical bottom
					[PLACEHOLDER END]
					[PLACEHOLDER BEGIN]
						meaning purpose
						position x  0.00 y -3.00
						size  1.20
						rotation  0.0
						alignment horizontal left vertical center
					[PLACEHOLDER END]
				[PLACEHOLDERS END]
			[UNIT END]
		[UNITS END]
	[DEVICE END]

[DEVICES END]
----------------------------------------------------------------------------------------------------
[ASSEMBLY_VARIANTS BEGIN]
[ASSEMBLY_VARIANTS END]
----------------------------------------------------------------------------------------------------
[NETCHANGERS BEGIN]
	[NETCHANGER BEGIN]
		name 1
		direction FORWARD
		position_in_schematic sheet  1 x  127.50 y  112.50 rotation  0.0
		position_in_board x  69.0000 y  39.0000
		layer 3
	[NETCHANGER END]
	[NETCHANGER BEGIN]
		name 2
		direction FORWARD
		position_in_schematic sheet  1 x  92.50 y  75.00 rotation  0.0
		position_in_board x  12.0000 y  5.0000
		layer 1
	[NETCHANGER END]
	[NETCHANGER BEGIN]
		name 3
		direction BACKWARD
		position_in_schematic sheet  4 x  87.50 y  135.00 rotation  0.0
		position_in_board x  91.0000 y  18.0000
		layer 1
	[NETCHANGER END]
	[NETCHANGER BEGIN]
		name 4
		direction BACKWARD
		position_in_schematic sheet  4 x  87.50 y  107.50 rotation  0.0
		position_in_board x  91.0000 y  6.0000
		layer 1
	[NETCHANGER END]
[NETCHANGERS END]
----------------------------------------------------------------------------------------------------
[BOARD BEGIN]
	[USER_SETTINGS BEGIN]
		[VIAS BEGIN]
			drill  0.6000
			restring_inner  0.3000
			restring_outer  0.3500
		[VIAS END]
		[FILL_ZONES_CONDUCTOR BEGIN]
			fill_style solid
			linewidth  0.3000
			priority  0
			isolation  0.3000
			spacing  0.0500
			connection thermal
			pad_technology smt_and_tht
			relief_width_min  0.3100
			relief_gap_max  0.4000
			easing_style none
			easing_radius  0.0000
		[FILL_ZONES_CONDUCTOR END]
	[USER_SETTINGS END]
	[DEVICES_NON_ELECTRIC BEGIN]
		[DEVICE BEGIN]
			name C3
			position x  39.0000 y  29.0000 rotation  0.0000000 face  top
			model ../../ET_component_library/packages/S_1206.pac
			[PLACEHOLDERS BEGIN]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning name
					anchor relative
					position x  2.6000 y  0.0000 rotation  90.0000000 face  top
					size  1.2000
					linewidth  0.1500
					alignment horizontal center vertical bottom
				[PLACEHOLDER END]
				[PLACEHOLDER BEGIN]
					layer assy_doc
					meaning value
					anchor relative
					position x  4.2000 y  0.0000 rotation  90.0000000 face  top
					size  1.2000
					linewidth  0.1500
					alignment horizontal center vertical bottom
				[PLACEHOLDER END]
			[PLACEHOLDERS END]
		[DEVICE END]
		[DEVICE BEGIN]
			name FD1
			position x  96.0000 y  66.0000 rotation  0.0000000 face  top
			model ../../ET_component_library/packages/fiducials/crosshair_4.pac
			[PLACEHOLDERS BEGIN]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning name
					anchor relative
					position x -1.0000 y -3.0000 rotation  0.0000000 face  top
					size  1.0000
					linewidth  0.1500
					alignment horizontal center vertical center
				[PLACEHOLDER END]
			[PLACEHOLDERS END]
		[DEVICE END]
		[DEVICE BEGIN]
			name FD2
			position x  6.0000 y  3.0000 rotation  0.0000000 face  top
			model ../../ET_component_library/packages/fiducials/crosshair_4.pac
			[PLACEHOLDERS BEGIN]
				[PLACEHOLDER BEGIN]
					layer silkscreen
					meaning name
					anchor relative
					position x -1.0000 y -3.0000 rotation  0.0000000 face  top
					size  1.0000
					linewidth  0.1500
					alignment horizontal center vertical center
				[PLACEHOLDER END]
			[PLACEHOLDERS END]
		[DEVICE END]
		[DEVICE BEGIN]
			name MH1
			position x  95.0000 y  75.0000 rotation  0.0000000 face  top
			model ../../ET_component_library/packages/holes/mounting_hole_round_4mm.pac
			[PLACEHOLDERS BEGIN]
			[PLACEHOLDERS END]
		[DEVICE END]
		[DEVICE BEGIN]
			name MH2
			position x  34.0000 y  8.0000 rotation  0.0000000 face  top
			model ../../ET_component_library/packages/holes/mounting_hole_round_4mm.pac
			[PLACEHOLDERS BEGIN]
			[PLACEHOLDERS END]
		[DEVICE END]
	[DEVICES_NON_ELECTRIC END]
	[SILKSCREEN BEGIN]
		[TOP BEGIN]
			[LINE BEGIN]
				start x  80.0000 y  68.0000
				end x  65.0000 y  68.0000
				width  1.0000
			[LINE END]
			[LINE BEGIN]
				start x  65.0000 y  68.0000
				end x  68.0000 y  71.0000
				width  1.0000
			[LINE END]
			[LINE BEGIN]
				start x  65.0000 y  68.0000
				end x  68.0000 y  65.0000
				width  1.0000
			[LINE END]
			[TEXT BEGIN]
				content "AIRFLOW"
				position x  71.0000 y  63.0000 rotation  0.0000000
				size  3.0000
				linewidth  0.5000
				alignment horizontal left vertical bottom
			[TEXT END]
			[PLACEHOLDER BEGIN]
				meaning MODULE
				position x  44.0000 y  75.0000 rotation  0.0000000
				size  2.0000
				linewidth  0.2000
				alignment horizontal left vertical bottom
			[PLACEHOLDER END]
		[TOP END]
		[BOTTOM BEGIN]
			[LINE BEGIN]
				start x  80.0000 y  68.0000
				end x  65.0000 y  68.0000
				width  1.0000
			[LINE END]
			[LINE BEGIN]
				start x  65.0000 y  68.0000
				end x  68.0000 y  71.0000
				width  1.0000
			[LINE END]
			[LINE BEGIN]
				start x  65.0000 y  68.0000
				end x  68.0000 y  65.0000
				width  1.0000
			[LINE END]
			[TEXT BEGIN]
				content "AIRFLOW"
				position x  90.0000 y  63.0000 rotation  0.0000000
				size  3.0000
				linewidth  0.5000
				alignment horizontal left vertical bottom
			[TEXT END]
			[PLACEHOLDER BEGIN]
				meaning MODULE
				position x  68.0000 y  75.0000 rotation  0.0000000
				size  2.0000
				linewidth  0.2000
				alignment horizontal left vertical bottom
			[PLACEHOLDER END]
		[BOTTOM END]
	[SILKSCREEN END]
	[ASSEMBLY_DOCUMENTATION BEGIN]
		[TOP BEGIN]
			[LINE BEGIN]
				start x  89.0000 y  77.0000
				end x  92.0000 y  75.0000
				width  0.3000
			[LINE END]
			[LINE BEGIN]
				start x  92.0000 y  75.0000
				end x  89.0000 y  73.0000
				width  0.3000
			[LINE END]
			[LINE BEGIN]
				start x  89.0000 y  73.0000
				end x  89.0000 y  77.0000
				width  0.3000
			[LINE END]
			[TEXT BEGIN]
				content "SCREW"
				position x  73.0000 y  73.0000 rotation  0.0000000
				size  3.0000
				linewidth  0.5000
				alignment horizontal left vertical bottom
			[TEXT END]
		[TOP END]
		[BOTTOM BEGIN]
			[TEXT BEGIN]
				content "STANDOFF"
				position x  92.0000 y  73.0000 rotation  0.0000000
				size  3.0000
				linewidth  0.5000
				alignment horizontal left vertical bottom
			[TEXT END]
		[BOTTOM END]
	[ASSEMBLY_DOCUMENTATION END]
	[STENCIL BEGIN]
		[TOP BEGIN]
			[LINE BEGIN]
				start x  70.0000 y  6.0000
				end x  70.0000 y  3.0000
				width  2.0000
			[LINE END]
			[LINE BEGIN]
				start x  62.0000 y  6.0000
				end x  62.0000 y  3.0000
				width  2.0000
			[LINE END]
		[TOP END]
		[BOTTOM BEGIN]
			[LINE BEGIN]
				start x  62.0000 y  6.0000
				end x  62.0000 y  3.0000
				width  2.0000
			[LINE END]
			[LINE BEGIN]
				start x  70.0000 y  6.0000
				end x  70.0000 y  3.0000
				width  2.0000
			[LINE END]
		[BOTTOM END]
	[STENCIL END]
	[STOPMASK BEGIN]
		[TOP BEGIN]
			[LINE BEGIN]
				start x  62.0000 y  6.0000
				end x  62.0000 y  3.0000
				width  2.0000
			[LINE END]
			[LINE BEGIN]
				start x  70.0000 y  6.0000
				end x  70.0000 y  3.0000
				width  2.0000
			[LINE END]
			[LINE BEGIN]
				start x  62.0000 y  79.0000
				end x  62.0000 y  68.0000
				width  1.0000
			[LINE END]
			[LINE BEGIN]
				start x  29.0000 y  69.0000
				end x  37.0000 y  69.0000
				width  1.0000
			[LINE END]
			[ZONE BEGIN]
				[CONTOURS BEGIN]
					[LINE BEGIN]
						start x  53.0000 y  74.0000
						end x  60.0000 y  74.0000
					[LINE END]
					[LINE BEGIN]
						start x  60.0000 y  74.0000
						end x  60.0000 y  78.0000
					[LINE END]
					[LINE BEGIN]
						start x  60.0000 y  78.0000
						end x  53.0000 y  78.0000
					[LINE END]
					[LINE BEGIN]
						start x  53.0000 y  78.0000
						end x  53.0000 y  74.0000
					[LINE END]
				[CONTOURS END]
			[ZONE END]
			[TEXT BEGIN]
				content "TOP"
				position x  36.0000 y  71.0000 rotation  40.0000000
				size  3.0000
				linewidth  0.4000
				alignment horizontal left vertical bottom
			[TEXT END]
		[TOP END]
		[BOTTOM BEGIN]
			[LINE BEGIN]
				start x  62.0000 y  6.0000
				end x  62.0000 y  3.0000
				width  2.0000
			[LINE END]
			[LINE BEGIN]
				start x  70.0000 y  6.0000
				end x  70.0000 y  3.0000
				width  2.0000
			[LINE END]
		[BOTTOM END]
	[STOPMASK END]
	[KEEPOUT BEGIN]
		[TOP BEGIN]
			[ZONE BEGIN]
				[CONTOURS BEGIN]
					[LINE BEGIN]
						start x  102.0000 y  82.0000
						end x  14.0000 y  82.0000
					[LINE END]
					[LINE BEGIN]
						start x  14.0000 y  82.0000
						end x  14.0000 y  61.0000
					[LINE END]
					[LINE BEGIN]
						start x  14.0000 y  61.0000
						end x  102.0000 y  61.0000
					[LINE END]
					[LINE BEGIN]
						start x  102.0000 y  61.0000
						end x  102.0000 y  82.0000
					[LINE END]
				[CONTOURS END]
			[ZONE END]
			[CUTOUT_ZONE BEGIN]
				[CONTOURS BEGIN]
					[LINE BEGIN]
						start x  90.0000 y  70.0000
						end x  100.0000 y  70.0000
					[LINE END]
					[LINE BEGIN]
						start x  100.0000 y  70.0000
						end x  100.0000 y  80.0000
					[LINE END]
					[LINE BEGIN]
						start x  100.0000 y  80.0000
						end x  90.0000 y  80.0000
					[LINE END]
					[LINE BEGIN]
						start x  90.0000 y  80.0000
						end x  90.0000 y  70.0000
					[LINE END]
				[CONTOURS END]
			[CUTOUT_ZONE END]
		[TOP END]
		[BOTTOM BEGIN]
		[BOTTOM END]
	[KEEPOUT END]
	[ROUTE_RESTRICT BEGIN]
		[LINE BEGIN]
			start x  100.0000 y  28.0000
			end x  80.0000 y  28.0000
			layers [1]
		[LINE END]
		[LINE BEGIN]
			start x  80.0000 y  28.0000
			end x  80.0000 y  0.0000
			layers [1]
		[LINE END]
		[LINE BEGIN]
			start x  100.0000 y  28.0000
			end x  80.0000 y  28.0000
			layers [4]
		[LINE END]
		[LINE BEGIN]
			start x  80.0000 y  28.0000
			end x  80.0000 y  0.0000
			layers [4]
		[LINE END]
		[LINE BEGIN]
			start x  100.0000 y  28.0000
			end x  80.0000 y  28.0000
			layers [2]
		[LINE END]
		[LINE BEGIN]
			start x  80.0000 y  28.0000
			end x  80.0000 y  0.0000
			layers [2]
		[LINE END]
		[LINE BEGIN]
			start x  100.0000 y  28.0000
			end x  80.0000 y  28.0000
			layers [3]
		[LINE END]
		[LINE BEGIN]
			start x  80.0000 y  28.0000
			end x  80.0000 y  0.0000
			layers [3]
		[LINE END]
		[LINE BEGIN]
			start x  96.0000 y  55.0000
			end x  96.0000 y  52.0000
			layers [1]
		[LINE END]
		[LINE BEGIN]
			start x  96.0000 y  50.0000
			end x  96.0000 y  47.0000
			layers [2]
		[LINE END]
		[LINE BEGIN]
			start x  96.0000 y  45.0000
			end x  96.0000 y  42.0000
			layers [3]
		[LINE END]
		[LINE BEGIN]
			start x  96.0000 y  40.0000
			end x  96.0000 y  37.0000
			layers [4]
		[LINE END]
	[ROUTE_RESTRICT END]
	[VIA_RESTRICT BEGIN]
		[ZONE BEGIN]
			layers [4]
			[CONTOURS BEGIN]
				[LINE BEGIN]
					start x  97.0000 y  40.0000
					end x  97.0000 y  37.0000
				[LINE END]
			[CONTOURS END]
		[ZONE END]
		[ZONE BEGIN]
			layers [4]
			[CONTOURS BEGIN]
				[LINE BEGIN]
					start x  97.0000 y  40.0000
					end x  97.0000 y  37.0000
				[LINE END]
			[CONTOURS END]
		[ZONE END]
		[ZONE BEGIN]
			layers [3]
			[CONTOURS BEGIN]
				[LINE BEGIN]
					start x  97.0000 y  45.0000
					end x  97.0000 y  42.0000
				[LINE END]
			[CONTOURS END]
		[ZONE END]
		[ZONE BEGIN]
			layers [3]
			[CONTOURS BEGIN]
				[LINE BEGIN]
					start x  97.0000 y  45.0000
					end x  97.0000 y  42.0000
				[LINE END]
			[CONTOURS END]
		[ZONE END]
		[ZONE BEGIN]
			layers [2]
			[CONTOURS BEGIN]
				[LINE BEGIN]
					start x  97.0000 y  50.0000
					end x  97.0000 y  47.0000
				[LINE END]
			[CONTOURS END]
		[ZONE END]
		[ZONE BEGIN]
			layers [2]
			[CONTOURS BEGIN]
				[LINE BEGIN]
					start x  97.0000 y  50.0000
					end x  97.0000 y  47.0000
				[LINE END]
			[CONTOURS END]
		[ZONE END]
		[ZONE BEGIN]
			layers [1]
			[CONTOURS BEGIN]
				[LINE BEGIN]
					start x  97.0000 y  55.0000
					end x  97.0000 y  52.0000
				[LINE END]
			[CONTOURS END]
		[ZONE END]
		[ZONE BEGIN]
			layers [1]
			[CONTOURS BEGIN]
				[LINE BEGIN]
					start x  97.0000 y  55.0000
					end x  97.0000 y  52.0000
				[LINE END]
			[CONTOURS END]
		[ZONE END]
	[VIA_RESTRICT END]
	[CONDUCTOR BEGIN]
		[LINE BEGIN]
			start x  66.0000 y  5.0000
			end x  65.0000 y  2.0000
			width  0.1500
			layer 1
		[LINE END]
		[LINE BEGIN]
			start x  65.0000 y  2.0000
			end x  67.0000 y  2.0000
			width  0.1500
			layer 1
		[LINE END]
		[LINE BEGIN]
			start x  67.0000 y  2.0000
			end x  66.0000 y  5.0000
			width  0.1500
			layer 1
		[LINE END]
		[LINE BEGIN]
			start x  65.0000 y  2.0000
			end x  67.0000 y  2.0000
			width  0.1500
			layer 4
		[LINE END]
		[LINE BEGIN]
			start x  67.0000 y  2.0000
			end x  66.0000 y  5.0000
			width  0.1500
			layer 4
		[LINE END]
		[LINE BEGIN]
			start x  66.0000 y  5.0000
			end x  65.0000 y  2.0000
			width  0.1500
			layer 4
		[LINE END]
		[LINE BEGIN]
			start x  64.0000 y  7.0000
			end x  68.0000 y  7.0000
			width  0.1500
			layer 4
		[LINE END]
		[LINE BEGIN]
			start x  64.0000 y  7.0000
			end x  68.0000 y  7.0000
			width  0.1500
			layer 1
		[LINE END]
		[LINE BEGIN]
			start x  70.0000 y  6.0000
			end x  70.0000 y  3.0000
			width  2.0000
			layer 1
		[LINE END]
		[LINE BEGIN]
			start x  62.0000 y  6.0000
			end x  62.0000 y  3.0000
			width  2.0000
			layer 1
		[LINE END]
		[LINE BEGIN]
			start x  62.0000 y  6.0000
			end x  62.0000 y  3.0000
			width  2.0000
			layer 4
		[LINE END]
		[LINE BEGIN]
			start x  70.0000 y  6.0000
			end x  70.0000 y  3.0000
			width  2.0000
			layer 4
		[LINE END]
		[LINE BEGIN]
			start x  88.0000 y  53.0000
			end x  84.0000 y  53.0000
			width  0.3000
			layer 1
		[LINE END]
		[LINE BEGIN]
			start x  88.0000 y  48.0000
			end x  84.0000 y  48.0000
			width  0.3000
			layer 2
		[LINE END]
		[LINE BEGIN]
			start x  88.0000 y  43.0000
			end x  84.0000 y  43.0000
			width  0.3000
			layer 3
		[LINE END]
		[LINE BEGIN]
			start x  88.0000 y  38.0000
			end x  84.0000 y  38.0000
			width  0.3000
			layer 4
		[LINE END]
		[ZONE BEGIN]
			easing_style none
			easing_radius  0.0000
			width  0.3000
			isolation  0.3000
			priority  0
			layer 1
			fill_style solid
			[CONTOURS BEGIN]
				[LINE BEGIN]
					start x  20.0000 y  67.0000
					end x  64.0000 y  67.0000
				[LINE END]
				[LINE BEGIN]
					start x  64.0000 y  67.0000
					end x  64.0000 y  81.0000
				[LINE END]
				[LINE BEGIN]
					start x  64.0000 y  81.0000
					end x  20.0000 y  81.0000
				[LINE END]
				[LINE BEGIN]
					start x  20.0000 y  81.0000
					end x  20.0000 y  67.0000
				[LINE END]
			[CONTOURS END]
		[ZONE END]
		[TEXT BEGIN]
			content "GND"
			position x  63.0000 y  50.0000 rotation  0.0000000
			size  3.0000
			linewidth  0.3000
			alignment horizontal left vertical bottom
			layer 1
		[TEXT END]
		[TEXT BEGIN]
			content "FIXTURE"
			position x  61.0000 y  8.0000 rotation  0.0000000
			size  2.0000
			linewidth  0.3000
			alignment horizontal left vertical bottom
			layer 1
		[TEXT END]
		[TEXT BEGIN]
			content "FIXTURE"
			position x  74.0000 y  8.0000 rotation  45.0000000
			size  2.0000
			linewidth  0.3000
			alignment horizontal left vertical bottom
			layer 4
		[TEXT END]
		[TEXT BEGIN]
			content "AGND"
			position x  23.0000 y  1.0000 rotation  0.0000000
			size  2.5000
			linewidth  0.3000
			alignment horizontal left vertical bottom
			layer 1
		[TEXT END]
		[TEXT BEGIN]
			content "L1"
			position x  90.0000 y  52.0000 rotation  0.0000000
			size  3.0000
			linewidth  0.3000
			alignment horizontal left vertical bottom
			layer 1
		[TEXT END]
		[TEXT BEGIN]
			content "L2"
			position x  90.0000 y  47.0000 rotation  0.0000000
			size  3.0000
			linewidth  0.3000
			alignment horizontal left vertical bottom
			layer 2
		[TEXT END]
		[TEXT BEGIN]
			content "L3"
			position x  90.0000 y  42.0000 rotation  0.0000000
			size  3.0000
			linewidth  0.3000
			alignment horizontal left vertical bottom
			layer 3
		[TEXT END]
		[TEXT BEGIN]
			content "L4"
			position x  95.0000 y  37.0000 rotation  0.0000000
			size  3.0000
			linewidth  0.3000
			alignment horizontal left vertical bottom
			layer 4
		[TEXT END]
		[PLACEHOLDER BEGIN]
			meaning MODULE
			position x  70.0000 y  57.0000 rotation  0.0000000
			size  2.0000
			linewidth  0.2000
			alignment horizontal left vertical bottom
			layer 1
		[PLACEHOLDER END]
		[PLACEHOLDER BEGIN]
			meaning MODULE
			position x  93.0000 y  57.0000 rotation  0.0000000
			size  2.0000
			linewidth  0.2000
			alignment horizontal left vertical bottom
			layer 4
		[PLACEHOLDER END]
	[CONDUCTOR END]
	[PCB_CONTOURS_NON_PLATED BEGIN]
		[OUTLINE BEGIN]
			[LINE BEGIN]
				start x  0.0000 y  0.0000
				end x  100.0000 y  0.0000
			[LINE END]
			[LINE BEGIN]
				start x  100.0000 y  0.0000
				end x  100.0000 y  80.0000
			[LINE END]
			[LINE BEGIN]
				start x  100.0000 y  80.0000
				end x  37.5000 y  80.0000
			[LINE END]
			[LINE BEGIN]
				start x  37.5000 y  80.0000
				end x  0.0000 y  42.5000
			[LINE END]
			[LINE BEGIN]
				start x  0.0000 y  42.5000
				end x  0.0000 y  0.0000
			[LINE END]
		[OUTLINE END]
		[HOLE BEGIN]
			[LINE BEGIN]
				start x  7.5000 y  37.5000
				end x  42.5000 y  72.5000
			[LINE END]
			[LINE BEGIN]
				start x  42.5000 y  72.5000
				end x  60.0000 y  72.5000
			[LINE END]
			[LINE BEGIN]
				start x  60.0000 y  72.5000
				end x  60.0000 y  35.0000
			[LINE END]
			[LINE BEGIN]
				start x  60.0000 y  35.0000
				end x  7.5000 y  35.0000
			[LINE END]
			[LINE BEGIN]
				start x  7.5000 y  35.0000
				end x  7.5000 y  37.5000
			[LINE END]
		[HOLE END]
	[PCB_CONTOURS_NON_PLATED END]
[BOARD END]
----------------------------------------------------------------------------------------------------

-- ====================================================================================================
-- date 2026-12-28T08:06:18
-- module file end

