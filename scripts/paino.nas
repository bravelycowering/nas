using local_packages
using quit_resets_runargs
using no_runarg_underscore_conversion

#onJoin
	clickevent sync register #onClick
	coordchangedevent sync register #onCoordChanged
	set NOTES 440|466.164|493.883|523.251|554.365|587.330|622.254|659.255|698.456|739.989|783.991|830.609
	setsplit NOTES |
	set PITCH 311.127
	set SOUND noteblock:choose(14)
	msg &SType &a/in sound <sound>&S to set the sound the piano should play.
quit

#onClick
	setblockid id {click.coords}
	set coords {click.coords}
	setsplit coords " "
	if label #onClick[{id}] call #onClick[{id}]
quit

#input
	ifnot runArg1|=|"sound" jump #endChangeSound
		setlength runArg2
		if runArg2.Length|>|32 jump #tooLong
		if runArg2|=|"" set SOUND noteblock:choose(14)
		else set SOUND {runArg2}
		msg &SSound set to &b{SOUND}
		msg &SType &a/in sound&S to reset it.
		cs me {SOUND}
		quit
	#endChangeSound
	msg &a/in sound <sound>
	msg &H Sets the piano sound
quit

#tooLong
	msg &cChatsound "{runArg2}" is {runArg2.Length} characters but must be 32 at most.
quit

#onCoordChanged
	setblockid id {MBCoords}
	set coords {MBCoords}
	setsplit coords " "
	if label #onClick[{id}] jump #onClick[{id}]
	setsplit MBCoords " "
	setsub MBCoords[1] 1
	set coords {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}
	setsplit coords " "
	setblockid id {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}
	if id|=|61 jump #onClick[61]
quit


#onClick[546]
#onClick[547]
	setsub coords[1] 2
#onClick[61]
	setsub coords[1] 1
	setblockid note {coords[0]} {coords[1]} {coords[2]}
jump #play|{note}

#play
	set l_note {runArg1}
	set l_octave {l_note}
	setdiv l_octave 12
	setsub l_octave 4
	setrounddown l_octave
	setmod l_note 12
	set l_pitch {NOTES[{l_note}]}
	set l_mul 2
	setpow l_mul {l_octave}
	setmul l_pitch {l_mul}
	setdiv l_pitch {PITCH}
	setmul l_pitch 100000
	setrounddown l_pitch
	setdiv l_pitch 100000
	localcs pos {coords} {SOUND}:pitch({l_pitch})
quit

#place
	// piano base
	setsplit MBCoords " "
	cmd z 61
	cmd m {MBCoords}
	setadd MBCoords[0] 6
	setsub MBCoords[2] 2
	cmd m {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}
	// c# and d#
	setsplit MBCoords " "
	cmd z 546
	setadd MBCoords[0] 1
	setadd MBCoords[1] 1
	setsub MBCoords[2] 1
	cmd m {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}
	setadd MBCoords[0] 1
	setsub MBCoords[2] 1
	cmd m {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}
	// other black notes
	setsplit MBCoords " "
	cmd z 547
	setadd MBCoords[0] 3
	setadd MBCoords[1] 1
	setsub MBCoords[2] 1
	cmd m {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}
	setadd MBCoords[0] 2
	setsub MBCoords[2] 1
	cmd m {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}
	// white ids
	setsplit MBCoords " "
	setsub MBCoords[1] 1
	set l_note {runArg1}
	setmul l_note 12

	placeblock {l_note} {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}

	setadd MBCoords[0] 1
	setadd l_note 2
	placeblock {l_note} {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}

	setadd MBCoords[0] 1
	setadd l_note 2
	placeblock {l_note} {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}

	setadd MBCoords[0] 1
	setadd l_note 1
	placeblock {l_note} {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}

	setadd MBCoords[0] 1
	setadd l_note 2
	placeblock {l_note} {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}

	setadd MBCoords[0] 1
	setadd l_note 2
	placeblock {l_note} {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}

	setadd MBCoords[0] 1
	setadd l_note 2
	placeblock {l_note} {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}

	// black ids
	setsplit MBCoords " "
	setsub MBCoords[1] 2
	set l_note {runArg1}
	setmul l_note 12

	setadd MBCoords[0] 1
	setadd l_note 1
	placeblock {l_note} {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}

	setadd MBCoords[0] 1
	setadd l_note 2
	placeblock {l_note} {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}

	setadd MBCoords[0] 1
	setadd l_note 3
	placeblock {l_note} {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}

	setadd MBCoords[0] 1
	setadd l_note 2
	placeblock {l_note} {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}

	setadd MBCoords[0] 1
	setadd l_note 2
	placeblock {l_note} {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}

	// copy data
	setsplit MBCoords " "
	setsub MBCoords[1] 1
	cmd c air
	cmd m {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}
	setsub MBCoords[1] 1
	setadd MBCoords[0] 6
	cmd m {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}
	// paste twice
	setsplit MBCoords " "
	setsub MBCoords[1] 1
	setsub MBCoords[2] 1
	cmd v
	cmd m {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}
	setsub MBCoords[2] 1
	cmd v
	cmd m {MBCoords[0]} {MBCoords[1]} {MBCoords[2]}
quit