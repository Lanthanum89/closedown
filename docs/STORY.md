# Closedown: the story, nights 1 to 7

Draft, 14 December 2026. Ending B, "the page comes back to you", over seven nights.

- Nights 1 and 2 are as built in `scripts/night_one.gd` and `scripts/night_two.gd`, with the changes that decisions 1 to 3 make to them. Those are set out under "Nights 1 and 2" and are in the code.
- Night 3 is in the game, in `scripts/night_three.gd`. Nights 4 to 7 are not yet.
- Every page story below is a title plus two lines, 38 characters at most, in the characters the page can draw. They were checked by script, not by eye.
- On the page, as on nights 1 and 2 since the Bedstead font, the title is in capitals and the two lines are in sentence case. The page stories below are written in capitals throughout. Picture prompts and footers stay in capitals.
- Names I have made up are provisional: Pauline, Joyce, Malcolm, D. Tranter, the number 6, Harbour Street's library.
- What has been decided and what is still open are at the end, under "Decisions".

## How the story is carried

### Standing

Each of the three regulars has a standing with the night desk: **close**, **civil** or **quiet**. It is the only thing a night needs to know about the nights before it.

On nights 3 to 6 each story has a **plain** wording and a **kind** wording.

| What you did with their story | Standing moves |
|---|---|
| Ran it, kind wording | Up one step |
| Ran it, plain wording | Stays |
| Left it out | Down one step |
| They were not on the desk that night | Stays |

Standing is how they stand with the page, not how their life is going. Once Irene knows Pauline, or Malcolm has met Joyce, that is not undone. Someone who drops from close to civil has not lost a friend. They have less to say to us.

Standing replaces the old warmth number. Phone calls do not move it.

### Quiet people

A quiet person does not write. Something arrives about them instead: a letter from Jodie's mum, a wordless answerphone message, a slip from the notices desk. You can still put something on the page for them, unasked. The kind wording brings them back to civil.

### The picture

One person a night has a use for a picture. If their story is on the page with the plain wording and you draw anything, it counts as the kind wording and the morning shows the picture line. With the kind wording a picture changes nothing. For anyone else a picture changes nothing. On night 5 it has a small cost. The rule holds from night 1.

### Who is on the desk

| Night | Date on the page | On the desk |
|---|---|---|
| 1 | SAT 10 DEC 23:58 | Jodie, Irene, Box 41 |
| 2 | SUN 11 DEC 23:57 | Jodie, Irene, Box 41 |
| 3 | SAT 17 DEC 23:56 | Jodie, Irene, Box 41 |
| 4 | SAT 24 DEC 23:55 | The driver of the number 6, and the two regulars with the best standing |
| 5 | SAT 31 DEC 23:54 | Irene, Box 41, head office |
| 6 | TUE 14 FEB 23:53 | Jodie, Pauline (writing about Irene), Box 41 |
| 7 | SAT 25 MAR 23:59 | Whoever writes to you |

On night 4 the regular with the lowest standing does not write. If two are level, Box 41 rests before Irene, and Irene before Jodie. The clock on the page runs a minute earlier each night, then stops at 23:59.

### Four small flags

- `joyce_wrote`: Joyce has written to Box 41 by the end of night 2. Night 3 reads it when Box 41 is civil.
- `driver_thanked`: Pickle came home after night 1 and Jodie's thank you ran on night 2.
- `driver_ran`: the driver's notice was on the page on night 4.
- `notice_ran`: head office's notice was on the page on night 5.

## Nights 1 and 2

Night 1: Jodie's lost dog, Irene's suet, Box 41's advert. Night 2: the same three answer what you did. The writing is as built. Decisions 1 to 3 change three things.

### The wordings

| Night | Person | Plain | Kind |
|---|---|---|---|
| 1 | Jodie | Keep it to the facts | Use Jodie's own words |
| 1 | Irene | Just fix the suet | Rewrite it for one |
| 1 | Box 41 | Print it as he sent it | Make it sound like him |
| 2 | Jodie | Stick to the facts, or a short thank you | Let Jodie ask, or print all of her joy |
| 2 | Irene | Print the plain recipe | Add an invitation |
| 2 | Box 41 | Keep it careful, or a polite reply | Say it plainly, or a brave reply |

The picture is Jodie's on both nights.

### Change 1: Pickle on night 1

In the first build any picture brought Pickle home. Under the picture rule a picture does what the kind wording does, and the top of the page does the rest.

| Jodie's story on night 1 | Pickle | Morning line |
|---|---|---|
| Left out | Ignored | As built |
| Top of the page, kind wording | Home | New: A bus driver read Jodie's words at 1 a.m. and looked under the bench. Pickle is home. |
| Top of the page, plain with a picture | Home | As built: A bus driver saw your picture at 1 a.m. and looked under the bench. Pickle is home. |
| Second story, kind wording | Lead | As built |
| Second story, plain with a picture | Lead | As built |
| Top of the page, plain, no picture | Lead | As built |
| Second story, plain, no picture | Missing | As built |

Two things changed from the first build. A picture in the second slot no longer brings him home. Jodie's own words at the top now do, with no picture.

On night 2 the outcomes already follow the rule. The only change is that when you use the kind wording and also draw, the morning shows the kind line (the sheds), not the picture line (the depot canteen).

### Change 2: warmth

`GameState.warmth` and `add_warmth` go. `GameState` holds one standing for each of the three. Irene's call loses its `add_warmth` line.

### Change 3: Irene's call

The existing call is about night 1's recipe. It stays after night 1 and its cue becomes `irene_night_1`.

### Reading night 2 into night 3

Night 3 reads night 2's morning like this.

| Night 2 morning line | Standing into night 3 |
|---|---|
| A driver on the number 6 taped your page to his cab window | Jodie close, `driver_thanked` |
| Jodie's thank you never aired | Jodie close |
| Pickle found in the depot canteen, or in a shed | Jodie close |
| Two calls, neither of them Pickle. Jodie has started drawing posters | Jodie civil |
| Her mum rang to ask us to stop her hoping | Jodie quiet |
| Irene knocked next door with a covered bowl | Irene close |
| Irene cooked for two | Irene civil |
| Irene rang once and put the phone down | Irene civil |
| Irene has unplugged the answerphone | Irene quiet |
| The answer to 7 across, followed by the word "Yes" | Box 41 close, `joyce_wrote` |
| "I never wanted a car. I wanted the company." | Box 41 close, `joyce_wrote` |
| The crossword lady wrote back politely | Box 41 civil, she has written, `joyce_wrote` |
| His reply never ran | Box 41 civil, she has written, `joyce_wrote` |
| No replies. The car was the only interesting thing about him | Box 41 civil, no replies |
| Box 41 did not write again | Box 41 quiet |

The woman who answers Box 41 is the same woman on every path: Joyce, of Harbour Street.

## Night 3: Saturday 17 December 1994

The last night of the fixed three. Pickle is home on every path. What differs is who gets the credit.

Maureen, handing over:

> A week, and the fax hasn't cooled down. Same three. They've worked out there's somebody on the other end. I'd not have told them.

Picture: Irene. Prompt above the box, if her story is on the page:

```line
DRAW IRENE'S DUMPLINGS IN THE BOX:
```

### Jodie

**Close.** Fax from Jodie, age 9.

> Pickle is HOME and he is fine but people keep ringing. Nine people have rung about brown dogs. One was a cat. Mum says please can you tell the telly to stop.

**Civil.** Fax from Jodie, age 9.

> A lady saw my poster in the chip shop and Pickle was in her yard. So it was the posters. Mum says to say you tried. Can you say he is found? I did 14 posters and they are still up.

**Quiet.** Letter from Jodie's mum.

> My daughter faxed you about a dog. He walked in on Wednesday, filthy, as if he'd been to the shops. I'm not complaining. She's stopped watching your pages and I thought someone should know why. If there's room, say he's found. Nobody was looking, but she'd like to think so.

Plain, "Call off the search", the same for all three:

```page
FOUND: PICKLE
SMALL BROWN DOG, ONE WHITE FOOT.
NOW HOME. NO MORE CALLS, PLEASE.
```

Kind. Close, "Let Jodie say it". Civil, "Give the posters the credit". Quiet, "Say sorry":

```page
PICKLE IS HOME AND HE IS FINE
THANK YOU TO THE 9 WHO RANG.
THE CAT WAS NOT HIM. LOVE, JODIE.

PICKLE IS HOME
FOUND BY A POSTER IN THE CHIP SHOP.
14 POSTERS BY JODIE, AGE 9.

TO EVERYONE WHO LOOKED FOR PICKLE
HE IS HOME. JODIE SAYS THANK YOU.
SORRY WE WERE SLOW. THE NIGHT DESK.
```

| Standing | Left out | Plain | Kind |
|---|---|---|---|
| Close | The phone at Jodie's rang four more times about brown dogs. Her mum has taken it off the hook. | The search for Pickle is officially off. He slept through the announcement. | Jodie has videoed the page. The cat's owner rang to say no offence taken. |
| Civil | Jodie's posters are still up. She says posters work and the telly is for the weather. | The search for Pickle is officially off. He slept through the announcement. | Thirteen posters came down by teatime. Jodie kept one and wrote 388 on the back. |
| Quiet | Jodie's mum did not expect a reply, and did not get one. | The search for Pickle is officially off. Nobody at Jodie's house was watching. | Jodie's mum left the telly on page 388 at breakfast and said nothing. Jodie read it twice. |

### Irene

**Close.** Answerphone: Irene, 3 a.m.

> It's Irene. Her next door is called Pauline. Thirty years at the cannery and she eats out of tins. She wants the recipe herself now, but she's no scales. Never owned any. Can you do it in spoons?

**Civil.** Answerphone: Irene, 3 a.m.

> It's Irene. There's a second plate going cold here most nights. I'm not asking you to do anything, you're a recipe page. But you've a notices page as well. I wouldn't know what to put.

**Quiet.** Answerphone: 3 a.m., no message.

> Eleven seconds of a kettle coming to the boil. Then the receiver goes down, quite gently.

Close. Plain, "Convert it properly". Kind, "Send Pauline back to Irene":

```page
DUMPLINGS WITHOUT SCALES
4 HEAPED TBSP FLOUR, 2 OF SUET.
PINCH SALT. COLD WATER TO BIND.

DUMPLINGS FOR PAULINE
NO SCALES NEEDED. TWICE AS MUCH
FLOUR AS SUET. ASK IRENE THE REST.
```

Civil. Plain, "A notice, as asked". Kind, "Say what she means":

```page
SPARE DUMPLINGS
HOME COOKED. ONE PLATE MOST NIGHTS.
ENQUIRIES TO THIS PAGE.

THERE IS A SECOND PLATE
IF YOUR LIGHT IS ON AT 3 A.M. TOO,
YOU KNOW WHICH DOOR TO KNOCK ON.
```

Quiet. Plain, "Run the correction at last". Kind, "Answer the kettle":

```page
DUMPLINGS: A CORRECTION
FOR 4 OZ SUET PLEASE READ 3 OZ.
OUR APOLOGIES FOR THE DELAY.

TO THE CALLER AT 3 A.M.
YOU WERE RIGHT ABOUT THE SUET.
RING AGAIN. WE WILL PICK UP.
```

| Standing | Left out | Plain | Plain with a picture | Kind |
|---|---|---|---|---|
| Close | Pauline came round to ask what the telly had said. Irene told her from memory, and was short about it. | Pauline measured it out in tablespoons and got it right. Irene says that proves nothing. | Pauline copied your heaped spoon onto the back of an envelope. Irene says the picture was the only sensible thing on the page. | Pauline asked Irene the rest. It took all afternoon and most of a pot of tea. |
| Civil | The second plate went in the fridge with the others. | Two enquiries about the spare dumplings. Both wanted to know the price. | Someone at number 14 saw a plate of dumplings on the telly at 3 a.m. and came round in her coat to ask if they were real. | Number 14 had its light on. Pauline came round in her coat with a tin of peaches. |
| Quiet | No call at 3 a.m. The tape was blank for the first time. | The correction ran, a week late. At 3 a.m. the phone rang twice and stopped. | At 3 a.m. the phone rang. "Is that meant to be a dumpling?" It is the first thing she has said to us in a week. | The phone rang at 3 a.m. Someone picked up. "Well," said Irene. "About time." |

### Box 41

**Close.** Letter: Box 41.

> We met this afternoon. I had three things ready to say and said none of them. She didn't seem to mind. She has asked what the 41 stands for. It was just the next box. She'd like a name. Could the page say something while I work up to it?

**Civil, she has written.** Letter: Box 41.

> There's a letter from Harbour Street on the mantelpiece and a reply in the drawer. Mine begins "Dear Madam". That can't be right for someone who does the crossword in pen. Could the page put it better than I can?

**Civil, no replies.** Letter: Box 41.

> No replies to the advert without the car either. I'm starting to think it wasn't the car. Run it once more before Christmas, as it is or as you see fit. You seem to have opinions.

**Quiet.** Notices desk: slip for Box 41.

> BOX 41. No copy received this week. Box paid to 25 March. Maureen has written across it: "Paid till spring and nothing to put in it. Your page, your call."

Close. Plain, "Keep his cover". Kind, "Help him along":

```page
BOX 41
THANK YOU FOR THIS AFTERNOON.
THE SAME AGAIN NEXT SATURDAY?

BOX 41 TO HARBOUR STREET
I HAD THREE THINGS READY TO SAY.
THE FIRST WAS: I ENJOYED TODAY.
```

Civil, she has written. Plain, "Dear Madam". Kind, "Send the tenth":

```page
BOX 41 REPLIES
THANK YOU FOR YOUR KIND LETTER.
I HOPE THIS FINDS YOU WELL.

BOX 41 TO HARBOUR STREET
I WROTE BACK NINE TIMES.
THIS IS THE ONE I AM SENDING.
```

Civil, no replies. Plain, "As he would write it". Kind, "As he talks":

```page
BOX 41
GENT, 50S, NON-DRIVER,
WOULD WELCOME CORRESPONDENCE.

BOX 41
QUIET MAN. CROSSWORD DONE IN PEN.
STUCK ON 14 DOWN. ARE YOU?
```

Quiet. Plain, "Run the old advert". Kind, "Leave the light on":

```page
BOX 41
FUN LOVING GENT, 50S, OWN CAR,
SEEKS LIVELY LADY.

BOX 41
THIS BOX IS STILL OPEN.
SO ARE WE, UNTIL THE SPRING.
```

| Standing | Left out | Plain | Kind |
|---|---|---|---|
| Close | Box 41 looked for his message until the page turned over. So did someone in Harbour Street. | Harbour Street says yes to next Saturday. She still doesn't know what to call him. | She rang the station to ask who writes Box 41's lines. Maureen said he does, mostly. |
| Civil, she has written | The reply stayed in the drawer. That makes ten. | Harbour Street received a very correct message. She has answered it correctly. | A letter by first post: "Nine? Send me the other eight." |
| Civil, no replies | Box 41 did not run. He counts that as an opinion. | One reply for the non-driver, from a man selling a car. | A postcard from Harbour Street: "14 down is OSTLER. I use a pen as well." |
| Quiet | Box 41 stayed empty. Nobody reported it missing. | The old advert ran. A lively lady replied. He has not collected the letter. | A note for the night desk, unsigned: "I saw the page. I'll think of something to put in it." |

### Phone call: Irene, the morning after night 3

She rings if her story ran and she is not quiet afterwards. Cue: `irene_night_3`.

```text
(she was close)
Irene: Spoons. I have weighed everything I ever cooked, and now it's on the television in spoons.
(she was civil)
Irene: I see I'm a notice now.
(she was quiet)
Irene: You picked up. I wasn't sure you would.

- Ask why she always rings at three
    Irene: That's when he got in. Forty years of nights at the docks. I'd have the kettle on at five to.
    Irene: You're on nights. Somebody'll be doing the same for you. Or they won't. I'm not prying.
- Tell her the page closes in the spring
    Irene: I know. It was in the Gazette. I'll have you corrected by then.
```

## Night 4: Saturday 24 December 1994, Christmas Eve

The one night people are watching. The driver takes the place of the regular with the lowest standing. All three regulars are written here because any two of them may be on the desk.

Maureen is not in. Her note is on the keyboard:

> Not in. Christmas. Four came, I've binned the double glazing one. Quality Street in the bottom drawer. Leave the purple ones.

Her note ends with whoever is resting (decision 6):

| Resting | Last line of the note |
|---|---|
| Jodie | Nothing from the little girl this year. |
| Irene | Nothing from your 3 a.m. lady this year. |
| Box 41 | Nothing for Box 41 this year. |

### Phone call: Maureen, before the desk

Cue: `maureen_night_4`.

```text
Maureen: It's me. I'm not there. You'll have noticed.
Maureen: Is the heater on? It clicks. It's meant to click.

- Ask what she's doing for Christmas
    Maureen: My sister's, and a walk I don't want.
    Maureen: First Christmas Eve in nineteen years I've not typed the bus times. I keep looking at the clock.
- Ask what happens to her in the spring
    Maureen: They've offered me something upstairs. I've not said.
    Maureen: Don't ask me on Christmas Eve. Ask me when it's raining.

Maureen: Right. Two of the three. Whoever you leave out will remember it, tonight of all nights. No pressure.
Maureen: Happy Christmas.
```

Picture: the driver. Prompt, if his story is on the page:

```line
DRAW THE NUMBER 6 IN THE BOX:
```

### The driver of the number 6

**If `driver_thanked`.** Fax from the bus depot.

> I'm off the number 6. Your page was in my cab till the inspector saw it. I want nothing for the dog. But there's an extra bus tonight, 12.40 from the harbour after midnight mass, and nobody's been told. The late 6 comes off for good in January. I'd like somebody on it. No name.

**Otherwise.** Fax from the bus depot.

> I drive the number 6. You don't know me. There's an extra bus tonight, 12.40 from the harbour after midnight mass, and nobody's been told. The late 6 comes off for good in January. I'd like somebody on it once. No name, thanks.

Plain, "The times". Kind, "Say why":

```page
NUMBER 6: A CORRECTION
EXTRA BUS TONIGHT AT 12.40 A.M.
FROM THE HARBOUR. ALL STOPS.

THE LAST 6 OF CHRISTMAS EVE
12.40 A.M. FROM THE HARBOUR.
THE DRIVER SAYS IT IS WARM ON BOARD.
```

| Left out | Plain | Plain with a picture | Kind |
|---|---|---|---|
| The 12.40 ran empty from the harbour to the depot. The driver sang, he says, since there was nobody to stop him. | Six people caught the 12.40 who would otherwise have walked. One of them was the vicar. | Somebody flagged down the 12.40 because it looked like the one on the telly. It was full by the church. | Eleven on the 12.40, and a dog. The driver did not charge the dog. |

He has no standing. Running his notice sets `driver_ran`.

### Jodie

**Close.** Fax from Jodie, age 9.

> It is Christmas Eve and I am allowed up till the page. Can you put where Father Christmas is now? Dad used to ring up and find out. Also Pickle ate a mince pie, so if that is dangerous put that as well.

**Civil.** Fax from Jodie, age 9.

> Mum says I can send ONE fax for Christmas and this is it. Can you say Happy Christmas to Pickle? He can't read but he looks at the telly when the page changes.

**Quiet.** Letter from Jodie's mum.

> She's asked for a fax machine of her own for Christmas, which I take to mean somebody's forgiven. She isn't getting one. But she'll be up tonight. If you want to say something, this is the night.

Close. Plain, "The official position". Kind, "Tell her directly":

```page
FATHER CHRISTMAS: LATEST
LAST REPORTED OVER THE NORTH SEA.
EXPECTED INLAND AFTER MIDNIGHT.

JODIE, AGE 9, PLEASE NOTE
HE IS OVER THE HARBOUR NOW. BED!
ONE MINCE PIE WILL NOT HURT PICKLE.
```

Civil. Plain, "A greeting". Kind, "One he can follow":

```page
CHRISTMAS GREETINGS
TO PICKLE, A SMALL BROWN DOG,
FROM JODIE. WITH LOVE.

PICKLE, THIS ONE IS FOR YOU
HAPPY CHRISTMAS. LOOK, IT CHANGED!
LOVE FROM JODIE AND THE NIGHT DESK.
```

Quiet. Plain, "A general greeting". Kind, "Say it to her":

```page
CHRISTMAS GREETINGS
TO ALL OUR YOUNGER VIEWERS,
AND TO THEIR DOGS.

TO JODIE, AGE 9, AND PICKLE
HAPPY CHRISTMAS FROM PAGE 388.
WE DID GET YOUR FAX.
```

| Standing | Left out | Plain | Kind |
|---|---|---|---|
| Close | Jodie waited for the page, then fell asleep on the settee with the fax paper in her hand. | Jodie went to bed at one minute past midnight, satisfied with the official position. | Jodie screamed, apparently, and was in bed inside a minute. Her mum would like a word, but a friendly one. |
| Civil | Jodie's one Christmas fax did not go out. She has told Pickle the telly was busy. | Pickle's greeting ran between the tide times and a carol service. Jodie read it out to him. | Pickle barked when the page changed. Jodie says that proves he can read. |
| Quiet | Jodie stayed up for the page. There was nothing on it for her. She went to bed without being told. | Jodie decided "younger viewers" meant her. Her mum did not correct her. | Jodie has cut the page number out of the Radio Times and stuck it on the fax machine. |

### Irene

**Close.** Answerphone: Irene, 3 a.m.

> It's Irene. Pauline's coming for her dinner tomorrow and bringing her brother, who I've not met and who is apparently a big eater. So. Do the dumplings for four. I know what I said. Don't say anything.

**Civil.** Answerphone: Irene, 3 a.m.

> It's Irene. Page 389 has a Christmas dinner that serves eight. Eight. Do one plate. A proper one, not a sandwich. Some of us will be having it at the proper time regardless.

**Quiet.** Answerphone: 3 a.m., no message.

> A wireless playing carols, a long way from the receiver. Nobody speaks. It goes on until the tape runs out.

Close. Plain, "Just the recipe". Kind, "And a word for her":

```page
DUMPLINGS, SERVES FOUR
6 OZ FLOUR, 3 OZ SUET, PINCH SALT.
SIMMER 20 MINUTES. DO NOT PEEK.

DUMPLINGS, SERVES FOUR AGAIN
6 OZ FLOUR, 3 OZ SUET, PINCH SALT.
LAY THE BIG TABLE, IRENE.
```

Civil and quiet share the plain wording, "One plate, done properly". Kind for civil, "Leave room for a knock". Kind for quiet, "Answer the carols":

```page
CHRISTMAS DINNER FOR ONE
ONE CHICKEN LEG, TWO ROAST POTATOES,
SPROUTS TO TASTE. PLENTY OF GRAVY.

CHRISTMAS DINNER FOR ONE, OR TWO
IT STRETCHES IF SOMEBODY KNOCKS.
PEEL AN EXTRA POTATO IN CASE.

TO THE CALLER AT 3 A.M.
HAPPY CHRISTMAS. WE HEARD THE CAROLS.
RING AGAIN. SOMEBODY IS HERE.
```

| Standing | Left out | Plain | Kind |
|---|---|---|---|
| Close | Irene did it from memory, for four. She says she didn't need the page. She had it on anyway. | Four at Irene's table, counting the brother twice. Nothing left over. | Irene laid the big table. Pauline's brother had thirds and asked if she'd ever thought of doing it for a living. |
| Civil | Irene had a sandwich at the proper time, with the telly on page 389 out of spite. | One plate, done properly, at one o'clock sharp. Irene ate it in her good cardigan. | Irene peeled the extra potato. At ten to one Pauline from next door knocked to borrow a tin opener, and stayed for the Queen. |
| Quiet | The tape ran out during the second verse. Nobody rang on Christmas night. | Somebody had a proper dinner for one. We don't know who. That is how the page usually works. | 3 a.m., Boxing Day. "It's Irene," said the answerphone, as if we might have forgotten. "Happy Christmas, then." |

### Box 41

**Close.** Letter: Box 41.

> She has asked me to Christmas dinner at Harbour Street. I said yes and have regretted it hourly. I'm told one brings something. I have a bottle of sherry and no idea whether she drinks. Is there a way to ask on the page without looking as if I'm asking?

**Civil.** Letter: Box 41.

> The notices are all greetings tonight. To Mum, to Nan, to all at number 9. Mine would have to say "to whoever reads Box 41". I can't tell if that's a greeting or a small ad. Print it whichever way you think.

**Quiet.** Notices desk: slip for Box 41.

> BOX 41. No copy. Someone rang the notices desk to ask if this box was still going. A woman. She wouldn't leave a name either.

Close. Plain, "Without asking". Kind, "Ask":

```page
BOX 41
LOOKING FORWARD TO TOMORROW.
WILL BRING SHERRY UNLESS ADVISED.

BOX 41 TO HARBOUR STREET
SWEET OR DRY? REPLY BY ANY MEANS.
I WILL BE AWAKE. I USUALLY AM.
```

Civil. Plain, "A small ad". Kind, "A greeting":

```page
BOX 41
SEASON'S GREETINGS TO ALL READERS
OF THIS BOX. BOTH OF YOU.

BOX 41
HAPPY CHRISTMAS, WHOEVER READS THIS.
I WOULD HAVE LIKED TO KNOW YOUR NAME.
```

Quiet. Plain, "Keep the box open". Kind, "Pass it on":

```page
BOX 41
THIS BOX REMAINS OPEN.
REPLIES WILL BE FORWARDED.

BOX 41
SOMEBODY ASKED AFTER YOU.
HAPPY CHRISTMAS FROM THE NIGHT DESK.
```

| Standing | Left out | Plain | Kind |
|---|---|---|---|
| Close | He took the sherry, and a box of dates to be safe. She doesn't drink. They ate the dates. | No advice was received. He took the sherry. She doesn't drink, and has put it by for visitors, meaning him. | A fax at ten past midnight, one line: "Neither. Bring the crossword." |
| Civil | The notices were all for Mum and Nan and number 9. Box 41 read every one of them. | A card arrived addressed to "Box 41, Both Of Us". It is from Harbour Street. There was no name in it either. | A card came from Harbour Street on Boxing Day, by hand. It says: "Joyce. Now you." |
| Quiet | The woman who rang about Box 41 did not ring again. | The notice ran. Nothing was forwarded, because nothing came. | A letter for the night desk, two lines: "Who asked? Tell them the box is thinking about it." |

## Night 5: Saturday 31 December 1994, New Year's Eve

The closure goes on the page for the first time, or it does not. Jodie is not on the desk.

Maureen, handing over:

> Head office have sent a fax. Four pages to say one sentence. It's the date. Don't look at me, I've known since October. And the little girl's mum has found the phone bill, so that's her off till it's paid.

Maureen, in the morning, whatever you did:

> It says all pages. It doesn't mean 888. Somebody still has to type the subtitles.

Picture: nobody has asked for one. If the notice is on the page and you draw, head office's line is the picture line.

### Head office

Fax from Regional Services, 4 pages including cover.

> FAO NIGHT DESK. Broadcast the attached tonight, top of page, unaltered. "Northlight Text will cease transmission at closedown on Saturday 25 March 1995. Viewers are thanked for their custom." D. Tranter, Presentation. In the margin, Maureen: "Custom. Like we're a butcher's."

First wording, "Unaltered, as instructed". Second, "In our own words":

```page
SERVICE NOTICE
NORTHLIGHT TEXT WILL CEASE AT
CLOSEDOWN ON SATURDAY 25 MARCH 1995.

A NOTICE ABOUT THIS PAGE
WE CLOSE FOR GOOD ON 25 MARCH.
UNTIL THEN, SOMEBODY IS HERE.
```

| What you did | Morning |
|---|---|
| Left it out | Head office rang at nine to ask why the notice did not run. Maureen said the fax must have jammed. It is a very reliable fax. |
| As instructed, top of the page | Head office confirmed the notice ran as instructed. Fourteen viewers rang to ask if it was a joke. |
| As instructed, second story | Head office noted that the notice was not at the top of the page. A memo will follow. It has not followed. |
| In our own words, either place | Head office wants to know who authorised "somebody is here". Twenty-two viewers rang, mostly to check. |
| On the page, with a picture | Head office has asked why an official notice went out with a drawing under it. Maureen has asked for the question in writing. |

Running it either way sets `notice_ran`.

### Irene

**Close.** Answerphone: Irene, 3 a.m.

> It's Irene. Pauline says you're closing. I said they'd have told us. Then I thought, why would they. Anyway. She wants to stop up for the bells and I've nothing in. What can you make at midnight out of a cupboard?

**Civil.** Answerphone: Irene, 3 a.m.

> It's Irene. I see you're finishing. It was in the Gazette, I didn't need a television to tell me. Who's going to do the recipes? I'm not asking for me. I know mine. I'm asking in general.

**Quiet.** Answerphone: 3 a.m.

> A voice at last, a long way from the receiver: "I see they're shutting you." Then the line goes. It is the first thing she has said in weeks.

Close. Plain, "From the cupboard". Kind, "For the two of them":

```page
MIDNIGHT SUPPER FROM THE CUPBOARD
CHEESE ON TOAST. MUSTARD IF ANY.
GRILL UNTIL IT BUBBLES. SERVES TWO.

FOR IRENE AND PAULINE AT MIDNIGHT
CHEESE ON TOAST, ON THE GOOD PLATES.
HAPPY NEW YEAR FROM THE NIGHT DESK.
```

Civil and quiet share the plain wording, "Answer in general". Kind for civil, "Ask her". Kind for quiet, "Answer her":

```page
RECIPES: A NOTE
PAGE 389 CONTINUES UNTIL 25 MARCH.
CORRECTIONS WELCOME AS EVER.

RECIPES: A REQUEST
WE HAVE UNTIL 25 MARCH. SEND US YOURS
AND WE WILL PRINT IT. YES, IRENE.

TO THE CALLER AT 3 A.M.
YES. 25 MARCH. THERE IS STILL TIME
TO TELL US WHAT ELSE WE GOT WRONG.
```

| Standing | Left out | Plain | Kind |
|---|---|---|---|
| Close | They saw the new year in with a tin of Pauline's peaches. Irene says she has had worse. | Cheese on toast at midnight, for two. Pauline did the mustard. There was too much mustard. | Irene got the good plates down for cheese on toast. She says you'll have her using the front room next. |
| Civil | Irene's question went unanswered. She says that's an answer. | Irene read the note twice and rang to correct "as ever". It has been three weeks. | Four recipes arrived by second post. Three are from Irene. One is for dumplings and is, she says, the right one. |
| Quiet | Nobody rang at 3 a.m. on New Year's Day. Most people had somewhere to be. | The note ran. The tape was blank. | A long message at 3 a.m., beginning "Right. Page 389, the scones." She was still going when the tape ran out. |

### Box 41

**Close.** Letter: Box 41.

> Joyce stops up for the bells. I go to bed at ten. Neither of us has mentioned it. She's asked me to her sister's tonight and I've said I'll see. If I'm not there by midnight I'd like her to know it isn't her. It's the sister. I gather there's dancing.

**Civil.** Letter: Box 41.

> I see the service ends on 25 March, which is when my box runs out, so nobody owes anybody. That's twelve weeks of small ads. I don't want to waste them on the old wording. What does a man put when he has a deadline?

**Quiet.** Notices desk: slip for Box 41.

> BOX 41. No copy. We wrote to all box holders about the closure. His came back "not known at this address". He gave us the wrong house number. On purpose, Maureen thinks.

Close. Plain, "His apologies". Kind, "Get him there":

```page
BOX 41
HAPPY NEW YEAR TO HARBOUR STREET.
APOLOGIES IF I AM NOT THERE.

BOX 41 TO JOYCE
I DO NOT DANCE. I WILL COME ANYWAY.
KEEP ME A CHAIR BY THE WALL.
```

Civil. Plain, "The facts and the deadline". Kind, "Vouch for him":

```page
BOX 41
GENT, 50S, QUIET HABITS.
THIS BOX CLOSES 25 MARCH.

BOX 41
12 WEEKS LEFT AND NOTHING TO LOSE.
HE IS NICER THAN HIS ADVERT.
```

Quiet. Plain, "Official". Kind, "No hurry":

```page
BOX 41
WILL THE HOLDER OF THIS BOX
PLEASE CONTACT THE NOTICES DESK.

BOX 41
WE CLOSE ON 25 MARCH. YOU NEED NOT.
WRITE WHEN YOU ARE READY.
```

| Standing | Left out | Plain | Kind |
|---|---|---|---|
| Close | He stayed in. She rang at five past twelve, and he was awake after all. | Joyce read the apology on her sister's television at eleven and went round to fetch him herself. | He had the chair by the wall until ten to twelve. Then, by all accounts, he did not. |
| Civil | Eleven weeks of small ads left, now. He is counting too. | One reply, from an insurance salesman, about the deadline. | A note from Harbour Street: "Prove it. Library, Thursday, reference section. I'll be the one with the pen." |
| Quiet | The returned letter is in Maureen's drawer with the others. | Nobody contacted the notices desk. That was always the likeliest result of asking. | A postcard, no address: "Noted." Maureen says it is the longest thing he has ever told us. |

## Night 6: Tuesday 14 February 1995

Six weeks on. Lonely hearts has overflowed onto 388. Irene does not write. Her neighbour does.

Maureen, handing over:

> Six weeks. You've missed nothing, it was all tide tables. Tonight page 390 has burst, so I've put the overflow on yours. And I've said yes to the subtitles. Don't make a face.

Picture: Jodie. Prompt, if her story is on the page:

```line
DRAW A HEART IN THE BOX. A BIG ONE:
```

### Jodie

**Close.** Fax from Jodie, age 9.

> This is a SECRET. Can you put my mum on the lonely page? She is 34 and nice and has her own hoover. She can do a wheelie. Do NOT put our number or she will know it was me. Can there be a heart? A big one.

**Civil.** Fax from Jodie, age 9.

> It is Valentines and Pickle has not got one. I made him a card but he ate it. Can he have one on the telly from a secret admirer? It is me but don't say. Can there be a heart?

**Quiet.** Letter from Jodie's mum.

> She watches the subtitles page now. She says at least that one says what people mean. I thought you'd want to know you have a critic. It's Valentine's and she's nine. If there's a spare line, a dog called Pickle would like remembering to his public.

Close. Plain, "Tone it down". Kind, "Jodie's version":

```page
BOX 52
LADY, 34, CHEERFUL, HOUSE-PROUD.
REPLIES VIA THIS PAGE.

MY MUM
SHE IS 34 AND NICE. OWN HOOVER.
CAN DO A WHEELIE. ASK FOR JODIE.
```

Civil and quiet share the plain wording, "From an admirer". Kind for civil, "Nearly give it away". Kind for quiet, "Answer the critic":

```page
VALENTINE GREETINGS
TO PICKLE, A SMALL BROWN DOG.
FROM AN ADMIRER.

TO PICKLE, WHO ATE HIS CARD
YOU ARE THE BEST DOG IN THE NORTH.
GUESS WHO. NOT JODIE.

TO OUR CRITIC, AGE 9
YOU WERE RIGHT ABOUT US. SORRY.
LOVE TO PICKLE FROM PAGE 388.
```

| Standing | Left out | Plain | Plain with a picture | Kind |
|---|---|---|---|---|
| Close | The advert for Jodie's mum did not run. Jodie's mum will never know how close it was. | Three replies for Box 52. Jodie's mum opened one, laughed, and asked who on earth is paying for a box. | A big heart under a small advert. Jodie's mum says she knew at once whose idea the heart was, and kept the page on. | Jodie's mum saw it at ten past midnight. She rang to say she is mortified, and to ask if anyone replied. |
| Civil | No valentine for Pickle. He does not seem to have noticed. Jodie did. | Pickle's valentine ran. Jodie has told him she has no idea who sent it. | A heart with what may be ears on it. Jodie says Pickle looked at it for ages. | Jodie's mum says the dog has had more valentines than she has, and asked, not entirely joking, what the rates are. |
| Quiet | Jodie's mum did not write again. She had only wanted us to know. | Jodie's mum showed her the page. Jodie said, "They spelled Pickle right," and that was all. | A heart went out under Pickle's greeting. Jodie asked who drew it. Her mum said, "Somebody who's sorry, I think." | A fax at 7 a.m., in felt tip: "I am not a critic I am JODIE. Pickle says hello." |

### Pauline, for Irene

What you do with Pauline's letter moves Irene's standing.

**Irene close.** Letter from Pauline, next door to Irene.

> I'm Pauline, next door to Irene. She'd go spare if she knew I'd written. She's 70 tomorrow and has told everyone not to make a fuss, which means she'll be furious if nobody does. She reads your page before the paper. Could it say something? Nothing soppy.

**Irene civil.** Letter from Pauline, next door to Irene.

> I'm Pauline. I live next door to Irene, who rings you. Her light's on till all hours and so is mine. I've started leaving my curtains open so she can see I'm up. She's not a woman you knock on without a reason. Could your page give me one?

**Irene quiet.** Letter from Pauline, next door to Irene.

> You don't know me. I live next door to a lady who used to ring you. I could see your page through her nets, that blue. Lately it's been the snooker. It's not my business. But if you said something, she might put you back on.

Close. Plain, "No fuss". Kind, "A fuss":

```page
BIRTHDAY GREETINGS
TO IRENE, 70 TOMORROW.
NO FUSS, BY REQUEST.

IRENE IS 70 TOMORROW
SHE SAYS NO FUSS. THE CAKE SERVES 12.
KNOCK AT NUMBER 12 FROM 3 O'CLOCK.
```

Civil. Plain, "A general hint". Kind, "Tell her to look":

```page
TO NIGHT OWLS EVERYWHERE
IF YOUR NEIGHBOUR'S LIGHT IS ON TOO,
A WAVE COSTS NOTHING.

IRENE: LOOK OUT OF YOUR WINDOW
THE LIGHT NEXT DOOR IS ON AS WELL.
SHE HAS A KETTLE. SO HAVE YOU.
```

Quiet. Plain, "Corrections welcome". Kind, "Own up":

```page
RECIPES: A NOTE
PAGE 389 WELCOMES CORRECTIONS
FROM ALL VIEWERS, LAPSED OR NOT.

IRENE, IF YOU ARE STILL WATCHING
WE GOT THE SUET WRONG. THEN WE
DID NOT LISTEN. WE ARE STILL HERE.
```

| Irene's standing | Left out | Plain | Kind |
|---|---|---|---|
| Close | Irene turned 70 with a card from Pauline and one from the gas board. She says that was plenty. | "No fuss, by request." Irene rang at 3 a.m. to ask who requested it. She sounded pleased to have something to ring about. | Nine people knocked at number 12. Irene said it was ridiculous, counted heads, and put more water in the pan. |
| Civil | Pauline left her curtains open again. Irene has nets, and a low opinion of people who look in windows. | Several night owls waved at several neighbours. Irene was not among them. She says the page should mind its business. | Irene looked. Pauline waved. It was half past three before either of them thought to put the kettle on. |
| Quiet | Pauline says the telly next door stayed on the snooker. | A blue light came on next door at 3 a.m., Pauline says, for about a minute. | The answerphone, 3 a.m.: "It's Irene. I'd like to know who's been talking. Mind, since I'm on. Page 389. The scones." |

### Box 41

**Close.** Letter: Box 41.

> Joyce has introduced me to her sister, her chiropodist and the man at the library, each time as "Box 41". She thinks it's funny. I think it has gone on long enough. I'd like to tell her my name on the page where she found me. It's Malcolm. I've had it a long time.

**Civil.** Letter: Box 41.

> Every advert on 390 tonight is from someone tall with a good sense of humour. I've read them all. I'm five foot seven and I once laughed at a clue. I don't want to compete. Could mine just be true, tonight of all nights?

**Quiet.** Notices desk: slip for Box 41.

> BOX 41. No copy. This came for him care of us: a card, no name. "I notice when you're not there. Harbour Street." We can't forward it. The address he gave us isn't his.

Close. Plain, "Keep his cover". Kind, "Sign it":

```page
BOX 41 TO JOYCE
HAPPY VALENTINE'S DAY.
YOURS, AS EVER, BOX 41.

BOX 41 TO JOYCE
THE NAME IS MALCOLM.
I THOUGHT YOU SHOULD HEAR IT HERE.
```

Civil. Plain, "The facts". Kind, "The truth":

```page
BOX 41
GENT, 50S, 5 FT 7, SOLVENT.
VALENTINE GREETINGS TO ALL.

BOX 41
NOT TALL. NOT FUNNY. KIND, I AM TOLD.
DOES THE CROSSWORD IN PEN. WRITE?
```

Quiet. Plain, "Post waiting". Kind, "Read him the card":

```page
BOX 41
POST IS WAITING FOR THE HOLDER
OF THIS BOX. PLEASE COLLECT.

BOX 41
SOMEONE NOTICES WHEN YOU ARE AWAY.
HARBOUR STREET. THAT IS ALL WE KNOW.
```

| Standing | Left out | Plain | Kind |
|---|---|---|---|
| Close | He told her his name himself, on the step, in the rain. She said, "I know. It's on your library card." | "Yours, as ever, Box 41." Joyce has had it framed, which was not the idea, but he seems to have survived it. | Joyce rang the station at midnight and asked Maureen to say thank you to Malcolm. Maureen wrote the name down and underlined it. |
| Civil | Page 390 was all tall men tonight. Box 41 was not among them, in either sense. | Solvent turned out to be the word. Two replies, both asking how solvent. | One reply, by hand, from Harbour Street: "I'm five foot nine. You'll cope." |
| Quiet | The card is on Maureen's desk, propped against the stapler. It is still there. | Nobody collected the post. Maureen has started calling it "our valentine". | A man came to reception at nine and asked, very quietly, whether there was anything for Box 41. There was. |

### Phone call: Irene, the morning after night 6

She rings if Pauline's letter ran and Irene started the night close or civil. If she started quiet, the answerphone message in the morning is her reply. Cue: `irene_night_6`.

```text
(she was close)
Irene: Seventy. On the television. I said no fuss, and she went to the one place I'd see it.
(she was civil)
Irene: I gather I've been discussed.

- Say Pauline meant well
    Irene: I know she did. That's what's so annoying about her.
- Ask what she'll do when the page has gone
    Irene: Ring somebody else at three in the morning, I expect.
    Irene: Pauline says I can knock on the wall. I've told her she'll regret that.
```

## Night 7: Saturday 25 March 1995, the last night

The clocks go forward at 1 a.m., so the last shift is an hour short. Nobody asks for anything. What arrives is for the night desk.

### What arrives

| Standing on the last night | Jodie | Irene | Box 41 |
|---|---|---|---|
| Close | Instructions for the picture | A recipe, with a thank you | A letter, signed with his name |
| Civil | A short request for the picture | The recipe, for the record | A note to settle up |
| Quiet | Nothing | Nothing | Nothing |

Head office always sends its closing notice.

- **The picture is Jodie's.** She never takes a story slot, so nobody has to be left off for her.
- **The two story slots** are for Irene, Box 41 and head office. If all three sent something, the one you leave off the last page can be head office. If two did, both run and you only choose the order and the wording. If only head office wrote, its notice runs alone and the second slot stays black.
- **There is no plain and kind tonight.** Each story has two wordings and neither is wrong.
- **The footer.** The line that normally says what is next is yours to choose, from two.

### Maureen, handing over for the last time

In person, not on the phone. Cue: `maureen_night_7`.

```text
(at least one of the three wrote)
Maureen: Last one. I've not sorted them tonight. They're not for the page, they're for you.
Maureen: Nineteen years and nobody's ever written to the night desk. Only at it.
(nobody wrote)
Maureen: Last one. One fax, and it's head office. That's usual, for a last night.
Maureen: It doesn't mean nobody's watching. It never did.

- Ask if she'll miss it
    Maureen: I'll miss the chair. Upstairs they've got the ones that tip.
- Ask about the red switch
    Maureen: Red, count five, then the lights. Not the green. Nobody knows what the green does.
    Maureen: Don't let tonight be the night we find out.

Maureen: The clocks go forward at one, so you're done an hour early. They'll still pay you for it. I checked.
Maureen: Goodnight, love.
```

### Jodie: the picture

**Close.** Fax from Jodie, age 9, two sheets.

> HOW TO DRAW PICKLE by Jodie. 1. He is mostly a brown rectangle. 2. One white foot, front left, HIS left. 3. Ears up, it is a happy picture. 4. No buses. P.S. Mum says the telly is finishing. You can come and see him if you want.

**Civil.** Fax from Jodie, age 9.

> Mum says it is the last night. Can Pickle go on one more time? You did him before. He has one white foot, remember.

**Quiet.** Nothing arrives. The box is there all the same.

Prompts above the box, for close and for civil. Quiet has none.

```line
DRAW PICKLE. EARS UP. NO BUSES:
DRAW PICKLE IN THE BOX:
```

| Standing | You drew | You did not |
|---|---|---|
| Close | Jodie videoed the last page. She says the white foot is on the wrong side and it is the best one you have done. She has sent her address, in case you'd like to meet him. | The box under the stories stayed black. Jodie says Pickle doesn't mind, and that you probably had a lot on. |
| Civil | Pickle went out on the last page. Jodie was allowed up to see it, and waved at the telly. | Jodie stayed up for a dog who wasn't on. Her mum says she took it well, which is its own kind of news. |
| Quiet | Nobody asked for a picture and you drew one anyway. In a house with a fax machine, a girl who had stopped watching was told about it at breakfast. | Jodie was asleep by nine, with Pickle on her feet. Neither of them knows the page has gone. |

### Irene

**Close.** Answerphone: Irene, 11 p.m.

> It's Irene. Get a pencil. Last one, so do it properly. Dumplings. And where it says serves, put: however many turn up. There were five of us Sunday. Then put thank you at the bottom, to whoever sits there. If there isn't room for both, keep the suet.

There is not room for both. First wording, "Keep the suet". Second, "Keep the thank you":

```page
IRENE'S DUMPLINGS
2 OZ FLOUR AND 1 OZ SUET EACH.
SERVES HOWEVER MANY TURN UP.

IRENE'S DUMPLINGS
SERVES HOWEVER MANY TURN UP.
THANK YOU, NIGHT DESK. FROM IRENE.
```

**Civil.** Answerphone: Irene, 11 p.m.

> It's Irene. Last night, then. I don't want anything. Put the dumplings out once more, the right ones, so it's on the record. Serves four. Some people have four.

First wording, "For the record". Second, "With her advice":

```page
DUMPLINGS: THE FINAL VERSION
6 OZ FLOUR, 3 OZ SUET, PINCH SALT.
SERVES FOUR.

DUMPLINGS: THE FINAL VERSION
6 OZ FLOUR, 3 OZ SUET. SERVES FOUR,
OR ONE, FOUR TIMES. IRENE'S ADVICE.
```

**Quiet.** Nothing arrives.

| Standing | First wording | Second wording | Left off the page |
|---|---|---|---|
| Close | Irene rang at nine, in daylight, for the first time. "You cut the thank you. Good. The suet's right." Then: "There's five of us Sunday. Six if you're coming." | A recipe went out with no quantities in it. Irene says it's the first one you've got right. Sunday, she says. One o'clock. Number 12. | Irene's last recipe did not go out. She has written it on a card and put it through Pauline's door, and one through ours. |
| Civil | The right recipe is on the record. Irene watched it go out and switched off before the caption. | "Or one, four times." Irene rang to say she never said that. Then she said she might have. | The dumplings did not make the last page. The wrong recipe will be the one that's remembered, Irene says. She remembers it. |
| Quiet | At 3 a.m. the phone rang in the empty office, eleven times. The answerphone went with the desk on Friday. | (same line) | (same line) |

### Box 41

**Close.** Letter, signed.

> Dear Night Desk. Please close Box 41. I shan't be needing it. Joyce has set you a clue by way of thanks. She says you'll get it, and if you don't I'm not to tell you. "What you kept us (7)." Yours, Malcolm.

First wording, "Close the box". Second, "Print the clue":

```page
BOX 41 IS NOW CLOSED
THE HOLDER NO LONGER SEEKS.
HE THANKS ALL WHO READ IT.

BOX 41 WAS MALCOLM
JOYCE HAS SET THE NIGHT DESK A CLUE:
WHAT YOU KEPT US. 7 LETTERS.
```

**Civil.** Letter: Box 41.

> The box and the service run out together tonight, so this is by way of settling up. I never did find out who reads it. If it was only you, thank you. That's more than I expected.

First wording, "Close it with thanks". Second, "Leave a forwarding address":

```page
BOX 41
THIS BOX CLOSES TONIGHT.
THANK YOU TO THOSE WHO READ IT.

BOX 41
THE BOX CLOSES TONIGHT. I DO NOT.
REFERENCE LIBRARY, THURSDAYS.
```

**Quiet.** Nothing arrives.

| Standing | First wording | Second wording | Left off the page |
|---|---|---|---|
| Close | Box 41 closed in good order. Malcolm and Joyce watched it go from her settee, and then did the crossword. | Seven letters. Malcolm and Joyce watched until the caption. Nobody rang in with the answer. Everybody had it. | Box 41 was not on the last page. Malcolm says that's all right. He has somewhere else to be read now. |
| Civil | Box 41 closed with thanks. One reader rang to say she was one of them. She left a number this time. | A card to the station, sent on: "I know where the reference section is. I'll bring a pen." | Box 41 lapsed at midnight without a notice. He had rather expected that. |
| Quiet | Box 41 ran out at midnight with nothing in it. We never did learn his name. | (same line) | (same line) |

The answer to Joyce's clue is COMPANY. It is never printed.

### Head office

Fax from Regional Services, 6 pages including cover.

> FAO NIGHT DESK. At closedown transmit the attached, top of page, unaltered. Then power down the caption generator by the RED switch, not the green. Leave your pass at reception. D. Tranter. In the margin, Maureen: "Six pages this time."

First wording, "Unaltered, as instructed". Second, "In our own words":

```page
SERVICE NOTICE
NORTHLIGHT TEXT HAS NOW CEASED.
VIEWERS ARE THANKED FOR THEIR CUSTOM.

PAGE 388
THAT IS ALL FROM THE NIGHT DESK.
THANK YOU FOR WRITING IN.
```

### The footer

Two to choose from: Maureen's, typed out and taped to the monitor, or your own.

```line
NORTHLIGHT TEXT IS NOW CLOSING DOWN.
NEXT: NOTHING. GOODNIGHT.
```

### The last morning

Three lines first, one each for Jodie, Irene and Box 41, from the tables above. Then the closing lines, in this order.

1. Head office.

| What you did with the notice | Line |
|---|---|
| Left it off | Head office's closing notice did not run. A memo will follow, addressed to a desk that isn't there. |
| As instructed | Head office confirmed that the closing notice ran as instructed. It was the last thing they ever confirmed to this desk. |
| In our own words | Head office asked who authorised "thank you for writing in". Maureen said she would look into it, from upstairs, in her own time. |

2. If `driver_ran`: The driver of the number 6 rang reception to say the late bus has gone and now so have you, and he'd have liked to give you a lift home. He still didn't leave a name.

3. The count, by how many of the three sent something.

| How many wrote | Line |
|---|---|
| Three | Three people wrote to the night desk on its last night. Maureen says the previous record was none. |
| Two | Two people wrote to the night desk on its last night. Maureen says the previous record was none. |
| One | One person wrote to the night desk on its last night. Maureen says the previous record was none. |
| None | Nobody wrote to the night desk on its last night. Maureen says that's the usual number, and that it never meant nobody was watching. |

4. Maureen's note, on the monitor: "Red switch. Not the green. I start upstairs Monday, page 888. If anybody says anything worth reading, I'll type it. M."

5. At one o'clock it became two o'clock. The hour in between is the one you would have worked.

## Decisions

### Decided, 14 December 2026

Decisions 1 to 3 are in the code for nights 1 and 2, and so is decision 9's flag. Decisions 5 to 8 are not built yet.

1. **Drawing.** One person a night has a use for a picture. A picture does the same job as the kind wording and no more, and on night 5 it annoys head office. The rule holds from night 1. Built: a prompt line above the box in night mode, the night 1 change set out under "Nights 1 and 2", and the kind line taking precedence over the picture line on night 2.

2. **Warmth.** The three standings replace the 0 to 5 number. They decide what each person sends and what arrives on the last night. Phone calls change nothing and are there to be listened to. Built: a standing for each person in `GameState` in place of `warmth`, and `add_warmth` taken out of Irene's call.

3. **Irene's cue.** The existing call is renamed `irene_night_1` and stays after night 1. The new cues are `irene_night_3`, `maureen_night_4`, `irene_night_6` and `maureen_night_7`. Built: the rename in `dialogue/irene.dialogue`, `scripts/night.gd` and `scripts/main.gd`.

5. **Quiet people.** You can put something on the page for someone who did not ask: a correction a week late, a note to the caller at 3 a.m., Box 41's old advert. It is the only way back for a quiet person, and the night desk starting to write its own copy is where ending B begins. To build: a quiet person's card on the desk is the letter, slip or answerphone message about them, with two wordings like anyone else's.

6. **The night 4 rota.** The regular with the lowest standing rests. If two are level, Box 41 rests before Irene, and Irene before Jodie. So the player can see who is missing, Maureen's note ends by naming them. To build: the last line of her note, from the table under night 4.

7. **Night 7.** All three habits break: the picture is Jodie's whole contribution, a page can carry one story, and the footer is a choice. To build: each night says how many story slots it has, one or two, who the picture belongs to, separately from the slots, and whether the footer is chosen. `night.gd` reads those in place of assuming exactly two picks. Night 7 is built last.

8. **The test.** Each night is tested on its own: all 27 combinations of standing, every set of flags that night reads, every pick and wording, with and without a picture. A reachability check makes sure every standing a night expects can come out of the night before. A few whole playthroughs run end to end, for example all kind, all plain and all left out. "Exactly three lines of news" is loosened for night 7 only. Decision 9 keeps night 3 inside this.

9. **Night 3 reads only standings and flags.** Box 41's civil message on night 3 has two versions, depending on whether Joyce has written yet. A fourth flag, `joyce_wrote`, carries that from night 2, so night 3 never reads night 2's picks. From night 4 only the standing counts, which is why the civil messages from night 4 on never say whether she has. Built: `NightTwo.joyce_wrote()`, set as a flag after night 2's morning in `scripts/night.gd`.

### Decided, 19 December 2026

Nothing is open now. None of these four changes the code.

4. **Order.** No new rule. The top of the page matters on night 1, and after that only for head office on night 5. Christmas Eve stays as written. If the top slot should matter more that night, it is better said in Maureen's note than hidden in a rule.

10. **Nights 1 and 2.** Not rewritten now. Look again once nights 4 to 7 are built and played through. Pauline, Joyce and the driver are already there without their names: "a woman next door who eats out of tins", "the crossword lady" and "a bus man". "Start again from night 1" at the end of night 2 was only a button, and the night table (pull request 9) replaces it with "Start night 3". The 3 oz of suet in night 1's correction agrees with "serves four" from night 4 on. What does not agree is the scaling: 2 oz flour and 1 oz suet each (night 1 "for one", night 7 "each") would make 8 oz and 4 oz for four, not 6 oz and 3 oz. Left as it is for now, to be looked at with the rewrite.

11. **Message length.** The messages stay as written. The longest is 278 characters (the driver on night 4, when thanked). On 19 December the 274-character letter from Jodie's mum on night 3 fitted on the desk at the smallest game size, 640 by 360, with about 15 pixels to spare. When each night is built, its test lays out every set of cards that can arrive together at 640 by 360 and fails if the button under them goes off the screen. Still to see on the tablet and a phone.

12. **Facts.** All checked on 19 December 2026.
    - Every date on the page falls on the weekday given, worked out by script: Saturday 10, Sunday 11, and Saturdays 17, 24 and 31 December 1994; Tuesday 14 February and Saturday 25 March 1995.
    - British Summer Time began at 1 a.m. GMT on Sunday 26 March 1995, by the Summer Time Order 1994 (SI 1994/2798).
    - Subtitles were on page 888 by 1995: BBC Two's idents from 1991 to 2001 carried an "888" for subtitles. Before that they were on 170, 270 and 199. No source found gives the year 888 was adopted.
