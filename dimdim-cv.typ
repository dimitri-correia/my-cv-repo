#import "template/cv.typ": *
#import "template/elements.typ": *

#import "@preview/nth:1.0.1": nth

#let name = "CORREIA Dimitri"
#let mail = "dimitri.correia@proton.me"

#let fa-icon-factory = fa-icon-factory()

#let main-content = [
  == #fa-icon-factory("briefcase") Work Experience
  #make-main-content-block-with-timeline(
    [Present],
    [September 2024],
    [#fa-icon-factory("python") Python Developer (Django)],
    supplement: [#link("https://aimigo.coach", "Aimigo (ex Gymglish)")],
    [
      - Developed the backend for Aimigo, a new AI coaching platform (API design, database architecture, system integration).
      - Maintained and enhanced the legacy Gymglish Learning Series platform.
      - Optimized system performance and scalability to support growing user demand.
      - Built internal tools for employees, including back-office and CRM applications.
      #make-pill("Python")
      #make-pill("Django")
      #make-pill("SqlAlchemy")
      #make-pill("PostgreSQL")
      #make-pill("Jenkins")
      #make-pill("GitHub")
      #make-pill("Git")
    ],
  )
  #make-main-content-block-with-timeline(
    [September 2024],
    [September 2023],
    [#fa-icon-factory("java") Java Developer],
    supplement: [#link("https://www.soprasteria.com/", "Sopra Steria (working for the French government)")],
    [
      - Apprenticeship (Contrat de professionnalisation) for 1 year in a government-commissioned project for the #link("https://www.defense.gouv.fr/dga/dga-maitrise-linformation", "DGA MI: Directorate General of Armament (Information Systems Division)").
      - Developed a secure internal document sharing and editing platform for technical documents (tags, categories, access rights, preview, etc.).
      #make-pill("Java")
      #make-pill("Javascript")
      #make-pill("PostgreSQL")
      #make-pill("MongoDB")
      #make-pill("GitLab CI/CD")
      #make-pill("Git")
    ],
  )
  #make-main-content-block-with-timeline(
    [June 2023],
    [November 2022],
    [#fa-icon-factory("java") Java Developer],
    supplement: [#link("https://www.talkwalker.com/", "Talkwalker")],
    [
      - Gap year in 🇱🇺 Luxembourg, working as a Java Developer.
      - Developed and maintained the data source provisioning system.
      - Developed an automated system for daily data retrieval, standardization, and formatting to efficiently supply AI analysis pipelines.
      - Improved existing data sources by utilizing the APIs of various social networks such as YouTube, LinkedIn, and Meta.
      #make-pill("Java")
      #make-pill("API")
      #make-pill("Cassandra")
      #make-pill("Kafka")
      #make-pill("GitLab")
      #make-pill("Git")
      #make-pill("Linux")
    ],
  )
  #make-main-content-block-with-timeline(
    [September 2022],
    [March 2022],
    [#fa-icon-factory("java") Java Developer],
    supplement: [#link("https://polycea.fr/", "Polycea (ex Polyconseil)")],
    [
      - Working for the  #link("https://www.antai.fr/", "ANTAI: National Agency for Automated Infraction Processing").
      - Transformed product features and flows into backend logic.
      - Developed and maintained the connection between other services APIs.
      #make-pill("Java")
      #make-pill("Spring")
      #make-pill("PostgreSQL")
      #make-pill("GitLab CI/CD")
      #make-pill("Git")
    ],
  )
  #make-main-content-block-with-timeline(
    [July 2021],
    [June 2021],
    [#fa-icon-factory("python") Python Developer],
    supplement: [#link(
      "https://www-dam.cea.fr/",
      "Department of Military Applications at the French Alternative Energies and Atomic Energy Commission (CEA DAM)",
    )],
    [
      - Developed a command-line document management tool to facilitate storage and sharing of documents among laboratory researchers.
      #make-pill("Python")
      #make-pill("SQLite")
      #make-pill("Linux")
    ],
  )

  == #fa-icon-factory("code-fork") Other Projects
  #make-main-content-block(
    [#fa-icon-factory("laptop")Hackathon / CTF (Capture The Flag) honors],
    [
      #fa-icon-factory("medal") 1st place in March 2022 - CTF  "Hack'lantique" by IMT Atlantique (team of 5) #linebreak()
      #fa-icon-factory("medal") 1st place in October 2021 - Hackathon "Break the code" by Sopra Steria (team of 3)
    ],
  )
  #make-main-content-block(
    [#fa-icon-factory("dumbbell") Personal Projects],
    [
      - Developed xxxx.
      - Using Rust, Axum, PostgreSQL.
      - see my #link("https://github.com/dimitri-correia", "github: dimitri-correia") for more details
    ],
    supplement: "Is still a work in progress",
  )
  #make-main-content-block(
    [#fa-icon-factory("file-invoice-dollar") #link(
        "https://junior-atlantique.fr/",
        "IT Department, Junior Atlantique ",
      )],
    [
      - 1 year mandate (2021/2022) in the IT department.
      - Collaborated with companies, overseeing projects involving student teams from IMT Atlantique with consulting and pricing for IT tenders.
      - Monitored project progress and supervised student work to ensure timely completion and adherence to client requirements.
      - Developed internal tools, managed IT resources efficiently to support multiple projects.
      - Ensured GDPR compliance.
    ],
    supplement: "Junior Enterprise (JE) of IMT Atlantique",
  )
]

#let aside-content = [
  #heading(name, level: 1)

  == #fa-icon-factory("address-card") Personal Information

  #make-aside-grid(
    fa-icon-factory("calendar"),
    [May #nth(5, sup: true), 1999],
    fa-icon-factory("map-marker-alt"),
    [Paris, France],
    fa-icon-factory("at"),
    [#link("mailto:" + mail, mail)],
  )

  == #fa-icon-factory("network-wired") Social Network
  #make-aside-grid(
    fa-icon-factory("linkedin"),
    [#link("https://www.linkedin.com/in/dimitri-correia/", "linkedin: dimitri-correia")],
    fa-icon-factory("github"),
    [#link("https://github.com/dimitri-correia", "github: dimitri-correia")],
  )

  == #fa-icon-factory("passport") Languages
  #make-aside-grid(
    columns: 3,
    rows: 15pt,
    align: (horizon + center, horizon + left, horizon + left),
    text("🇫🇷", size: 16pt),
    [French],
    [Mother tongue],
    text("🇬🇧", size: 16pt),
    [English],
    [C1 #linebreak() TOEIC: 960 / IELTS: 7.0],
    text("🇪🇸", size: 16pt),
    [Spanish],
    [B2],
  )

  == #fa-icon-factory("code") Hard Skills
  #make-aside-grid(
    columns: 2,
    [#fa-icon-factory("python") #fa-icon-factory("java") #fa-icon-factory("rust")],
    [Python/Java/Rust],
    fa-icon-factory("database"),
    [PostgreSQL/SQLite/Nosql],
    fa-icon-factory("square-js"),
    [ JavaScript/ TypeScript],
    fa-icon-factory("server"),
    [Backend/API],
    fa-icon-factory("cloud"),
    [CI/CD],
    fa-icon-factory("docker"),
    [Docker/Podman],
    // fa-icon-factory("react"),
    // [React Native],
  )

  == #fa-icon-factory("graduation-cap") Education
  #grid(
    columns: (2fr, 1fr),
    column-gutter: 0.6em,
    [
      #set par(justify: true, spacing: 0.0em, leading: 0.3em)
      *IMT Atlantique* #linebreak()
      Computer engineering with a focus on back-end development.
    ],
    image("assets/images/imt.png"),
  )

  #make-aside-content-block-with-timeline(2024, (
    ("3rd year", "Rennes", ("Cybersecurity.", "Alongside an Apprenticeship.")),
    ("Gap year abroad", "🇱🇺 Luxembourg", ("Backend Java Developer.",)),
    (
      "2nd year",
      "Rennes",
      ("Cloud & Digital Platforms.", "Junior Enterprise (JE) member.", "Pole event in the student office (BDE)."),
    ),
    ("1st year", "Nantes", ("Programming - Java/Python/DB.",)),
  ))

  == #fa-icon-factory("heart") Hobbies
  #make-aside-grid(
    columns: 2,
    [#fa-icon-factory("person-swimming") #fa-icon-factory("person-biking") #fa-icon-factory("person-running") ],
    [Triathlon],
    fa-icon-factory("futbol"),
    [Football],
    fa-icon-factory("flag-checkered"),
    [Formula 1],
    fa-icon-factory("microchip"),
    [New technologies],
  )

]

#dimdim-cv(
  pages-content: (
    ("left": aside-content, "main": main-content),
  ),
)
