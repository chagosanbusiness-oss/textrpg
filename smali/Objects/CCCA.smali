.class public LObjects/CCCA;
.super LObjects/CObject;
.source "CCCA.java"


# static fields
.field public static final CCAF_BORDER:I = 0x100

.field public static final CCAF_CAPTION:I = 0x40

.field public static final CCAF_CLIPSIBLINGS:I = 0x40000

.field public static final CCAF_CUSTOMSIZE:I = 0x10000

.field public static final CCAF_DIALOGFRAME:I = 0x2000

.field public static final CCAF_DISABLECLOSE:I = 0x800

.field public static final CCAF_DOCKED:I = 0x200000

.field public static final CCAF_DOCKED_BOTTOM:I = 0xc00000

.field public static final CCAF_DOCKED_LEFT:I = 0x0

.field public static final CCAF_DOCKED_RIGHT:I = 0x800000

.field public static final CCAF_DOCKED_TOP:I = 0x400000

.field public static final CCAF_DOCKING_AREA:I = 0xc00000

.field public static final CCAF_HIDDENATSTART:I = 0x4000000

.field public static final CCAF_HIDEONCLOSE:I = 0x8000

.field public static final CCAF_INTERNAL:I = 0x4000

.field public static final CCAF_INTERNALABOUTBOX:I = 0x20000

.field public static final CCAF_MDICHILD:I = 0x100000

.field public static final CCAF_MDIRUNEVENIFNOTACTIVE:I = 0x2000000

.field public static final CCAF_MODAL:I = 0x1000

.field public static final CCAF_POPUP:I = 0x20

.field public static final CCAF_REOPEN:I = 0x1000000

.field public static final CCAF_SHARE_GLOBALVALUES:I = 0x1

.field public static final CCAF_SHARE_LIVES:I = 0x2

.field public static final CCAF_SHARE_PLAYERCTRLS:I = 0x80000

.field public static final CCAF_SHARE_SCORES:I = 0x4

.field public static final CCAF_SHARE_WINATTRIB:I = 0x8

.field public static final CCAF_STRETCH:I = 0x10

.field public static final CCAF_SYSMENU:I = 0x400

.field public static final CCAF_TOOLCAPTION:I = 0x80

.field public static final CCAF_WINRESIZE:I = 0x200


# instance fields
.field bVisible:Z

.field flags:I

.field level:I

.field nWindowUpdate:I

.field odOptions:I

.field oldHeight:I

.field oldLevel:I

.field oldWidth:I

.field oldX:I

.field oldY:I

.field public subApp:LApplication/CRunApp;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 84
    invoke-direct {p0}, LObjects/CObject;-><init>()V

    const/4 v0, 0x0

    .line 72
    iput v0, p0, LObjects/CCCA;->flags:I

    .line 73
    iput v0, p0, LObjects/CCCA;->odOptions:I

    const/4 v1, 0x0

    .line 74
    iput-object v1, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    .line 79
    iput v0, p0, LObjects/CCCA;->level:I

    .line 80
    iput v0, p0, LObjects/CCCA;->oldLevel:I

    const/4 v0, -0x1

    .line 227
    iput v0, p0, LObjects/CCCA;->nWindowUpdate:I

    return-void
.end method


# virtual methods
.method public appFinished()Z
    .locals 1

    .line 547
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public draw()V
    .locals 5

    .line 641
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-eqz v0, :cond_0

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v0, :cond_0

    .line 643
    iget-boolean v0, p0, LObjects/CCCA;->bVisible:Z

    if-eqz v0, :cond_0

    .line 644
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget v1, p0, LObjects/CCCA;->hoX:I

    iget-object v2, p0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr v1, v2

    iget v2, p0, LObjects/CCCA;->hoY:I

    iget-object v3, p0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr v2, v3

    iget v3, p0, LObjects/CCCA;->hoImgWidth:I

    iget v4, p0, LObjects/CCCA;->hoImgHeight:I

    invoke-virtual {v0, v1, v2, v3, v4}, LOpenGL/GLRenderer;->pushClipAndBase(IIII)V

    .line 648
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    invoke-virtual {v0}, LRunLoop/CRun;->screen_Update()V

    .line 650
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v0}, LOpenGL/GLRenderer;->popClipAndBase()V

    :cond_0
    return-void
.end method

.method public endApp()V
    .locals 2

    .line 399
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-eqz v0, :cond_0

    .line 401
    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v0, :cond_0

    .line 403
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    const/4 v1, -0x2

    iput-short v1, v0, LRunLoop/CRun;->rhQuit:S

    :cond_0
    return-void
.end method

.method public frameChanged()Z
    .locals 2

    .line 561
    iget v0, p0, LObjects/CCCA;->level:I

    iget v1, p0, LObjects/CCCA;->oldLevel:I

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getCollisionMask(I)LSprites/CMask;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "flags"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public getFrameNumber()I
    .locals 1

    .line 584
    iget v0, p0, LObjects/CCCA;->level:I

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getGlobalString(I)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    .line 566
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-eqz v0, :cond_0

    .line 568
    invoke-virtual {v0, p1}, LApplication/CRunApp;->getGlobalStringAt(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, ""

    return-object p1
.end method

.method public getGlobalValue(I)LExpressions/CValue;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    .line 575
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-eqz v0, :cond_0

    .line 577
    invoke-virtual {v0, p1}, LApplication/CRunApp;->getGlobalValueAt(I)LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 579
    :cond_0
    new-instance p1, LExpressions/CValue;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(I)V

    return-object p1
.end method

.method public getZoneInfos()V
    .locals 0

    return-void
.end method

.method public handle()V
    .locals 4

    .line 232
    iget-object v0, p0, LObjects/CCCA;->rom:LMovements/CRMvt;

    invoke-virtual {v0}, LMovements/CRMvt;->move()V

    .line 234
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 236
    iget v0, p0, LObjects/CCCA;->oldX:I

    iget v2, p0, LObjects/CCCA;->hoX:I

    if-ne v0, v2, :cond_0

    iget v0, p0, LObjects/CCCA;->oldY:I

    iget v2, p0, LObjects/CCCA;->hoY:I

    if-ne v0, v2, :cond_0

    iget v0, p0, LObjects/CCCA;->oldWidth:I

    iget v2, p0, LObjects/CCCA;->hoImgWidth:I

    if-ne v0, v2, :cond_0

    iget v0, p0, LObjects/CCCA;->oldHeight:I

    iget v2, p0, LObjects/CCCA;->hoImgHeight:I

    if-ne v0, v2, :cond_0

    iget v0, p0, LObjects/CCCA;->nWindowUpdate:I

    iget-object v2, p0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v2, v2, LApplication/CRunApp;->nWindowUpdate:I

    if-eq v0, v2, :cond_3

    .line 239
    :cond_0
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget v2, p0, LObjects/CCCA;->hoImgWidth:I

    iget v3, p0, LObjects/CCCA;->hoImgHeight:I

    invoke-virtual {v0, v2, v3}, LApplication/CRunApp;->updateWindowDimensions(II)V

    .line 240
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    invoke-virtual {v0}, LApplication/CRunApp;->updateWindowPos()V

    .line 241
    iget v0, p0, LObjects/CCCA;->hoImgWidth:I

    iget v2, p0, LObjects/CCCA;->oldWidth:I

    if-ne v0, v2, :cond_1

    iget v0, p0, LObjects/CCCA;->hoImgHeight:I

    iget v2, p0, LObjects/CCCA;->oldHeight:I

    if-eq v0, v2, :cond_2

    .line 244
    :cond_1
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget v2, p0, LObjects/CCCA;->hoImgWidth:I

    iget v3, p0, LObjects/CCCA;->hoImgHeight:I

    invoke-virtual {v0, v2, v3}, LApplication/CRunApp;->changeWindowDimensions(II)V

    .line 245
    iget v0, p0, LObjects/CCCA;->hoImgWidth:I

    iput v0, p0, LObjects/CCCA;->oldWidth:I

    .line 246
    iget v0, p0, LObjects/CCCA;->hoImgHeight:I

    iput v0, p0, LObjects/CCCA;->oldHeight:I

    .line 248
    :cond_2
    iget-object v0, p0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->nWindowUpdate:I

    iput v0, p0, LObjects/CCCA;->nWindowUpdate:I

    .line 251
    iget v0, p0, LObjects/CCCA;->hoX:I

    iput v0, p0, LObjects/CCCA;->oldX:I

    .line 252
    iget v0, p0, LObjects/CCCA;->hoY:I

    iput v0, p0, LObjects/CCCA;->oldY:I

    .line 256
    :cond_3
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    invoke-virtual {v0, v1}, LApplication/CRunApp;->playApplication(Z)Z

    move-result v0

    if-nez v0, :cond_5

    .line 258
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    invoke-virtual {v0}, LApplication/CRunApp;->endApplication()V

    const/4 v0, 0x0

    .line 259
    iput-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    .line 261
    iget v1, p0, LObjects/CCCA;->odOptions:I

    and-int/lit16 v1, v1, 0x1000

    if-eqz v1, :cond_4

    .line 263
    iget-object v1, p0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->modalSubApp:LObjects/CCCA;

    if-ne v1, p0, :cond_4

    .line 264
    iget-object v1, p0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iput-object v0, v1, LApplication/CRunApp;->modalSubApp:LObjects/CCCA;

    :cond_4
    return-void

    .line 269
    :cond_5
    iget v0, p0, LObjects/CCCA;->level:I

    iput v0, p0, LObjects/CCCA;->oldLevel:I

    .line 270
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->currentFrame:I

    iput v0, p0, LObjects/CCCA;->level:I

    goto :goto_0

    .line 297
    :cond_6
    iget-object v0, p0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iput v1, v0, LApplication/CRunApp;->nWindowUpdate:I

    iput v1, p0, LObjects/CCCA;->nWindowUpdate:I

    :goto_0
    return-void
.end method

.method public hide()V
    .locals 2

    .line 411
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 412
    iput-boolean v1, v0, LApplication/CRunApp;->bVisible:Z

    .line 413
    iput-boolean v1, p0, LObjects/CCCA;->bVisible:Z

    .line 414
    iget-object v0, p0, LObjects/CCCA;->ros:LSprites/CRSpr;

    invoke-virtual {v0}, LSprites/CRSpr;->obHide()V

    .line 415
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, LRuntime/ControlView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public init(LOI/CObjectCommon;LRunLoop/CCreateObjectInfo;)V
    .locals 2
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

    const/4 p2, 0x0

    const/4 v0, 0x1

    const/4 v1, -0x1

    .line 211
    invoke-virtual {p0, p2, p1, v0, v1}, LObjects/CCCA;->startCCA(Ljava/lang/String;LOI/CObjectCommon;ZI)V

    return-void
.end method

.method public isPaused()Z
    .locals 2

    .line 535
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 537
    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v0, :cond_0

    .line 539
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rh2PauseCompteur:I

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isVisible()Z
    .locals 1

    .line 552
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-eqz v0, :cond_0

    .line 554
    iget-boolean v0, v0, LApplication/CRunApp;->bVisible:Z

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public jumpFrame(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "frame"
        }
    .end annotation

    .line 433
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-eqz v0, :cond_0

    .line 435
    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    const/16 v0, 0x1000

    if-ge p1, v0, :cond_0

    .line 439
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    const/4 v1, 0x3

    iput-short v1, v0, LRunLoop/CRun;->rhQuit:S

    .line 440
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    const v1, 0x8000

    or-int/2addr p1, v1

    iput p1, v0, LRunLoop/CRun;->rhQuitParam:I

    :cond_0
    return-void
.end method

.method public kill(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFast"
        }
    .end annotation

    .line 345
    iget-object p1, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    .line 348
    iget p1, p1, LApplication/CRunApp;->appRunningState:I

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    const/4 v1, 0x3

    if-eq p1, v1, :cond_1

    const/4 v1, 0x4

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 366
    :cond_0
    iget-object p1, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    invoke-virtual {p1}, LApplication/CRunApp;->endFrameFadeOut()Z

    goto :goto_0

    .line 361
    :cond_1
    iget-object p1, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    invoke-virtual {p1}, LApplication/CRunApp;->endFrame()V

    goto :goto_0

    .line 352
    :cond_2
    iget-object p1, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    invoke-virtual {p1}, LApplication/CRunApp;->loopFrameFadeIn()Z

    move-result p1

    if-nez p1, :cond_3

    .line 354
    iget-object p1, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    invoke-virtual {p1}, LApplication/CRunApp;->endFrameFadeIn()Z

    .line 355
    iget-object p1, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    invoke-virtual {p1}, LApplication/CRunApp;->endFrame()V

    .line 371
    :cond_3
    :goto_0
    iget-object p1, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    invoke-virtual {p1}, LApplication/CRunApp;->endApplication()V

    .line 372
    iput-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    .line 375
    :cond_4
    iget p1, p0, LObjects/CCCA;->odOptions:I

    and-int/lit16 p1, p1, 0x1000

    if-eqz p1, :cond_5

    .line 377
    iget-object p1, p0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->modalSubApp:LObjects/CCCA;

    if-ne p1, p0, :cond_5

    .line 378
    iget-object p1, p0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iput-object v0, p1, LApplication/CRunApp;->modalSubApp:LObjects/CCCA;

    :cond_5
    return-void
.end method

.method public nextFrame()V
    .locals 2

    .line 448
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-eqz v0, :cond_0

    .line 450
    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v0, :cond_0

    .line 452
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    const/4 v1, 0x1

    iput-short v1, v0, LRunLoop/CRun;->rhQuit:S

    :cond_0
    return-void
.end method

.method public pause()V
    .locals 1

    .line 481
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-eqz v0, :cond_0

    .line 483
    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v0, :cond_0

    .line 485
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    invoke-virtual {v0}, LRunLoop/CRun;->pause()V

    :cond_0
    return-void
.end method

.method public previousFrame()V
    .locals 2

    .line 459
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-eqz v0, :cond_0

    .line 461
    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v0, :cond_0

    .line 463
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    const/4 v1, 0x2

    iput-short v1, v0, LRunLoop/CRun;->rhQuit:S

    :cond_0
    return-void
.end method

.method public reinitDisplay()V
    .locals 5

    .line 327
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-eqz v0, :cond_1

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v0, :cond_1

    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhNObjects:I

    if-eqz v0, :cond_1

    .line 329
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhNObjects:I

    .line 330
    iget-object v1, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    if-eqz v4, :cond_0

    .line 332
    invoke-virtual {v4}, LObjects/CObject;->reinitDisplay()V

    add-int/lit8 v0, v0, -0x1

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public restartApp()V
    .locals 4

    .line 385
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-eqz v0, :cond_1

    .line 387
    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v0, :cond_0

    .line 389
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    const/4 v1, 0x4

    iput-short v1, v0, LRunLoop/CRun;->rhQuit:S

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 392
    invoke-virtual {p0, v0}, LObjects/CCCA;->kill(Z)V

    :cond_1
    const/4 v0, 0x0

    .line 394
    iget-object v1, p0, LObjects/CCCA;->hoCommon:LOI/CObjectCommon;

    const/4 v2, 0x0

    const/4 v3, -0x1

    invoke-virtual {p0, v0, v1, v2, v3}, LObjects/CCCA;->startCCA(Ljava/lang/String;LOI/CObjectCommon;ZI)V

    return-void
.end method

.method public restartFrame()V
    .locals 2

    .line 470
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-eqz v0, :cond_0

    .line 472
    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v0, :cond_0

    .line 474
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    const/16 v1, 0x65

    iput-short v1, v0, LRunLoop/CRun;->rhQuit:S

    :cond_0
    return-void
.end method

.method public resume()V
    .locals 1

    .line 492
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-eqz v0, :cond_0

    .line 494
    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v0, :cond_0

    .line 496
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    invoke-virtual {v0}, LRunLoop/CRun;->resume()V

    :cond_0
    return-void
.end method

.method setCCJ(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "filename"
        }
    .end annotation

    .line 218
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".ccn"

    .line 219
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x3

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "ccj"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public setDockedPosition()V
    .locals 1

    .line 303
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-eqz v0, :cond_0

    .line 305
    iget v0, v0, LApplication/CRunApp;->parentOptions:I

    :cond_0
    return-void
.end method

.method public setGlobalString(ILjava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "number",
            "value"
        }
    .end annotation

    .line 527
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-eqz v0, :cond_0

    .line 529
    invoke-virtual {v0, p1, p2}, LApplication/CRunApp;->setGlobalStringAt(ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setGlobalValue(ILExpressions/CValue;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "number",
            "value"
        }
    .end annotation

    .line 503
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-eqz v0, :cond_0

    .line 505
    invoke-virtual {v0, p1, p2}, LApplication/CRunApp;->setGlobalValueAt(ILExpressions/CValue;)V

    :cond_0
    return-void
.end method

.method public setHeight(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "height"
        }
    .end annotation

    .line 519
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-eqz v0, :cond_0

    .line 521
    iput p1, p0, LObjects/CCCA;->hoImgHeight:I

    :cond_0
    return-void
.end method

.method public setWidth(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "width"
        }
    .end annotation

    .line 511
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-eqz v0, :cond_0

    .line 513
    iput p1, p0, LObjects/CCCA;->hoImgWidth:I

    :cond_0
    return-void
.end method

.method public show()V
    .locals 2

    .line 422
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 423
    iput-boolean v1, v0, LApplication/CRunApp;->bVisible:Z

    .line 424
    iput-boolean v1, p0, LObjects/CCCA;->bVisible:Z

    .line 425
    iget-object v0, p0, LObjects/CCCA;->ros:LSprites/CRSpr;

    invoke-virtual {v0}, LSprites/CRSpr;->obShow()V

    .line 426
    iget-object v0, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LRuntime/ControlView;->setVisibility(I)V

    :cond_0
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

    .line 665
    invoke-virtual {p0}, LObjects/CCCA;->draw()V

    return-void
.end method

.method public spriteGetMask()LSprites/CMask;
    .locals 1

    const/4 v0, 0x0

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

.method startCCA(Ljava/lang/String;LOI/CObjectCommon;ZI)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "filename",
            "ocPtr",
            "bInit",
            "nStartFrame"
        }
    .end annotation

    const-string v0, "Start subapp"

    .line 89
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 91
    iget-object v0, p2, LOI/CObjectCommon;->ocObject:LOI/CDefObject;

    check-cast v0, LOI/CDefCCA;

    .line 93
    iget v1, v0, LOI/CDefCCA;->odCx:I

    iput v1, p0, LObjects/CCCA;->hoImgWidth:I

    .line 94
    iget v1, v0, LOI/CDefCCA;->odCy:I

    iput v1, p0, LObjects/CCCA;->hoImgHeight:I

    .line 95
    iget v1, v0, LOI/CDefCCA;->odOptions:I

    iput v1, p0, LObjects/CCCA;->odOptions:I

    and-int/lit8 v2, v1, 0x10

    if-eqz v2, :cond_0

    const/high16 v2, 0x10000

    or-int/2addr v1, v2

    .line 102
    iput v1, p0, LObjects/CCCA;->odOptions:I

    :cond_0
    const/4 v1, 0x1

    if-ne p3, v1, :cond_1

    .line 106
    iget p3, p0, LObjects/CCCA;->odOptions:I

    and-int/lit8 p3, p3, 0x20

    if-eqz p3, :cond_1

    .line 108
    iget-object p3, p0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p3, p3, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    if-eqz p3, :cond_1

    .line 110
    iget p3, p0, LObjects/CCCA;->hoX:I

    iget-object v2, p0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowX:I

    add-int/2addr p3, v2

    iput p3, p0, LObjects/CCCA;->hoX:I

    .line 111
    iget p3, p0, LObjects/CCCA;->hoY:I

    iget-object v2, p0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowY:I

    add-int/2addr p3, v2

    iput p3, p0, LObjects/CCCA;->hoY:I

    :cond_1
    const/4 p3, 0x0

    const/4 v2, -0x1

    if-ne p4, v2, :cond_3

    .line 119
    iget p4, p0, LObjects/CCCA;->odOptions:I

    and-int/lit16 p4, p4, 0x4000

    if-eqz p4, :cond_2

    .line 121
    iget-short p4, v0, LOI/CDefCCA;->odNStartFrame:S

    goto :goto_0

    :cond_2
    const/4 p4, 0x0

    :cond_3
    :goto_0
    if-nez p1, :cond_4

    .line 128
    iget-object p1, v0, LOI/CDefCCA;->odName:Ljava/lang/String;

    .line 131
    :cond_4
    invoke-virtual {p0, p1}, LObjects/CCCA;->setCCJ(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_5

    if-eqz p1, :cond_8

    .line 132
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_8

    .line 134
    :cond_5
    iget v0, p0, LObjects/CCCA;->odOptions:I

    and-int/lit16 v0, v0, 0x4000

    if-nez v0, :cond_6

    return-void

    .line 139
    :cond_6
    iget-object v0, p0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaNbFrames:I

    if-lt p4, v0, :cond_7

    return-void

    .line 143
    :cond_7
    iget-object v0, p0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->currentFrame:I

    if-ne p4, v0, :cond_8

    return-void

    .line 149
    :cond_8
    iput-boolean v1, p0, LObjects/CCCA;->bVisible:Z

    .line 151
    iget v0, p0, LObjects/CCCA;->odOptions:I

    const v3, -0x4000001

    and-int/2addr v0, v3

    iput v0, p0, LObjects/CCCA;->odOptions:I

    .line 152
    iget-short p2, p2, LOI/CObjectCommon;->ocFlags2:S

    and-int/lit8 p2, p2, 0x8

    if-nez p2, :cond_9

    .line 154
    iget p2, p0, LObjects/CCCA;->odOptions:I

    const/high16 v0, 0x4000000

    or-int/2addr p2, v0

    iput p2, p0, LObjects/CCCA;->odOptions:I

    .line 155
    iput-boolean p3, p0, LObjects/CCCA;->bVisible:Z

    .line 158
    :cond_9
    iget p2, p0, LObjects/CCCA;->odOptions:I

    and-int/lit16 p2, p2, 0x1000

    if-eqz p2, :cond_a

    .line 160
    iget-object p2, p0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p2, p2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object p2, p2, LApplication/CRunApp;->modalSubApp:LObjects/CCCA;

    if-nez p2, :cond_a

    .line 161
    iget-object p2, p0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p2, p2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iput-object p0, p2, LApplication/CRunApp;->modalSubApp:LObjects/CCCA;

    .line 164
    :cond_a
    new-instance p2, LApplication/CRunApp;

    invoke-direct {p2}, LApplication/CRunApp;-><init>()V

    iput-object p2, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    .line 165
    iget-object p3, p0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p3, p3, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v0, p0, LObjects/CCCA;->odOptions:I

    invoke-virtual {p2, p3, p4, v0, p0}, LApplication/CRunApp;->setParentApp(LApplication/CRunApp;IILObjects/CCCA;)V

    .line 166
    iget-object p2, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    invoke-virtual {p2}, LApplication/CRunApp;->createControlView()V

    .line 168
    iget-object p2, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget-object p3, p0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p3, p3, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-short p3, p3, LApplication/CRunApp;->gaFlags:S

    iput-short p3, p2, LApplication/CRunApp;->gaFlags:S

    .line 169
    iget-object p2, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget-object p3, p0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget-object p3, p3, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-short p3, p3, LApplication/CRunApp;->gaNewFlags:S

    iput-short p3, p2, LApplication/CRunApp;->gaNewFlags:S

    .line 171
    iget-object p2, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget p3, p0, LObjects/CCCA;->hoImgWidth:I

    iput p3, p2, LApplication/CRunApp;->gaCxWin:I

    .line 172
    iget-object p2, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget p3, p0, LObjects/CCCA;->hoImgHeight:I

    iput p3, p2, LApplication/CRunApp;->gaCyWin:I

    .line 174
    iget-object p2, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    iget p3, p0, LObjects/CCCA;->hoImgWidth:I

    iget p4, p0, LObjects/CCCA;->hoImgHeight:I

    invoke-virtual {p2, p3, p4}, LApplication/CRunApp;->updateWindowDimensions(II)V

    .line 176
    iget p2, p0, LObjects/CCCA;->hoX:I

    iput p2, p0, LObjects/CCCA;->oldX:I

    .line 177
    iget p2, p0, LObjects/CCCA;->hoY:I

    iput p2, p0, LObjects/CCCA;->oldY:I

    .line 178
    iput v2, p0, LObjects/CCCA;->oldWidth:I

    .line 179
    iput v2, p0, LObjects/CCCA;->oldHeight:I

    .line 183
    iget p2, p0, LObjects/CCCA;->odOptions:I

    and-int/lit16 p2, p2, 0x4000

    const/4 p3, 0x0

    if-nez p2, :cond_b

    .line 185
    iget-object p2, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    invoke-virtual {p2, p1}, LApplication/CRunApp;->load(Ljava/lang/String;)Z

    goto :goto_1

    .line 189
    :cond_b
    iget-object p1, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    invoke-virtual {p1, p3}, LApplication/CRunApp;->load(Ljava/lang/String;)Z

    .line 192
    :goto_1
    iget-object p1, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    invoke-virtual {p1}, LApplication/CRunApp;->startApplication()Z

    move-result p1

    if-nez p1, :cond_c

    .line 194
    iget-object p1, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    invoke-virtual {p1}, LApplication/CRunApp;->endApplication()V

    .line 195
    iput-object p3, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    return-void

    .line 198
    :cond_c
    iget-object p1, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    invoke-virtual {p1, v1}, LApplication/CRunApp;->playApplication(Z)Z

    move-result p1

    if-nez p1, :cond_d

    .line 200
    iget-object p1, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    invoke-virtual {p1}, LApplication/CRunApp;->endApplication()V

    .line 201
    iput-object p3, p0, LObjects/CCCA;->subApp:LApplication/CRunApp;

    :cond_d
    return-void
.end method
