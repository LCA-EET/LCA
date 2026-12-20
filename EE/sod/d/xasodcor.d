//Miscellaneous changes to SoD Corwin Dialogues
//More significant changes, particularly to the jail and sewer dialogues, are located in XABDSCH2.D.

//Portions of this dialog were created by SilentGuy2011 and used with his expressed permission.
//Check out his DA page at https://www.deviantart.com/silentguy2011, particularly the Baldur's Gate fanfictions.

APPEND BDCORWIJ
	
	IF ~~ THEN BEGIN XA_Kiss
		SAY @4 /* ~(The two of you embrace and begin a long, passionate kiss. The soldiers nearby see the steamy scene unfolding in the hallway and break into raucous cheering and applause.)~ */
		
		IF ~~ THEN
		DO ~
			IncrementGlobal("XA_LC_CorwinOpinionOfPlayer", "GLOBAL", 1)
		~
		EXTERN XAWTREX XA_KissReaction 
	END
	
	IF ~~ THEN BEGIN XA_KissEnd
		SAY @7 /* ~(Slowly, you pull yourselves apart and gaze into eachother's eyes.)~ */
		
		IF ~~ THEN REPLY @8 /* ~Wow...~ */
		GOTO 298
		
		IF ~~ THEN REPLY @9 /* ~Everything we've had to endure... it was all worth it, for that kiss.~ */
		GOTO 298
		
		IF ~~ THEN REPLY @10 /* ~That was better than I could've imagined.~ */
		GOTO 298
	END
	
	IF ~~ THEN BEGIN XA_CutsceneStart
		SAY @13 /*~(She takes hold of your hand and leads you through the gathered soldiers and officers, nearly all of whom take a moment to congratulate the two of you on your hard-earned victory. Raucous cheering erupts as you hear corks popping all around you, and you and Schael — despite your best efforts — are showered in some very expensive spirits.)~ */
		
		= @14 /*~(In the midst of the revelry, you can hear the quartermaster announce that the barrels were rolled in and the spigots are open. While the men and women of the coalition are busy queuing up for their ale, Schael quickly and discreetly leads you into one of the castle's storerooms...)~*/
		IF ~~ THEN
		DO ~
			SetGlobal("XA_LCE_Expl00", "GLOBAL", 1)
		~
		EXIT
	END
	
	//{ Post-Dream Apologize Dialog
		IF ~
			Global("XA_LC_WantToApologize", "GLOBAL", 1)
		~ THEN BEGIN XA_Apologize
			SAY @15 /*@15=~(She takes a moment to adjust the string on her bow.)~*/

			= @16 /*@16=~Much better.~*/

			IF ~~ THEN REPLY @17 /*@17=~(Leave her be.)~*/
			DO ~
				SetGlobal("XA_LC_WantToApologize", "GLOBAL", 2)
			~
			EXIT

			IF ~~ THEN REPLY @18 /*Corwin, there's something I've been meaning to say.*/
			DO ~
				SetGlobal("XA_LC_WantToApologize", "GLOBAL", 2)
			~
			GOTO XA_Apologize_2
		END

		IF ~~ THEN BEGIN XA_Apologize_2
			SAY @19 /*@19=~Oh? Sounds serious. Go on.~*/

			IF ~~ THEN REPLY @20 /*@20=~I wanted to apologize for that embarrassing incident in the tent.~*/
			GOTO XA_Apologize_3

			IF ~~ THEN REPLY @43 /*@43=~Ah, nevermind.~*/
			GOTO XA_Apologize2_END
		END

		IF ~~ THEN BEGIN XA_Apologize_3
			SAY @21 /*@21=~Ah, yes. Your rather... enthusiastic awakening.~*/

			IF ~~ THEN REPLY @22 /*@22=~Must you put it that way?~*/
			GOTO XA_Apologize_4A

			IF ~~ THEN REPLY @42 /*@42=~Yeah...~*/
			GOTO XA_Apologize_4B
		END

		IF ~~ THEN BEGIN XA_Apologize_4A
			SAY @24 /*@24=~Sorry, hero. I couldn't resist. But honestly, there's no need to apologize. You were asleep, after all. Hardly something you could control.~*/

			IF ~~ THEN REPLY @25 /*@25=~I appreciate that. I just hope I didn't make you uncomfortable.~*/
			GOTO XA_Apologize_5A

			IF ~~ THEN REPLY @68 /*@68=~I'd rather you not think of me in such an embarrassing light.~*/
			GOTO XA_Apologize_5B
		END

		IF ~~ THEN BEGIN XA_Apologize_4B
			SAY @46 /*@46=~Don't look so mortified. I've commanded soldiers long enough to know that a little... excitement... isn't unusual when men and women spend weeks together in the field. Though I must admit, I've never had quite so much trouble getting a soldier out of bed.~*/

			IF ~~ THEN REPLY @25 /*@25=~I appreciate that. I just hope I didn't make you uncomfortable.~*/
			GOTO XA_Apologize_5A

			IF ~~ THEN REPLY @68 /*@68=~I'd rather you not think of me in such an embarrassing light.~*/
			GOTO XA_Apologize_5B
		END

		IF ~~ THEN BEGIN XA_Apologize_5A
			SAY @26 /*@26=~Not in the slightest. But I am more than a little curious about what had put you in such high spirits.~*/

			IF ~~ THEN REPLY @27 /*@27=~It was just a dream, Captain.~*/
			GOTO XA_Apologize_6

			IF ~~ THEN REPLY @47 /*@47=~Wouldn't you like to know?~*/
			GOTO XA_Apologize_8B

			IF ~~ THEN REPLY @55 /*@55=~Tell me something, Captain. Have you ever dreamed about someone you shouldn't have?~*/
			GOTO XA_Apologize_TurnTable
		END

		IF ~~ THEN BEGIN XA_Apologize_5B
			SAY @69 /*@69=~And I don't. But I am more than a little curious about what had put you in such high spirits.~*/

			IF ~~ THEN REPLY @27 /*@27=~It was just a dream, Captain.~*/
			GOTO XA_Apologize_6

			IF ~~ THEN REPLY @47 /*@47=~Wouldn't you like to know?~*/
			GOTO XA_Apologize_8B

			IF ~~ THEN REPLY @55 /*@55=~Tell me something, Captain. Have you ever dreamed about someone you shouldn't have?~*/
			GOTO XA_Apologize_TurnTable
		END

		IF ~~ THEN BEGIN XA_Apologize_TurnTable
			SAY @56 /*@56=~That's a rather personal question, don't you think?~*/

			IF ~~ THEN REPLY @57 /*@57=~You started it.~*/
			GOTO XA_Apologize_TurnTable_2

			IF ~~ THEN REPLY @64 /*@64=~Heh. In any case, I hope you know how much I respect you, Corwin. I'd never want you to think otherwise.~*/
			GOTO XA_Apologize_Respect
		END

		IF ~~ THEN BEGIN XA_Apologize_TurnTable_2
			SAY @58 /* @58=~Hah! Well then to answer your question, I have.~*/

			IF ~~ THEN REPLY @31 /*@31=~Oh? Anyone I know?~*/
			GOTO XA_Apologize_TurnTable_3
		END

		IF ~~ THEN BEGIN XA_Apologize_TurnTable_3
			SAY @59 /*@59=~Now who's being nosy?~*/

			IF ~~ THEN REPLY @60 /*~Well, if I have another pleasant dream tonight, I'll be sure to keep it to myself.~*/
			GOTO XA_Apologize_TurnTable_4

			IF ~~ THEN REPLY @64 /*@64=~Heh. In any case, I hope you know how much I respect you, Corwin. I'd never want you to think otherwise.~*/
			GOTO XA_Apologize_Respect
		END

		IF ~~ THEN BEGIN XA_Apologize_Respect
			SAY @65 /*@65=~(Her teasing expression gives way to a warm smile.)~*/

			= @66 /*@66=~I know, <CHARNAME>, and I appreciate you saying so. And... you have nothing to be embarrassed about. Truly.~*/

			IF ~~ THEN
			GOTO XA_Apologize_Duties
		END

		IF ~~ THEN BEGIN XA_Apologize_TurnTable_4
			SAY @67 /*@67=~I'd appreciate that. The last thing we need is Belegarm taking bets on what you're dreaming about.~*/

			IF ~~ THEN REPLY @61 /*@61=~Too late. I think he's already started.~*/
			GOTO XA_Apologize_TurnTable_5

			IF ~~ THEN REPLY @71 /*@71=~He certainly gave me an earful.~*/
			GOTO XA_Apologize_TurnTable_5
		END

		IF ~~ THEN BEGIN XA_Apologize_TurnTable_5
			SAY @62 /*@62=~(She shakes her head, chuckling.)~*/

			= @63 /*@63=~Of course he has. Remind me to have a word with that old rascal.~*/

			IF ~~ THEN REPLY @54 /*@54=~Is that an order? Very well.~*/
			GOTO XA_Apologize_Duties
		END

		IF ~~ THEN BEGIN XA_Apologize_6
			SAY @28 /*@28=~So you've said. Must have been quite a dream, though.~*/

			IF ~~ THEN REPLY @29 /*@29=~It was. Someone very special was in it.~*/
			GOTO XA_Apologize_7

			IF ~~ THEN REPLY @47 /*@47=~Wouldn't you like to know?~*/
			GOTO XA_Apologize_8B

			IF ~~ THEN REPLY @55 /*@55=~Tell me something, Captain. Have you ever dreamed about someone you shouldn't have?~*/
			GOTO XA_Apologize_TurnTable

			IF ~~ THEN REPLY @64 /*@64=~Heh. In any case, I hope you know how much I respect you, Corwin. I'd never want you to think otherwise.~*/
			GOTO XA_Apologize_Respect
		END

		IF ~~ THEN BEGIN XA_Apologize_7
			SAY @31 /*@31=~Oh? Anyone I know?~*/

			IF ~~ THEN REPLY @30 /*@30=~I'd rather not say.~*/
			GOTO XA_Apologize_8A

			IF ~~ THEN REPLY @47 /*@47=~Wouldn't you like to know?~*/
			GOTO XA_Apologize_8B
		END

		IF ~~ THEN BEGIN XA_Apologize_8A
			SAY @33 /*@33=~Well, whoever she is, she's fortunate to have made such an impression on you.~*/

			IF ~~ THEN REPLY @34 /*@34=~I think I'm the fortunate one, Captain.~*/
			GOTO XA_Apologize_9A

			IF ~~ THEN REPLY @64 /*@64=~Heh. In any case, I hope you know how much I respect you, Corwin. I'd never want you to think otherwise.~*/
			GOTO XA_Apologize_Respect
		END

		IF ~~ THEN BEGIN XA_Apologize_8B
			SAY @48 /*@48=~(She folds her arms, regarding you with amusement.)~*/

			= @49 /*@49=~I would, actually. But I suspect you're enjoying keeping me in suspense.~*/

			IF ~~ THEN REPLY @50 /*@50=~Perhaps a little.~*/
			GOTO XA_Apologize_9B
			
			IF ~~ THEN REPLY @64 /*@64=~Heh. In any case, I hope you know how much I respect you, Corwin. I'd never want you to think otherwise.~*/
			GOTO XA_Apologize_Respect
		END

		IF ~~ THEN BEGIN XA_Apologize_9A
			SAY @35 /*(@35=~For once, she is momentarily at a loss for words. She glances away, a faint blush coloring her cheeks.)*/

			IF ~~ THEN
			GOTO XA_Apologize_Duties
		END

		IF ~~ THEN BEGIN XA_Apologize_Duties
			SAY @36 /*@36=~Well... I suppose we'd best get back to our duties.~*/

			IF ~~ THEN REPLY @42 /*@42=~Yeah...~*/
			GOTO XA_Apologize_END

			IF ~~ THEN REPLY @54 /*@54=~Is that an order? Very well.~*/
			GOTO XA_Apologize_END
		END

		IF ~~ THEN BEGIN XA_Apologize_9B
			SAY @23 /*@23=~(She chuckles.)~*/

			= @51 /*@51=~Fair enough. Keep your secrets, hero. Just try not to announce them to the entire camp in your sleep.~*/

			IF ~~ THEN REPLY @53 /*@53=~I'll try.~*/
			GOTO XA_Apologize_END

			IF ~~ THEN REPLY @54 /*@54=~Is that an order? Very well.~*/
			GOTO XA_Apologize_END
		END

		IF ~~ THEN BEGIN XA_Apologize2_END
			SAY @44 /*@44=~Fair enough. Let's get moving.~*/

			IF ~~ THEN 
			EXIT
		END

		IF ~~ THEN BEGIN XA_Apologize_END
			SAY @38 /*@38=~And <CHARNAME>?~*/

			IF ~~ THEN REPLY @39 /*@39=~Yes?~*/
			GOTO XA_Apologize_END_2
		END

		IF ~~ THEN BEGIN XA_Apologize_END_2
			SAY @40 /*@40=~Sweet dreams, hero.~*/

			IF ~~ THEN REPLY @52 /*@52=~Hah! For us both, Corwin.~*/
			GOTO XA_Apologize_END_3
		END

		IF ~~ THEN BEGIN XA_Apologize_END_3
			SAY @70 /*@70=~(With a playful nod, she turns and walks away, leaving you wondering whether she's teasing you... or hoping to make another appearance in your dreams.)~*/

			IF ~~ THEN
			DO ~
				SetGlobal("XA_LC_Journal_SweetDreams", "GLOBAL", 1)
			~
			EXIT
		END
	//}
END

ADD_TRANS_TRIGGER BDCORWIJ 303
~
	!Gender(Player1, MALE)
~

EXTEND_BOTTOM BDCORWIJ 303
	IF ~
		Gender(Player1, MALE)
	~ THEN REPLY @12 /* ~What did you have in mind?~ */
	GOTO XA_CutsceneStart
END

