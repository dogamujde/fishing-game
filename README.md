# The Codfather

## Summary

The Codfather is a cozy 2D fishing adventure where every cast brings the player one step closer to becoming a master angler. Inspired by Fisch on Roblox and How to Fish, the game uses a top-down pixel art style similar to the classic 2D Pokémon games. The player starts as a beginner in a small starter area with a basic rod and access to calm waters full of simple, easy-to-catch fish. Each catch earns experience, and every fish fights back once it lands, so the player battles each catch for even more experience. Leveling up unlocks a new world, and every new area introduces more challenging fish with unique behaviors that demand better timing and patience to reel in and defeat. The core experience is a satisfying loop of exploring, fishing, and fighting, so players always feel themselves progressing from catching small fry to battling the Codfather, a legendary boss fish. The hook is simple. Every fish you catch makes the next, harder catch possible.

## Project Resources

[Web-playable version of our game](https://dhruv123321.itch.io/the-codfather)  

[Trailer](https://youtube.com)  

[Press Kit](https://github.com/dogamujde/fishing-game/blob/main/PRESSKIT.md)

[Proposal](https://docs.google.com/document/d/1Vo3jfIn40iUUgzy_OdEoX_dRGTt4u87O5IIyiQ03Peo/edit?tab=t.0#heading=h.m7k4pgdsz19u)

## Gameplay Explanation ##

**In this section, explain how the game should be played. Treat this as a manual within a game. Explaining the button mappings and the most optimal gameplay strategy is encouraged.**


**Add it here if you did work that should be factored into your grade but does not fit easily into the proscribed roles! Please include links to resources and descriptions of game-related material that does not fit into roles here.**

# External Code, Ideas, and Structure #

If your project contains code that: 1) your team did not write, and 2) does not fit cleanly into a role, please document it in this section. Please include the author of the code, where to find the code, and note which scripts, folders, or other files that comprise the external contribution. Additionally, include the license for the external code that permits you to use it. You do not need to include the license for code provided by the instruction team.

If you used tutorials or other intellectual guidance to create aspects of your project, include reference to that information as well.

# Team Member Contributions

## Team Member: Dhruv Sharma

**GitHub Username:** dvsharma123

### Main Role

**Technical Producer.** I coordinated the group's process and tools. I established the branch and pull request process, assigned task lists and deadlines via Discord, reviewed and merged 26 of our 30 pull requests, and fixed our merge conflicts. I created the GitHub Actions workflow that tests every pull request and pushes main to itch.io, and I made the itch.io page, the festival slide, and this README. As a part of our plan, I identified "knowing when to stop" as the greatest risk in terms of adding more complexity to the project, and therefore limited the scope of the game to just one new world with the boss.

### Sub-Role

**Accessibility Engineering.** I built the accessibility menu that lists every control ([f93c5b2](https://github.com/dogamujde/fishing-game/commit/f93c5b24448efdb755a57098a2256acfbe7cf89e)). It opens with Esc or the title screen's Settings button and has a Close button for mouse players ([PR #29](https://github.com/dogamujde/fishing-game/pull/29)). I also added Reduce motion, which turns off every screen shake in the game, along with attack warnings that don't rely on color and tutorial tips that pause the game while they're open.

### Contributions outside of roles
The game needed its systems connected early, so I also built work that falls under other roles.

- **Worlds.** I set the 320 × 180 resolution with integer scaling ([893a53e](https://github.com/dogamujde/fishing-game/commit/893a53e82cee7c517e958416c04a8f2613ffbed7)), built the starter area and its fishing spots ([a419b20](https://github.com/dogamujde/fishing-game/commit/a419b20398855c105e62bf998d567e187161588c)), and painted the new world ([adc0e39](https://github.com/dogamujde/fishing-game/commit/adc0e396cf26e28a0e04c8840deed60561a65528)).
- **XP and the core loop.** I built the XP and level system ([574c85c](https://github.com/dogamujde/fishing-game/commit/574c85cc746bd208c4766141e9ec4ec5a20e7b39)) and the flow from a catch into a fight and back to the map ([a3c025e](https://github.com/dogamujde/fishing-game/commit/a3c025e1afe4acf33753035c3a233466ce274499)).
- **Progression.** I made Doga's gate move the player between worlds ([0c5f16b](https://github.com/dogamujde/fishing-game/commit/0c5f16bb8e191611cb3d224a14b1bdeb25bc8431)) and added the level 4 and 5 fences ([a66cee9](https://github.com/dogamujde/fishing-game/commit/a66cee97b30eea9a9c7b6b1a69727aedc6453ef0)).
- **Fish and boss.** I built the first fish attacks ([b4c342f](https://github.com/dogamujde/fishing-game/commit/b4c342f901007d758e7d76f2217a2f6eac5afa37)) and the BossFish class that David's boss builds on ([7f9c6f6](https://github.com/dogamujde/fishing-game/commit/7f9c6f6133a2679321361b9b2e25a6cd9dc19ba9)).
- **Text box.** I built the Pokémon-style text box and its message queue ([6456890](https://github.com/dogamujde/fishing-game/commit/6456890809604841f3732b79be1970458e1746fd)).

### Joint contributions
The fight was a group effort. Doga built the arena, the dash and the attack hitbox, I built the fight flow and the first fish attacks, Bryan added the hearts, Jason added the animations and result cards, and David built the special moves and the boss attacks. The fishing loop combines Joseph's minigame, Jason's spot markers and my hook-up and XP rewards.

____________________________________________________________________________________________________________________________________________________________________________________________________________________
### Competency Claim(1): Versioning and Team Development Mastered

**Name:** Dhruv Sharma  
**GitHub Username:** dvsharma123  
**Competency:** Versioning and Team Development  
**Relevant Game System(s):** Our Git workflow, pull request reviews, and the GitHub Actions build and itch.io deployment  

#### Claim

I am claiming Mastered in Versioning and Team Development for running our team's Git process as Technical Producer. I set up our branch and pull request workflow, reviewed and merged 26 of our 30 pull requests, and built a pipeline that checks every pull request and publishes main to itch.io.

#### Technical Approach

Godot saves scenes and resources as text, so Git can merge them without any warning even when a merge quietly overwrites someone's work, and one broken script stops the whole game. Features went on their own branches named after their owners and reached main through pull requests that were tested in Godot first. When a branch fell behind, I merged main into it and tested there, so conflicts were solved before they reached main.

To catch what a quick test misses, I added a GitHub Actions workflow ([itch.yml](https://github.com/dogamujde/fishing-game/blob/84c3a783e727c4398499554f68695af164c7a88e/.github/workflows/itch.yml)). This workflow imports the project every time, [loads every script](https://github.com/dogamujde/fishing-game/blob/84c3a783e727c4398499554f68695af164c7a88e/.github/workflows/itch.yml#L49-L75) and fails if any has an error, then exports the web build. On every push to main it also [uploads the build to itch.io](https://github.com/dogamujde/fishing-game/blob/84c3a783e727c4398499554f68695af164c7a88e/.github/workflows/itch.yml#L100-L108) labeled with the commit hash, so the playable build always matches main without anyone exporting by hand. Godot's `--check-only` flag looked like the simpler way to check scripts, but it doesn't load autoloads like GameState and reports false errors, so the check loads each script inside the full project instead.

#### Development and Iteration

A early merge of Doga's combat environment introduced conflict indicators into a scene and thus rendered the project non-functional; I addressed this issue in [PR #14](https://github.com/dogamujde/fishing-game/pull/14). After that, I tested merged branches in Godot before opening their pull requests. When my fish attacks conflicted with Bryan's hearts, I [merged main into my branch](https://github.com/dogamujde/fishing-game/commit/af90d7c1e9fe8051985e7a32796bd0d18834f696) and kept both before [PR #21](https://github.com/dogamujde/fishing-game/pull/21).

The largest problem occurred with Joseph’s minigame branch, in that when merging main, he maintained his own copies of “Bass.tres” and “Boss.tres,” and thus, merging this branch would replace Jason’s files, delete the art from both the bass and boss, and rename the boss “bass.” His second commit would delete both files, rendering the new world to no longer work. I made a fix branch from his work, [restored both files from main](https://github.com/dogamujde/fishing-game/commit/513414d76e3c24238c48a42ede6d874100b0f581), and merged it as [PR #28](https://github.com/dogamujde/fishing-game/pull/28), keeping his commits and his golden bubble. This mattered again in David's [PR #31](https://github.com/dogamujde/fishing-game/pull/31), which reads the `allowed_areas` field in those same files to decide which fish are new world fish.

The pipeline's first run on main failed at the upload step. The log showed that itch.io needed a verified email, so I verified it and re-ran the job.

#### Testing and Evaluation

Before merging PR #28, I confirmed its file list no longer touched `Resources/Fish`, and after merging, the new world loaded with the Bass and boss art intact. The workflow now runs on every pull request, including David's PR #31, and each push to main updates our itch.io page with that commit's hash, so we can always see which build is live.

One gap remains. Branch protection is off, so a failing check doesn't block a merge, and authors can merge their own pull requests without review. That has happened with mine and with David's, and only the repository owner can turn protection on.

#### Your Contribution

Teammates wrote the code on their own branches. I ran the process, reviewed and merged pull requests, resolved conflicts, made the PR #28 fix branch, and set up the workflow, the itch.io page and its API key secret.

I did utilize Claude as an AI assistant that helped me check the code and prevent merge conflicts throughout this process. It also helped facilitate the creation of the itch.io workflow.


#### Supporting Evidence
- https://github.com/dogamujde/fishing-game/pull/28 - The fix branch for Joseph's work, whose file list shows no changes to the fish files.
- https://github.com/dogamujde/fishing-game/commit/513414d76e3c24238c48a42ede6d874100b0f581 - The commit that restored Bass.tres and Boss.tres from main.
- https://github.com/dogamujde/fishing-game/pull/30 - The pull request that added the build and deploy workflow.
- https://github.com/dogamujde/fishing-game/actions/workflows/itch.yml - Every run of the workflow, including the failed first upload and the re-run.
- https://github.com/dogamujde/fishing-game/commit/b2380dc556619c2b9d8558360bafe293b3077d17 - My fix for leftover conflict markers, which changed how I tested merges afterward.

____________________________________________________________________________________________________________________________________________________________________________________________________________________
### Competency Claim(2): Interaction Loops Mastered

**Name:** Dhruv Sharma  
**GitHub Username:** dvsharma123  
**Competency:** Interaction Loops  
**Relevant Game System(s):** XP and levels, the catch and fight loop, and world progression through the gate and level fences  

#### Claim

I am claiming Mastered in Interaction Loops for designing and building our core loop of fishing, fighting the catch and leveling up to open more of the world, and for tuning when and how that loop rewards the player.

#### Technical Approach

The loop I created crosses over three scenes. This includes the map, the minigame on top of it and a separate fight arena. Changing scenes throws the map away, so everything that has to survive the trip lives in GameState, an autoload. [start_fight](https://github.com/dogamujde/fishing-game/blob/84c3a783e727c4398499554f68695af164c7a88e/scripts/game_state.gd#L36-L59) saves the fish, where the player stood and the catch XP, and finish_fight holds the fight XP. When the map loads again, [main.gd](https://github.com/dogamujde/fishing-game/blob/84c3a783e727c4398499554f68695af164c7a88e/scripts/main.gd#L41-L53) puts the player back at the saved spot and pays out the fight XP. Keeping the fight inside the map scene would have avoided saving state, but Doga's arena was already its own scene with its own camera and walls, and a separate scene kept the two systems independent.

Progress in the game runs on signals. [add_xp](https://github.com/dogamujde/fishing-game/blob/84c3a783e727c4398499554f68695af164c7a88e/scripts/game_state.gd#L21-L33) loops, so one big reward can raise more than one level, and every level up sends `leveled_up`. The gate and the [level fences](https://github.com/dogamujde/fishing-game/blob/84c3a783e727c4398499554f68695af164c7a88e/scripts/level_barrier.gd#L13-L51) listen for that signal instead of checking every frame, and a fence that loads after its level is reached removes itself right away.

#### Development and Iteration

When I first added the fight ([a3c025e](https://github.com/dogamujde/fishing-game/commit/a3c025e1afe4acf33753035c3a233466ce274499)), the catch gave nothing and the only XP came after winning the fight. Playing it, there were too many steps between casting and the first reward. As a result, I [split the reward](https://github.com/dogamujde/fishing-game/commit/789a55db9c006247e66989aca2a19dc029fc5a54) so the catch pays XP right away and the win pays it again. The first reward now comes sooner, the fight is still worth winning, and losing a fight keeps the catch XP. That also keeps the rule from our initial plan that there is no game over and an escaped fish only costs the player time.

Our initial plan had several areas, each unlocked by level along with a stronger rod, and a legendary boss in the final area. Because of time, I scoped it to the starter area plus one new world that holds the boss, and we left rod upgrades out. I made that new world bigger and split it into zones with level fences, so leveling up keeps opening new space instead of ending at the gate ([0c5f16b](https://github.com/dogamujde/fishing-game/commit/0c5f16bb8e191611cb3d224a14b1bdeb25bc8431), [a66cee9](https://github.com/dogamujde/fishing-game/commit/a66cee97b30eea9a9c7b6b1a69727aedc6453ef0), [PR #22](https://github.com/dogamujde/fishing-game/pull/22)).

#### Testing and Evaluation

Throughout this process of developing the game, I checked the pacing against the numbers. Each level needs exactly 100 more XP than the last. Catching a Carp and winning the fight both give 50 XP, so three Carp reach level 3. A Bass gives 200, so two Bass reach level 4, and one Pike's 300 reaches level 5. That is about seven fish to the boss, which is short enough for the festival while still repeating the loop enough to feel like progress. Each area's fish give more XP to match the higher level costs, so each level takes one to three fish instead of more and more.

The edge cases hold up. Losing a fight keeps the catch XP, a level up during a catch shows its message after the catch message, and a fence that loads after its level is reached is already gone. The starter area has nothing left to offer once the gate opens, and progress is not saved between sessions. I also made sure to test each step of the loop in Godot as I built it.

#### Your Contribution

Doga built the player, the fishing spots and the gate's level check, Joseph built the minigame, Jason built the result card, and David built the fish behavior. I built the code that connects them into one loop, which covers main.gd's catch and return logic, GameState's XP, levels, fight flow and world tracking, the level fences and the new world map.

For this part, I did use Claude, an AI assistant, to draft the code and help me test specific interactions to make sure everything was working. Splitting the reward and splitting the new world into level-locked zones were my decisions. I painted the new world, placed its fishing spots and fences, made every code change in the Godot editor and tested the loop in the game.

#### Supporting Evidence

- https://github.com/dogamujde/fishing-game/commit/a3c025e1afe4acf33753035c3a233466ce274499 - The first fight flow, where XP only came after winning the fight.
- https://github.com/dogamujde/fishing-game/commit/789a55db9c006247e66989aca2a19dc029fc5a54 - Splitting the reward between the catch and the fight win.
- https://github.com/dogamujde/fishing-game/blob/84c3a783e727c4398499554f68695af164c7a88e/scripts/game_state.gd#L21-L59 - XP, level ups and the state that carries the loop across scenes.
- https://github.com/dogamujde/fishing-game/blob/84c3a783e727c4398499554f68695af164c7a88e/scripts/level_barrier.gd#L13-L51 - Fences that open on the level up signal.
- https://github.com/dogamujde/fishing-game/pull/22 - The new world and its level-locked zones.
____________________________________________________________________________________________________________________________________________________________________________________________________________________
### Competency Claim(3): Design Context Mastered

**Name:** Dhruv Sharma  
**GitHub Username:** dvsharma123  
**Competency:** Design Context  
**Relevant Game System(s):** The accessibility menu and Reduce motion, and the web build on itch.io  

#### Claim

I am claiming Mastered in Design Context for placing our accessibility and platform decisions in the context of who plays our game, what kind of game it is and where it is played. In my Accessibility Engineering sub-role, I added a Reduce motion setting based on published accessibility guidelines, made our settings reachable before play starts, and shaped the web build for a browser demo on a laptop.

#### Technical Approach

Our fights and minigame shake the screen for impact, but camera shake can make motion-sensitive players feel sick. Our proposal describes a cozy fishing game with fights like How to Fish, so the shake lands in a genre that many people play to relax. The [Xbox Accessibility Guidelines](https://learn.microsoft.com/en-us/gaming/accessibility/xbox-accessibility-guidelines/117) recommend avoiding camera shake or giving players an option to turn it off. After learning about this, I added Reduce motion as a single setting on the AccessibilityMenu autoload, and each of the three shake functions checks it first. Joseph wrote the minigame's shake, and David wrote the ones in the fish and boss fights. The check is two lines at the top of each function, so it didn't require restructuring my teammates' code, and one setting covers the whole game. The shake only adds impact, so turning it off doesn't hide anything the player needs.

The festival setting also shaped the menu. Players walking up to a laptop won't read instructions first, so the menu lists every control, including attack and dodge. I also made the title screen's Settings button open the same menu, so a player can turn on Reduce motion before their first fight instead of discovering the shake partway through.

The game is played in a browser from our itch.io page. Our proposal calls for top-down pixel art similar to the classic 2D Pokémon games, and pixel art only looks even when each game pixel covers a whole number of screen pixels. The game uses a 320 × 180 base resolution with integer scaling, and the itch.io embed is 1280 × 720, exactly four times larger, so the art stays sharp on a laptop or a projector. The build uses Godot's single-threaded web export. [Godot's documentation](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_web.html) explains that threaded web builds need special server headers, and that the single-threaded export is more compatible with sites like itch.io.

#### Development and Iteration

The menu started as a controls list that only Esc could open ([f93c5b2](https://github.com/dogamujde/fishing-game/commit/f93c5b24448efdb755a57098a2256acfbe7cf89e)). I replaced Bryan's placeholder Settings panel with it ([8fde8cd](https://github.com/dogamujde/fishing-game/commit/8fde8cdd0afc6757babfec88aed349e0698336de)), then added a Close button and grouped the move keys into one row so every control fits on the 180-pixel-tall screen ([013a540](https://github.com/dogamujde/fishing-game/commit/013a5400f9938b48bb6c3c1643e99d37e95a0792)). Our initial plan had remappable controls and a text size setting, but once several systems used screen shake, shake became the bigger barrier, so I built Reduce motion first ([284bb9f](https://github.com/dogamujde/fishing-game/commit/284bb9f76859997df6f25ef13c6dca399e438aad)).

On the platform side, the first itch.io upload showed up as a download until I set the project type to HTML, and our festival QR code led to a missing page until I made the itch.io page public.

#### Testing and Evaluation

I turned Reduce motion on and checked that the minigame box no longer jerks when a fish is hooked, and Claude's automated checks on a copy measured the boss camera shake dropping from about 13 pixels to 0. I also checked the itch.io build in a browser and scanned the QR code with a phone. Because the check sits inside each shake function, David's later fight changes, including [PR #31](https://github.com/dogamujde/fishing-game/pull/31), stayed covered without extra work.

Reduce motion isn't saved between sessions, the boss intro's zoom still plays with it on, and the remappable controls and text size setting are still missing.

#### Your Contribution

I built the menu and Reduce motion, wired Bryan's Settings button to the menu, added the check to Joseph's and David's shake functions, and set up the itch.io page and its embed.

I used AI to help me understand how I can fulfill my role and make the game more accessible when Claude suggested Reduce motion and the single-threaded export. I worked with Claude to draft the menu and workflow code, and ran automated checks. 

#### Supporting Evidence

- https://github.com/dogamujde/fishing-game/pull/29 - The Settings button, menu changes and Reduce motion.
- https://github.com/dogamujde/fishing-game/blob/84c3a783e727c4398499554f68695af164c7a88e/scripts/accessibility_menu.gd#L40-L45 - The Reduce motion toggle.
- https://github.com/dogamujde/fishing-game/blob/84c3a783e727c4398499554f68695af164c7a88e/scripts/boss_fish.gd#L414-L416 - One of the three shake checks.
- https://github.com/dogamujde/fishing-game/blob/84c3a783e727c4398499554f68695af164c7a88e/scripts/title_screen.gd#L9 - The Settings button opening the Esc menu.
- https://github.com/dogamujde/fishing-game/commit/893a53e82cee7c517e958416c04a8f2613ffbed7 - The 320 × 180 resolution with integer scaling.
- https://github.com/dogamujde/fishing-game/blob/84c3a783e727c4398499554f68695af164c7a88e/.github/workflows/itch.yml#L77-L98 - The single-threaded web export.
- https://dhruv123321.itch.io/the-codfather - The game running in the browser.
____________________________________________________________________________________________________________________________________________________________________________________________________________________

### Competency Claim(4): Interaction Design Mastered

**Name:** Dhruv Sharma  
**GitHub Username:** dvsharma123  
**Competency:** Interaction Design  
**Relevant Game System(s):** Fish attack warnings, tutorial tips and the text box, and level fence feedback  

#### Claim

I am claiming Mastered in Interaction Design for making the game's dangers and locked paths readable while they happen. I built attack warnings that use shape and motion, tutorial tips that pause play, and fences that explain what they need, and I pushed for a change when testing showed fast players would never see the warnings.

#### Technical Approach

The fight fish runs on a small state machine of swimming, winding up, charging and resting. During the [wind-up](https://github.com/dogamujde/fishing-game/blob/b4c342f901007d758e7d76f2217a2f6eac5afa37/scripts/fight_fish.gd#L86-L92), the fish turns to face the player, shakes, and shows a [yellow ! with a dark outline](https://github.com/dogamujde/fishing-game/blob/b4c342f901007d758e7d76f2217a2f6eac5afa37/scripts/fight_fish.gd#L130-L136) so it stands out on any ground. The wind-up shrinks from 0.9 seconds to 0.55 as fish get harder, and Doga's dash makes the player briefly impossible to hit, so the ! works as a clear cue to dodge. Following the [Game Accessibility Guidelines](https://gameaccessibilityguidelines.com/ensure-no-essential-information-is-conveyed-by-a-fixed-colour-alone/), the warning relies on shape and motion instead of color alone.

Tips go through a [message queue](https://github.com/dogamujde/fishing-game/blob/84c3a783e727c4398499554f68695af164c7a88e/scripts/text_box.gd#L38-L53) that shows each tip only once and pauses the game while it is open, so instructions never compete with a moving fish. The first fight's tip explains the ! right when the player needs it ([d41201f](https://github.com/dogamujde/fishing-game/commit/d41201f42fa50a5720e031ec315816c27c4d34ed)). Walking up to a level fence [shows the level needed](https://github.com/dogamujde/fishing-game/blob/84c3a783e727c4398499554f68695af164c7a88e/scripts/level_barrier.gd#L42-L51) and the player's current level. The gate and locked fishing spots use the same message, so every lock reads as a goal instead of a bug. When the player reaches that level, the fence disappears with a message deferred until after the level up message.

#### Development and Iteration

The first fight fish only swam around ([85e032f](https://github.com/dogamujde/fishing-game/commit/85e032f867c0d9bc58fe43c3c228a299af9ce7b2)), so fights had no threat, and I added the charge with its ! warning ([b4c342f](https://github.com/dogamujde/fishing-game/commit/b4c342f901007d758e7d76f2217a2f6eac5afa37)). Each hit briefly stuns a fish, and fast attacks could keep the boss stunned so it never attacked, so the boss ignores that stun ([7f9c6f6](https://github.com/dogamujde/fishing-game/commit/7f9c6f6133a2679321361b9b2e25a6cd9dc19ba9)). David later built named warnings like CHARGE! and DOUBLE DASH! on the same wind-up state.

The biggest iteration came from evaluating the result. Automated test fights showed that a player attacking quickly killed a normal fish in about two seconds, before it ever wound up, so those players would never see the warnings. I decided the starter Carp should stay easy for learning and asked David to make the new world fish fight back, and his [PR #31](https://github.com/dogamujde/fishing-game/pull/31) made their [first attack come within 1.4 seconds](https://github.com/dogamujde/fishing-game/blob/5cb3f00ede2cc026b5978f81a7b4ff83f377cf2a/scripts/fight_fish.gd#L184-L197).


#### Testing and Evaluation

I checked each warning, tip and lock message in the game myself. In automated fights against an earlier boss, a player that stood still lost in about 12 seconds, while one that dashed whenever a warning appeared won after taking one or two hits. That shows the warning gives enough time to react.

The tips are text only, so a player who skips through them can miss how to dodge. There is no sound cue for attacks yet, and we haven't tested the warnings with colorblind players.

#### Your Contribution

I built the wind-up state and the ! warning, the tip system and its pause, and the fence messages. Doga built the dash and its invincibility, and David built the special moves, the named warnings and the new world fish change.

I used Claude, an AI assistant, to draft the attack states, the warning drawing, the tip system and the fence code, and to run the automated test fights. I worked with Claude throughout this process, and I decided to keep the Carp easy and have the new world fish fight back.

#### Supporting Evidence

- https://github.com/dogamujde/fishing-game/commit/b4c342f901007d758e7d76f2217a2f6eac5afa37 - The wind-up state and the ! warning.
- https://github.com/dogamujde/fishing-game/blob/b4c342f901007d758e7d76f2217a2f6eac5afa37/scripts/fight_fish.gd#L130-L136 - The ! drawn with a dark outline.
- https://github.com/dogamujde/fishing-game/commit/d41201f42fa50a5720e031ec315816c27c4d34ed - The fight tip that explains the !.
- https://github.com/dogamujde/fishing-game/blob/84c3a783e727c4398499554f68695af164c7a88e/scripts/text_box.gd#L38-L53 - Tips that show once and pause the game.
- https://github.com/dogamujde/fishing-game/blob/84c3a783e727c4398499554f68695af164c7a88e/scripts/level_barrier.gd#L42-L51 - The fence lock and unlock messages.
- https://github.com/dogamujde/fishing-game/pull/31 - David's change that makes new world fish attack sooner, after my request.
____________________________________________________________________________________________________________________________________________________________________________________________________________________
____________________________________________________________________________________________________________________________________________________________________________________________________________________
____________________________________________________________________________________________________________________________________________________________________________________________________________________
