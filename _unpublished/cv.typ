/*
=== Peter Szatmary - Curriculum Vitae ===
Built with Typst using the @preview/lavandula:0.1.1 template. https://typst.app/
Font Awesome 7 icons: the "Font Awesome 7 Free" and "Font Awesome 7 Brands" desktop fonts
must be installed, otherwise every icon renders as an empty box.

Two variants are built from this one file, from the repository root:

  B2B / contractor (default, published on the website):
    typst compile --root . _unpublished/cv.typ docs/peter_szatmary_cv.pdf

  Employee (not published, send it directly):
    typst compile --root . --input variant=employee _unpublished/cv.typ _unpublished/peter_szatmary_cv_employee.pdf

The employee variant only drops the B2B wording (subtitle and About me).

This folder starts with an underscore, so GitHub Pages does not publish it.
*/

#import "@preview/lavandula:0.1.1": *

#show: lavandula-theme

// One icon for every bullet in the main column (experience, projects, courses).
#let bullet-icon = "angle-right"

// Variant switch: pass `--input variant=employee` for the employee version.
#let b2b = sys.inputs.at("variant", default: "b2b") != "employee"

#set text(lang: "en")
#set document(
  title: "Peter Szatmary - Senior Java & Cloud Engineer (CV)",
  author: "Peter Szatmary",
  date: none,
)

#cv(
  sidebar-position: "left",
  sidebar-width: 35%,
  sidebar: [
    #align(center)[
      #box(
        width: 3.4cm,
        height: 3.4cm,
        radius: 50%,
        clip: true,
        fill: luma(220),
        stroke: 2.5pt + white,
        image("/images/me.jpg", width: 100%, height: 100%, fit: "cover")
      )
    ]
    #v(0.15cm)

    #align(center)[
      = Peter Szatmary
      #v(-0.4em)
      #text(weight: "semibold", size: sizes.text-b1, fill: rgb("#313131"))[Senior Java & Cloud Engineer] \
      #v(-0.2em)
      #text(size: sizes.text-s3, fill: luma(100))[#if b2b [B2B Contracts | ]Distributed Systems | Cloud & AI]
    ]
    #v(0.1cm)

    #contact-list((
      (icon: "envelope", icon-solid: true, text: link("mailto:peter.szatmary@gmail.com")[peter.szatmary\@gmail.com]),
      (icon: "phone", icon-solid: true, text: link("tel:+420704699875")[(+420) 704 699 875]),
      (icon: "phone", icon-solid: true, text: link("tel:+421944713969")[(+421) 944 713 969]),
      (icon: "location-dot", icon-solid: true, text: [Prague, Czech Republic]),
      (icon: "globe", text: link("https://peterszatmary.com")[peterszatmary.com]),
      (icon: "linkedin", text: link("https://linkedin.com/in/peter-szatmary")[in/peter-szatmary]),
      (icon: "github", text: link("https://github.com/peterszatmary")[github.com/peterszatmary]),
    ))

    #sidebar-section(title: "About me")[
      #set par(justify: true)
      #show par: it => block(width: 100%, it)

      Senior Software Engineer combining #highlight[13+ years of enterprise backend engineering] with high-level architectural design and modern #highlight[AI-augmented workflows].

      Experienced technical lead and DevOps advocate focused on #highlight[high availability], distributed event-driven systems, and accelerated software delivery. #if b2b [Available immediately for #highlight[B2B contracts].] else [Available #highlight[immediately].]
    ]

    #sidebar-section(title: "Core Stack")[
      #skill-group(
        name: "Backend & Systems",
        icon: "server",
        icon-solid: true,
        skills: (
          "Java 21",
          "Spring Boot",
          "Apache Kafka",
          "Spring REST",
          "OpenAPI / Swagger",
          "JPA / Hibernate",
          "Apache Flink",
          "JUnit 5",
          "Mockito",
          "Maven",
        )
      )

      #skill-group(
        name: "Cloud & DevOps",
        icon: "cloud",
        icon-solid: true,
        skills: (
          "Kubernetes",
          "Helm",
          "Docker",
          "Terraform",
          "GCP",
          "AWS",
          "GitLab CI/CD",
          "Jenkins",
          "Prometheus",
          "Grafana",
          "OpenTelemetry",
          "Linux",
          "Git",
        )
      )
    ]

    #colbreak()

    #sidebar-section(title: "Core Stack (Continued)")[
      #skill-group(
        name: "Databases & Storage",
        icon: "database",
        icon-solid: true,
        skills: (
          "PostgreSQL",
          "MongoDB",
          "Oracle DB",
          "MySQL",
          "Redis",
        )
      )

      #skill-group(
        name: "Frontend & Languages",
        icon: "code",
        icon-solid: true,
        skills: (
          "React",
          "Next.js",
          "TypeScript",
          "JavaScript",
          "Python",
          "Shell / Bash",
          "Angular",
          "HTML5 / CSS3",
        )
      )
    ]

    #sidebar-section(title: "Architecture & Design")[
      #skill-group(
        name: "System Architecture",
        icon: "cubes",
        icon-solid: true,
        skills: (
          "Microservices",
          "Event-Driven",
          "Domain-Driven Design",
          "High Availability (HA)",
          "Zero-Downtime Deploy",
          "Distributed Caching",
        )
      )
    ]

    #sidebar-section(title: "AI & Modern Tooling")[
      #skill-group(
        name: "AI-Augmented Delivery",
        icon: "wand-magic-sparkles",
        icon-solid: true,
        skills: (
          "Claude Workflows",
          "Gemini CLI & APIs",
          "Agentic Systems",
          "Context Design",
          "AI-Assisted Testing",
          "Deterministic Guardrails",
        )
      )
    ]

    #sidebar-section(title: "Also Worked With")[
      #set text(size: sizes.text-s2)
      #set par(justify: false)
      Apache Spark, Tomcat, JBoss / WildFly, Jersey, Vaadin, Play Framework, Scala, SBT, Groovy, Thymeleaf, Bootstrap, Sass, MariaDB, MS SQL Server, DB2, Neo4j, Ansible, SonarQube, Splunk, Google App Engine, Quay, Gerrit, Artifactory, Nexus.
    ]

    #sidebar-section(title: "Languages")[
      #context {
        set par(leading: 4.2pt)
        for lang in ("English (working)", "Czech (working)", "Slovak (native)", "German (basic)", "Hungarian (basic)") {
          box(
            fill: get-color("skill-box"),
            stroke: 1pt + get-color("skill-box").darken(8%),
            inset: 5.4pt,
            radius: 4pt,
            lang,
          )
          h(3.5pt)
        }
      }
    ]
  ],
  main-content: [
    #section(title: "Experience")[
      #section-element(
        title: "Technical Consultant, Identity Management @ AMI Praha",
        info: [_09/2026 --- 11/2026 | Prague_],
        [
          #set text(size: sizes.text-s2)
          #set par(justify: false)
          #icon-list((
            (icon: bullet-icon, icon-solid: true, text: [Onboarding and training in identity management (IdM / IGA) on the open-source #highlight[midPoint] platform, in preparation for customer integration projects.]),
            (icon: bullet-icon, icon-solid: true, text: [Short engagement exploring a move into IAM consulting; since returned to hands-on backend engineering.]),
          ))
        ],
      )

      #section-element(
        title: "Senior Software Engineer @ Conrad Electronic",
        info: [_07/2021 --- 07/2026 | Prague (Remote friendly)_],
        [
          *Core Checkout, Cart & Payment Processing Platform* _(07/2025 --- 07/2026)_
          #set text(size: sizes.text-s2)
          #set par(justify: false)
          #icon-list((
            (icon: bullet-icon, icon-solid: true, text: [Architected and developed mission-critical backend services for checkout, shopping cart, and payment processing, ensuring #highlight[high availability] and fault tolerance during peak commercial sales traffic.]),
            (icon: bullet-icon, icon-solid: true, text: [Implemented event-driven architecture using #highlight[Apache Kafka] and #highlight[Spring Boot (Java 21)] to streamline order lifecycle events and distributed transaction consistency across microservices.]),
            (icon: bullet-icon, icon-solid: true, text: [Managed cloud infrastructure and automated delivery pipelines on #highlight[GCP] and #highlight[Kubernetes] using #highlight[Terraform] and #highlight[GitLab CI/CD].]),
          ))

          #v(0.35em)
          *Product Catalog Modernization & High-Throughput APIs* _(07/2021 --- 06/2025)_
          #set text(size: sizes.text-s2)
          #set par(justify: false)
          #icon-list((
            (icon: bullet-icon, icon-solid: true, text: [Led backend modernization for Conrad's product catalog platform (#highlight[conrad.cz]), driving end-to-end cloud-native migration from legacy infrastructure to a modern scalable stack.]),
            (icon: bullet-icon, icon-solid: true, text: [Engineered high-throughput REST APIs and data processing pipelines handling millions of product records and high-frequency catalog search queries.]),
            (icon: bullet-icon, icon-solid: true, text: [Automated infrastructure provisioning and containerized delivery pipelines using #highlight[Terraform], #highlight[Docker], and #highlight[GitLab CI/CD], boosting deployment reliability.]),
          ))
        ],
      )

      #section-element(
        title: "Senior Software Engineer @ Ness KDC (HERE Technologies)",
        info: [_03/2018 --- 11/2020 | Remote (USA & Berlin)_],
        [
          *Geospatial Navigation & Streaming Platform* _(USA Remote, 12/2018 --- 11/2020)_
          #set text(size: sizes.text-s2)
          #set par(justify: false)
          #icon-list((
            (icon: bullet-icon, icon-solid: true, text: [Architected and delivered scalable microservices (#highlight[Java 8/11, Spring Boot]) and micro-frontends (#highlight[Angular]) deployed on multi-tenant #highlight[Kubernetes] clusters.]),
            (icon: bullet-icon, icon-solid: true, text: [Engineered high-throughput batch and stream-processing jobs (#highlight[Apache Flink, Java]) for geospatial mapping features including road signs, junctions, and navigation layers.]),
            (icon: bullet-icon, icon-solid: true, text: [Spearheaded enterprise CI/CD modernization: migrated build pipelines from ElectricFlow to #highlight[Jenkins], containerizing build environments (#highlight[Docker, Quay]) towards #highlight[GitLab CI].]),
            (icon: bullet-icon, icon-solid: true, text: [Served as technical mentor, coaching cross-functional engineering teams on container orchestration (Kubernetes, Docker) and modern DevOps practices.]),
          ))

          #v(0.35em)
          *Backend Mapping Services & Pipeline Optimization* _(Berlin Remote, 03/2018 --- 12/2018)_
          #set text(size: sizes.text-s2)
          #set par(justify: false)
          #icon-list((
            (icon: bullet-icon, icon-solid: true, text: [Developed high-performance backend mapping services for global geospatial navigation datasets using #highlight[Java, Scala], and #highlight[SBT].]),
            (icon: bullet-icon, icon-solid: true, text: [Optimized automated integration testing workflows and continuous delivery pipelines on #highlight[AWS] and Jenkins, shortening developer feedback loops.]),
          ))
        ],
      )

      #section-element(
        title: "Senior Software Consultant @ Codexa s.r.o",
        info: [_07/2017 --- 02/2018 | Kosice, Slovakia_],
        [
          #set text(size: sizes.text-s2)
          #set par(justify: false)
          #icon-list((
            (icon: bullet-icon, icon-solid: true, text: [Architected and delivered the production-ready prototype for an enterprise IoT platform utilizing #highlight[Spring Boot] microservices and #highlight[Angular] orchestrated on #highlight[Kubernetes].]),
            (icon: bullet-icon, icon-solid: true, text: [Designed and implemented core CI/CD DevOps infrastructure with Jenkins, Docker, Sonatype Nexus, and GitLab.]),
          ))
        ],
      )

      #section-element(
        title: "Senior Software Engineer @ Ness KDC (HERE Technologies)",
        info: [_01/2017 --- 06/2017 | Kosice, Slovakia_],
        [
          #set text(size: sizes.text-s2)
          #set par(justify: false)
          #icon-list((
            (icon: bullet-icon, icon-solid: true, text: [Delivered full-stack mapping platform features and automated test suites with Java 8, Spring, Oracle DB, and modern web UI.]),
            (icon: bullet-icon, icon-solid: true, text: [Established modern architectural patterns and continuous integration workflows that created lasting standards across the team.]),
          ))
        ],
      )

      #section-element(
        title: "Java Developer & Tech Lead @ Senacor Technologies GmbH",
        info: [_10/2014 --- 12/2016 | Munich & Kosice_],
        [
          #set text(size: sizes.text-s2)
          #set par(justify: false)
          #icon-list((
            (icon: bullet-icon, icon-solid: true, text: [Spearheaded technical migration of a mission-critical German interbank ETL application from Java 5 to #highlight[Java 8], substantially improving calculation throughput.]),
            (icon: bullet-icon, icon-solid: true, text: [Served as internal Tech Lead: architected attendance and automated interview platforms; mentored junior engineers.]),
          ))
        ],
      )

    ]

    #colbreak()

    #section(title: "Experience (Continued)")[
      #section-element(
        title: "Java Solution Specialist @ VSE a.s. (RWE Group)",
        info: [_09/2013 --- 10/2014 | Kosice, Slovakia_],
        [
          #set text(size: sizes.text-s2)
          #set par(justify: false)
          #icon-list((
            (icon: bullet-icon, icon-solid: true, text: [Delivered customer self-service enterprise portal (#highlight[Webcentrum]) for a major regional utility provider, serving thousands of active consumers.]),
            (icon: bullet-icon, icon-solid: true, text: [Engineered internal B2B enterprise applications and automated reporting systems using Java, IBM WebSphere Portal, BIRT, and DB2.]),
          ))
        ],
      )
    ]

    #section(title: "Selected Projects & Open Source")[
      #section-element(
        title: "Wisdom Effect (SaaS product, side project)",
        info: [_2024 --- Present | #link("https://wisdomeffectapp.com")[wisdomeffectapp.com]_],
        [
          #set text(size: sizes.text-s2)
          #set par(justify: false)
          #icon-list((
            (icon: bullet-icon, icon-solid: true, text: [Built and operate a live SaaS that generates print-ready puzzle books for Amazon KDP: 52 puzzle types, visual editor, PDF export (#highlight[Next.js, React, TypeScript]).]),
            (icon: bullet-icon, icon-solid: true, text: [Integrated payments & webhooks (#highlight[Lemon Squeezy]), object storage (#highlight[Cloudflare R2]), transactional email (#highlight[Resend]), and error observability (#highlight[Sentry]).]),
            (icon: bullet-icon, icon-solid: true, text: [Engineered with agentic AI workflows (#highlight[Claude, Gemini]): custom CLI commands, skills, and automated refactoring and test generation with deterministic guardrails.]),
          ))
        ],
      )

      #section-element(title: "Independent Web Applications")[
        #set text(size: sizes.text-s2)
        #set par(justify: false)
        #icon-list((
          (icon: bullet-icon, icon-solid: true, text: [#highlight[pokemongo.sk (2026)]: Jamstack interactive Pokédex and Pokémon card store directory across SK & CZ. Engineered with Astro, Tailwind CSS, TypeScript (#link("https://pokemongo.sk")[pokemongo.sk]).]),
          (icon: bullet-icon, icon-solid: true, text: [#highlight[kryptotipy.sk (2026)]: Interactive crypto market educational game with real-time CoinGecko API data & CI/CD (#link("https://kryptotipy.sk")[kryptotipy.sk]).]),
          (icon: bullet-icon, icon-solid: true, text: [#highlight[peterszatmary.com]: Professional personal engineering portfolio showcase (#link("https://peterszatmary.com")[peterszatmary.com]).]),
        ))
      ]

      #section-element(title: "Open Source Contributions")[
        #set text(size: sizes.text-s2)
        #set par(justify: false)
        #icon-list((
          (icon: bullet-icon, icon-solid: true, text: [Contributor to `learnxinyminutes-docs` (community programming language reference).]),
          (icon: bullet-icon, icon-solid: true, text: [Contributor to `neo-project/neo-devpack-java` and `neo-project/examples-java` on GitHub.]),
        ))
      ]
    ]

    #section(title: "Education")[
      #section-element(
        title: "Technical University of Kosice",
        info: [_2011 --- 2013 | Kosice, Slovakia_],
        [
          #set text(size: sizes.text-s2)
          _Master's Degree (Ing.) in Computer Engineering_ \
          Thesis: #highlight[Analysis and Design of Distributed Applications for Cloud] \
          Focus: Distributed Systems, Cloud Architecture, Advanced Databases, Operating Systems
        ],
      )
    ]

    #section(title: "Courses & Continuous Learning")[
      #set text(size: sizes.text-s2)
      #set par(justify: false)
      #icon-list((
        (icon: bullet-icon, icon-solid: true, text: [#highlight[AWS Certified Developer Associate: Exam Preparation Course] --- Udemy (2021)]),
        (icon: bullet-icon, icon-solid: true, text: [#highlight[Software Architecture: Security & REST] --- Udemy (2021)]),
        (icon: bullet-icon, icon-solid: true, text: [#highlight[Microservices Architecture & Spring Cloud] --- Udemy (2021, 2017)]),
        (icon: bullet-icon, icon-solid: true, text: [#highlight[Complete Guide to Becoming a Software Architect] --- Udemy (2021)]),
        (icon: bullet-icon, icon-solid: true, text: [#highlight[Apache Spark: Scalable Machine Learning & Big Data] --- edX (2015)]),
        (icon: bullet-icon, icon-solid: true, text: [#highlight[Reactive Programming (RxJava) & TypeScript Fundamentals] --- Pluralsight (2016)]),
        (icon: bullet-icon, icon-solid: true, text: [#highlight[Linux System Administration] --- T-Systems Slovakia / CentOS (2010)]),
      ))
    ]
  ],
)
