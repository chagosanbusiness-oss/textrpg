.class public LActions/ACT_EXTDESTROY;
.super LActions/CAct;
.source "ACT_EXTDESTROY.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, LActions/CAct;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(LRunLoop/CRun;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 36
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0, p0}, LEvents/CEventProgram;->get_ActionObjects(LActions/CAct;)LObjects/CObject;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 40
    :cond_0
    iget-short v1, v0, LObjects/CObject;->hoType:S

    const/4 v2, 0x3

    if-ne v1, v2, :cond_2

    .line 42
    move-object v1, v0

    check-cast v1, LObjects/CText;

    .line 43
    iget-byte v1, v1, LObjects/CText;->rsHidden:B

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_1

    .line 45
    iget-object p1, v0, LObjects/CObject;->ros:LSprites/CRSpr;

    invoke-virtual {p1}, LSprites/CRSpr;->obHide()V

    .line 46
    iget-object p1, v0, LObjects/CObject;->ros:LSprites/CRSpr;

    iget-short v1, p1, LSprites/CRSpr;->rsFlags:S

    and-int/lit8 v1, v1, -0x21

    int-to-short v1, v1

    iput-short v1, p1, LSprites/CRSpr;->rsFlags:S

    .line 47
    iget-short p1, v0, LObjects/CObject;->hoFlags:S

    or-int/lit16 p1, p1, 0x2000

    int-to-short p1, p1

    iput-short p1, v0, LObjects/CObject;->hoFlags:S

    goto :goto_0

    .line 51
    :cond_1
    iget-short v1, v0, LObjects/CObject;->hoFlags:S

    or-int/lit8 v1, v1, 0x1

    int-to-short v1, v1

    iput-short v1, v0, LObjects/CObject;->hoFlags:S

    .line 52
    iget-short v0, v0, LObjects/CObject;->hoNumber:S

    invoke-virtual {p1, v0}, LRunLoop/CRun;->destroy_Add(I)V

    :goto_0
    return-void

    .line 56
    :cond_2
    iget-short v1, v0, LObjects/CObject;->hoFlags:S

    and-int/lit8 v1, v1, 0x1

    if-nez v1, :cond_5

    .line 58
    iget-short v1, v0, LObjects/CObject;->hoFlags:S

    or-int/lit8 v1, v1, 0x1

    int-to-short v1, v1

    iput-short v1, v0, LObjects/CObject;->hoFlags:S

    .line 59
    iget v1, v0, LObjects/CObject;->hoOEFlags:I

    and-int/lit8 v1, v1, 0x20

    if-nez v1, :cond_4

    iget v1, v0, LObjects/CObject;->hoOEFlags:I

    and-int/lit16 v1, v1, 0x200

    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    .line 67
    iput-boolean v1, v0, LObjects/CObject;->hoCallRoutine:Z

    .line 68
    iget-short v0, v0, LObjects/CObject;->hoNumber:S

    invoke-virtual {p1, v0}, LRunLoop/CRun;->destroy_Add(I)V

    goto :goto_2

    .line 62
    :cond_4
    :goto_1
    invoke-virtual {p1, v0}, LRunLoop/CRun;->init_Disappear(LObjects/CObject;)V

    :cond_5
    :goto_2
    return-void
.end method
