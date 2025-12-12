# Curto Attractor Visualization

## What is this?

An interactive 3D visualization of a **chaotic attractor** from a 5-neuron recurrent neural network with ReLU activation. The trajectory is colored by **local Lyapunov exponents** to show regions where nearby paths converge (blue), stay neutral (white), or diverge chaotically (red).

## How to Run

Simply open `curto_attractor.html` in any modern web browser (Chrome, Firefox, Safari, or Edge). No installation needed!

## Required Packages

**None!** All dependencies load automatically via CDN:
- Three.js (r128) for 3D graphics

## Controls

- **Left Click + Drag**: Rotate
- **Scroll Wheel**: Zoom
- **Right Click + Drag**: Pan
- **Buttons**: Pause/Resume, Reset, Info

## Technical Details

- **Network**: 5 neurons with ReLU, continuous-time dynamics: `du/dt = -u + ReLU(J·u + 1)`
- **Visualization**: 3D phase space showing neurons u₁, u₂, u₅
- **Colors**: Diverging colormap (blue-white-red) represents local Lyapunov exponent λ ∈ [-0.4, 0.4]

## References

Based on research by Carina Curto et al. on fixed points and chaos in competitive threshold-linear networks.