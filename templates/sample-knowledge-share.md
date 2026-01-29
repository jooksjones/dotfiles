---
title: "Understanding Link 16 Integration"
subtitle: "From Doctrine to Implementation"
doctype: "Knowledge Sharing Document"
author:
  - JMAP
date: \today
version: "1.0"
audience: "Software Engineers — Tactical Systems Team"
organization: "JMAP Intelligence Division"
references:
  - "MIL-STD-6016F (Tactical Data Link 16)"
  - "STANAG 5516 (NATO Link 16)"
  - "AJP-6 (Allied Joint Doctrine for C2)"
toc: true
---

# Purpose

This document bridges the gap between military doctrine and
engineering implementation. It explains the operational context
behind Link 16 so that engineers building tactical data link
interfaces understand *why* the system works the way it does,
not just *how*.

# Operational Context

## Why Link 16 Exists

In modern joint operations, every platform — aircraft, ships,
ground units — needs a common tactical picture. Before tactical
data links, coordination relied on voice radio, which is slow,
error-prone, and doesn't scale.

> "The fundamental purpose of tactical data links is to provide
> a near-real-time, jam-resistant, secure means of exchanging
> tactical information among military platforms without relying
> on voice communications."
> — AJP-6, Section 3.2

\begin{definition}{Common Operating Picture (COP)}
A COP is a single identical display of relevant information
shared by all commanders and staff. Link 16 is the primary
mechanism for building and maintaining the COP across joint
and coalition forces.
\end{definition}

## The Problem We Are Solving

Engineers often ask: *"Why can't we just use TCP/IP?"*

The answer involves three constraints that don't exist in
commercial networking:

1. **Spectrum scarcity** — Combat zones have limited, contested
   bandwidth. Link 16 uses frequency hopping across 51 frequencies
   to resist jamming.

2. **No infrastructure** — There are no routers, no DNS, no
   central servers in the battlespace. Link 16 is peer-to-peer
   TDMA — every participant gets deterministic time slots.

3. **Denial and deception** — The enemy is actively trying to
   intercept, jam, and spoof your data. Every aspect of Link 16
   is designed around this reality.

\begin{important}{Engineering Implication}
Because Link 16 is TDMA-based, your system cannot transmit
whenever it wants. Each participant is assigned specific time
slots during network design. If your software misses its slot,
that data is lost until the next assigned slot — there is no
retransmission mechanism for most message types.
\end{important}

# Architecture for Engineers

## Message Structure

Link 16 uses **J-series messages**. Think of them as strongly-typed
structs with fixed field layouts:

```
J-Message Structure
├── Message Header
│   ├── Message Type (J-number)
│   ├── Message Sub-type
│   └── Originator Track Number
├── Word 0 (Initial Word)
│   ├── Track Quality
│   ├── Position (lat/lon encoded)
│   └── Identity (friend/hostile/unknown)
├── Word 1..N (Extension/Continuation)
│   ├── Kinematics (speed, heading, altitude)
│   ├── Platform type
│   └── Additional attributes
└── CRC
```

\begin{doctrineref}{MIL-STD-6016F, Section 5}
All J-series messages use fixed-format words. Each word is
75 bits of data. Words are packed into time slots — a standard
slot carries 3 words (225 data bits). Engineers must pack and
unpack these bit fields precisely according to the standard.
\end{doctrineref}

## Track Numbers

Every entity on Link 16 is identified by a **Track Number (TN)**:

| Component     | Bits | Description                     |
|---------------|------|---------------------------------|
| Source JU     | 5    | Originating unit number (0-31)  |
| Track Block   | 5    | Block assignment                |
| Track Index   | 5    | Sequential within block         |

\begin{note}{For Engineers}
Track numbers are NOT IP addresses. They are assigned during
network design and are specific to the operational scenario.
Your software should treat them as opaque identifiers that
map to doctrine-defined responsibilities.
\end{note}

## PPLI — The Heartbeat

**Precise Participant Location and Identification (PPLI)** is
the most important message type for system integration. Every
Link 16 participant broadcasts its PPLI at a regular interval.

> "PPLI serves as both a position report and a network health
> indicator. If a participant's PPLI is not received within
> the expected interval, the network considers that participant
> to be offline or compromised."
> — MIL-STD-6016F, Section 4.5

From an engineering perspective, PPLI is your:

- **Heartbeat** — confirms the terminal is alive
- **GPS source** — provides platform position
- **Authentication** — cryptographic proof of identity
- **Timing reference** — supports network synchronization

## Common Integration Patterns

### Pattern 1: Receive-Only (Monitor)

Simplest integration. Your system listens to the Link 16 feed
and populates a local track database.

```
Link 16 Terminal → SIMPLE/JREAP → Your System
                                    ├── Parse J-messages
                                    ├── Update track DB
                                    └── Display on COP
```

### Pattern 2: Transmit and Receive (Full Participant)

Your system both consumes and produces Link 16 data. This
requires time slot allocation and strict TDMA discipline.

```
Your System ←→ SIMPLE/JREAP ←→ Link 16 Terminal
  ├── Produce tracks (J3.2, J2.2)
  ├── Consume tracks
  ├── Exchange C2 messages (J12.x)
  └── Broadcast PPLI (J28.2)
```

\begin{important}{Critical Implementation Detail}
When transmitting, your system MUST respect the time slot
plan. Transmitting outside your assigned slots will cause
interference with other participants. In the worst case,
this can degrade the entire network's performance during
combat operations.
\end{important}

# Interface Standards

For software integration, you typically don't interface directly
with the JTIDS/MIDS terminal. Instead, you use one of these
middleware protocols:

| Protocol   | Full Name                          | Use Case               |
|------------|------------------------------------|------------------------|
| SIMPLE     | Standard Interface for MIDS/JTIDS  | Direct terminal I/F    |
| JREAP-C    | Joint Range Extension Application  | Over IP networks       |
| NFFI       | NATO Friendly Force Information    | Position only          |
| OTH-Gold   | Over-the-Horizon Gold              | Track exchange         |

\begin{doctrineref}{STANAG 5516, Annex B}
JREAP-C is the recommended protocol for extending Link 16
data over IP networks. It encapsulates J-series messages
in UDP datagrams with sequence numbering and optional
reliability mechanisms. Port 5016 (default).
\end{doctrineref}

# Summary for Engineers

1. **Link 16 is not TCP/IP** — it is a TDMA radio network
   designed for contested environments
2. **J-messages are fixed-format bit fields** — parse them
   precisely according to MIL-STD-6016F
3. **Track numbers are doctrine-assigned** — not dynamic
4. **PPLI is your heartbeat** — monitor it for network health
5. **Respect the time slot plan** — TDMA discipline is critical
6. **Use JREAP-C for IP integration** — don't try to reinvent
   the terminal interface

# References

1. MIL-STD-6016F, *Tactical Digital Information Link (TADIL) J
   Message Standard*, Department of Defense
2. STANAG 5516, *Tactical Data Exchange — Link 16*, NATO
3. AJP-6, *Allied Joint Doctrine for Communication and
   Information Systems*, NATO
4. JREAP Technical Interface Design Plan (TIDP)
