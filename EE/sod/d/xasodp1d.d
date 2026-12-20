BEGIN ~XASODP1D~

IF ~
	Global("XA_LC_SpringDream", "GLOBAL", 1)
~ THEN BEGIN XA_DreamTalk
	SAY @0 /*@0=~(It has been a long day, and you've covered many miles. Sleep cannot be far off, you tell yourself, as your thoughts wander over the day's events: marching, monsters, yet more marching, and, of course, the blissful respite of the hot spring...)~ */
	
	= @1 /* @1=~(Cleansing and invigorating though the experience was, your thoughts soon wander back to the beautiful Captain Corwin. Your attraction to her has only intensified in recent days, and you find yourself quietly pleased with the self-control you managed to exercise while she bathed, knowing all the while that she was naked just a few paces from you.)~*/
	
	= @2 /* @2=~(Though you respected her wishes and resisted the temptation to turn around, you could not help but hear her soft, sensual moans as she surrendered to the soothing pleasures of the spring...)~*/
	
	= @3 /* @3=~(What might've happened if you did turn around? The question lingers in your thoughts as sleep slowly claims you.)~ */
	
	IF ~~ THEN
	DO ~
		SetGlobal("XA_LC_SpringDream", "GLOBAL", 2)
		StartCutSceneMode()
		StartCutSceneEx("XASPDRM",FALSE)
	~
	EXIT
END