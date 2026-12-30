//RUNTEMP  JOB CLASS=A,MSGCLASS=A,NOTIFY=&SYSUID,MSGLEVEL=(1,1)
//***************************************************************
//* This job runs CCNUAAM, a C program.
//* The Launch Debugging lab uses it with a z/OS Debugger profile.
//*
//*  1. Update the job card as appropriate for your site
//*  2. If your load library does not start with your TSO ID,
//*     change &SYSUID. in the SET MYHLQ statement
//*  3. Change EQAF00 to the high-level qualifier of the debugger
//*     at your site. If the debugger is in your system's link list,
//*     put //* in front of the DD statement for SEQAMOD instead.
//* TEST() lets the debugger wait for an active debugger profile.
//* In C, runtime options go before the slash. 19 is the argument.
//***************************************************************
//        SET MYHLQ=&SYSUID.
//        SET EQAHLQ=EQAF00
//STEP1 EXEC PGM=CCNUAAM,
//           PARM='TEST()/19'
//STEPLIB DD DISP=SHR,DSN=&MYHLQ..CLASS.LOAD
//* The next DD statement is the load library of the debugger.
//* See instruction 3 above.
//*
//        DD DISP=SHR,DSN=&EQAHLQ..SEQAMOD
//SYSOUT  DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
