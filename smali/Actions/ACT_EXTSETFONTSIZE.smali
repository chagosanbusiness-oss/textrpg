.class public LActions/ACT_EXTSETFONTSIZE;
.super LActions/CAct;
.source "ACT_EXTSETFONTSIZE.java"


# static fields
.field public static final MAX_HEIGHTS:I = 0x28


# instance fields
.field heightNormalToLF:[I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, LActions/CAct;-><init>()V

    const/16 v0, 0x28

    new-array v0, v0, [I

    .line 34
    fill-array-data v0, :array_0

    iput-object v0, p0, LActions/ACT_EXTSETFONTSIZE;->heightNormalToLF:[I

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
.method public execute(LRunLoop/CRun;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 80
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0, p0}, LEvents/CEventProgram;->get_ActionObjects(LActions/CAct;)LObjects/CObject;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 86
    :cond_0
    iget-object v1, p0, LActions/ACT_EXTSETFONTSIZE;->evtParams:[LParams/CParam;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    check-cast v1, LParams/CParamExpression;

    invoke-virtual {p1, v1}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v1

    .line 87
    iget-object v3, p0, LActions/ACT_EXTSETFONTSIZE;->evtParams:[LParams/CParam;

    const/4 v4, 0x1

    aget-object v3, v3, v4

    check-cast v3, LParams/CParamExpression;

    invoke-virtual {p1, v3}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result p1

    .line 89
    invoke-static {v0}, LRunLoop/CRun;->getObjectFont(LObjects/CObject;)LServices/CFontInfo;

    move-result-object v3

    .line 91
    iget v4, v3, LServices/CFontInfo;->lfHeight:I

    .line 92
    invoke-virtual {p0, v1}, LActions/ACT_EXTSETFONTSIZE;->heightNormalToLF(I)I

    move-result v1

    iput v1, v3, LServices/CFontInfo;->lfHeight:I

    .line 93
    iget v1, v3, LServices/CFontInfo;->lfHeight:I

    if-nez p1, :cond_1

    const/4 p1, 0x0

    .line 97
    invoke-static {v0, v3, p1}, LRunLoop/CRun;->setObjectFont(LObjects/CObject;LServices/CFontInfo;LServices/CRect;)V

    goto :goto_0

    .line 101
    :cond_1
    new-instance p1, LServices/CRect;

    invoke-direct {p1}, LServices/CRect;-><init>()V

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v4, :cond_2

    int-to-float v1, v1

    int-to-float v4, v4

    div-float v5, v1, v4

    .line 107
    :cond_2
    iget v1, v0, LObjects/CObject;->hoImgWidth:I

    int-to-float v1, v1

    mul-float v1, v1, v5

    float-to-int v1, v1

    iput v1, p1, LServices/CRect;->right:I

    .line 108
    iget v1, v0, LObjects/CObject;->hoImgHeight:I

    int-to-float v1, v1

    mul-float v1, v1, v5

    float-to-int v1, v1

    iput v1, p1, LServices/CRect;->bottom:I

    .line 109
    iput v2, p1, LServices/CRect;->left:I

    .line 110
    iput v2, p1, LServices/CRect;->top:I

    .line 111
    invoke-static {v0, v3, p1}, LRunLoop/CRun;->setObjectFont(LObjects/CObject;LServices/CFontInfo;LServices/CRect;)V

    :goto_0
    return-void
.end method

.method heightNormalToLF(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "height"
        }
    .end annotation

    const/16 v0, 0x28

    if-ge p1, v0, :cond_0

    .line 118
    iget-object v0, p0, LActions/ACT_EXTSETFONTSIZE;->heightNormalToLF:[I

    aget p1, v0, p1

    return p1

    :cond_0
    mul-int/lit8 p1, p1, 0x60

    .line 121
    div-int/lit8 p1, p1, 0x48

    return p1
.end method
