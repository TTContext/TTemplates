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
| `Vcl` | VCL desktop application with `Trysil.Binding`: a list bound to the entities and a detail form |
| `Fmx` | FireMonkey application with `Trysil.Binding.Fmx`: a grid bound to the entities and a detail form |
| `ApiRest` | REST API server with `Trysil.Http`: controllers, authentication and OpenAPI |
| `Tests` | DUnitX test project on the chosen database, each test in a transaction rolled back at the end |

## Adding a template

Add a folder with the template (see [Writing a template](#writing-a-template))
and an entry in `Templates.json`:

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

## Writing a template

A template is a Delphi project that compiles as it is, in the `Template`
subfolder of its folder:

```
Console\
  Template\
    TConsoleTemplate.dpr
    TConsoleTemplate.dproj
    TConsoleTemplate.Connection.pas
    ...
  TFeatures.json            optional
```

### Names

The project is named `T<Folder>Template`: `TConsoleTemplate`, `TVclTemplate`.
The Expert replaces this name with the project name everywhere, in the names
of the files and in their text (`.pas`, `.dpr`, `.dproj`, `.dfm`, `.fmx`,
`.json`, `.sql`), so the units are named `T<Folder>Template.<Name>.pas`. It
also gives the project a new `ProjectGuid`.

### The connection

`T<Folder>Template.Connection.pas` holds the connection. The Expert writes
there what the user entered on the Database page:

- the unit `Trysil.Data.FireDAC.SQLite` becomes the driver unit of the chosen
  database;
- the constants `Driver`, `Server`, `Port`, `Username`, `Password` and
  `DatabaseName` get the values of the wizard.

Write the unit for SQLite, with one constant per line:

```delphi
const Driver: String = 'SQLite';
const DatabaseName: String = 'TConsoleTemplate.db';
```

### Features

A feature is a choice of the wizard. On the Database page it is the database
type, in lower case: `fb`, `ib`, `mariadb`, `ora`, `pg`, `mssql`, `sqlite`.
The REST API adds its own features (`auth`, `log`, `multitenant`, ...). A
condition is a feature, or `!feature` for its absence; a marker with a feature
the Expert does not know stops the generation.

In the `.pas`, `.dpr`, `.dfm`, `.fmx` and `.sql` files, markers keep or remove
the code:

| Marker | Effect |
| --- | --- |
| `{ TFeature:sqlite }` on the first line of a file | the file is kept only with SQLite |
| `{ TFeature:sqlite }` ... `{ /TFeature:sqlite }` on their own lines | the lines between are kept only with SQLite |
| `{ TFeature:sqlite }text{ /TFeature:sqlite }` in a line | `text` is kept only with SQLite |
| `(* TFeature:mssql` ... `*)` on their own lines | the lines between are commented out in the template, and uncommented with SQL Server |
| `-- TFeature:pg` on the first line of a `.sql` file | the script is kept only with PostgreSQL |

The markers themselves are always removed. Because they are comments, the
template compiles as it is: with the code of SQLite and without the code
inside `(*` `*)`.

A file removed by its first line is deleted, and so are the folders left
empty. The unit references of the `.dproj` are rewritten from the `uses` of
the `.dpr`, so a unit removed by a feature disappears from the project too.

### TFeatures.json

For files that cannot carry a marker, `TFeatures.json` maps a path to the
conditions it needs; when one does not hold, the path is removed:

```json
{
  "_Config/Tenants/": ["multitenant"],
  "__trysil/user.json": ["auth"],
  "_Config/TApiRestTemplate.json#log": ["log"]
}
```

A path ending in `/` is a folder, `file.json#member` is a member of a JSON
file (`a.b` goes into objects, `a[].b` into every item of an array).
