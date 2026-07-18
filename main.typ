#import "template.typ": project

#show: project.with(
  title: "Typst Document Workspace",
  subtitle: "A clean starter document for cloud-built PDFs",
  author: "Your Name or Organization",
  date: datetime.today().display("[month repr:long] [day], [year]"),
)

#include "content/body.typ"
