# The Codfather

## Summary

The Codfather is a cozy 2D fishing adventure where every cast brings the player one step closer to becoming a master angler. Inspired by Fisch on Roblox and How to Fish, the game uses a top-down pixel art style similar to the classic 2D Pokémon games. The player starts as a beginner in a small starter area with a basic rod and access to calm waters full of simple, easy-to-catch fish. Each catch earns experience, and every fish fights back once it lands, so the player battles each catch for even more experience. Leveling up unlocks a new world, and every new area introduces more challenging fish with unique behaviors that demand better timing and patience to reel in and defeat. The core experience is a satisfying loop of exploring, fishing, and fighting, so players always feel themselves progressing from catching small fry to battling the Codfather, a legendary boss fish. The hook is simple. Every fish you catch makes the next, harder catch possible.

## Project Resources

[Web-playable version of our game](https://dhruv123321.itch.io/the-codfather)  
[Trailer](https://youtube.com)  
[Press Kit](https://dopresskit.com/)  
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

**Technical Producer.** I coordinated the group's process and tools. I established the branch and pull request process, assigned task lists and deadlines via Discord, reviewed and merged 26 of our 30 pull requests, and fixed all our merge conflicts. I created the GitHub Actions workflow that tests every pull request and pushes main to itch.io, and I made the itch.io page, the festival slide, and this README. As a part of our plan, I identified "knowing when to stop" as the greatest risk in terms of adding more complexity to the project, and therefore limited the scope of the game to just one new world with the boss.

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

### Competency Claim: Versioning and Team Development Mastered

**Name:** Dhruv Sharma  
**GitHub Username:** dvsharma123  
**Competency:** Versioning and Team Development  
**Relevant Game System(s):** Our Git workflow, pull request reviews, and the GitHub Actions build and itch.io deployment  

#### Claim

I am claiming Mastered in Versioning and Team Development for running our team's Git process as Technical Producer. I set up our branch and pull request workflow, reviewed and merged 26 of our 30 pull requests, and built a pipeline that checks every pull request and publishes main to itch.io.

#### Technical Approach

Godot saves scenes and resources as text, so Git can merge them without any warning even when a merge quietly overwrites someone's work, and one broken script stops the whole game. Every feature went on its own branch named after its owner and reached main only through a pull request that was tested in Godot first. When a branch fell behind, I merged main into it and tested there, so conflicts were solved before they reached main.

To catch what a quick test misses, I added a GitHub Actions workflow ([itch.yml](https://github.com/dogamujde/fishing-game/blob/84c3a783e727c4398499554f68695af164c7a88e/.github/workflows/itch.yml)). This workflow imports the project every time, [loads every script](https://github.com/dogamujde/fishing-game/blob/84c3a783e727c4398499554f68695af164c7a88e/.github/workflows/itch.yml#L49-L75) and fails if any has an error, then exports the web build. On every push to main it also [uploads the build to itch.io](https://github.com/dogamujde/fishing-game/blob/84c3a783e727c4398499554f68695af164c7a88e/.github/workflows/itch.yml#L100-L108) labeled with the commit hash, so the playable build always matches main without anyone exporting by hand. Godot's `--check-only` flag looked like the simpler way to check scripts, but it doesn't load autoloads like GameState and reports false errors, so the check loads each script inside the full project instead.

