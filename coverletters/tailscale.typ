#import "@preview/modernpro-coverletter:1.0.2": *

// Edit identity and contacts here. Keeping them beside the letter content
// makes this starter a self-contained document with no personal-data imports.
#let profile = (
  name: [William Hicklin],
  role: [Systems Architect],
  address: [Bristol, UK],
)

// Academic cover letter. Everything below `profile` and `recipient` is optional:
//   preset: "compact" | "default" | "relaxed"   vertical rhythm
//   accent: rgb("#1e3a5f")                      the one colour in the document
#show: coverletter.with(
  profile: profile,
  recipient: (
    date: [30 September 2026],
    subject: [Application for Backend Engineer, Control Plane],
    greeting: [Dear Tailscale Team,],
  ),
)

I have spent the last while working on open-source projects that require correctness and a deep attention to cyber security. It's rare to find a role that combines my current interest with professional experiences such as this role requires.

In my previous role, I identified the need to design and document a unified communication protocol across a system spanning fleets of IoT devices, mobile app and cloud services. For this, I designed a unified Cap'n Proto based communication protocol with frameworks for implementation in Go and Rust, documented as a normative specification document. This has allowed the team to address critical architecture decisions while drawing UML diagrams and writing statements rather than halfway through code implementation. This highlights my drive for correct system design and documentation which is so essential in the critical infrastructure Tailscale provides.

The same drive for getting foundations right also shows up in my tooling choices. During my first year at Dyson, after understanding the objectives and work already implemented by the team, I understood that Go would drastically improve our capabilities over Python. I led conversations to gather concerns and requirements to confirm this and followed by demonstrating the gains. With the team's approval, I led us through the transition, building templates, infrastructure, examples, documentation and providing mentorship.

Software safety and security is one of the principles that has driven these decisions and it shows up again in networking. All of my recent roles required a deep understanding of networking knowledge, from the low-level SPI, I2C interfaces debugged with oscilloscopes to Bluetooth and WiFi debugged with Wireshark and a host of networking tools. In production projects this also involved identifying and mitigating security risks. However, some of my most comprehensive networking security work has been in personal projects; an open-source project for #link("https://github.com/hicklin/immich-rpi-nix")[securely exposing a self-hosted service] and my home OpenWRT based networking solution for a secure and private home, setting up VLANs, VPNs, IoT devices and self-hosted services.

This principled way of working also shows up in societal relationships. I have always championed open-source development and my resolve was put to the test while working at Dyson. For over two years I engaged with executives to introduce policies allowing engineers to contribute and publish open-source software. Throughout my career I have worked on large and small open-source projects engaging with the community in technical discussions, PRs and reviews, both in my professional and personal capacity. I don't just work on open-source projects because I believe in the principle but also because I genuinely enjoy my interactions with the different communities.

Open-source projects necessitate remote and async work patterns with new people. This is an environment that I'm familiar with from my time on matter working remotely inside Dyson and my recent remote role. It's also an environment I seek as demonstrated by my time working on rs-matter in my personal capacity. I have also encountered this pattern of work at Dyson while working with internal teams located in different offices around the world. This included UI/UX designers as we built platforms enabling them to transfer their designs and behaviours on prototypes with minimal assistance.

I'd welcome the chance to bring this experience and way of working to Tailscale and help deliver a more secure internet.
