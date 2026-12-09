# TTemplates

Application templates for Trysil, the Delphi ORM: REST API, VCL, FMX and
console projects, available in the IDE through the Trysil Expert
(File > New > Other).

You don't need to clone this repository. The Trysil Expert reads
`Templates.json` when the IDE starts and adds one item per template to the
Trysil category of File > New > Other. When you pick one, the Expert downloads
the template and creates the project.

## Templates

| Folder | Project |
| --- | --- |
| `ApiRest` | REST API server with `Trysil.Http`: controllers, authentication and OpenAPI |
| `Vcl` | VCL desktop application with `Trysil.Binding` |
| `Fmx` | multi-platform FireMonkey application with `Trysil.Binding.Fmx` |
| `Console` | console application that uses the Trysil ORM |

## Adding a template

Add a folder with the project and an entry in `Templates.json`:

```json
{
  "name": "Trysil Console Application",
  "description": "A console application that uses the Trysil ORM.",
  "folder": "Console"
}
```

The new template appears in File > New > Other the next time the IDE starts.
