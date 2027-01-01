using local_packages
using quit_resets_runargs
using no_runarg_underscore_conversion

include os/bravelycowering+lib

#MOVABLE[141]
#MOVABLE[142]
#MOVABLE[143]
#MOVABLE[602]
#MOVABLE[603]
#MOVABLE[605]
#MOVABLE[606]
#MOVABLE[607]

#SWAPPABLE[0]
#SWAPPABLE[8]
#SWAPPABLE[9]
#SWAPPABLE[10]
#SWAPPABLE[11]

#HEAVY[216]
#HEAVY[217]
#HEAVY[218]
#HEAVY[219]
#HEAVY[656]
#HEAVY[759]

#FALLS[141]
#FALLS[142]
#FALLS[143]
#FALLS[602]
#FALLS[603]
#FALLS[605]
#FALLS[606]
#FALLS[607]

#UNSTABLE[141]
#UNSTABLE[194]
#UNSTABLE[461]
#UNSTABLE[602]
#UNSTABLE[603]

#onJoin
	clickevent sync register #onClick
	if coins.|=|"" set coins. 0
	set flowertalkprogress 0
	set flowertalkstate monologue
	// set push constants
	set PUSH[AwayX] -1 0 0
	set PUSH[TowardsX] 1 0 0
	set PUSH[AwayZ] 0 0 -1
	set PUSH[TowardsZ] 0 0 1
	// set pull constants
	set PULL[AwayX] 1 0 0
	set PULL[TowardsX] -1 0 0
	set PULL[AwayZ] 0 0 1
	set PULL[TowardsZ] 0 0 -1
	// set direction faces
	set DIRFACE[0] AwayZ
	set DIRFACE[1] TowardsX
	set DIRFACE[2] TowardsZ
	set DIRFACE[3] AwayX
	// set movement statistics
	set MOVESTAT[141] bench
	set MOVESTAT[142] crate
	set MOVESTAT[143] barrel
	set MOVESTAT[602] barrel
	set MOVESTAT[603] barrel
	set MOVESTAT[605] drum
	set MOVESTAT[606] drum
	set MOVESTAT[607] drum
	// set movable transforms
	set TRANSFORM[143][AwayX] 602
	set TRANSFORM[143][TowardsX] 602
	set TRANSFORM[143][AwayZ] 603
	set TRANSFORM[143][TowardsZ] 603
	set TRANSFORM[602][AwayX] 143
	set TRANSFORM[602][TowardsX] 143
	set TRANSFORM[603][AwayZ] 143
	set TRANSFORM[603][TowardsZ] 143
	set TRANSFORM[605][AwayX] 606
	set TRANSFORM[605][TowardsX] 606
	set TRANSFORM[605][AwayZ] 607
	set TRANSFORM[605][TowardsZ] 607
	set TRANSFORM[606][AwayX] 605
	set TRANSFORM[606][TowardsX] 605
	set TRANSFORM[607][AwayZ] 605
	set TRANSFORM[607][TowardsZ] 605
	// set move sounds
	set MOVESOUNDS[141] wood stepleft:volume(2)|wood stepright:volume(2)
	set MOVESOUNDS[142] wood stepleft:volume(2)|wood stepright:volume(2)
	set MOVESOUNDS[143] wood stepleft:volume(2)|wood stepright:volume(2)
	set MOVESOUNDS[602] wood stepleft:volume(2)|wood stepright:volume(2)
	set MOVESOUNDS[603] wood stepleft:volume(2)|wood stepright:volume(2)
	set MOVESOUNDS[605] solidmetal stepleft:volume(2)|solidmetal stepright:volume(2)
	set MOVESOUNDS[606] solidmetal stepleft:volume(2)|solidmetal stepright:volume(2)
	set MOVESOUNDS[607] solidmetal stepleft:volume(2)|solidmetal stepright:volume(2)
	set MOVESOUNDS.GENERIC t tile stepleft:volume(2)|t tile stepleft:pitch(1.5):volume(2)
	// set statistics
	if statistics.moved.barrel.|=|"" set statistics.moved.barrel. 0
	if statistics.moved.drum.|=|"" set statistics.moved.drum. 0
	if statistics.moved.crate.|=|"" set statistics.moved.crate. 0
	if statistics.moved.bench.|=|"" set statistics.moved.bench. 0
	if statistics.chests.|=|"" set statistics.chests. 0
	if statistics.interact.door.|=|"" set statistics.interact.door. 0
	if statistics.interact.lantern.|=|"" set statistics.interact.lantern. 0
	if statistics.interact.computer.|=|"" set statistics.interact.computer. 0
	if statistics.interact.flowers.|=|"" set statistics.interact.flowers. 0
	// set help texts
	set HELP.ICON &r(&fi&r)&7
	set HELP.GENERIC.MOVE This type of block is movable. Left click to push, right click to pull.
	set HELP.BLOCK[141] {HELP.GENERIC.MOVE}
	set HELP.BLOCK[142] {HELP.GENERIC.MOVE}
	set HELP.BLOCK[143] {HELP.GENERIC.MOVE}
	set HELP.BLOCK[602] {HELP.GENERIC.MOVE}
	set HELP.BLOCK[603] {HELP.GENERIC.MOVE}
	set HELP.BLOCK[605] {HELP.GENERIC.MOVE}
	set HELP.BLOCK[606] {HELP.GENERIC.MOVE}
	set HELP.BLOCK[607] {HELP.GENERIC.MOVE}
	// misc contsts
	set DEFAULTREWARD coins|1
	set FLOWERTALK Hi!|Don't mind us :)|Just some regular talking flowers!|We know historically talking flowers aren't the most trustworthy, but we're just doing our job.|...Are you curious about that?|Well, since you clicked on us, we'll assume you already know how to move crates and barrels.|You may have also figured out that you cant push them if another crate is in front of them.|It's just too heavy!|As it turns out, if you're clever you can use the barrels to trap people inside this house.|The map creator has to come by and unblock the entrances when that happens.|That's where we come in! :)|Our job is to not let any movable objects pass.|If they try, we ask them nicely not to, and usually that works!|:)|...|Golly, we can't imagine talking to some flowers is that exciting.|Especially not here!|We appreciate you taking the time to listen to what we had to say, but...|Don't you have anything better to do?
	setsplit FLOWERTALK |
	// setup item related things
	set Item:itemsCmdTip /in
	set Item:lookCmdTip /in look
	set Item:dropCmdTip /in drop
	call #Item:define|TEST_ITEM\\Looks like some kind of small white dog.
	call #Item:define|IMPORTANT_TEST_ITEM!\\This seems kind of important...
	call #Item:define|PARTY_POPPER\\A reusable confetti launcher. Somehow there's always more confetti...
	call #Item:define|CHEST_LID\\The lid of a chest, ripped right off the hinges.
	call #Item:define|EGG!:Egg
	call #Item:setsaving|true
	set Trinkets {Trinkets}|CHEST_LID:ChestLid:744
	set Trinkets {Trinkets}|PARTY_POPPER:PartyPopper:745
	set Trinkets {Trinkets}|EGG:Egg:743
	call #Item:onItemsUpdate|true
	// setup level permissions
	set l_lvlname |{LevelName}
	set l_playername |@p
	if l_lvlname|has|l_playername set manager true
	else set manager false
	if manager msg &aYou've been detected as the owner of this OS map!
	reach 5
	coordchangedevent sync register #onCoordChanged
quit

#onCoordChanged
	if inshop|=|"" jump #inshop.end
	if inshop|>|epochMS jump #inshop.end
		replysilent clear
		set inshop
	#inshop.end
quit

#Item:onItemsUpdate
	setsplit Trinkets |
	inventory clear
	set l_ii 0
	set l_order 1
	#updateInv.loop
		setsplit Trinkets[{l_ii}] :
		call #Item:sethas|l_has|{Trinkets[{l_ii}][0]}
		if l_has inventory order {Trinkets[{l_ii}][1]} {l_order}
		else inventory order {Trinkets[{l_ii}][2]} {l_order}
		setadd l_ii 1
		setadd l_order 1
	if l_ii|<|Trinkets.Length jump #updateInv.loop
quit

#dialogue
	set l_blockname {runArg1}
	set l_instance {runArg2}
	effect white {MBCoords} 0 0 0
	placeblock 0 127 0 127
	placeblock {l_blockname} 127 0 127
	setblockid l_did 127 0 127
	if l_did|=|0 quit
	set l_idx -1
	#dialogue.findloop
		setadd l_idx 1
		setblockid l_id {l_idx} 0 0
		if l_idx|>=|LevelX error no dialogue found for "{l_blockname}"
		if l_id|=|l_did jump #dialogue.findloop.end
	jump #dialogue.findloop
	#dialogue.findloop.end
	tempblock 0 {MBCoords}
	setadd Dialogue[{l_did}].index[{l_instance}] 1
	setblockmessage l_msg {l_idx} 0 {Dialogue[{l_did}].index[{l_instance}]}
	setblockid l_id {l_idx} 0 {Dialogue[{l_did}].index[{l_instance}]}
	if l_id|=|0 set l_msg
	if l_msg|=|"" setsub Dialogue[{l_did}].index[{l_instance}] 1
	set l_msgindex 0
	#dialogue.loop
		setblockid l_id {l_idx} {l_msgindex} {Dialogue[{l_did}].index[{l_instance}]}
		setblockmessage l_msg {l_idx} {l_msgindex} {Dialogue[{l_did}].index[{l_instance}]}
		if l_id|=|0 set l_msg
		if l_msg|=|"" jump #dialogue.loop.break
		if l_msg|has|"#" call {l_msg}
		if l_msg|has|"#" jump #dialogue.loop.domsg.end
			setrandlist l_msg {l_msg}
			msg {l_msg}
			delay msgDelay
		#dialogue.loop.domsg.end
		setadd l_msgindex 1
	jump #dialogue.loop
	#dialogue.loop.break
	setblockid l_id {MBCoords}
	tempblock {l_id} {MBCoords}
quit

#input
	ifnot manager jump #input._skipadmincmds
		if runArg1|=|"reset" jump #reset
		if runArg1|=|"give" jump #Item:give|{runArg2}
		if runArg1|=|"take" jump #Item:take|{runArg2}
		ifnot runArg1|=|"set" jump #input._endset
			set {runArg2}
			setsplit runArg2 " "
			show {runArg2[0]}
			quit
		#input._endset
		ifnot runArg1|=|"show" jump #input._endshow
			show {runArg2}
			quit
		#input._endshow
		ifnot runArg1|=|"inv" jump #input._endinv
			inventory {runArg2}
			quit
		#input._endinv
		ifnot runArg1|=|"*" jump #input._endshowall
			show every single package
			quit
		#input._endshowall
		ifnot runArg1|=|"test" jump #input._endtest
			if label #Test:runset jump #Test:runset|{runArg2}
		#input._endtest
	#input._skipadmincmds
	ifnot runArg3|=|"" msg &cYou think you're so sneaky, don't you?
	ifnot runArg3|=|"" quit
	if runArg1|=|"" jump #Item:items
	if runArg1|=|"look" jump #Item:look|{runArg2}
	if runArg1|=|"drop" jump #Item:drop|{runArg2}
	msg &cUnknown input subcommand &7"{runArg1}"
quit

#reset
	resetdata packages
	resetdata locals
	if label #onJoin jump #onJoin
quit

#showStats
	if coins.|=|1 set coinword coin
	else set coinword coins
	msg &uYou have &f{coins.}&6 imaginary {coinword}&u.
	msg &uHere's some stats:
	msg &u  - Computers read:&a {statistics.interact.computer.}
	msg &u  - Barrels rolled:&a {statistics.moved.barrel.}
	msg &u  - Crates moved:&a {statistics.moved.crate.}
	msg &u  - Benches misplaced:&a {statistics.moved.bench.}
	msg &u  - Chests opened:&a {statistics.chests.}
	msg &u  - Doors knocked:&a {statistics.interact.door.}
quit

#onClick
	setblockid clickedID {click.coords}
	setblockmessage clickedMSG {click.coords}
	if clickedMSG|has|"/nothing2" jump #onClick.nothing2skip
	ifnot clickedMSG|=|"" quit
	#onClick.nothing2skip
	if click.button|=|"Middle" jump #onMiddleClick
	if label #onClickHeld[{PlayerHeldBlock}] jump #onClickHeld[{PlayerHeldBlock}]
	if label #onClickBlock[{clickedID}] call #onClickBlock[{clickedID}]
jump #on{click.button}Click

// chests
#onClickBlock[216]
#onClickBlock[217]
#onClickBlock[218]
#onClickBlock[219]
	set coords {click.coords}
	ifnot clickedMSG|has|"/nothing2" jump #chest.preCoorded|{DEFAULTREWARD}
	setsplit clickedMsg " "
jump #chest.preCoorded|{clickedMSG[1]}

#setChestReward
	setblockid myID {coords}
	if $reward|=|DEFAULTREWARD placemessageblock {myID} {coords}
	else placemessageblock {myID} {coords} /nothing2 {$reward}
	set $reward
quit

#chest
	set coords {MBCoords}
	#chest.preCoorded
		ifnot $reward|=|"" jump #setChestReward
		// split the coords
		setsplit coords " "
		// dont re-open chest if already opened
		if chest_{coords[0]}_{coords[1]}_{coords[2]} quit
		// open chest
		setadd statistics.chests. 1
		set chest_{coords[0]}_{coords[1]}_{coords[2]} true
		tempblock 624 {coords}
		setrandrange variant 2 13
		cs pos {coords} wood:choose({variant}):volume(2)
	if label #chestReward:{runArg1} jump #chestReward:{runArg1}
	effect puff {coords[0]} {coords[1]} {coords[2]} 0 -1 0
	msg The chest is empty... bummer!
quit

#chestReward:coins
	set l_cooldown chest_cooldown[{coords[0]},{coords[1]},{coords[2]}].
	if epochMS|<|{l_cooldown} jump #chestReward:cooldown|{{l_cooldown}}
	set {l_cooldown} 64800000
	setadd {l_cooldown} {epochMS}
	if runArg2|=|1 msg You just found &f1 &6imaginary coin&7!
	else msg You just found &f{runArg2} &6imaginary coins&7!
	setrandrange variant 2 4
	cs pos {coords} coin:choose({variant})
	setadd coins. {runArg2}
	setadd coords[1] 0.75
	effect coin {coords[0]} {coords[1]} {coords[2]} 0 -1 0
	ifnot runArg2|>|1 quit
	set l_i 1
	#chestReward:coins.loop
		setadd l_i 1
		setrandrange l_x -10 10
		setrandrange l_z -10 10
		effect coin {coords[0]} {coords[1]} {coords[2]} {l_x} -10 {l_z}
	if l_i|<|runArg2 jump #chestReward:coins.loop
quit

#chestReward:cooldown
	set l_timeleft {runArg1}
	setsub l_timeleft {epochMS}
	call #Time:setduration|l_timeleft
	effect puff {coords[0]} {coords[1]} {coords[2]} 0 -1 0
	msg You must wait {l_timeleft.Duration} before "finding" this reward again.
quit

#chestReward:item
	set l_itemid {runArg2}
	cs pos {coords} item bag pickup
	setadd coords[1] 0.75
	call #Item:sethas|l_has|{l_itemid}
	if l_has effect puff {coords[0]} {coords[1]} {coords[2]} 0 -1 0
	else effect exclamation {coords[0]} {coords[1]} {coords[2]} 0 -1 0
	call #Item:give|{l_itemid}
quit

#onClickBlock[762]
	cs pos {click.coords} computercalculatefinish
	setadd statistics.interact.computer. 1
	cmd msgme &fThe computer says:&u jokerdril
	jump #showStats
quit

#onClickBlock[656]
	placeblock 759 {click.coords}
	cs pos {click.coords} click:choose(3):volume(0.5)
	setadd statistics.interact.lantern. 1
quit

#onClickBlock[759]
	placeblock 656 {click.coords}
	cs pos {click.coords} click:choose(3):pitch(1.5):volume(0.5)
	setadd statistics.interact.lantern. 1
quit

#onClickBlock[755]
#onClickBlock[756]
#onClickBlock[757]
#onClickBlock[758]
	setsub clickedID 4
	placeblock {clickedID} {click.coords}
	cs pos {click.coords} click:choose(3):volume(0.5)
quit

#onClickBlock[751]
#onClickBlock[752]
#onClickBlock[753]
#onClickBlock[754]
	setadd clickedID 4
	placeblock {clickedID} {click.coords}
	cs pos {click.coords} click:choose(3):pitch(1.5):volume(0.5)
quit

#onClickBlock[55]
#onClickBlock[760]
#onClickBlock[761]
	setrandrange l_chance 1 100
	if l_chance|=|1 localcs pos {click.coords} knocking again:choose(1)
	else localcs pos {click.coords} knocking
	setadd statistics.interact.door. 1
quit

#onClickBlock[749]
	setrandlist l_sound locked:choose(4)|locked:choose(6)
	localcs pos {click.coords} {l_sound}
	setadd statistics.interact.door. 1
quit

#onClickBlock[96]
	if click.coords|=|PlayerCoords jump #flowersteppedon
	if flowertalkstate|=|"monologue" jump #flowermonologue
	if flowertalkstate|=|"steppedon" jump #flowerwassteppedon
	msg &fThe flowers say: &kWe aren't quite sure what happened, but we're not supposed to be saying this. Maybe this is some kind of error handling message..?
	set flowertalkstate monologue
quit

#flowermonologue
	if flowertalkprogress|=|12 setadd statistics.interact.flowers. 1
	msg &fThe flowers say: &k{FLOWERTALK[{flowertalkprogress}]}
	setadd flowertalkprogress 1
	if flowertalkprogress|>=|FLOWERTALK.Length setsub flowertalkprogress 1
quit

#flowersteppedon
	set flowertalkstate steppedon
	setrandrange variant 1 3
	if variant|=|1 msg &fThe flowers say: &kWe'd appreciate it if you didn't step on us while we talk.
	if variant|=|2 msg &fThe flowers say: &kIt's kinda hard to see you when you're standing on us like this.
	if variant|=|3 msg &fThe flowers say: &kCould you step off of us please?
quit

#flowerwassteppedon
	set flowertalkstate monologue
	msg &fThe flowers say: &kThanks! :)
quit

#onLeftClick
	jump #onMoveClick|PUSH
quit

#onRightClick
	jump #onMoveClick|PULL
quit

#onMoveClick
	set face {click.face}
	ifnot face|=|"AwayY" jump #ifnot_face_is_AwayY__end
		set dir {PlayerYaw}
		setdiv dir 90
		setround dir
		setmod dir 4
		set face {DIRFACE[{dir}]}
	#ifnot_face_is_AwayY__end
	set moveby {{runArg1}[{face}]}
	setblockid myID {click.coords}
	set potentialTransform {TRANSFORM[{myID}][{face}]}
	ifnot MOVESOUNDS[{myID}] set MOVESOUNDS[{myID}] {MOVESOUNDS.GENERIC}
	setrandlist l_sound {MOVESOUNDS[{myID}]}
	cs pos {click.coords} {l_sound}
	ifnot potentialTransform|=|"" set myID {potentialTransform}
	ifnot moveby|=|"" jump #tryMoveBy|{myID}|{click.coords}|{moveby}
quit

#onMiddleClick
	if HELP.BLOCK[{clickedID}]|=|"" msg No help/tip is available for this block.
	else msg {HELP.ICON} {HELP.BLOCK[{clickedID}]}
quit

#tryMoveBy
	set moveto {runArg2}
	set moveby {runArg3}
	setsplit moveto " "
	setsplit moveby " "
	setadd moveto[0] {moveby[0]}
	setadd moveto[1] {moveby[1]}
	setadd moveto[2] {moveby[2]}
jump #tryMove|{runArg1}|{runArg2}|{moveto[0]} {moveto[1]} {moveto[2]}

#tryMove
	set myID {runArg1}
	set coords {runArg2}
	setsplit coords " "
	setadd coords[1] 1
	setblockid above {coords[0]} {coords[1]} {coords[2]}
	if label #HEAVY[{above}] quit
	if label #FALLS[{above}] quit
	setblockid movetoID {runArg3}
	ifnot label #SWAPPABLE[{movetoID}] quit
	set floorcoords {runArg3}
	setsplit floorcoords " "
	setsub floorcoords[1] 1
	setblockid floorID {floorcoords[0]} {floorcoords[1]} {floorcoords[2]}
	if label #SWAPPABLE[{floorID}] quit
	if label #UNSTABLE[{floorID}] quit
	// ifnot label #MOVABLE[{clickedID}] quit
	placeblock {movetoID} {runArg2}
	placeblock {myID} {runArg3}
	ifnot MOVESTAT[{myID}]|=|"" setadd statistics.moved.{MOVESTAT[{myID}]}. 1
quit

#checkifitem

quit

#onClickHeld[747]
	call #Item:sethas|l_has|PARTY_POPPER
	ifnot l_has quit
	setrandrange l_duration 30 50
	localcs me bigpartyblower:cut(.3)bigpartyblower:skip(1.{l_duration})
	call #partypopper.particle|red
	call #partypopper.particle|orange
	call #partypopper.particle|green
	call #partypopper.particle|blue
	call #partypopper.particle|purple
	call #partypopper.particle|white
quit

#onClickHeld[746]
	call #Item:sethas|l_has|EGG
	ifnot l_has quit
	localcs me computercalculatefinish:choose(6):skip(.2):cut(.2)
quit

#partypopper.particle
	setdirvector l_dx l_dy l_dz {PlayerYaw} {PlayerPitch}
	setrandrangedecimal l_r -0.5 0.5
	setadd l_dx l_r
	if l_dx|has|"E" set l_dx 0
	setrandrangedecimal l_r -0.5 0.5
	setadd l_dy l_r
	if l_dy|has|"E" set l_dy 0
	setrandrangedecimal l_r -0.5 0.5
	setadd l_dz l_r
	if l_dz|has|"E" set l_dz 0
	setsplit PlayerCoordsDecimal " "
	setadd PlayerCoordsDecimal[1] 1
	setrandrangedecimal l_r -0.1 0.1
	setadd PlayerCoordsDecimal[0] l_r
	setadd PlayerCoordsDecimal[0] l_dx
	setrandrangedecimal l_r -0.1 0.1
	setadd PlayerCoordsDecimal[1] l_r
	setadd PlayerCoordsDecimal[1] l_dy
	setrandrangedecimal l_r -0.1 0.1
	setadd PlayerCoordsDecimal[2] l_r
	setadd PlayerCoordsDecimal[2] l_dz
	setmul l_dx -1
	setmul l_dy -1
	setmul l_dz -1
	effect {runArg1}precise {PlayerCoordsDecimal[0]} {PlayerCoordsDecimal[1]} {PlayerCoordsDecimal[2]} {l_dx} {l_dy} {l_dz} true
quit

#shop
	set inshop {epochMS}
	setadd inshop 1000
	replysilent clear
	set l_item1 {runArg1}
	set l_item2 {runArg2}
	set l_item3 {runArg3}
	msg |---------------------SHOP---------------------|
	if coins.|=|1 set coinword coin
	else set coinword coins
	msg &7You have &f{coins.}&6 imaginary {coinword}&7.
	if l_item1|=|"" jump #shop.enditems
		setsplit l_item1 :
		call #Item:setitemid|l_id|{l_item1[0]}
		set l_cost {l_item1[1]}
		call #shop.additem|1
	if l_item2|=|"" jump #shop.enditems
		setsplit l_item2 :
		call #Item:setitemid|l_id|{l_item2[0]}
		set l_cost {l_item2[1]}
		call #shop.additem|2
	if l_item3|=|"" jump #shop.enditems
		setsplit l_item3 :
		call #Item:setitemid|l_id|{l_item3[0]}
		set l_cost {l_item3[1]}
		call #shop.additem|3
	#shop.enditems
	msg |----------------------------------------------|
	// msg &e(Say a number to purchase an item.)
	#shop.busyloop
		delay 100
		if actionCount|>|50000 resetactioncount
	ifnot inshop|=|"" jump #shop.busyloop
quit

#shop.additem
	set l_num {runArg1}
	call #Item:sethas|l_has|{l_id}
	set l_text {Item:definitions[{l_id}].cname}&7 •
	if l_has set l_text {l_text} &aAlready Bought
	else set l_text {l_text} &f{l_cost}&6c
	if l_has msg &a[┬] {l_text}
	else msg &7[{l_num}] {l_text}
	ifnot l_has replysilent 1|{l_text}|#buyitem|{l_id}|{l_cost}
quit

#buyitem
	set inshop
	if coins.|<|runArg2 jump #cantbuy|{runArg1}|{runArg2}
	cs me buy:choose(2)
	cs me coin:choose(4):pitch(0.78)
	cs me item bag pickup
	setsub coins. {runArg2}
	call #Item:give|{runArg1}
quit

#cantbuy
	msg &cYou do not have enough imaginary coins to buy that!
quit

#pryoffboard
	cs me wood strain:choose(4)wood box break:choose(2)
	delay 1250
	effect steam {MBCoords} 0 0 0
	tempblock air 0 0 0
quit

#mbcs
	cs pos {MBCoords} {runArg1}
quit