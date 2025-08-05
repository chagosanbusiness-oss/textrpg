.class public LExpressions/EXP_EXTGETFONTSIZE;
.super LExpressions/CExpOi;
.source "EXP_EXTGETFONTSIZE.java"


# static fields
.field static final MAX_HEIGHTS:I = 0x28


# instance fields
.field heightNormalToLF:[I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, LExpressions/CExpOi;-><init>()V

    const/16 v0, 0x28

    new-array v0, v0, [I

    .line 32
    fill-array-data v0, :array_0

    iput-object v0, p0, LExpressions/EXP_EXTGETFONTSIZE;->heightNormalToLF:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x5
        0x7
        0x8
        0x9
        0xb
        0xc
        0xd
        0xf
        0x10
        0x11
        0x13
        0x14
        0x15
        0x17
        0x18
        0x19
        0x1b
        0x1c
        0x1d
        0x1f
        0x20
        0x21
        0x23
        0x24
        0x25
        0x27
        0x28
        0x29
        0x2b
        0x2c
        0x2d
        0x2f
        0x30
        0x31
        0x33
        0x34
    .end array-data
.end method


# virtual methods
.method public evaluate(LRunLoop/CRun;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 77
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v1, p0, LExpressions/EXP_EXTGETFONTSIZE;->oiList:S

    invoke-virtual {v0, v1}, LEvents/CEventProgram;->get_ExpressionObjects(S)LObjects/CObject;

    move-result-object v0

    if-nez v0, :cond_0

    .line 80
    iget-object v0, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v0, p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    return-void

    .line 83
    :cond_0
    invoke-static {v0}, LRunLoop/CRun;->getObjectFont(LObjects/CObject;)LServices/CFontInfo;

    move-result-object v0

    .line 84
    iget-object v1, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v1, p1

    iget v0, v0, LServices/CFontInfo;->lfHeight:I

    invoke-virtual {p0, v0}, LExpressions/EXP_EXTGETFONTSIZE;->heightLFToNormal(I)I

    move-result v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    return-void
.end method

.method heightLFToNormal(I)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "height"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x28

    if-ge v0, v1, :cond_1

    .line 91
    iget-object v1, p0, LExpressions/EXP_EXTGETFONTSIZE;->heightNormalToLF:[I

    aget v1, v1, v0

    if-ne v1, p1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    mul-int/lit8 p1, p1, 0x48

    .line 96
    div-int/lit8 p1, p1, 0x60

    return p1
.end method
