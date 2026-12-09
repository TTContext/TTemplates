# TTemplates

Application templates for Trysil, the Delphi ORM: console, VCL, FMX,
REST API and DUnitX test projects, available in the IDE through the Trysil Expert
(File > New > Other).

You don't need to clone this repository. The Trysil Expert reads
`Templates.json` when the IDE starts and adds one item per template to the
Trysil category of File > New > Other. When you pick one, the Expert downloads
the template and creates the project.

## Templates

| Folder | Project |
| --- | --- |
| `Console` | console application that uses the Trysil ORM |
| `Vcl` | VCL desktop application with `Trysil.Binding` |
| `Fmx` | multi-platform FireMonkey application with `Trysil.Binding.Fmx` |
| `ApiRest` | REST API server with `Trysil.Http`: controllers, authentication and OpenAPI |
| `Tests` | DUnitX test project on an in-memory SQLite database |

## Adding a template

Add a folder with the project and an entry in `Templates.json`:

```json
{
  "name": "Trysil Console Application",
  "description": "A console application that uses the Trysil ORM.",
  "folder": "Console",
  "pages": ["project", "database"],
  "icon": "AAABAAMAEBAAAAEAIAB..."
}
```

`pages` lists the pages of the wizard the template uses: `project`, `api`,
`database`, `log` and `service`. With `api` the Expert creates a REST API
project; without `pages` every page is shown.

`icon` is an `.ico` file in base64, with images from 16 to 256 pixels (PNG from
128 pixels up): the gallery draws the largest one. Without it the template
shows the default icon of the IDE.

The new template appears in File > New > Other the next time the IDE starts.
