.class public LActions/ACT_EXTSPRFRONT;
.super LActions/CAct;
.source "ACT_EXTSPRFRONT.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, LActions/CAct;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(LRunLoop/CRun;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 32
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0, p0}, LEvents/CEventProgram;->get_ActionObjects(LActions/CAct;)LObjects/CObject;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 35
    :cond_0
    iget-object v1, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v1, v1, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    if-eqz v1, :cond_1

    .line 37
    iget-object p1, p1, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v0, v0, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    invoke-virtual {p1, v0}, LSprites/CSpriteGen;->moveSpriteToFront(LSprites/CSprite;)V

    :cond_1
    return-void
.end method
