#import "lib/template.typ": resume
#import "lib/data.typ": education, experience, languages, personal, projects, skills, summary

#show: resume.with(
  personal: personal,
  summary: summary,
  education: education,
  experience: experience,
  projects: projects,
  skills: skills,
  languages: languages,
  body-font: "Roboto",
  header-font: "Montserrat",
)
