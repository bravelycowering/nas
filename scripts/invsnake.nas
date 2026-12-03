using local_packages
using no_runarg_underscore_conversion

#onJoin
	gui crosshair false
	gui hand false
	gui hotbar false
	gui barSize 1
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
	set IDS.MIN 3
	set IDS.MAX 706
	call #reset
	clientactionevent sync register #onClientAction
	inventory toggle true
quit

#generate
	set l_x {runArg1}
	set l_y {runArg2}
	set safe[{l_x},{l_y}] true
	setsub l_x 1
	set safe[{l_x},{l_y}] true
	setsub l_y 1
	set safe[{l_x},{l_y}] true
	setadd l_x 1
	set safe[{l_x},{l_y}] true
	setadd l_x 1
	set safe[{l_x},{l_y}] true
	setadd l_y 1
	set safe[{l_x},{l_y}] true
	setadd l_y 1
	set safe[{l_x},{l_y}] true
	setsub l_x 1
	set safe[{l_x},{l_y}] true
	setsub l_x 1
	set safe[{l_x},{l_y}] true
	set l_i 0
	#generate.loop
		setrandrange l_x 0 7
		setrandrange l_y 0 7
		if mines[{l_x},{l_y}] jump #generate.loop
		if safe[{l_x},{l_y}] jump #generate.loop
		setadd l_i 1
		set mines[{l_x},{l_y}] true
		set minelist[{minelist.Length}] {l_x},{l_y}
		setadd minelist.Length 1
		setsub tilesleft 1
	if l_i|<|10 jump #generate.loop
	set generated true
quit

#reset
	resetdata packages mines[*]
	resetdata packages safe[*]
	resetdata packages revealqueue*
	resetdata packages minelist*
	resetdata packages revealed[*]
	set revealqueue.Length 0
	set minelist.Length 0
	set generated
	set tilesleft 64
	set l_x 0
	#clear.loop.x
		set l_y 0
		#clear.loop.y
			set slot[{l_x},{l_y}] blank
			setadd l_y 1
		if l_y|<|8 jump #clear.loop.y
		setadd l_x 1
	if l_x|<|8 jump #clear.loop.x
jump #sendInv

#sendInv
	inventory clear
	inventory order 760 1
	inventory order 761 11
	inventory order 762 21
	inventory order 763 31
	inventory order 764 41
	inventory order 765 51
	inventory order 766 61
	inventory order 767 71
	set l_i 2
	set l_y 0
	#sendInv.loop.y
		set l_x 0
		#sendInv.loop.x
			set l_id {l_y}
			setmul l_id 8
			setadd l_id {l_x}
			setadd l_id {IDS[{slot[{l_x},{l_y}]}]}
			ifnot IDS[{slot[{l_x},{l_y}]}]|=|"" inventory order {l_id} {l_i}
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
	// reopen inv
	inventory toggle true
	// do logic
	if clientaction.value|<|IDS.MIN jump #skipFieldClick
	if clientaction.value|>|IDS.MAX jump #skipFieldClick
		set l_click.x {clientaction.value}
		setsub l_click.x 3
		setmod l_click.x 64
		set l_click.y {l_click.x}
		setmod l_click.x 8
		setdiv l_click.y 8
		setrounddown l_click.y
		call #onFieldClick
		inventory toggle true
	#skipFieldClick
quit

#reveal
	set revealqueue[{revealqueue.Length}] {runArg1},{runArg2}
	setadd revealqueue.Length 1
	#reveal.loop
		setsub revealqueue.Length 1
		setsplit revealqueue[{revealqueue.Length}] ,
		set l_x {revealqueue[{revealqueue.Length}][0]}
		set l_y {revealqueue[{revealqueue.Length}][1]}
		if mines[{l_x},{l_y}] jump #ouch
		set l_mines 0
		setsub l_x 1
		if mines[{l_x},{l_y}] setadd l_mines 1
		setsub l_y 1
		if mines[{l_x},{l_y}] setadd l_mines 1
		setadd l_x 1
		if mines[{l_x},{l_y}] setadd l_mines 1
		setadd l_x 1
		if mines[{l_x},{l_y}] setadd l_mines 1
		setadd l_y 1
		if mines[{l_x},{l_y}] setadd l_mines 1
		setadd l_y 1
		if mines[{l_x},{l_y}] setadd l_mines 1
		setsub l_x 1
		if mines[{l_x},{l_y}] setadd l_mines 1
		setsub l_x 1
		if mines[{l_x},{l_y}] setadd l_mines 1
		set slot[{revealqueue[{revealqueue.Length}]}] {l_mines}
		setsub tilesleft 1
		if tilesleft|=|0 jump #winner
		ifnot l_mines|=|0 jump #reveal.loop.end
		// queue reveals
		setsub l_y 1
		if slot[{l_x},{l_y}]|=|"blank" set revealqueue[{revealqueue.Length}] {l_x},{l_y}
		if slot[{l_x},{l_y}]|=|"blank" setadd revealqueue.Length 1
		if slot[{l_x},{l_y}]|=|"blank" set slot[{l_x},{l_y}] queued
		setsub l_y 1
		if slot[{l_x},{l_y}]|=|"blank" set revealqueue[{revealqueue.Length}] {l_x},{l_y}
		if slot[{l_x},{l_y}]|=|"blank" setadd revealqueue.Length 1
		if slot[{l_x},{l_y}]|=|"blank" set slot[{l_x},{l_y}] queued
		setadd l_x 1
		if slot[{l_x},{l_y}]|=|"blank" set revealqueue[{revealqueue.Length}] {l_x},{l_y}
		if slot[{l_x},{l_y}]|=|"blank" setadd revealqueue.Length 1
		if slot[{l_x},{l_y}]|=|"blank" set slot[{l_x},{l_y}] queued
		setadd l_x 1
		if slot[{l_x},{l_y}]|=|"blank" set revealqueue[{revealqueue.Length}] {l_x},{l_y}
		if slot[{l_x},{l_y}]|=|"blank" setadd revealqueue.Length 1
		if slot[{l_x},{l_y}]|=|"blank" set slot[{l_x},{l_y}] queued
		setadd l_y 1
		if slot[{l_x},{l_y}]|=|"blank" set revealqueue[{revealqueue.Length}] {l_x},{l_y}
		if slot[{l_x},{l_y}]|=|"blank" setadd revealqueue.Length 1
		if slot[{l_x},{l_y}]|=|"blank" set slot[{l_x},{l_y}] queued
		setadd l_y 1
		if slot[{l_x},{l_y}]|=|"blank" set revealqueue[{revealqueue.Length}] {l_x},{l_y}
		if slot[{l_x},{l_y}]|=|"blank" setadd revealqueue.Length 1
		if slot[{l_x},{l_y}]|=|"blank" set slot[{l_x},{l_y}] queued
		setsub l_x 1
		if slot[{l_x},{l_y}]|=|"blank" set revealqueue[{revealqueue.Length}] {l_x},{l_y}
		if slot[{l_x},{l_y}]|=|"blank" setadd revealqueue.Length 1
		if slot[{l_x},{l_y}]|=|"blank" set slot[{l_x},{l_y}] queued
		setsub l_x 1
		if slot[{l_x},{l_y}]|=|"blank" set revealqueue[{revealqueue.Length}] {l_x},{l_y}
		if slot[{l_x},{l_y}]|=|"blank" setadd revealqueue.Length 1
		if slot[{l_x},{l_y}]|=|"blank" set slot[{l_x},{l_y}] queued
	#reveal.loop.end
	if revealqueue.Length|>|0 jump #reveal.loop
quit

#ouch
	#ouch.loop
		setsub minelist.Length 1
		set slot[{minelist[{minelist.Length}]}] mine
	if minelist.Length|>|0 jump #ouch.loop
	call #sendInv
	inventory toggle true
	cs me explosion:choose(8)
	msg &myou lose
terminate

#winner
	msg &aYOU WIN!!!
	cs me collect giant pizza
	call #sendInv
	inventory toggle true
terminate

#onFieldClick
	ifnot generated call #generate|{l_click.x}|{l_click.y}
	if minelist.Length|=|0 jump #reset
	if tilesleft|=|0 jump #reset
	if slot[{l_click.x},{l_click.y}]|=|"blank" call #reveal|{l_click.x}|{l_click.y}
	cs me click:choose(3)
jump #sendInv