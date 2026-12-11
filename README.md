# The Codfather

## Summary

The Codfather is a cozy 2D fishing adventure where every cast brings the player one step closer to becoming a master angler. Inspired by Fisch on Roblox and How to Fish, the game uses a top-down pixel art style similar to the classic 2D Pokémon games. The player starts as a beginner in a small starter area with a basic rod and access to calm waters full of simple, easy-to-catch fish. Each catch earns experience, and every fish fights back once it lands, so the player battles each catch for even more experience. Leveling up unlocks a new world, and every new area introduces more challenging fish with unique behaviors that demand better timing and patience to reel in and defeat. The core experience is a satisfying loop of exploring, fishing, and fighting, so players always feel themselves progressing from catching small fry to battling the Codfather, a legendary boss fish. The hook is simple. Every fish you catch makes the next, harder catch possible.

## Project Resources

[Web-playable version of our game](https://dhruv123321.itch.io/the-codfather)  

[Trailer](https://youtu.be/497C5m-8DBc)

[Press Kit](https://github.com/dogamujde/fishing-game/blob/main/PRESSKIT.md)

[Proposal](https://docs.google.com/document/d/1Vo3jfIn40iUUgzy_OdEoX_dRGTt4u87O5IIyiQ03Peo/edit?tab=t.0#heading=h.m7k4pgdsz19u)

[Playtesting Observations](https://docs.google.com/document/d/1GjIGH7jd7GzF63RtdqwTHtNUtiku4ffCDtJGoqh9384/edit?tab=t.0)

## Running the Project

The game is built with Godot 4.7.2. To play it in a browser, open our [itch.io page](https://dhruv123321.itch.io/the-codfather) and click Run game. To run it from the source code, clone this repository, open Godot 4.7.2, click Import, and select the `project.godot` file. Then press F5 to start from the title screen.

This README is our design document. The Summary and Gameplay Explanation describe the game, and each team member's section explains the systems they built.

The final code commit is [bb67cc0](https://github.com/dogamujde/fishing-game/commit/bb67cc0fe242194458e57e08b33e6b5770fdb012), which merged the pause menu in PR #44. The commits after it only change the README.

### Known Problems

- The Codfather boss fight is very difficult, which also came up in playtesting.
- The fight and boss music do not loop, so a long fight goes quiet when its song ends.

## Playtesting

Ten people outside the team played the game, and our notes are in the [playtesting observations](https://docs.google.com/document/d/1GjIGH7jd7GzF63RtdqwTHtNUtiku4ffCDtJGoqh9384/edit?tab=t.0). Players enjoyed the scenery, the Pokémon-style theme, the instructions and how smooth the game felt. Testers wanted more action from the regular fish fights, and one tester found the boss fight quite difficult. Because of these results, we made the regular fish fights more interactive so players build up to the big boss fight.

## Gameplay Explanation ##

### Overview

The Codfather is a 2D fishing adventure where players explore different areas, catch fish, fight them, and earn experience to unlock new locations. The main goal is to level up, explore the new world, and eventually challenge the Codfather, the legendary boss fish.

Players begin in the starter area with access to basic fishing spots and weaker fish. As they catch fish and win battles, they earn XP and level up. Higher levels unlock new areas containing stronger fish with more challenging attack patterns.

### Controls

The game is designed to be played using a keyboard and mouse. Controller support is not currently configured.

**Keyboard and Mouse:**

- **Movement:** Use W, A, S, D or the Arrow Keys.
- **Interact/Fish:** Press **E** near a fishing spot.
- **Attack:** Press **J** during fish battles.
- **Dodge:** Press **Space** during fish battles.
- **Hook a fish:** Press **Space**, **Enter**, or the **Left Mouse Button** when prompted.
- **Reel in a fish:** Hold **Space**, **Enter**, the **Left Mouse Button**, or the **Up Arrow** to raise the green bar. Release to lower it.
- **Pause/Settings:** Press **Esc**.

The Accessibility menu can be opened from the title screen or during gameplay to review controls and adjust accessibility settings.

### Fishing

Fishing is the main way to earn experience and progress through the game.

1. Explore the map and look for available fishing spots.
2. Walk up to a fishing spot and press **E** to begin fishing.
3. Complete the fishing minigame by following the on-screen instructions.
4. When a fish bites, press **Space**, **Enter**, or the **Left Mouse Button** when prompted to hook it.
5. Successfully catching a fish rewards the player with XP and transitions into a fish battle.

During the minigame, hold one of the displayed fishing controls to raise the green bar and release it to lower the bar. Keep the fish inside the green bar until the progress meter fills.

Each fish has its own difficulty, so catching stronger fish becomes more challenging as players explore new areas.

### Fish Battles and Combat

After catching a fish, the player enters a combat arena where they must defeat the fish to earn additional experience.

Players have three hearts during combat. They can attack the fish, dodge incoming attacks, and watch for visual warnings that indicate when an enemy is about to strike.

- **Attack:** Press **J** to damage the fish.
- **Dodge:** Press **Space** to dash away from incoming attacks and avoid damage.
- **Watch for warnings:** Fish display visual warnings before performing certain attacks. Use these warnings to time your dodges.
- **Take advantage of openings:** Attack when the fish finishes its moves and has a chance to recover.

Different fish have unique abilities that require different strategies:

- **Carp:** Uses a bubble shield to block incoming attacks.
- **Bass:** Performs a double dash that requires players to react to multiple attacks.
- **Pike:** Uses a shockwave attack that players must dodge.

New-world fish are more aggressive and have additional attack patterns, making combat more challenging as players progress.

If the player loses a battle, they return to the map and keep the XP earned from catching the fish. Winning a battle rewards additional XP.

### Progression and Unlocking New Areas

Experience points are used to increase the player's level. Each level requires more XP than the previous one.

As players level up, previously locked areas become accessible:

- **Level 3:** Unlocks the gate leading to the new world.
- **Level 4 and Level 5:** Unlock additional sections of the new world through level-locked barriers.

The new world contains stronger fish that reward more XP and introduce more challenging combat encounters.

The ultimate goal is to progress through the available areas and reach the legendary Codfather.

### The Codfather Boss Fight

The Codfather is the final and most challenging encounter in the game. Unlike regular fish, the boss has multiple phases and increasingly difficult attacks.

Players must learn to recognize its attack patterns, avoid incoming damage, and take advantage of opportunities to attack.

The boss fight includes:

- **Bubble Barrage:** Launches multiple bubbles toward the player.
- **Charge Attacks:** Rushes toward the player after a warning.
- **Splash Ring:** Creates an area attack that the player must avoid.
- **Shield Phases:** The boss temporarily protects itself, requiring the player to survive until the shield phase ends.
- **Tsunami:** Creates a large wave that sweeps across the arena. Players must find and move into the designated safe area to avoid being hit.

As the boss loses health, its attacks become more dangerous. Players should prioritize dodging, recognizing attack warnings, and finding openings to deal damage.

### Tips and Strategies

- Pay attention to the fishing minigame instructions to successfully catch fish.
- Learn each fish's attack patterns instead of continuously attacking.
- Watch for visual warnings and dodge when an enemy is preparing to attack.
- Attack during openings when enemies finish their moves.
- Try to catch and defeat multiple fish to earn enough XP to unlock new areas.
- During the Codfather fight, prioritize survival and learn where to stand during its special attacks.


# External Code, Ideas, and Structure #

Youtube tutorial used to help implement [fishing system](https://www.youtube.com/watch?v=qmBaE1fEyVw).
All audio and music assets used are licenseless and were found on [Pixabay](https://pixabay.com/), a free online media library.

# Team Member Contributions

## Team Member: Dhruv Sharma

**GitHub Username:** dvsharma123

### Main Role

**Technical Producer.** I coordinated the group's process and tools. I established the branch and pull request process, assigned task lists and deadlines via Discord, reviewed and merged 30 of our 42 pull requests, and fixed our merge conflicts. I created the GitHub Actions workflow that tests every pull request and pushes main to itch.io, and I made the itch.io page, the festival slide, and this README. As a part of our plan, I identified "knowing when to stop" as the greatest risk in terms of adding more complexity to the project, and therefore limited the scope of the game to just one new world with the boss.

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
**GitHub Username:** dvsharma123 and dsharma136 (Commits I made from my computer show as dsharma136, and my pull request merges and edits on GitHub show as dvsharma123.) 
**Competency:** Versioning and Team Development  
**Relevant Game System(s):** Our Git workflow, pull request reviews, and the GitHub Actions build and itch.io deployment  

#### Claim

I am claiming Mastered in Versioning and Team Development for running our team's Git process as Technical Producer. I set up our branch and pull request workflow, reviewed and merged 30 of our 42 pull requests, and built a pipeline that checks every pull request and publishes main to itch.io.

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

I did utilize Claude as an AI assistant that helped me check the code and prevent merge conflicts throughout this process, including test-merging Joseph's branch on a copy to find the overwrite. It also helped write the itch.io workflow and its script check. I decided how to handle Joseph's branch, ran every Git command myself, reviewed the workflow's pull request before merging it, set up the itch.io page and its secret, and verified the account and re-ran the job.

#### Supporting Evidence
- https://github.com/dogamujde/fishing-game/pull/28 - The fix branch for Joseph's work, whose file list shows no changes to the fish files.
- https://github.com/dogamujde/fishing-game/commit/513414d76e3c24238c48a42ede6d874100b0f581 - The commit that restored Bass.tres and Boss.tres from main.
- https://github.com/dogamujde/fishing-game/pull/30 - The pull request that added the build and deploy workflow.
- https://github.com/dogamujde/fishing-game/actions/workflows/itch.yml - Every run of the workflow, including the failed first upload and the re-run.
- https://github.com/dogamujde/fishing-game/commit/b2380dc556619c2b9d8558360bafe293b3077d17 - My fix for leftover conflict markers, which changed how I tested merges afterward.

____________________________________________________________________________________________________________________________________________________________________________________________________________________
### Competency Claim(2): Interaction Loops Mastered

**Name:** Dhruv Sharma  
**GitHub Username:** dvsharma123 and dsharma136 (Commits I made from my computer show as dsharma136, and my pull request merges and edits on GitHub show as dvsharma123.) 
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
**GitHub Username:** dvsharma123 and dsharma136 (Commits I made from my computer show as dsharma136, and my pull request merges and edits on GitHub show as dvsharma123.) 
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

I used AI to help me understand how I can fulfill my role and make the game more accessible when Claude suggested Reduce motion and the single-threaded export. After reviewing my options, I decided to add both. Along with this, I also worked with Claude to draft the menu and workflow code, and ran automated checks. 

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
**GitHub Username:** dvsharma123 and dsharma136 (Commits I made from my computer show as dsharma136, and my pull request merges and edits on GitHub show as dvsharma123.) 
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
### Competency Claim(5): Evaluation and Iteration Developed

**Name:** Dhruv Sharma  
**GitHub Username:** dvsharma123 and dsharma136 (Commits I made from my computer show as dsharma136, and my pull request merges and edits on GitHub show as dvsharma123.) 
**Competency:** Evaluation and Iteration  
**Relevant Game System(s):** Fight balance, automated test fights, and our ten playtests  


#### Claim

I am claiming Developed in Evaluation and Iteration for testing how our fights actually played multiple times, finding problems, and changing the game because of what I found.

#### Technical Approach

I tested the game in two ways. First, I used automated test fights that played the fight scene by themselves and tracked how long each fight lasted and whether the fish ever got to attack. Second, ten people outside our team played the game, and we wrote down what they did and said using the course's playtest form. I made the [playtest doc](https://docs.google.com/document/d/1GjIGH7jd7GzF63RtdqwTHtNUtiku4ffCDtJGoqh9384/edit?tab=t.0) and ran three of the sessions myself.

#### Development and Iteration

The test fights showed a problem I didn't expect. A player who attacked fast could kill a normal fish in about two seconds, before it ever wound up to attack. That meant those players would never see the ! warning or need to dodge. I didn't want to make the first fish harder, since the Carp is where players learn to fight. So I kept the Carp easy and asked David to make the new world fish fight back sooner. His [PR #31](https://github.com/dogamujde/fishing-game/pull/31) makes their [first attack start within 1.4 seconds](https://github.com/dogamujde/fishing-game/blob/5cb3f00ede2cc026b5978f81a7b4ff83f377cf2a/scripts/fight_fish.gd#L184-L197), while the Carp keeps its slower timing.


#### Testing and Evaluation

The playtests showed what was working and what wasn't. Players liked the scenery, the Pokémon style, the instructions and how smooth the game felt. Testers also wanted more action in the regular fights, and one tester found the boss fight really hard. We didn't have time to rebalance the boss before the final build, so I listed it as a [known problem](https://github.com/dogamujde/fishing-game/blob/537a6da7a06df07e0128d155c8550a46ff6a7254/README.md#known-problems) in the README. If I kept working on the game, I would make the starter fights a little faster and make the boss easier.


#### Your Contribution

I made the playtest doc, ran three of the playtests, decided to keep the Carp easy, and asked David for the new world change. David wrote the code in PR #31, and my teammates ran the rest of the playtests.

I did utilize AI to help me write and run the automated test fights and to help summarize some of the playtest notes. I looked at the results myself and decided what we should change.

#### Supporting Evidence

- https://docs.google.com/document/d/1GjIGH7jd7GzF63RtdqwTHtNUtiku4ffCDtJGoqh9384/edit?tab=t.0 - Our notes from the ten playtests.
- https://github.com/dogamujde/fishing-game/pull/31 - David's change that makes new world fish attack sooner, after my request.
- https://github.com/dogamujde/fishing-game/blob/5cb3f00ede2cc026b5978f81a7b4ff83f377cf2a/scripts/fight_fish.gd#L184-L197 - The new world fish attack within 1.4 seconds, while the Carp keeps its normal timing.
- https://github.com/dogamujde/fishing-game/blob/537a6da7a06df07e0128d155c8550a46ff6a7254/README.md#playtesting - Our playtest summary.
- https://github.com/dogamujde/fishing-game/blob/537a6da7a06df07e0128d155c8550a46ff6a7254/README.md#known-problems - The boss difficulty listed as a known problem.
____________________________________________________________________________________________________________________________________________________________________________________________________________________
### Competency Claim(6): Code Standards and Review Developed

**Name:** Dhruv Sharma  
**GitHub Username:** dvsharma123 and dsharma136 (Commits I made from my computer show as dsharma136, and my pull request merges and edits on GitHub show as dvsharma123.) 
**Competency:** Code Standards and Review  
**Relevant Game System(s):** Pull request reviews, the boss fight merge, controller button labels, and our repository file rules  

#### Claim

I am claiming Developed in Code Standards and Review for reviewing my teammates' code before it went into main, catching problems that would have broken the game, and keeping our files consistent.

#### Technical Approach

Before I merged a teammate's pull request, I read the changed files and ran the game to check them. I looked for code that clashed with someone else's work, code that would only break in the web build, and files that Git might merge the wrong way.

I also set a rule for our files. Our team worked on both Windows and Mac, and Godot saves files with LF line endings. I added a [.gitattributes](https://github.com/dogamujde/fishing-game/commit/2b248ddbd762251e96c97a42f11ec27c9f8da04a) rule so every file is saved the same way, which stops one computer from changing every line of a file and making a small edit look huge. In my own scripts, I made sure to use typed variables and kept comments short and only on lines that aren't obvious for code clarity, like the boss's [take_hit](https://github.com/dogamujde/fishing-game/blob/7f9c6f6133a2679321361b9b2e25a6cd9dc19ba9/scripts/boss_fish.gd#L21-L23), which explains why the boss doesn't flinch.

#### Development and Iteration

My biggest review was Jason's boss cutscene in [PR #35](https://github.com/dogamujde/fishing-game/pull/35) and Bryan's boss tips and controller support in [PR #39](https://github.com/dogamujde/fishing-game/pull/39). Both changed the same part of `fight_arena.gd`, and each one had its own `_play_boss_intro` function, so they conflicted with each other and with David's new tutorial. After the merge, Git also put Bryan's boss tips inside the first fight tutorial without any conflict marker, so they would have shown up in the player's first Carp fight instead of the boss fight. I kept Jason's cutscene and [moved Bryan's four tips](https://github.com/dogamujde/fishing-game/blob/29a5dac02b6d24353c716d462465c3db2fba4103/scripts/fight_arena.gd#L263-L295) into `_finish_boss_intro`, so they show right after the cutscene.

I also caught a problem that only shows up online. Bryan's controller labels used symbols like ✕ and ○, but our fonts don't have those symbols, so in the itch.io build they would have shown up as empty boxes. I [changed them to plain letters](https://github.com/dogamujde/fishing-game/commit/81d14245336017046a2dd670fe3860e08b0e2ce1) like A, RB and B.


#### Testing and Evaluation

After the fixes, I tested a boss fight to make sure the cutscene plays first and then the four tips, and a normal fight to make sure David's tutorial still runs. I also checked that the tips show the right button letters. Then I merged everything in [PR #40](https://github.com/dogamujde/fishing-game/pull/40).

One thing I could've done better is leave my feedback as comments on the pull requests. I mostly fixed the problems myself and told the team in Discord, so Bryan and Jason didn't get a chance to fix their own code.


#### Your Contribution

Jason and Bryan wrote the cutscene, the tips and the controller support. I reviewed their pull requests, combined them, moved the boss tips, swapped the labels, and added the .gitattributes rule.

I did utilize AI to help review the merged code, write the combined `fight_arena.gd`, along with running automated checks, which is how we found where the boss tips ended up. I decided how to combine the two pull requests, applied the changes, and tested the game myself before merging.


#### Supporting Evidence

- https://github.com/dogamujde/fishing-game/pull/40 - My merge of Jason's and Bryan's pull requests with the fixes.
- https://github.com/dogamujde/fishing-game/blob/29a5dac02b6d24353c716d462465c3db2fba4103/scripts/fight_arena.gd#L263-L295 - Bryan's four boss tips, moved to after Jason's cutscene.
- https://github.com/dogamujde/fishing-game/commit/81d14245336017046a2dd670fe3860e08b0e2ce1 - Plain button labels that show up in the web build.
- https://github.com/dogamujde/fishing-game/commit/2b248ddbd762251e96c97a42f11ec27c9f8da04a - The .gitattributes rule for line endings.
- https://github.com/dogamujde/fishing-game/blob/7f9c6f6133a2679321361b9b2e25a6cd9dc19ba9/scripts/boss_fish.gd#L21-L23 - An example of my short comments on lines that aren't obvious.


____________________________________________________________________________________________________________________________________________________________________________________________________________________
____________________________________________________________________________________________________________________________________________________________________________________________________________________
____________________________________________________________________________________________________________________________________________________________________________________________________________________

## Team Member: Doga Mujde

**GitHub Username:** dogamujde  

### Main Role

**Movement and Interaction Systems.** I built how the player moves and how the player touches the world. This covers the top-down player movement with wall collision ([4225367](https://github.com/dogamujde/fishing-game/commit/422536792c8c2cd41fbb5f4ca5c5f1c039a1f631)), the fishing spot that starts fishing when the player presses E inside it ([c045d9b](https://github.com/dogamujde/fishing-game/commit/c045d9b91726250c69ab5ff7cba0edcc201dc777)), the player side of the fight (the [arena scene](https://github.com/dogamujde/fishing-game/commit/3a2f1ab7ba8469635e72d5fc17d5949adb907b8f), the [dodge dash](https://github.com/dogamujde/fishing-game/commit/e27e599d2ccce4b1eb4e13ac4b6b2ed8f9848b92), the [attack hitbox](https://github.com/dogamujde/fishing-game/commit/ed500816abcb535c4b746157f4b49b226f7af8e2) and the [hit counter](https://github.com/dogamujde/fishing-game/commit/94d2e4cc1b9d8467e8862eab444595ff24d7d757)), and the level 3 gate with the shared `GameState.has_level()` check ([05dd8c3](https://github.com/dogamujde/fishing-game/commit/05dd8c301ff2ef47c017bd3fbfee1f2a2d134c94)).

### Sub-Role

**Game Feel.** I tuned how the fight feels and reads: a short grace period with a red flash and blinking after the player is hit, a hitstop when a hit lands (but not when the fish blocks), and an input buffer for the dodge. All of it is in [PR #33](https://github.com/dogamujde/fishing-game/pull/33) with before and after videos.

### Contributions outside of roles

None beyond the work above.

### Joint contributions

The fight was a group effort. I built the arena, the player's dodge, attack and hit counter, and the game feel. Dhruv built the fight flow and the first fish attacks, David built the fish behavior and special moves, Bryan built the hearts, and Jason made the art and animations.

____________________________________________________________________________________________________________________________________________________________________________________________________________________
### Competency Claim(1): Interaction Design Mastered

**Name:** Doga Mujde  
**GitHub Username:** dogamujde  
**Competency:** Interaction Design  
**Relevant Game System(s):** player combat in the fight arena ([player.gd](https://github.com/dogamujde/fishing-game/blob/8ff8aa8914f7ea74326309cc48102d80b59dc482/scripts/player.gd))  

#### Claim

I am claiming **Mastered** in Interaction Design for the player combat feedback in the fight arena. I tuned how the fight feels and how clearly it talks to the player. I added three changes: a short grace period with a red flash and blinking after the player gets hit, a hitstop when a hit lands, and an input buffer for the dodge. Each one fixes a moment where the game either did not show the player what happened or ignored their input.

#### Technical Approach

**Hit grace** ([grace in _physics_process](https://github.com/dogamujde/fishing-game/blob/8ff8aa8914f7ea74326309cc48102d80b59dc482/scripts/player.gd#L99-L107), [take_damage](https://github.com/dogamujde/fishing-game/blob/8ff8aa8914f7ea74326309cc48102d80b59dc482/scripts/player.gd#L209-L218)). The bass fish does a double dash: two 0.25 s dashes with a 0.2 s pause. Both dashes could hit, so the player could lose 2 of 3 hearts in under half a second with no feedback. I added `hit_grace_time = 0.6`. I picked 0.6 s because it covers the whole double dash (0.25 + 0.2 = 0.45 s) but is still short, so standing still in front of the fish is still punished. For the first 0.15 s the player turns red so the hit is clear, then the player blinks until the grace ends, so the player can see when they can be hit again. I used a separate `grace_timer` instead of reusing `is_invincible`, because `_end_dodge()` sets `is_invincible = false`. If I had reused it, dodging right after a hit would end the protection early.

**Hitstop** ([_hitstop](https://github.com/dogamujde/fishing-game/blob/8ff8aa8914f7ea74326309cc48102d80b59dc482/scripts/player.gd#L221-L225)). Hits had no weight. Now the game slows to `Engine.time_scale = 0.05` for 0.05 s when the player hits the fish and 0.08 s when the player gets hit, so getting hurt feels heavier than hitting. Joseph's fishing minigame already freezes for 0.06 s on the hook, so the fight now matches the rest of the game. The reset uses a SceneTree timer that ignores time scale, and the callback is bound to `Engine`, not to the player. The third hit ends the fight and frees the player, so a reset that lived on the player would never run and the game would stay in slow motion.

**Dodge buffer** ([reading the press](https://github.com/dogamujde/fishing-game/blob/8ff8aa8914f7ea74326309cc48102d80b59dc482/scripts/player.gd#L95-L98), [using it](https://github.com/dogamujde/fishing-game/blob/8ff8aa8914f7ea74326309cc48102d80b59dc482/scripts/player.gd#L126-L130)). The dodge has a 0.65 s cooldown. A press a few frames too early was thrown away, so it felt like the game ignored the key. Now a press is remembered for 0.12 s (about 7 frames). I kept it much shorter than the cooldown on purpose: a longer buffer would turn key mashing into dodges the player did not mean. The press is read at the top of `_physics_process`, before the early returns, so a press made during a dodge is not lost.

All values are `@export` so they can be tuned in the inspector. I did not add screen shake on hits, because the arena is small and Dhruv's Reduce motion option already turns shakes off.

#### Development and Iteration

Before this, the only combat feedback was my dodge making the player half see-through ([e27e599](https://github.com/dogamujde/fishing-game/commit/e27e599d2ccce4b1eb4e13ac4b6b2ed8f9848b92)) and a print when hits were counted ([94d2e4c](https://github.com/dogamujde/fishing-game/commit/94d2e4cc1b9d8467e8862eab444595ff24d7d757)). I made one commit per change so each can be checked on its own: grace ([037ad50](https://github.com/dogamujde/fishing-game/commit/037ad50ad30282aaf3a0b9875e8daa724820335d)), hitstop ([9441fb3](https://github.com/dogamujde/fishing-game/commit/9441fb30ab028ed6e13e0ca64b10410ac4a5a3c2)), buffer ([8ff8aa8](https://github.com/dogamujde/fishing-game/commit/8ff8aa8914f7ea74326309cc48102d80b59dc482)), all in [PR #33](https://github.com/dogamujde/fishing-game/pull/33). The hitstop was first going to reset with a plain `await` inside the player. I changed it to the `Engine` callback when I noticed the player gets freed at the end of the fight. When testing the buffer, I saw that pressing twice very fast still gives only one dodge. I kept that, because it matches the reason the buffer is short. Later, while testing against the carp, I saw the hitstop also played when the fish blocked my attack with its bubble shield, which told the player the hit landed when it did not. I changed it so there is no hitstop on a blocked hit ([2ec4c2b](https://github.com/dogamujde/fishing-game/commit/2ec4c2b19fd729f42969554c8eba1226456062b3)). The feedback now only says "hit" when damage was really done.

#### Testing and Evaluation

I played the same fight before and after the change and recorded both ([before](https://github.com/user-attachments/assets/108407d0-8aab-4bad-ab3c-3d5c0397c6e9), [after](https://github.com/user-attachments/assets/f99f6b65-182d-407c-928c-197337725c8e)). Before: hearts drop from 3 to 1 with no sign on the player. After: every hit shows the red flash and then blinking, the Output panel prints "buffered dodge, press came early but still counted" during the fight, and I won after taking 2 hits. I also checked that the result screen after the third hit runs at normal speed, so the hitstop reset works when the player is freed. Limits: the hitstop is too short to see clearly in a 60 fps recording, so I checked it by playing. The blink also overrides the half see-through dodge look if you dodge while blinking. I left it, since both mean "you are safe right now".

#### Your Contribution

All code in the three commits above is mine. The fish attacks are by David and Dhruv, the hearts by Bryan, and the minigame by Joseph. I used Claude (AI) to talk through which feel problems to fix and to draft the code. I typed it, tested it in Godot, and chose the final values myself.

#### Supporting Evidence

- [PR #33](https://github.com/dogamujde/fishing-game/pull/33): all three changes with before and after videos
- [before video](https://github.com/user-attachments/assets/108407d0-8aab-4bad-ab3c-3d5c0397c6e9) and [after video](https://github.com/user-attachments/assets/f99f6b65-182d-407c-928c-197337725c8e)

____________________________________________________________________________________________________________________________________________________________________________________________________________________
### Competency Claim(2): Evaluation and Iteration Mastered

**Name:** Doga Mujde  
**GitHub Username:** dogamujde  
**Competency:** Evaluation and Iteration  
**Relevant Game System(s):** player combat in the fight arena, level 3 gate on the starter map  

#### Claim

I am claiming **Mastered** in Evaluation and Iteration for the fight game feel and the level 3 gate. I played my own systems, wrote down what went wrong for the player, changed the code, and played again to check the change worked. I did this for two problems in the fight and for the level gate. Claim 1 is about how the fight feedback is designed. This claim is about how I found the problems and checked that my fixes worked.

#### Technical Approach

**Finding the fight problems.** I played the fight arena against the bass and wrote down three things:
1. I sometimes lost two hearts almost at once and could not tell why. Reading David's [double dash code](https://github.com/dogamujde/fishing-game/blob/8ff8aa8914f7ea74326309cc48102d80b59dc482/scripts/fight_fish.gd#L640-L690) showed the reason: two 0.25 s dashes with a 0.2 s pause, and nothing stopped the second one from hitting.
2. Some dodge presses did nothing. My own dodge code only checked `is_action_just_pressed` on the exact frame the cooldown was over, so a press a few frames early was dropped.
3. Hitting the fish felt like nothing happened.
For each one I first found the cause in the code, then changed only that part, one commit per fix ([037ad50](https://github.com/dogamujde/fishing-game/commit/037ad50ad30282aaf3a0b9875e8daa724820335d), [9441fb3](https://github.com/dogamujde/fishing-game/commit/9441fb30ab028ed6e13e0ca64b10410ac4a5a3c2), [8ff8aa8](https://github.com/dogamujde/fishing-game/commit/8ff8aa8914f7ea74326309cc48102d80b59dc482)), so each fix can be tested and undone on its own.

**Making the change measurable.** The dodge buffer is hard to see by eye, because it only changes a few frames. So I added a print that only fires when a dodge comes from a remembered press ([player.gd L128-L130](https://github.com/dogamujde/fishing-game/blob/8ff8aa8914f7ea74326309cc48102d80b59dc482/scripts/player.gd#L128-L130)). This turned "it feels better" into something I could count in the Output panel.

#### Development and Iteration

**Fight.** After each fix I played the arena again before committing. The grace fix worked on the first test: the player blinked between hits and the fight needed three separate hits to lose. For the buffer, my first test was pressing dodge twice very fast, and the second dodge did not happen. I checked why: the buffer only remembers a press for 0.12 s, while the cooldown is 0.65 s. I decided this was correct (a longer buffer would make mashing fire dodges the player did not mean) and changed the test instead: press again just before the cooldown ends. With that test the Output showed the buffered dodge [twice in one short session](https://github.com/user-attachments/assets/2822705a-7515-47e7-89ca-3dfd8cfae394).

While checking the hitstop against the carp, I hit it while its bubble shield was up. Output printed "Carp blocked the attack!", but the game still froze like a real hit, so the feedback was lying to the player. I made the hitstop skip blocked hits ([2ec4c2b](https://github.com/dogamujde/fishing-game/commit/2ec4c2b19fd729f42969554c8eba1226456062b3)) and tested again: blocked hits print the message with no freeze, normal hits still freeze.

**Level gate.** While building the level 3 gate ([05dd8c3](https://github.com/dogamujde/fishing-game/commit/05dd8c301ff2ef47c017bd3fbfee1f2a2d134c94)) I played the starter map and found two problems before committing:
1. The "you need to be level 3" message appeared right after the tutorial, before I touched anything. The gate had been saved at the spawn point, so the player started inside it. I moved it to the building door at (328, 100), away from the spawn.
2. The "Lv 3" label above the gate was hard to read on the wall tiles. I made it dark ([level_gate.gd L17](https://github.com/dogamujde/fishing-game/blob/05dd8c301ff2ef47c017bd3fbfee1f2a2d134c94/scripts/level_gate.gd#L17)) and set it to hide once the player reaches the level, so it only shows when it is useful.

#### Testing and Evaluation

For the fight I recorded the same fight before and after the changes ([before](https://github.com/user-attachments/assets/108407d0-8aab-4bad-ab3c-3d5c0397c6e9), [after](https://github.com/user-attachments/assets/f99f6b65-182d-407c-928c-197337725c8e)):

| | Before | After |
|---|---|---|
| Visual sign of getting hit | none, hearts just drop | red flash, then blinking |
| When can I be hit again? | no way to tell | blinking shows the safe time |
| Early dodge press | dropped | "buffered dodge" printed in Output during the fight |
| Hitting the fish while it blocks | (no hitstop yet) | no freeze, only real hits freeze |
| Result screen after the fight | normal speed | normal speed (hitstop reset still works) |

Limits: I am the only person who tested these changes, so they reflect my own play. With more time I would have had other players try the fight and watched whether they could tell when they were safe. The hitstop is too short to show clearly in a 60 fps video, so I checked it by playing.

#### Your Contribution

The testing, the problem notes and the fixes are mine. The fish attacks I tested against were written by David and Dhruv. I used Claude (AI) to help read the fish code and plan the tests. I ran every test and made the decisions myself.

#### Supporting Evidence

- [PR #33](https://github.com/dogamujde/fishing-game/pull/33): the three fixes, each in its own commit, with before and after videos
- [Output screenshot of the buffered dodge](https://github.com/user-attachments/assets/2822705a-7515-47e7-89ca-3dfd8cfae394)
- [Level gate commit 05dd8c3](https://github.com/dogamujde/fishing-game/commit/05dd8c301ff2ef47c017bd3fbfee1f2a2d134c94)

____________________________________________________________________________________________________________________________________________________________________________________________________________________
### Competency Claim(3): Interaction Loops Mastered

**Name:** Doga Mujde  
**GitHub Username:** dogamujde  
**Competency:** Interaction Loops  
**Relevant Game System(s):** the fight loop (player side) and the step from the fight loop back into the progression loop (level gate)  

#### Claim

I am claiming **Mastered** in Interaction Loops for the player side of the fight loop and the level gate. I built the player side of the fight loop: move, read the fish's warning, dodge, attack, get hit, recover. I also built the gate that closes the bigger loop of the game (fish, fight, earn XP, level up, reach a new world). I set the timings so that each fish attack gives the player a fair chance to answer it, and I changed the loop when a new fish attack broke it.

#### Technical Approach

**The fight loop.** Every few seconds the fish winds up (shows "CHARGE!") and then charges. The player's answer is the dodge, and the fish's recovery is the player's chance to attack. I built the player's parts:
- [Arena scene](https://github.com/dogamujde/fishing-game/commit/3a2f1ab7ba8469635e72d5fc17d5949adb907b8f) with walls, so the fight happens in a closed space and the player cannot run away from the loop.
- [Dodge](https://github.com/dogamujde/fishing-game/commit/e27e599d2ccce4b1eb4e13ac4b6b2ed8f9848b92): a 0.15 s dash with invincibility, then a 0.5 s wait. The fish's windup is 0.9 to 1.2 s and it attacks every 3.4 to 4.2 s, so the dodge is always ready again before the next attack. A dodge that is still cooling down when the next attack comes would feel unfair, not hard.
- [Attack](https://github.com/dogamujde/fishing-game/commit/ed500816abcb535c4b746157f4b49b226f7af8e2): a hitbox 20 px in front of the player with a 0.3 s cooldown, so the player can land a few hits while the fish recovers, but cannot win by mashing. Any body with a `take_hit` function can be hit, so David's fish only needed that one function.
- [Hit counter](https://github.com/dogamujde/fishing-game/commit/94d2e4cc1b9d8467e8862eab444595ff24d7d757): `take_damage()` counts hits and sends the `got_hit` signal. The player does not know how many hits lose the fight. Dhruv's fight arena listens to the signal, updates Bryan's hearts and ends the fight at 3 hits. Because of this, the fail state of the loop could be added and changed without touching my code.

**The bigger loop.** A fight win gives XP, XP gives levels, and my [level 3 gate](https://github.com/dogamujde/fishing-game/commit/05dd8c301ff2ef47c017bd3fbfee1f2a2d134c94) turns a level into access to the new world with harder fish. The gate shows "Lv 3" while locked, says why it is locked when the player walks into it, and tells the player when it opens on level up, so the player always knows what the loop is asking for. I put the level check in `GameState.has_level()` so other parts could use the same rule. It is now also used by the fishing spots, the minimap and the level 4 and 5 fences.

#### Development and Iteration

The fight loop worked against the first fish, but David later added a bass with a double dash (two dashes 0.2 s apart). This changed the loop: the player could not answer the second dash after being hit by the first, and two hearts disappeared at once. I changed the loop rather than the fish: after a hit, the player now gets 0.6 s of grace with a red flash and blinking ([037ad50](https://github.com/dogamujde/fishing-game/commit/037ad50ad30282aaf3a0b9875e8daa724820335d)). The grace covers the full double dash, and it makes "get hit" its own step in the loop with a clear end, instead of an instant loss of hearts. I also added a dodge buffer ([8ff8aa8](https://github.com/dogamujde/fishing-game/commit/8ff8aa8914f7ea74326309cc48102d80b59dc482)) so a dodge pressed right at the end of the cooldown is not lost, which kept the "see warning, dodge" step reliable.

#### Testing and Evaluation

I tested the loop in the fight arena against the dummy fish first, then against the real fish. The [after video](https://github.com/user-attachments/assets/f99f6b65-182d-407c-928c-197337725c8e) shows a full loop: the warning, dodges, attacks, two hits with grace between them, and the win screen that sends the player back to the map. For the bigger loop I played the starter map and checked that the gate shows the "Lv 3" label and blocks the player with the lock message before level 3. One limit: the attack has no cooldown display, so the player only learns the 0.3 s rhythm by trying.

#### Your Contribution

I built the arena scene, the dodge, the attack hitbox, the hit counter and its signal, the grace and dodge buffer, and the level gate with `has_level()`. Dhruv built the fight flow, the fail state and the first fish attacks, David built the fish behavior and special moves, Bryan built the hearts, and Dhruv connected my gate to the new world. I used Claude (AI) to help plan the timings and draft code. I typed, tested and tuned it myself.

#### Supporting Evidence

- [PR #33](https://github.com/dogamujde/fishing-game/pull/33): the grace and dodge buffer changes, with videos
- [after video](https://github.com/user-attachments/assets/f99f6b65-182d-407c-928c-197337725c8e): one full fight loop
- [has_level in game_state.gd](https://github.com/dogamujde/fishing-game/blob/main/scripts/game_state.gd#L63-L64) and where others use it: [fishing_spot.gd](https://github.com/dogamujde/fishing-game/blob/main/scripts/fishing_spot.gd#L91), [minimap.gd](https://github.com/dogamujde/fishing-game/blob/main/scripts/minimap.gd#L93), [level_barrier.gd](https://github.com/dogamujde/fishing-game/blob/main/scripts/level_barrier.gd#L14)

____________________________________________________________________________________________________________________________________________________________________________________________________________________
### Competency Claim(4): Engine Usage Mastered

**Name:** Doga Mujde  
**GitHub Username:** dogamujde  
**Competency:** Engine Usage  
**Relevant Game System(s):** player movement, fishing spot, fight arena, level gate, hitstop  

#### Claim

I am claiming **Mastered** in Engine Usage for player movement, the fishing spot, the fight arena, the level gate and hitstop. I used Godot's own building blocks for my systems instead of writing my own versions: physics bodies for movement, Area2D and signals for interaction, an autoload for shared game state, exported properties for tuning, and the SceneTree for timing and scene changes. I applied the same tools to new problems as the game grew, and I chose the engine feature that fit each case.

#### Technical Approach

- **Movement** ([4225367](https://github.com/dogamujde/fishing-game/commit/422536792c8c2cd41fbb5f4ca5c5f1c039a1f631)). The player is a `CharacterBody2D`. I read input with `Input.get_vector()`, which already normalizes the direction, so diagonal movement is not faster, and I move with `move_and_slide()`, so the player slides along walls instead of sticking. I added a [test wall](https://github.com/dogamujde/fishing-game/commit/c2b4ec98aba0386a02367e6babca6929fdf5b38d) to check the collision before the real map existed.
- **Interaction with Area2D and signals.** The [fishing spot](https://github.com/dogamujde/fishing-game/commit/c045d9b91726250c69ab5ff7cba0edcc201dc777) is an `Area2D` that tracks the player with `body_entered` / `body_exited` and sends a `fishing_requested` signal, so the fishing code does not need to know about the spot. I reused the same pattern for the [level gate](https://github.com/dogamujde/fishing-game/commit/05dd8c301ff2ef47c017bd3fbfee1f2a2d134c94) and for the attack hitbox, which uses `get_overlapping_bodies()` and calls `take_hit` on anything that has it.
- **Autoload for shared state.** The level rule lives in the `GameState` autoload as `has_level()` and `level_lock_message()`, and the gate listens to the `leveled_up` signal to update its label. Because it is an autoload, any scene can use it. It is now used by the fishing spots, the minimap and the level 4 and 5 fences too.
- **Exported properties.** `required_level` and `target_scene` (`@export_file("*.tscn")`) on the gate, and every movement, dodge, attack and feel value on the player, are set in the inspector. Teammates could place the gate and pick its world without editing my code.
- **SceneTree and Engine.** The gate changed scenes with `change_scene_to_file.call_deferred()`, because changing the scene inside a physics callback like `body_entered` is not safe. For [hitstop](https://github.com/dogamujde/fishing-game/blob/8ff8aa8914f7ea74326309cc48102d80b59dc482/scripts/player.gd#L221-L225) I set `Engine.time_scale` and reset it with `get_tree().create_timer(duration, true, false, true)`. The last argument makes the timer ignore time scale (otherwise a timer at 0.05 speed would take 20x longer), and the reset is a `Callable` bound to `Engine`, so it still runs after the player node is freed.

#### Development and Iteration

- My first fight arena run showed `Invalid access to property 'position' on Nil`. The `@onready` path in `player.gd` pointed to `$AttackHitbox`, but that node did not exist in the player scene yet, so the variable was null. I learned that `@onready` paths must match the scene tree exactly and added the node with that exact name ([ed50081](https://github.com/dogamujde/fishing-game/commit/ed500816abcb535c4b746157f4b49b226f7af8e2)).
- I turned on Debug > Visible Collision Shapes to size the attack hitbox and the gate's collision shape, and I set shape size inside the `RectangleShape2D` instead of scaling the node, because scaled collision shapes behave badly in Godot physics.
- Later Dhruv changed the gate's scene change to his `GameState.go_to_map()` so fights return to the right world ([0c5f16b](https://github.com/dogamujde/fishing-game/commit/0c5f16bb8e191611cb3d224a14b1bdeb25bc8431)). Because `target_scene` was an exported property and the gate logic was in one function, this was a one-line change for him.

#### Testing and Evaluation

I tested each system in its own small scene before it went into the main map: movement and walls in `main.tscn`, the fight in `fight_arena.tscn`, the gate on the starter map. With collision shapes visible I checked that the player stops at walls, the fishing spot only reacts inside its radius, and the attack only hits bodies in front of the player. For the hitstop I checked that the game returns to normal speed after the fight ends and the player is freed. One limit: the hitstop changes `Engine.time_scale` for the whole game, so if another system also changed the time scale at the same moment, the last reset would win. Right now only Joseph's minigame does this, and it never runs during a fight.

#### Your Contribution

All the systems above are my code, except the later change by Dhruv that I mention. I used the Godot documentation for `get_vector`, `move_and_slide`, `create_timer` and `call_deferred`, and Claude (AI) to explain engine features and draft code. I typed, tested and debugged it myself.

#### Supporting Evidence

- [Player movement commit](https://github.com/dogamujde/fishing-game/commit/422536792c8c2cd41fbb5f4ca5c5f1c039a1f631)
- [Fishing spot commit](https://github.com/dogamujde/fishing-game/commit/c045d9b91726250c69ab5ff7cba0edcc201dc777)
- [Level gate commit](https://github.com/dogamujde/fishing-game/commit/05dd8c301ff2ef47c017bd3fbfee1f2a2d134c94)
- [PR #33](https://github.com/dogamujde/fishing-game/pull/33): hitstop with Engine.time_scale

____________________________________________________________________________________________________________________________________________________________________________________________________________________
### Competency Claim(5): Versioning and Team Development Mastered

**Name:** Doga Mujde  
**GitHub Username:** dogamujde  
**Competency:** Versioning and Team Development  
**Relevant Game System(s):** team Git workflow for my features (fight arena, level gate, game feel)  

#### Claim

I am claiming **Mastered** in Versioning and Team Development for how I used Git and our team's branch and pull request process to deliver my features. I worked on one branch per feature, kept commits small, sent every change through a PR that Dhruv reviewed and merged, and changed how I branched after my first PR caused merge conflicts.

#### Technical Approach

- **One branch per feature.** `doga/fight-arena`, `doga/level-gate` and `doga/game-feel`. Each branch only holds one feature, so a reviewer can check it without other changes mixed in.
- **Small commits with clear messages.** Each commit does one thing and the message says what it does, for example [e27e599](https://github.com/dogamujde/fishing-game/commit/e27e599) "add dodge dash with cooldown and iframes, only on in fight arena" and [8ff8aa8](https://github.com/dogamujde/fishing-game/commit/8ff8aa8914f7ea74326309cc48102d80b59dc482) "add dodge input buffer so a slightly early dodge press isnt lost". If one change breaks something, it can be found and reverted alone.
- **Review before merge.** I never merged my own PRs. Dhruv (our producer) reviewed and merged all of them.
- **Making review easy.** In [PR #33](https://github.com/dogamujde/fishing-game/pull/33) I put before and after videos in the description, so the reviewer could see the change without running the branch.
- **One PR for related changes.** The hit grace, hitstop and dodge buffer all change `player.gd` and the fight feel, so I put them in one PR with four separate commits instead of three PRs. This way they could be tested together, and each commit still shows one change.

#### Development and Iteration

- When I first set up the repo, I pushed my first commits straight to main (project setup, [player movement](https://github.com/dogamujde/fishing-game/commit/422536792c8c2cd41fbb5f4ca5c5f1c039a1f631), [fishing spot](https://github.com/dogamujde/fishing-game/commit/c045d9b91726250c69ab5ff7cba0edcc201dc777)). This was before we had a branch rule. After the team agreed on branches and PRs, all my work went through PRs.
- My fight arena branch ([PR #11](https://github.com/dogamujde/fishing-game/pull/11)) started from an older main. While I worked on it, other PRs changed the same files, so when Dhruv merged it there were conflicts in `project.godot` and `scripts/player.gd` ([753e386](https://github.com/dogamujde/fishing-game/commit/753e3860bd8fee924a38364407b94e548e6a3cbf), merged as [PR #13](https://github.com/dogamujde/fishing-game/pull/13)), and some leftover conflict markers had to be fixed in [PR #14](https://github.com/dogamujde/fishing-game/pull/14).
- I learned from this. After that I started each new branch from the latest main: `doga/level-gate` from main right after PR #18, and `doga/game-feel` from main on Dec 1. Both [PR #19](https://github.com/dogamujde/fishing-game/pull/19) and [PR #33](https://github.com/dogamujde/fishing-game/pull/33) merged with no conflicts.
- When I found that hitstop also played on a blocked hit, I added the fix as a fourth commit on the same open PR ([2ec4c2b](https://github.com/dogamujde/fishing-game/commit/2ec4c2b19fd729f42969554c8eba1226456062b3)) instead of opening a new PR, so the reviewer saw the full feature in one place.

#### Testing and Evaluation

I ran and tested every branch in Godot before opening its PR, so main never got untested code from me. I compare my PRs by how they merged: the fight arena PR needed two extra merge commits and a fix PR from Dhruv, while my two later PRs merged cleanly. One limit: I did not resolve the fight arena conflict myself, Dhruv did, so my evidence is mainly about avoiding conflicts, not fixing them.

#### Your Contribution

The branches, commits and PRs above are mine. Dhruv set up the team branch rules, reviewed my PRs and did the merges. I used Claude (AI) to help plan the work and draft code and commit messages. I typed, tested and committed everything myself.

#### Supporting Evidence

- [PR #11](https://github.com/dogamujde/fishing-game/pull/11): fight arena, the PR that had conflicts
- [PR #14](https://github.com/dogamujde/fishing-game/pull/14): Dhruv's fix for the leftover conflict markers
- [PR #19](https://github.com/dogamujde/fishing-game/pull/19): level gate, merged with no conflicts ([merge commit](https://github.com/dogamujde/fishing-game/commit/1bda851cae6fe7d1665a6e9456bc583aee19758b))
- [PR #33](https://github.com/dogamujde/fishing-game/pull/33): game feel, four small commits and before/after videos ([merge commit](https://github.com/dogamujde/fishing-game/commit/6d86b2d85ed4542620e1f2c3353e7625ca1b41e3))
- Branches: [doga/level-gate](https://github.com/dogamujde/fishing-game/tree/doga/level-gate), [doga/game-feel](https://github.com/dogamujde/fishing-game/tree/doga/game-feel)

____________________________________________________________________________________________________________________________________________________________________________________________________________________
____________________________________________________________________________________________________________________________________________________________________________________________________________________
____________________________________________________________________________________________________________________________________________________________________________________________________________________

## Team Member: David Prado

**GitHub Username:** dprado2023

### Main Role

**AI and Behavior Design.** I worked on making the fish in our game behave differently depending on their type and difficulty. I developed special attack behaviors for regular fish, including the Carp's bubble shield, the Bass's double dash, and the Pike's shockwave. I also worked on expanding the combat system so that fish in the new world would provide more of a challenge instead of being defeated before they could use their attacks. My main focus was making enemy behavior more interesting and giving players different challenges depending on which fish they encounter.

### Sub-Role

**Player Onboarding and Tutorial Design.** I worked on improving the tutorial so that new players could learn the game's controls and combat mechanics through gameplay. I expanded the tutorial based on playtester feedback, focusing on introducing movement, attacking, and dodging in a more controlled sequence. For example, I worked on having the fish remain stationary until the player attacks, then introducing a fish charge so the player can practice dodging before continuing the fight normally.

### Contributions outside of roles

The combat system required more than just enemy behavior, so I also worked on systems that affect how the player experiences and responds to combat.

- **Boss Fight.** I developed the boss's attack behaviors and expanded the encounter with multiple phases, shield periods, and increasingly difficult attacks. I worked on attacks such as the bubble barrage, charge, splash ring, and tsunami, including the safe area that gives the player a way to avoid the tsunami.
- **Player Damage Feedback.** I added a short period of temporary damage immunity after the player gets hit, along with visual feedback to communicate the damage. This prevents the player from taking repeated damage immediately and gives them a chance to recover.
- **Regular Fish Combat.** I developed special moves that give different fish their own attack patterns. The Carp uses a bubble shield, the Bass performs a double dash, and the Pike creates a shockwave. These attacks make players respond differently depending on the fish they are fighting.
- **Tutorial Improvements.** I expanded the combat tutorial based on playtester suggestions, making the fish's behavior more controlled during the instructions and introducing the dodge mechanic through an actual enemy attack.

### Joint contributions

Combat was a group effort. Doga developed the player's movement, dash, and attack hitbox, while other teammates contributed to the combat arena, health UI, animations, and fight result screens. I focused on developing the regular fish special moves, boss behavior and attacks, and the player's damage feedback. I also worked on connecting the tutorial to the combat mechanics so that players could learn the same actions they would use during normal fights.

____________________________________________________________________________________________________________________________________________________________________________________________________________________

### Competency Claim(1): Interaction Loops Mastered

**Name:** David Prado  
**GitHub Username:** dprado2023  
**Competency:** Interaction Loops  
**Relevant Game System(s):** Regular fish combat, special fish attacks, player damage and immunity, and the boss fight

#### Claim

I am claiming Mastered in Interaction Loops because I designed and implemented several of the repeated gameplay interactions that make our fish fights engaging. My work focused on making regular fish and the boss respond to the player's actions instead of simply waiting to be attacked. I worked on different fish attack patterns, boss attack phases, and player damage feedback so that combat becomes a cycle of recognizing an attack, responding to it, attacking the fish, and adjusting to what happens next.

#### Technical Approach

The regular fish fights use different attack behaviors to make each encounter feel different. Rather than having every fish use the same attack, I worked on special moves that give different fish their own combat patterns. For example, the Carp can use a bubble shield, the Bass can perform a double dash, and the Pike can create a shockwave. These attacks make the player respond differently depending on which fish they are fighting. The player has to recognize what the fish is preparing to do and decide when to attack or dodge.

I also worked on the boss fight, which builds on the regular fish combat system but introduces a longer encounter with multiple phases. The boss uses attacks such as charging toward the player, shooting bubbles, and creating splash attacks. Its behavior changes as the fight progresses, including shield phases and a more aggressive final phase. This gives the player a reason to adjust their strategy instead of repeating the same action throughout the entire encounter.

Another part of this loop is what happens when the player gets hit. I worked on adding a short period of damage immunity after the player takes damage. Without this, multiple attacks happening close together could cause the player to lose health repeatedly before having a chance to react. The temporary immunity gives the player a brief opportunity to recover and continue the fight. Visual feedback, such as the player flashing after being hit, also helps communicate that damage has occurred.

#### Development and Iteration

One issue I considered while developing the fish fights was that regular fish could feel too similar if they all behaved the same way. I worked on adding special attacks to give different fish their own identities and make encounters require different responses. The bubble shield, double dash, and shockwave each change how the player approaches the fight.

I also expanded the boss fight beyond a normal fish encounter. Instead of having the boss use one repeated attack pattern, I worked on adding different attacks and phases so the fight could become more challenging over time. I added a more aggressive behavior after the boss's shield phases, along with the tsunami attack. For the tsunami, I worked on incorporating a safe area into the attack so the player has to recognize where to move instead of simply trying to outrun the attack.

I also worked on improving the player's ability to recover from taking damage. The short immunity period helps prevent consecutive hits from feeling unfair, especially when several attacks are close together. This made the interaction between enemy attacks and player health more manageable.

#### Testing and Evaluation

I tested the regular fish fights and boss fight by playing through encounters and checking whether the fish attacks were functioning as intended. I checked that the different special moves could occur, that the player could respond to attacks, and that the boss changed its behavior during the fight.

I also checked the player damage behavior to make sure that getting hit did not immediately result in repeated damage from the same sequence of attacks. The temporary immunity and visual feedback help make it clearer when the player has been hit and when they have an opportunity to recover.

The boss fight required additional testing because its different phases and attacks have to work together. I checked that the shield phases, more aggressive behavior, and special attacks fit into the same encounter rather than interrupting one another.

One limitation is that the combat difficulty still depends on the balance between attack timing, player movement, and the amount of time the player has to react. These values can still be adjusted to make the encounters more challenging without making them feel unfair.

#### Your Contribution

I worked on the regular fish special attacks, boss fight behavior and attacks, and the player's temporary damage immunity after being hit. I focused on making enemy behavior more varied and making the combat loop feel responsive.

Doga worked on the player's movement and dodge mechanics, while other teammates contributed to the combat arena, health UI, animations, and other parts of the fight system. My work focused on the fish behavior, boss encounter, and the way those attacks interact with the player.

I used AI assistance to help draft and debug portions of the GDScript code. I made decisions about the attack behaviors, how the different fish should fight, how the boss should progress through its phases, and how the player should respond to damage. I also tested and adjusted the mechanics in the game.

#### Supporting Evidence

- https://github.com/dogamujde/fishing-game/blob/main/scripts/fight_fish.gd - Regular fish special attack implementation: Contains the different attack behaviors for regular fish
- https://github.com/dogamujde/fishing-game/blob/main/scripts/fight_fish.gd - Carp bubble shield, Bass double dash, and Pike shockwave behavior: Contains the special attack implementations for all three fish.
- https://github.com/dogamujde/fishing-game/blob/main/scripts/boss_fish.gd - Boss fight implementation and attack patterns: Contains the boss's charge, bubble barrage, splash, and tsunami attacks.
- https://github.com/dogamujde/fishing-game/blob/main/scripts/boss_fish.gd - Boss shield phases and final aggressive phase: Contains the shield phase transitions and boss evolution
- https://github.com/dogamujde/fishing-game/blob/main/scripts/player.gd - Player damage and temporary immunity implementation: Contains the damage immunity timer and flashing visual feedback

____________________________________________________________________________________________________________________________________________________________________________________________________________________

### Competency Claim(2): Interaction Design Mastered

**Name:** David Prado  
**GitHub Username:** dprado2023  
**Competency:** Interaction Design  
**Relevant Game System(s):** Fish attack warnings, boss attack telegraphs, player damage feedback, temporary immunity, and the player tutorial

#### Claim

I am claiming Mastered in Interaction Design because I worked on making the game's combat and tutorial interactions easier for players to understand. My work focused on giving players enough information to recognize enemy attacks, understand when they have taken damage, and learn how to respond to different situations. I also expanded the tutorial based on playtester feedback so that players could learn the controls through actual gameplay rather than only reading instructions.

#### Technical Approach

A major part of my work was improving the way fish communicate their attacks. In a combat game, players need to understand when an enemy is preparing to attack so they have time to respond. I worked on the fish attack behaviors and their warning periods so that attacks are not completely unexpected. The player can observe the fish preparing an attack and use that information to decide when to dodge or attack.

I also worked on the boss fight, which required more noticeable communication because its attacks are more complicated than those of regular fish. The boss uses different attacks, including charges, bubble attacks, splash attacks, and the tsunami. These attacks need to give the player enough information to understand what is happening and react appropriately. For example, the tsunami includes a warning period and a safe area, giving the player a clear objective during the attack instead of leaving them unsure where to go.

Another important interaction is the feedback the player receives after taking damage. I added a short period of damage immunity after a hit, along with visual feedback that makes the player flash. This helps communicate that the player has been hit and prevents the player from taking repeated damage immediately. It also makes the damage interaction easier to understand because the player can see that something happened rather than relying only on the health display.

I also worked on the tutorial to make the controls and combat mechanics easier to learn. The tutorial introduces the player to movement, attacking, and dodging in a more interactive way. For example, during the dodge portion, the fish should remain stationary until the player attacks. When the fish begins its charge, the tutorial can pause the action and explain that the player needs to dodge. Once the player successfully dodges, the tutorial can let the fight continue normally. This teaches the player through an actual encounter rather than explaining the entire combat system before they have experienced it.

#### Development and Iteration

The tutorial needed additional work because simply telling players which buttons to press did not necessarily mean they understood how those controls worked during combat. Based on playtester suggestions, I worked on expanding the tutorial so that it introduces actions in a more controlled sequence.

One change was making the fish remain stationary until the player performs the first attack. This gives the player time to understand the attack control without immediately having to deal with an enemy that is moving around. For the dodge section, I wanted the fish to charge toward the player so that the player could practice dodging in a realistic situation. I also worked on making the tutorial pause or emphasize the action during this moment, so the player understands that dodging is the intended response.

I also considered how the boss communicates its more complicated attacks. A large attack such as the tsunami needs more than just damage to feel understandable. I worked on adding a warning and a safe area so that players have a chance to recognize the danger and move to the correct location.

The player's damage feedback also needed to communicate what was happening without making the player feel helpless. The temporary immunity after being hit gives the player a chance to recover, while the flashing effect communicates the damage state visually.

#### Testing and Evaluation

I tested the tutorial by going through its steps and checking whether each action could be understood before moving to the next one. I also considered the feedback from playtesters when deciding which parts needed more explanation or a more controlled introduction.

For combat, I tested the fish attack warnings and boss attacks to make sure the player had an opportunity to recognize an incoming attack. I also checked the damage feedback to make sure the player could tell when they had been hit and that the temporary immunity prevented immediate repeated damage.

The tutorial changes were intended to make the first combat encounter less confusing, especially for players who had not played the game before. One limitation is that players can still learn at different speeds, and the tutorial may need further adjustment based on additional playtesting. Some players may understand the controls quickly, while others may need more time or clearer instructions.

#### Your Contribution

I worked on the fish and boss attack behaviors, attack warnings and timing, the player's temporary damage immunity and visual feedback, and improvements to the tutorial. I also used playtester feedback to identify parts of the onboarding experience that needed to be clearer.

Doga contributed to the player's movement and dodge mechanics, while other teammates worked on parts of the combat UI, animations, and other gameplay systems. My contribution focused on making the interactions easier to understand and improving how the game teaches players to respond to enemy behavior.

I used AI assistance to help draft and debug portions of the GDScript code. I made the design decisions about how the tutorial should introduce combat, how attacks should be communicated, and how the player should receive feedback after taking damage. I tested the changes in the game and adjusted the behavior based on how the interactions felt.

#### Supporting Evidence

- https://github.com/dogamujde/fishing-game/blob/main/scripts/fight_arena.gd - Tutorial implementation and changes based on playtester feedback: Contains the scripted first-fight tutorial and its progression
- https://github.com/dogamujde/fishing-game/blob/main/scripts/fight_arena.gd - Tutorial movement, attack, and dodge sequence: Shows how the tutorial introduces combat through gameplay
- https://github.com/dogamujde/fishing-game/blob/main/scripts/fight_fish.gd - Fish attack warning and wind-up behavior: Contains attack warning messages and preparation periods
- https://github.com/dogamujde/fishing-game/blob/main/scripts/boss_fish.gd - Boss attack warnings and tsunami safe area: Contains attack warnings, the tsunami countdown, and the safe zone
- https://github.com/dogamujde/fishing-game/blob/main/scripts/player.gd - Player damage flash and temporary immunity implementation: Shows how the player receives visual feedback after taking damage
 - https://github.com/dogamujde/fishing-game/blob/main/scripts/text_box.gd - Tutorial dialogue system: Contains the text box system used to display instructions.
____________________________________________________________________________________________________________________________________________________________________________________________________________________

### Competency Claim(3): System Interrelations Mastered

**Name:** David Prado  
**GitHub Username:** dprado2023  
**Competency:** System Interrelations  
**Relevant Game System(s):** Regular fish AI, boss fight phases, player health and damage, dodge mechanics, and tutorial progression

#### Claim

I am claiming Mastered in System Interrelations because my work involved connecting several gameplay systems that depend on one another. The fish behavior, player movement, damage system, attack warnings, boss phases, and tutorial all affect how the player experiences combat. While working on the fish and boss fights, I had to consider how changes to one system would affect the others. For example, an enemy attack is only useful if the player has a reasonable way to recognize and avoid it, and a boss phase only works if the player can understand what changed and respond to it.

#### Technical Approach

The regular fish combat system depends on both enemy behavior and player actions. Fish need to decide when to move, prepare an attack, and perform that attack, while the player needs to recognize the behavior and respond by attacking or dodging. I worked on giving different fish their own special moves, including the Carp's bubble shield, the Bass's double dash, and the Pike's shockwave. These moves change the way the player interacts with each fish and make the enemy behavior an important part of the combat system.

The player damage system also affects how these encounters work. When an enemy attack connects, the player loses health and receives a short period of immunity. This connects enemy attack timing with the player's ability to recover. Without this interaction, attacks that happen close together could cause the player to lose health repeatedly. The temporary immunity gives the player a chance to recover, while the visual feedback helps communicate the damage state.

The boss fight required even more coordination between systems. The boss has multiple phases, different attacks, and shield periods that affect when the player can damage it. The player's ability to attack, dodge, and survive has to work alongside these boss states. I worked on the boss behavior so that its attacks and phases create a progression throughout the encounter rather than functioning as unrelated mechanics.

The tsunami is an example of several systems working together. The boss needs to enter the correct attack state, give the player a warning, and create a dangerous area while also providing a safe area where the player can avoid the attack. This means the boss's behavior, the arena layout, the warning information, and the player's movement all have to work together for the attack to be understandable and playable.

The tutorial also depends on these same systems. It introduces the player to movement, attacking, and dodging before expecting them to use those mechanics during a normal fight. The dodge tutorial, for example, uses the fish's charge behavior to teach the player how to respond to an incoming attack. This connects onboarding directly to the combat system instead of teaching controls separately from the gameplay.

#### Development and Iteration

One of the main challenges was making sure that new combat mechanics did not create problems for systems that were already working. Adding a stronger enemy attack is not just a change to the fish AI. It also affects how much time the player has to react, how the dodge mechanic works, how much damage the player can take, and how difficult the encounter feels.

I had to consider these relationships when developing the boss fight. Adding more attacks made the fight more interesting, but it also meant that the boss needed clear warnings and enough time between attacks for the player to respond. The shield phases also changed the normal attack-and-damage interaction because the player could not simply damage the boss continuously. The player needed to survive the phase and then take advantage of the opportunity to attack when the shield was no longer active.

The tsunami was another example where the initial idea needed to be adjusted. An attack that covers the arena without a clear way to avoid it can feel unfair because the player has no meaningful response. I worked on incorporating a safe zone so that the player has a specific place to move during the attack. This made the boss attack depend on the arena and the player's movement rather than just applying damage.

I also considered how the tutorial interacts with the combat system. If the fish moves and attacks before the player understands the controls, the tutorial becomes harder to follow. Keeping the fish stationary during the initial attack instruction and introducing the charge during the dodge section allows the tutorial to control when the player encounters each mechanic.

#### Testing and Evaluation

I tested the interactions between the fish behavior and player actions by playing through regular fights and checking that the different attacks could be recognized and avoided. I also tested the boss encounter to make sure its attacks and phases worked with the player's movement, health, and ability to damage the boss.

I paid particular attention to situations where one system could interfere with another. For example, I checked the player's ability to recover after taking damage and considered whether consecutive enemy attacks would make the encounter unfair. I also checked that the boss's shield phases and attacks worked together instead of leaving the player without a clear objective.

The tutorial was another important part of evaluation because it needed to teach the same mechanics that the player would use later. I used playtester feedback to identify areas where the instructions needed to be clearer and expanded the tutorial to introduce actions in a more controlled way.

One limitation is that the balance between enemy difficulty, attack timing, and player recovery can still be improved. Additional playtesting would help identify whether certain attacks are too difficult to avoid or whether the tutorial provides enough information for players who are completely new to the game.

#### Your Contribution

I worked on the regular fish attack behaviors, boss fight mechanics and phases, player damage immunity, and tutorial improvements. These contributions required me to consider how enemy behavior interacts with player movement, health, attack timing, and the information provided to the player.

Doga worked on the player's movement and dodge mechanics, while other teammates contributed to the combat arena, health UI, animations, and other systems. My work focused on the behavior and design of the enemies and on making sure those behaviors worked with the player's existing mechanics.

I used AI assistance to help draft and debug portions of the GDScript code. I made the decisions about the different fish attack patterns, boss behavior, the need for a tsunami safe area, player recovery after taking damage, and how the tutorial should introduce the combat mechanics. I tested the changes in the game and adjusted them as the different systems came together.

#### Supporting Evidence

- https://github.com/dogamujde/fishing-game/blob/main/scripts/fight_fish.gd - Regular fish AI and special attack implementation: Shows how different enemy behaviors interact with player combat
- https://github.com/dogamujde/fishing-game/blob/main/scripts/boss_fish.gd - Boss fight behavior and phase implementation: Contains the boss AI, attacks, and phase progression
- https://github.com/dogamujde/fishing-game/blob/main/scripts/boss_fish.gd - Boss shield phases and attack transitions: Shows how boss health affects its behavior and attack difficulty
- https://github.com/dogamujde/fishing-game/blob/main/scripts/boss_fish.gd - Tsunami attack and safe area implementation: Shows how the tsunami connects boss behavior, arena positioning, and player movement
- https://github.com/dogamujde/fishing-game/blob/main/scripts/player.gd - Player health, damage, and temporary immunity implementation: Shows how enemy attacks interact with player health and damage recovery
- https://github.com/dogamujde/fishing-game/blob/main/scripts/fight_arena.gd - Tutorial changes connecting player controls to fish combat: Shows how the tutorial uses actual enemy behavior to teach combat mechanics
- https://github.com/dogamujde/fishing-game/blob/main/scripts/fight_arena.gd - Combat arena scene: Shows how the player, fish, and combat environment are connected.

____________________________________________________________________________________________________________________________________________________________________________________________________________________
____________________________________________________________________________________________________________________________________________________________________________________________________________________
____________________________________________________________________________________________________________________________________________________________________________________________________________________
## Team Member: Bryan Arredondo

**GitHub Username:** bryanarredondo

### Main Role

**User Interface and Input.** I added controller bindings for movement, fishing, combat, and menu navigation. I updated on-screen prompts to match the active input
device and added keyboard and controller labels to the accessibility page. I also built the title screen and added a pause menu with Sound Settings, Accessibility, 
and Return to Title. The title screen and pause menu share the same Main Volume and Music Volume controls.

### Sub-Role

**Art Direction and Gameplay Communication.** I worked on the visual presentation of the title screen and used full and empty heart icons to show health during fights, I also made the controls easier to read by showing button labels that match the input device the player is 
using.

### Contributions outside of roles
- **New-game state reset.** I updated the game’s startup flow so starting a new run after returning to the title screen resets the player’s level, XP, tutorial progress,
 and pending fight state.
- **Audio routing.** I created a dedicated Music bus in Godot and routed the title screen, map, and fight music through it. This lets players adjust the soundtrack 
separately from the overall game volume.


### Joint contributions
- **Accessibility and settings.** I extended Dhruv’s existing accessibility menu with controller labels and used it as the basis for the shared title and pause settings.
- **Combat and tutorials.** I integrated my HUD and controller prompts with the team’s existing damage, dodge, and tutorial systems. The combat system reports hits to 
the HUD, and the tutorial text uses the active input device to display the correct controls.
- **Minimap.** I added a feature to the team’s existing minimap that temporarily hides a fishing spot’s marker when the player fails the encounter. The marker 
reappears once the short cooldown ends. I also designed the lock icons for locked fishing areas.
____________________________________________________________________________________________________________________________________________________________________________________________________________________

### Competency Claim(1): Interaction Design, Mastered

**Name:** Bryan Arredondo  
**GitHub Username:** bryanarredondo  
**Competency:** Interaction Design  
**Relevant Game System(s):** Controller support

#### Claim

I am claiming Mastered in Interaction Design for making the fishing game’s controls and combat feedback easier to read during play. I added controller support and made 
on-screen prompts respond when the player switches between keyboard and controller. I also added a hearts HUD so players can see how many hits they can still take 
during a fish fight.

#### Technical Approach

I mapped controller buttons to the same Godot input actions used by the keyboard. GameState tracks the most recent input device and emits a signal when it changes. 
The fishing minigame and tutorial text use that state to show the right button for the current action. For example, when a fish bites, the cue tells a keyboard player 
to press Space and a controller player to press the corresponding face button. I also updated the accessibility menu to show keyboard and controller bindings side by 
side, so players can look up controls before they need them [36b86fa](https://github.com/dogamujde/fishing-game/commit/36b86fa89af8e4159711617d1655f2146da678ab)
For combat, I connected the hearts HUD to the player’s hit signal. A fight starts with three full hearts, and one becomes empty each time the player takes damage. 
When the final heart empties, the fight ends. Full and empty heart icons show both the player’s remaining health and how much they’ve lost. 
[d9b7cb1](https://github.com/dogamujde/fishing-game/commit/d9b7cb181ac7ee6fcf0698ee0a361eab5720673c)
#### Development and Iteration
The original fishing tutorial told players to press Space to hook a fish. Once I added controller bindings, that instruction could point to the wrong control during a 
timed interaction. I replaced the fixed key name with a prompt that updates when the player changes devices and applied the same approach to reeling and combat 
instructions. ([36b86fa](https://github.com/dogamujde/fishing-game/commit/36b86fa89af8e4159711617d1655f2146da678ab)).

#### Testing and Evaluation
I tested the controls with both keyboard and controller across the title screen, fishing map, fishing minigame, and fight arena. I checked menu navigation, movement, 
interacting with fishing spots, hooking and reeling, attacking, and dodging. Wherever the game showed an action prompt, I switched between keyboard and controller and 
checked that the prompt updated to match the active device. For example, the bite prompt showed Space when I used the keyboard and the A button when I switched to 
controller.

#### Your Contribution
I added the controller bindings and input-device tracking, updated the in-game prompts and accessibility labels, and implemented the hearts HUD. I built on the team’s 
existing accessibility menu, tutorial text box, and combat system. I used ChatGPT to help generate and revise GDScript for displaying keyboard and controller prompts. 

#### Supporting Evidence
- [36b86fa](https://github.com/dogamujde/fishing-game/commit/36b86fa89af8e4159711617d1655f2146da678ab) — Added controller support and updated prompts to match the 
input device.
- [d9b7cb1](https://github.com/dogamujde/fishing-game/commit/d9b7cb181ac7ee6fcf0698ee0a361eab5720673c) — Added the hearts HUD that updates when the player takes damage.
____________________________________________________________________________________________________________________________________________________________________________________________________________________

### Competency Claim(2): Design Context, Mastered

**Name:** Bryan Arredondo  
**GitHub Username:** bryanarredondo  
**Competency:** Design Context  
**Relevant Game System(s):** Keyboard and controller input, fishing prompts, and the pause menu

#### Claim
I am claiming Mastered in Design Context for adapting our fishing game to familiar Xbox and PlayStation controller conventions. I used the same primary button for 
confirming a menu choice and interacting in the game, gave players the option to move with the left stick or D-pad, and labeled the controls using the markings players 
see on each controller.

#### Technical Approach
On Xbox, the bottom face button, **A**, is commonly used to confirm. On PlayStation, the button in the same position is **Cross (✕)**. Cross has long been used to 
confirm in PlayStation releases. I followed the bottom-button convention by mapping **A / Cross** to menu selection, interaction, and hooking a fish. The first button 
a controller player uses to start the game is also the button they use for its main interaction.
[Commit `36b86fa`](https://github.com/dogamujde/fishing-game/commit/36b86fa89af8e4159711617d1655f2146da678ab)
I mapped movement to the **left stick and D-pad** and used **Menu / Options** to open the in-game menu. In combat, I put attack on **RB / R1** and dodge on
 **B / Circle**. That placement lets a player move with their left thumb, attack with their right index finger, and keep their right thumb near dodge. The accessibility 
page lists both platforms’ button names so players can identify the correct input on the controller they’re holding. 
[Commit `36b86fa`](https://github.com/dogamujde/fishing-game/commit/36b86fa89af8e4159711617d1655f2146da678ab)

#### Development and Iteration
The fishing instructions originally named keyboard keys directly. After adding controller mappings, I made the prompts change with the active device so the bite cue 
could tell players which button to press during the short window to hook a fish. I also included PlayStation symbols alongside Xbox labels in the accessibility menu. 
[My controller commit](https://github.com/dogamujde/fishing-game/commit/36b86fa89af8e4159711617d1655f2146da678ab)

#### Testing and Evaluation
I checked keyboard and controller inputs across the title screen, map, fishing minigame, and fight arena. I tested menu selection, movement, hooking, attacking, and 
dodging. Where prompts were visible, I switched input devices and checked that the labels changed with them. For example, the bite cue showed **Space** for keyboard 
input and the corresponding face button for controller input.


#### Your Contribution
I added the controller mappings, updated the prompts to use the active input device, and added controller-specific labels to the existing accessibility menu. I used 
ChatGPT to help draft and troubleshoot the GDScript that displays Xbox and PlayStation button labels in the accessibility menu and gameplay prompts.

#### Supporting Evidence
- [36b86fa](https://github.com/dogamujde/fishing-game/commit/36b86fa89af8e4159711617d1655f2146da678ab) — My controller mappings, device-aware prompts, and accessibility 
labels.
____________________________________________________________________________________________________________________________________________________________________________________________________________________
### Competency Claim(3): Engine Usage, Mastered

**Name:** Bryan Arredondo  
**GitHub Username:** bryanarredondo  
**Competency:** Engine Usage  
**Relevant Game System(s):** Pause menu, sound settings, controller input, and fight HUD

#### Claim
I am claiming Mastered in Engine Usage for using Godot’s scene tree, audio buses, Input Map, and signals to build features that work across the fishing game. My main 
contribution was a shared settings menu that players can open from the title screen or during gameplay. I also added controller support and a fight HUD that updates 
when the player takes damage.

#### Technical Approach
I extended the existing accessibility menu, which is loaded as a `CanvasLayer` autoload, to share settings pages between the title screen and gameplay. During play, 
pressing Esc or Menu/Options opens a pause menu with Resume, Sound Settings, Accessibility, and Return to Title. I used `SceneTree.paused` to stop gameplay and kept 
the menu in `PROCESS_MODE_ALWAYS` so its buttons still work. Return to Title unpauses the scene tree before changing scenes, and Start Game resets run-specific state 
through the `GameState` autoload. [4c13098](https://github.com/dogamujde/fishing-game/commit/4c1309808ec18537e8b95f553497c07e75ef1818)

For the volume sliders, I routed the soundtrack through a **Music** bus that feeds into **Master**. The Music Volume slider changes the soundtrack level, while Main 
Volume adjusts the full mix, including sound effects. Both the title screen and pause menu access the same audio buses, so changes carry across scene transitions during 
the session. [4c13098](https://github.com/dogamujde/fishing-game/commit/4c1309808ec18537e8b95f553497c07e75ef1818)

I also added controller bindings to the existing Godot Input Map actions. The `GameState` autoload tracks which device the player is using and emits a signal when it 
changes. The fishing minigame and tutorial text use that signal to update their prompts. In the fight arena, I connected the player’s `got_hit` signal to the hearts 
HUD so it reflects the damage the player has taken. [Controller support](https://github.com/dogamujde/fishing-game/commit/36b86fa89af8e4159711617d1655f2146da678ab) · 
[Fight HUD](https://github.com/dogamujde/fishing-game/commit/d9b7cb181ac7ee6fcf0698ee0a361eab5720673c)

#### Development and Iteration
Esc originally opened the accessibility page directly. As I added sound settings and Return to Title, I introduced a pause menu so players could choose which page to 
open. I made Back return to the parent menu and reused the settings pages from the title screen. That let both entry points share the slider code and accessibility 
controls. [4c13098](https://github.com/dogamujde/fishing-game/commit/4c1309808ec18537e8b95f553497c07e75ef1818)

#### Testing and Evaluation
I checked that Esc opened the pause menu during gameplay and that I could open Accessibility, go back, and resume. I tested the Music bus by muting it and checking 
that the title soundtrack went silent. For controller support, I switched between keyboard and controller across the title screen, map, fishing minigame, and fight 
arena and checked that the visible prompts followed the active device.

#### Your Contribution
I extended the team’s accessibility menu to add the pause flow, sound settings, and Return to Title. I set up the Music bus and connected the volume sliders. I also 
implemented controller input tracking, device-aware prompts, and the fight hearts HUD. I used ChatGPT to work through Godot implementation steps and review the menu 
and input changes.

#### Supporting Evidence
- [4c13098](https://github.com/dogamujde/fishing-game/commit/4c1309808ec18537e8b95f553497c07e75ef1818) — Shared title and pause settings, scene transitions, and the 
Main Volume and Music Volume sliders.
- [36b86fa](https://github.com/dogamujde/fishing-game/commit/36b86fa89af8e4159711617d1655f2146da678ab) — Controller bindings, device tracking, and signal-driven prompt 
updates.
- [d9b7cb1](https://github.com/dogamujde/fishing-game/commit/d9b7cb181ac7ee6fcf0698ee0a361eab5720673c) — Fight HUD and heart updates connected to the player’s hit signal.
____________________________________________________________________________________________________________________________________________________________________________________________________________________

### Competency Claim(4): Versioning and Team Development, Mastered

**Name:** Bryan Arredondo  
**GitHub Username:** bryanarredondo  
**Competency:** Versioning and Team Development  
**Relevant Game System(s):** Title screen, fight HUD, pause menu, and sound settings

#### Claim
I am claiming Mastered in Versioning and Team Development for using feature branches, focused commits, and pull requests to integrate my UI work into our team’s 
fishing game. I organized commits around individual changes so teammates could see what each change did and review it in context.

#### Technical Approach
I developed the title screen and hearts HUD on the `bryan/game-screens-and-hud` branch. I committed the hearts HUD and the title screen separately because they affected
 different parts of the game. I submitted both through PR 20, which a teammate merged into `main`. The pull request shows how my work moved from a feature branch into 
the shared project. [Hearts commit](https://github.com/dogamujde/fishing-game/commit/d9b7cb181ac7ee6fcf0698ee0a361eab5720673c) · 
[Title screen commit](https://github.com/dogamujde/fishing-game/commit/97ff09f) · [PR #20](https://github.com/dogamujde/fishing-game/pull/20)

#### Development and Iteration
For the pause and settings work, I had two changes in `scenes/fight_arena.tscn`. One routed the fight and boss music to the Music bus, and the other removed the 
orange dodge meter. I used GitHub Desktop’s line selection to include the audio routing in the settings commit and leave the meter removal out of that commit. 
This gave teammates one diff to review for the pause menu and sound settings, even though another change touched the same scene. 
[Settings commit `4c13098`](https://github.com/dogamujde/fishing-game/commit/4c1309808ec18537e8b95f553497c07e75ef1818)

#### Your Contribution
I implemented the UI changes, organized them into commits, and submitted the title screen and hearts HUD for integration. A teammate merged PRs.

#### Supporting Evidence
- [d9b7cb1](https://github.com/dogamujde/fishing-game/commit/d9b7cb181ac7ee6fcf0698ee0a361eab5720673c) — Added the fight hearts HUD.
- [97ff09f](https://github.com/dogamujde/fishing-game/commit/97ff09f) — Added the title screen as a separate commit.
- [PR #20](https://github.com/dogamujde/fishing-game/pull/20) — Integrated the title screen and hearts HUD from my feature branch.
- [4c13098](https://github.com/dogamujde/fishing-game/commit/4c1309808ec18537e8b95f553497c07e75ef1818) — Grouped the pause menu and sound settings in a focused commit.

____________________________________________________________________________________________________________________________________________________________________________________________________________________

### Competency Claim(5): Evaluation and Iteration, Mastered

**Name:** Bryan Arredondo  
**GitHub Username:** bryanarredondo  
**Competency:** Evaluation and Iteration  
**Relevant Game System(s):** Title screen, sound settings, and controller navigation

#### Claim
Claiming Mastered in Evaluation and Iteration for testing the title screen and sound settings with a controller, identifying where navigation stopped working, and 
updating the menus so players can adjust audio and return to the title screen using the controller.

#### Technical Approach
I updated the sound settings so controller focus moves to a volume slider when the panel opens. This lets the player move between sliders and adjust their values 
with the directional controls. I also made the controller’s B button close the settings panel and restored focus to the title menu so the player can immediately 
navigate and select an option again.

#### Development and Iteration
On launch, Start Game was highlighted, and I could move between title menu options. After opening sound settings, I 
could neither adjust the sliders nor back out with B. I also found that returning to the title screen left the controller unable to select menu options. Those 
observations guided the changes to focus when entering and leaving settings. I used the full menu flow as the check for the fix: open sound settings, adjust a 
slider, press B, then move to and select a title menu option.

#### Your Contribution
I identified the controller navigation issues by trying the menu flow in-game and updated how the title screen and sound settings handle focus and the B button.

#### Supporting Evidence
- [9daee3a](https://github.com/dogamujde/fishing-game/commit/9daee3a3bc7714513959ab45c59c029b7d796bd8) — Fixed controller navigation so players can adjust the 
volume sliders, press B to close sound settings, and select an option on the title menu again.
____________________________________________________________________________________________________________________________________________________________________________________________________________________
____________________________________________________________________________________________________________________________________________________________________________________________________________________
____________________________________________________________________________________________________________________________________________________________________________________________________________________

## Team Member: Joseph Tran

**GitHub Username:** blumako

### Main Role
Gameplay Systems Programmer. I built the fishing minigame end to end: the scene/UI (`fishing_minigame.tscn`), its script (`fishing_minigame.gd`), and the two Resources that configure it, `FishType` (`fishtype.gd`) and `RodType`. The minigame reports its result to the rest of the game through the `fishing_finished(success, fish, value)` signal. I also tuned the difficulty and XP progression of fish in the Inspector.

### Sub-Role
Audio. I chose, imported and wired up the game's music and sound effects, and made them respond to game events.

I used various sound and music files to enhance game juice and feel. Music for the title screen, worlds, victory and lose sounds, boss fight music as well as regular fight music. I also added sound effects such as an attack sound that randomly changes pitch so each consecutive hit sounds different, a splash when a fish is caught, a wind sound when the player dashes, a hit sound when a player takes damage, a cast audio when the player casts their fishing rod, a popping bubble noise when the player gets the bubble treasure in the fishing minigame, and finally catch fail and hook sounds for the minigame sound effects as well.

### Contributions outside of roles
Resolved merge conflicts in `fight_arena.tscn`, `title_screen.tscn`, `title_screen.gd` and `player.gd` so that both branches' work was kept and don't conflict. 

### Joint contributions
The fight arena, player and boss code made by Doga and David respectively, read my `FishType` Resource (`is_boss`, `xp`, `pattern`) I created the default fish carp resource, and I added audio calls (and a fade in this case) to scripts that teammates own such as in fight_arena.gd:  https://github.com/dogamujde/fishing-game/blob/98ab50bbd8b73a0a44c96e43f041ddcd39049f2e/scripts/fight_arena.gd#L339-L351
Resource inheritance: https://github.com/dogamujde/fishing-game/blob/98ab50bbd8b73a0a44c96e43f041ddcd39049f2e/Resources/Fish/Boss.tres#L1-L18
const DEFAULT_FISH := preload("res://Resources/Fish/Carp.tres")

____________________________________________________________________________________________________________________________________________________________________________________________________________________

### Competency Claim(1): Game Systems [Mastered]

**GitHub Username:** [blumako]
**Relevant Game System(s):** Fishing minigame, `FishType`, `RodType`

#### Claim
I implemented the fishing minigame as a state machine driven by Resources, extended it with an optional treasure "bubble" mechanic, and tuned the difficulty progression of the fish.

#### Technical Approach
**Scene structure.** The minigame is a `CanvasLayer` scene containing the bar track, catch bar, fish icon, treasure icon, progress meter, name label, sound players and a particle burst. The script finds its nodes through unique names (`%BarTrack`, `%CatchBar` etc.), so the layout can be rearranged in the editor without breaking the script. Bar and fish positions are stored as 0 to 1 values and converted to pixels from the track's size, so the logic does not depend on the UI's dimensions.

**State machine.** The minigame moves through `CASTING, BITE, HOOK, PLAY, END` inside `_physics_process`. In `PLAY`, the player holds a button to push the catch bar up against gravity and drag, with a damped bounce at the ends of the track. The fish follows one of four movement patterns chosen by `FishType.pattern`, scaled by its difficulty. Catch progress rises while the bar overlaps the fish and drains otherwise.

**Data-driven design.** Both inputs to the minigame are Resources, so content is data rather than code:
- `FishType` defines a fish: name, sprite or animation frames, tint, `is_boss`, bite timing, treasure chance, difficulty, movement pattern and XP. Numeric properties use `@export_range` to keep Inspector values in bounds.
- `RodType` defines the player's equipment. The minigame reads its bar acceleration, drag, gravity and size bonus, plus multipliers for bite rate, hook window, hit freeze, escape drain and treasure chance.

The same `FishType` is read by other systems: the fight arena uses `is_boss` to choose the boss script and music, and `xp` for the reward, and the boss script reads `pattern`. I chose Resources over hard-coded values or per-fish scripts so fish and rods can be duplicated and tuned in the editor, and so the minigame and the fight read one definition that can't drift apart.

**Treasure.** The treasure spawns at a random height on the track when the fish is hooked. The bar must overlap it for 1.5 cumulative seconds, and the time drains slowly when the bar leaves, so brief slips are forgiven. Collecting it gives +50% XP, awarded only if the fish is caught. A rod's treasure multiplier raises the spawn chance.

**Difficulty progression.** Each fish's challenge is set by two data fields, `difficulty` and `pattern`, so I tuned the whole progression in the Inspector without touching code. Raising `difficulty` makes the same pattern harder, while changing the pattern changes how the fish moves. XP rises along the same curve so harder fish are worth more.

For example: Carp has pattern smooth, difficulty 0.45, and xp value 40 as it is a tutorial or starter area fish. However, the boss fish is the final progression, and it has difficulty 0.9, pattern chaotic, and xp value 200 as a result.

#### Development and Iteration
- The fish minigame overlap originally tested a single point which made it hard to make progress in progress bar. So, I made it so that it checks if both fish rect and the bar rect overlap or not in order to give a more forgiving experience.[(https://github.com/dogamujde/fishing-game/blob/98ab50bbd8b73a0a44c96e43f041ddcd39049f2e/scripts/fishing_mini_game.gd#L284-L288)]
- The meter could sit empty for 5 seconds before the fish escaped. I replaced it with a shorter grace period instead of 1.25 seconds. [(https://github.com/dogamujde/fishing-game/blob/bb67cc0fe242194458e57e08b33e6b5770fdb012/scripts/fishing_mini_game.gd#L30)]
- I raised Bass' difficulty from 0.2 to 0.45 after finding it was caught as easily as the first fish. [(https://github.com/dogamujde/fishing-game/blob/bb67cc0fe242194458e57e08b33e6b5770fdb012/Resources/Fish/Bass.tres#L15)]

#### Testing and Evaluation
I temporarily set `treasure_chance` to 1.0 so the treasure appeared on every catch, then returned it to 0.15 in order to test functionality, as well as edge cases such as failing with the treasure already collected. I also tested various difficulty values and each pattern to see how they affected gameplay and ability to actually catch the fish.

Dhruv actually told me that the first prototype for carp was too difficult to catch, so I made sure to tweak its difficulty in order to reflect its role as a starter fish. Afterwards, after playtesting and keeping his thoughts in mind I was able to move towards a nice progression in difficulty for each respective fish for the minigame -> carp, bass, pike, boss.

### Your Contribution
I built the entire resource section, FishingMiniGame scene, and fishing minigame scripts that are used for every fish in the game and part of the core gameplay loop. I used a youtube tutorial to help me build the scripts and scene, and I did use Claude in order to help me build/test the functionality of the treasure code as well.

#### Supporting Evidence
- [[Scene](https://github.com/dogamujde/fishing-game/commit/5cf8952d17bb770eb020811ef3d7d640696b528e#diff-1a905184a794f2ad1e3f6a53f2e5973c4b43b6f649ecb33f6f1e1f5b8884e9d4)]: Set up foundations of fishing minigame scripts/scene which I would later flesh out and finish building into [finished product](https://github.com/dogamujde/fishing-game/commit/ee6d615a43546f90117ad789878c77d79d8fe978)
- [[Fish](https://github.com/dogamujde/fishing-game/commit/5cf8952d17bb770eb020811ef3d7d640696b528e)]: Added the base fish resource that gets inherited in other scripts
- [[Treasure](https://github.com/dogamujde/fishing-game/commit/f570979550b44cf3251df09f93a38a5508a51dc8)]: Added bubble treasure that gets more tinted gold as bar overlaps it -> player is aware that the bubble is functioning and being collected rather than just a design feature. Chance to spawn also tweaked to 0.15 in order to reflect rarity and incentivize players to go for it.

____________________________________________________________________________________________________________________________________________________________________________________________________________________


### Competency Claim(2): Game Design Reasoning [Developed]

**GitHub Username:** blumako
**Relevant Game System(s):** `FishType` difficulty and XP, treasure, minigame loop

#### Claim
I used design reasoning to shape the fish progression and the treasure mechanic, and revised them against how they played.

#### Technical Approach
- **Progression:** each later fish uses a harder pattern and higher difficulty, and gives more XP, so the reward matches the challenge. For example, carp has a 0.2 difficulty and smooth pattern with an xp value of 50, which makes sense for a starter fish, whereas the boss as the final fish in the game has movement pattern chaotic and a 0.9 difficulty, but an xp reward of 200.
- **Risk vs reward:** the treasure asks the player to leave the fish to chase a bonus. Progress drains while the bar is off the fish, so going for it costs something. The slow decay on the treasure timer keeps the choice from being all or nothing.
- **Fairness:** The grace period of 1.25 seconds keeps failure from feeling sudden and gives time to adapt to fish movement.

#### Development and Iteration
https://github.com/dogamujde/fishing-game/commit/a26355f17ce165966205c933831a9b6974a6e0f2. I changed difficulty, movement pattern, and XP values for the boss and bass.tres files in order to reflect their position in the game progression respectively. 

#### Testing and Evaluation
Dhruv stated that the original carp was too difficult for him to catch as a starter fish so I changed its difficulty to 0.2 from 0.45.

### Your Contribution
I built the fishing minigame (resources, scenes, fishing_minigame.gd). Claude was used to help with treasure logic.

#### Supporting Evidence
- https://github.com/dogamujde/fishing-game/commit/a26355f17ce165966205c933831a9b6974a6e0f2: changing fish minigame difficulties for specific fish respectively in response to Dhruv's and my own playtesting
- https://github.com/dogamujde/fishing-game/commit/f570979550b44cf3251df09f93a38a5508a51dc8: - added treasure/golden bubble to add risk/reward mechanism to fishing minigame

____________________________________________________________________________________________________________________________________________________________________________________________________________________


### Competency Claim(3): Interaction Design [Mastered]

**GitHub Username:** blumako
**Relevant Game System(s):** Feedback in the fishing minigame, player, boss and fight arena

#### Claim
I designed audio and layered feedback so players can read what is happening and respond in time, and I evaluated it with playtesters.

#### Technical Approach
- **Redundant cues:** the hook prompt fires a flash, a UI punch and a sound together, so a player who misses one still gets the others, and the cue works with sound off. The hook window is 0.6 s scaled by the rod, so the cue has to be perceived quickly, which justifies a quick, sharp sound for the player to react fast to. `const BASE_HOOK_WINDOW := 0.6`
- **Layered outcome feedback:** a catch combines a sound, a particle burst, a shake and a UI punch, with a stronger shake than a failure (10 vs. 5), so the outcomes feel different. This enhances game feel/juice in that the game feels responsive and varies greatly between whether or not the player wins or loses, so wins feel all the more rewarding. [https://github.com/dogamujde/fishing-game/blob/bb67cc0fe242194458e57e08b33e6b5770fdb012/scripts/fishing_mini_game.gd#L298-L301](https://github.com/dogamujde/fishing-game/blob/bb67cc0fe242194458e57e08b33e6b5770fdb012/scripts/fishing_mini_game.gd#L161-L189)
- https://github.com/dogamujde/fishing-game/blob/bb67cc0fe242194458e57e08b33e6b5770fdb012/scripts/fishing_mini_game.gd#L298-L315
- **One sound per event:** hook, catch, fail, treasure, attack, hurt, victory and loss each sound different, so state can be read by ear. Repeated sounds such as attack vary in pitch so they do not feel mechanical. https://github.com/dogamujde/fishing-game/blob/bb67cc0fe242194458e57e08b33e6b5770fdb012/scenes/player.tscn#L56-L57
- **Music that supports the loop:** regular and boss fights use different tracks, the music fades before the result jingle so the jingle is audible, and it keeps playing during tutorial pauses (`process_mode = Always`). https://github.com/dogamujde/fishing-game/blob/bb67cc0fe242194458e57e08b33e6b5770fdb012/scripts/fight_arena.gd#L327-L329
- **Alternatives considered:** I considered creating an autoloader in order to keep audio tracks playing across scenes, however, I decided against it as the cost simply outweighed the need as most audio clips were only used within their specific scene.

#### Development and Iteration
First version of audio: https://github.com/dogamujde/fishing-game/commit/8f4555fed4da35602e6efb94aec90aa5d0e6c6b4
As a result of feedback of needing more responsive audio, music: https://github.com/dogamujde/fishing-game/commit/c976af7240fa17e33a26fbc02ef02032c7845d98

#### Testing and Evaluation
Dhruv commented that the hook sfx was too jarring and loud, so I adjusted the volume to be quieter as a result.
A tester also suggested that the boss music was too loud, so I also adjusted its volume to be quieter as well (-5.0 dB)
Needed to fix boss/fight music not playing anymore after merging: moved play logic from under _ready() which returned too early to after the boss cutscene ends.
https://github.com/dogamujde/fishing-game/commit/fc966c9ebc0b0f654ddf5ade0c9b24c00dfe1f77

### Your Contribution
I chose and imported the sounds, placed the triggers, and designed the layered feedback. I used Claude (an AI assistant) for helping to structure the music fade 

#### Supporting Evidence
- https://github.com/dogamujde/fishing-game/commit/fc966c9ebc0b0f654ddf5ade0c9b24c00dfe1f77 - fixed boss music not being able to play
- https://github.com/dogamujde/fishing-game/commit/c976af7240fa17e33a26fbc02ef02032c7845d98 - Added bulk of audio effects and music, and their associated code as well.
- From Response Form: Isais: "Enjoyed how responsive and fluid the game felt, loved the boss fight music, said it reminded him of Dragon Ball Z, quite loud though and suggested a sound setting." - shows that music audio needed to be adjusted according to tester, and it was
- From Response Form: Brandon: "Enjoyed the feel of the reeling mechanic of the game and the sound effects of it as well"
- https://github.com/dogamujde/fishing-game/blob/bb67cc0fe242194458e57e08b33e6b5770fdb012/scripts/fishing_mini_game.gd#L298-L315 - fishing minigame responsiveness functions to enhance gameplay/feel: shake, punch, flash

____________________________________________________________________________________________________________________________________________________________________________________________________________________

### Competency Claim(4): Versioning and Team Development [Developed]

**GitHub Username:** blumako
**Relevant Game System(s):** Git workflow, pull request

#### Claim
I resolved merge conflicts between my `minigame` branch and `main` without losing either side's work.

#### Technical Approach
Both branches changed the same files, so I resolved each by deciding what to keep:
- `player.gd`: kept my hurt sound alongside `main`'s grace timer and hitstop, with the sound before the hitstop. https://github.com/dogamujde/fishing-game/commit/a4a0d03a1d207eb9d1fb07ba1d6f16cd11b3b34a
- `fight_arena.tscn`: kept my audio nodes and resources and `main`'s dodge meter and style boxes. https://github.com/dogamujde/fishing-game/commit/a2820d79bc19d813f8412bc47e116786952aa22a
- `title_screen.gd` and `title_screen.tscn`: kept my music and `main`'s button focus and new art, and dropped an unused font. https://github.com/dogamujde/fishing-game/commit/c976af7240fa17e33a26fbc02ef02032c7845d98
- `fight_arena.gd`: combined my music code with `main`'s new boss intro. https://github.com/dogamujde/fishing-game/commit/a2820d79bc19d813f8412bc47e116786952aa22a

After each merge I opened the project in Godot to check the scene loaded, and confirmed `git pull origin main` reported "Already up to date" before the pull request.

#### Development and Iteration
After the merge I found that new files from `main` (`BossIntro`, the boss tutorial images) were not recognised until Godot rescanned the project, and that my `play()` call for boss music was skipped. https://github.com/dogamujde/fishing-game/commit/fc966c9ebc0b0f654ddf5ade0c9b24c00dfe1f77

#### Testing and Evaluation
I checked the merged game in order to test functionality: whether or not scenes loaded, music played in regular and in boss fights, and whether or not Bryan's dodge meter shows.

### Your Contribution
I resolved merge and code conflicts multiple times peacefully without overwriting anyone's work. Claude helped review fight_arena.gd for a merge conflict.

#### Supporting Evidence
- https://github.com/dogamujde/fishing-game/commit/a4a0d03a1d207eb9d1fb07ba1d6f16cd11b3b34a - Fixed code conflict and kept Doga's hitstop and my hurt sfx
- https://github.com/dogamujde/fishing-game/commit/a2820d79bc19d813f8412bc47e116786952aa22a - fixed merge conflict and kept Bryans's dodge meter with my audio nodes as well as combining my music code with Jason's new boss intro
- https://github.com/dogamujde/fishing-game/commit/c976af7240fa17e33a26fbc02ef02032c7845d98 - Fixed merged conflict, deleting an outdated font, and keeping my code for the title screen music as well

---

## Team Member: Jason Liang

**GitHub Username:** Afit-Liana

### Competency Claim(1): Debugging and Testing Mastered

**Relevant Game System(s):** Boss intro, fight arena, accessibility settings

#### Claim

I am claiming **Mastered** in Debugging and Testing for the boss intro's transition into combat. I specified that the player could skip with either input method and that Reduce Motion should affect only the camera. Changing the setting during the intro adds another case. The camera has to reset while the current line stays on screen.

#### Technical Approach

The revised intro separates camera motion from dialogue playback. Natural completion and both skip inputs use the same cleanup path, which restores the camera, player and boss processing, and the combat HUD. The Reduce Motion change uses the camera reset on its own, so it can interrupt the camera tween while the dialogue continues.

#### Testing and Evaluation

The Godot harness loads the real arena and checks the actors, camera, and HUD before and after the transition. At 1280 × 720 and 20 fps, normal playback and reduced-motion playback each showed all three lines and started the fight on frames 146 and 147, respectively. `X` started combat on the same frame as the injected input. A separate test changed Reduce Motion mid-intro, confirmed the dialogue remained visible, and then clicked **Skip** and checked that control returned. In the regular fish test, the combat HUD was visible and the boss intro did not load. The run reported zero failures.

#### Your Contribution

I defined the acceptance behavior and reviewed the rendered previews. Codex assisted with the implementation and wrote and ran the Godot harness.

#### Supporting Evidence

- [PR #35 and its verification summary](https://github.com/dogamujde/fishing-game/pull/35)
- [Arena setup and cleanup for the intro](https://github.com/dogamujde/fishing-game/blob/4509566d0958ad7f1ddfba24427c95085d286846/scripts/fight_arena.gd#L56-L115)
- [Dialogue progression and skip handling](https://github.com/dogamujde/fishing-game/blob/4509566d0958ad7f1ddfba24427c95085d286846/scripts/boss_intro.gd)

---

### Competency Claim(2): Interaction Loops Mastered

**Relevant Game System(s):** Fishing spots, player animation, fishing minigame, battle results, map return

#### Claim

I am claiming **Mastered** in Interaction Loops for the feedback that connects exploration, fishing, combat, and the return to the map. I focused on making it clear when the player can act, when the game is waiting for a result, and what they earned.

#### Technical Approach

From a distance the player sees a fish icon on the water. Close to shore the bubble switches to **Press E to fish**. On interaction, the player faces nearby water and casts in that direction. The waiting frames loop while the minigame is active. A successful catch plays the reel-in frames before the fight, which gives the player a visible confirmation between the two scenes. During the fight, attacks and dodges have distinct poses. At the end, the result card shows victory or defeat and lists catch XP and fight XP separately, so a lost fight can still show the reward earned from the catch. Confirming the card returns the player to the previous map position, where they can choose the next spot.

#### Testing and Evaluation

PR #23 records coverage of all seven fishing prompts, the animation sequence, both battle outcomes, and the return position. It also records a repeat-confirmation check for one-time XP payout.

#### Your Contribution

I directed and reviewed the prompts, animations, and result cards, with Codex assisting on assets, implementation, and verification. Joseph built the minigame, Dhruv built the underlying scene flow and XP system, and Doga and David worked on the combat mechanics.

#### Supporting Evidence

- [PR #23 validation](https://github.com/dogamujde/fishing-game/pull/23)
- [Fishing and combat animations](https://github.com/dogamujde/fishing-game/commit/296684c440783394607d85c18860319b7a1e9f44)
- [Battle result cards](https://github.com/dogamujde/fishing-game/blob/ed9e54083ad87914943089663248096350e04ce6/scripts/battle_result.gd)

---

### Competency Claim(3): Evaluation and Iteration Mastered

**Relevant Game System(s):** Player sprites, fishing prompts, fish animation, minimaps

#### Claim

I am claiming **Mastered** in Evaluation and Iteration for using actual-size previews and in-game feedback to revise the readability of the player, fishing spots, fish, and minimaps. I used a different check for each problem so the revision could be judged against the original issue.

#### Development and Iteration

In the enlarged player preview, details looked clearer than they did at gameplay size. I asked for actual-size renders, then called out the tilted hat, missing eyes, and the off-center side views with missing hair. For the fishing prompt, I observed that the text appeared too early and requested one quarter of the previous trigger distance. I wanted the fish icon to identify the location until the player was close enough to interact.

The minimap initially took up too much HUD space and left blank strips on either side. I asked for a smaller footprint and one-pixel gray and black outlines that follow the map's silhouette. I also rejected the first fish idle preview because the tail moved vertically and directed the next pass toward a forward-and-back sweep along the fish's body.

#### Testing and Evaluation

I reviewed the revised player directions at gameplay size and checked that the minimap outline followed the map. I compared successive previews to evaluate the visual changes.

#### Your Contribution

I identified the problems, specified the changes, and reviewed the updated previews. Codex assisted with asset generation and integration.

#### Supporting Evidence

- [Player revisions](https://github.com/dogamujde/fishing-game/commit/296684c440783394607d85c18860319b7a1e9f44)
- [Fitted minimaps](https://github.com/dogamujde/fishing-game/commit/7f4679e91763bcf195b0832142f9bac0ceaf2b20)
- [Fishing prompt and fish animation revisions](https://github.com/dogamujde/fishing-game/commit/ed9e54083ad87914943089663248096350e04ce6)

---

### Competency Claim(4): Versioning and Team Development Developed

**Relevant Game System(s):** Team Git workflow, shared Godot scenes and fish resources, boss intro integration

#### Claim

I am claiming **Developed** in Versioning and Team Development for taking changes through the team's branch and pull request process across three stages of the project. My work crossed shared Godot scenes, scripts, and fish resources, so the PRs needed to explain dependencies and give teammates ways to check the changes.

#### Technical Approach

In PR #9, I documented the temporary fishing completion behavior and where Joseph's minigame would connect. That gave the next contributor a specific handoff. For PR #23, I split the work into three commits for player and terrain art, map routes and minimaps, and fish animation and battle results. I documented validation that covered both the assets and the systems that use them, including fishing prompts, level-gated routes, and returning from combat.

#### Development and Iteration

For PR #35, the cutscene branch was rebased onto the updated `main` and integrated with the team's existing Reduce Motion setting. The PR contains only the cutscene and its integration files.

#### Testing and Evaluation

The Godot checks were rerun on the rebased branch, and GitHub Actions passed the web build. PRs #9, #23, and #35 were merged into `main`.

#### Your Contribution

I set the scope of my branches and approved the changes for submission. Codex assisted with Git operations and verification. Dhruv maintained the team workflow and handled the separate fish-resource integration fix in PR #28.

#### Supporting Evidence

- [PR #9 handoff](https://github.com/dogamujde/fishing-game/pull/9)
- [PR #23 commit breakdown](https://github.com/dogamujde/fishing-game/pull/23/commits)
- [PR #35 file list](https://github.com/dogamujde/fishing-game/pull/35/files)
- [Passing web build for PR #35](https://github.com/dogamujde/fishing-game/actions/runs/47272765705/job/144839109324)
- [PR #28 integration fix](https://github.com/dogamujde/fishing-game/pull/28)
