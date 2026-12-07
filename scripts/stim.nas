using allow_include
using local_packages
using quit_resets_runargs
using no_runarg_underscore_conversion

#ave:version
	msg 3
quit

#onJoin:bravelycowering
	set Push.141.Moveable true
	set Push.142.Moveable true
	set Push.143.Moveable true
	set Push.143.ToppleX 602
	set Push.143.ToppleZ 603
	set Push.602.Moveable true
	set Push.602.ToppleX 143
	set Push.603.Moveable true
	set Push.603.ToppleZ 143
	set Push.605.Moveable true
	set Push.605.ToppleX 606
	set Push.605.ToppleZ 607
	set Push.606.Moveable true
	set Push.606.ToppleX 605
	set Push.607.Moveable true
	set Push.607.ToppleZ 605
quit

#onClick:141
#onClick:142
#onClick:143
#onClick:602
#onClick:603
	setrandlist l_step stepleft|stepright
	cs pos {click.coords} wood {l_step}:volume(2)
jump #Push.click

#onClick:605
#onClick:606
#onClick:607
	setrandlist l_step stepleft|stepright
	cs pos {click.coords} solidmetal {l_step}:volume(2)
jump #Push.click

#onCoordID:758
	tempblock 53 {MBCoords} true
	if tempblock[{MBX},{MBY},{MBZ}]|=|53 quit
	set tempblock[{MBX},{MBY},{MBZ}] 53
	cs pos {MBCoords} snow:skip(0.1):pitch(1.5)
quit

#onClick:656
	placeblock 757 {click.coords}
	cs pos {click.coords} click:choose(3):volume(0.5)
quit

#onClick:757
	placeblock 656 {click.coords}
	cs pos {click.coords} click:choose(3):pitch(1.5):volume(0.5)
quit