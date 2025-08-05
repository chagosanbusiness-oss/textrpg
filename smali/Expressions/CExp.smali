.class public abstract LExpressions/CExp;
.super Ljava/lang/Object;
.source "CExp.java"


# static fields
.field public static final NEXP_EXTGETANGLE:I = 0x2700

.field public static final NEXP_EXTGETANGULARVELOCITY:I = 0x2b00

.field public static final NEXP_EXTGETDENSITY:I = 0x2500

.field public static final NEXP_EXTGETFRICTION:I = 0x2300

.field public static final NEXP_EXTGETMASS:I = 0x2a00

.field public static final NEXP_EXTGETRESTITUTION:I = 0x2400

.field public static final NEXP_EXTGETVELOCITY:I = 0x2600


# instance fields
.field public code:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(LApplication/CRunApp;LServices/CFile;)LExpressions/CExp;
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "app",
            "file"
        }
    .end annotation

    .line 48
    invoke-virtual {p1}, LServices/CFile;->getFilePointer()I

    move-result p0

    int-to-long v0, p0

    .line 50
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result p0

    const/4 v2, -0x1

    const/high16 v3, -0x10000

    const/4 v4, 0x0

    if-eq p0, v2, :cond_1

    if-eqz p0, :cond_0

    sparse-switch p0, :sswitch_data_0

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    packed-switch p0, :pswitch_data_2

    packed-switch p0, :pswitch_data_3

    packed-switch p0, :pswitch_data_4

    packed-switch p0, :pswitch_data_5

    packed-switch p0, :pswitch_data_6

    packed-switch p0, :pswitch_data_7

    and-int v2, p0, v3

    sparse-switch v2, :sswitch_data_1

    .line 616
    new-instance v4, LExpressions/CExpExtension;

    invoke-direct {v4}, LExpressions/CExpExtension;-><init>()V

    goto/16 :goto_0

    .line 595
    :sswitch_0
    new-instance v4, LExpressions/EXP_EXTWIDTH;

    invoke-direct {v4}, LExpressions/EXP_EXTWIDTH;-><init>()V

    goto/16 :goto_0

    .line 568
    :sswitch_1
    new-instance v4, LExpressions/EXP_EXTVARSTRINGBYINDEX;

    invoke-direct {v4}, LExpressions/EXP_EXTVARSTRINGBYINDEX;-><init>()V

    goto/16 :goto_0

    .line 565
    :sswitch_2
    new-instance v4, LExpressions/EXP_EXTVARBYINDEX;

    invoke-direct {v4}, LExpressions/EXP_EXTVARBYINDEX;-><init>()V

    goto/16 :goto_0

    .line 538
    :sswitch_3
    new-instance v4, LExpressions/EXP_EXTGETFONTSIZE;

    invoke-direct {v4}, LExpressions/EXP_EXTGETFONTSIZE;-><init>()V

    goto/16 :goto_0

    .line 535
    :sswitch_4
    new-instance v4, LExpressions/EXP_EXTGETFONTNAME;

    invoke-direct {v4}, LExpressions/EXP_EXTGETFONTNAME;-><init>()V

    goto/16 :goto_0

    .line 532
    :sswitch_5
    new-instance v4, LExpressions/EXP_EXTVARSTRING;

    invoke-direct {v4}, LExpressions/EXP_EXTVARSTRING;-><init>()V

    goto/16 :goto_0

    .line 523
    :sswitch_6
    new-instance v4, LExpressions/EXP_EXTVAR;

    invoke-direct {v4}, LExpressions/EXP_EXTVAR;-><init>()V

    goto/16 :goto_0

    .line 502
    :sswitch_7
    new-instance v4, LExpressions/EXP_EXTYTOP;

    invoke-direct {v4}, LExpressions/EXP_EXTYTOP;-><init>()V

    goto/16 :goto_0

    .line 63
    :pswitch_0
    new-instance v4, LExpressions/EXP_MULT;

    invoke-direct {v4}, LExpressions/EXP_MULT;-><init>()V

    goto/16 :goto_0

    .line 99
    :pswitch_1
    new-instance v4, LExpressions/EXP_VAL;

    invoke-direct {v4}, LExpressions/EXP_VAL;-><init>()V

    goto/16 :goto_0

    .line 349
    :pswitch_2
    new-instance v4, LExpressions/EXP_PLAYYBOTTOM;

    invoke-direct {v4}, LExpressions/EXP_PLAYYBOTTOM;-><init>()V

    goto/16 :goto_0

    .line 96
    :pswitch_3
    new-instance v4, LExpressions/EXP_STR;

    invoke-direct {v4}, LExpressions/EXP_STR;-><init>()V

    goto/16 :goto_0

    .line 346
    :pswitch_4
    new-instance v4, LExpressions/EXP_PLAYYTOP;

    invoke-direct {v4}, LExpressions/EXP_PLAYYTOP;-><init>()V

    goto/16 :goto_0

    .line 60
    :pswitch_5
    new-instance v4, LExpressions/EXP_MINUS;

    invoke-direct {v4}, LExpressions/EXP_MINUS;-><init>()V

    goto/16 :goto_0

    .line 93
    :pswitch_6
    new-instance v4, LExpressions/EXP_STRING;

    invoke-direct {v4}, LExpressions/EXP_STRING;-><init>()V

    goto/16 :goto_0

    .line 57
    :pswitch_7
    new-instance v4, LExpressions/EXP_PLUS;

    invoke-direct {v4}, LExpressions/EXP_PLUS;-><init>()V

    goto/16 :goto_0

    .line 430
    :sswitch_8
    new-instance v4, LExpressions/EXP_STRGETNUMBER;

    invoke-direct {v4}, LExpressions/EXP_STRGETNUMBER;-><init>()V

    goto/16 :goto_0

    .line 427
    :sswitch_9
    new-instance v4, LExpressions/EXP_STRGETCURRENT;

    invoke-direct {v4}, LExpressions/EXP_STRGETCURRENT;-><init>()V

    goto/16 :goto_0

    .line 451
    :sswitch_a
    new-instance v4, LExpressions/EXP_CVALUE;

    invoke-direct {v4}, LExpressions/EXP_CVALUE;-><init>()V

    goto/16 :goto_0

    .line 424
    :sswitch_b
    new-instance v4, LExpressions/EXP_STRNUMBER;

    invoke-direct {v4}, LExpressions/EXP_STRNUMBER;-><init>()V

    goto/16 :goto_0

    .line 268
    :sswitch_c
    new-instance v4, LExpressions/EXP_EMPTY;

    invoke-direct {v4}, LExpressions/EXP_EMPTY;-><init>()V

    goto/16 :goto_0

    .line 265
    :sswitch_d
    new-instance v4, LExpressions/EXP_ZERO;

    invoke-direct {v4}, LExpressions/EXP_ZERO;-><init>()V

    goto :goto_0

    .line 235
    :sswitch_e
    new-instance v4, LExpressions/EXP_STRINGGLONAMED;

    invoke-direct {v4}, LExpressions/EXP_STRINGGLONAMED;-><init>()V

    goto :goto_0

    .line 226
    :sswitch_f
    new-instance v4, LExpressions/EXP_NEWLINE;

    invoke-direct {v4}, LExpressions/EXP_NEWLINE;-><init>()V

    goto :goto_0

    .line 222
    :sswitch_10
    new-instance v2, LExpressions/EXP_LOOPINDEXOPT;

    invoke-direct {v2}, LExpressions/EXP_LOOPINDEXOPT;-><init>()V

    .line 223
    move-object v5, v2

    check-cast v5, LExpressions/EXP_LOOPINDEXOPT;

    iput-object v4, v5, LExpressions/EXP_LOOPINDEXOPT;->pLoop:LActions/CLoop;

    move-object v4, v2

    goto :goto_0

    .line 168
    :sswitch_11
    new-instance v4, LExpressions/EXP_INT;

    invoke-direct {v4}, LExpressions/EXP_INT;-><init>()V

    goto :goto_0

    .line 156
    :sswitch_12
    new-instance v4, LExpressions/EXP_VARGLONAMED;

    invoke-direct {v4}, LExpressions/EXP_VARGLONAMED;-><init>()V

    goto :goto_0

    .line 153
    :sswitch_13
    new-instance v4, LExpressions/EXP_DOUBLE;

    invoke-direct {v4}, LExpressions/EXP_DOUBLE;-><init>()V

    goto :goto_0

    .line 147
    :sswitch_14
    new-instance v4, LExpressions/EXP_MID;

    invoke-direct {v4}, LExpressions/EXP_MID;-><init>()V

    goto :goto_0

    .line 141
    :sswitch_15
    new-instance v4, LExpressions/EXP_LEFT;

    invoke-direct {v4}, LExpressions/EXP_LEFT;-><init>()V

    goto :goto_0

    .line 66
    :sswitch_16
    new-instance v4, LExpressions/EXP_DIV;

    invoke-direct {v4}, LExpressions/EXP_DIV;-><init>()V

    goto :goto_0

    .line 84
    :sswitch_17
    new-instance v4, LExpressions/EXP_LONG;

    invoke-direct {v4}, LExpressions/EXP_LONG;-><init>()V

    goto :goto_0

    .line 289
    :sswitch_18
    new-instance v4, LExpressions/EXP_PARENTH2;

    invoke-direct {v4}, LExpressions/EXP_PARENTH2;-><init>()V

    goto :goto_0

    .line 292
    :sswitch_19
    new-instance v4, LExpressions/EXP_VIRGULE;

    invoke-direct {v4}, LExpressions/EXP_VIRGULE;-><init>()V

    goto :goto_0

    .line 54
    :cond_0
    new-instance v4, LExpressions/EXP_END;

    invoke-direct {v4}, LExpressions/EXP_END;-><init>()V

    goto :goto_0

    .line 286
    :cond_1
    new-instance v4, LExpressions/EXP_PARENTH1;

    invoke-direct {v4}, LExpressions/EXP_PARENTH1;-><init>()V

    :goto_0
    :pswitch_8
    :sswitch_1a
    if-eqz v4, :cond_6

    .line 622
    iput p0, v4, LExpressions/CExp;->code:I

    if-eqz p0, :cond_7

    .line 626
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v2

    const/4 v5, 0x4

    sparse-switch p0, :sswitch_data_2

    int-to-short v5, p0

    const/4 v6, 0x2

    if-ge v5, v6, :cond_2

    const/4 v6, -0x7

    if-ne v5, v6, :cond_5

    goto :goto_1

    .line 645
    :sswitch_1b
    invoke-virtual {p1, v5}, LServices/CFile;->skipBytes(I)I

    .line 646
    move-object p0, v4

    check-cast p0, LExpressions/EXP_STRINGGLONAMED;

    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v3

    iput-short v3, p0, LExpressions/EXP_STRINGGLONAMED;->number:S

    goto :goto_2

    .line 641
    :sswitch_1c
    invoke-virtual {p1, v5}, LServices/CFile;->skipBytes(I)I

    .line 642
    move-object p0, v4

    check-cast p0, LExpressions/EXP_VARGLONAMED;

    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v3

    iput-short v3, p0, LExpressions/EXP_VARGLONAMED;->number:S

    goto :goto_2

    .line 638
    :sswitch_1d
    move-object p0, v4

    check-cast p0, LExpressions/EXP_DOUBLE;

    invoke-virtual {p1}, LServices/CFile;->readADouble()D

    move-result-wide v5

    iput-wide v5, p0, LExpressions/EXP_DOUBLE;->value:D

    goto :goto_2

    .line 632
    :sswitch_1e
    move-object p0, v4

    check-cast p0, LExpressions/EXP_STRING;

    invoke-virtual {p1}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, LExpressions/EXP_STRING;->string:Ljava/lang/String;

    goto :goto_2

    .line 635
    :sswitch_1f
    move-object p0, v4

    check-cast p0, LExpressions/EXP_LONG;

    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v3

    iput v3, p0, LExpressions/EXP_LONG;->value:I

    goto :goto_2

    .line 652
    :cond_2
    :goto_1
    move-object v5, v4

    check-cast v5, LExpressions/CExpOi;

    .line 653
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v6

    iput-short v6, v5, LExpressions/CExpOi;->oi:S

    .line 654
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v6

    iput-short v6, v5, LExpressions/CExpOi;->oiList:S

    and-int/2addr p0, v3

    const/high16 v3, 0x100000

    if-eq p0, v3, :cond_4

    const/high16 v3, 0x130000

    if-eq p0, v3, :cond_3

    goto :goto_2

    .line 661
    :cond_3
    move-object p0, v4

    check-cast p0, LExpressions/EXP_EXTVARSTRING;

    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v3

    iput-short v3, p0, LExpressions/EXP_EXTVARSTRING;->number:S

    goto :goto_2

    .line 658
    :cond_4
    move-object p0, v4

    check-cast p0, LExpressions/EXP_EXTVAR;

    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v3

    iput-short v3, p0, LExpressions/EXP_EXTVAR;->number:S

    :cond_5
    :goto_2
    int-to-long v2, v2

    add-long/2addr v0, v2

    .line 668
    invoke-virtual {p1, v0, v1}, LServices/CFile;->seek(J)V

    goto :goto_3

    .line 672
    :cond_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Missing expression! c="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_7
    :goto_3
    return-object v4

    nop

    :sswitch_data_0
    .sparse-switch
        -0x20001 -> :sswitch_19
        -0x10001 -> :sswitch_18
        0xfff9 -> :sswitch_1a
        0xfffa -> :sswitch_1a
        0xfffb -> :sswitch_1a
        0xfffc -> :sswitch_1a
        0xfffd -> :sswitch_1a
        0xfffe -> :sswitch_1a
        0xffff -> :sswitch_17
        0x3fff9 -> :sswitch_1a
        0x4fff9 -> :sswitch_1a
        0x7fffd -> :sswitch_1a
        0x7fffe -> :sswitch_1a
        0x7ffff -> :sswitch_1a
        0x80000 -> :sswitch_16
        0x8fffd -> :sswitch_1a
        0x8fffe -> :sswitch_1a
        0x8ffff -> :sswitch_1a
        0x9fffd -> :sswitch_1a
        0x9fffe -> :sswitch_1a
        0x9ffff -> :sswitch_1a
        0xa0000 -> :sswitch_1a
        0xafffd -> :sswitch_1a
        0xafffe -> :sswitch_1a
        0xaffff -> :sswitch_1a
        0xbfffd -> :sswitch_1a
        0xbfffe -> :sswitch_1a
        0xbffff -> :sswitch_1a
        0xc0000 -> :sswitch_1a
        0xcfffd -> :sswitch_1a
        0xcfffe -> :sswitch_1a
        0xcffff -> :sswitch_1a
        0xdfffd -> :sswitch_1a
        0xdffff -> :sswitch_1a
        0xe0000 -> :sswitch_1a
        0xeffff -> :sswitch_1a
        0xfffff -> :sswitch_1a
        0x100000 -> :sswitch_1a
        0x10ffff -> :sswitch_1a
        0x11fffd -> :sswitch_1a
        0x11ffff -> :sswitch_1a
        0x120000 -> :sswitch_1a
        0x12ffff -> :sswitch_1a
        0x13ffff -> :sswitch_15
        0x14ffff -> :sswitch_1a
        0x15ffff -> :sswitch_14
        0x16ffff -> :sswitch_1a
        0x17ffff -> :sswitch_13
        0x18ffff -> :sswitch_12
        0x1cffff -> :sswitch_11
        0x1dffff -> :sswitch_1a
        0x1effff -> :sswitch_1a
        0x1fffff -> :sswitch_1a
        0x20ffff -> :sswitch_1a
        0x21ffff -> :sswitch_1a
        0x22ffff -> :sswitch_1a
        0x23ffff -> :sswitch_1a
        0x24ffff -> :sswitch_1a
        0x25ffff -> :sswitch_1a
        0x26ffff -> :sswitch_1a
        0x27ffff -> :sswitch_1a
        0x28ffff -> :sswitch_1a
        0x29ffff -> :sswitch_1a
        0x2affff -> :sswitch_1a
        0x2bffff -> :sswitch_1a
        0x2cffff -> :sswitch_1a
        0x2dffff -> :sswitch_1a
        0x2effff -> :sswitch_10
        0x2fffff -> :sswitch_f
        0x30ffff -> :sswitch_1a
        0x31ffff -> :sswitch_1a
        0x32ffff -> :sswitch_e
        0x33ffff -> :sswitch_1a
        0x34ffff -> :sswitch_1a
        0x35ffff -> :sswitch_1a
        0x36ffff -> :sswitch_1a
        0x37ffff -> :sswitch_1a
        0x38ffff -> :sswitch_1a
        0x39ffff -> :sswitch_1a
        0x3affff -> :sswitch_1a
        0x3bffff -> :sswitch_1a
        0x3cffff -> :sswitch_d
        0x3dffff -> :sswitch_c
        0x3effff -> :sswitch_1a
        0x3fffff -> :sswitch_1a
        0x40ffff -> :sswitch_1a
        0x41ffff -> :sswitch_1a
        0x43ffff -> :sswitch_1a
        0x500002 -> :sswitch_1a
        0x500003 -> :sswitch_b
        0x500007 -> :sswitch_a
        0x500009 -> :sswitch_1a
        0x510002 -> :sswitch_1a
        0x510003 -> :sswitch_9
        0x510007 -> :sswitch_1a
        0x510009 -> :sswitch_1a
        0x520002 -> :sswitch_1a
        0x520003 -> :sswitch_8
        0x520007 -> :sswitch_1a
        0x520009 -> :sswitch_1a
        0x530002 -> :sswitch_1a
        0x530003 -> :sswitch_1a
        0x530007 -> :sswitch_1a
        0x540003 -> :sswitch_1a
        0x540007 -> :sswitch_1a
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x1fff9
        :pswitch_8
        :pswitch_8
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1fffc
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_7
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x2fff9
        :pswitch_8
        :pswitch_8
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x2fffc
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x3fffc
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_6
        :pswitch_5
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x4fffc
        :pswitch_8
        :pswitch_4
        :pswitch_8
        :pswitch_3
    .end packed-switch

    :pswitch_data_6
    .packed-switch 0x5fffc
        :pswitch_8
        :pswitch_2
        :pswitch_8
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_7
    .packed-switch 0x6fffd
        :pswitch_8
        :pswitch_8
        :pswitch_8
    .end packed-switch

    :sswitch_data_1
    .sparse-switch
        0x10000 -> :sswitch_1a
        0x20000 -> :sswitch_1a
        0x30000 -> :sswitch_1a
        0x40000 -> :sswitch_1a
        0x50000 -> :sswitch_1a
        0x60000 -> :sswitch_1a
        0x70000 -> :sswitch_1a
        0x80000 -> :sswitch_1a
        0x90000 -> :sswitch_7
        0xa0000 -> :sswitch_1a
        0xb0000 -> :sswitch_1a
        0xc0000 -> :sswitch_1a
        0xd0000 -> :sswitch_1a
        0xe0000 -> :sswitch_1a
        0xf0000 -> :sswitch_1a
        0x100000 -> :sswitch_6
        0x110000 -> :sswitch_1a
        0x120000 -> :sswitch_1a
        0x130000 -> :sswitch_5
        0x140000 -> :sswitch_4
        0x150000 -> :sswitch_3
        0x160000 -> :sswitch_1a
        0x170000 -> :sswitch_1a
        0x180000 -> :sswitch_1a
        0x190000 -> :sswitch_1a
        0x1a0000 -> :sswitch_1a
        0x1b0000 -> :sswitch_1a
        0x1c0000 -> :sswitch_1a
        0x1d0000 -> :sswitch_1a
        0x1e0000 -> :sswitch_2
        0x1f0000 -> :sswitch_1
        0x200000 -> :sswitch_1a
        0x210000 -> :sswitch_1a
        0x220000 -> :sswitch_1a
        0x230000 -> :sswitch_1a
        0x240000 -> :sswitch_1a
        0x250000 -> :sswitch_1a
        0x260000 -> :sswitch_1a
        0x270000 -> :sswitch_1a
        0x280000 -> :sswitch_0
        0x290000 -> :sswitch_1a
        0x2a0000 -> :sswitch_1a
        0x2b0000 -> :sswitch_1a
        0x2c0000 -> :sswitch_1a
        0x2d0000 -> :sswitch_1a
        0x2e0000 -> :sswitch_1a
    .end sparse-switch

    :sswitch_data_2
    .sparse-switch
        0xffff -> :sswitch_1f
        0x3ffff -> :sswitch_1e
        0x17ffff -> :sswitch_1d
        0x18ffff -> :sswitch_1c
        0x32ffff -> :sswitch_1b
    .end sparse-switch
.end method


# virtual methods
.method public abstract evaluate(LRunLoop/CRun;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation
.end method

.method public getDouble()D
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getInt()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isNumericalConstant()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
