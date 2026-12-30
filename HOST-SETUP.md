# Host setup for the IDz on VS Code class

Instructor-facing checklist for preparing the training LPAR and each
student id. Replace the tokens everywhere they appear:

| Token | Meaning |
|-------|---------|
| `<HOSTNAME>` | Training LPAR host name |
| `<TSOID>` | Student TSO user id |
| `<ACCOUNT>` | TSO account number for the class |
| `<DEBUG-PROFILE-SERVICE-PORT>` | Debug Profile Service port (default 8143) |

The Git modules need one more piece of preparation, on the Git side rather
than the host: the customer's fork of the class materials, referred to as
`<CLASS-REPO-URL>`. See `CLASS-REPO-SETUP.md`.

## 1. Connection endpoints

At least one of (both preferred — the labs teach both profile types):

- **z/OSMF** reachable over HTTPS (default port 443).
- **RSE API** server (required for `remote-connection-emulator` and
  activation by server). Default port 6800. The table in
  `zos-resources-view` also works with z/OSMF, but some columns are
  different and content searches can need RSE API.
- **Debug Profile Service** and **Remote Debug Service**, for the debugger
  and coverage modules. The ports are often 8143 and 8002. The
  `class-debug` profile holds only the first one; see
  `config/debug/README.md`. The Debug Profile Service must publish the port
  of the Remote Debug Service, because the template does not set it.
  IBM does not support IBM Z Open Debug with IDz on VS Code on macOS. Plan
  Windows computers for `debug-profiles`, `cobol-debug-fundamentals` and
  `code-coverage`.
- TN3270 port for the Remote Connection Emulator module.

Update `config/zowe.config.json` with the real host and ports; students
copy it during the `zowe-connection` lab and store credentials in the
secure credential store.

Teach `zowe-connection` before `remote-connection-emulator`, which needs the
`class-rse` profile. If the class uses z/OSMF only, `cobol-user-build` also
needs an SSH profile. The template does not have one.

## 2. Per-student data sets

Per student. The `mvs-datasets` lab allocates all of them except `CLASS.REXX`:

| Data set | DCB | Purpose |
|----------|-----|---------|
| `<TSOID>.CLASS.COBOL` | PDS-E, FB 80 | COBOL programs |
| `<TSOID>.CLASS.COPYLIB` | PDS-E, FB 80 | Copybooks |
| `<TSOID>.CLASS.JCL` | PDS-E, FB 80 | Compile/run JCL |
| `<TSOID>.CLASS.REXX` | PDS-E, FB 80 | REXX execs |
| `<TSOID>.CLASS.LOAD` | PDS-E, U | Load modules |

Students upload members from `src/cobol`, `src/copy` and `src/jcl` with
Zowe Explorer: the first ones in the `mvs-datasets` lab, the others in the
lab that needs them. No lab uploads `src/rexx` to a data set, so `CLASS.REXX` is optional. `src/data/*.tdat` are sample
fixed-length records that `editor-configuration` opens in the Line Hex
Editor; they stay on the workstation. None of the run or debug labs reads a
data set: `EBUD00` takes its input as a PARM (`src/jcl/EBUDRUN.jcl`).

Each student also needs a z/OS UNIX home directory that they can write to,
such as `/u/<TSOID>`. The `zos-unix-files` lab copies `TELLTIME.rex` there.
If your site uses another path or lower-case names, tell the students.

## 3. Compile/link and run

- The labs compile with two jobs that use the Enterprise COBOL `IGYWCL`
  procedure: `src/jcl/COBCOMP.jcl` (one program - `COBLOAN` in the
  remote compile lab) and `src/jcl/EBUDCMP.jcl` (`EBUD00`-`EBUD03` for the
  debugger and coverage labs, which also needs `CEE.SCEESAMP`). Check both
  names against your site before the class, and that each student has a
  `<TSOID>.CLASS.LOAD` PDS-E.
- The C code coverage lab compiles `CCNUAAM` with `src/jcl/TEMPCOV.jcl`,
  which uses the XL C compiler (`CBC.SCCNCMP`) and Language Environment
  (`CEE`) libraries. Check both prefixes. The job has not been run on z/OS
  yet: run it once before the class, and then run the lab.
- `COMPILE.jcl` (a C++ compile) and `SAMCMPLK.jcl` (another site's COBOL
  compile) are editing material for the JCL editor labs. They are not
  meant to be submitted as they stand.
- COBOL 6.x compiler available; debug labs need `TEST(...)` options (see
  `config/debug/README.md`).

## 4. Optional host components (module-by-module)

| Module | Needs |
|--------|-------|
| `cobol-user-build`, `git-zos-workflow` | DBB with zBuilder, a z/OS UNIX folder for each student, and a check of `dbb-app.yaml` with your build engineer (`config/userbuild/README.md`) |
| `debug-profiles`, `cobol-debug-fundamentals` | z/OS Debugger + Debug Profile Service + Remote Debug Service |
| `code-coverage` | The same, with the Code Coverage Service options enabled in the Remote Debug Service, and the IBM Compiled Code Coverage extension in VS Code |
| `zcodescan` | ZCodeScan rule sets / entitlement |
| `agent-mode` | Agent Mode / AI entitlement |
| `zos-resources-view` | IDzEE activation; RSE API server or z/OSMF |
| `remote-connection-emulator` | RSE API server 1.2.1 or later with the emulator turned on (`RCE_ENABLE`, `RCE_PORT`) and a VU licence; IDzEE activation |
| `zowe-cli-terminal` | z/OSMF. Students install Node.js (22.11 or later) and Zowe CLI in the lab. They need administrator rights and access to `nodejs.org` and `registry.npmjs.org`. If they do not have these, install both programs before the class and check with `zowe --version` |

## 5. Validation dry run

Before the first delivery, walk one student id through:
`zowe-connection` → `mvs-datasets` (upload) → `jes-jobs`
(`JESDEMO.jcl`) → `cobol-remote-compile` (`COBLOAN.cbl`) →
`debug-profiles` (`EBUDCMP.jcl`) → `cobol-debug-fundamentals` (`EBUD00`) →
`code-coverage`. Then check `zos-unix-files`, `zos-resources-view` and
`zowe-cli-terminal`. The other labs depend only on these paths, the optional
components in section 4 and the local workspace.
