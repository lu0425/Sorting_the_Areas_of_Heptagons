# Heptagons Area Sorting System

## Table of Contents
- [Overview](#overview)
- [Implementation Status](#implementation-status)
- [File Description](#file-description)
- [Specification](#specification)
- [Method](#method)
- [RTL Waveform](#rtl-waveform)

&nbsp;

## Overview

This project designs a system to calculate and sort the areas of five heptagons, implemented in Verilog.The system receives the coordinates of five heptagons. We sort the coordinates using the cross product to facilitate subsequent processing. Then, we use the Shoelace formula and bubble sorting to calculate the area of each heptagon and sort them by area. Finally, we get the output of area and the corresponding index of each heptagon.
</div>
<div align="center">
<img src="media/image3.png" alt="heptagon" width="450"/>
</div>
&nbsp;

## Implementation Status

The project has completed the RTL code.

&nbsp;

## File Description

- **heptagon.v**: Main module of this project
- **TEST.v**: Testbench of the project

&nbsp;

## Specification

### Input Ports
- `clk`: Clock signal
- `reset`: Asynchronous reset signal (active high)
- `X[9:0]`: X-coordinate of the heptagon (unsigned)
- `Y[9:0]`: Y-coordinate of the heptagon (unsigned)

### Output Ports
- `valid`: When valid is high, the Index and Area are valid output
- `Index[2:0]`: Index of the heptagon
- `Area[18:0]`: Area of the heptagon

**Note:** 
- Input signals are unsigned numbers and synchronized at the clock rising edge.
- The reset scheme is an active-high asynchronous reset.

&nbsp;

## Method

- After reset, the first 35 cycles are used to input the vertices of 5 heptagons.

- Since the vertices may be entered in any order, a reference point is first selected to calculate the cross product from the reference vertex to each of the other vertices. The vertices of the heptagon are then sorted using bubble sorting.

- After the vertices are sorted in clockwise or counterclockwise order, the Shoelace formula is used to calculate the area of the heptagon.

- Once the area calculation is complete, bubble sorting is applied again to sort the areas of the five heptagons, obtaining the final sorted result of heptagon areas.

&nbsp;

## RTL Waveform

<div align="center">

<img src="media/image1.png" alt="RTL Waveform" width="800"/>

</div>
<div align="center">

<img src="media/image2.png" alt="RTL Waveform" width="800"/>

</div>
