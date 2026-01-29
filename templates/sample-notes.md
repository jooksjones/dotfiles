---
title: "MIL-STD-6016 — Link 16 Notes"
author:
  - JMAP
date: \today
subject: "Tactical Data Links"
source: "MIL-STD-6016F"
---

# Overview

Link 16 is a TADIL J military tactical data link network.
Uses JTIDS/MIDS terminals for TDMA-based communication.

\begin{definition}{Tactical Data Link (TDL)}
A standardized communication link suitable for transmission
of digital information. TDLs enable the exchange of tactical
data between military platforms to create a common operating
picture across joint and coalition forces.
\end{definition}

## Key Characteristics

- **Frequency**: L-band (960–1215 MHz)
- **Modulation**: CCSK (Cyclic Code Shift Keying)
- **Access method**: TDMA — 128 time slots per frame
- **Security**: TSEC/KGV-11 COMSEC
- **Data rate**: 26.88 kbps to 1.1 Mbps (packing dependent)

\begin{note}{Why L-band?}
L-band was chosen for its propagation characteristics — it
provides good range, can penetrate weather and foliage better
than higher frequencies, and allows for relatively compact
antenna designs on aircraft and ships.
\end{note}

## Network Participation Groups (NPGs)

| NPG   | Name                    | Purpose                    |
|-------|-------------------------|----------------------------|
| NPG 1 | Initial Entry           | Net management             |
| NPG 2 | RTT-A                  | Round Trip Timing          |
| NPG 3 | RTT-B                  | Round Trip Timing (alt)    |
| NPG 7 | Surveillance            | Air/surface tracks         |
| NPG 9 | EW/Threat Warning       | Electronic warfare         |
| NPG 14| Mission Management      | C2 data                    |
| NPG 27| Joint Net PPLI          | Position reporting         |

## J-Series Messages

> "J-series messages are the standardized message formats
> used to exchange tactical information over Link 16.
> Each message is identified by a J-number and contains
> specific word formats."
> — MIL-STD-6016F, Section 4.3

\begin{doctrineref}{MIL-STD-6016F, Section 4.3.2}
Each J-series message consists of one or more 75-bit words.
The Initial Word (Word 0) always contains the track number,
message type identifier, and core positional data. Extension
and continuation words carry additional attributes such as
kinematics, platform type, and mission-specific data.
\end{doctrineref}

Important J-messages to remember:

- **J2.2** — Air Track
- **J3.2** — Surface Track
- **J7.0** — EW Track
- **J12.6** — Mission Assignment
- **J28.2** — PPLI (Precise Participant Location)

\begin{important}{Message Timing Constraint}
J-messages are transmitted in assigned TDMA time slots.
If your system fails to populate the outgoing message buffer
before the slot arrives, the slot is wasted. There is NO
retransmission for most message types — the data is simply
lost until the next assigned slot in the time slot plan.
\end{important}

## TDMA Structure

```
1 Epoch = 12.8 minutes
1 Frame = 12 seconds (1 epoch = 64 frames)
1 Time Slot = 7.8125 ms (1 frame = 1536 slots)
1 Slot = 3 pulses × 128 chips = 448 bits (258 data)
```

\begin{definition}{Time Slot Duty Factor}
The duty factor is the ratio of time a participant is
transmitting to the total frame time. A higher duty factor
means more bandwidth but also more RF exposure. Network
planners balance duty factor against EMCON requirements
and platform survivability.
\end{definition}

## Interoperability Notes

\begin{doctrineref}{STANAG 5516, Section 7}
NATO nations implementing Link 16 must conform to STANAG 5516
to ensure interoperability. National implementations may
extend J-series messages using nationally-defined words, but
the core message set defined in MIL-STD-6016 must be fully
supported. National extensions must not interfere with
standard message processing.
\end{doctrineref}

\begin{note}{Implementation Tip}
When integrating with coalition systems, always validate
against the STANAG 5516 conformance test suite before
deployment. National message extensions are a common
source of interoperability failures during exercises.
\end{note}

## Questions / Follow-up

- How does multinet relay work across different nets?
- What are the JTIDS Class 2M terminal limitations?
- Need to understand stacked nets vs dedicated nets
- Review JREAP-C encapsulation for IP transport
