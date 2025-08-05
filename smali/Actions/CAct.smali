.class public abstract LActions/CAct;
.super LEvents/CEvent;
.source "CAct.java"


# static fields
.field public static final ACTFLAGS_REPEAT:B = 0x1t

.field public static final NACT_EXTAPPLYANGULARIMPULSE:I = 0x4700

.field public static final NACT_EXTAPPLYFORCE:I = 0x4800

.field public static final NACT_EXTAPPLYIMPULSE:I = 0x4600

.field public static final NACT_EXTAPPLYTORQUE:I = 0x4900

.field public static final NACT_EXTSETANGULARVELOCITY:I = 0x4b00

.field public static final NACT_EXTSETDENSITY:I = 0x5000

.field public static final NACT_EXTSETELASTICITY:I = 0x4500

.field public static final NACT_EXTSETFRICTION:I = 0x4400

.field public static final NACT_EXTSETGRAVITYSCALE:I = 0x5100

.field public static final NACT_EXTSETLINEARVELOCITY:I = 0x4a00

.field public static final NACT_EXTSTOPFORCE:I = 0x4e00

.field public static final NACT_EXTSTOPTORQUE:I = 0x4f00


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, LEvents/CEvent;-><init>()V

    return-void
.end method

.method public static create(LApplication/CRunApp;)LActions/CAct;
    .locals 18
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 68
    iget-object v1, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v1}, LServices/CFile;->getFilePointer()I

    move-result v1

    int-to-long v1, v1

    .line 70
    iget-object v3, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3}, LServices/CFile;->readAShort()S

    move-result v3

    .line 72
    iget-object v4, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v4}, LServices/CFile;->readAInt()I

    move-result v4

    const/4 v6, 0x1

    sparse-switch v4, :sswitch_data_0

    const/high16 v8, -0x10000

    and-int/2addr v8, v4

    sparse-switch v8, :sswitch_data_1

    .line 792
    new-instance v8, LActions/CActExtension;

    invoke-direct {v8}, LActions/CActExtension;-><init>()V

    goto/16 :goto_2

    .line 440
    :sswitch_0
    new-instance v8, LActions/ACT_STRSETSTRING;

    invoke-direct {v8}, LActions/ACT_STRSETSTRING;-><init>()V

    goto/16 :goto_2

    .line 428
    :sswitch_1
    new-instance v8, LActions/ACT_STRSET;

    invoke-direct {v8}, LActions/ACT_STRSET;-><init>()V

    goto/16 :goto_2

    .line 425
    :sswitch_2
    new-instance v8, LActions/ACT_STRSETCOLOUR;

    invoke-direct {v8}, LActions/ACT_STRSETCOLOUR;-><init>()V

    goto/16 :goto_2

    .line 476
    :sswitch_3
    new-instance v8, LActions/ACT_CSUBVALUE;

    invoke-direct {v8}, LActions/ACT_CSUBVALUE;-><init>()V

    goto/16 :goto_2

    .line 473
    :sswitch_4
    new-instance v8, LActions/ACT_CADDVALUE;

    invoke-direct {v8}, LActions/ACT_CADDVALUE;-><init>()V

    goto/16 :goto_2

    .line 470
    :sswitch_5
    new-instance v8, LActions/ACT_CSETVALUE;

    invoke-direct {v8}, LActions/ACT_CSETVALUE;-><init>()V

    goto/16 :goto_2

    .line 170
    :sswitch_6
    new-instance v8, LActions/ACT_SKIP;

    invoke-direct {v8}, LActions/ACT_SKIP;-><init>()V

    goto/16 :goto_2

    .line 164
    :sswitch_7
    new-instance v8, LActions/ACT_SUBVARG;

    invoke-direct {v8}, LActions/ACT_SUBVARG;-><init>()V

    goto/16 :goto_2

    .line 160
    :sswitch_8
    new-instance v8, LActions/ACT_SUBVARGDBL;

    invoke-direct {v8}, LActions/ACT_SUBVARGDBL;-><init>()V

    goto :goto_0

    .line 157
    :sswitch_9
    new-instance v8, LActions/ACT_SUBVARG;

    invoke-direct {v8}, LActions/ACT_SUBVARG;-><init>()V

    goto/16 :goto_2

    .line 356
    :sswitch_a
    new-instance v8, LActions/ACT_SKIP;

    invoke-direct {v8}, LActions/ACT_SKIP;-><init>()V

    goto/16 :goto_2

    .line 153
    :sswitch_b
    new-instance v8, LActions/ACT_SUBVARGINT;

    invoke-direct {v8}, LActions/ACT_SUBVARGINT;-><init>()V

    goto :goto_1

    .line 150
    :sswitch_c
    new-instance v8, LActions/ACT_ADDVARG;

    invoke-direct {v8}, LActions/ACT_ADDVARG;-><init>()V

    goto/16 :goto_2

    .line 353
    :sswitch_d
    new-instance v8, LActions/ACT_SKIP;

    invoke-direct {v8}, LActions/ACT_SKIP;-><init>()V

    goto/16 :goto_2

    .line 146
    :sswitch_e
    new-instance v8, LActions/ACT_ADDVARGDBL;

    invoke-direct {v8}, LActions/ACT_ADDVARGDBL;-><init>()V

    goto :goto_0

    .line 350
    :sswitch_f
    new-instance v8, LActions/ACT_SKIP;

    invoke-direct {v8}, LActions/ACT_SKIP;-><init>()V

    goto/16 :goto_2

    .line 143
    :sswitch_10
    new-instance v8, LActions/ACT_ADDVARG;

    invoke-direct {v8}, LActions/ACT_ADDVARG;-><init>()V

    goto/16 :goto_2

    .line 347
    :sswitch_11
    new-instance v8, LActions/ACT_SKIP;

    invoke-direct {v8}, LActions/ACT_SKIP;-><init>()V

    goto/16 :goto_2

    .line 139
    :sswitch_12
    new-instance v8, LActions/ACT_ADDVARGINT;

    invoke-direct {v8}, LActions/ACT_ADDVARGINT;-><init>()V

    goto :goto_1

    .line 344
    :sswitch_13
    new-instance v8, LActions/ACT_SKIP;

    invoke-direct {v8}, LActions/ACT_SKIP;-><init>()V

    goto/16 :goto_2

    .line 136
    :sswitch_14
    new-instance v8, LActions/ACT_SETVARG;

    invoke-direct {v8}, LActions/ACT_SETVARG;-><init>()V

    goto/16 :goto_2

    .line 132
    :sswitch_15
    new-instance v8, LActions/ACT_SETVARGDBL;

    invoke-direct {v8}, LActions/ACT_SETVARGDBL;-><init>()V

    :goto_0
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x1

    goto/16 :goto_5

    .line 129
    :sswitch_16
    new-instance v8, LActions/ACT_SETVARG;

    invoke-direct {v8}, LActions/ACT_SETVARG;-><init>()V

    goto/16 :goto_2

    .line 125
    :sswitch_17
    new-instance v8, LActions/ACT_SETVARGINT;

    invoke-direct {v8}, LActions/ACT_SETVARGINT;-><init>()V

    :goto_1
    const/4 v9, 0x0

    const/4 v10, 0x1

    goto/16 :goto_4

    .line 329
    :sswitch_18
    new-instance v8, LActions/ACT_SETFRAMEBDKCOLOR;

    invoke-direct {v8}, LActions/ACT_SETFRAMEBDKCOLOR;-><init>()V

    goto/16 :goto_2

    .line 239
    :sswitch_19
    new-instance v8, LActions/ACT_SETSAMPLEMAINPAN;

    invoke-direct {v8}, LActions/ACT_SETSAMPLEMAINPAN;-><init>()V

    goto/16 :goto_2

    .line 110
    :sswitch_1a
    new-instance v8, LActions/ACT_SETGLOBALSTRING;

    invoke-direct {v8}, LActions/ACT_SETGLOBALSTRING;-><init>()V

    goto/16 :goto_2

    .line 98
    :sswitch_1b
    new-instance v8, LActions/ACT_STARTLOOP;

    invoke-direct {v8}, LActions/ACT_STARTLOOP;-><init>()V

    goto/16 :goto_2

    .line 305
    :sswitch_1c
    new-instance v8, LActions/ACT_CDISPLAYY;

    invoke-direct {v8}, LActions/ACT_CDISPLAYY;-><init>()V

    goto/16 :goto_2

    .line 95
    :sswitch_1d
    new-instance v8, LActions/ACT_GRPDEACTIVATE;

    invoke-direct {v8}, LActions/ACT_GRPDEACTIVATE;-><init>()V

    goto/16 :goto_2

    .line 92
    :sswitch_1e
    new-instance v8, LActions/ACT_GRPACTIVATE;

    invoke-direct {v8}, LActions/ACT_GRPACTIVATE;-><init>()V

    goto/16 :goto_2

    .line 89
    :sswitch_1f
    new-instance v8, LActions/ACT_ADDVARG;

    invoke-direct {v8}, LActions/ACT_ADDVARG;-><init>()V

    goto/16 :goto_2

    .line 86
    :sswitch_20
    new-instance v8, LActions/ACT_SUBVARG;

    invoke-direct {v8}, LActions/ACT_SUBVARG;-><init>()V

    goto/16 :goto_2

    .line 290
    :sswitch_21
    new-instance v8, LActions/ACT_ENDGAME;

    invoke-direct {v8}, LActions/ACT_ENDGAME;-><init>()V

    goto/16 :goto_2

    .line 83
    :sswitch_22
    new-instance v8, LActions/ACT_SETVARG;

    invoke-direct {v8}, LActions/ACT_SETVARG;-><init>()V

    goto/16 :goto_2

    .line 284
    :sswitch_23
    new-instance v8, LActions/ACT_GOLEVEL;

    invoke-direct {v8}, LActions/ACT_GOLEVEL;-><init>()V

    goto/16 :goto_2

    .line 77
    :sswitch_24
    new-instance v8, LActions/ACT_SKIP;

    invoke-direct {v8}, LActions/ACT_SKIP;-><init>()V

    goto/16 :goto_2

    .line 404
    :sswitch_25
    new-instance v8, LActions/ACT_CREATE;

    invoke-direct {v8}, LActions/ACT_CREATE;-><init>()V

    goto/16 :goto_2

    .line 780
    :sswitch_26
    new-instance v8, LActions/ACT_EXTFOREACH;

    invoke-direct {v8}, LActions/ACT_EXTFOREACH;-><init>()V

    goto/16 :goto_2

    .line 723
    :sswitch_27
    new-instance v8, LActions/ACT_EXTSPRFRONT;

    invoke-direct {v8}, LActions/ACT_EXTSPRFRONT;-><init>()V

    goto :goto_2

    .line 720
    :sswitch_28
    new-instance v8, LActions/ACT_EXTSETTEXTCOLOR;

    invoke-direct {v8}, LActions/ACT_EXTSETTEXTCOLOR;-><init>()V

    goto :goto_2

    .line 705
    :sswitch_29
    new-instance v8, LActions/ACT_EXTSETFONTSIZE;

    invoke-direct {v8}, LActions/ACT_EXTSETFONTSIZE;-><init>()V

    goto :goto_2

    :sswitch_2a
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x1

    goto/16 :goto_b

    :sswitch_2b
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x1

    goto :goto_a

    :sswitch_2c
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    goto :goto_9

    :sswitch_2d
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x1

    goto :goto_8

    :sswitch_2e
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x1

    goto :goto_7

    .line 639
    :sswitch_2f
    new-instance v8, LActions/ACT_EXTSETVAR;

    invoke-direct {v8}, LActions/ACT_EXTSETVAR;-><init>()V

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x1

    goto :goto_6

    .line 627
    :sswitch_30
    new-instance v8, LActions/ACT_EXTSHOW;

    invoke-direct {v8}, LActions/ACT_EXTSHOW;-><init>()V

    goto :goto_2

    .line 624
    :sswitch_31
    new-instance v8, LActions/ACT_EXTHIDE;

    invoke-direct {v8}, LActions/ACT_EXTHIDE;-><init>()V

    goto :goto_2

    .line 618
    :sswitch_32
    new-instance v8, LActions/ACT_EXTDESTROY;

    invoke-direct {v8}, LActions/ACT_EXTDESTROY;-><init>()V

    goto :goto_2

    .line 597
    :sswitch_33
    new-instance v8, LActions/ACT_EXTFORCEANIM;

    invoke-direct {v8}, LActions/ACT_EXTFORCEANIM;-><init>()V

    goto :goto_2

    :sswitch_34
    const/4 v8, 0x0

    :goto_2
    const/4 v9, 0x0

    :goto_3
    const/4 v10, 0x0

    :goto_4
    const/4 v11, 0x0

    :goto_5
    const/4 v12, 0x0

    :goto_6
    const/4 v13, 0x0

    :goto_7
    const/4 v14, 0x0

    :goto_8
    const/4 v15, 0x0

    :goto_9
    const/16 v16, 0x0

    :goto_a
    const/16 v17, 0x0

    goto :goto_b

    .line 555
    :sswitch_35
    new-instance v8, LActions/ACT_EXTSETY;

    invoke-direct {v8}, LActions/ACT_EXTSETY;-><init>()V

    goto :goto_2

    .line 552
    :sswitch_36
    new-instance v8, LActions/ACT_EXTSETX;

    invoke-direct {v8}, LActions/ACT_EXTSETX;-><init>()V

    goto :goto_2

    .line 549
    :sswitch_37
    new-instance v8, LActions/ACT_EXTSETPOS;

    invoke-direct {v8}, LActions/ACT_EXTSETPOS;-><init>()V

    goto :goto_2

    :sswitch_38
    const/4 v8, 0x0

    const/4 v9, 0x1

    goto :goto_3

    :goto_b
    if-eqz v8, :cond_1a

    .line 800
    iput v4, v8, LActions/CAct;->evtCode:I

    .line 801
    iget-object v5, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->readAShort()S

    move-result v5

    iput-short v5, v8, LActions/CAct;->evtOi:S

    .line 802
    iget-object v5, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->readAShort()S

    move-result v5

    iput-short v5, v8, LActions/CAct;->evtOiList:S

    .line 803
    iget-object v5, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->readByte()B

    move-result v5

    iput-byte v5, v8, LActions/CAct;->evtFlags:B

    .line 804
    iget-object v5, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->readByte()B

    move-result v5

    iput-byte v5, v8, LActions/CAct;->evtFlags2:B

    .line 805
    iget-object v5, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->readByte()B

    move-result v5

    iput-byte v5, v8, LActions/CAct;->evtNParams:B

    .line 806
    iget-object v5, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->readByte()B

    move-result v5

    iput-byte v5, v8, LActions/CAct;->evtDefType:B

    if-eqz v9, :cond_0

    .line 811
    iget-byte v5, v8, LActions/CAct;->evtNParams:B

    sub-int/2addr v5, v6

    int-to-byte v5, v5

    iput-byte v5, v8, LActions/CAct;->evtNParams:B

    .line 812
    iget-object v5, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->getFilePointer()I

    move-result v5

    .line 813
    iget-object v9, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v9}, LServices/CFile;->readAShort()S

    move-result v9

    .line 814
    iget-object v7, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v7}, LServices/CFile;->readAShort()S

    .line 815
    iget-object v7, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v7}, LServices/CFile;->readAShort()S

    move-result v7

    .line 816
    iget-object v6, v0, LApplication/CRunApp;->file:LServices/CFile;

    add-int/2addr v5, v9

    invoke-virtual {v6, v5}, LServices/CFile;->seek(I)V

    goto :goto_c

    :cond_0
    const/4 v7, 0x0

    .line 820
    :goto_c
    iget-byte v5, v8, LActions/CAct;->evtNParams:B

    if-lez v5, :cond_1

    .line 822
    iget-byte v5, v8, LActions/CAct;->evtNParams:B

    new-array v5, v5, [LParams/CParam;

    iput-object v5, v8, LActions/CAct;->evtParams:[LParams/CParam;

    const/4 v5, 0x0

    .line 824
    :goto_d
    iget-byte v6, v8, LActions/CAct;->evtNParams:B

    if-ge v5, v6, :cond_1

    .line 826
    iget-object v6, v8, LActions/CAct;->evtParams:[LParams/CParam;

    invoke-static/range {p0 .. p0}, LParams/CParam;->create(LApplication/CRunApp;)LParams/CParam;

    move-result-object v9

    aput-object v9, v6, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_d

    :cond_1
    if-eqz v7, :cond_3

    const/4 v5, 0x1

    if-eq v7, v5, :cond_2

    const/4 v5, 0x0

    goto :goto_e

    .line 837
    :cond_2
    new-instance v5, LActions/ACT_EXTSETFLAGBYEXP;

    invoke-direct {v5}, LActions/ACT_EXTSETFLAGBYEXP;-><init>()V

    :goto_e
    if-eqz v5, :cond_3

    .line 842
    iget v6, v8, LActions/CAct;->evtCode:I

    iput v6, v5, LActions/CAct;->evtCode:I

    .line 843
    iget-short v6, v8, LActions/CAct;->evtOi:S

    iput-short v6, v5, LActions/CAct;->evtOi:S

    .line 844
    iget-short v6, v8, LActions/CAct;->evtOiList:S

    iput-short v6, v5, LActions/CAct;->evtOiList:S

    .line 845
    iget-byte v6, v8, LActions/CAct;->evtFlags:B

    iput-byte v6, v5, LActions/CAct;->evtFlags:B

    .line 846
    iget-byte v6, v8, LActions/CAct;->evtFlags2:B

    iput-byte v6, v5, LActions/CAct;->evtFlags2:B

    .line 847
    iget-byte v6, v8, LActions/CAct;->evtNParams:B

    iput-byte v6, v5, LActions/CAct;->evtNParams:B

    .line 848
    iget-byte v6, v8, LActions/CAct;->evtDefType:B

    iput-byte v6, v5, LActions/CAct;->evtDefType:B

    .line 849
    iget-object v6, v8, LActions/CAct;->evtParams:[LParams/CParam;

    iput-object v6, v5, LActions/CAct;->evtParams:[LParams/CParam;

    move-object v8, v5

    :cond_3
    if-eqz v10, :cond_7

    .line 866
    iget-object v5, v8, LActions/CAct;->evtParams:[LParams/CParam;

    const/4 v6, 0x0

    aget-object v5, v5, v6

    .line 867
    check-cast v5, LParams/PARAM_SHORT;

    iget-short v5, v5, LParams/PARAM_SHORT;->value:S

    .line 868
    iget-object v7, v8, LActions/CAct;->evtParams:[LParams/CParam;

    const/4 v9, 0x1

    aget-object v7, v7, v9

    check-cast v7, LParams/CParamExpression;

    .line 869
    iget-object v7, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v7, v7, v6

    invoke-virtual {v7}, LExpressions/CExp;->getInt()I

    move-result v6

    const v7, 0x1bffff

    if-eq v4, v7, :cond_6

    const v7, 0x1fffff

    if-eq v4, v7, :cond_5

    const v7, 0x23ffff

    if-eq v4, v7, :cond_4

    goto :goto_f

    .line 880
    :cond_4
    move-object v7, v8

    check-cast v7, LActions/ACT_SUBVARGINT;

    iput v5, v7, LActions/ACT_SUBVARGINT;->varNum:I

    .line 881
    iput v6, v7, LActions/ACT_SUBVARGINT;->value:I

    goto :goto_f

    .line 876
    :cond_5
    move-object v7, v8

    check-cast v7, LActions/ACT_ADDVARGINT;

    iput v5, v7, LActions/ACT_ADDVARGINT;->varNum:I

    .line 877
    iput v6, v7, LActions/ACT_ADDVARGINT;->value:I

    goto :goto_f

    .line 872
    :cond_6
    move-object v7, v8

    check-cast v7, LActions/ACT_SETVARGINT;

    iput v5, v7, LActions/ACT_SETVARGINT;->varNum:I

    .line 873
    iput v6, v7, LActions/ACT_SETVARGINT;->value:I

    :cond_7
    :goto_f
    if-eqz v11, :cond_b

    .line 887
    iget-object v5, v8, LActions/CAct;->evtParams:[LParams/CParam;

    const/4 v6, 0x0

    aget-object v5, v5, v6

    .line 888
    check-cast v5, LParams/PARAM_SHORT;

    iget-short v5, v5, LParams/PARAM_SHORT;->value:S

    .line 889
    iget-object v7, v8, LActions/CAct;->evtParams:[LParams/CParam;

    const/4 v9, 0x1

    aget-object v7, v7, v9

    check-cast v7, LParams/CParamExpression;

    .line 890
    iget-object v7, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v7, v7, v6

    invoke-virtual {v7}, LExpressions/CExp;->getDouble()D

    move-result-wide v6

    const v9, 0x1dffff

    if-eq v4, v9, :cond_a

    const v9, 0x21ffff

    if-eq v4, v9, :cond_9

    const v9, 0x25ffff

    if-eq v4, v9, :cond_8

    goto :goto_10

    .line 901
    :cond_8
    move-object v4, v8

    check-cast v4, LActions/ACT_SUBVARGDBL;

    iput v5, v4, LActions/ACT_SUBVARGDBL;->varNum:I

    .line 902
    iput-wide v6, v4, LActions/ACT_SUBVARGDBL;->value:D

    goto :goto_10

    .line 897
    :cond_9
    move-object v4, v8

    check-cast v4, LActions/ACT_ADDVARGDBL;

    iput v5, v4, LActions/ACT_ADDVARGDBL;->varNum:I

    .line 898
    iput-wide v6, v4, LActions/ACT_ADDVARGDBL;->value:D

    goto :goto_10

    .line 893
    :cond_a
    move-object v4, v8

    check-cast v4, LActions/ACT_SETVARGDBL;

    iput v5, v4, LActions/ACT_SETVARGDBL;->varNum:I

    .line 894
    iput-wide v6, v4, LActions/ACT_SETVARGDBL;->value:D

    :cond_b
    :goto_10
    const/high16 v4, 0x140000

    const v5, 0xffff

    if-nez v12, :cond_c

    if-nez v13, :cond_c

    if-eqz v14, :cond_14

    .line 910
    :cond_c
    iget-object v6, v8, LActions/CAct;->evtParams:[LParams/CParam;

    const/4 v7, 0x0

    aget-object v6, v6, v7

    .line 911
    iget-short v7, v6, LParams/CParam;->code:S

    const/16 v9, 0x35

    if-eq v7, v9, :cond_14

    .line 914
    check-cast v6, LParams/PARAM_SHORT;

    iget-short v6, v6, LParams/PARAM_SHORT;->value:S

    .line 917
    iget-object v7, v8, LActions/CAct;->evtParams:[LParams/CParam;

    const/4 v9, 0x1

    aget-object v7, v7, v9

    check-cast v7, LParams/CParamExpression;

    if-ltz v6, :cond_13

    .line 918
    iget-object v10, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    array-length v10, v10

    const/4 v11, 0x2

    if-ne v10, v11, :cond_13

    iget-object v10, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v10, v10, v9

    iget v10, v10, LExpressions/CExp;->code:I

    if-lez v10, :cond_d

    iget-object v10, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v10, v10, v9

    iget v9, v10, LExpressions/CExp;->code:I

    if-lt v9, v4, :cond_13

    .line 921
    :cond_d
    iget-object v9, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    const/4 v10, 0x0

    aget-object v9, v9, v10

    iget v9, v9, LExpressions/CExp;->code:I

    if-ne v9, v5, :cond_10

    if-eqz v12, :cond_e

    .line 925
    new-instance v9, LActions/ACT_EXTSETVARINT;

    invoke-direct {v9}, LActions/ACT_EXTSETVARINT;-><init>()V

    .line 926
    move-object v11, v9

    check-cast v11, LActions/ACT_EXTSETVARINT;

    iput v6, v11, LActions/ACT_EXTSETVARINT;->varNum:I

    .line 927
    iget-object v6, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v6, v6, v10

    invoke-virtual {v6}, LExpressions/CExp;->getInt()I

    move-result v6

    iput v6, v11, LActions/ACT_EXTSETVARINT;->value:I

    goto/16 :goto_11

    :cond_e
    if-eqz v13, :cond_f

    .line 931
    new-instance v9, LActions/ACT_EXTADDVARINT;

    invoke-direct {v9}, LActions/ACT_EXTADDVARINT;-><init>()V

    .line 932
    move-object v11, v9

    check-cast v11, LActions/ACT_EXTADDVARINT;

    iput v6, v11, LActions/ACT_EXTADDVARINT;->varNum:I

    .line 933
    iget-object v6, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v6, v6, v10

    invoke-virtual {v6}, LExpressions/CExp;->getInt()I

    move-result v6

    iput v6, v11, LActions/ACT_EXTADDVARINT;->value:I

    goto :goto_11

    :cond_f
    if-eqz v14, :cond_13

    .line 937
    new-instance v9, LActions/ACT_EXTSUBVARINT;

    invoke-direct {v9}, LActions/ACT_EXTSUBVARINT;-><init>()V

    .line 938
    move-object v11, v9

    check-cast v11, LActions/ACT_EXTSUBVARINT;

    iput v6, v11, LActions/ACT_EXTSUBVARINT;->varNum:I

    .line 939
    iget-object v6, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v6, v6, v10

    invoke-virtual {v6}, LExpressions/CExp;->getInt()I

    move-result v6

    iput v6, v11, LActions/ACT_EXTSUBVARINT;->value:I

    goto :goto_11

    .line 944
    :cond_10
    iget-object v9, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v9, v9, v10

    iget v9, v9, LExpressions/CExp;->code:I

    const v11, 0x17ffff

    if-ne v9, v11, :cond_13

    if-eqz v12, :cond_11

    .line 948
    new-instance v9, LActions/ACT_EXTSETVARDBL;

    invoke-direct {v9}, LActions/ACT_EXTSETVARDBL;-><init>()V

    .line 949
    move-object v11, v9

    check-cast v11, LActions/ACT_EXTSETVARDBL;

    iput v6, v11, LActions/ACT_EXTSETVARDBL;->varNum:I

    .line 950
    iget-object v6, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v6, v6, v10

    invoke-virtual {v6}, LExpressions/CExp;->getDouble()D

    move-result-wide v6

    iput-wide v6, v11, LActions/ACT_EXTSETVARDBL;->value:D

    goto :goto_11

    :cond_11
    if-eqz v13, :cond_12

    .line 954
    new-instance v9, LActions/ACT_EXTADDVARDBL;

    invoke-direct {v9}, LActions/ACT_EXTADDVARDBL;-><init>()V

    .line 955
    move-object v11, v9

    check-cast v11, LActions/ACT_EXTADDVARDBL;

    iput v6, v11, LActions/ACT_EXTADDVARDBL;->varNum:I

    .line 956
    iget-object v6, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v6, v6, v10

    invoke-virtual {v6}, LExpressions/CExp;->getDouble()D

    move-result-wide v6

    iput-wide v6, v11, LActions/ACT_EXTADDVARDBL;->value:D

    goto :goto_11

    :cond_12
    if-eqz v14, :cond_13

    .line 960
    new-instance v9, LActions/ACT_EXTSUBVARDBL;

    invoke-direct {v9}, LActions/ACT_EXTSUBVARDBL;-><init>()V

    .line 961
    move-object v11, v9

    check-cast v11, LActions/ACT_EXTSUBVARDBL;

    iput v6, v11, LActions/ACT_EXTSUBVARDBL;->varNum:I

    .line 962
    iget-object v6, v7, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v6, v6, v10

    invoke-virtual {v6}, LExpressions/CExp;->getDouble()D

    move-result-wide v6

    iput-wide v6, v11, LActions/ACT_EXTSUBVARDBL;->value:D

    goto :goto_11

    :cond_13
    const/4 v9, 0x0

    :goto_11
    if-eqz v9, :cond_14

    .line 968
    iget v6, v8, LActions/CAct;->evtCode:I

    iput v6, v9, LActions/CAct;->evtCode:I

    .line 969
    iget-short v6, v8, LActions/CAct;->evtOi:S

    iput-short v6, v9, LActions/CAct;->evtOi:S

    .line 970
    iget-short v6, v8, LActions/CAct;->evtOiList:S

    iput-short v6, v9, LActions/CAct;->evtOiList:S

    .line 971
    iget-byte v6, v8, LActions/CAct;->evtFlags:B

    iput-byte v6, v9, LActions/CAct;->evtFlags:B

    .line 972
    iget-byte v6, v8, LActions/CAct;->evtFlags2:B

    iput-byte v6, v9, LActions/CAct;->evtFlags2:B

    .line 973
    iget-byte v6, v8, LActions/CAct;->evtNParams:B

    iput-byte v6, v9, LActions/CAct;->evtNParams:B

    .line 974
    iget-byte v6, v8, LActions/CAct;->evtDefType:B

    iput-byte v6, v9, LActions/CAct;->evtDefType:B

    .line 975
    iget-object v6, v8, LActions/CAct;->evtParams:[LParams/CParam;

    iput-object v6, v9, LActions/CAct;->evtParams:[LParams/CParam;

    move-object v8, v9

    :cond_14
    if-nez v15, :cond_15

    if-nez v16, :cond_15

    if-eqz v17, :cond_1b

    .line 988
    :cond_15
    iget-object v6, v8, LActions/CAct;->evtParams:[LParams/CParam;

    const/4 v7, 0x0

    aget-object v6, v6, v7

    check-cast v6, LParams/CParamExpression;

    .line 989
    iget-object v9, v6, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v9, v9, v7

    iget v7, v9, LExpressions/CExp;->code:I

    if-ne v7, v5, :cond_19

    iget-object v5, v6, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    const/4 v7, 0x1

    aget-object v5, v5, v7

    iget v5, v5, LExpressions/CExp;->code:I

    if-lez v5, :cond_16

    iget-object v5, v6, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v5, v5, v7

    iget v5, v5, LExpressions/CExp;->code:I

    if-lt v5, v4, :cond_19

    :cond_16
    if-eqz v15, :cond_17

    .line 993
    new-instance v5, LActions/ACT_EXTSETFLAGINT;

    invoke-direct {v5}, LActions/ACT_EXTSETFLAGINT;-><init>()V

    .line 994
    move-object v4, v5

    check-cast v4, LActions/ACT_EXTSETFLAGINT;

    iget-object v6, v6, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    const/4 v7, 0x0

    aget-object v6, v6, v7

    invoke-virtual {v6}, LExpressions/CExp;->getInt()I

    move-result v6

    const/4 v9, 0x1

    shl-int v6, v9, v6

    iput v6, v4, LActions/ACT_EXTSETFLAGINT;->mask:I

    goto :goto_12

    :cond_17
    const/4 v7, 0x0

    const/4 v9, 0x1

    if-eqz v16, :cond_18

    .line 998
    new-instance v5, LActions/ACT_EXTCLRFLAGINT;

    invoke-direct {v5}, LActions/ACT_EXTCLRFLAGINT;-><init>()V

    .line 999
    move-object v4, v5

    check-cast v4, LActions/ACT_EXTCLRFLAGINT;

    iget-object v6, v6, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v6, v6, v7

    invoke-virtual {v6}, LExpressions/CExp;->getInt()I

    move-result v6

    shl-int v6, v9, v6

    iput v6, v4, LActions/ACT_EXTCLRFLAGINT;->mask:I

    goto :goto_12

    :cond_18
    if-eqz v17, :cond_19

    .line 1003
    new-instance v5, LActions/ACT_EXTCHGFLAGINT;

    invoke-direct {v5}, LActions/ACT_EXTCHGFLAGINT;-><init>()V

    .line 1004
    move-object v4, v5

    check-cast v4, LActions/ACT_EXTCHGFLAGINT;

    iget-object v6, v6, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v6, v6, v7

    invoke-virtual {v6}, LExpressions/CExp;->getInt()I

    move-result v6

    shl-int v6, v9, v6

    iput v6, v4, LActions/ACT_EXTCHGFLAGINT;->mask:I

    goto :goto_12

    :cond_19
    const/4 v5, 0x0

    :goto_12
    if-eqz v5, :cond_1b

    .line 1009
    iget v4, v8, LActions/CAct;->evtCode:I

    iput v4, v5, LActions/CAct;->evtCode:I

    .line 1010
    iget-short v4, v8, LActions/CAct;->evtOi:S

    iput-short v4, v5, LActions/CAct;->evtOi:S

    .line 1011
    iget-short v4, v8, LActions/CAct;->evtOiList:S

    iput-short v4, v5, LActions/CAct;->evtOiList:S

    .line 1012
    iget-byte v4, v8, LActions/CAct;->evtFlags:B

    iput-byte v4, v5, LActions/CAct;->evtFlags:B

    .line 1013
    iget-byte v4, v8, LActions/CAct;->evtFlags2:B

    iput-byte v4, v5, LActions/CAct;->evtFlags2:B

    .line 1014
    iget-byte v4, v8, LActions/CAct;->evtNParams:B

    iput-byte v4, v5, LActions/CAct;->evtNParams:B

    .line 1015
    iget-byte v4, v8, LActions/CAct;->evtDefType:B

    iput-byte v4, v5, LActions/CAct;->evtDefType:B

    .line 1016
    iget-object v4, v8, LActions/CAct;->evtParams:[LParams/CParam;

    iput-object v4, v5, LActions/CAct;->evtParams:[LParams/CParam;

    move-object v8, v5

    goto :goto_13

    .line 1024
    :cond_1a
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Missing action: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1028
    :cond_1b
    :goto_13
    iget-object v0, v0, LApplication/CRunApp;->file:LServices/CFile;

    int-to-long v3, v3

    add-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, LServices/CFile;->seek(J)V

    return-object v8

    nop

    :sswitch_data_0
    .sparse-switch
        0xfff9 -> :sswitch_34
        0xfffb -> :sswitch_25
        0xfffc -> :sswitch_34
        0xfffd -> :sswitch_34
        0xfffe -> :sswitch_34
        0xffff -> :sswitch_24
        0x1fff9 -> :sswitch_34
        0x1fffb -> :sswitch_34
        0x1fffc -> :sswitch_34
        0x1fffd -> :sswitch_34
        0x1fffe -> :sswitch_34
        0x1ffff -> :sswitch_34
        0x2fff9 -> :sswitch_34
        0x2fffb -> :sswitch_34
        0x2fffc -> :sswitch_34
        0x2fffd -> :sswitch_23
        0x2fffe -> :sswitch_34
        0x3fff9 -> :sswitch_34
        0x3fffb -> :sswitch_34
        0x3fffd -> :sswitch_34
        0x3fffe -> :sswitch_34
        0x3ffff -> :sswitch_22
        0x4fff9 -> :sswitch_34
        0x4fffd -> :sswitch_21
        0x4fffe -> :sswitch_34
        0x4ffff -> :sswitch_20
        0x5fff9 -> :sswitch_34
        0x5fffd -> :sswitch_34
        0x5fffe -> :sswitch_34
        0x5ffff -> :sswitch_1f
        0x6fff9 -> :sswitch_34
        0x6fffd -> :sswitch_34
        0x6fffe -> :sswitch_34
        0x6ffff -> :sswitch_1e
        0x7fff9 -> :sswitch_34
        0x7fffd -> :sswitch_34
        0x7fffe -> :sswitch_34
        0x7ffff -> :sswitch_1d
        0x8fff9 -> :sswitch_34
        0x8fffd -> :sswitch_34
        0x8fffe -> :sswitch_34
        0x9fff9 -> :sswitch_34
        0x9fffd -> :sswitch_1c
        0x9fffe -> :sswitch_34
        0xafff9 -> :sswitch_34
        0xafffe -> :sswitch_34
        0xbfffe -> :sswitch_34
        0xcfffd -> :sswitch_34
        0xcfffe -> :sswitch_34
        0xdfffd -> :sswitch_34
        0xdfffe -> :sswitch_34
        0xefffe -> :sswitch_34
        0xeffff -> :sswitch_1b
        0xffffe -> :sswitch_34
        0xfffff -> :sswitch_34
        0x10fffd -> :sswitch_34
        0x10fffe -> :sswitch_34
        0x10ffff -> :sswitch_34
        0x11fffd -> :sswitch_34
        0x11fffe -> :sswitch_34
        0x11ffff -> :sswitch_34
        0x12fffd -> :sswitch_34
        0x12fffe -> :sswitch_34
        0x13fffe -> :sswitch_34
        0x13ffff -> :sswitch_1a
        0x14fffe -> :sswitch_34
        0x14ffff -> :sswitch_34
        0x15fffd -> :sswitch_34
        0x15fffe -> :sswitch_34
        0x15ffff -> :sswitch_34
        0x16fffd -> :sswitch_34
        0x16fffe -> :sswitch_19
        0x17fffd -> :sswitch_18
        0x17fffe -> :sswitch_34
        0x17ffff -> :sswitch_34
        0x18fffd -> :sswitch_34
        0x18fffe -> :sswitch_34
        0x18ffff -> :sswitch_34
        0x19fffd -> :sswitch_34
        0x19fffe -> :sswitch_34
        0x1afffd -> :sswitch_34
        0x1afffe -> :sswitch_34
        0x1bfffd -> :sswitch_34
        0x1bfffe -> :sswitch_34
        0x1bffff -> :sswitch_17
        0x1cfffe -> :sswitch_34
        0x1cffff -> :sswitch_16
        0x1dfffe -> :sswitch_34
        0x1dffff -> :sswitch_15
        0x1efffe -> :sswitch_34
        0x1effff -> :sswitch_14
        0x1ffffd -> :sswitch_13
        0x1ffffe -> :sswitch_34
        0x1fffff -> :sswitch_12
        0x20fffd -> :sswitch_11
        0x20fffe -> :sswitch_34
        0x20ffff -> :sswitch_10
        0x21fffd -> :sswitch_f
        0x21fffe -> :sswitch_34
        0x21ffff -> :sswitch_e
        0x22fffd -> :sswitch_d
        0x22ffff -> :sswitch_c
        0x23ffff -> :sswitch_b
        0x24fffd -> :sswitch_a
        0x24fffe -> :sswitch_34
        0x24ffff -> :sswitch_9
        0x25fffd -> :sswitch_34
        0x25ffff -> :sswitch_8
        0x26ffff -> :sswitch_7
        0x2bffff -> :sswitch_34
        0x2cffff -> :sswitch_6
        0x500002 -> :sswitch_34
        0x500003 -> :sswitch_34
        0x500004 -> :sswitch_34
        0x500007 -> :sswitch_5
        0x500009 -> :sswitch_34
        0x510002 -> :sswitch_34
        0x510003 -> :sswitch_34
        0x510007 -> :sswitch_4
        0x510009 -> :sswitch_34
        0x520002 -> :sswitch_34
        0x520003 -> :sswitch_34
        0x520007 -> :sswitch_3
        0x520009 -> :sswitch_34
        0x530002 -> :sswitch_34
        0x530003 -> :sswitch_2
        0x530007 -> :sswitch_34
        0x530009 -> :sswitch_34
        0x540002 -> :sswitch_34
        0x540003 -> :sswitch_1
        0x540007 -> :sswitch_34
        0x540009 -> :sswitch_34
        0x550002 -> :sswitch_34
        0x550003 -> :sswitch_34
        0x550007 -> :sswitch_34
        0x550009 -> :sswitch_34
        0x560002 -> :sswitch_34
        0x560003 -> :sswitch_34
        0x560007 -> :sswitch_34
        0x560009 -> :sswitch_34
        0x570002 -> :sswitch_34
        0x570003 -> :sswitch_34
        0x570009 -> :sswitch_34
        0x580002 -> :sswitch_34
        0x580003 -> :sswitch_0
        0x580009 -> :sswitch_34
        0x590009 -> :sswitch_34
        0x5a0009 -> :sswitch_34
        0x5b0009 -> :sswitch_34
        0x5c0009 -> :sswitch_34
        0x5d0009 -> :sswitch_34
        0x5e0009 -> :sswitch_34
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x0 -> :sswitch_38
        0x10000 -> :sswitch_37
        0x20000 -> :sswitch_36
        0x30000 -> :sswitch_35
        0x40000 -> :sswitch_34
        0x50000 -> :sswitch_34
        0x60000 -> :sswitch_34
        0x70000 -> :sswitch_34
        0x80000 -> :sswitch_34
        0x90000 -> :sswitch_34
        0xa0000 -> :sswitch_34
        0xb0000 -> :sswitch_34
        0xc0000 -> :sswitch_34
        0xd0000 -> :sswitch_34
        0xe0000 -> :sswitch_34
        0xf0000 -> :sswitch_34
        0x100000 -> :sswitch_34
        0x110000 -> :sswitch_33
        0x120000 -> :sswitch_34
        0x130000 -> :sswitch_34
        0x140000 -> :sswitch_34
        0x150000 -> :sswitch_34
        0x160000 -> :sswitch_34
        0x170000 -> :sswitch_34
        0x180000 -> :sswitch_32
        0x190000 -> :sswitch_34
        0x1a0000 -> :sswitch_31
        0x1b0000 -> :sswitch_30
        0x1c0000 -> :sswitch_34
        0x1d0000 -> :sswitch_34
        0x1e0000 -> :sswitch_34
        0x1f0000 -> :sswitch_2f
        0x200000 -> :sswitch_2e
        0x210000 -> :sswitch_2d
        0x220000 -> :sswitch_34
        0x230000 -> :sswitch_2c
        0x240000 -> :sswitch_2b
        0x250000 -> :sswitch_2a
        0x260000 -> :sswitch_34
        0x270000 -> :sswitch_34
        0x280000 -> :sswitch_34
        0x290000 -> :sswitch_34
        0x2a0000 -> :sswitch_34
        0x2b0000 -> :sswitch_34
        0x2c0000 -> :sswitch_34
        0x2d0000 -> :sswitch_34
        0x2e0000 -> :sswitch_34
        0x2f0000 -> :sswitch_34
        0x300000 -> :sswitch_34
        0x310000 -> :sswitch_34
        0x320000 -> :sswitch_34
        0x330000 -> :sswitch_29
        0x340000 -> :sswitch_34
        0x350000 -> :sswitch_34
        0x360000 -> :sswitch_34
        0x370000 -> :sswitch_34
        0x380000 -> :sswitch_28
        0x390000 -> :sswitch_27
        0x3a0000 -> :sswitch_34
        0x3b0000 -> :sswitch_34
        0x3c0000 -> :sswitch_34
        0x3d0000 -> :sswitch_34
        0x3e0000 -> :sswitch_34
        0x3f0000 -> :sswitch_34
        0x400000 -> :sswitch_34
        0x410000 -> :sswitch_34
        0x420000 -> :sswitch_34
        0x430000 -> :sswitch_34
        0x440000 -> :sswitch_34
        0x450000 -> :sswitch_34
        0x460000 -> :sswitch_34
        0x470000 -> :sswitch_34
        0x480000 -> :sswitch_34
        0x490000 -> :sswitch_34
        0x4a0000 -> :sswitch_34
        0x4b0000 -> :sswitch_34
        0x4c0000 -> :sswitch_26
        0x4d0000 -> :sswitch_34
        0x4e0000 -> :sswitch_34
        0x4f0000 -> :sswitch_34
    .end sparse-switch
.end method


# virtual methods
.method public abstract execute(LRunLoop/CRun;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation
.end method
