using local_packages
using no_runarg_underscore_conversion

// lib test

#Hotbar:onJoin
	set  whatever we want
	// calibrate and clear hotbar
	gui hotbar false
	gui hand false
	if PlayerHeldBlock|>|8 jump #Hotbar:onJoin._skipInitialCali
		cmd holdsilent 9 true
		#Hotbar:onJoin._initialCaliLoop
			delay 10
		ifnot PlayerHeldBlock|=|9 jump #Hotbar:onJoin._initialCaliLoop
	#Hotbar:onJoin._skipInitialCali
	sethotbar 0 0
	sethotbar 1 1
	sethotbar 2 2
	sethotbar 3 3
	sethotbar 4 4
	sethotbar 5 5
	sethotbar 6 6
	sethotbar 7 7
	sethotbar 8 8
	#Hotbar:onJoin._calibrateLoop
		delay 10
	if PlayerHeldBlock|=|9 jump #Hotbar:onJoin._calibrateLoop
	set Hotbar.Slot {PlayerHeldBlock}
	set Hotbar.Number Unknown
	set Hotbar[0] 0
	set Hotbar[1] 0
	set Hotbar[2] 0
	set Hotbar[3] 0
	set Hotbar[4] 0
	set Hotbar[5] 0
	set Hotbar[6] 0
	set Hotbar[7] 0
	set Hotbar[8] 0
	call #Hotbar:sync
	cmd holdsilent {Hotbar[{Hotbar.Slot}]} false
	gui hotbar true
	gui hand true
quit

#Hotbar:onClientAction
	// msg ACTION TYPE: {clientaction.type}
	if label #Hotbar:on{clientaction.type} jump #Hotbar:on{clientaction.type}
quit

#Hotbar:onHotbarIndexChanged
	msg wheee {clientaction.value}
	set l_hotbarIndex {clientaction.value}
	setsplit l_hotbarIndex " "
	if Hotbar.Number|=|l_hotbarIndex[0] call #Hotbar:sync
	if Hotbar.Slot|=|l_hotbarIndex[1] quit
	set Hotbar.Slot {l_hotbarIndex[1]}
	set Hotbar[{Hotbar.Slot}] {PlayerHeldBlock}
quit

#Hotbar:onInventorySelected
	msg clicked on: {clientaction.value}
	msg holding: {PlayerHeldBlock}
	msg hotbar[{Hotbar.Slot}]: {Hotbar[{Hotbar.Slot}]}
	msg &cTODO: figure out what client does when you select a thingy
quit

#Hotbar:sync
	sethotbar {Hotbar[0]} 0
	sethotbar {Hotbar[1]} 1
	sethotbar {Hotbar[2]} 2
	sethotbar {Hotbar[3]} 3
	sethotbar {Hotbar[4]} 4
	sethotbar {Hotbar[5]} 5
	sethotbar {Hotbar[6]} 6
	sethotbar {Hotbar[7]} 7
	sethotbar {Hotbar[8]} 8
quit

// script

#onJoin
	call #Hotbar:onJoin
	msg onjoin complete
	clientactionevent sync register #Hotbar:onClientAction
	msg client event registered
quit