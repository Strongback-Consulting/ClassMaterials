//TEMPCOV  JOB CLASS=A,MSGCLASS=A,NOTIFY=&SYSUID,MSGLEVEL=(1,1)
//*--------------------------------------------------------------------
//* TEMPCOV - Compile and link CCNUAAM (C) for code coverage
//*
//* Copyright (c) 2026 Strongback Consulting
//* SPDX-License-Identifier: MIT
//* Released under the MIT License; see LICENSE at the root of the
//* ClassMaterials repository.
//*--------------------------------------------------------------------
//*
//* Code coverage for C needs debug data in the DWARF format, from a
//* compile in two stages. The TEST option is not supported for it.
//*
//*   ALLOC  creates CLASS.CEXP and CLASS.DBG if you do not have them
//*   PREP   stage 1: expands the includes and macros into CLASS.CEXP
//*   COMP   stage 2: compiles the expanded source, and writes the
//*          debug data to CLASS.DBG
//*   BIND   replaces CCNUAAM in CLASS.LOAD
//*
//* Keep the members in CLASS.CEXP and CLASS.DBG. The debugger reads
//* both when the program runs. Run the program with RUNTEMP.jcl.
//*
//* Before you submit:
//*  1. Update the job card as appropriate for your site
//*  2. If your data sets do not start with your TSO ID, change
//*     &SYSUID. in the SET MYHLQ statement
//*  3. Change CEE (Language Environment) and CBC (the C compiler) if
//*     your site uses other high-level qualifiers
//*  4. CLASS.C(CCNUAAM), CLASS.H(CCNUAAN) and CLASS.LOAD must exist.
//*     The Compile and Link C/C++ lab creates them.
//*
//* Each step should end with return code 0 (4 means warnings only).
//*--------------------------------------------------------------------
//         SET MYHLQ=&SYSUID.
//         SET LEHLQ=CEE
//         SET CHLQ=CBC
//         SET MEMBER=CCNUAAM
//*
//ALLOC    EXEC PGM=IEFBR14
//CEXP     DD DSN=&MYHLQ..CLASS.CEXP,DISP=(MOD,CATLG),
//            UNIT=SYSDA,SPACE=(TRK,(20,20,50)),DSNTYPE=LIBRARY,
//            DCB=(DSORG=PO,RECFM=FB,LRECL=80,BLKSIZE=0)
//DBG      DD DSN=&MYHLQ..CLASS.DBG,DISP=(MOD,CATLG),
//            UNIT=SYSDA,SPACE=(TRK,(20,20,50)),DSNTYPE=LIBRARY,
//            DCB=(DSORG=PO,RECFM=FB,LRECL=80,BLKSIZE=0)
//*
//* Stage 1: preprocess. SYSUT10 receives the expanded source.
//*
//PREP     EXEC PGM=CCNDRVR,REGION=0M,
//            PARM='PP(COMMENTS,NOLINES)'
//STEPLIB  DD DISP=SHR,DSN=&LEHLQ..SCEERUN2
//         DD DISP=SHR,DSN=&CHLQ..SCCNCMP
//         DD DISP=SHR,DSN=&LEHLQ..SCEERUN
//SYSLIB   DD DISP=SHR,DSN=&LEHLQ..SCEEH.H
//         DD DISP=SHR,DSN=&LEHLQ..SCEEH.SYS.H
//         DD DISP=SHR,DSN=&MYHLQ..CLASS.H
//SYSIN    DD DISP=SHR,DSN=&MYHLQ..CLASS.C(&MEMBER)
//SYSUT10  DD DISP=SHR,DSN=&MYHLQ..CLASS.CEXP(&MEMBER)
//SYSLIN   DD DUMMY
//SYSPRINT DD SYSOUT=*
//SYSOUT   DD SYSOUT=*
//SYSCPRT  DD SYSOUT=*
//SYSUT1   DD UNIT=SYSDA,SPACE=(32000,(30,30)),
//            DCB=(RECFM=FB,LRECL=80,BLKSIZE=3200)
//SYSUT5   DD UNIT=SYSDA,SPACE=(32000,(30,30)),
//            DCB=(RECFM=FB,LRECL=3200,BLKSIZE=12800)
//SYSUT6   DD UNIT=SYSDA,SPACE=(32000,(30,30)),
//            DCB=(RECFM=FB,LRECL=3200,BLKSIZE=12800)
//SYSUT7   DD UNIT=SYSDA,SPACE=(32000,(30,30)),
//            DCB=(RECFM=FB,LRECL=3200,BLKSIZE=12800)
//SYSUT8   DD UNIT=SYSDA,SPACE=(32000,(30,30)),
//            DCB=(RECFM=FB,LRECL=3200,BLKSIZE=12800)
//SYSUT14  DD UNIT=SYSDA,SPACE=(32000,(30,30)),
//            DCB=(RECFM=FB,LRECL=3200,BLKSIZE=12800)
//SYSUT16  DD UNIT=SYSDA,SPACE=(32000,(30,30)),
//            DCB=(RECFM=FB,LRECL=3200,BLKSIZE=12800)
//SYSUT17  DD UNIT=SYSDA,SPACE=(32000,(30,30)),
//            DCB=(RECFM=FB,LRECL=3200,BLKSIZE=12800)
//SYSUT9   DD UNIT=SYSDA,SPACE=(32000,(30,30)),
//            DCB=(RECFM=VB,LRECL=137,BLKSIZE=882)
//*
//* Stage 2: compile the expanded source. SYSCDBG receives the debug
//* data.
//*
//         IF (PREP.RC <= 4) THEN
//COMP     EXEC PGM=CCNDRVR,REGION=0M,
//            PARM=('DEBUG(FORMAT(DWARF),HOOK(LINE,NOBLOCK,PATH)',
//            'SYMBOL)',
//            'NOOPT,LONGNAME,LIST,GONUMBER')
//STEPLIB  DD DISP=SHR,DSN=&LEHLQ..SCEERUN2
//         DD DISP=SHR,DSN=&CHLQ..SCCNCMP
//         DD DISP=SHR,DSN=&LEHLQ..SCEERUN
//SYSLIB   DD DISP=SHR,DSN=&LEHLQ..SCEEH.H
//         DD DISP=SHR,DSN=&LEHLQ..SCEEH.SYS.H
//SYSIN    DD DISP=SHR,DSN=&MYHLQ..CLASS.CEXP(&MEMBER)
//SYSCDBG  DD DISP=SHR,DSN=&MYHLQ..CLASS.DBG(&MEMBER)
//SYSLIN   DD DSN=&&OBJECT,DISP=(NEW,PASS),
//            UNIT=SYSDA,SPACE=(TRK,(20,20)),
//            DCB=(RECFM=FB,LRECL=80,BLKSIZE=3120)
//SYSPRINT DD SYSOUT=*
//SYSOUT   DD SYSOUT=*
//SYSCPRT  DD SYSOUT=*
//SYSUT10  DD SYSOUT=*
//SYSUT1   DD UNIT=SYSDA,SPACE=(32000,(30,30)),
//            DCB=(RECFM=FB,LRECL=80,BLKSIZE=3200)
//SYSUT5   DD UNIT=SYSDA,SPACE=(32000,(30,30)),
//            DCB=(RECFM=FB,LRECL=3200,BLKSIZE=12800)
//SYSUT6   DD UNIT=SYSDA,SPACE=(32000,(30,30)),
//            DCB=(RECFM=FB,LRECL=3200,BLKSIZE=12800)
//SYSUT7   DD UNIT=SYSDA,SPACE=(32000,(30,30)),
//            DCB=(RECFM=FB,LRECL=3200,BLKSIZE=12800)
//SYSUT8   DD UNIT=SYSDA,SPACE=(32000,(30,30)),
//            DCB=(RECFM=FB,LRECL=3200,BLKSIZE=12800)
//SYSUT14  DD UNIT=SYSDA,SPACE=(32000,(30,30)),
//            DCB=(RECFM=FB,LRECL=3200,BLKSIZE=12800)
//SYSUT16  DD UNIT=SYSDA,SPACE=(32000,(30,30)),
//            DCB=(RECFM=FB,LRECL=3200,BLKSIZE=12800)
//SYSUT17  DD UNIT=SYSDA,SPACE=(32000,(30,30)),
//            DCB=(RECFM=FB,LRECL=3200,BLKSIZE=12800)
//SYSUT9   DD UNIT=SYSDA,SPACE=(32000,(30,30)),
//            DCB=(RECFM=VB,LRECL=137,BLKSIZE=882)
//         ENDIF
//*
//* Bind the program into CLASS.LOAD, which must be a PDSE.
//*
//         IF (PREP.RC <= 4 & COMP.RC <= 4) THEN
//BIND     EXEC PGM=IEWL,REGION=0M,
//            PARM='AMODE(31),RMODE(ANY),MAP,LIST(SUMMARY)'
//SYSLIB   DD DISP=SHR,DSN=&LEHLQ..SCEELKED
//SYSLMOD  DD DISP=SHR,DSN=&MYHLQ..CLASS.LOAD(&MEMBER)
//SYSPRINT DD SYSOUT=*
//SYSUT1   DD UNIT=SYSDA,SPACE=(TRK,(10,10))
//SYSLIN   DD DSN=&&OBJECT,DISP=(OLD,DELETE)
//         DD *
  ENTRY CEESTART
/*
//         ENDIF
