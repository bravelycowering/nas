using local_packages
using no_runarg_underscore_conversion

#onJoin
	set IDS[1] 3
	set IDS[2] 67
	set IDS[3] 131
	set IDS[4] 195
	set IDS[5] 259
	set IDS[6] 323
	set IDS[7] 387
	set IDS[8] 451
	set IDS[blank] 515
	set IDS[flag] 579
	set IDS[mine] 643
	call #reset
	call #sendInv
	clientactionevent sync register #onClientAction
quit

#reset
	set l_x 0
	#clear.loop.x
		set l_y 0
		#clear.loop.y
			set slot[{l_x},{l_y}] blank
			setadd l_y 1
		if l_y|<|8 jump #clear.loop.y
		setadd l_x 1
	if l_x|<|8 jump #clear.loop.x
quit

#sendInv
	inventory clear
	set l_i 2
	set l_y 0
	#sendInv.loop.y
		set l_x 0
		#sendInv.loop.x
			set l_id {l_y}
			setmul l_id 8
			setadd l_id {l_x}
			setadd l_id {IDS[{slot[{l_x},{l_y}]}]}
			inventory order {l_id} {l_i}
			setadd l_x 1
			setadd l_i 1
		if l_x|<|8 jump #sendInv.loop.x
		setadd l_y 1
		setadd l_i 2
	if l_y|<|8 jump #sendInv.loop.y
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
	// cancel inv close
	set inventory true
	inventory toggle true
	// do logic
	set l_x {clientaction.value}
	setsub l_x 3
	set l_y {l_x}
	setmod l_x 8
	setdiv l_y 8
	setrounddown l_y
	msg {l_x} {l_y}
quit