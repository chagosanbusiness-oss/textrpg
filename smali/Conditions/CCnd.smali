.class public abstract LConditions/CCnd;
.super LEvents/CEvent;
.source "CCnd.java"


# static fields
.field public static final NUM_ONEVENT:I = 0x6

.field public static oiOneObjectList:[S


# instance fields
.field public evtIdentifier:S


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x2

    new-array v0, v0, [S

    .line 45
    sput-object v0, LConditions/CCnd;->oiOneObjectList:[S

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, LEvents/CEvent;-><init>()V

    return-void
.end method

.method public static create(LApplication/CRunApp;)LConditions/CCnd;
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    .line 56
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->getFilePointer()I

    move-result v0

    int-to-long v0, v0

    .line 58
    iget-object v2, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v2}, LServices/CFile;->readAShort()S

    move-result v2

    .line 60
    iget-object v3, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3}, LServices/CFile;->readAInt()I

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    sparse-switch v3, :sswitch_data_0

    packed-switch v3, :pswitch_data_0

    packed-switch v3, :pswitch_data_1

    packed-switch v3, :pswitch_data_2

    packed-switch v3, :pswitch_data_3

    packed-switch v3, :pswitch_data_4

    packed-switch v3, :pswitch_data_5

    packed-switch v3, :pswitch_data_6

    packed-switch v3, :pswitch_data_7

    packed-switch v3, :pswitch_data_8

    const/high16 v6, -0x10000

    and-int/2addr v6, v3

    sparse-switch v6, :sswitch_data_1

    .line 559
    new-instance v6, LConditions/CCndExtension;

    invoke-direct {v6}, LConditions/CCndExtension;-><init>()V

    goto/16 :goto_1

    .line 547
    :sswitch_0
    new-instance v6, LConditions/CND_EXTISCOLLIDING;

    invoke-direct {v6}, LConditions/CND_EXTISCOLLIDING;-><init>()V

    goto/16 :goto_1

    .line 478
    :sswitch_1
    new-instance v6, LConditions/CND_EXTCMPVAR;

    invoke-direct {v6}, LConditions/CND_EXTCMPVAR;-><init>()V

    goto/16 :goto_1

    .line 472
    :sswitch_2
    new-instance v6, LConditions/CND_EXTSHOWN;

    invoke-direct {v6}, LConditions/CND_EXTSHOWN;-><init>()V

    goto/16 :goto_1

    .line 436
    :sswitch_3
    new-instance v6, LConditions/CND_EXTONLOOP;

    invoke-direct {v6}, LConditions/CND_EXTONLOOP;-><init>()V

    goto/16 :goto_1

    .line 433
    :sswitch_4
    new-instance v6, LConditions/CND_EXTCMPVARINT;

    invoke-direct {v6}, LConditions/CND_EXTCMPVARINT;-><init>()V

    goto/16 :goto_1

    .line 430
    :sswitch_5
    new-instance v6, LConditions/CND_EXTCMPVARDBL;

    invoke-direct {v6}, LConditions/CND_EXTCMPVARDBL;-><init>()V

    goto/16 :goto_1

    .line 181
    :pswitch_0
    new-instance v6, LConditions/CND_ALWAYS;

    invoke-direct {v6}, LConditions/CND_ALWAYS;-><init>()V

    goto/16 :goto_1

    .line 235
    :pswitch_1
    new-instance v6, LConditions/CND_START;

    invoke-direct {v6}, LConditions/CND_START;-><init>()V

    goto/16 :goto_1

    .line 175
    :pswitch_2
    new-instance v6, LConditions/CND_COMPARE;

    invoke-direct {v6}, LConditions/CND_COMPARE;-><init>()V

    goto/16 :goto_1

    .line 280
    :pswitch_3
    new-instance v6, LConditions/CND_MONOBJECT;

    invoke-direct {v6}, LConditions/CND_MONOBJECT;-><init>()V

    goto/16 :goto_1

    .line 163
    :pswitch_4
    new-instance v6, LConditions/CND_NOTALWAYS;

    invoke-direct {v6}, LConditions/CND_NOTALWAYS;-><init>()V

    goto/16 :goto_1

    .line 271
    :pswitch_5
    new-instance v6, LConditions/CND_MCLICKONOBJECT;

    invoke-direct {v6}, LConditions/CND_MCLICKONOBJECT;-><init>()V

    goto/16 :goto_1

    .line 160
    :pswitch_6
    new-instance v6, LConditions/CND_COMPAREG;

    invoke-direct {v6}, LConditions/CND_COMPAREG;-><init>()V

    goto/16 :goto_1

    .line 268
    :pswitch_7
    new-instance v6, LConditions/CND_MKEYDEPRESSED;

    invoke-direct {v6}, LConditions/CND_MKEYDEPRESSED;-><init>()V

    goto/16 :goto_1

    .line 166
    :sswitch_6
    new-instance v6, LConditions/CND_ONCE;

    invoke-direct {v6}, LConditions/CND_ONCE;-><init>()V

    goto/16 :goto_1

    .line 154
    :sswitch_7
    new-instance v6, LConditions/CND_GROUP;

    invoke-direct {v6}, LConditions/CND_GROUP;-><init>()V

    goto/16 :goto_1

    .line 151
    :sswitch_8
    new-instance v6, LConditions/CND_ENDGROUP;

    invoke-direct {v6}, LConditions/CND_ENDGROUP;-><init>()V

    goto :goto_1

    .line 142
    :sswitch_9
    new-instance v6, LConditions/CND_ONLOOP;

    invoke-direct {v6}, LConditions/CND_ONLOOP;-><init>()V

    goto :goto_1

    .line 139
    :sswitch_a
    new-instance v6, LConditions/CND_COMPAREGSTRING;

    invoke-direct {v6}, LConditions/CND_COMPAREGSTRING;-><init>()V

    goto :goto_1

    .line 117
    :sswitch_b
    new-instance v6, LConditions/CND_COMPAREGINT_EQ;

    invoke-direct {v6}, LConditions/CND_COMPAREGINT_EQ;-><init>()V

    goto :goto_0

    .line 113
    :sswitch_c
    new-instance v6, LConditions/CND_COMPAREGINT_NE;

    invoke-direct {v6}, LConditions/CND_COMPAREGINT_NE;-><init>()V

    goto :goto_0

    .line 109
    :sswitch_d
    new-instance v6, LConditions/CND_COMPAREGINT_LE;

    invoke-direct {v6}, LConditions/CND_COMPAREGINT_LE;-><init>()V

    goto :goto_0

    .line 105
    :sswitch_e
    new-instance v6, LConditions/CND_COMPAREGINT_LT;

    invoke-direct {v6}, LConditions/CND_COMPAREGINT_LT;-><init>()V

    goto :goto_0

    .line 101
    :sswitch_f
    new-instance v6, LConditions/CND_COMPAREGINT_GE;

    invoke-direct {v6}, LConditions/CND_COMPAREGINT_GE;-><init>()V

    goto :goto_0

    .line 97
    :sswitch_10
    new-instance v6, LConditions/CND_COMPAREGINT_GT;

    invoke-direct {v6}, LConditions/CND_COMPAREGINT_GT;-><init>()V

    goto :goto_0

    .line 93
    :sswitch_11
    new-instance v6, LConditions/CND_COMPAREGDBL_EQ;

    invoke-direct {v6}, LConditions/CND_COMPAREGDBL_EQ;-><init>()V

    goto :goto_0

    .line 89
    :sswitch_12
    new-instance v6, LConditions/CND_COMPAREGDBL_NE;

    invoke-direct {v6}, LConditions/CND_COMPAREGDBL_NE;-><init>()V

    goto :goto_0

    .line 85
    :sswitch_13
    new-instance v6, LConditions/CND_COMPAREGDBL_LE;

    invoke-direct {v6}, LConditions/CND_COMPAREGDBL_LE;-><init>()V

    goto :goto_0

    .line 81
    :sswitch_14
    new-instance v6, LConditions/CND_COMPAREGDBL_LT;

    invoke-direct {v6}, LConditions/CND_COMPAREGDBL_LT;-><init>()V

    goto :goto_0

    .line 77
    :sswitch_15
    new-instance v6, LConditions/CND_COMPAREGDBL_GE;

    invoke-direct {v6}, LConditions/CND_COMPAREGDBL_GE;-><init>()V

    goto :goto_0

    .line 73
    :sswitch_16
    new-instance v6, LConditions/CND_COMPAREGDBL_GT;

    invoke-direct {v6}, LConditions/CND_COMPAREGDBL_GT;-><init>()V

    :goto_0
    const/4 v7, 0x1

    goto :goto_2

    .line 385
    :sswitch_17
    new-instance v6, LConditions/CND_CCOUNTER;

    invoke-direct {v6}, LConditions/CND_CCOUNTER;-><init>()V

    goto :goto_1

    :pswitch_8
    :sswitch_18
    const/4 v6, 0x0

    :goto_1
    const/4 v7, 0x0

    :goto_2
    if-eqz v6, :cond_3

    .line 565
    iput v3, v6, LConditions/CCnd;->evtCode:I

    .line 566
    iget-object v8, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v8}, LServices/CFile;->readAShort()S

    move-result v8

    iput-short v8, v6, LConditions/CCnd;->evtOi:S

    .line 567
    iget-object v8, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v8}, LServices/CFile;->readAShort()S

    move-result v8

    iput-short v8, v6, LConditions/CCnd;->evtOiList:S

    .line 568
    iget-object v8, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v8}, LServices/CFile;->readByte()B

    move-result v8

    iput-byte v8, v6, LConditions/CCnd;->evtFlags:B

    .line 569
    iget-object v8, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v8}, LServices/CFile;->readByte()B

    move-result v8

    iput-byte v8, v6, LConditions/CCnd;->evtFlags2:B

    .line 570
    iget-object v8, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v8}, LServices/CFile;->readByte()B

    move-result v8

    iput-byte v8, v6, LConditions/CCnd;->evtNParams:B

    .line 571
    iget-object v8, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v8}, LServices/CFile;->readByte()B

    move-result v8

    iput-byte v8, v6, LConditions/CCnd;->evtDefType:B

    .line 572
    iget-object v8, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v8}, LServices/CFile;->readAShort()S

    move-result v8

    iput-short v8, v6, LConditions/CCnd;->evtIdentifier:S

    .line 575
    iget-byte v8, v6, LConditions/CCnd;->evtNParams:B

    if-lez v8, :cond_0

    .line 577
    iget-byte v8, v6, LConditions/CCnd;->evtNParams:B

    new-array v8, v8, [LParams/CParam;

    iput-object v8, v6, LConditions/CCnd;->evtParams:[LParams/CParam;

    const/4 v8, 0x0

    .line 579
    :goto_3
    iget-byte v9, v6, LConditions/CCnd;->evtNParams:B

    if-ge v8, v9, :cond_0

    .line 581
    iget-object v9, v6, LConditions/CCnd;->evtParams:[LParams/CParam;

    invoke-static {p0}, LParams/CParam;->create(LApplication/CRunApp;)LParams/CParam;

    move-result-object v10

    aput-object v10, v9, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 586
    :cond_0
    instance-of v8, v6, LConditions/CND_ONLOOP;

    const v9, 0x3ffff

    const/4 v10, 0x2

    if-eqz v8, :cond_1

    .line 588
    iget-object v8, v6, LConditions/CCnd;->evtParams:[LParams/CParam;

    aget-object v8, v8, v5

    check-cast v8, LParams/CParamExpression;

    .line 589
    iget-object v11, v8, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    array-length v11, v11

    if-ne v11, v10, :cond_1

    iget-object v11, v8, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v11, v11, v5

    iget v11, v11, LExpressions/CExp;->code:I

    if-ne v11, v9, :cond_1

    iget-object v11, v8, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v11, v11, v4

    iget v11, v11, LExpressions/CExp;->code:I

    if-nez v11, :cond_1

    .line 591
    move-object v11, v6

    check-cast v11, LConditions/CND_ONLOOP;

    iput-boolean v4, v11, LConditions/CND_ONLOOP;->bDeterminedName:Z

    .line 592
    iget-object v8, v8, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v8, v8, v5

    check-cast v8, LExpressions/EXP_STRING;

    iget-object v8, v8, LExpressions/EXP_STRING;->string:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v11, LConditions/CND_ONLOOP;->name:Ljava/lang/String;

    .line 598
    :cond_1
    instance-of v8, v6, LConditions/CND_EXTONLOOP;

    if-eqz v8, :cond_2

    .line 600
    iget-object v8, v6, LConditions/CCnd;->evtParams:[LParams/CParam;

    aget-object v8, v8, v5

    check-cast v8, LParams/CParamExpression;

    .line 601
    iget-object v11, v8, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    array-length v11, v11

    if-ne v11, v10, :cond_2

    iget-object v10, v8, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v10, v10, v5

    iget v10, v10, LExpressions/CExp;->code:I

    if-ne v10, v9, :cond_2

    iget-object v9, v8, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v9, v9, v4

    iget v9, v9, LExpressions/CExp;->code:I

    if-nez v9, :cond_2

    .line 603
    move-object v9, v6

    check-cast v9, LConditions/CND_EXTONLOOP;

    iput-boolean v4, v9, LConditions/CND_EXTONLOOP;->bDeterminedName:Z

    .line 604
    iget-object v8, v8, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v8, v8, v5

    check-cast v8, LExpressions/EXP_STRING;

    iget-object v8, v8, LExpressions/EXP_STRING;->string:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v9, LConditions/CND_EXTONLOOP;->name:Ljava/lang/String;

    :cond_2
    if-eqz v7, :cond_4

    .line 614
    iget-object v7, v6, LConditions/CCnd;->evtParams:[LParams/CParam;

    aget-object v7, v7, v5

    .line 615
    check-cast v7, LParams/PARAM_SHORT;

    iget-short v7, v7, LParams/PARAM_SHORT;->value:S

    .line 616
    iget-object v8, v6, LConditions/CCnd;->evtParams:[LParams/CParam;

    aget-object v4, v8, v4

    check-cast v4, LParams/CParamExpression;

    sparse-switch v3, :sswitch_data_2

    goto/16 :goto_4

    .line 663
    :sswitch_19
    move-object v3, v6

    check-cast v3, LConditions/CND_COMPAREGINT_EQ;

    iput v7, v3, LConditions/CND_COMPAREGINT_EQ;->varNum:I

    .line 664
    iget-object v4, v4, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v4, v4, v5

    invoke-virtual {v4}, LExpressions/CExp;->getInt()I

    move-result v4

    iput v4, v3, LConditions/CND_COMPAREGINT_EQ;->value:I

    goto/16 :goto_4

    .line 659
    :sswitch_1a
    move-object v3, v6

    check-cast v3, LConditions/CND_COMPAREGINT_NE;

    iput v7, v3, LConditions/CND_COMPAREGINT_NE;->varNum:I

    .line 660
    iget-object v4, v4, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v4, v4, v5

    invoke-virtual {v4}, LExpressions/CExp;->getInt()I

    move-result v4

    iput v4, v3, LConditions/CND_COMPAREGINT_NE;->value:I

    goto/16 :goto_4

    .line 655
    :sswitch_1b
    move-object v3, v6

    check-cast v3, LConditions/CND_COMPAREGINT_LE;

    iput v7, v3, LConditions/CND_COMPAREGINT_LE;->varNum:I

    .line 656
    iget-object v4, v4, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v4, v4, v5

    invoke-virtual {v4}, LExpressions/CExp;->getInt()I

    move-result v4

    iput v4, v3, LConditions/CND_COMPAREGINT_LE;->value:I

    goto/16 :goto_4

    .line 651
    :sswitch_1c
    move-object v3, v6

    check-cast v3, LConditions/CND_COMPAREGINT_LT;

    iput v7, v3, LConditions/CND_COMPAREGINT_LT;->varNum:I

    .line 652
    iget-object v4, v4, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v4, v4, v5

    invoke-virtual {v4}, LExpressions/CExp;->getInt()I

    move-result v4

    iput v4, v3, LConditions/CND_COMPAREGINT_LT;->value:I

    goto/16 :goto_4

    .line 647
    :sswitch_1d
    move-object v3, v6

    check-cast v3, LConditions/CND_COMPAREGINT_GE;

    iput v7, v3, LConditions/CND_COMPAREGINT_GE;->varNum:I

    .line 648
    iget-object v4, v4, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v4, v4, v5

    invoke-virtual {v4}, LExpressions/CExp;->getInt()I

    move-result v4

    iput v4, v3, LConditions/CND_COMPAREGINT_GE;->value:I

    goto/16 :goto_4

    .line 643
    :sswitch_1e
    move-object v3, v6

    check-cast v3, LConditions/CND_COMPAREGINT_GT;

    iput v7, v3, LConditions/CND_COMPAREGINT_GT;->varNum:I

    .line 644
    iget-object v4, v4, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v4, v4, v5

    invoke-virtual {v4}, LExpressions/CExp;->getInt()I

    move-result v4

    iput v4, v3, LConditions/CND_COMPAREGINT_GT;->value:I

    goto/16 :goto_4

    .line 639
    :sswitch_1f
    move-object v3, v6

    check-cast v3, LConditions/CND_COMPAREGDBL_EQ;

    iput v7, v3, LConditions/CND_COMPAREGDBL_EQ;->varNum:I

    .line 640
    iget-object v4, v4, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v4, v4, v5

    invoke-virtual {v4}, LExpressions/CExp;->getDouble()D

    move-result-wide v4

    iput-wide v4, v3, LConditions/CND_COMPAREGDBL_EQ;->value:D

    goto :goto_4

    .line 635
    :sswitch_20
    move-object v3, v6

    check-cast v3, LConditions/CND_COMPAREGDBL_NE;

    iput v7, v3, LConditions/CND_COMPAREGDBL_NE;->varNum:I

    .line 636
    iget-object v4, v4, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v4, v4, v5

    invoke-virtual {v4}, LExpressions/CExp;->getDouble()D

    move-result-wide v4

    iput-wide v4, v3, LConditions/CND_COMPAREGDBL_NE;->value:D

    goto :goto_4

    .line 631
    :sswitch_21
    move-object v3, v6

    check-cast v3, LConditions/CND_COMPAREGDBL_LE;

    iput v7, v3, LConditions/CND_COMPAREGDBL_LE;->varNum:I

    .line 632
    iget-object v4, v4, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v4, v4, v5

    invoke-virtual {v4}, LExpressions/CExp;->getDouble()D

    move-result-wide v4

    iput-wide v4, v3, LConditions/CND_COMPAREGDBL_LE;->value:D

    goto :goto_4

    .line 627
    :sswitch_22
    move-object v3, v6

    check-cast v3, LConditions/CND_COMPAREGDBL_LT;

    iput v7, v3, LConditions/CND_COMPAREGDBL_LT;->varNum:I

    .line 628
    iget-object v4, v4, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v4, v4, v5

    invoke-virtual {v4}, LExpressions/CExp;->getDouble()D

    move-result-wide v4

    iput-wide v4, v3, LConditions/CND_COMPAREGDBL_LT;->value:D

    goto :goto_4

    .line 623
    :sswitch_23
    move-object v3, v6

    check-cast v3, LConditions/CND_COMPAREGDBL_GE;

    iput v7, v3, LConditions/CND_COMPAREGDBL_GE;->varNum:I

    .line 624
    iget-object v4, v4, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v4, v4, v5

    invoke-virtual {v4}, LExpressions/CExp;->getDouble()D

    move-result-wide v4

    iput-wide v4, v3, LConditions/CND_COMPAREGDBL_GE;->value:D

    goto :goto_4

    .line 619
    :sswitch_24
    move-object v3, v6

    check-cast v3, LConditions/CND_COMPAREGDBL_GT;

    iput v7, v3, LConditions/CND_COMPAREGDBL_GT;->varNum:I

    .line 620
    iget-object v4, v4, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v4, v4, v5

    invoke-virtual {v4}, LExpressions/CExp;->getDouble()D

    move-result-wide v4

    iput-wide v4, v3, LConditions/CND_COMPAREGDBL_GT;->value:D

    goto :goto_4

    .line 671
    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Missing condition: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 675
    :cond_4
    :goto_4
    iget-object p0, p0, LApplication/CRunApp;->file:LServices/CFile;

    int-to-long v2, v2

    add-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, LServices/CFile;->seek(J)V

    return-object v6

    :sswitch_data_0
    .sparse-switch
        -0x53fffe -> :sswitch_18
        -0x53fff7 -> :sswitch_18
        -0x52fffe -> :sswitch_18
        -0x52fffc -> :sswitch_18
        -0x52fff7 -> :sswitch_18
        -0x51fffe -> :sswitch_18
        -0x51fffc -> :sswitch_18
        -0x51fff7 -> :sswitch_18
        -0x50fffe -> :sswitch_18
        -0x50fffc -> :sswitch_18
        -0x50fff9 -> :sswitch_17
        -0x50fff7 -> :sswitch_18
        -0x2a0001 -> :sswitch_18
        -0x290001 -> :sswitch_18
        -0x270001 -> :sswitch_18
        -0x260001 -> :sswitch_16
        -0x250001 -> :sswitch_15
        -0x240001 -> :sswitch_14
        -0x230001 -> :sswitch_13
        -0x220001 -> :sswitch_12
        -0x210001 -> :sswitch_11
        -0x200001 -> :sswitch_10
        -0x1f0001 -> :sswitch_f
        -0x1e0001 -> :sswitch_e
        -0x1d0001 -> :sswitch_d
        -0x1c0001 -> :sswitch_c
        -0x1b0001 -> :sswitch_b
        -0x190001 -> :sswitch_18
        -0x180001 -> :sswitch_18
        -0x170001 -> :sswitch_18
        -0x160005 -> :sswitch_18
        -0x160001 -> :sswitch_18
        -0x150005 -> :sswitch_18
        -0x150001 -> :sswitch_18
        -0x140005 -> :sswitch_18
        -0x140001 -> :sswitch_18
        -0x130005 -> :sswitch_18
        -0x130001 -> :sswitch_a
        -0x120005 -> :sswitch_18
        -0x110005 -> :sswitch_18
        -0x100005 -> :sswitch_18
        -0xf0005 -> :sswitch_18
        -0xf0001 -> :sswitch_9
        -0xe0005 -> :sswitch_18
        -0xd0005 -> :sswitch_18
        -0xc0005 -> :sswitch_18
        -0xc0001 -> :sswitch_18
        -0xb0005 -> :sswitch_18
        -0xb0001 -> :sswitch_18
        -0xa0005 -> :sswitch_18
        -0xa0001 -> :sswitch_8
        -0x90006 -> :sswitch_18
        -0x90003 -> :sswitch_18
        -0x90001 -> :sswitch_7
        -0x80006 -> :sswitch_18
        -0x50007 -> :sswitch_18
        -0x50006 -> :sswitch_18
        -0x50005 -> :sswitch_18
        -0x50004 -> :sswitch_18
        -0x50003 -> :sswitch_18
        -0x50002 -> :sswitch_18
        -0x50001 -> :sswitch_6
    .end sparse-switch

    :pswitch_data_0
    .packed-switch -0x80003
        :pswitch_8
        :pswitch_8
        :pswitch_8
    .end packed-switch

    :pswitch_data_1
    .packed-switch -0x70006
        :pswitch_7
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_6
    .end packed-switch

    :pswitch_data_2
    .packed-switch -0x60006
        :pswitch_5
        :pswitch_8
        :pswitch_8
    .end packed-switch

    :pswitch_data_3
    .packed-switch -0x60002
        :pswitch_8
        :pswitch_4
    .end packed-switch

    :pswitch_data_4
    .packed-switch -0x40007
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
    .end packed-switch

    :pswitch_data_5
    .packed-switch -0x30007
        :pswitch_8
        :pswitch_3
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
    .end packed-switch

    :pswitch_data_6
    .packed-switch -0x20007
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_2
    .end packed-switch

    :pswitch_data_7
    .packed-switch -0x10007
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
    .end packed-switch

    :pswitch_data_8
    .packed-switch -0x7
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_1
        :pswitch_8
        :pswitch_0
    .end packed-switch

    :sswitch_data_1
    .sparse-switch
        -0x310000 -> :sswitch_18
        -0x300000 -> :sswitch_18
        -0x2f0000 -> :sswitch_18
        -0x2e0000 -> :sswitch_18
        -0x2d0000 -> :sswitch_18
        -0x2c0000 -> :sswitch_18
        -0x2b0000 -> :sswitch_5
        -0x2a0000 -> :sswitch_4
        -0x290000 -> :sswitch_3
        -0x280000 -> :sswitch_18
        -0x270000 -> :sswitch_18
        -0x260000 -> :sswitch_18
        -0x250000 -> :sswitch_18
        -0x240000 -> :sswitch_18
        -0x230000 -> :sswitch_18
        -0x220000 -> :sswitch_18
        -0x210000 -> :sswitch_18
        -0x200000 -> :sswitch_18
        -0x1f0000 -> :sswitch_18
        -0x1e0000 -> :sswitch_18
        -0x1d0000 -> :sswitch_2
        -0x1c0000 -> :sswitch_18
        -0x1b0000 -> :sswitch_1
        -0x1a0000 -> :sswitch_18
        -0x190000 -> :sswitch_18
        -0x180000 -> :sswitch_18
        -0x170000 -> :sswitch_18
        -0x160000 -> :sswitch_18
        -0x150000 -> :sswitch_18
        -0x140000 -> :sswitch_18
        -0x130000 -> :sswitch_18
        -0x120000 -> :sswitch_18
        -0x110000 -> :sswitch_18
        -0x100000 -> :sswitch_18
        -0xf0000 -> :sswitch_18
        -0xe0000 -> :sswitch_18
        -0xd0000 -> :sswitch_18
        -0xc0000 -> :sswitch_18
        -0xb0000 -> :sswitch_18
        -0xa0000 -> :sswitch_18
        -0x90000 -> :sswitch_18
        -0x80000 -> :sswitch_18
        -0x70000 -> :sswitch_18
        -0x60000 -> :sswitch_18
        -0x50000 -> :sswitch_18
        -0x40000 -> :sswitch_0
        -0x30000 -> :sswitch_18
        -0x20000 -> :sswitch_18
        -0x10000 -> :sswitch_18
    .end sparse-switch

    :sswitch_data_2
    .sparse-switch
        -0x260001 -> :sswitch_24
        -0x250001 -> :sswitch_23
        -0x240001 -> :sswitch_22
        -0x230001 -> :sswitch_21
        -0x220001 -> :sswitch_20
        -0x210001 -> :sswitch_1f
        -0x200001 -> :sswitch_1e
        -0x1f0001 -> :sswitch_1d
        -0x1e0001 -> :sswitch_1c
        -0x1d0001 -> :sswitch_1b
        -0x1c0001 -> :sswitch_1a
        -0x1b0001 -> :sswitch_19
    .end sparse-switch
.end method


# virtual methods
.method public checkMark(LRunLoop/CRun;I)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "mark"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    .line 984
    :cond_0
    iget v1, p1, LRunLoop/CRun;->rhLoopCount:I

    const/4 v2, 0x1

    if-ne p2, v1, :cond_1

    return v2

    .line 988
    :cond_1
    iget p1, p1, LRunLoop/CRun;->rhLoopCount:I

    sub-int/2addr p1, v2

    if-ne p2, p1, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public compareCondition(LRunLoop/CRun;II)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "param",
            "v"
        }
    .end annotation

    .line 972
    iget-object v0, p0, LConditions/CCnd;->evtParams:[LParams/CParam;

    aget-object v0, v0, p2

    check-cast v0, LParams/CParamExpression;

    invoke-virtual {p1, v0}, LRunLoop/CRun;->get_EventExpressionAny_WithoutNewValue(LParams/CParamExpression;)LExpressions/CValue;

    move-result-object p1

    .line 973
    iget-object v0, p0, LConditions/CCnd;->evtParams:[LParams/CParam;

    aget-object p2, v0, p2

    check-cast p2, LParams/CParamExpression;

    iget-short p2, p2, LParams/CParamExpression;->comparaison:S

    .line 974
    invoke-static {p3, p1, p2}, LRunLoop/CRun;->compareIntTo(ILExpressions/CValue;S)Z

    move-result p1

    return p1
.end method

.method public compute_GlobalNoRepeat(LRunLoop/CRun;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 701
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v0, v0, LEvents/CEventProgram;->rhEventGroup:LEvents/CEventGroup;

    .line 702
    iget v1, v0, LEvents/CEventGroup;->evgInhibit:I

    .line 703
    iget v2, p1, LRunLoop/CRun;->rhLoopCount:I

    iput v2, v0, LEvents/CEventGroup;->evgInhibit:I

    .line 704
    iget p1, p1, LRunLoop/CRun;->rhLoopCount:I

    const/4 v0, 0x0

    if-ne p1, v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 p1, p1, -0x1

    if-ne p1, v1, :cond_1

    return v0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method compute_NoRepeat(LObjects/CObject;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pHo"
        }
    .end annotation

    .line 769
    iget-short v0, p0, LConditions/CCnd;->evtIdentifier:S

    invoke-virtual {p0, v0, p1}, LConditions/CCnd;->compute_NoRepeatCol(ILObjects/CObject;)Z

    move-result p1

    return p1
.end method

.method compute_NoRepeatCol(ILObjects/CObject;)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "identifier",
            "pHo"
        }
    .end annotation

    .line 727
    iget-object v0, p2, LObjects/CObject;->hoBaseNoRepeat:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 730
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 731
    iput-object v0, p2, LObjects/CObject;->hoBaseNoRepeat:Ljava/util/ArrayList;

    goto :goto_1

    .line 736
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    .line 739
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    .line 740
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, p1, :cond_1

    return v1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 746
    :cond_2
    :goto_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 747
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 750
    iget-object p2, p2, LObjects/CObject;->hoPrevNoRepeat:Ljava/util/ArrayList;

    const/4 v0, 0x1

    if-nez p2, :cond_3

    return v0

    .line 755
    :cond_3
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v2, :cond_5

    .line 758
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    .line 759
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, p1, :cond_4

    return v1

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_5
    return v0
.end method

.method public abstract eva1(LRunLoop/CRun;LObjects/CObject;)Z
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "hoPtr"
        }
    .end annotation
.end method

.method public abstract eva2(LRunLoop/CRun;)Z
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation
.end method

.method public evaChooseValue(LRunLoop/CRun;LConditions/IChooseValue1;)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "pRoutine"
        }
    .end annotation

    .line 821
    iget-object v0, p0, LConditions/CCnd;->evtParams:[LParams/CParam;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, LParams/CParamExpression;

    .line 822
    iget-object v2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, LEvents/CEventProgram;->evt_FirstObjectFromType(S)LObjects/CObject;

    move-result-object v2

    .line 825
    iget-object v3, v0, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    array-length v3, v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1

    iget-object v3, v0, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v3, v3, v1

    invoke-virtual {v3}, LExpressions/CExp;->isNumericalConstant()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 827
    iget-object v0, v0, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v0, v0, v1

    invoke-virtual {v0}, LExpressions/CExp;->getInt()I

    move-result v0

    const/4 v3, 0x0

    :goto_0
    if-eqz v2, :cond_3

    add-int/lit8 v3, v3, 0x1

    .line 831
    invoke-interface {p2, v2, v0}, LConditions/IChooseValue1;->evaluate(LObjects/CObject;I)Z

    move-result v2

    if-nez v2, :cond_0

    add-int/lit8 v3, v3, -0x1

    .line 834
    iget-object v2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v2}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    .line 836
    :cond_0
    iget-object v2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v2}, LEvents/CEventProgram;->evt_NextObjectFromType()LObjects/CObject;

    move-result-object v2

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_1
    if-eqz v2, :cond_3

    add-int/lit8 v3, v3, 0x1

    .line 844
    invoke-virtual {p1, v0}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v4

    .line 845
    invoke-interface {p2, v2, v4}, LConditions/IChooseValue1;->evaluate(LObjects/CObject;I)Z

    move-result v2

    if-nez v2, :cond_2

    add-int/lit8 v3, v3, -0x1

    .line 848
    iget-object v2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v2}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    .line 850
    :cond_2
    iget-object v2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v2}, LEvents/CEventProgram;->evt_NextObjectFromType()LObjects/CObject;

    move-result-object v2

    goto :goto_1

    :cond_3
    if-eqz v3, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    return v1
.end method

.method public evaChooseValueOld(LRunLoop/CRun;LConditions/IChooseValue1;)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "pRoutine"
        }
    .end annotation

    .line 778
    iget-object v0, p0, LConditions/CCnd;->evtParams:[LParams/CParam;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, LParams/CParamExpression;

    .line 779
    iget-object v2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, LEvents/CEventProgram;->evt_FirstObjectFromType(S)LObjects/CObject;

    move-result-object v2

    .line 782
    iget-object v4, v0, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    array-length v4, v4

    if-ne v4, v3, :cond_1

    iget-object v3, v0, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v3, v3, v1

    invoke-virtual {v3}, LExpressions/CExp;->isNumericalConstant()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 784
    iget-object v0, v0, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v0, v0, v1

    invoke-virtual {v0}, LExpressions/CExp;->getInt()I

    move-result v0

    const/4 v3, 0x0

    :goto_0
    if-eqz v2, :cond_3

    add-int/lit8 v3, v3, 0x1

    .line 788
    invoke-interface {p2, v2, v0}, LConditions/IChooseValue1;->evaluate(LObjects/CObject;I)Z

    move-result v2

    if-nez v2, :cond_0

    add-int/lit8 v3, v3, -0x1

    .line 791
    iget-object v2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v2}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    .line 793
    :cond_0
    iget-object v2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v2}, LEvents/CEventProgram;->evt_NextObjectFromType()LObjects/CObject;

    move-result-object v2

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_1
    if-eqz v2, :cond_3

    add-int/lit8 v3, v3, 0x1

    .line 801
    invoke-virtual {p1, v0}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v4

    .line 802
    invoke-interface {p2, v2, v4}, LConditions/IChooseValue1;->evaluate(LObjects/CObject;I)Z

    move-result v2

    if-nez v2, :cond_2

    add-int/lit8 v3, v3, -0x1

    .line 805
    iget-object v2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v2}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    .line 807
    :cond_2
    iget-object v2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v2}, LEvents/CEventProgram;->evt_NextObjectFromType()LObjects/CObject;

    move-result-object v2

    goto :goto_1

    :cond_3
    if-eqz v3, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    return v1
.end method

.method public evaExpObject(LRunLoop/CRun;LConditions/IEvaExpObject;)Z
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "pRoutine"
        }
    .end annotation

    .line 864
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v1, p0, LConditions/CCnd;->evtOiList:S

    invoke-virtual {v0, v1}, LEvents/CEventProgram;->evt_FirstObject(S)LObjects/CObject;

    move-result-object v0

    .line 865
    iget-object v1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget v1, v1, LEvents/CEventProgram;->evtNSelectedObjects:I

    .line 866
    iget-object v2, p0, LConditions/CCnd;->evtParams:[LParams/CParam;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    check-cast v2, LParams/CParamExpression;

    .line 869
    iget-object v4, v2, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    array-length v4, v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_1

    iget-object v4, v2, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v4, v4, v3

    invoke-virtual {v4}, LExpressions/CExp;->isNumericalConstant()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 871
    iget-object v4, v2, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v4, v4, v3

    invoke-virtual {v4}, LExpressions/CExp;->getInt()I

    move-result v4

    :goto_0
    if-eqz v0, :cond_3

    .line 874
    iget-short v5, v2, LParams/CParamExpression;->comparaison:S

    invoke-interface {p2, v0, v4, v5}, LConditions/IEvaExpObject;->evaExpRoutine(LObjects/CObject;IS)Z

    move-result v0

    if-nez v0, :cond_0

    add-int/lit8 v1, v1, -0x1

    .line 877
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    .line 879
    :cond_0
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_NextObject()LObjects/CObject;

    move-result-object v0

    goto :goto_0

    :cond_1
    :goto_1
    if-eqz v0, :cond_3

    .line 887
    invoke-virtual {p1, v2}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v4

    .line 888
    iget-short v5, v2, LParams/CParamExpression;->comparaison:S

    invoke-interface {p2, v0, v4, v5}, LConditions/IEvaExpObject;->evaExpRoutine(LObjects/CObject;IS)Z

    move-result v0

    if-nez v0, :cond_2

    add-int/lit8 v1, v1, -0x1

    .line 891
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    .line 893
    :cond_2
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_NextObject()LObjects/CObject;

    move-result-object v0

    goto :goto_1

    :cond_3
    if-eqz v1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    return v3
.end method

.method public evaExpObjectDouble(LRunLoop/CRun;LConditions/IEvaExpObjectDouble;)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "pRoutine"
        }
    .end annotation

    .line 907
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v1, p0, LConditions/CCnd;->evtOiList:S

    invoke-virtual {v0, v1}, LEvents/CEventProgram;->evt_FirstObject(S)LObjects/CObject;

    move-result-object v0

    .line 908
    iget-object v1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget v1, v1, LEvents/CEventProgram;->evtNSelectedObjects:I

    .line 909
    iget-object v2, p0, LConditions/CCnd;->evtParams:[LParams/CParam;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    check-cast v2, LParams/CParamExpression;

    .line 912
    iget-object v4, v2, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    array-length v4, v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_1

    iget-object v4, v2, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v4, v4, v3

    invoke-virtual {v4}, LExpressions/CExp;->isNumericalConstant()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 914
    iget-object v4, v2, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v4, v4, v3

    invoke-virtual {v4}, LExpressions/CExp;->getDouble()D

    move-result-wide v4

    :goto_0
    if-eqz v0, :cond_3

    .line 917
    iget-short v6, v2, LParams/CParamExpression;->comparaison:S

    invoke-interface {p2, v0, v4, v5, v6}, LConditions/IEvaExpObjectDouble;->evaExpRoutineDouble(LObjects/CObject;DS)Z

    move-result v0

    if-nez v0, :cond_0

    add-int/lit8 v1, v1, -0x1

    .line 920
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    .line 922
    :cond_0
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_NextObject()LObjects/CObject;

    move-result-object v0

    goto :goto_0

    :cond_1
    :goto_1
    if-eqz v0, :cond_3

    .line 930
    invoke-virtual {p1, v2}, LRunLoop/CRun;->get_EventExpressionDouble(LParams/CParamExpression;)D

    move-result-wide v4

    .line 931
    iget-short v6, v2, LParams/CParamExpression;->comparaison:S

    invoke-interface {p2, v0, v4, v5, v6}, LConditions/IEvaExpObjectDouble;->evaExpRoutineDouble(LObjects/CObject;DS)Z

    move-result v0

    if-nez v0, :cond_2

    add-int/lit8 v1, v1, -0x1

    .line 934
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    .line 936
    :cond_2
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_NextObject()LObjects/CObject;

    move-result-object v0

    goto :goto_1

    :cond_3
    if-eqz v1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    return v3
.end method

.method public evaObject(LRunLoop/CRun;LConditions/IEvaObject;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "pRoutine"
        }
    .end annotation

    .line 950
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v1, p0, LConditions/CCnd;->evtOiList:S

    invoke-virtual {v0, v1}, LEvents/CEventProgram;->evt_FirstObject(S)LObjects/CObject;

    move-result-object v0

    .line 951
    iget-object v1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget v1, v1, LEvents/CEventProgram;->evtNSelectedObjects:I

    :goto_0
    if-eqz v0, :cond_1

    .line 954
    invoke-interface {p2, v0}, LConditions/IEvaObject;->evaObjectRoutine(LObjects/CObject;)Z

    move-result v0

    if-nez v0, :cond_0

    add-int/lit8 v1, v1, -0x1

    .line 957
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    .line 959
    :cond_0
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_NextObject()LObjects/CObject;

    move-result-object v0

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method public isColliding(LRunLoop/CRun;)Z
    .locals 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v10, p1

    .line 999
    iget-object v1, v10, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-boolean v1, v1, LEvents/CEventProgram;->rh4ConditionsFalse:Z

    const/4 v11, 0x0

    if-eqz v1, :cond_0

    .line 1001
    iget-object v1, v10, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v2, v0, LConditions/CCnd;->evtOiList:S

    invoke-virtual {v1, v2}, LEvents/CEventProgram;->evt_FirstObject(S)LObjects/CObject;

    .line 1002
    iget-object v1, v10, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v2, v0, LConditions/CCnd;->evtParams:[LParams/CParam;

    aget-object v2, v2, v11

    check-cast v2, LParams/PARAM_OBJECT;

    iget-short v2, v2, LParams/PARAM_OBJECT;->oiList:S

    invoke-virtual {v1, v2}, LEvents/CEventProgram;->evt_FirstObject(S)LObjects/CObject;

    return v11

    .line 1008
    :cond_0
    iget-byte v1, v0, LConditions/CCnd;->evtFlags2:B

    const/4 v12, 0x1

    and-int/2addr v1, v12

    if-eqz v1, :cond_1

    const/4 v13, 0x1

    goto :goto_0

    :cond_1
    const/4 v13, 0x0

    .line 1014
    :goto_0
    iget-object v1, v10, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v2, v0, LConditions/CCnd;->evtOiList:S

    invoke-virtual {v1, v2}, LEvents/CEventProgram;->evt_FirstObject(S)LObjects/CObject;

    move-result-object v1

    if-nez v1, :cond_2

    .line 1017
    invoke-virtual/range {p0 .. p0}, LConditions/CCnd;->negaFALSE()Z

    move-result v1

    return v1

    .line 1019
    :cond_2
    iget-object v2, v10, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget v2, v2, LEvents/CEventProgram;->evtNSelectedObjects:I

    .line 1022
    iget-object v3, v0, LConditions/CCnd;->evtParams:[LParams/CParam;

    aget-object v3, v3, v11

    check-cast v3, LParams/PARAM_OBJECT;

    iget-short v3, v3, LParams/PARAM_OBJECT;->oi:S

    if-gez v3, :cond_3

    .line 1027
    iget-object v3, v10, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v3, v3, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    iget-object v4, v0, LConditions/CCnd;->evtParams:[LParams/CParam;

    aget-object v4, v4, v11

    check-cast v4, LParams/PARAM_OBJECT;

    iget-short v4, v4, LParams/PARAM_OBJECT;->oiList:S

    and-int/lit16 v4, v4, 0x7fff

    aget-object v3, v3, v4

    .line 1028
    iget-object v3, v3, LEvents/CQualToOiList;->qoiList:[S

    move-object v14, v3

    goto :goto_1

    .line 1033
    :cond_3
    sget-object v4, LConditions/CCnd;->oiOneObjectList:[S

    .line 1034
    aput-short v3, v4, v11

    .line 1035
    iget-object v3, v0, LConditions/CCnd;->evtParams:[LParams/CParam;

    aget-object v3, v3, v11

    check-cast v3, LParams/PARAM_OBJECT;

    iget-short v3, v3, LParams/PARAM_OBJECT;->oiList:S

    aput-short v3, v4, v12

    move-object v14, v4

    :goto_1
    const/4 v3, 0x0

    move v15, v2

    move-object v9, v3

    move-object v2, v1

    .line 1047
    :goto_2
    iget v1, v2, LObjects/CObject;->hoX:I

    .line 1048
    iget v3, v2, LObjects/CObject;->hoY:I

    .line 1049
    iget-byte v4, v0, LConditions/CCnd;->evtNParams:B

    const/4 v5, 0x3

    if-lt v4, v5, :cond_4

    .line 1050
    iget-object v1, v0, LConditions/CCnd;->evtParams:[LParams/CParam;

    aget-object v1, v1, v12

    check-cast v1, LParams/CParamExpression;

    invoke-virtual {v10, v1}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v1

    .line 1051
    iget-object v3, v0, LConditions/CCnd;->evtParams:[LParams/CParam;

    const/4 v4, 0x2

    aget-object v3, v3, v4

    check-cast v3, LParams/CParamExpression;

    invoke-virtual {v10, v3}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v3

    :cond_4
    move v7, v1

    move v8, v3

    .line 1054
    iget-object v1, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v3, v1, LObjects/CRCom;->rcImage:S

    iget-object v1, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v4, v1, LObjects/CRCom;->rcAngle:F

    iget-object v1, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v5, v1, LObjects/CRCom;->rcScaleX:F

    iget-object v1, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v6, v1, LObjects/CRCom;->rcScaleY:F

    move-object/from16 v1, p1

    move-object v11, v9

    move-object v9, v14

    invoke-virtual/range {v1 .. v9}, LRunLoop/CRun;->objectAllCol_IXY(LObjects/CObject;SFFFII[S)Ljava/util/ArrayList;

    move-result-object v9

    if-nez v9, :cond_6

    if-nez v13, :cond_5

    add-int/lit8 v15, v15, -0x1

    .line 1060
    iget-object v1, v10, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v1}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    :cond_5
    move-object v9, v11

    goto :goto_4

    :cond_6
    if-nez v11, :cond_7

    goto :goto_3

    .line 1069
    :cond_7
    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    move-object v9, v11

    :goto_3
    if-ne v13, v12, :cond_8

    add-int/lit8 v15, v15, -0x1

    .line 1075
    iget-object v1, v10, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v1}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    .line 1078
    :cond_8
    :goto_4
    iget-object v1, v10, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v1}, LEvents/CEventProgram;->evt_NextObject()LObjects/CObject;

    move-result-object v2

    if-nez v2, :cond_15

    if-nez v15, :cond_9

    const/4 v1, 0x0

    return v1

    :cond_9
    const/4 v1, 0x0

    .line 1088
    iget-object v2, v10, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v3, v0, LConditions/CCnd;->evtParams:[LParams/CParam;

    aget-object v3, v3, v1

    check-cast v3, LParams/PARAM_OBJECT;

    iget-short v3, v3, LParams/PARAM_OBJECT;->oiList:S

    invoke-virtual {v2, v3}, LEvents/CEventProgram;->evt_FirstObject(S)LObjects/CObject;

    move-result-object v2

    if-nez v2, :cond_a

    return v1

    .line 1093
    :cond_a
    iget-object v1, v10, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget v1, v1, LEvents/CEventProgram;->evtNSelectedObjects:I

    if-eqz v9, :cond_b

    .line 1096
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v3

    goto :goto_5

    :cond_b
    const/4 v3, 0x0

    :goto_5
    if-nez v13, :cond_11

    :cond_c
    const/4 v4, 0x0

    :goto_6
    if-ge v4, v3, :cond_e

    .line 1103
    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LObjects/CObject;

    if-ne v2, v5, :cond_d

    goto :goto_7

    :cond_d
    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    :cond_e
    :goto_7
    if-ne v4, v3, :cond_f

    add-int/lit8 v1, v1, -0x1

    .line 1112
    iget-object v2, v10, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v2}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    .line 1114
    :cond_f
    iget-object v2, v10, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v2}, LEvents/CEventProgram;->evt_NextObject()LObjects/CObject;

    move-result-object v2

    if-nez v2, :cond_c

    if-eqz v1, :cond_10

    return v12

    :cond_10
    const/4 v1, 0x0

    return v1

    :cond_11
    const/4 v4, 0x0

    :goto_8
    if-ge v4, v3, :cond_13

    .line 1128
    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LObjects/CObject;

    if-ne v2, v5, :cond_12

    add-int/lit8 v1, v1, -0x1

    .line 1132
    iget-object v2, v10, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v2}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    goto :goto_9

    :cond_12
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    .line 1136
    :cond_13
    :goto_9
    iget-object v2, v10, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v2}, LEvents/CEventProgram;->evt_NextObject()LObjects/CObject;

    move-result-object v2

    if-nez v2, :cond_11

    if-eqz v1, :cond_14

    return v12

    :cond_14
    const/4 v4, 0x0

    return v4

    :cond_15
    const/4 v11, 0x0

    goto/16 :goto_2
.end method

.method public negaFALSE()Z
    .locals 2

    .line 691
    iget-byte v0, p0, LConditions/CCnd;->evtFlags2:B

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public negaTRUE()Z
    .locals 2

    .line 682
    iget-byte v0, p0, LConditions/CCnd;->evtFlags2:B

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    return v1
.end method
