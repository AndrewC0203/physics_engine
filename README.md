[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-24ddc0f5d75046c5622901739e7c5dd533143b0c8e959d652212380cedb1ea36.svg)](https://classroom.github.com/a/OlxVcITS)
# Project 00 For NeXT CS
### Class Period: 4
### Name0: Andrew Choi
### Name1: Michelle Zhu
---

This project will be completed in phases. The first phase will be to work on this document. Use makrdown formatting. For more markdown help [click here](https://github.com/adam-p/markdown-here/wiki/Markdown-Cheatsheet) or [here](https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax)

All projects will require the following:
- Researching new forces to impliment.
- Methods for each new force the returns a `PVector` similar to how `getGravity` and `getSpring` (using whatever parameters are necessary).
- A distinct demonstration for each individual force (including gravity and the spring force).
- A visual menu at the top providing information about which simulation is currently active and if movement is on or off.
- The ability to toggle movement on/off
- The ability to toggle bouncing on/off
- The user shoudl be able to switch between simluations using the numebr keys as follows:
  - `1`: Gravity
  - `2`: Spring Force
  - `3`: Drag
  - `4`: Custom Force
  - `5`: Combination

## Phase 0: Force Selection, Analysis & Plan

#### Custom Force: Explosion

### Forumla
What is the formula for your force? Including descriptions/definitions for the symbols. You may include a picture of the formula if it is not easily typed.

force = constant * mass / dist ^ 2

The force equals a constant, which determines the strength of the explosions. This is multiplied by the mass, and divided by the square of the distance between the exploding object and the object affected by the explosion.

### Custom Force
- What information that is already present in the `Orb` or `OrbNode` classes does this force use?
  - Uses mass, position, and applyForce.

- Does this force require any new constants, if so what are they and what values will you try initially?
  - It requires a constant for the explosion, which should be a number around 100, since dist^2 will generate a pretty high number, and it needs to apply a  big force.

- Does this force require any new information to be added to the `Orb` class? If so, what is it and what data type will you use?
  - It could require a new method, which will take an x and y and the constant/mass for the explosion and call applyForce or return a PVector with the force from the explosion

- Does this force interact with other `Orbs`, or is it applied based on the environment?
  - YOUR ANSWER HERE

- In order to calculate this force, do you need to perform extra intermediary calculations? If so, what?
  - YOUR ANSWER HERE

### Simulation 1: Gravity
Describe how you will attempt to simulate orbital motion.



### Simulation 2: Spring
Describe what your spring simulation will look like. Explain how it will be setup, and how it should behave while running.

YOUR ANSWER HERE

### Simulation 3: Drag
Describe what your drag simulation will look like. Explain how it will be setup, and how it should behave while running.

YOUR ANSWER HERE

### Simulation 4: Custom force
Describe what your Custom force simulation will look like. Explain how it will be setup, and how it should behave while running.

YOUR ANSWER HERE

### Simulation 5: Combination
Describe what your combination simulation will look like. Explain how it will be setup, and how it should behave while running.

YOUR ANSWER HERE


