BEGIN ~XACC5~

IF ~
	Global("XA_LC_SpringDream", "GLOBAL", 2)
~ THEN BEGIN XA_SpringDream_1
	SAY @0 /*@0=~On your feet, hero. The others are waiting.~*/
	
	IF ~~ THEN REPLY @1 /*@1=~Yawn... Why didn't you wake me earlier?~*/
	DO ~
		SetGlobal("XA_LC_SpringDream", "GLOBAL", 3)
	~
	GOTO XA_SpringDream_2A

	IF ~~ THEN REPLY @13 /*@13=~You said I was speaking in my sleep?~*/
	DO ~
		SetGlobal("XA_LC_SpringDream", "GLOBAL", 3)
	~
	GOTO XA_SpringDream_2B
END

IF ~~ THEN BEGIN XA_SpringDream_2A
	SAY @2 /*@2=~I tried. Twice, actually. You were sleeping like the dead, so I figured you could use the extra rest.~*/

	= @17 /*@17=~Later, when I heard you calling for me, I grabbed who I could and ran in here thinking it was another assassination attempt. Fortunately...~*/

	IF ~~ THEN 
	GOTO XA_SpringDream_Gaze
END

IF ~~ THEN BEGIN XA_SpringDream_2B
	SAY @14 /*@14=~Loudly. Repeatedly. I was reviewing a requisition when I heard you calling for me. First Captain, then Corwin, then... Schael, over and over again.~*/

	= @15 /*@15=~I grabbed who I could and ran in here thinking it was another assassination attempt. Fortunately...~*/

	IF ~~ THEN 
	GOTO XA_SpringDream_Gaze
END


IF ~~ THEN BEGIN XA_SpringDream_Gaze
	SAY @3 /*@3=~(Her eyes widen and her nostrils flare as her gaze drifts toward your hips. Suddenly realizing that your body has betrayed the rather intimate nature of your dream, you hastily pull the blanket higher in a desperate yet futile attempt to preserve your modesty.)~*/

	= @16 /*@16=~(Seemingly intrigued, she arches her scarred eyebrow.)~*/

	IF ~
		Gender(Player1, MALE)
	~ THEN GOTO XA_SpringDream_M

	IF ~
		Gender(Player1, FEMALE)
	~ THEN GOTO XA_SpringDream_F
END

IF ~~ THEN BEGIN XA_SpringDream_M
	SAY @5 /*@5=~Hm. Whatever or... whoever... you were dreaming about, you certainly seemed to enjoy it.~*/

	= @6 /*@6=~(Your face flushes crimson as you struggle to find a suitable reply. Judging by the amused glint in Corwin's eyes, your embarrassment has only added to her enjoyment.)~*/

	IF ~~ THEN REPLY @4 /*@4=~Captain, I...~*/
	GOTO XA_SpringDream_M_2
END

IF ~~ THEN BEGIN XA_SpringDream_M_2
	SAY @7 /*@7=~Five minutes. Clean up that mess you made and make yourself presentable.~ */

	IF ~~ THEN
	GOTO XA_SpringDream_M_END
END

IF ~~ THEN BEGIN XA_SpringDream_M_END
	SAY @8 /*@8=~I'll see that Belegarm saves you a plate. We've a long day ahead, and you'll need your strength.~*/

	IF ~~ THEN REPLY @9 /*@9=~Right...~*/
	DO ~
		SetGlobal("XA_LC_SpringDream", "GLOBAL", 3)
		SetGlobal("XA_LC_HamAndEggs", "GLOBAL", 1)
		SetGlobalTimer("XA_LC_HamAndEggsTimer", "GLOBAL", TWO_HOURS)
		StartCutSceneMode()
		StartCutSceneEx("XASPDRMX",FALSE)
	~
	EXIT
END

IF ~~ THEN BEGIN XA_SpringDream_F
	SAY @10 /* @10=~A part of me is sorry for waking you. Whatever or... whoever... you were dreaming about, you certainly seemed to enjoy it.~ */

	= @6 /*@6=~(Your face flushes crimson as you struggle to find a suitable reply. Judging by the amused glint in Corwin's eyes, your embarrassment has only added to her enjoyment.)~ */

	IF ~~ THEN REPLY @4 /*@4=~Captain, I...~*/
	GOTO XA_SpringDream_F_END
END

IF ~~ THEN BEGIN XA_SpringDream_F_END
	SAY @11 /* @11=~Take five minutes. I'll make sure you aren't disturbed, and that Belegarm saves you a plate. We've a long day ahead, and you'll need your strength.~ */

	IF ~~ THEN REPLY @12 /*@12=~Right... thank you, Captain.~~*/
	DO ~
		SetGlobal("XA_LC_SpringDream", "GLOBAL", 3)
		SetGlobal("XA_LC_HamAndEggs", "GLOBAL", 1)
		SetGlobalTimer("XA_LC_HamAndEggsTimer", "GLOBAL", TWO_HOURS)
		StartCutSceneMode()
		StartCutSceneEx("XASPDRMX",FALSE)
	~
	EXIT
END