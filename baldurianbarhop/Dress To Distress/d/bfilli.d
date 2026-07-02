BEGIN BFILLI

/* first hub */

CHAIN IF ~Global("BFILLICONVO","GLOBAL",0)~ THEN BFILLI bf.illiintro
~I sense the minds of newcomers. Fragile. Tantalizing. So exquisitely unguarded.~
DO ~SetGlobal("BFILLICONVO","GLOBAL",1)~
== BFILLI ~Will they serve as vessels, I wonder? Or merely as...entertainment?~
END
++ ~I have no interest in becoming anyone's supper.~ EXTERN BFILLI bf.illilaughs1
+ ~NumInPartyGT(1)~ + ~Everyone. Very slowly. Inch back towards the door.~ EXTERN BFILLI bf.illilaughs2
++ ~State your business, creature. Quickly.~ EXTERN BFILLI bf.illinotamused
++ ~I'm not afraid of you. Let's see how you fare without your tentacles.~ EXTERN BFILLI bf.illinotamused
+ ~CheckStatGT(Player1,14,INT)~ + ~An illithid in the middle of Baldur's Gate? I find that rather difficult to believe. Who are you, really?~ EXTERN BFILLI bf.illisaw
+ ~CheckStatGT(Player1,14,WIS)~ + ~Your tentacles aren't moving. And your eyes are made of...glass. So who's behind the mask?~ EXTERN BFILLI bf.illisaw
+ ~Class(Player1,BARD_ALL)~ + ~I came for the wine. Ceremorphosis was not advertised.~ EXTERN BFILLI bf.illilaughs3

CHAIN BFILLI bf.illilaughs1
~Supper? You flatter yourself. My tastes are considerably more discerning.~
END
IF ~~ EXTERN BFILLI bf.illireveal

CHAIN BFILLI bf.illilaughs2
~A coordinated retreat. Sensible. I do so admire disciplined minds.~
END
IF ~~ EXTERN BFILLI bf.illireveal

CHAIN BFILLI bf.illilaughs3
~Then I trust the Amnian vintage will prove compensation enough.~
END
IF ~~ EXTERN BFILLI bf.illireveal

CHAIN BFILLI bf.illinotamused
~Violence already? How disappointing. The evening has scarcely begun.~
END
IF ~~ EXTERN BFILLI bf.illireveal

CHAIN BFILLI bf.illisaw
~Observant. My other guests took considerably longer to see through my guise.~
END
IF ~~ EXTERN BFILLI bf.illireveal2

CHAIN BFILLI bf.illireveal2
~Lord Dorian Thorne, at your service. This costume represents three months of labour, four bolts of indigo silk, and the strained genius of one very patient costumer.~
END
IF ~~ EXTERN BFILLI bf.illipitch

CHAIN BFILLI bf.illireveal
~Can you imagine? A mind flayer in Baldur's Gate! Utterly preposterous. The Flaming Fist would have me skewered before I finished my first course.~
== BFILLI ~No, no, my friend. Lord Dorian Thorne, at your service. This costume represents three months of labour, four bolts of indigo silk, and the strained genius of one very patient costumer.~
END
++ ~The tentacles are very convincing.~ EXTERN BFILLI bf.illipleased
++ ~Your servant called me here for a reason. Get on with it.~ EXTERN BFILLI bf.illipitch
+ ~Class(Player1,BARD_ALL)~ + ~Your mannerisms sold it. You've clearly studied your subject.~ EXTERN BFILLI bf.illivain

CHAIN BFILLI bf.illipleased
~And therein lies the highest compliment one can pay me this evening!~
END
IF ~~ EXTERN BFILLI bf.illipitch

CHAIN BFILLI bf.illivain
~I confess, I have been practicing for weeks. Illithid carry themselves with a certain languor...as though all things are beneath their notice. Present company not excepted.~
END
IF ~~ EXTERN BFILLI bf.illipitch

CHAIN BFILLI bf.illipitch
~I am pleased that my servant found you amenable to conversation. I require your assistance as I am hosting a masquerade: Dress to Distress. Each of my guests has arrived as some manner of beast or fiend.~
== BFILLI ~Ordinarily, I would judge these proceedings myself. But I am, alas, a participant. It seems improper to favour my own performance. So I thought: who better to judge our disguises than one who has faced the real monster? You have seen these creatures. You have fought them. You know what is true...and what is mere theatre.~
END
++ ~What exactly am I judging everyone on?~ EXTERN BFILLI bf.illicriteria
++ ~This is the strangest party I've ever stumbled upon.~ EXTERN BFILLI bf.illicharmed
++ ~Very well. I will serve as your judge.~ EXTERN BFILLI bf.illiaccept
+ ~OR(2) Class(Player1,DRUID_ALL) Class(Player1,RANGER_ALL)~ + ~These creatures deserve better than to be made a mockery of.~ EXTERN BFILLI bf.illidefended
++ ~I have no interest in judging your contest.~ EXTERN BFILLI bf.illirefuse

CHAIN BFILLI bf.illicriteria
~Two measures. First: the craftsmanship of the costume itself. Materials, detail, execution. Second, and most importantly, the performance itself. Manner, movement, even speech where it applies.~
== BFILLI ~I confess, I hold the latter in higher regard. Anyone with sufficient coin may commission fine silk. It takes rather more dedication to convince someone that they are in genuine peril. But that is what separates a memorable evening from a merely expensive one.~
END
IF ~~ EXTERN BFILLI bf.illiaccept

CHAIN BFILLI bf.illidefended
~My guests have approached their subjects with considerable enthusiasm. Imitation, after all, is the highest form of flattery. Should you find any performance lacking, you are free to judge it accordingly.~
END
IF ~~ EXTERN BFILLI bf.illiaccept

CHAIN BFILLI bf.illicharmed
~And the finest you are likely to attend this season, I assure you.~
END
IF ~~ EXTERN BFILLI bf.illiaccept

CHAIN BFILLI bf.illirefuse
~A pity. I hoped you might bring a certain...authenticity to the proceedings. Enjoy the wine.~
EXIT

CHAIN BFILLI bf.illiaccept
~You'll find the other contestants scattered about. I shall endeavour to behave as though the outcome is entirely beneath my notice.~
DO ~AddJournalEntry(@9010, QUEST)~ EXIT

/* second hub */

CHAIN IF ~Global("BFILLICONVO","GLOBAL",1)~ THEN BFILLI bf.illihub2
~You return. I trust your conversations have proven...illuminating?~
END
+ ~Global("BFGOBFIGHT","GLOBAL",1)~+ ~There were goblins in the kitchen. Real goblins.~ EXTERN BFILLI bf.illigoblins
+ ~Global("BFGOBFIGHT","GLOBAL",1) Global("BFFASHCONVO","GLOBAL",1) Global("BFKOBCONVO","GLOBAL",1) Global("BFSPIDCONVO","GLOBAL",1) Global("BFVAMPCONVO","GLOBAL",1) Global("BFWOLFCONVO","GLOBAL",1)~ + ~I have spoken with all of your guests. I am ready to name a winner.~ EXTERN BFILLI bf.illiready
++ ~I haven't yet spoken to everyone.~ EXTERN BFILLI bf.illisoon

CHAIN BFILLI bf.illigoblins
~That rather exceeds my intended level of authenticity. I trust you have dealt with the matter?~
== BFILLI ~Catering is a source of considerable anxiety even without uninvited guests.~
END
IF ~~ EXTERN BFILLI bf.illicatchall

CHAIN BFILLI bf.illicatchall
~Do you require anything else?~
END
+ ~Global("BFGOBFIGHT","GLOBAL",1) Global("BFFASHCONVO","GLOBAL",1) Global("BFKOBCONVO","GLOBAL",1) Global("BFSPIDCONVO","GLOBAL",1) Global("BFVAMPCONVO","GLOBAL",1) Global("BFWOLFCONVO","GLOBAL",1)~ + ~I have spoken with all of your guests. I am ready to name a winner.~ EXTERN BFILLI bf.illiready
++ ~I haven't yet spoken to everyone.~ EXTERN BFILLI bf.illisoon

CHAIN BFILLI bf.illisoon
~Attend to them before returning to me.~
EXIT

CHAIN BFILLI bf.illiready
~Then there is but one mind left to pick.~
== BFILLI ~Tell me, which of my guests proved the most convincing monster?~
END
++ ~Theo, the Kobold. His childlike wonder made him strangely convincing.~ EXTERN BFILLI bf.illiwintheo
+ ~Global("BFVAMPCOAXED","GLOBAL",1)~ + ~Lord Aldric Vane, the Vampire. Once he sank his teeth into the role, he was truly committed.~ EXTERN BFILLI bf.illiwinvamp1
+ ~!Global("BFVAMPCOAXED","GLOBAL",1)~ + ~Lord Aldric Vane, the Vampire. He drained the life out of the conversation. Perfectly vampiric.~ EXTERN BFILLI bf.illiwinvamp2
++ ~Lady Seraphina Aldmere, the Noblewoman. She interpreted the task in a unique way.~ EXTERN BFILLI bf.illiwinfash
++ ~The Werewolf. Her enthusiasm was almost contagious.~ EXTERN BFILLI bf.illiwinwolf
++ ~Snoutlord, the spider. Nobody else came close.~ EXTERN BFILLI bf.illiwindog
++ ~You, Lord Thorne. No one here embraces the spirit of the masquerade more than you do.~ EXTERN BFILLI bf.illiwindorian

CHAIN BFILLI bf.illiwintheo
~I confess, I hoped to win. But I find I do not mind the outcome.~
== BFILLI ~There is a particular pride in watching my son rise to the occasion.~
END
IF ~~ EXTERN BFILLI bf.illiclose

CHAIN BFILLI bf.illiwinvamp1
~Aldric? Truly?~
== BFILLI ~He arrived looking as though someone had dressed a reluctant coat stand. I take it you played some part in his transformation?~
== BFILLI ~Then the credit of his win is partly yours.~
END
IF ~~ EXTERN BFILLI bf.illiclose

CHAIN BFILLI bf.illiwinvamp2
~Aldric? Aldric Vane? Truly?~
== BFILLI ~I have beheld chairs with more presence.~
== BFILLI ~And yet your verdict stands. I shall not gainsay it.~
END
IF ~~ EXTERN BFILLI bf.illiclose

CHAIN BFILLI bf.illiwinfash
~Seraphina is always the most dangerous person in any room, present company excluded. And I suspect she knows it too.~
== BFILLI ~I hoped my masquerade would prove a more convincing stage for her argument.~
END
IF ~~ EXTERN BFILLI bf.illiclose

CHAIN BFILLI bf.illiwinwolf
~Yes, I understand. She has been howling for hours. My ears will ring for days.~
END
IF ~~ EXTERN BFILLI bf.illiclose

CHAIN BFILLI bf.illiwindog
~I beg your pardon?~
== BFILLI ~Snoutlord?~
== BFILLI ~You are telling me that the winner of Dress to Distress, my carefully curated masquerade of theatrical horror, is a dog wearing spider legs?~
== BFILLI ~I shall not argue with you. Begrudgingly, your verdict stands.~
END
IF ~~ EXTERN BFILLI bf.illiclose

CHAIN BFILLI bf.illiwindorian
~I confess, I had rather hoped it might be me.~
== BFILLI ~I shall endeavour not to look too pleased. I am, of course, failing entirely.~
END
IF ~~ EXTERN BFILLI bf.illiclose

CHAIN BFILLI bf.illiclose
~This has been a fine gathering. Made all the greater for your participation.~
== BFILLI ~Allow me to reward you as the occasion deserves. The gold is incidental. I insist that you take part of my costume too.~
== BFILLI ~May your judgement always be true, my friend.~
DO ~AddJournalEntry(@9011, QUEST_DONE) 
GiveItemCreate("BFILH",Player1,1,0,0)
GiveGoldForce(1000)  
AddXPObject(Player1,500)
AddXPObject(Player2,500)
AddXPObject(Player3,500)
AddXPObject(Player4,500)
AddXPObject(Player5,500)
AddXPObject(Player6,500)
ClearAllActions() 
StartCutSceneMode() 
StartCutScene("BFILLI")~
EXIT

