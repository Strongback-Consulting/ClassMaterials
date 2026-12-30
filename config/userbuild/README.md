# IBM User Build (DBB) configuration notes

The `cobol-user-build` module needs IBM Dependency Based Build on the host.
The workspace `zapp.yaml` already carries the `zBuilder-userbuild` profile
(DBB v3 zBuilder lifecycle `user`).

## Host prerequisites (instructor / sysprog)

- DBB v3 or later installed with zBuilder. The z/OS UNIX profile of each class
  id must set `DBB_HOME`, `DBB_CONF` and `DBB_BUILD`.
- A USS build sandbox per student, e.g. `/u/<TSOID>/dbb-build`.
  The folder must exist before the first build.
- `dbb-app.yaml`, next to `zapp.yaml`, describes the class application to DBB.
  It is based on IBM's MortgageApplication sample. Ask your build engineer to
  check it against your build configuration in `$DBB_BUILD`, and test it before
  the class. It uses the IBM task names (`BMS`, `Cobol`, `PLI`, `Assembler`,
  `CPP`, `ImpactAnalysis`, `ScanLoadModule`, `ScannerInit`) and the variables
  `SCEELKED` and `SDFHLOAD`. Change any name that is different at your site.
- The file is for User Build of one program at a time. A full build of the class
  materials is not expected to be clean.
- Test one full build of `src/cobol/SAM3.cbl` before the class. The lab builds
  this program. It copies `CUST2PRO.cpy` and does not use Db2 or CICS.
- An RSE API connection, or a z/OSMF and an SSH connection.
- DBB v3 zBuilder: confirm `dbb build` works from a USS shell for a class id.
- Record the values in HOST-SETUP.md when validating the LPAR.

## Student-side settings (taught in the lab)

VS Code `settings.json` keys used by the lab:

```json
{
    "zopeneditor.userbuild.userSettings": {
        "dbbHlq": "<TSOID>.DBB",
        "dbbWorkspace": "/u/<TSOID>/dbb-build"
    }
}
```

- Compiler messages go to the VS Code Problems view. This needs the IDzEE
  activation, and `--errPrefix ${errPrefix}` in the `zapp.yaml` profile.
- Logs go to the `logs` folder of the workspace.

Full documentation: search "User build with IBM Dependency Based Build" in
the IBM Developer for z/OS 18.0.x documentation.
