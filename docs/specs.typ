#set page(fill: rgb("#e0e0e0"), margin: 2.5cm)
#set text(fill: rgb("#2b2b2b"), font: "DejaVu Sans", size: 10pt)
#set heading(numbering: "1.")

#align(center)[
  #text(size: 20pt, weight: "bold")[Mini Enterprise Network + Detection Lab]

  #text(size: 12pt, fill: rgb("#5a5a5a"))[Technical Specification Document]
]

#v(1cm)

#table(
  columns: (1fr, 1fr),
  stroke: rgb("#2b2b2b"),
  inset: 6pt,
  [*Document ID*], [SPEC-NETSEC-001],
  [*Author*], [Karim ELKHANOUFI],
  [*Version*], [1.0],
  [*Status*], [Draft],
  [*Date*], [July 22, 2026],
)

#v(0.8cm)

= Purpose

This document specifies the functional and non-functional requirements for the Mini Enterprise Network + Detection Lab project, along with acceptance criteria used to validate completion. It serves as the reference baseline against which final results are compared.

= Scope

Covers network segmentation, routing, firewalling, intrusion detection, SIEM monitoring, infrastructure automation, and attack-simulation testing for a self-hosted lab environment running on constrained hardware (8GB RAM, no paid tooling).

= Requirements

== Functional Requirements

#table(
  columns: (0.8fr, 2fr, 2fr),
  stroke: rgb("#2b2b2b"),
  inset: 8pt,

  [*ID*], [*Requirement*], [*Acceptance Criteria*],

  [FR-01], [Network shall be segmented into isolated zones], [3 segments (DMZ, internal, mgmt) exist with distinct, documented IP ranges],
  [FR-02], [Segments shall route to one another as designed], [Traffic flows correctly between segments per topology diagram],
  [FR-03], [Inter-segment access shall be restricted], [nftables rules enforce isolation matching the design document],
  [FR-04], [Lab shall include exploitable targets], [1-2 vulnerable containers deployed and reachable from internal segment],
  [FR-05], [All network traffic shall be inspected], [Suricata logs traffic at the monitoring point with no gaps],
  [FR-06], [Security events shall be centrally visible], [Wazuh ingests Suricata logs and displays events on dashboard],
  [FR-07], [Environment shall be reproducible], [Full lab rebuildable from a clean state via Ansible playbooks],
  [FR-08], [Detection capability shall be validated], [Nmap, Hydra, and Metasploit attacks executed against the lab],
)

== Non-Functional Requirements

#table(
  columns: (0.8fr, 2fr, 2fr),
  stroke: rgb("#2b2b2b"),
  inset: 8pt,

  [*ID*], [*Requirement*], [*Acceptance Criteria*],

  [NFR-01], [Resource usage shall stay within hardware limits], [Peak RAM usage does not exceed 8GB during operation],
  [NFR-02], [No paid or licensed tooling shall be used], [All software used is free/open-source],
  [NFR-03], [Detection accuracy shall be measurable], [Detection rate recorded before and after rule tuning],
)

= Results Comparison

To be completed upon project conclusion.

#table(
  columns: (0.8fr, 2fr, 1.5fr),
  stroke: rgb("#2b2b2b"),
  inset: 8pt,

  [*ID*], [*Target Spec*], [*Actual Result*],

  [FR-01], [3 segments, defined IP ranges], [],
  [FR-02], [Correct inter-segment routing], [],
  [FR-03], [Isolation enforced per design], [],
  [FR-04], [Vulnerable containers reachable], [],
  [FR-05], [Full traffic logging], [],
  [FR-06], [Events visible on dashboard], [],
  [FR-07], [Full Ansible-based rebuild], [],
  [FR-08], [Attacks executed successfully], [],
  [NFR-01], [Peak RAM \u{2264} 8GB], [],
  [NFR-02], [Zero paid tools used], [],
  [NFR-03], [Pre/post-tuning detection rate], [],
)

= Revision History

#table(
  columns: (1fr, 1fr, 2fr),
  stroke: rgb("#2b2b2b"),
  inset: 6pt,

  [*Version*], [*Date*], [*Change*],
  [1.0], [July 22, 2026], [Initial draft],
)
