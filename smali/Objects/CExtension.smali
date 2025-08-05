.class public LObjects/CExtension;
.super LObjects/CObject;
.source "CExtension.java"


# instance fields
.field public bAntialias:Z

.field public ext:LExtensions/CRunExtension;

.field noHandle:Z

.field public objectCount:I

.field public objectNumber:I

.field public privateData:I


# direct methods
.method public constructor <init>(ILRunLoop/CRun;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "type",
            "rhPtr"
        }
    .end annotation

    .line 58
    invoke-direct {p0}, LObjects/CObject;-><init>()V

    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, LObjects/CExtension;->noHandle:Z

    .line 52
    iput v0, p0, LObjects/CExtension;->privateData:I

    .line 59
    iget-object p2, p2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object p2, p2, LApplication/CRunApp;->extLoader:LExtensions/CExtLoader;

    invoke-virtual {p2, p1}, LExtensions/CExtLoader;->loadRunObject(I)LExtensions/CRunExtension;

    move-result-object p1

    iput-object p1, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    if-eqz p1, :cond_0

    .line 62
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Extension"

    invoke-static {p2, p1}, LRuntime/CrashReporter;->addInfo(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public action(ILActions/CActExtension;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "act"
        }
    .end annotation

    .line 213
    iget-object v0, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {v0, p1, p2}, LExtensions/CRunExtension;->action(ILActions/CActExtension;)V

    return-void
.end method

.method public activityEvent(II)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "code",
            "param"
        }
    .end annotation

    .line 442
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rh2PauseCompteur:I

    if-eqz v0, :cond_0

    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-boolean v0, v0, LEvents/CEventProgram;->bReady:Z

    if-eqz v0, :cond_0

    add-int/lit8 p1, p1, 0x50

    add-int/lit8 p1, p1, 0x1

    neg-int p1, p1

    shl-int/lit8 p1, p1, 0x10

    .line 445
    iget-short v0, p0, LObjects/CExtension;->hoType:S

    const v1, 0xffff

    and-int/2addr v0, v1

    or-int v3, p1, v0

    .line 446
    iget-object p1, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    const/4 v2, 0x1

    iget-short v6, p0, LObjects/CExtension;->hoOi:S

    move v4, p2

    move-object v5, p0

    invoke-virtual/range {v1 .. v6}, LEvents/CEventProgram;->push_Event(IIILObjects/CObject;S)V

    :cond_0
    return-void
.end method

.method public callExpression(LObjects/CObject;II)LExpressions/CValue;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "hoPtr",
            "action",
            "param"
        }
    .end annotation

    .line 629
    check-cast p1, LObjects/CExtension;

    .line 630
    iput p3, p1, LObjects/CExtension;->privateData:I

    .line 631
    invoke-virtual {p1, p2}, LObjects/CExtension;->expression(I)LExpressions/CValue;

    move-result-object p1

    return-object p1
.end method

.method public callMovement(LObjects/CObject;ID)D
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "hoPtr",
            "action",
            "param"
        }
    .end annotation

    .line 616
    iget v0, p1, LObjects/CObject;->hoOEFlags:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_0

    .line 618
    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMovementType:I

    const/16 v1, 0xe

    if-ne v0, v1, :cond_0

    .line 620
    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object p1, p1, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    check-cast p1, LMovements/CMoveExtension;

    .line 621
    invoke-virtual {p1, p2, p3, p4}, LMovements/CMoveExtension;->callMovement(ID)D

    move-result-wide p1

    return-wide p1

    :cond_0
    const-wide/16 p1, 0x0

    return-wide p1
.end method

.method public closeHFile(LApplication/CRunApp$HFile;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 696
    invoke-virtual {p1}, LApplication/CRunApp$HFile;->close()V

    return-void
.end method

.method public condition(ILConditions/CCndExtension;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "cnd"
        }
    .end annotation

    .line 208
    iget-object v0, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {v0, p1, p2}, LExtensions/CRunExtension;->condition(ILConditions/CCndExtension;)Z

    move-result p1

    return p1
.end method

.method public destroy()V
    .locals 2

    .line 476
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v1, p0, LObjects/CExtension;->hoNumber:S

    invoke-virtual {v0, v1}, LRunLoop/CRun;->destroy_Add(I)V

    return-void
.end method

.method public display()V
    .locals 0

    return-void
.end method

.method public draw()V
    .locals 1

    .line 190
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v0, v0, 0x1000

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, LObjects/CExtension;->bAntialias:Z

    .line 191
    iget-object v0, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {v0}, LExtensions/CRunExtension;->displayRunObject()V

    return-void
.end method

.method public execProgram(Ljava/lang/String;Ljava/lang/String;S)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "filename",
            "commandLine",
            "flags"
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    .line 486
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p2

    and-int/2addr p1, p3

    if-eqz p1, :cond_0

    .line 489
    iget-object p1, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    invoke-virtual {p1}, LRunLoop/CRun;->pause()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 497
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/Process;->waitFor()I
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 507
    :catch_0
    :try_start_2
    iget-object p1, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    invoke-virtual {p1}, LRunLoop/CRun;->resume()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public expression(I)LExpressions/CValue;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    .line 218
    iget-object v0, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    instance-of v1, v0, LExtensions/CRunNativeExtension;

    if-eqz v1, :cond_0

    .line 220
    new-instance v0, LExpressions/CNativeExpInstance;

    invoke-direct {v0, p0}, LExpressions/CNativeExpInstance;-><init>(LObjects/CExtension;)V

    .line 222
    iget-object v1, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    check-cast v1, LExtensions/CRunNativeExtension;

    invoke-virtual {v1, p1, v0}, LExtensions/CRunNativeExtension;->nativeExpression(ILExpressions/CNativeExpInstance;)V

    .line 224
    iget-object p1, v0, LExpressions/CNativeExpInstance;->result:LExpressions/CValue;

    return-object p1

    .line 228
    :cond_0
    invoke-virtual {v0, p1}, LExtensions/CRunExtension;->expression(I)LExpressions/CValue;

    move-result-object p1

    return-object p1
.end method

.method public generateEvent(II)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "code",
            "param"
        }
    .end annotation

    .line 410
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    monitor-enter v0

    .line 412
    :try_start_0
    iget-object v1, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rh2PauseCompteur:I

    if-nez v1, :cond_0

    iget-object v1, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-boolean v1, v1, LEvents/CEventProgram;->bReady:Z

    if-eqz v1, :cond_0

    .line 414
    iget-object v1, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget v1, v1, LEvents/CEventProgram;->rhCurParam0:I

    .line 415
    iget-object v2, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput p2, v2, LEvents/CEventProgram;->rhCurParam0:I

    add-int/lit8 p1, p1, 0x50

    add-int/lit8 p1, p1, 0x1

    neg-int p1, p1

    shl-int/lit8 p1, p1, 0x10

    .line 418
    iget-short p2, p0, LObjects/CExtension;->hoType:S

    const v2, 0xffff

    and-int/2addr p2, v2

    or-int/2addr p1, p2

    .line 419
    iget-object p2, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p2, p2, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {p2, p0, p1}, LEvents/CEventProgram;->handle_Event(LObjects/CObject;I)Z

    .line 421
    iget-object p1, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput v1, p1, LEvents/CEventProgram;->rhCurParam0:I

    .line 423
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public getApplication()LApplication/CRunApp;
    .locals 1

    .line 246
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    return-object v0
.end method

.method public getCollisionMask(I)LSprites/CMask;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "flags"
        }
    .end annotation

    .line 175
    iget-object v0, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {v0, p1}, LExtensions/CRunExtension;->getRunObjectCollisionMask(I)LSprites/CMask;

    move-result-object p1

    return-object p1
.end method

.method public getControlsContext()Landroid/content/Context;
    .locals 1

    .line 68
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    invoke-virtual {v0}, LRuntime/ControlView;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public getEventCount()I
    .locals 1

    .line 600
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rh4EventCount:I

    return v0
.end method

.method public getEventParam()I
    .locals 1

    .line 611
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget v0, v0, LEvents/CEventProgram;->rhCurParam0:I

    return v0
.end method

.method public getExpParam()LExpressions/CValue;
    .locals 2

    .line 605
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget v1, v0, LRunLoop/CRun;->rh4CurToken:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, LRunLoop/CRun;->rh4CurToken:I

    .line 606
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    invoke-virtual {v0}, LRunLoop/CRun;->getExpression()LExpressions/CValue;

    move-result-object v0

    return-object v0
.end method

.method public getExpressionParam()I
    .locals 1

    .line 636
    iget v0, p0, LObjects/CExtension;->privateData:I

    return v0
.end method

.method public getExtUserData()I
    .locals 1

    .line 539
    iget v0, p0, LObjects/CExtension;->privateData:I

    return v0
.end method

.method public getFirstObject()LObjects/CObject;
    .locals 1

    const/4 v0, 0x0

    .line 641
    iput v0, p0, LObjects/CExtension;->objectCount:I

    .line 642
    iput v0, p0, LObjects/CExtension;->objectNumber:I

    .line 643
    invoke-virtual {p0}, LObjects/CExtension;->getNextObject()LObjects/CObject;

    move-result-object v0

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    .line 296
    iget v0, p0, LObjects/CExtension;->hoImgHeight:I

    return v0
.end method

.method public getImageBank()LBanks/CImageBank;
    .locals 1

    .line 276
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    return-object v0
.end method

.method public getNextObject()LObjects/CObject;
    .locals 2

    .line 648
    iget v0, p0, LObjects/CExtension;->objectNumber:I

    iget-object v1, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhNObjects:I

    if-ge v0, v1, :cond_1

    .line 650
    :goto_0
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget v1, p0, LObjects/CExtension;->objectCount:I

    aget-object v0, v0, v1

    if-nez v0, :cond_0

    add-int/lit8 v1, v1, 0x1

    .line 652
    iput v1, p0, LObjects/CExtension;->objectCount:I

    goto :goto_0

    .line 654
    :cond_0
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget v1, p0, LObjects/CExtension;->objectCount:I

    aget-object v0, v0, v1

    add-int/lit8 v1, v1, 0x1

    .line 655
    iput v1, p0, LObjects/CExtension;->objectCount:I

    .line 656
    iget v1, p0, LObjects/CExtension;->objectNumber:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, LObjects/CExtension;->objectNumber:I

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getObjectFromFixed(I)LObjects/CObject;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "fixed"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 666
    :goto_0
    iget-object v2, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhNObjects:I

    if-ge v0, v2, :cond_2

    .line 668
    :goto_1
    iget-object v2, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v2, v2, v1

    if-nez v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 672
    :cond_0
    iget-object v2, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v2, v2, v1

    add-int/lit8 v1, v1, 0x1

    .line 674
    iget-short v3, v2, LObjects/CObject;->hoCreationId:S

    shl-int/lit8 v3, v3, 0x10

    iget-short v4, v2, LObjects/CObject;->hoNumber:S

    const v5, 0xffff

    and-int/2addr v4, v5

    or-int/2addr v3, v4

    if-ne v3, p1, :cond_1

    return-object v2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public getWidth()I
    .locals 1

    .line 291
    iget v0, p0, LObjects/CExtension;->hoImgWidth:I

    return v0
.end method

.method public getX()I
    .locals 1

    .line 281
    iget v0, p0, LObjects/CExtension;->hoX:I

    return v0
.end method

.method public getY()I
    .locals 1

    .line 286
    iget v0, p0, LObjects/CExtension;->hoY:I

    return v0
.end method

.method public getZoneInfos()V
    .locals 3

    .line 164
    iget-object v0, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {v0}, LExtensions/CRunExtension;->getZoneInfos()V

    .line 166
    iget-object v0, p0, LObjects/CExtension;->hoRect:LServices/CRect;

    iget v1, p0, LObjects/CExtension;->hoX:I

    iget-object v2, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr v1, v2

    iget v2, p0, LObjects/CExtension;->hoImgXSpot:I

    sub-int/2addr v1, v2

    iput v1, v0, LServices/CRect;->left:I

    .line 167
    iget-object v0, p0, LObjects/CExtension;->hoRect:LServices/CRect;

    iget-object v1, p0, LObjects/CExtension;->hoRect:LServices/CRect;

    iget v1, v1, LServices/CRect;->left:I

    iget v2, p0, LObjects/CExtension;->hoImgWidth:I

    add-int/2addr v1, v2

    iput v1, v0, LServices/CRect;->right:I

    .line 168
    iget-object v0, p0, LObjects/CExtension;->hoRect:LServices/CRect;

    iget v1, p0, LObjects/CExtension;->hoY:I

    iget-object v2, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr v1, v2

    iget v2, p0, LObjects/CExtension;->hoImgYSpot:I

    sub-int/2addr v1, v2

    iput v1, v0, LServices/CRect;->top:I

    .line 169
    iget-object v0, p0, LObjects/CExtension;->hoRect:LServices/CRect;

    iget-object v1, p0, LObjects/CExtension;->hoRect:LServices/CRect;

    iget v1, v1, LServices/CRect;->top:I

    iget v2, p0, LObjects/CExtension;->hoImgHeight:I

    add-int/2addr v1, v2

    iput v1, v0, LServices/CRect;->bottom:I

    return-void
.end method

.method public handle()V
    .locals 5

    .line 91
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v0, v0, 0x1000

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, LObjects/CExtension;->bAntialias:Z

    .line 93
    iget v0, p0, LObjects/CExtension;->hoOEFlags:I

    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_1

    .line 95
    iget-object v0, p0, LObjects/CExtension;->ros:LSprites/CRSpr;

    invoke-virtual {v0}, LSprites/CRSpr;->handle()V

    goto :goto_2

    .line 97
    :cond_1
    iget v0, p0, LObjects/CExtension;->hoOEFlags:I

    const/16 v3, 0x30

    and-int/2addr v0, v3

    const/16 v4, 0x10

    if-eq v0, v4, :cond_3

    iget v0, p0, LObjects/CExtension;->hoOEFlags:I

    and-int/2addr v0, v3

    if-ne v0, v3, :cond_2

    goto :goto_1

    .line 101
    :cond_2
    iget v0, p0, LObjects/CExtension;->hoOEFlags:I

    and-int/2addr v0, v3

    const/16 v3, 0x20

    if-ne v0, v3, :cond_4

    .line 103
    iget-object v0, p0, LObjects/CExtension;->roa:LAnimations/CRAni;

    invoke-virtual {v0}, LAnimations/CRAni;->animate()Z

    goto :goto_2

    .line 99
    :cond_3
    :goto_1
    iget-object v0, p0, LObjects/CExtension;->rom:LMovements/CRMvt;

    invoke-virtual {v0}, LMovements/CRMvt;->move()V

    .line 108
    :cond_4
    :goto_2
    iget-boolean v0, p0, LObjects/CExtension;->noHandle:Z

    if-nez v0, :cond_5

    .line 110
    iget-object v0, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {v0}, LExtensions/CRunExtension;->handleRunObject()I

    move-result v0

    goto :goto_3

    :cond_5
    const/4 v0, 0x0

    :goto_3
    and-int/lit8 v3, v0, 0x2

    if-eqz v3, :cond_6

    .line 115
    iput-boolean v2, p0, LObjects/CExtension;->noHandle:Z

    .line 117
    :cond_6
    iget-object v3, p0, LObjects/CExtension;->roc:LObjects/CRCom;

    if-eqz v3, :cond_7

    .line 119
    iget-object v3, p0, LObjects/CExtension;->roc:LObjects/CRCom;

    iget-boolean v3, v3, LObjects/CRCom;->rcChanged:Z

    if-eqz v3, :cond_7

    or-int/lit8 v0, v0, 0x1

    .line 122
    iget-object v3, p0, LObjects/CExtension;->roc:LObjects/CRCom;

    iput-boolean v1, v3, LObjects/CRCom;->rcChanged:Z

    :cond_7
    and-int/2addr v0, v2

    if-eqz v0, :cond_8

    .line 127
    invoke-virtual {p0}, LObjects/CExtension;->modif()V

    :cond_8
    return-void
.end method

.method public init(LOI/CObjectCommon;LRunLoop/CCreateObjectInfo;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "ocPtr",
            "cob"
        }
    .end annotation

    .line 75
    iget-object v0, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {v0, p0}, LExtensions/CRunExtension;->init(LObjects/CExtension;)V

    .line 79
    iget-object v0, p1, LOI/CObjectCommon;->ocExtension:[B

    if-eqz v0, :cond_0

    .line 81
    new-instance v0, LServices/CBinaryFile;

    iget-object v1, p1, LOI/CObjectCommon;->ocExtension:[B

    iget-object v2, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-boolean v2, v2, LApplication/CRunApp;->bUnicode:Z

    invoke-direct {v0, v1, v2}, LServices/CBinaryFile;-><init>([BZ)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 83
    :goto_0
    iget v1, p1, LOI/CObjectCommon;->ocPrivate:I

    iput v1, p0, LObjects/CExtension;->privateData:I

    .line 85
    iget-object v1, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    iget p1, p1, LOI/CObjectCommon;->ocVersion:I

    invoke-virtual {v1, v0, p2, p1}, LExtensions/CRunExtension;->createRunObject(LServices/CBinaryFile;LRunLoop/CCreateObjectInfo;I)Z

    return-void
.end method

.method public isInBounds(IIII)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "left",
            "top",
            "right",
            "bottom"
        }
    .end annotation

    .line 371
    iget v0, p0, LObjects/CExtension;->hoX:I

    if-lt p1, v0, :cond_0

    iget p1, p0, LObjects/CExtension;->hoX:I

    iget v0, p0, LObjects/CExtension;->hoImgWidth:I

    add-int/2addr p1, v0

    if-gt p3, p1, :cond_0

    iget p1, p0, LObjects/CExtension;->hoY:I

    if-lt p2, p1, :cond_0

    iget p1, p0, LObjects/CExtension;->hoY:I

    iget p2, p0, LObjects/CExtension;->hoImgHeight:I

    add-int/2addr p1, p2

    if-gt p4, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isPointInBoundsRelative(II)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "x",
            "y"
        }
    .end annotation

    .line 383
    iget v0, p0, LObjects/CExtension;->hoX:I

    iget-object v1, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr v0, v1

    if-lt p1, v0, :cond_0

    iget v0, p0, LObjects/CExtension;->hoX:I

    iget-object v1, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr v0, v1

    iget v1, p0, LObjects/CExtension;->hoImgWidth:I

    add-int/2addr v0, v1

    if-gt p1, v0, :cond_0

    iget p1, p0, LObjects/CExtension;->hoY:I

    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr p1, v0

    if-lt p2, p1, :cond_0

    iget p1, p0, LObjects/CExtension;->hoY:I

    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr p1, v0

    iget v0, p0, LObjects/CExtension;->hoImgHeight:I

    add-int/2addr p1, v0

    if-gt p2, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public kill(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFast"
        }
    .end annotation

    .line 157
    iget-object v0, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {v0, p1}, LExtensions/CRunExtension;->destroyRunObject(Z)V

    const/4 p1, 0x0

    .line 158
    iput-object p1, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    return-void
.end method

.method public loadImageByHandle(S)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    .line 271
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-object v1, p0, LObjects/CExtension;->hoOiList:LRunLoop/CObjInfo;

    iget-boolean v1, v1, LRunLoop/CObjInfo;->oilAntialias:Z

    invoke-virtual {v0, p1, v1}, LBanks/CImageBank;->loadImageByHandle(SZ)V

    return-void
.end method

.method public loadImageByHandle(SZ)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "handle",
            "bAntialias"
        }
    .end annotation

    .line 263
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {v0, p1}, LBanks/CImageBank;->enumerate(S)S

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 265
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {v0, p1, p2}, LBanks/CImageBank;->loadImageByHandle(SZ)V

    :cond_0
    return-void
.end method

.method public loadImageList([S)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "list"
        }
    .end annotation

    .line 258
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-object v1, p0, LObjects/CExtension;->hoOiList:LRunLoop/CObjInfo;

    iget-boolean v1, v1, LRunLoop/CObjInfo;->oilAntialias:Z

    invoke-virtual {v0, p1, v1}, LBanks/CImageBank;->loadImageList([SZ)V

    return-void
.end method

.method public loadImageList([SZ)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "list",
            "bAntialias"
        }
    .end annotation

    .line 252
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {v0, p1, p2}, LBanks/CImageBank;->loadImageList([SZ)V

    return-void
.end method

.method public modif()V
    .locals 1

    .line 134
    iget-object v0, p0, LObjects/CExtension;->ros:LSprites/CRSpr;

    if-eqz v0, :cond_0

    .line 136
    iget-object v0, p0, LObjects/CExtension;->ros:LSprites/CRSpr;

    invoke-virtual {v0}, LSprites/CRSpr;->modifRoutine()V

    goto :goto_1

    .line 138
    :cond_0
    iget v0, p0, LObjects/CExtension;->hoOEFlags:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_1

    .line 140
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    invoke-virtual {v0, p0}, LRunLoop/CRun;->modif_RedrawLevel(LObjects/CExtension;)V

    goto :goto_1

    .line 144
    :cond_1
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v0, v0, 0x1000

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, LObjects/CExtension;->bAntialias:Z

    .line 145
    iget-object v0, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {v0}, LExtensions/CRunExtension;->displayRunObject()V

    :goto_1
    return-void
.end method

.method public openHFile(Ljava/lang/String;)LApplication/CRunApp$HFile;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "path"
        }
    .end annotation

    .line 685
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v0, p1}, LApplication/CRunApp;->openHFile(Ljava/lang/String;)LApplication/CRunApp$HFile;

    move-result-object p1

    return-object p1
.end method

.method public pause()V
    .locals 1

    .line 452
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    invoke-virtual {v0}, LRunLoop/CRun;->pause()V

    return-void
.end method

.method public pushEvent(II)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "code",
            "param"
        }
    .end annotation

    .line 428
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rh2PauseCompteur:I

    if-nez v0, :cond_0

    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-boolean v0, v0, LEvents/CEventProgram;->bReady:Z

    if-eqz v0, :cond_0

    add-int/lit8 p1, p1, 0x50

    add-int/lit8 p1, p1, 0x1

    neg-int p1, p1

    shl-int/lit8 p1, p1, 0x10

    .line 431
    iget-short v0, p0, LObjects/CExtension;->hoType:S

    const v1, 0xffff

    and-int/2addr v0, v1

    or-int v3, p1, v0

    .line 432
    iget-object p1, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    const/4 v2, 0x1

    iget-short v6, p0, LObjects/CExtension;->hoOi:S

    move v4, p2

    move-object v5, p0

    invoke-virtual/range {v1 .. v6}, LEvents/CEventProgram;->push_Event(IIILObjects/CObject;S)V

    :cond_0
    return-void
.end method

.method public reHandle()V
    .locals 1

    const/4 v0, 0x0

    .line 405
    iput-boolean v0, p0, LObjects/CExtension;->noHandle:Z

    return-void
.end method

.method public redisplay()V
    .locals 2

    .line 462
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, LRunLoop/CRun;->ohRedrawLevel(Z)V

    return-void
.end method

.method public redraw()V
    .locals 2

    .line 467
    invoke-virtual {p0}, LObjects/CExtension;->modif()V

    .line 468
    iget v0, p0, LObjects/CExtension;->hoOEFlags:I

    and-int/lit16 v0, v0, 0x230

    if-eqz v0, :cond_0

    .line 470
    iget-object v0, p0, LObjects/CExtension;->roc:LObjects/CRCom;

    const/4 v1, 0x1

    iput-boolean v1, v0, LObjects/CRCom;->rcChanged:Z

    :cond_0
    return-void
.end method

.method public reinitDisplay()V
    .locals 1

    .line 235
    iget-object v0, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {v0}, LExtensions/CRunExtension;->reinitDisplay()V

    return-void
.end method

.method public resume()V
    .locals 1

    .line 457
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    invoke-virtual {v0}, LRunLoop/CRun;->resume()V

    return-void
.end method

.method public retrieveHFile(Ljava/lang/String;LApplication/CRunApp$FileRetrievedHandler;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "path",
            "handler"
        }
    .end annotation

    .line 691
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v0, p1, p2}, LApplication/CRunApp;->retrieveHFile(Ljava/lang/String;LApplication/CRunApp$FileRetrievedHandler;)V

    return-void
.end method

.method public scaleX(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "x"
        }
    .end annotation

    .line 395
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    invoke-virtual {v0, p1}, LRunLoop/CRun;->scaleX(I)I

    move-result p1

    return p1
.end method

.method public scaleY(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "y"
        }
    .end annotation

    .line 400
    iget-object v0, p0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    invoke-virtual {v0, p1}, LRunLoop/CRun;->scaleY(I)I

    move-result p1

    return p1
.end method

.method public setExtUserData(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "data"
        }
    .end annotation

    .line 544
    iput p1, p0, LObjects/CExtension;->privateData:I

    return-void
.end method

.method public setHeight(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "height"
        }
    .end annotation

    .line 350
    iput p1, p0, LObjects/CExtension;->hoImgHeight:I

    .line 351
    iget-object v0, p0, LObjects/CExtension;->hoRect:LServices/CRect;

    iget-object v1, p0, LObjects/CExtension;->hoRect:LServices/CRect;

    iget v1, v1, LServices/CRect;->top:I

    add-int/2addr v1, p1

    iput v1, v0, LServices/CRect;->bottom:I

    .line 353
    iget-object p1, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    instance-of v0, p1, LExtensions/CRunViewExtension;

    if-eqz v0, :cond_0

    .line 354
    check-cast p1, LExtensions/CRunViewExtension;

    iget v0, p0, LObjects/CExtension;->hoImgHeight:I

    invoke-virtual {p1, v0}, LExtensions/CRunViewExtension;->setViewHeight(I)V

    :cond_0
    return-void
.end method

.method public setPosition(II)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "x",
            "y"
        }
    .end annotation

    .line 517
    iget-object v0, p0, LObjects/CExtension;->rom:LMovements/CRMvt;

    if-eqz v0, :cond_0

    .line 519
    iget-object v0, p0, LObjects/CExtension;->rom:LMovements/CRMvt;

    iget-object v0, v0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    invoke-virtual {v0, p1}, LMovements/CMove;->setXPosition(I)V

    .line 520
    iget-object v0, p0, LObjects/CExtension;->rom:LMovements/CRMvt;

    iget-object v0, v0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    invoke-virtual {v0, p2}, LMovements/CMove;->setYPosition(I)V

    goto :goto_0

    .line 524
    :cond_0
    iput p1, p0, LObjects/CExtension;->hoX:I

    .line 525
    iput p2, p0, LObjects/CExtension;->hoY:I

    .line 526
    iget-object v0, p0, LObjects/CExtension;->roc:LObjects/CRCom;

    if-eqz v0, :cond_1

    .line 528
    iget-object v0, p0, LObjects/CExtension;->roc:LObjects/CRCom;

    const/4 v1, 0x1

    iput-boolean v1, v0, LObjects/CRCom;->rcChanged:Z

    .line 529
    iget-object v0, p0, LObjects/CExtension;->roc:LObjects/CRCom;

    iput-boolean v1, v0, LObjects/CRCom;->rcCheckCollides:Z

    .line 533
    :cond_1
    :goto_0
    iget-object v0, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    instance-of v1, v0, LExtensions/CRunViewExtension;

    if-eqz v1, :cond_2

    .line 534
    check-cast v0, LExtensions/CRunViewExtension;

    invoke-virtual {v0, p1, p2}, LExtensions/CRunViewExtension;->setViewPosition(II)V

    :cond_2
    return-void
.end method

.method public setSize(II)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "width",
            "height"
        }
    .end annotation

    .line 359
    iput p1, p0, LObjects/CExtension;->hoImgWidth:I

    .line 360
    iput p2, p0, LObjects/CExtension;->hoImgHeight:I

    .line 362
    iget-object v0, p0, LObjects/CExtension;->hoRect:LServices/CRect;

    iget-object v1, p0, LObjects/CExtension;->hoRect:LServices/CRect;

    iget v1, v1, LServices/CRect;->left:I

    add-int/2addr v1, p1

    iput v1, v0, LServices/CRect;->right:I

    .line 363
    iget-object p1, p0, LObjects/CExtension;->hoRect:LServices/CRect;

    iget-object v0, p0, LObjects/CExtension;->hoRect:LServices/CRect;

    iget v0, v0, LServices/CRect;->top:I

    add-int/2addr v0, p2

    iput v0, p1, LServices/CRect;->bottom:I

    .line 365
    iget-object p1, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    instance-of p2, p1, LExtensions/CRunViewExtension;

    if-eqz p2, :cond_0

    .line 366
    check-cast p1, LExtensions/CRunViewExtension;

    iget p2, p0, LObjects/CExtension;->hoImgWidth:I

    iget v0, p0, LObjects/CExtension;->hoImgHeight:I

    invoke-virtual {p1, p2, v0}, LExtensions/CRunViewExtension;->setViewSize(II)V

    :cond_0
    return-void
.end method

.method public setWidth(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "width"
        }
    .end annotation

    .line 341
    iput p1, p0, LObjects/CExtension;->hoImgWidth:I

    .line 342
    iget-object v0, p0, LObjects/CExtension;->hoRect:LServices/CRect;

    iget-object v1, p0, LObjects/CExtension;->hoRect:LServices/CRect;

    iget v1, v1, LServices/CRect;->left:I

    add-int/2addr v1, p1

    iput v1, v0, LServices/CRect;->right:I

    .line 344
    iget-object p1, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    instance-of v0, p1, LExtensions/CRunViewExtension;

    if-eqz v0, :cond_0

    .line 345
    check-cast p1, LExtensions/CRunViewExtension;

    iget v0, p0, LObjects/CExtension;->hoImgWidth:I

    invoke-virtual {p1, v0}, LExtensions/CRunViewExtension;->setViewWidth(I)V

    :cond_0
    return-void
.end method

.method public setX(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "x"
        }
    .end annotation

    .line 301
    iget-object v0, p0, LObjects/CExtension;->rom:LMovements/CRMvt;

    if-eqz v0, :cond_0

    .line 303
    iget-object v0, p0, LObjects/CExtension;->rom:LMovements/CRMvt;

    iget-object v0, v0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    invoke-virtual {v0, p1}, LMovements/CMove;->setXPosition(I)V

    goto :goto_0

    .line 307
    :cond_0
    iput p1, p0, LObjects/CExtension;->hoX:I

    .line 308
    iget-object v0, p0, LObjects/CExtension;->roc:LObjects/CRCom;

    if-eqz v0, :cond_1

    .line 310
    iget-object v0, p0, LObjects/CExtension;->roc:LObjects/CRCom;

    const/4 v1, 0x1

    iput-boolean v1, v0, LObjects/CRCom;->rcChanged:Z

    .line 311
    iget-object v0, p0, LObjects/CExtension;->roc:LObjects/CRCom;

    iput-boolean v1, v0, LObjects/CRCom;->rcCheckCollides:Z

    .line 315
    :cond_1
    :goto_0
    iget-object v0, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    instance-of v1, v0, LExtensions/CRunViewExtension;

    if-eqz v1, :cond_2

    .line 316
    check-cast v0, LExtensions/CRunViewExtension;

    invoke-virtual {v0, p1}, LExtensions/CRunViewExtension;->setViewX(I)V

    :cond_2
    return-void
.end method

.method public setY(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "y"
        }
    .end annotation

    .line 321
    iget-object v0, p0, LObjects/CExtension;->rom:LMovements/CRMvt;

    if-eqz v0, :cond_0

    .line 323
    iget-object v0, p0, LObjects/CExtension;->rom:LMovements/CRMvt;

    iget-object v0, v0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    invoke-virtual {v0, p1}, LMovements/CMove;->setYPosition(I)V

    goto :goto_0

    .line 327
    :cond_0
    iput p1, p0, LObjects/CExtension;->hoY:I

    .line 328
    iget-object v0, p0, LObjects/CExtension;->roc:LObjects/CRCom;

    if-eqz v0, :cond_1

    .line 330
    iget-object v0, p0, LObjects/CExtension;->roc:LObjects/CRCom;

    const/4 v1, 0x1

    iput-boolean v1, v0, LObjects/CRCom;->rcChanged:Z

    .line 331
    iget-object v0, p0, LObjects/CExtension;->roc:LObjects/CRCom;

    iput-boolean v1, v0, LObjects/CRCom;->rcCheckCollides:Z

    .line 335
    :cond_1
    :goto_0
    iget-object v0, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    instance-of v1, v0, LExtensions/CRunViewExtension;

    if-eqz v1, :cond_2

    .line 336
    check-cast v0, LExtensions/CRunViewExtension;

    invoke-virtual {v0, p1}, LExtensions/CRunViewExtension;->setViewY(I)V

    :cond_2
    return-void
.end method

.method public spriteDraw(LSprites/CSprite;LBanks/CImageBank;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "spr",
            "bank",
            "x",
            "y"
        }
    .end annotation

    .line 197
    iget-object p1, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {p1}, LExtensions/CRunExtension;->displayRunObject()V

    return-void
.end method

.method public spriteGetMask()LSprites/CMask;
    .locals 2

    .line 203
    iget-object v0, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExtensions/CRunExtension;->getRunObjectCollisionMask(I)LSprites/CMask;

    move-result-object v0

    return-object v0
.end method

.method public spriteKill(LSprites/CSprite;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "spr"
        }
    .end annotation

    return-void
.end method
