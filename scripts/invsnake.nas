using local_packages
using no_runarg_underscore_conversion

#onJoin
	inventory clear
	inventory order P 4
	inventory order L 5
	inventory order A 6
	inventory order Y 7
	inventory toggle true
	set menu true
	clientactionevent sync register #onClientAction
quit

#clear
	inventory clear
	inventory order 760 10
	inventory order 761 20
	inventory order 762 30
	inventory order 763 40
	inventory order 764 50
	inventory order 765 60
	inventory order 766 70
	inventory order 767 80
	inventory toggle true
quit

#setSlot
	set slot[{runArg1},{runArg2}] {runArg3}
	set l_pos {runArg2}
	setmul l_pos 10
	setadd l_pos {runArg1}
	set l_id {runArg3}
	ifnot l_id|=|32 jump #skipSnakePart
		set l_id 680
		setadd l_id {l_pos}
	#skipSnakePart
	setadd l_pos 1
	inventory order {l_id} {l_pos}
	if inventory inventory toggle true
quit

#onClientAction
	// msg ACTION TYPE: {clientaction.type}
	if label #on{clientaction.type} jump #on{clientaction.type}
quit

#onInventoryToggled
	set inventory {clientaction.value}
	if clientaction.value menumsg smallannounce
	else menumsg smallannounce Open inventory to start
quit

#onInventorySelected
	set inventory true
	inventory toggle true
quit