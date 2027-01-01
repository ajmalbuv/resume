#import "lib/template.typ": resume
#import "lib/data.typ": details, education, experience, languages, personal, projects, skills, summary

#show: resume.with(
  personal: personal,
  summary: summary,
  education: education,
  experience: experience,
  projects: projects,
  skills: skills,
  languages: languages,
  details: details,
  photo: image("lib/photo.jpeg", width: 2.0cm),
  body-font: "Roboto",
  header-font: "Montserrat",
)
