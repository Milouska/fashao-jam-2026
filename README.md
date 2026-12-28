# In Japanese, "Katana" means "Chinese Sword"

![Header](/fashaotop.png)

Is a 2026 Fashao Meng game jam entry about slicing tokens in a limited time, which then determine your actions. With many unique enemies and non-combat events. The game is about learning what does what. You will be confused at first. You will die a lot. Slice and find out!

You are completely deaf and you embark on a journey through a long tube. What lies inside? Nobody knows. 

Game made by [Milouska](https://github.com/Milouska) and [dolanske](https://github.com/dolanske) :3 
Check the [Itch.io page](https://fashao-meng.itch.io/in-japanese-katana-means-chinese-sword)

![Capsule](/fashao2026-capsulev2.png)

## Controls

- Use mouse to slice tokens. That is the only user action
- Press B to activate "Baby mode" aka English translation
- In the end screen, slice the camera token to take a screenshot of your score and share it with others!

![Gameplay gif](/fashao-gif.gif)

## Tools used

All images and sprites were either drawn or sourced online. With strong dilligence to avoid AI-generated content.

- Gamemaker 2
- Aseprite
- SLK Image 2 Pixel tool

And listened to [this playlist](https://open.spotify.com/playlist/5jH5YWqYkvVJSB1lJsaQnH?si=369c7d51b77d4b91) the entire weekend.


---

#### TODO

- finalize translations everywhere
- finalize: start with WALK always & reset values to default


- thorn barrier gets smaller as it attacks

- perk: iron plate: Start your turn with 1 shield
- perk: If a perk activates during combat, deal 1 damage
- perk: picking up a perk heals you
- perk: after taking damage this combat, the next attack deals max 1 damage (once per combat)
- perk: Prevents endurance tokens from spawning if the enemy doesnt attack?
- perk: thorns: deal 2*unblocked_dmg back to the enemy
- perk: if you perfectly block enemy attack, you get 2 stamina next round
- perk: levelling up int gives +2 instead of +1
- perk: Stamina is 20% more effective
- perk: (if we have 45+ perks we add this): you may rerroll perks once per chest, but it costs 1 random stat

- remove "intelligence" from death screen
  - show all 5 tokens with a number below them, centered at the bottom of the death screen

- experiment
  - intelligence tokens spawn
  - slicing int tokens, gives you ammo for fireballs
  - slicing int tokens also gives you magic armor
  - using fireballs no longer removes int tokens

  - enemies now have two types of attacks, normal and fireball (magic)
  - deals 1 dmg to int tokens, 2 damage to shields