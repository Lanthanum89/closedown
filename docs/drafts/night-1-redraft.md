# Night 1, redrafted

Draft, 19 December 2026. For comparison with night 1 as built in `scripts/night_one.gd`. Nothing in the game has changed.

## What this draft changes

- **Three voices, not one.** Jodie is bossy and funny, Irene is prickly, and Box 41 is dry about himself. They used to all sound gently sad.
- **Nobody explains their own feelings.** Irene's "Some of us haven't" becomes "Well." Box 41 no longer says "I don't suppose anyone reads these". He keeps paying for the box, and that says it for him.
- **The kind wording can cost something.** Writing Irene's recipe for one reads as pity, and she says so. Printing what Box 41 told you means printing something he told you in confidence. Jodie's is the one where her own words are simply better. Her fax holds the clue that finds Pickle.
- **The labels describe an action, not a virtue.** "Print what Jodie wrote", not "Use Jodie's own words". Each label names what you do, so none of them reads as the kind option.
- **The mornings show why things happened, and they don't always resolve.** "Small and brown describes half the dogs in town" replaces "A notice with no picture is easy to miss".
- **Maureen hands over on night 1.** She sets up the job, the two slots and the closure in three lines.

The fax ids, wording ids and Pickle's four states are the same as now, so the code and tests would take this text as it is. Every page line has been checked by script against the 38-character limit.

## Maureen's handover

Today night 1 has none. Setting `HEADING` and `HANDOVER` in `night_one.gd` is enough to show one.

**Heading:** SATURDAY 10 DECEMBER 1994

> **Now:** no handover.
>
> **Draft:** "You're the new nights. Two slots on 388, and there's always three in the tray, so somebody waits. They're shutting us in March. Don't get fond of anyone."

## Jodie

**From:** Fax from Jodie, age 9

> **Now:** PLEASE can you put my dog on the telly. He is called Pickle. He is small and brown and he is scared of buses. He went by the bus depot.
>
> **Draft:** THIS IS URGENT. My dog Pickle has run off. He is small and brown and he HATES buses so do not chase him near buses. He bit a bus once. Not hard. Please put him on now not tomorrow.

| | Now | Draft |
|---|---|---|
| Plain label | Keep it to the facts | Write it as a notice |
| Plain page | LOST DOG / Small, brown, answers to Pickle. / Seen at bus depot. Ring 41 7706. | LOST DOG / Small, brown, answers to Pickle. / Last seen by bus depot. Ring 41 7706. |
| Kind label | Use Jodie's own words | Print what Jodie wrote |
| Kind page | HAVE YOU SEEN PICKLE? / He is small and scared of buses. / Please ring Jodie on 41 7706. | PICKLE HAS RUN OFF (URGENT) / He hates buses. Do not chase him. / He bit one once. Not hard. 41 7706 |

The picture prompt stays as it is: DRAW PICKLE IN THE BOX:

**Mornings**

| Pickle | Now | Draft |
|---|---|---|
| Ignored | Jodie watched every page until closedown, waiting for Pickle. He is still out. | Jodie watched the page until closedown, then the test card, then the blank screen. Pickle is still out. |
| Home, her words | A bus driver read Jodie's words at 1 a.m. and looked under the bench. Pickle is home. | A bus driver read that Pickle hates buses. A dog like that hides where buses can't go. He was under the depot bench. |
| Home, picture | A bus driver saw your picture at 1 a.m. and looked under the bench. Pickle is home. | A driver on the last bus saw your picture, then saw it again under the depot bench. Pickle is home. |
| Lead | Someone rang Jodie about a brown dog by the canal. She is going to look after school. | A man rang about a brown dog by the canal, growling at the number 6. Jodie is going after school. |
| Missing | Nobody rang about Pickle. A notice with no picture is easy to miss. | Nobody rang about Pickle. Small and brown describes half the dogs in town. |

## Irene

**From:** Answerphone: Irene, 3 a.m.

> **Now:** Your dumpling recipe is wrong, it wants less suet. And it says serves four. Who has four at the table? Some of us haven't.
>
> **Draft:** This is Irene. Your dumplings want three ounces of suet, not four. I've made them since 1952, I would know. And it says serves four. (A pause.) Well. That's all.

| | Now | Draft |
|---|---|---|
| Plain label | Just fix the suet | Correct the suet |
| Plain page | DUMPLINGS: A CORRECTION / For 4 oz suet please read 3 oz. / Our apologies. Serves four. | DUMPLINGS: A CORRECTION / For 4 oz suet please read 3 oz. / With thanks to a reader since 1952. |
| Kind label | Rewrite it for one | Rewrite it for one |
| Kind page | DUMPLINGS FOR ONE / 2 oz flour, 1 oz suet, pinch salt. / Because some suppers are for one. | DUMPLINGS FOR ONE / 2 oz flour, 1 oz suet, pinch salt. / Some suppers are for one. |

Now the plain wording has some warmth of its own ("a reader since 1952"), and the kind one carries a risk.

**Mornings**

| Recipe | Now | Draft |
|---|---|---|
| Left out | Irene sat up for her correction. It never came. | Irene rang again at 3 a.m. She said "Three ounces," and put the phone down. |
| Corrected | The suet is right now. It still serves four. | The suet is right now. Irene made four out of habit. Three are in the fridge. |
| For one | Irene made the dumplings. There was no waste, and she noticed that. | Irene rang at 3 a.m. to say she is not a charity case. At 3.40 she rang again. "They were right, mind." |

**Her call, first line** (`irene_night_1`, the rest unchanged)

| Recipe | Now | Draft |
|---|---|---|
| For one | You halved the suet. Somebody's been listening. | Dumplings for one. I know what you were doing, and I'll thank you not to. |
| Corrected | Still serves four, I see. | Still serves four, I see. |

## Box 41

**From:** Letter: Box 41, lonely hearts

> **Now:** Same advert as last month, please. 'Fun loving gent, 50s, own car, seeks lively lady.' I don't suppose anyone reads these.
>
> **Draft:** Same advert as last month, please, and the month before. Postal order enclosed. Between us, the car fails its MOT in January, and I'm not sure I've ever been fun loving.

| | Now | Draft |
|---|---|---|
| Plain label | Print it as he sent it | Run it as sent |
| Plain page | BOX 41 / Fun loving gent, 50s, own car, / seeks lively lady. | BOX 41 / Fun loving gent, 50s, own car, / seeks lively lady. |
| Kind label | Make it sound like him | Use what he told you |
| Kind page | BOX 41 / Quiet man, 50s. Good at crosswords. / Would like someone to tell. | BOX 41 / Quiet man, 50s. Car on its last legs. / Does the crossword in pen. Write? |

**Mornings**

| Advert | Now | Draft |
|---|---|---|
| Left out | Box 41 checked page 390, then turned the television off early. | Box 41's advert didn't run. His postal order was cashed anyway. |
| As sent | No replies for Box 41. He says he expected that. | No replies for Box 41. He'll send the postal order again in January. |
| His words | A woman in Harbour Street wrote down 'Box 41'. She likes crosswords too. | Box 41 rang to say that was told in confidence. Then he asked if anyone had written. Harbour Street had. |

## If this went in

- **Night 2 needs one fact changed.** On the "as sent" path Box 41 says he sold the car in June. Under this draft the car is failing its MOT, so the line should be "The car failed its MOT. Could you take that bit out?"
- **Night 2 Irene, "for one" path.** "I made it for one. It was all right." still works. It reads better coming after she has been cross about it.
- **Night 2 is still placeholder,** so it would need the same pass to match.
- **Tests.** `tests/story_test.gd` checks page widths and that each morning has three lines. This draft fits both. The morning lines are longer than now, so they need checking on screen at 640 by 360.
