# IBM Z Open Debug configuration notes

The debug modules (`debug-profiles`, `cobol-debug-fundamentals`,
`code-coverage`) need z/OS Debugger host components.

## Host prerequisites (instructor / sysprog)

- z/OS Debugger installed and licensed (part of IDzEE / ADFz).
- **Debug Profile Service** started task up and reachable
  (default port 8143; record the real value in HOST-SETUP.md).
- Programs compiled with debug options: `TEST(...)` plus
  `LIST,MAP,XREF,SOURCE` — the class job `src/jcl/EBUDCMP.jcl`
  compiles `EBUD00` to `EBUD03` with these options.
- **Remote Debug Service** started task up and reachable. VS Code gets the
  debug sessions from it.
- For code coverage: the Code Coverage Service options enabled in the
  Remote Debug Service.

## Student-side settings (taught in the labs)

- The connection is the `class-debug` profile (type `zOpenDebug`) in
  `config/zowe.config.json`. Students paste that file into their global
  Zowe configuration in the `zowe-connection` lab. The host name and the
  credentials come from the `base` profile. There is no VS Code setting
  for the connection.
- `dpsPort` is the Debug Profile Service port. Change it in the template if
  your site does not use 8143.
- The template does not set the Remote Debug Service port, because IBM Z
  Open Debug can get it from the Debug Profile Service. If the debugger
  does not connect, add `"rdsPort": 8002` and `"rdsSecured": true` with
  your site's values. Test this before the class.
- The **z/OS Debugger Profiles** view in Zowe Explorer is where students log
  in and where profiles are created and activated.
- Batch labs run `EBUD00` by submitting `src/jcl/EBUDRUN.jcl` while the
  profile is active. The profile's load module and program names must match
  `EBUD*`. No `launch.json` is needed.
- **Activate for Code Coverage** needs the IBM Compiled Code Coverage
  extension in VS Code.
- A profile stays active on the host until somebody inactivates it, even
  after VS Code is closed.

Full documentation: search "Remote debugging with IBM Z Open Debug" in the
IBM Developer for z/OS 18.0.x documentation.
