[Godot documentation](https://docs.godotengine.org/en/stable/index.html)
[Installation and first 2D game](https://docs.godotengine.org/en/stable/getting_started/introduction/index.html)

# 2D platformer

[Character pt1: Quick start](https://www.youtube.com/watch?v=43c-Sm5GMbc)
  - Os tilemaps mudaram no Godot 4.3. Pro setup dos tiles use esse video: [AutoTiles in Godot 4.3](https://www.youtube.com/watch?v=PuCDAANCBVc)
[Character pt2: State machine](https://www.youtube.com/watch?v=fuGiJdMrCAk)
[Character pt3: Attacks and enemy](https://www.youtube.com/watch?v=NVAXjTzqTyE)
[Platforms: moving platforms, one-way collisions](https://www.youtube.com/watch?v=6ZKUXuNBrbA&list=PLyH-qXFkNSxl0Sg2MUPCz9RPzQOSsNFK5&index=18)

# Adjustments from the tutorials
## Character
### Animations
- Should be using frames instead of seconds
- Moving left should not be flipping the sprite and manually flipping everything needed, it should just scale the player horizontally by -1
- State machine states should be tied to the animation being played (not needing to set next_state and playback together)
	- With this, the player should be storing the input buffers and it should be used in the state transitions in the AnimationTree instead of having to manually do it in the code
- Hit/hurt boxes should be disabled completely instead of just not monitoring. An enabled hitbox can still be hit by raycasts and other checks
## Enemy
- Damage numbers should not be instantiated in the entity node, to avoid the entity dying and deleting the text