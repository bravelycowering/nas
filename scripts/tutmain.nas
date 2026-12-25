include os/bravelycowering+lib

#onJoin
	msg &7Type &a/in start&7 to begin!
	coordchangedevent async register #onCoordChanged
quit

#onCoordChanged
	setadd moves 1
	if moves|<|2 quit
	ifnot countdown set glitchless false
quit

#input
	if runArg1|=|"start" jump #startSpeedrun
quit

#startSpeedrun
	set running true
	set amelia false
	set sign false
	set ameliafull false
	set countdown false
	set moves 0
	set glitchless true
	set runTimeStart {epochMS}
	setadd runTimeStart 5000
	boost 0 0 0 1 1 1
	kill
	boost 0 0 0 1 1 1
	freeze
	cpemsg announce &7Starting in &f5&7 seconds!
	cs me noteblock:choose(5)
	delay 1000
	ifnot running quit
	cpemsg announce &7Starting in &f4&7 seconds!
	cs me noteblock:choose(5)
	delay 1000
	ifnot running quit
	cpemsg announce &7Starting in &f3&7 seconds!
	cs me noteblock:choose(5)
	delay 1000
	ifnot running quit
	cpemsg announce &7Starting in &f2&7 seconds!
	cs me noteblock:choose(5)
	delay 1000
	ifnot running quit
	cpemsg announce &7Starting in &f1&7 seconds!
	cs me noteblock:choose(5)
	delay 1000
	ifnot running quit
	unfreeze
	cpemsg announce &aGO!
	cs me noteblock:choose(14):pitch(2)
	set countdown true
	#loop
		set time {epochMS}
		setsub time {runTimeStart}
		call #Time:settimer|time
		cpemsg smallannounce {time.Timer}
		delay 50
		resetactioncount
		ifnot countdown jump #loop.end
	if running jump #loop
	#loop.end
	cpemsg smallannounce
quit

#amelia
	ifnot countdown set glitchless false
	set l_runningstate {running}
	set amelia true
	tempblock 0 {MBCoords}
	msg &oAmelia: &xHey there, welcome!
	delay msgDelay
	ifnot running|=|l_runningstate jump #amelia.reset
	msg &oAmelia: &xTo get to the rest of the server you'll need to &bfly to the top of the tower &xby using &bhax&x.
	delay msgDelay
	ifnot running|=|l_runningstate jump #amelia.reset
	msg &oAmelia: &bClick the sign &xover there to learn how &bhax &xworks.
	set ameliafull true
	delay msgDelay
	#amelia.reset
	tempblock Interest {MBCoords}
quit

#sign
	ifnot countdown set glitchless false
	set sign true
	msg &xSign: &fYou can use the Z key to toggle flight. While flying, Q or spacebar goes up and E goes down. You can hold left shift to go faster while moving. X toggles noclip which behaves similar to flying.
quit

#ninja
	ifnot countdown set glitchless false
	msg &rNinja: &7say &b/main &7to finish this tutorial.
// quit

#endSpeedrun
	ifnot running quit
	set running false
	set time {epochMS}
	setsub time {runTimeStart}
	set negative false
	if time|<|0 set negative true
	if negative setmul time -1
	call #Time:settimer|time
	if negative set time.Timer -{time.Timer}
	set type 100%
	ifnot amelia set type Any%
	ifnot ameliafull set type Any%
	ifnot sign set type Any%
	if moves|<|1 set glitchless false
	ifnot countdown set glitchless false
	ifnot glitchless set type {type} Glitched
	cpemsg announce &fFinal {type} time: &e{time.Timer}
	msg &fFinal {type} time: &e{time.Timer}
	cs me noteblock:choose(14):pitch(2)
	unfreeze
quit