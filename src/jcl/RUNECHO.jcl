//RUNECHO  JOB CLASS=A,MSGCLASS=A,NOTIFY=&SYSUID,MSGLEVEL=(1,1)
//***************************************************************
//* This job runs ECHO, a PL/I program.
//* The Launch Debugging lab uses it with a z/OS Debugger profile.
//*
//*  1. Update the job card as appropriate for your site
//*  2. If your load library does not start with your TSO ID,
//*     change &SYSUID. in the SET MYHLQ statement
//*  3. Change EQAF00 to the high-level qualifier of the debugger
//*     at your site. If the debugger is in your system's link list,
//*     put //* in front of the DD statement for SEQAMOD instead.
//* TEST() lets the debugger wait for an active debugger profile.
//* In PL/I, runtime options such as TEST go before the slash.
//***************************************************************
//        SET MYHLQ=&SYSUID.
//        SET EQAHLQ=EQAF00
//STEP1 EXEC PGM=ECHO,
//           PARM='TEST()/'
//STEPLIB DD DISP=SHR,DSN=&MYHLQ..CLASS.LOAD
//* The next DD statement is the load library of the debugger.
//* See instruction 3 above.
//*
//        DD DISP=SHR,DSN=&EQAHLQ..SEQAMOD
//SYSOUT  DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
//* ECHO reads this file and prints it. SYSIN is not used.
//INFILE  DD *
HELLO FROM THE ECHO PROGRAM
/*
