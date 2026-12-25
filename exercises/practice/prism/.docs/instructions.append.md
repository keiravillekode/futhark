# Instructions append

## Types

The beam and the prisms are records, with their angles in degrees.
The angle of a beam is measured anticlockwise from the positive x axis.
The angle of a prism is added to the angle of a beam that hits it.

The prisms may be identified by any type of value, so `prism` has a type parameter `id` and `find_sequence` returns an array of that type.
The tests use both numbers and letters as ids.

## Hitting a prism

The positions are floating-point numbers, so a beam rarely passes through the exact position of a prism.
A beam hits a prism when it passes within `0.01` of the prism's position.
When several prisms lie on the path of the beam, it hits the nearest one, where it is refracted.
A beam does not hit the prism it has just left.

Every test ends with the beam leaving the prisms behind.
