# Physics Engine

A custom 3D physics engine featuring a rigid body simulation, constraint solver, and a real-time visualization editor. This project was built from scratch as a learning initiative to understand the fundamentals of game physics.

## Features

- **Rigid Body Dynamics**: Spheres, boxes, cylinders, capsules, and convex hulls.
- **Constraint System**: Revolute joints, ball joints, prismatic joints, and motors.
- **Collision Detection**: GJK (Gilbert-Johnson-Keerthi) and EPA (Expanding Polytope Algorithm).
- **Interactive Editor**: Real-time scenario creation and modification using ImGui.
- **Visualization**: OpenGL-based rendering for debugging and demos.
- **Cross-Platform**: Supports macOS (ARM64/x86) and Linux.

## Getting Started

### Prerequisites

- CMake (3.16+)
- C++11 compliant compiler
- Git

### Building

Clone the repository and build using the provided script:

```bash
git clone --recursive https://github.com/weeta-code/physxengine.git
cd physxengine
bash makeme.sh -DCMAKE_BUILD_TYPE=Release
```

For Apple Silicon (ARM64), SSE optimizations are automatically disabled.

### Running Demos

The project includes over 100 demo scenarios. The primary entry point is the interactive editor:

```bash
./build/bin/editor
```

You can also run specific scenarios using the visualizer:

```bash
# Ragdoll simulation
./build/bin/api_viz demos/scenarios/ragdoll_sandbox.json demos/api/standard_viz_config.json

# Mechanical engine
./build/bin/api_viz demos/scenarios/3_cyl_engine.json demos/api/standard_viz_config.json

# Ludum Dare 52 Game
./build/bin/ld52
```

### Controls

| Action | Input |
| ------ | ----- |
| Move Camera | **W, A, S, D** |
| Rotate Camera | **Right-Click + Drag** |
| Grab Object | **Left-Click + Drag** |
| Pause/Step | UI Buttons |

## Testing

The project has a comprehensive test suite covering math, geometry, and physics core.

To build and run tests:

```bash
bash makeme.sh -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTS=1
cd build
ctest --output-on-failure
```

## Project Structure

- `physics/`: Core physics engine (dynamics, collision, constraints).
- `viz/`: Visualization and rendering logic (OpenGL, ImGui).
- `editor/`: Interactive editor application.
- `demos/`: JSON scenarios and demo applications.
- `tests/`: Unit and integration tests.
- `common/`: Shared utilities and math libraries.

## License

This project is open source and available for educational purposes.
