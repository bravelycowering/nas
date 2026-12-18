#onJoin
jump #defineNotes

#input
	if label #input[{runArg1}] jump #input[{runArg1}]|{runArg2}
	msg &cUnknown subcommand '{runArg1}'
quit

#input[play]
	set SONG {runArg1}
jump #play|SONG

// call #queue|{delay}|{sound}
#queue
	resetdata packages l_delay*
	set l_delay {runArg1}
	setadd l_delay 0
	setsplit l_delay .
	if l_delay.Length|=|1 jump #queue.send
	setsplit l_delay[1]
	if l_delay[0]|=|"0" set l_delay .{l_delay[1][0]}{l_delay[1][1]}{l_delay[1][2]}
	else set l_delay {l_delay[0]}.{l_delay[1][0]}{l_delay[1][1]}{l_delay[1][2]}
	#queue.send
	if debug msg x:cut(.01):loop():cut({l_delay}){runArg2}
	set l_queue {l_queue}|x:cut(.01):loop():cut({l_delay}){runArg2}
quit

#play
	set l_queue
	set snd noteblock:choose(14)
	set bpm 120
	set pos 0
	set l_songpkg {runArg1}
	setsplit {l_songpkg} ,
	set l_n 0
	#play.loop
		set l_part {{l_songpkg}[{l_n}]}
		ifnot l_part|has|"=" jump #play.nothasequal
			setsplit l_part =
			set {l_part[0]} {l_part[1]}
			jump #play.loopcontinue
		#play.nothasequal
		ifnot l_part|has|"/" jump #play.nothasslash
			set l_part[1] 1
			setsplit l_part /
			set l_dur 240
			setdiv l_dur {bpm}
			setmul l_dur {l_part[0]}
			setdiv l_dur {l_part[1]}
			setadd pos {l_dur}
			jump #play.loopcontinue
		#play.nothasslash
		if NOTES[{l_part}]|=|"" jump #play.loopcontinue
			call #queue|{pos}|{snd}:pitch({NOTES[{l_part}]})
		#play.loopcontinue
		setadd l_n 1
	if l_n|<|{l_songpkg}.Length jump #play.loop
	set l_i 0
	setsplit l_queue |
	#play.loopqueue
		localcs all {l_queue[{l_i}]}
		setadd l_i 1
	if l_i|<|l_queue.Length jump #play.loopqueue
quit

// basepitch = 369.994
// lines = []
// notes = "C;C#,Db;D;D#,Eb;E;F;F#,Gb;G;G#,Ab;A;A#,Bb;B".split(";").map(e=>e.split(","))
// pitches = [261.626, 277.183, 293.665, 311.127, 329.628, 349.288, 369.994, 391.995, 415.305, 440, 466.164, 493.883]
// for (let o = 0; o < 8; o++) {
// 	let mappedpitches = pitches.map(e=>e * 2**(o-4))
// 	for (let i = 0; i < 12; i++) {
// 		let hz = mappedpitches[i]
// 		let p = hz / basepitch
// 		if (p < 1) p = p.toFixed(4).substring(1)
// 		else p = p.toFixed(3)
// 		lines.push(`set NOTES[${i + o * 12}] ${p}`)
// 		notes[i].forEach(e=>lines.push(`set NOTES[${e+o}] ${p}`))
// 	}
// }
// lines.join("\n")

#defineNotes
set NOTES[0] .0442
set NOTES[C0] .0442
set NOTES[1] .0468
set NOTES[C#0] .0468
set NOTES[Db0] .0468
set NOTES[2] .0496
set NOTES[D0] .0496
set NOTES[3] .0526
set NOTES[D#0] .0526
set NOTES[Eb0] .0526
set NOTES[4] .0557
set NOTES[E0] .0557
set NOTES[5] .0590
set NOTES[F0] .0590
set NOTES[6] .0625
set NOTES[F#0] .0625
set NOTES[Gb0] .0625
set NOTES[7] .0662
set NOTES[G0] .0662
set NOTES[8] .0702
set NOTES[G#0] .0702
set NOTES[Ab0] .0702
set NOTES[9] .0743
set NOTES[A0] .0743
set NOTES[10] .0787
set NOTES[A#0] .0787
set NOTES[Bb0] .0787
set NOTES[11] .0834
set NOTES[B0] .0834
set NOTES[12] .0884
set NOTES[C1] .0884
set NOTES[13] .0936
set NOTES[C#1] .0936
set NOTES[Db1] .0936
set NOTES[14] .0992
set NOTES[D1] .0992
set NOTES[15] .1051
set NOTES[D#1] .1051
set NOTES[Eb1] .1051
set NOTES[16] .1114
set NOTES[E1] .1114
set NOTES[17] .1180
set NOTES[F1] .1180
set NOTES[18] .1250
set NOTES[F#1] .1250
set NOTES[Gb1] .1250
set NOTES[19] .1324
set NOTES[G1] .1324
set NOTES[20] .1403
set NOTES[G#1] .1403
set NOTES[Ab1] .1403
set NOTES[21] .1487
set NOTES[A1] .1487
set NOTES[22] .1575
set NOTES[A#1] .1575
set NOTES[Bb1] .1575
set NOTES[23] .1669
set NOTES[B1] .1669
set NOTES[24] .1768
set NOTES[C2] .1768
set NOTES[25] .1873
set NOTES[C#2] .1873
set NOTES[Db2] .1873
set NOTES[26] .1984
set NOTES[D2] .1984
set NOTES[27] .2102
set NOTES[D#2] .2102
set NOTES[Eb2] .2102
set NOTES[28] .2227
set NOTES[E2] .2227
set NOTES[29] .2360
set NOTES[F2] .2360
set NOTES[30] .2500
set NOTES[F#2] .2500
set NOTES[Gb2] .2500
set NOTES[31] .2649
set NOTES[G2] .2649
set NOTES[32] .2806
set NOTES[G#2] .2806
set NOTES[Ab2] .2806
set NOTES[33] .2973
set NOTES[A2] .2973
set NOTES[34] .3150
set NOTES[A#2] .3150
set NOTES[Bb2] .3150
set NOTES[35] .3337
set NOTES[B2] .3337
set NOTES[36] .3536
set NOTES[C3] .3536
set NOTES[37] .3746
set NOTES[C#3] .3746
set NOTES[Db3] .3746
set NOTES[38] .3969
set NOTES[D3] .3969
set NOTES[39] .4204
set NOTES[D#3] .4204
set NOTES[Eb3] .4204
set NOTES[40] .4455
set NOTES[E3] .4455
set NOTES[41] .4720
set NOTES[F3] .4720
set NOTES[42] .5000
set NOTES[F#3] .5000
set NOTES[Gb3] .5000
set NOTES[43] .5297
set NOTES[G3] .5297
set NOTES[44] .5612
set NOTES[G#3] .5612
set NOTES[Ab3] .5612
set NOTES[45] .5946
set NOTES[A3] .5946
set NOTES[46] .6300
set NOTES[A#3] .6300
set NOTES[Bb3] .6300
set NOTES[47] .6674
set NOTES[B3] .6674
set NOTES[48] .7071
set NOTES[C4] .7071
set NOTES[49] .7492
set NOTES[C#4] .7492
set NOTES[Db4] .7492
set NOTES[50] .7937
set NOTES[D4] .7937
set NOTES[51] .8409
set NOTES[D#4] .8409
set NOTES[Eb4] .8409
set NOTES[52] .8909
set NOTES[E4] .8909
set NOTES[53] .9440
set NOTES[F4] .9440
set NOTES[54] 1.000
set NOTES[F#4] 1.000
set NOTES[Gb4] 1.000
set NOTES[55] 1.059
set NOTES[G4] 1.059
set NOTES[56] 1.122
set NOTES[G#4] 1.122
set NOTES[Ab4] 1.122
set NOTES[57] 1.189
set NOTES[A4] 1.189
set NOTES[58] 1.260
set NOTES[A#4] 1.260
set NOTES[Bb4] 1.260
set NOTES[59] 1.335
set NOTES[B4] 1.335
set NOTES[60] 1.414
set NOTES[C5] 1.414
set NOTES[61] 1.498
set NOTES[C#5] 1.498
set NOTES[Db5] 1.498
set NOTES[62] 1.587
set NOTES[D5] 1.587
set NOTES[63] 1.682
set NOTES[D#5] 1.682
set NOTES[Eb5] 1.682
set NOTES[64] 1.782
set NOTES[E5] 1.782
set NOTES[65] 1.888
set NOTES[F5] 1.888
set NOTES[66] 2.000
set NOTES[F#5] 2.000
set NOTES[Gb5] 2.000
set NOTES[67] 2.119
set NOTES[G5] 2.119
set NOTES[68] 2.245
set NOTES[G#5] 2.245
set NOTES[Ab5] 2.245
set NOTES[69] 2.378
set NOTES[A5] 2.378
set NOTES[70] 2.520
set NOTES[A#5] 2.520
set NOTES[Bb5] 2.520
set NOTES[71] 2.670
set NOTES[B5] 2.670
set NOTES[72] 2.828
set NOTES[C6] 2.828
set NOTES[73] 2.997
set NOTES[C#6] 2.997
set NOTES[Db6] 2.997
set NOTES[74] 3.175
set NOTES[D6] 3.175
set NOTES[75] 3.364
set NOTES[D#6] 3.364
set NOTES[Eb6] 3.364
set NOTES[76] 3.564
set NOTES[E6] 3.564
set NOTES[77] 3.776
set NOTES[F6] 3.776
set NOTES[78] 4.000
set NOTES[F#6] 4.000
set NOTES[Gb6] 4.000
set NOTES[79] 4.238
set NOTES[G6] 4.238
set NOTES[80] 4.490
set NOTES[G#6] 4.490
set NOTES[Ab6] 4.490
set NOTES[81] 4.757
set NOTES[A6] 4.757
set NOTES[82] 5.040
set NOTES[A#6] 5.040
set NOTES[Bb6] 5.040
set NOTES[83] 5.339
set NOTES[B6] 5.339
set NOTES[84] 5.657
set NOTES[C7] 5.657
set NOTES[85] 5.993
set NOTES[C#7] 5.993
set NOTES[Db7] 5.993
set NOTES[86] 6.350
set NOTES[D7] 6.350
set NOTES[87] 6.727
set NOTES[D#7] 6.727
set NOTES[Eb7] 6.727
set NOTES[88] 7.127
set NOTES[E7] 7.127
set NOTES[89] 7.552
set NOTES[F7] 7.552
set NOTES[90] 8.000
set NOTES[F#7] 8.000
set NOTES[Gb7] 8.000
set NOTES[91] 8.476
set NOTES[G7] 8.476
set NOTES[92] 8.980
set NOTES[G#7] 8.980
set NOTES[Ab7] 8.980
set NOTES[93] 9.514
set NOTES[A7] 9.514
set NOTES[94] 10.079
set NOTES[A#7] 10.079
set NOTES[Bb7] 10.079
set NOTES[95] 10.679
set NOTES[B7] 10.679
quit