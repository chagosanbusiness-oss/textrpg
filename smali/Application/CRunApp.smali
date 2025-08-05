.class public LApplication/CRunApp;
.super Ljava/lang/Object;
.source "CRunApp.java"

# interfaces
.implements LRuntime/ITouchAware;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LApplication/CRunApp$FileRetrievedHandler;,
        LApplication/CRunApp$HFile;,
        LApplication/CRunApp$MenuEntry;
    }
.end annotation


# static fields
.field public static final AH2OPT2_ANDROID_ENABLELOADONCALL:I = 0x1

.field public static final AH2OPT_ANTIALIASED:I = 0x1000

.field public static final AH2OPT_AUTOEND:I = 0x400

.field public static final AH2OPT_CRASHREPORTING:I = 0x2000

.field public static final AH2OPT_DESTROYIFNOINACTIVATE:I = 0x4000000

.field public static final AH2OPT_DISABLEBACKBUTTON:I = 0x800

.field public static final AH2OPT_ENABLEAD:I = 0x100

.field public static final AH2OPT_GLOBALREFRESH:I = 0x8

.field public static final AH2OPT_KEEPSCREENRATIO:I = 0x1

.field public static final AH2OPT_KEYBOVERAPPWINDOW:I = 0x200000

.field public static final AH2OPT_OPENGL1:I = 0x10000

.field public static final AH2OPT_OPENGL30:I = 0x20000

.field public static final AH2OPT_OPENGL31:I = 0x40000

.field public static final AH2OPT_REQUIREGPU:I = 0x4000

.field public static final AH2OPT_STATUSLINE:I = 0x40

.field public static final AH2OPT_SYSTEMFONT:I = 0x80000

.field public static final ARF_INGAMELOOP:S = 0x4s

.field public static final CTRLTYPE_JOY1:S = 0x1s

.field public static final CTRLTYPE_JOY2:S = 0x2s

.field public static final CTRLTYPE_JOY3:S = 0x3s

.field public static final CTRLTYPE_JOY4:S = 0x4s

.field public static final CTRLTYPE_KEYBOARD:S = 0x5s

.field public static final CTRLTYPE_MOUSE:S = 0x0s

.field public static final DISPLAY_APPLET:I = 0x4

.field public static final DISPLAY_FULLSCREEN:I = 0x2

.field public static final DISPLAY_PANEL:I = 0x3

.field public static final DISPLAY_SWING:I = 0x1

.field public static final DISPLAY_WINDOW:I = 0x0

.field public static final DOUBLECLICKTIME:I = 0xc8

.field public static final FILEINFO_APPNAME:I = 0x4

.field public static final FILEINFO_DIR:I = 0x1

.field public static final FILEINFO_DRIVE:I = 0x0

.field public static final FILEINFO_PATH:I = 0x3

.field public static final FILEINFO_TEMPPATH:I = 0x2

.field public static final GANF_DISABLE_CLOSE:S = 0x200s

.field public static final GANF_DONOTCENTERFRAME:S = 0x80s

.field public static final GANF_HIDDENATSTART:S = 0x400s

.field public static final GANF_MDI:S = 0x4000s

.field public static final GANF_NOTHICKFRAME:S = 0x40s

.field public static final GANF_RUNFRAME:S = 0x4s

.field public static final GANF_SAMPLESEVENIFNOTFOCUS:S = 0x8s

.field public static final GANF_SAMPLESOVERFRAMES:S = 0x1s

.field public static final GAOF_JAVAAPPLET:S = 0x2000s

.field public static final GAOF_JAVASWING:S = 0x1000s

.field public static final GA_FULLSCREENATSTART:S = 0x800s

.field public static final GA_MAXIMISE:S = 0x200s

.field public static final GA_MENUBAR:S = 0x100s

.field public static final GA_MENUHIDDEN:S = 0x80s

.field public static final GA_MIX:S = 0x400s

.field public static final GA_NOHEADING:S = 0x2s

.field public static final GA_SPEEDINDEPENDANT:S = 0x8s

.field public static final GA_STRETCH:S = 0x10s

.field public static final MAX_KEY:S = 0x8s

.field public static final MAX_PLAYER:S = 0x4s

.field public static final RUNTIME_CM:I = 0x1

.field public static final RUNTIME_VERSION:S = 0x302s

.field public static final SL_ENDFRAME:S = 0x5s

.field public static final SL_FRAMEFADEINLOOP:S = 0x2s

.field public static final SL_FRAMEFADEOUTLOOP:S = 0x4s

.field public static final SL_FRAMELOOP:S = 0x3s

.field public static final SL_QUIT:S = 0x6s

.field public static final SL_RESTART:S = 0x0s

.field public static final SL_STARTFRAME:S = 0x1s

.field public static final VIEWMODE_ADJUSTWINDOW:S = 0x1s

.field public static final VIEWMODE_CENTER:S = 0x0s

.field public static final VIEWMODE_FITINSIDE_ADJUSTWINDOW:S = 0x3s

.field public static final VIEWMODE_FITINSIDE_BORDERS:S = 0x2s

.field public static final VIEWMODE_FITOUTSIDE:S = 0x4s

.field public static final VIEWMODE_SQUARE:S = 0x6s

.field public static final VIEWMODE_SQUARE_ADJUSTWINDOW:S = 0x7s

.field public static final VIEWMODE_STRETCH:S = 0x5s


# instance fields
.field private Clipboard:Landroid/content/ClipboardManager;

.field public OIList:LOI/COIList;

.field public absoluteX:I

.field public absoluteY:I

.field public adGO:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "LRunLoop/CSaveGlobal;",
            ">;"
        }
    .end annotation
.end field

.field public androidMenu:[LApplication/CRunApp$MenuEntry;

.field public androidObjects:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "LExtensions/CRunAndroid;",
            ">;"
        }
    .end annotation
.end field

.field public appName:Ljava/lang/String;

.field public appRunFlags:S

.field public appRunningState:I

.field public bUnicode:Z

.field public bVisible:Z

.field public bZoom:Z

.field public codePage:I

.field public container:LObjects/CCCA;

.field public controlView:LRuntime/ControlView;

.field public counter:I

.field public currentFrame:I

.field public cx:I

.field public cy:I

.field doubleClickTimer:J

.field public effectBank:LBanks/CEffectBank;

.field public embeddedFiles:[LApplication/CEmbeddedFile;

.field public extLoader:LExtensions/CExtLoader;

.field public extensionStorage:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "LExtensions/CExtStorage;",
            ">;"
        }
    .end annotation
.end field

.field public file:LServices/CFile;

.field public firetvObjects:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "LExtensions/CRunFIRETV;",
            ">;"
        }
    .end annotation
.end field

.field public firstMask:LSprites/CMask;

.field public fontBank:LBanks/CFontBank;

.field public frame:LApplication/CRunFrame;

.field public frameHandleToIndex:[S

.field public frameMaxHandle:S

.field public frameMaxIndex:I

.field public frameOffset:I

.field public frameOffsets:[J

.field public gStrings:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public gValues:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "LExpressions/CValue;",
            ">;"
        }
    .end annotation
.end field

.field public gaAppBorderColour:I

.field public gaBorderColour:I

.field public gaCxWin:I

.field public gaCyWin:I

.field public gaFlags:S

.field public gaFrameRate:I

.field public gaLivesInit:I

.field public gaMDIWindowMenu:B

.field public gaMode:S

.field public gaNbFrames:I

.field public gaNewFlags:S

.field public gaOtherFlags:S

.field public gaScoreInit:I

.field public globalStringsInit:[Ljava/lang/String;

.field public globalValuesInit:[I

.field public globalValuesInitTypes:[B

.field public hdr2Options:I

.field public hdr2Options2:I

.field public heightSetting:I

.field public imageBank:LBanks/CImageBank;

.field public imageShapes:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "LBanks/CImageShape;",
            ">;"
        }
    .end annotation
.end field

.field init:Z

.field public joystick:LApplication/CJoystick;

.field public joystickAcc:LApplication/CJoystickAcc;

.field public keyBuffer:[B

.field public keyGame:I

.field public lives:[I

.field public m_bLoading:Z

.field public modalSubApp:LObjects/CCCA;

.field public mouseTime:J

.field public mouseX:I

.field public mouseY:I

.field public musicBank:LBanks/CMusicBank;

.field public musicPlayer:LApplication/CMusicPlayer;

.field public nGlobalStringsInit:S

.field public nGlobalValuesInit:S

.field public nWindowUpdate:I

.field public nextFrame:I

.field public nexustvObjects:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "LExtensions/CRunNEXUSTV;",
            ">;"
        }
    .end annotation
.end field

.field public ouyaObjects:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "LExtensions/CRunOUYA;",
            ">;"
        }
    .end annotation
.end field

.field public pLoadFilename:Ljava/lang/String;

.field public parentApp:LApplication/CRunApp;

.field public parentOptions:I

.field public pcCtrlKeys:[[I

.field public pcCtrlType:[S

.field public playerNames:[Ljava/lang/String;

.field quit:Z

.field public refTime:J

.field public run:LRunLoop/CRun;

.field public scAngle:F

.field public scScale:F

.field public scScaleX:F

.field public scScaleY:F

.field public scXDest:I

.field public scXSpot:I

.field public scYDest:I

.field public scYSpot:I

.field public scores:[I

.field public secondMask:LSprites/CMask;

.field public soundBank:LBanks/CSoundBank;

.field public soundPlayer:LApplication/CSoundPlayer;

.field public startFrame:I

.field surfaceEnabled:Z

.field public tempGValue:LExpressions/CValue;

.field public thread:Ljava/lang/Thread;

.field public threadNeedsStarting:Z

.field public touchCount:I

.field private touchID:I

.field public transitionManager:LTransitions/CTransitionManager;

.field public viewMode:S

.field public widthSetting:I

.field public xOffset:I

.field public yOffset:I


# direct methods
.method public constructor <init>()V
    .locals 5

    .line 311
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 182
    iput-object v0, p0, LApplication/CRunApp;->androidObjects:Ljava/util/Set;

    .line 183
    iput-object v0, p0, LApplication/CRunApp;->ouyaObjects:Ljava/util/Set;

    .line 184
    iput-object v0, p0, LApplication/CRunApp;->firetvObjects:Ljava/util/Set;

    .line 185
    iput-object v0, p0, LApplication/CRunApp;->nexustvObjects:Ljava/util/Set;

    .line 187
    iput-object v0, p0, LApplication/CRunApp;->modalSubApp:LObjects/CCCA;

    const/4 v1, 0x0

    .line 201
    iput v1, p0, LApplication/CRunApp;->counter:I

    .line 204
    iput v1, p0, LApplication/CRunApp;->frameMaxIndex:I

    .line 226
    iput v1, p0, LApplication/CRunApp;->startFrame:I

    .line 229
    iput-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    .line 230
    iput-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    .line 231
    iput-object v0, p0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    .line 234
    iput-object v0, p0, LApplication/CRunApp;->run:LRunLoop/CRun;

    const/4 v2, 0x4

    new-array v2, v2, [S

    .line 249
    iput-object v2, p0, LApplication/CRunApp;->pcCtrlType:[S

    const/4 v2, 0x2

    new-array v2, v2, [I

    .line 250
    fill-array-data v2, :array_0

    const-class v3, I

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[I

    iput-object v2, p0, LApplication/CRunApp;->pcCtrlKeys:[[I

    .line 257
    sget v2, LApplication/CKeyConvert;->MAX_VK:I

    new-array v2, v2, [B

    iput-object v2, p0, LApplication/CRunApp;->keyBuffer:[B

    .line 259
    iput-short v1, p0, LApplication/CRunApp;->appRunFlags:S

    .line 260
    iput-object v0, p0, LApplication/CRunApp;->adGO:Ljava/util/ArrayList;

    .line 261
    iput-boolean v1, p0, LApplication/CRunApp;->quit:Z

    .line 262
    iput-object v0, p0, LApplication/CRunApp;->extLoader:LExtensions/CExtLoader;

    .line 263
    iput-boolean v1, p0, LApplication/CRunApp;->m_bLoading:Z

    const/4 v2, 0x1

    .line 264
    iput-boolean v2, p0, LApplication/CRunApp;->bVisible:Z

    .line 265
    iput v1, p0, LApplication/CRunApp;->xOffset:I

    .line 266
    iput v1, p0, LApplication/CRunApp;->yOffset:I

    .line 267
    iput v1, p0, LApplication/CRunApp;->frameOffset:I

    .line 268
    iput-object v0, p0, LApplication/CRunApp;->pLoadFilename:Ljava/lang/String;

    .line 269
    iput-object v0, p0, LApplication/CRunApp;->extensionStorage:Ljava/util/ArrayList;

    .line 270
    iput-object v0, p0, LApplication/CRunApp;->embeddedFiles:[LApplication/CEmbeddedFile;

    .line 271
    iput-object v0, p0, LApplication/CRunApp;->transitionManager:LTransitions/CTransitionManager;

    .line 272
    iput v1, p0, LApplication/CRunApp;->hdr2Options:I

    .line 273
    iput v1, p0, LApplication/CRunApp;->hdr2Options2:I

    const-wide/16 v3, 0x0

    .line 274
    iput-wide v3, p0, LApplication/CRunApp;->mouseTime:J

    .line 275
    iput-boolean v1, p0, LApplication/CRunApp;->bUnicode:Z

    .line 276
    iput-object v0, p0, LApplication/CRunApp;->container:LObjects/CCCA;

    .line 279
    iput-wide v3, p0, LApplication/CRunApp;->doubleClickTimer:J

    .line 329
    iput v1, p0, LApplication/CRunApp;->nWindowUpdate:I

    .line 391
    iput-boolean v2, p0, LApplication/CRunApp;->init:Z

    .line 2185
    iput v1, p0, LApplication/CRunApp;->touchCount:I

    const/4 v1, -0x1

    .line 2186
    iput v1, p0, LApplication/CRunApp;->touchID:I

    .line 2319
    iput-object v0, p0, LApplication/CRunApp;->Clipboard:Landroid/content/ClipboardManager;

    .line 312
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, LApplication/CRunApp;->androidObjects:Ljava/util/Set;

    .line 313
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, LApplication/CRunApp;->ouyaObjects:Ljava/util/Set;

    .line 314
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, LApplication/CRunApp;->firetvObjects:Ljava/util/Set;

    .line 315
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, LApplication/CRunApp;->nexustvObjects:Ljava/util/Set;

    .line 316
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LApplication/CRunApp;->imageShapes:Ljava/util/ArrayList;

    .line 318
    iput-boolean v2, p0, LApplication/CRunApp;->surfaceEnabled:Z

    return-void

    :array_0
    .array-data 4
        0x4
        0x8
    .end array-data
.end method

.method private loadImageShapes(LServices/CFile;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "f"
        }
    .end annotation

    .line 2354
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 2358
    new-instance v2, LBanks/CImageShape;

    invoke-direct {v2}, LBanks/CImageShape;-><init>()V

    .line 2359
    invoke-virtual {v2, p1}, LBanks/CImageShape;->load(LServices/CFile;)V

    .line 2360
    iget-object v3, p0, LApplication/CRunApp;->imageShapes:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2362
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Number of shapes: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public HCellToNCell(S)S
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hCell"
        }
    .end annotation

    .line 1805
    iget-object v0, p0, LApplication/CRunApp;->frameHandleToIndex:[S

    const/4 v1, -0x1

    if-eqz v0, :cond_1

    if-eq p1, v1, :cond_1

    iget-short v2, p0, LApplication/CRunApp;->frameMaxHandle:S

    if-lt p1, v2, :cond_0

    goto :goto_0

    .line 1809
    :cond_0
    aget-short p1, v0, p1

    return p1

    :cond_1
    :goto_0
    return v1
.end method

.method public LoadGlobalOIEffects()V
    .locals 0

    return-void
.end method

.method public centerDisplay()V
    .locals 3

    .line 727
    iget-short v0, p0, LApplication/CRunApp;->gaNewFlags:S

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 729
    iput v0, p0, LApplication/CRunApp;->xOffset:I

    .line 730
    iput v0, p0, LApplication/CRunApp;->yOffset:I

    goto :goto_0

    .line 734
    :cond_0
    iget v0, p0, LApplication/CRunApp;->widthSetting:I

    iget-object v1, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->leWidth:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 735
    iget v1, p0, LApplication/CRunApp;->heightSetting:I

    iget-object v2, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v2, v2, LApplication/CRunFrame;->leHeight:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 737
    iget v2, p0, LApplication/CRunApp;->widthSetting:I

    div-int/lit8 v2, v2, 0x2

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v2, v0

    iput v2, p0, LApplication/CRunApp;->xOffset:I

    .line 738
    iget v0, p0, LApplication/CRunApp;->heightSetting:I

    div-int/lit8 v0, v0, 0x2

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    iput v0, p0, LApplication/CRunApp;->yOffset:I

    :goto_0
    return-void
.end method

.method public changeWindowDimensions(II)V
    .locals 1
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

    if-ltz p1, :cond_0

    .line 915
    iput p1, p0, LApplication/CRunApp;->gaCxWin:I

    :cond_0
    if-lez p2, :cond_1

    .line 917
    iput p2, p0, LApplication/CRunApp;->gaCyWin:I

    .line 918
    :cond_1
    iget-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    if-eqz v0, :cond_4

    if-lez p1, :cond_2

    .line 922
    iput p1, v0, LApplication/CRunFrame;->leEditWinWidth:I

    .line 923
    iget-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iput p1, v0, LApplication/CRunFrame;->leWidth:I

    .line 924
    iget-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->leVirtualRect:LServices/CRect;

    iput p1, v0, LServices/CRect;->right:I

    :cond_2
    if-lez p2, :cond_3

    .line 928
    iget-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iput p2, v0, LApplication/CRunFrame;->leEditWinHeight:I

    .line 929
    iget-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iput p2, v0, LApplication/CRunFrame;->leHeight:I

    .line 930
    iget-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->leVirtualRect:LServices/CRect;

    iput p2, v0, LServices/CRect;->bottom:I

    .line 933
    :cond_3
    iget-object v0, p0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v0, :cond_4

    .line 934
    invoke-virtual {v0, p1, p2}, LRunLoop/CRun;->updateFrameDimensions(II)V

    :cond_4
    return-void
.end method

.method public checkGlobalString(I)Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1646
    invoke-virtual {p0}, LApplication/CRunApp;->getGlobalStrings()Ljava/util/ArrayList;

    move-result-object v0

    if-ltz p1, :cond_2

    const/16 v1, 0x3e8

    if-le p1, v1, :cond_0

    goto :goto_1

    .line 1652
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt p1, v1, :cond_1

    .line 1655
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->ensureCapacity(I)V

    :goto_0
    if-gt v1, p1, :cond_1

    const-string v2, ""

    .line 1660
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public checkGlobalValue(I)Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ArrayList<",
            "LExpressions/CValue;",
            ">;"
        }
    .end annotation

    .line 1596
    invoke-virtual {p0}, LApplication/CRunApp;->getGlobalValues()Ljava/util/ArrayList;

    move-result-object v0

    if-ltz p1, :cond_2

    const/16 v1, 0x3e8

    if-le p1, v1, :cond_0

    goto :goto_1

    .line 1602
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt p1, v1, :cond_1

    .line 1605
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->ensureCapacity(I)V

    :goto_0
    if-gt v1, p1, :cond_1

    .line 1609
    new-instance v2, LExpressions/CValue;

    invoke-direct {v2}, LExpressions/CValue;-><init>()V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public clipboard()Ljava/lang/String;
    .locals 3

    .line 2337
    iget-object v0, p0, LApplication/CRunApp;->Clipboard:Landroid/content/ClipboardManager;

    if-nez v0, :cond_0

    .line 2338
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "clipboard"

    .line 2339
    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    iput-object v0, p0, LApplication/CRunApp;->Clipboard:Landroid/content/ClipboardManager;

    .line 2341
    :cond_0
    iget-object v0, p0, LApplication/CRunApp;->Clipboard:Landroid/content/ClipboardManager;

    if-eqz v0, :cond_1

    .line 2342
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2343
    iget-object v0, p0, LApplication/CRunApp;->Clipboard:Landroid/content/ClipboardManager;

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClipDescription()Landroid/content/ClipDescription;

    move-result-object v0

    .line 2344
    iget-object v1, p0, LApplication/CRunApp;->Clipboard:Landroid/content/ClipboardManager;

    invoke-virtual {v1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    const-string v2, "text/plain"

    .line 2345
    invoke-virtual {v0, v2}, Landroid/content/ClipDescription;->hasMimeType(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 2346
    invoke-virtual {v1, v0}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method public clipboard(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "s"
        }
    .end annotation

    .line 2323
    iget-object v0, p0, LApplication/CRunApp;->Clipboard:Landroid/content/ClipboardManager;

    if-nez v0, :cond_0

    .line 2324
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "clipboard"

    .line 2325
    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    iput-object v0, p0, LApplication/CRunApp;->Clipboard:Landroid/content/ClipboardManager;

    .line 2328
    :cond_0
    iget-object v0, p0, LApplication/CRunApp;->Clipboard:Landroid/content/ClipboardManager;

    if-eqz v0, :cond_1

    const-string v0, "clip_text"

    .line 2329
    invoke-static {v0, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    .line 2330
    iget-object v0, p0, LApplication/CRunApp;->Clipboard:Landroid/content/ClipboardManager;

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    :cond_1
    return-void
.end method

.method public createControlView()V
    .locals 2

    .line 323
    new-instance v0, LRuntime/ControlView;

    invoke-direct {v0, p0}, LRuntime/ControlView;-><init>(LApplication/CRunApp;)V

    iput-object v0, p0, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    .line 325
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->mainView:LRuntime/MainView;

    iget-object v1, p0, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    invoke-virtual {v0, v1}, LRuntime/MainView;->addView(Landroid/view/View;)V

    .line 326
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->mainView:LRuntime/MainView;

    iget-object v1, p0, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    invoke-virtual {v0, v1}, LRuntime/MainView;->bringChildToFront(Landroid/view/View;)V

    return-void
.end method

.method public createJoystick(ZI)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "bCreate",
            "flags"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 2276
    iget-object p1, p0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    if-nez p1, :cond_0

    .line 2278
    new-instance p1, LApplication/CJoystick;

    invoke-direct {p1, p0, p2}, LApplication/CJoystick;-><init>(LApplication/CRunApp;I)V

    iput-object p1, p0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    .line 2279
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->touchManager:LRuntime/CTouchManager;

    iget-object v0, p0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    invoke-virtual {p1, v0}, LRuntime/CTouchManager;->addTouchAware(LRuntime/ITouchAware;)V

    .line 2282
    :cond_0
    iget-object p1, p0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    invoke-virtual {p1, p2}, LApplication/CJoystick;->reset(I)V

    goto :goto_0

    .line 2286
    :cond_1
    iget-object p1, p0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    if-eqz p1, :cond_2

    .line 2288
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->touchManager:LRuntime/CTouchManager;

    iget-object p2, p0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    invoke-virtual {p1, p2}, LRuntime/CTouchManager;->removeTouchAware(LRuntime/ITouchAware;)V

    const/4 p1, 0x0

    .line 2289
    iput-object p1, p0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    :cond_2
    :goto_0
    return-void
.end method

.method public createJoystickAcc(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bCreate"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 2298
    iget-object p1, p0, LApplication/CRunApp;->joystickAcc:LApplication/CJoystickAcc;

    if-nez p1, :cond_1

    .line 2299
    new-instance p1, LApplication/CJoystickAcc;

    invoke-direct {p1, p0}, LApplication/CJoystickAcc;-><init>(LApplication/CRunApp;)V

    iput-object p1, p0, LApplication/CRunApp;->joystickAcc:LApplication/CJoystickAcc;

    goto :goto_0

    .line 2303
    :cond_0
    iget-object p1, p0, LApplication/CRunApp;->joystickAcc:LApplication/CJoystickAcc;

    if-eqz p1, :cond_1

    .line 2305
    invoke-virtual {p1}, LApplication/CJoystickAcc;->deactivate()V

    const/4 p1, 0x0

    .line 2306
    iput-object p1, p0, LApplication/CRunApp;->joystickAcc:LApplication/CJoystickAcc;

    :cond_1
    :goto_0
    return-void
.end method

.method public destroyJoystick()V
    .locals 1

    const/4 v0, 0x0

    .line 2313
    iput-object v0, p0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    .line 2314
    iput-object v0, p0, LApplication/CRunApp;->joystickAcc:LApplication/CJoystickAcc;

    return-void
.end method

.method public endApplication()V
    .locals 1

    const-string v0, "CRunApp/removeTouchAware"

    .line 895
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 896
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->touchManager:LRuntime/CTouchManager;

    invoke-virtual {v0, p0}, LRuntime/CTouchManager;->removeTouchAware(LRuntime/ITouchAware;)V

    .line 899
    iget-object v0, p0, LApplication/CRunApp;->soundPlayer:LApplication/CSoundPlayer;

    invoke-virtual {v0}, LApplication/CSoundPlayer;->stopAllSounds()V

    .line 900
    iget-object v0, p0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    if-nez v0, :cond_0

    .line 901
    iget-object v0, p0, LApplication/CRunApp;->soundPlayer:LApplication/CSoundPlayer;

    iget-object v0, v0, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    invoke-virtual {v0}, LBanks/SoundPoolSound;->release()V

    .line 902
    iget-object v0, p0, LApplication/CRunApp;->soundPlayer:LApplication/CSoundPlayer;

    invoke-virtual {v0}, LApplication/CSoundPlayer;->release()V

    .line 904
    :cond_0
    iget-object v0, p0, LApplication/CRunApp;->musicPlayer:LApplication/CMusicPlayer;

    invoke-virtual {v0}, LApplication/CMusicPlayer;->stopAllMusics()V

    .line 905
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    if-eqz v0, :cond_1

    .line 907
    invoke-virtual {v0}, LServices/CFile;->close()V

    const/4 v0, 0x0

    .line 908
    iput-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    :cond_1
    return-void
.end method

.method public endFrame()V
    .locals 8

    .line 1114
    iget-object v0, p0, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget-object v1, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->levelQuit:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, LRunLoop/CRun;->killRunLoop(IZ)I

    move-result v0

    .line 1117
    iget-short v1, p0, LApplication/CRunApp;->gaNewFlags:S

    const/4 v3, 0x4

    and-int/2addr v1, v3

    const/4 v4, -0x1

    const/4 v5, 0x6

    const/4 v6, 0x1

    if-eqz v1, :cond_0

    .line 1119
    iput v5, p0, LApplication/CRunApp;->appRunningState:I

    goto/16 :goto_0

    .line 1124
    :cond_0
    invoke-static {v0}, LServices/CServices;->LOWORD(I)I

    move-result v1

    if-eq v1, v6, :cond_7

    const/4 v7, 0x2

    if-eq v1, v7, :cond_6

    const/4 v7, 0x3

    if-eq v1, v7, :cond_2

    if-eq v1, v3, :cond_1

    .line 1179
    iput v5, p0, LApplication/CRunApp;->appRunningState:I

    goto :goto_0

    .line 1173
    :cond_1
    iput v2, p0, LApplication/CRunApp;->appRunningState:I

    .line 1174
    iget v0, p0, LApplication/CRunApp;->startFrame:I

    iput v0, p0, LApplication/CRunApp;->nextFrame:I

    goto :goto_0

    .line 1140
    :cond_2
    iput v6, p0, LApplication/CRunApp;->appRunningState:I

    .line 1141
    invoke-static {v0}, LServices/CServices;->HIWORD(I)I

    move-result v1

    const v3, 0x8000

    and-int/2addr v1, v3

    if-eqz v1, :cond_4

    .line 1143
    invoke-static {v0}, LServices/CServices;->HIWORD(I)I

    move-result v0

    and-int/lit16 v0, v0, 0x7fff

    iput v0, p0, LApplication/CRunApp;->nextFrame:I

    .line 1144
    iget v1, p0, LApplication/CRunApp;->gaNbFrames:I

    if-lt v0, v1, :cond_3

    sub-int/2addr v1, v6

    .line 1146
    iput v1, p0, LApplication/CRunApp;->nextFrame:I

    .line 1148
    :cond_3
    iget v0, p0, LApplication/CRunApp;->nextFrame:I

    if-gez v0, :cond_8

    .line 1150
    iput v2, p0, LApplication/CRunApp;->nextFrame:I

    goto :goto_0

    .line 1155
    :cond_4
    invoke-static {v0}, LServices/CServices;->HIWORD(I)I

    move-result v1

    iget-short v2, p0, LApplication/CRunApp;->frameMaxHandle:S

    if-ge v1, v2, :cond_5

    .line 1157
    iget-object v1, p0, LApplication/CRunApp;->frameHandleToIndex:[S

    invoke-static {v0}, LServices/CServices;->HIWORD(I)I

    move-result v0

    aget-short v0, v1, v0

    iput v0, p0, LApplication/CRunApp;->nextFrame:I

    if-ne v0, v4, :cond_8

    .line 1160
    iget v0, p0, LApplication/CRunApp;->currentFrame:I

    add-int/2addr v0, v6

    iput v0, p0, LApplication/CRunApp;->nextFrame:I

    goto :goto_0

    .line 1165
    :cond_5
    iget v0, p0, LApplication/CRunApp;->currentFrame:I

    add-int/2addr v0, v6

    iput v0, p0, LApplication/CRunApp;->nextFrame:I

    goto :goto_0

    .line 1134
    :cond_6
    iget v0, p0, LApplication/CRunApp;->frameOffset:I

    iget v1, p0, LApplication/CRunApp;->currentFrame:I

    sub-int/2addr v1, v6

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, LApplication/CRunApp;->nextFrame:I

    .line 1135
    iput v6, p0, LApplication/CRunApp;->appRunningState:I

    goto :goto_0

    .line 1128
    :cond_7
    iget v0, p0, LApplication/CRunApp;->currentFrame:I

    add-int/2addr v0, v6

    iput v0, p0, LApplication/CRunApp;->nextFrame:I

    .line 1129
    iput v6, p0, LApplication/CRunApp;->appRunningState:I

    .line 1184
    :cond_8
    :goto_0
    iget v0, p0, LApplication/CRunApp;->appRunningState:I

    if-ne v0, v6, :cond_a

    .line 1187
    iget v0, p0, LApplication/CRunApp;->nextFrame:I

    if-ltz v0, :cond_9

    iget v1, p0, LApplication/CRunApp;->gaNbFrames:I

    if-lt v0, v1, :cond_a

    .line 1189
    :cond_9
    iput v5, p0, LApplication/CRunApp;->appRunningState:I

    .line 1194
    :cond_a
    invoke-virtual {p0}, LApplication/CRunApp;->flushKeyboard()V

    .line 1197
    iget v0, p0, LApplication/CRunApp;->appRunningState:I

    if-ne v0, v6, :cond_b

    iget v0, p0, LApplication/CRunApp;->nextFrame:I

    iget v1, p0, LApplication/CRunApp;->currentFrame:I

    if-eq v0, v1, :cond_d

    .line 1199
    :cond_b
    iget-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 1201
    iget-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    invoke-virtual {v0}, LSprites/CColMask;->destroy()V

    .line 1202
    iget-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iput-object v1, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    .line 1206
    :cond_c
    iput-object v1, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    .line 1207
    iput-object v1, p0, LApplication/CRunApp;->run:LRunLoop/CRun;

    .line 1210
    iput v4, p0, LApplication/CRunApp;->currentFrame:I

    .line 1213
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MaxStream: # of played simultaneously by SoundPool: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LApplication/CRunApp;->soundPlayer:LApplication/CSoundPlayer;

    iget v1, v1, LApplication/CSoundPlayer;->maxSoundPool:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1214
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MaxStream: # of played simultaneously by MediaPlayer: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LApplication/CRunApp;->soundPlayer:LApplication/CSoundPlayer;

    iget v1, v1, LApplication/CSoundPlayer;->maxMediaSound:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method public endFrameFadeIn()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public endFrameFadeOut()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public endTouch(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "id"
        }
    .end annotation

    .line 2246
    iget v0, p0, LApplication/CRunApp;->touchCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, LApplication/CRunApp;->touchCount:I

    const/4 v1, -0x1

    if-gtz v0, :cond_0

    iget v0, p0, LApplication/CRunApp;->touchID:I

    if-eq p1, v0, :cond_1

    :cond_0
    if-ne p1, v1, :cond_2

    .line 2247
    :cond_1
    iget-object p1, p0, LApplication/CRunApp;->keyBuffer:[B

    sget v0, LApplication/CKeyConvert;->VK_LBUTTON:I

    const/4 v2, 0x0

    aput-byte v2, p1, v0

    .line 2248
    iput v2, p0, LApplication/CRunApp;->touchCount:I

    .line 2249
    iput v1, p0, LApplication/CRunApp;->touchID:I

    :cond_2
    return-void
.end method

.method public flushKeyboard()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 2257
    :goto_0
    sget v2, LApplication/CKeyConvert;->MAX_VK:I

    if-ge v1, v2, :cond_0

    .line 2259
    iget-object v2, p0, LApplication/CRunApp;->keyBuffer:[B

    aput-byte v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getBinTempName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "path"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 2087
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 2089
    invoke-virtual {p0, p1}, LApplication/CRunApp;->getEmbeddedFile(Ljava/lang/String;)LApplication/CEmbeddedFile;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2092
    iget-object p1, v0, LApplication/CEmbeddedFile;->extractedTo:Ljava/lang/String;

    :cond_0
    return-object p1
.end method

.method public getCtrlKeys()[[I
    .locals 4

    move-object v0, p0

    .line 1548
    :goto_0
    iget-object v1, v0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    if-eqz v1, :cond_0

    iget v2, v0, LApplication/CRunApp;->parentOptions:I

    const/high16 v3, 0x80000

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    move-object v0, v1

    goto :goto_0

    .line 1552
    :cond_0
    iget-object v0, v0, LApplication/CRunApp;->pcCtrlKeys:[[I

    return-object v0
.end method

.method public getCtrlType()[S
    .locals 4

    move-object v0, p0

    .line 1538
    :goto_0
    iget-object v1, v0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    if-eqz v1, :cond_0

    iget v2, v0, LApplication/CRunApp;->parentOptions:I

    const/high16 v3, 0x80000

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    move-object v0, v1

    goto :goto_0

    .line 1542
    :cond_0
    iget-object v0, v0, LApplication/CRunApp;->pcCtrlType:[S

    return-object v0
.end method

.method public getEmbeddedFile(Ljava/lang/String;)LApplication/CEmbeddedFile;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "path"
        }
    .end annotation

    .line 1818
    iget-object v0, p0, LApplication/CRunApp;->embeddedFiles:[LApplication/CEmbeddedFile;

    if-eqz v0, :cond_5

    .line 1821
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x5c

    if-gez v0, :cond_0

    .line 1823
    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    :cond_0
    if-ltz v0, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 1825
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_1
    const/4 v0, 0x0

    .line 1827
    :goto_0
    iget-object v2, p0, LApplication/CRunApp;->embeddedFiles:[LApplication/CEmbeddedFile;

    array-length v3, v2

    if-ge v0, v3, :cond_5

    .line 1829
    aget-object v2, v2, v0

    iget-object v2, v2, LApplication/CEmbeddedFile;->path:Ljava/lang/String;

    .line 1830
    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    if-gez v3, :cond_2

    .line 1832
    invoke-virtual {v2, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    :cond_2
    if-ltz v3, :cond_3

    add-int/lit8 v3, v3, 0x1

    .line 1834
    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 1836
    :cond_3
    invoke-virtual {v2, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_4

    .line 1838
    iget-object p1, p0, LApplication/CRunApp;->embeddedFiles:[LApplication/CEmbeddedFile;

    aget-object p1, p1, v0

    return-object p1

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_5
    const/4 p1, 0x0

    return-object p1
.end method

.method public getGlobalStringAt(I)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    .line 1669
    iget-object v0, p0, LApplication/CRunApp;->gStrings:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 1670
    iget-object v0, p0, LApplication/CRunApp;->gStrings:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    .line 1672
    :cond_0
    invoke-virtual {p0, p1}, LApplication/CRunApp;->checkGlobalString(I)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1675
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_1
    const-string p1, ""

    return-object p1
.end method

.method public getGlobalStrings()Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move-object v0, p0

    .line 1578
    :goto_0
    iget-object v1, v0, LApplication/CRunApp;->gStrings:Ljava/util/ArrayList;

    if-nez v1, :cond_0

    .line 1580
    iget-object v0, v0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public getGlobalValueAt(I)LExpressions/CValue;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    .line 1618
    iget-object v0, p0, LApplication/CRunApp;->gValues:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 1619
    iget-object v0, p0, LApplication/CRunApp;->gValues:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LExpressions/CValue;

    return-object p1

    .line 1621
    :cond_0
    invoke-virtual {p0, p1}, LApplication/CRunApp;->checkGlobalValue(I)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1624
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LExpressions/CValue;

    return-object p1

    .line 1626
    :cond_1
    iget-object p1, p0, LApplication/CRunApp;->tempGValue:LExpressions/CValue;

    return-object p1
.end method

.method public getGlobalValues()Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "LExpressions/CValue;",
            ">;"
        }
    .end annotation

    move-object v0, p0

    .line 1559
    :goto_0
    iget-object v1, v0, LApplication/CRunApp;->gValues:Ljava/util/ArrayList;

    if-nez v1, :cond_0

    .line 1561
    iget-object v0, v0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public getKeyState(I)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "keyCode"
        }
    .end annotation

    .line 2265
    sget v0, LApplication/CKeyConvert;->MAX_VK:I

    const/4 v1, 0x0

    if-ge p1, v0, :cond_0

    .line 2267
    iget-object v0, p0, LApplication/CRunApp;->keyBuffer:[B

    aget-byte p1, v0, p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public getLives()[I
    .locals 2

    move-object v0, p0

    .line 1517
    :goto_0
    iget-object v1, v0, LApplication/CRunApp;->lives:[I

    if-nez v1, :cond_0

    .line 1519
    iget-object v0, v0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public getNGlobalStrings()I
    .locals 1

    .line 1587
    iget-object v0, p0, LApplication/CRunApp;->gStrings:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 1589
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getNGlobalValues()I
    .locals 1

    .line 1568
    iget-object v0, p0, LApplication/CRunApp;->gValues:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 1570
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getScores()[I
    .locals 2

    move-object v0, p0

    .line 1527
    :goto_0
    iget-object v1, v0, LApplication/CRunApp;->scores:[I

    if-nez v1, :cond_0

    .line 1529
    iget-object v0, v0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public initGlobal()V
    .locals 6

    .line 1452
    iget-object v0, p0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x4

    if-eqz v0, :cond_1

    if-eqz v0, :cond_0

    iget v0, p0, LApplication/CRunApp;->parentOptions:I

    and-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_0

    goto :goto_0

    .line 1462
    :cond_0
    iput-object v1, p0, LApplication/CRunApp;->lives:[I

    goto :goto_2

    :cond_1
    :goto_0
    new-array v0, v3, [I

    .line 1454
    iput-object v0, p0, LApplication/CRunApp;->lives:[I

    const/4 v0, 0x0

    :goto_1
    if-ge v0, v3, :cond_2

    .line 1457
    iget-object v4, p0, LApplication/CRunApp;->lives:[I

    iget v5, p0, LApplication/CRunApp;->gaLivesInit:I

    xor-int/lit8 v5, v5, -0x1

    aput v5, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1464
    :cond_2
    :goto_2
    iget-object v0, p0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    if-eqz v0, :cond_4

    if-eqz v0, :cond_3

    iget v0, p0, LApplication/CRunApp;->parentOptions:I

    and-int/2addr v0, v3

    if-nez v0, :cond_3

    goto :goto_3

    .line 1474
    :cond_3
    iput-object v1, p0, LApplication/CRunApp;->scores:[I

    goto :goto_5

    :cond_4
    :goto_3
    new-array v0, v3, [I

    .line 1466
    iput-object v0, p0, LApplication/CRunApp;->scores:[I

    const/4 v0, 0x0

    :goto_4
    if-ge v0, v3, :cond_5

    .line 1469
    iget-object v4, p0, LApplication/CRunApp;->scores:[I

    iget v5, p0, LApplication/CRunApp;->gaScoreInit:I

    xor-int/lit8 v5, v5, -0x1

    aput v5, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_5
    :goto_5
    new-array v0, v3, [Ljava/lang/String;

    .line 1476
    iput-object v0, p0, LApplication/CRunApp;->playerNames:[Ljava/lang/String;

    const/4 v0, 0x0

    :goto_6
    if-ge v0, v3, :cond_6

    .line 1480
    iget-object v4, p0, LApplication/CRunApp;->playerNames:[Ljava/lang/String;

    const-string v5, ""

    aput-object v5, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 1484
    :cond_6
    iget-object v0, p0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    if-eqz v0, :cond_8

    if-eqz v0, :cond_7

    iget v0, p0, LApplication/CRunApp;->parentOptions:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_7

    goto :goto_7

    .line 1494
    :cond_7
    iput-object v1, p0, LApplication/CRunApp;->gValues:Ljava/util/ArrayList;

    goto :goto_9

    .line 1486
    :cond_8
    :goto_7
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LApplication/CRunApp;->gValues:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 1487
    :goto_8
    iget-short v3, p0, LApplication/CRunApp;->nGlobalValuesInit:S

    if-ge v0, v3, :cond_9

    .line 1489
    iget-object v3, p0, LApplication/CRunApp;->gValues:Ljava/util/ArrayList;

    new-instance v4, LExpressions/CValue;

    iget-object v5, p0, LApplication/CRunApp;->globalValuesInit:[I

    aget v5, v5, v0

    invoke-direct {v4, v5}, LExpressions/CValue;-><init>(I)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 1496
    :cond_9
    :goto_9
    new-instance v0, LExpressions/CValue;

    invoke-direct {v0}, LExpressions/CValue;-><init>()V

    iput-object v0, p0, LApplication/CRunApp;->tempGValue:LExpressions/CValue;

    .line 1499
    iget-object v0, p0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    if-eqz v0, :cond_b

    if-eqz v0, :cond_a

    iget v0, p0, LApplication/CRunApp;->parentOptions:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_a

    goto :goto_a

    .line 1509
    :cond_a
    iput-object v1, p0, LApplication/CRunApp;->gStrings:Ljava/util/ArrayList;

    goto :goto_c

    .line 1501
    :cond_b
    :goto_a
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LApplication/CRunApp;->gStrings:Ljava/util/ArrayList;

    .line 1502
    :goto_b
    iget-short v0, p0, LApplication/CRunApp;->nGlobalStringsInit:S

    if-ge v2, v0, :cond_c

    .line 1504
    iget-object v0, p0, LApplication/CRunApp;->gStrings:Ljava/util/ArrayList;

    new-instance v1, Ljava/lang/String;

    iget-object v3, p0, LApplication/CRunApp;->globalStringsInit:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-direct {v1, v3}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_c
    :goto_c
    return-void
.end method

.method public initScreenZoom()V
    .locals 1

    const/4 v0, 0x0

    .line 940
    iput-boolean v0, p0, LApplication/CRunApp;->bZoom:Z

    const/4 v0, 0x0

    .line 941
    iput v0, p0, LApplication/CRunApp;->scAngle:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 942
    iput v0, p0, LApplication/CRunApp;->scScaleY:F

    iput v0, p0, LApplication/CRunApp;->scScaleX:F

    iput v0, p0, LApplication/CRunApp;->scScale:F

    .line 943
    iget v0, p0, LApplication/CRunApp;->gaCxWin:I

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, LApplication/CRunApp;->scXDest:I

    iput v0, p0, LApplication/CRunApp;->scXSpot:I

    .line 944
    iget v0, p0, LApplication/CRunApp;->gaCyWin:I

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, LApplication/CRunApp;->scYDest:I

    iput v0, p0, LApplication/CRunApp;->scYSpot:I

    return-void
.end method

.method public keyDown(I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "keyCode"
        }
    .end annotation

    if-ltz p1, :cond_4

    .line 2111
    iget-object v0, p0, LApplication/CRunApp;->keyBuffer:[B

    array-length v0, v0

    if-lt p1, v0, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v0, 0x4

    const/4 v1, 0x0

    if-ne p1, v0, :cond_1

    .line 2115
    iget v0, p0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v0, v0, 0x800

    if-eqz v0, :cond_1

    .line 2118
    iget-object v0, p0, LApplication/CRunApp;->androidObjects:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2119
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2121
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LExtensions/CRunAndroid;

    .line 2123
    iget-object v3, v2, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v3}, LObjects/CExtension;->getEventCount()I

    move-result v3

    iput v3, v2, LExtensions/CRunAndroid;->backButtonEvent:I

    .line 2124
    iget-object v2, v2, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    const/16 v3, 0xa

    invoke-virtual {v2, v3, v1}, LObjects/CExtension;->generateEvent(II)V

    goto :goto_0

    :cond_1
    const/16 v0, 0x52

    if-ne p1, v0, :cond_2

    .line 2129
    iget-object v0, p0, LApplication/CRunApp;->androidObjects:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2130
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2132
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LExtensions/CRunAndroid;

    .line 2134
    iget-object v3, v2, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v3}, LObjects/CExtension;->getEventCount()I

    move-result v3

    iput v3, v2, LExtensions/CRunAndroid;->menuButtonEvent:I

    .line 2135
    iget-object v2, v2, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    const/16 v3, 0xc

    invoke-virtual {v2, v3, v1}, LObjects/CExtension;->generateEvent(II)V

    goto :goto_1

    .line 2139
    :cond_2
    iget-object v0, p0, LApplication/CRunApp;->keyBuffer:[B

    const/4 v1, 0x1

    aput-byte v1, v0, p1

    .line 2141
    iget-object v0, p0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v0, :cond_3

    iget-object v0, v0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    if-eqz v0, :cond_3

    .line 2142
    iget-object v0, p0, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0, p1}, LEvents/CEventProgram;->onKeyDown(I)V

    .line 2144
    :cond_3
    iget-object v0, p0, LApplication/CRunApp;->androidObjects:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-lez v0, :cond_4

    .line 2146
    iget-object v0, p0, LApplication/CRunApp;->androidObjects:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2147
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 2149
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LExtensions/CRunAndroid;

    .line 2151
    iput p1, v1, LExtensions/CRunAndroid;->lastKeyPressed:I

    goto :goto_2

    :cond_4
    :goto_3
    return-void
.end method

.method public keyUp(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "keyCode"
        }
    .end annotation

    if-ltz p1, :cond_1

    .line 2157
    iget-object v0, p0, LApplication/CRunApp;->keyBuffer:[B

    array-length v1, v0

    if-lt p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 2160
    aput-byte v1, v0, p1

    :cond_1
    :goto_0
    return-void
.end method

.method public killGlobalData()V
    .locals 1

    const/4 v0, 0x0

    .line 1220
    iput-object v0, p0, LApplication/CRunApp;->adGO:Ljava/util/ArrayList;

    return-void
.end method

.method public load(Ljava/lang/String;)Z
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "ccnFilename"
        }
    .end annotation

    const-string v0, "CRunApp/load"

    .line 477
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 479
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->touchManager:LRuntime/CTouchManager;

    if-nez v0, :cond_0

    .line 480
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LRuntime/CTouchManagerAPI5;

    invoke-direct {v1}, LRuntime/CTouchManagerAPI5;-><init>()V

    iput-object v1, v0, LRuntime/MMFRuntime;->touchManager:LRuntime/CTouchManager;

    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_2

    :try_start_0
    const-string p1, "raw/application"

    .line 487
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean v1, v1, LRuntime/MMFRuntime;->obbAvailable:Z

    if-eqz v1, :cond_1

    const-string p1, "res/raw/application"

    .line 489
    :cond_1
    new-instance v1, LServices/CFile;

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v2, p1}, LRuntime/MMFRuntime;->getResourceID(Ljava/lang/String;)I

    move-result p1

    invoke-direct {v1, p1, v0}, LServices/CFile;-><init>(IZ)V

    iput-object v1, p0, LApplication/CRunApp;->file:LServices/CFile;

    .line 490
    invoke-virtual {v1}, LServices/CFile;->mmap()V

    goto :goto_0

    .line 494
    :cond_2
    new-instance v1, LServices/CFile;

    invoke-direct {v1, p1}, LServices/CFile;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, LApplication/CRunApp;->file:LServices/CFile;

    .line 495
    invoke-virtual {v1}, LServices/CFile;->mmap()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    const/4 p1, 0x4

    new-array v1, p1, [B

    .line 507
    iget-object v2, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v2, v1}, LServices/CFile;->read([B)I

    .line 509
    aget-byte v2, v1, v0

    const/4 v3, 0x3

    const/16 v4, 0x4d

    const/4 v5, 0x2

    const/16 v6, 0x41

    const/16 v7, 0x50

    const/4 v8, 0x1

    if-ne v2, v7, :cond_3

    aget-byte v2, v1, v8

    if-ne v2, v6, :cond_3

    aget-byte v2, v1, v5

    if-ne v2, v4, :cond_3

    aget-byte v2, v1, v3

    const/16 v9, 0x45

    if-ne v2, v9, :cond_3

    .line 512
    iput-boolean v0, p0, LApplication/CRunApp;->bUnicode:Z

    const/4 v2, 0x1

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    .line 514
    :goto_1
    aget-byte v9, v1, v0

    if-ne v9, v7, :cond_4

    aget-byte v7, v1, v8

    if-ne v7, v6, :cond_4

    aget-byte v5, v1, v5

    if-ne v5, v4, :cond_4

    aget-byte v1, v1, v3

    const/16 v3, 0x55

    if-ne v1, v3, :cond_4

    .line 517
    iput-boolean v8, p0, LApplication/CRunApp;->bUnicode:Z

    const/4 v2, 0x1

    :cond_4
    if-nez v2, :cond_5

    return v0

    .line 523
    :cond_5
    iget-object v1, p0, LApplication/CRunApp;->file:LServices/CFile;

    iget-boolean v2, p0, LApplication/CRunApp;->bUnicode:Z

    invoke-virtual {v1, v2}, LServices/CFile;->setUnicode(Z)V

    .line 524
    iget-object v1, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v1}, LServices/CFile;->readAShort()S

    move-result v1

    const/16 v2, 0x302

    if-eq v1, v2, :cond_6

    return v0

    .line 529
    :cond_6
    iget-object v1, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v1}, LServices/CFile;->readAShort()S

    .line 530
    iget-object v1, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v1, p1}, LServices/CFile;->skipBytes(I)I

    .line 531
    iget-object v1, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v1, p1}, LServices/CFile;->skipBytes(I)I

    .line 534
    new-instance p1, LOI/COIList;

    invoke-direct {p1}, LOI/COIList;-><init>()V

    iput-object p1, p0, LApplication/CRunApp;->OIList:LOI/COIList;

    .line 535
    new-instance p1, LBanks/CImageBank;

    invoke-direct {p1, p0}, LBanks/CImageBank;-><init>(LApplication/CRunApp;)V

    iput-object p1, p0, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    .line 536
    new-instance p1, LBanks/CFontBank;

    invoke-direct {p1}, LBanks/CFontBank;-><init>()V

    iput-object p1, p0, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    .line 537
    new-instance p1, LApplication/CSoundPlayer;

    invoke-direct {p1, p0}, LApplication/CSoundPlayer;-><init>(LApplication/CRunApp;)V

    iput-object p1, p0, LApplication/CRunApp;->soundPlayer:LApplication/CSoundPlayer;

    .line 538
    new-instance v1, LBanks/CSoundBank;

    invoke-direct {v1, p1}, LBanks/CSoundBank;-><init>(LApplication/CSoundPlayer;)V

    iput-object v1, p0, LApplication/CRunApp;->soundBank:LBanks/CSoundBank;

    .line 539
    new-instance p1, LApplication/CMusicPlayer;

    invoke-direct {p1, p0}, LApplication/CMusicPlayer;-><init>(LApplication/CRunApp;)V

    iput-object p1, p0, LApplication/CRunApp;->musicPlayer:LApplication/CMusicPlayer;

    .line 540
    new-instance v1, LBanks/CMusicBank;

    invoke-direct {v1, p1}, LBanks/CMusicBank;-><init>(LApplication/CMusicPlayer;)V

    iput-object v1, p0, LApplication/CRunApp;->musicBank:LBanks/CMusicBank;

    .line 541
    new-instance p1, LBanks/CEffectBank;

    invoke-direct {p1}, LBanks/CEffectBank;-><init>()V

    iput-object p1, p0, LApplication/CRunApp;->effectBank:LBanks/CEffectBank;

    .line 543
    iput-short v0, p0, LApplication/CRunApp;->viewMode:S

    .line 546
    new-instance p1, LServices/CChunk;

    invoke-direct {p1}, LServices/CChunk;-><init>()V

    .line 548
    :goto_2
    iget-short v1, p1, LServices/CChunk;->chID:S

    sget-short v2, LServices/CChunk;->CHUNK_LAST:S

    if-eq v1, v2, :cond_15

    .line 550
    iget-object v1, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {p1, v1}, LServices/CChunk;->readHeader(LServices/CFile;)S

    .line 551
    iget v1, p1, LServices/CChunk;->chSize:I

    if-nez v1, :cond_7

    goto :goto_2

    .line 555
    :cond_7
    iget-object v1, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v1}, LServices/CFile;->getFilePointer()I

    move-result v1

    iget v2, p1, LServices/CChunk;->chSize:I

    add-int/2addr v1, v2

    int-to-long v1, v1

    .line 556
    iget-short v3, p1, LServices/CChunk;->chID:S

    const/16 v4, 0x2223

    if-eq v3, v4, :cond_13

    const/16 v4, 0x2224

    if-eq v3, v4, :cond_12

    const/16 v4, 0x2229

    if-eq v3, v4, :cond_11

    const/16 v4, 0x222b

    if-eq v3, v4, :cond_10

    const/16 v4, 0x2238

    if-eq v3, v4, :cond_f

    const/16 v4, 0x223f

    if-eq v3, v4, :cond_11

    const/16 v4, 0x2243

    if-eq v3, v4, :cond_e

    const/16 v4, 0x224b

    if-eq v3, v4, :cond_d

    const/16 v4, 0x2255

    if-eq v3, v4, :cond_c

    const/16 v4, 0x3333

    if-eq v3, v4, :cond_9

    const/16 v4, 0x4500

    if-eq v3, v4, :cond_8

    packed-switch v3, :pswitch_data_0

    packed-switch v3, :pswitch_data_1

    packed-switch v3, :pswitch_data_2

    goto/16 :goto_7

    .line 697
    :pswitch_0
    iget-object v3, p0, LApplication/CRunApp;->musicBank:LBanks/CMusicBank;

    iget-object v4, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3, v4}, LBanks/CMusicBank;->preLoad(LServices/CFile;)V

    goto/16 :goto_7

    .line 693
    :pswitch_1
    iget-object v3, p0, LApplication/CRunApp;->soundBank:LBanks/CSoundBank;

    iget-object v4, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3, v4}, LBanks/CSoundBank;->preLoad(LServices/CFile;)V

    goto/16 :goto_7

    .line 689
    :pswitch_2
    iget-object v3, p0, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    iget-object v4, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3, v4}, LBanks/CFontBank;->preLoad(LServices/CFile;)V

    goto/16 :goto_7

    .line 685
    :pswitch_3
    iget-object v3, p0, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-object v4, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3, v4}, LBanks/CImageBank;->preLoad(LServices/CFile;)V

    goto/16 :goto_7

    .line 594
    :pswitch_4
    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v4, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v4}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, LRuntime/MMFRuntime;->adMobID:Ljava/lang/String;

    .line 595
    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v4, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v4}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, LRuntime/MMFRuntime;->adMobTestDeviceID:Ljava/lang/String;

    goto/16 :goto_7

    .line 591
    :pswitch_5
    iget-object v3, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3}, LServices/CFile;->readAInt()I

    move-result v3

    iput v3, p0, LApplication/CRunApp;->frameOffset:I

    goto/16 :goto_7

    .line 587
    :pswitch_6
    iget-object v3, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3}, LServices/CFile;->readAInt()I

    move-result v3

    iput v3, p0, LApplication/CRunApp;->codePage:I

    goto/16 :goto_7

    .line 583
    :pswitch_7
    invoke-virtual {p0}, LApplication/CRunApp;->loadAppHeader2()V

    goto/16 :goto_7

    .line 663
    :pswitch_8
    new-instance v3, LExtensions/CExtLoader;

    invoke-direct {v3, p0}, LExtensions/CExtLoader;-><init>(LApplication/CRunApp;)V

    iput-object v3, p0, LApplication/CRunApp;->extLoader:LExtensions/CExtLoader;

    .line 664
    iget-object v4, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3, v4}, LExtensions/CExtLoader;->loadList(LServices/CFile;)V

    goto/16 :goto_7

    .line 575
    :pswitch_9
    invoke-virtual {p0}, LApplication/CRunApp;->loadGlobalStrings()V

    goto/16 :goto_7

    .line 571
    :pswitch_a
    invoke-virtual {p0}, LApplication/CRunApp;->loadGlobalValues()V

    goto/16 :goto_7

    .line 681
    :cond_8
    iget-object v3, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-direct {p0, v3}, LApplication/CRunApp;->loadImageShapes(LServices/CFile;)V

    goto/16 :goto_7

    .line 637
    :cond_9
    iget-object v3, p0, LApplication/CRunApp;->frameOffsets:[J

    iget v4, p0, LApplication/CRunApp;->frameMaxIndex:I

    iget-object v5, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->getFilePointer()I

    move-result v5

    int-to-long v5, v5

    aput-wide v5, v3, v4

    .line 638
    new-instance v3, LServices/CChunk;

    invoke-direct {v3}, LServices/CChunk;-><init>()V

    .line 639
    :goto_3
    iget-short v4, v3, LServices/CChunk;->chID:S

    const/16 v5, 0x7f7f

    if-eq v4, v5, :cond_b

    .line 641
    iget-object v4, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3, v4}, LServices/CChunk;->readHeader(LServices/CFile;)S

    .line 642
    iget v4, v3, LServices/CChunk;->chSize:I

    if-nez v4, :cond_a

    goto :goto_3

    .line 646
    :cond_a
    iget-object v4, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v4}, LServices/CFile;->getFilePointer()I

    move-result v4

    iget v5, v3, LServices/CChunk;->chSize:I

    add-int/2addr v4, v5

    int-to-long v4, v4

    .line 657
    iget-object v6, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v6, v4, v5}, LServices/CFile;->seek(J)V

    goto :goto_3

    .line 659
    :cond_b
    iget v3, p0, LApplication/CRunApp;->frameMaxIndex:I

    add-int/2addr v3, v8

    iput v3, p0, LApplication/CRunApp;->frameMaxIndex:I

    goto/16 :goto_7

    .line 678
    :cond_c
    invoke-virtual {p0}, LApplication/CRunApp;->LoadGlobalOIEffects()V

    goto/16 :goto_7

    .line 601
    :cond_d
    iget-object v3, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3}, LServices/CFile;->readAShort()S

    move-result v3

    new-array v3, v3, [LApplication/CRunApp$MenuEntry;

    iput-object v3, p0, LApplication/CRunApp;->androidMenu:[LApplication/CRunApp$MenuEntry;

    .line 602
    array-length v3, v3

    const/4 v4, 0x0

    :goto_4
    if-ge v4, v3, :cond_14

    .line 605
    new-instance v5, LApplication/CRunApp$MenuEntry;

    invoke-direct {v5, p0}, LApplication/CRunApp$MenuEntry;-><init>(LApplication/CRunApp;)V

    .line 607
    iget-object v6, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v6}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, LApplication/CRunApp$MenuEntry;->id:Ljava/lang/String;

    .line 608
    iget-object v6, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v6}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, LApplication/CRunApp$MenuEntry;->title:Ljava/lang/String;

    .line 610
    iget-object v6, p0, LApplication/CRunApp;->androidMenu:[LApplication/CRunApp$MenuEntry;

    aput-object v5, v6, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 579
    :cond_e
    iget-object v3, p0, LApplication/CRunApp;->effectBank:LBanks/CEffectBank;

    iget-object v4, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3, v4}, LBanks/CEffectBank;->preLoad(LServices/CFile;)V

    goto :goto_7

    .line 668
    :cond_f
    iget-object v3, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3}, LServices/CFile;->readAInt()I

    move-result v3

    .line 669
    new-array v4, v3, [LApplication/CEmbeddedFile;

    iput-object v4, p0, LApplication/CRunApp;->embeddedFiles:[LApplication/CEmbeddedFile;

    const/4 v4, 0x0

    :goto_5
    if-ge v4, v3, :cond_14

    .line 672
    iget-object v5, p0, LApplication/CRunApp;->embeddedFiles:[LApplication/CEmbeddedFile;

    new-instance v6, LApplication/CEmbeddedFile;

    invoke-direct {v6, p0}, LApplication/CEmbeddedFile;-><init>(LApplication/CRunApp;)V

    aput-object v6, v5, v4

    .line 673
    iget-object v5, p0, LApplication/CRunApp;->embeddedFiles:[LApplication/CEmbeddedFile;

    aget-object v5, v5, v4

    invoke-virtual {v5}, LApplication/CEmbeddedFile;->preLoad()V

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 631
    :cond_10
    iget v3, p1, LServices/CChunk;->chSize:I

    invoke-virtual {p0, v3}, LApplication/CRunApp;->loadFrameHandles(I)V

    goto :goto_7

    .line 619
    :cond_11
    iget-object v3, p0, LApplication/CRunApp;->OIList:LOI/COIList;

    iget-object v4, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3, v4}, LOI/COIList;->preLoad(LServices/CFile;)V

    .line 622
    iget v3, p0, LApplication/CRunApp;->hdr2Options2:I

    and-int/2addr v3, v8

    if-nez v3, :cond_14

    .line 625
    iget-object v3, p0, LApplication/CRunApp;->OIList:LOI/COIList;

    invoke-virtual {v3}, LOI/COIList;->getFirstOI()LOI/COI;

    move-result-object v3

    :goto_6
    if-eqz v3, :cond_14

    .line 626
    iget-short v4, v3, LOI/COI;->oiFlags:S

    and-int/lit8 v4, v4, -0x2

    int-to-short v4, v4

    iput-short v4, v3, LOI/COI;->oiFlags:S

    .line 625
    iget-object v3, p0, LApplication/CRunApp;->OIList:LOI/COIList;

    invoke-virtual {v3}, LOI/COIList;->getNextOI()LOI/COI;

    move-result-object v3

    goto :goto_6

    .line 567
    :cond_12
    iget-object v3, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, LApplication/CRunApp;->appName:Ljava/lang/String;

    goto :goto_7

    :cond_13
    const-string v3, "Got CHUNK_APPHEADER"

    .line 560
    invoke-static {v3}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 562
    invoke-virtual {p0}, LApplication/CRunApp;->loadAppHeader()V

    .line 563
    iget v3, p0, LApplication/CRunApp;->gaNbFrames:I

    new-array v3, v3, [J

    iput-object v3, p0, LApplication/CRunApp;->frameOffsets:[J

    .line 702
    :cond_14
    :goto_7
    iget-object v3, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3, v1, v2}, LServices/CFile;->seek(J)V

    goto/16 :goto_2

    .line 706
    :cond_15
    iget-object p1, p0, LApplication/CRunApp;->soundPlayer:LApplication/CSoundPlayer;

    iget-short v1, p0, LApplication/CRunApp;->gaFlags:S

    and-int/lit16 v1, v1, 0x400

    if-eqz v1, :cond_16

    const/4 v0, 0x1

    :cond_16
    invoke-virtual {p1, v0}, LApplication/CSoundPlayer;->setMultipleSounds(Z)V

    return v8

    :catchall_0
    move-exception p1

    .line 500
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "*** Application load failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return v0

    :pswitch_data_0
    .packed-switch 0x2232
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x2245
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x6666
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public loadAppHeader()V
    .locals 6

    .line 1700
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, LServices/CFile;->skipBytes(I)I

    .line 1701
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LApplication/CRunApp;->gaFlags:S

    .line 1702
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LApplication/CRunApp;->gaNewFlags:S

    .line 1703
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LApplication/CRunApp;->gaMode:S

    .line 1704
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LApplication/CRunApp;->gaOtherFlags:S

    .line 1706
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput v0, p0, LApplication/CRunApp;->widthSetting:I

    .line 1707
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput v0, p0, LApplication/CRunApp;->heightSetting:I

    .line 1709
    iget v2, p0, LApplication/CRunApp;->widthSetting:I

    iput v2, p0, LApplication/CRunApp;->gaCxWin:I

    .line 1710
    iput v0, p0, LApplication/CRunApp;->gaCyWin:I

    .line 1712
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LApplication/CRunApp;->gaScoreInit:I

    .line 1713
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LApplication/CRunApp;->gaLivesInit:I

    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 1717
    iget-object v3, p0, LApplication/CRunApp;->pcCtrlType:[S

    iget-object v4, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v4}, LServices/CFile;->readAShort()S

    move-result v4

    aput-short v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_2

    const/4 v3, 0x0

    :goto_2
    const/16 v4, 0x8

    if-ge v3, v4, :cond_1

    .line 1723
    iget-object v4, p0, LApplication/CRunApp;->pcCtrlKeys:[[I

    aget-object v4, v4, v2

    iget-object v5, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->readAShort()S

    move-result v5

    invoke-static {v5}, LApplication/CKeyConvert;->getJavaKey(I)I

    move-result v5

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1726
    :cond_2
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAColor()I

    move-result v0

    iput v0, p0, LApplication/CRunApp;->gaAppBorderColour:I

    .line 1727
    iput v0, p0, LApplication/CRunApp;->gaBorderColour:I

    .line 1728
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LApplication/CRunApp;->gaNbFrames:I

    .line 1729
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LApplication/CRunApp;->gaFrameRate:I

    .line 1730
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readByte()B

    move-result v0

    iput-byte v0, p0, LApplication/CRunApp;->gaMDIWindowMenu:B

    .line 1731
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, LServices/CFile;->skipBytes(I)I

    return-void
.end method

.method public loadAppHeader2()V
    .locals 3

    .line 1736
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LApplication/CRunApp;->hdr2Options:I

    .line 1737
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, LServices/CFile;->skipBytes(I)I

    .line 1738
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    .line 1740
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LApplication/CRunApp;->viewMode:S

    .line 1741
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput v0, p0, LApplication/CRunApp;->hdr2Options2:I

    .line 1743
    iget-object v0, p0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    if-nez v0, :cond_4

    .line 1745
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean v0, v0, LRuntime/MMFRuntime;->enableCrashReporting:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 1746
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, p0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v2, v2, 0x2000

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    iput-boolean v2, v0, LRuntime/MMFRuntime;->enableCrashReporting:Z

    .line 1748
    :cond_1
    iget v0, p0, LApplication/CRunApp;->hdr2Options:I

    const/high16 v2, 0x20000

    and-int/2addr v2, v0

    if-eqz v2, :cond_2

    const/4 v0, 0x3

    .line 1749
    sput v0, LRuntime/SurfaceView;->ES:I

    goto :goto_1

    :cond_2
    const/high16 v2, 0x10000

    and-int/2addr v0, v2

    if-eqz v0, :cond_3

    .line 1751
    sput v1, LRuntime/SurfaceView;->ES:I

    goto :goto_1

    :cond_3
    const/4 v0, 0x2

    .line 1753
    sput v0, LRuntime/SurfaceView;->ES:I

    :cond_4
    :goto_1
    return-void
.end method

.method public loadFrameHandles(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    .line 1792
    div-int/lit8 p1, p1, 0x2

    int-to-short p1, p1

    iput-short p1, p0, LApplication/CRunApp;->frameMaxHandle:S

    .line 1793
    new-array p1, p1, [S

    iput-object p1, p0, LApplication/CRunApp;->frameHandleToIndex:[S

    const/4 p1, 0x0

    .line 1796
    :goto_0
    iget-short v0, p0, LApplication/CRunApp;->frameMaxHandle:S

    if-ge p1, v0, :cond_0

    .line 1798
    iget-object v0, p0, LApplication/CRunApp;->frameHandleToIndex:[S

    iget-object v1, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v1}, LServices/CFile;->readAShort()S

    move-result v1

    aput-short v1, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public loadGlobalStrings()V
    .locals 3

    .line 1780
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    int-to-short v0, v0

    iput-short v0, p0, LApplication/CRunApp;->nGlobalStringsInit:S

    .line 1781
    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, LApplication/CRunApp;->globalStringsInit:[Ljava/lang/String;

    const/4 v0, 0x0

    .line 1783
    :goto_0
    iget-short v1, p0, LApplication/CRunApp;->nGlobalStringsInit:S

    if-ge v0, v1, :cond_0

    .line 1785
    iget-object v1, p0, LApplication/CRunApp;->globalStringsInit:[Ljava/lang/String;

    iget-object v2, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v2}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public loadGlobalValues()V
    .locals 3

    .line 1766
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LApplication/CRunApp;->nGlobalValuesInit:S

    .line 1767
    new-array v1, v0, [I

    iput-object v1, p0, LApplication/CRunApp;->globalValuesInit:[I

    .line 1768
    new-array v0, v0, [B

    iput-object v0, p0, LApplication/CRunApp;->globalValuesInitTypes:[B

    const/4 v0, 0x0

    .line 1770
    :goto_0
    iget-short v1, p0, LApplication/CRunApp;->nGlobalValuesInit:S

    if-ge v0, v1, :cond_0

    .line 1772
    iget-object v1, p0, LApplication/CRunApp;->globalValuesInit:[I

    iget-object v2, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v2}, LServices/CFile;->readAInt()I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1774
    :cond_0
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    iget-object v1, p0, LApplication/CRunApp;->globalValuesInitTypes:[B

    invoke-virtual {v0, v1}, LServices/CFile;->read([B)I

    return-void
.end method

.method public loopFrame()Z
    .locals 2

    .line 1100
    iget-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->levelQuit:I

    if-nez v0, :cond_0

    .line 1103
    iget-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget-object v1, p0, LApplication/CRunApp;->run:LRunLoop/CRun;

    invoke-virtual {v1}, LRunLoop/CRun;->doRunLoop()I

    move-result v1

    iput v1, v0, LApplication/CRunFrame;->levelQuit:I

    .line 1105
    :cond_0
    iget-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->levelQuit:I

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public loopFrameFadeIn()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public loopFrameFadeOut()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public newGetCptVbl()I
    .locals 4

    .line 1443
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, LApplication/CRunApp;->refTime:J

    sub-long/2addr v0, v2

    long-to-double v0, v0

    iget v2, p0, LApplication/CRunApp;->gaFrameRate:I

    int-to-double v2, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    double-to-int v0, v0

    return v0
.end method

.method public newResetCptVbl()V
    .locals 2

    .line 1438
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, LApplication/CRunApp;->refTime:J

    return-void
.end method

.method public newTouch(IFF)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "id",
            "x",
            "y"
        }
    .end annotation

    .line 2191
    iget-object v0, p0, LApplication/CRunApp;->modalSubApp:LObjects/CCCA;

    if-nez v0, :cond_0

    iget-object v0, p0, LApplication/CRunApp;->container:LObjects/CCCA;

    if-eqz v0, :cond_0

    .line 2192
    invoke-virtual {v0}, LObjects/CCCA;->resume()V

    .line 2194
    :cond_0
    iget v0, p0, LApplication/CRunApp;->touchID:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    return-void

    .line 2197
    :cond_1
    iget v0, p0, LApplication/CRunApp;->touchCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, LApplication/CRunApp;->touchCount:I

    if-ne v0, v1, :cond_2

    .line 2198
    iget-object v0, p0, LApplication/CRunApp;->keyBuffer:[B

    sget v2, LApplication/CKeyConvert;->VK_LBUTTON:I

    aput-byte v1, v0, v2

    .line 2200
    :cond_2
    iput p1, p0, LApplication/CRunApp;->touchID:I

    float-to-int p1, p2

    .line 2202
    iput p1, p0, LApplication/CRunApp;->mouseX:I

    float-to-int p2, p3

    .line 2203
    iput p2, p0, LApplication/CRunApp;->mouseY:I

    .line 2205
    iget-object p3, p0, LApplication/CRunApp;->container:LObjects/CCCA;

    if-eqz p3, :cond_3

    .line 2206
    iget p3, p0, LApplication/CRunApp;->absoluteX:I

    sub-int/2addr p1, p3

    iput p1, p0, LApplication/CRunApp;->mouseX:I

    .line 2207
    iget p1, p0, LApplication/CRunApp;->absoluteY:I

    sub-int/2addr p2, p1

    iput p2, p0, LApplication/CRunApp;->mouseY:I

    .line 2210
    :cond_3
    iget p1, p0, LApplication/CRunApp;->mouseX:I

    if-ltz p1, :cond_6

    iget p2, p0, LApplication/CRunApp;->mouseY:I

    if-ltz p2, :cond_6

    iget p3, p0, LApplication/CRunApp;->gaCxWin:I

    if-gt p1, p3, :cond_6

    iget p1, p0, LApplication/CRunApp;->gaCyWin:I

    if-le p2, p1, :cond_4

    goto :goto_0

    .line 2213
    :cond_4
    iget-object p1, p0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz p1, :cond_6

    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    if-eqz p1, :cond_6

    .line 2215
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iget-wide v2, p0, LApplication/CRunApp;->doubleClickTimer:J

    sub-long/2addr p1, v2

    const-wide/16 v2, 0xc8

    const/4 p3, 0x0

    cmp-long v0, p1, v2

    if-gez v0, :cond_5

    .line 2217
    iget-object p1, p0, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    const/4 p2, 0x2

    invoke-virtual {p1, p3, p2}, LEvents/CEventProgram;->onMouseButton(II)V

    const-wide/16 p1, 0x0

    .line 2218
    iput-wide p1, p0, LApplication/CRunApp;->doubleClickTimer:J

    goto :goto_0

    .line 2222
    :cond_5
    iget-object p1, p0, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {p1, p3, v1}, LEvents/CEventProgram;->onMouseButton(II)V

    .line 2223
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, LApplication/CRunApp;->doubleClickTimer:J

    :cond_6
    :goto_0
    return-void
.end method

.method public openHFile(Ljava/lang/String;)LApplication/CRunApp$HFile;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "path"
        }
    .end annotation

    .line 1880
    new-instance v0, LApplication/CRunApp$HFile;

    invoke-direct {v0, p0}, LApplication/CRunApp$HFile;-><init>(LApplication/CRunApp;)V

    .line 1881
    sget-object v1, LRuntime/MMFRuntime;->packageName:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz p1, :cond_13

    .line 1883
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_13

    .line 1889
    invoke-static {p1}, Landroid/webkit/URLUtil;->isHttpUrl(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_11

    .line 1890
    invoke-static {p1}, Landroid/webkit/URLUtil;->isHttpsUrl(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_5

    .line 1911
    :cond_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1913
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1

    .line 1914
    invoke-virtual {p0, p1}, LApplication/CRunApp;->getEmbeddedFile(Ljava/lang/String;)LApplication/CEmbeddedFile;

    move-result-object v3

    goto :goto_0

    :cond_1
    move-object v3, v1

    :goto_0
    if-eqz v3, :cond_2

    .line 1918
    invoke-virtual {v3}, LApplication/CEmbeddedFile;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    iput-object p1, v0, LApplication/CRunApp$HFile;->stream:Ljava/io/InputStream;

    return-object v0

    .line 1926
    :cond_2
    :try_start_0
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    if-lt v3, v4, :cond_4

    .line 1927
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Is Legacy: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Environment;->isExternalStorageLegacy()Z

    move-result v5

    if-eqz v5, :cond_3

    const-string v5, "yes"

    goto :goto_1

    :cond_3
    const-string v5, "no"

    :goto_1
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, LRuntime/Log;->Log(Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    const-string v3, "Legacy implied"

    .line 1929
    invoke-static {v3}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1931
    :goto_2
    invoke-static {p1}, Landroid/webkit/URLUtil;->isAssetUrl(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 1933
    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean v3, v3, LRuntime/MMFRuntime;->obbAvailable:Z

    if-eqz v3, :cond_6

    .line 1935
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v2, p1}, LRuntime/MMFRuntime;->getInputStreamFromOBB(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    iput-object p1, v0, LApplication/CRunApp$HFile;->stream:Ljava/io/InputStream;

    .line 1936
    iget-object p1, v0, LApplication/CRunApp$HFile;->stream:Ljava/io/InputStream;

    if-eqz p1, :cond_5

    return-object v0

    .line 1939
    :cond_5
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1

    .line 1944
    :cond_6
    invoke-static {p1}, Landroid/webkit/URLUtil;->isFileUrl(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 1945
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    goto :goto_3

    .line 1947
    :cond_7
    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 1949
    :goto_3
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p1

    .line 1950
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v2}, LRuntime/MMFRuntime;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    .line 1951
    iput-object v1, v0, LApplication/CRunApp$HFile;->connection:Ljava/net/HttpURLConnection;

    .line 1952
    invoke-virtual {v2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    iput-object p1, v0, LApplication/CRunApp$HFile;->stream:Ljava/io/InputStream;

    goto/16 :goto_4

    .line 1954
    :cond_8
    invoke-static {p1}, Landroid/webkit/URLUtil;->isContentUrl(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 1956
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 1957
    iput-object v1, v0, LApplication/CRunApp$HFile;->connection:Ljava/net/HttpURLConnection;

    .line 1958
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v2, LRuntime/MMFRuntime;->resolver:Landroid/content/ContentResolver;

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    iput-object p1, v0, LApplication/CRunApp$HFile;->stream:Ljava/io/InputStream;

    goto/16 :goto_4

    .line 1960
    :cond_9
    sget-object v3, LRuntime/MMFRuntime;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, ".provider"

    if-nez v3, :cond_e

    .line 1962
    :try_start_1
    iput-object v1, v0, LApplication/CRunApp$HFile;->connection:Ljava/net/HttpURLConnection;

    .line 1963
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-gt v3, v4, :cond_c

    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v4, "android.permission.READ_EXTERNAL_STORAGE"

    .line 1964
    invoke-virtual {v3, v4}, LRuntime/MMFRuntime;->hasPermissionGranted(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 1966
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 1967
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    iput-object v2, v0, LApplication/CRunApp$HFile;->stream:Ljava/io/InputStream;

    goto/16 :goto_4

    .line 1970
    :cond_a
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {p1, v2}, LServices/CServices;->getUriFromFile(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_b

    .line 1972
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    .line 1973
    invoke-virtual {v4}, LRuntime/MMFRuntime;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1972
    invoke-static {p1, v3, v2}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 1975
    :cond_b
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v2, LRuntime/MMFRuntime;->resolver:Landroid/content/ContentResolver;

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    iput-object p1, v0, LApplication/CRunApp$HFile;->stream:Ljava/io/InputStream;

    goto :goto_4

    .line 1980
    :cond_c
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {p1, v2}, LServices/CServices;->getUriFromFile(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_d

    .line 1982
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, LRuntime/MMFRuntime;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3, v2}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 1986
    :cond_d
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v2, LRuntime/MMFRuntime;->resolver:Landroid/content/ContentResolver;

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    iput-object p1, v0, LApplication/CRunApp$HFile;->stream:Ljava/io/InputStream;

    goto :goto_4

    .line 1990
    :cond_e
    sget-object v3, LRuntime/MMFRuntime;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_10

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_10

    .line 1992
    iput-object v1, v0, LApplication/CRunApp$HFile;->connection:Ljava/net/HttpURLConnection;

    .line 1993
    invoke-static {p1}, LServices/CServices;->allowReadFileMode(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 1994
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    iput-object v2, v0, LApplication/CRunApp$HFile;->stream:Ljava/io/InputStream;

    goto :goto_4

    .line 1996
    :cond_f
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, LRuntime/MMFRuntime;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3, v2}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 1999
    sget-object v2, LRuntime/MMFRuntime;->resolver:Landroid/content/ContentResolver;

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    iput-object p1, v0, LApplication/CRunApp$HFile;->stream:Ljava/io/InputStream;

    goto :goto_4

    .line 2004
    :cond_10
    iput-object v1, v0, LApplication/CRunApp$HFile;->connection:Ljava/net/HttpURLConnection;

    .line 2005
    iput-object v1, v0, LApplication/CRunApp$HFile;->stream:Ljava/io/InputStream;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :goto_4
    return-object v0

    :catch_0
    move-exception p1

    .line 2011
    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    goto :goto_6

    .line 1894
    :cond_11
    :goto_5
    :try_start_2
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1895
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    iput-object p1, v0, LApplication/CRunApp$HFile;->connection:Ljava/net/HttpURLConnection;

    .line 1896
    iget-object p1, v0, LApplication/CRunApp$HFile;->connection:Ljava/net/HttpURLConnection;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 v2, 0xc8

    if-ne p1, v2, :cond_12

    .line 1899
    new-instance p1, Ljava/io/BufferedInputStream;

    iget-object v2, v0, LApplication/CRunApp$HFile;->connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {p1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object p1, v0, LApplication/CRunApp$HFile;->stream:Ljava/io/InputStream;

    return-object v0

    .line 1897
    :cond_12
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    :cond_13
    :goto_6
    return-object v1
.end method

.method public playApplication(Z)Z
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bOnlyRestartApp"
        }
    .end annotation

    .line 745
    iget-object v0, p0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    if-nez v0, :cond_1

    .line 751
    :goto_0
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->toRun:Ljava/util/Queue;

    monitor-enter v0

    .line 753
    :try_start_0
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v1, v1, LRuntime/MMFRuntime;->toRun:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 754
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    goto :goto_1

    .line 759
    :cond_0
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 754
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    .line 763
    :cond_1
    :goto_1
    iget-object v0, p0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v0, :cond_2

    .line 765
    iget v1, p0, LApplication/CRunApp;->gaCxWin:I

    iput v1, v0, LRunLoop/CRun;->rh3WindowSx:I

    .line 766
    iget-object v0, p0, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget v1, p0, LApplication/CRunApp;->gaCyWin:I

    iput v1, v0, LRunLoop/CRun;->rh3WindowSy:I

    .line 768
    iget-object v0, p0, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    if-eqz v0, :cond_2

    .line 770
    iget-object v0, p0, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, p0, LApplication/CRunApp;->gaCxWin:I

    iget-object v2, p0, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v2, v2, LApplication/CRunFrame;->leWidth:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, LApplication/CRunFrame;->leEditWinWidth:I

    .line 771
    iget-object v0, p0, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, p0, LApplication/CRunApp;->gaCyWin:I

    iget-object v2, p0, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v2, v2, LApplication/CRunFrame;->leHeight:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, LApplication/CRunFrame;->leEditWinHeight:I

    :cond_2
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 782
    :cond_3
    iget v4, p0, LApplication/CRunApp;->appRunningState:I

    const/4 v5, 0x6

    if-eqz v4, :cond_d

    if-eq v4, v0, :cond_b

    const/4 v6, 0x2

    if-eq v4, v6, :cond_9

    const/4 v6, 0x3

    const/4 v7, 0x4

    if-eq v4, v6, :cond_7

    if-eq v4, v7, :cond_5

    const/4 v6, 0x5

    if-eq v4, v6, :cond_4

    :goto_2
    goto :goto_3

    .line 862
    :cond_4
    invoke-virtual {p0}, LApplication/CRunApp;->endFrame()V

    goto :goto_4

    .line 847
    :cond_5
    invoke-virtual {p0}, LApplication/CRunApp;->loopFrameFadeOut()Z

    move-result v4

    if-nez v4, :cond_c

    .line 849
    invoke-virtual {p0}, LApplication/CRunApp;->endFrameFadeOut()Z

    .line 850
    iget v4, p0, LApplication/CRunApp;->appRunningState:I

    if-eq v4, v5, :cond_6

    if-nez v4, :cond_e

    .line 852
    :cond_6
    invoke-virtual {p0}, LApplication/CRunApp;->endFrame()V

    goto :goto_4

    .line 828
    :cond_7
    invoke-virtual {p0}, LApplication/CRunApp;->loopFrame()Z

    move-result v4

    if-nez v4, :cond_c

    .line 830
    invoke-virtual {p0}, LApplication/CRunApp;->startFrameFadeOut()Z

    move-result v4

    if-eqz v4, :cond_8

    .line 832
    iput v7, p0, LApplication/CRunApp;->appRunningState:I

    goto :goto_4

    .line 836
    :cond_8
    invoke-virtual {p0}, LApplication/CRunApp;->endFrame()V

    goto :goto_4

    .line 813
    :cond_9
    invoke-virtual {p0}, LApplication/CRunApp;->loopFrameFadeIn()Z

    move-result v4

    if-nez v4, :cond_c

    .line 815
    invoke-virtual {p0}, LApplication/CRunApp;->endFrameFadeIn()Z

    .line 816
    iget v4, p0, LApplication/CRunApp;->appRunningState:I

    if-eq v4, v5, :cond_a

    if-nez v4, :cond_e

    .line 818
    :cond_a
    invoke-virtual {p0}, LApplication/CRunApp;->endFrame()V

    goto :goto_4

    .line 803
    :cond_b
    invoke-virtual {p0}, LApplication/CRunApp;->startTheFrame()I

    move-result v2

    const-string v3, "startTheFrame() called"

    .line 805
    invoke-static {v3}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_c
    :goto_3
    const/4 v3, 0x0

    goto :goto_4

    .line 786
    :cond_d
    invoke-virtual {p0}, LApplication/CRunApp;->initGlobal()V

    .line 787
    iget v4, p0, LApplication/CRunApp;->startFrame:I

    iput v4, p0, LApplication/CRunApp;->nextFrame:I

    .line 788
    iput v0, p0, LApplication/CRunApp;->appRunningState:I

    .line 789
    invoke-virtual {p0}, LApplication/CRunApp;->killGlobalData()V

    if-eqz p1, :cond_e

    goto :goto_2

    :cond_e
    :goto_4
    if-ne v3, v0, :cond_f

    if-nez v2, :cond_f

    .line 868
    iget-boolean v4, p0, LApplication/CRunApp;->quit:Z

    if-eqz v4, :cond_3

    :cond_f
    if-eqz v2, :cond_10

    .line 873
    iput v5, p0, LApplication/CRunApp;->appRunningState:I

    .line 877
    :cond_10
    iget p1, p0, LApplication/CRunApp;->appRunningState:I

    if-ne p1, v5, :cond_11

    const/4 v0, 0x0

    :cond_11
    if-eqz v0, :cond_12

    .line 882
    iget-boolean p1, p0, LApplication/CRunApp;->threadNeedsStarting:Z

    if-eqz p1, :cond_12

    .line 884
    iput-boolean v1, p0, LApplication/CRunApp;->threadNeedsStarting:Z

    .line 885
    iget-object p1, p0, LApplication/CRunApp;->thread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :cond_12
    return v0
.end method

.method public retrieveHFile(Ljava/lang/String;LApplication/CRunApp$FileRetrievedHandler;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "path",
            "handler"
        }
    .end annotation

    .line 2028
    new-instance v0, LApplication/CRunApp$1;

    invoke-direct {v0, p0, p1, p2}, LApplication/CRunApp$1;-><init>(LApplication/CRunApp;Ljava/lang/String;LApplication/CRunApp$FileRetrievedHandler;)V

    .line 2079
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    .line 2080
    new-instance p2, Ljava/lang/Thread;

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setCursorPos(II)V
    .locals 0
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

    .line 2102
    iput p1, p0, LApplication/CRunApp;->mouseX:I

    .line 2103
    iput p2, p0, LApplication/CRunApp;->mouseY:I

    return-void
.end method

.method public setGlobalStringAt(ILjava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "value"
        }
    .end annotation

    .line 1683
    iget-object v0, p0, LApplication/CRunApp;->gStrings:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 1684
    iget-object v0, p0, LApplication/CRunApp;->gStrings:Ljava/util/ArrayList;

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1687
    :cond_0
    invoke-virtual {p0, p1}, LApplication/CRunApp;->checkGlobalString(I)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1690
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_0
    return-void
.end method

.method public setGlobalValueAt(ILExpressions/CValue;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "value"
        }
    .end annotation

    .line 1632
    iget-object v0, p0, LApplication/CRunApp;->gValues:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 1633
    iget-object v0, p0, LApplication/CRunApp;->gValues:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LExpressions/CValue;

    invoke-virtual {p1, p2}, LExpressions/CValue;->forceValue(LExpressions/CValue;)V

    goto :goto_0

    .line 1636
    :cond_0
    invoke-virtual {p0, p1}, LApplication/CRunApp;->checkGlobalValue(I)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1639
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LExpressions/CValue;

    invoke-virtual {p1, p2}, LExpressions/CValue;->forceValue(LExpressions/CValue;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setParentApp(LApplication/CRunApp;IILObjects/CCCA;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "pApp",
            "sFrame",
            "options",
            "c"
        }
    .end annotation

    .line 462
    iput-object p1, p0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    .line 463
    iput p3, p0, LApplication/CRunApp;->parentOptions:I

    .line 464
    iput p2, p0, LApplication/CRunApp;->startFrame:I

    .line 465
    iput-object p4, p0, LApplication/CRunApp;->container:LObjects/CCCA;

    return-void
.end method

.method public setSurfaceEnabled(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 398
    iget-object v0, p0, LApplication/CRunApp;->container:LObjects/CCCA;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 406
    iget-boolean p1, p0, LApplication/CRunApp;->init:Z

    if-nez p1, :cond_1

    iget-boolean p1, p0, LApplication/CRunApp;->surfaceEnabled:Z

    if-eqz p1, :cond_1

    return-void

    .line 409
    :cond_1
    iput-boolean v0, p0, LApplication/CRunApp;->init:Z

    const/4 p1, 0x1

    .line 411
    iput-boolean p1, p0, LApplication/CRunApp;->surfaceEnabled:Z

    const/4 v1, 0x0

    .line 412
    iput-object v1, p0, LApplication/CRunApp;->thread:Ljava/lang/Thread;

    .line 414
    new-instance v1, LRuntime/SurfaceView;

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-direct {v1, v2}, LRuntime/SurfaceView;-><init>(Landroid/content/Context;)V

    .line 417
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v2, v2, LRuntime/MMFRuntime;->mainView:LRuntime/MainView;

    invoke-virtual {v2, v1, v0}, LRuntime/MainView;->addView(Landroid/view/View;I)V

    .line 419
    new-instance v2, LRuntime/MainView$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3, v0, v0}, LRuntime/MainView$LayoutParams;-><init>(IIII)V

    invoke-virtual {v1, v2}, LRuntime/SurfaceView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 423
    invoke-virtual {v1, p1}, LRuntime/SurfaceView;->setFocusable(Z)V

    .line 424
    invoke-virtual {v1, p1}, LRuntime/SurfaceView;->setFocusableInTouchMode(Z)V

    .line 426
    invoke-virtual {v1}, LRuntime/SurfaceView;->requestFocus()Z

    .line 428
    invoke-virtual {v1, p1}, LRuntime/SurfaceView;->setPreserveContextOnPause(Z)V

    .line 455
    :cond_2
    iget-boolean p1, p0, LApplication/CRunApp;->init:Z

    if-eqz p1, :cond_3

    .line 456
    iput-boolean v0, p0, LApplication/CRunApp;->init:Z

    :cond_3
    return-void
.end method

.method public startApplication()Z
    .locals 1

    const/4 v0, 0x0

    .line 716
    iput v0, p0, LApplication/CRunApp;->appRunningState:I

    const/4 v0, -0x2

    .line 717
    iput v0, p0, LApplication/CRunApp;->currentFrame:I

    const-string v0, "CRunApp/addTouchAware"

    .line 719
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 720
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->touchManager:LRuntime/CTouchManager;

    invoke-virtual {v0, p0}, LRuntime/CTouchManager;->addTouchAware(LRuntime/ITouchAware;)V

    const/4 v0, 0x1

    return v0
.end method

.method public startFrameFadeIn()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public startFrameFadeOut()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public startTheFrame()I
    .locals 9

    .line 955
    iget v0, p0, LApplication/CRunApp;->nextFrame:I

    iget v1, p0, LApplication/CRunApp;->currentFrame:I

    const/4 v2, 0x1

    const/4 v3, 0x3

    const/4 v4, 0x0

    if-eq v0, v1, :cond_2

    .line 957
    iget v1, p0, LApplication/CRunApp;->frameOffset:I

    if-ge v0, v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget v0, p0, LApplication/CRunApp;->gaAppBorderColour:I

    :goto_0
    iput v0, p0, LApplication/CRunApp;->gaBorderColour:I

    .line 959
    new-instance v0, LApplication/CRunFrame;

    invoke-direct {v0, p0}, LApplication/CRunFrame;-><init>(LApplication/CRunApp;)V

    iput-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    .line 960
    iget v1, p0, LApplication/CRunApp;->nextFrame:I

    invoke-virtual {v0, v1}, LApplication/CRunFrame;->loadFullFrame(I)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, -0x1

    goto/16 :goto_1

    .line 965
    :cond_1
    iget v0, p0, LApplication/CRunApp;->nextFrame:I

    iput v0, p0, LApplication/CRunApp;->currentFrame:I

    return v4

    :cond_2
    const-string v0, "Starting new frame"

    .line 975
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 995
    iget-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iput v4, v0, LApplication/CRunFrame;->leY:I

    iput v4, v0, LApplication/CRunFrame;->leX:I

    .line 996
    iget-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iput v4, v0, LApplication/CRunFrame;->leLastScrlY:I

    iput v4, v0, LApplication/CRunFrame;->leLastScrlX:I

    .line 997
    iget-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iput-boolean v4, v0, LApplication/CRunFrame;->rhOK:Z

    .line 998
    iget-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iput v4, v0, LApplication/CRunFrame;->levelQuit:I

    .line 1000
    invoke-virtual {p0}, LApplication/CRunApp;->initScreenZoom()V

    .line 1003
    iget v0, p0, LApplication/CRunApp;->gaCxWin:I

    iget-object v1, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->leWidth:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1004
    iget v1, p0, LApplication/CRunApp;->gaCyWin:I

    iget-object v5, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v5, v5, LApplication/CRunFrame;->leHeight:I

    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 1005
    iget-object v5, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iput v0, v5, LApplication/CRunFrame;->leEditWinWidth:I

    .line 1006
    iget-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iput v1, v0, LApplication/CRunFrame;->leEditWinHeight:I

    .line 1008
    invoke-virtual {p0}, LApplication/CRunApp;->centerDisplay()V

    .line 1010
    iget-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget-boolean v0, v0, LApplication/CRunFrame;->haveUpdatedViewport:Z

    if-nez v0, :cond_3

    .line 1012
    iget-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iput-boolean v2, v0, LApplication/CRunFrame;->haveUpdatedViewport:Z

    .line 1013
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->updateViewport()V

    .line 1031
    :cond_3
    iget-object v0, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->evtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->getCollisionFlags()I

    move-result v0

    .line 1032
    iget-object v1, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    invoke-virtual {v1}, LApplication/CRunFrame;->getMaskBits()I

    move-result v1

    or-int/2addr v0, v1

    .line 1033
    iget-object v1, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v5, v1, LApplication/CRunFrame;->leFlags:I

    or-int/lit8 v5, v5, 0x20

    iput v5, v1, LApplication/CRunFrame;->leFlags:I

    .line 1034
    iget-object v1, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    const/4 v5, 0x0

    iput-object v5, v1, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    .line 1035
    iget-object v1, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->leFlags:I

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_4

    and-int/lit8 v1, v0, 0x3

    if-eqz v1, :cond_4

    .line 1039
    iget-object v1, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    const/16 v5, -0x40

    const/16 v6, -0x10

    iget v7, v1, LApplication/CRunFrame;->leWidth:I

    add-int/lit8 v7, v7, 0x40

    iget-object v8, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v8, v8, LApplication/CRunFrame;->leHeight:I

    add-int/lit8 v8, v8, 0x10

    invoke-static {v5, v6, v7, v8, v0}, LSprites/CColMask;->create(IIIII)LSprites/CColMask;

    move-result-object v0

    iput-object v0, v1, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    .line 1049
    :cond_4
    invoke-virtual {p0}, LApplication/CRunApp;->newResetCptVbl()V

    .line 1051
    iput v3, p0, LApplication/CRunApp;->appRunningState:I

    const/4 v0, 0x0

    .line 1056
    :goto_1
    invoke-virtual {p0}, LApplication/CRunApp;->centerDisplay()V

    .line 1059
    invoke-virtual {p0}, LApplication/CRunApp;->flushKeyboard()V

    .line 1062
    new-instance v1, LRunLoop/CRun;

    invoke-direct {v1, p0}, LRunLoop/CRun;-><init>(LApplication/CRunApp;)V

    iput-object v1, p0, LApplication/CRunApp;->run:LRunLoop/CRun;

    .line 1065
    iget-object v5, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget-object v5, v5, LApplication/CRunFrame;->fadeIn:LTransitions/CTransitionData;

    if-eqz v5, :cond_5

    goto :goto_2

    :cond_5
    const/4 v2, 0x0

    :goto_2
    invoke-virtual {v1, v2}, LRunLoop/CRun;->initRunLoop(Z)I

    .line 1066
    iget-object v1, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget-object v2, p0, LApplication/CRunApp;->run:LRunLoop/CRun;

    iput-object v2, v1, LApplication/CRunFrame;->rhPtr:LRunLoop/CRun;

    .line 1069
    iget-object v1, p0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget-object v1, v1, LApplication/CRunFrame;->fadeIn:LTransitions/CTransitionData;

    if-eqz v1, :cond_7

    .line 1072
    invoke-virtual {p0}, LApplication/CRunApp;->loopFrame()Z

    move-result v1

    if-nez v1, :cond_6

    const/4 v1, 0x5

    .line 1074
    iput v1, p0, LApplication/CRunApp;->appRunningState:I

    goto :goto_3

    .line 1078
    :cond_6
    invoke-virtual {p0}, LApplication/CRunApp;->startFrameFadeIn()Z

    move-result v1

    if-nez v1, :cond_8

    .line 1080
    iput v3, p0, LApplication/CRunApp;->appRunningState:I

    goto :goto_3

    .line 1086
    :cond_7
    iput v3, p0, LApplication/CRunApp;->appRunningState:I

    :cond_8
    :goto_3
    if-eqz v0, :cond_9

    const/4 v1, 0x6

    .line 1091
    iput v1, p0, LApplication/CRunApp;->appRunningState:I

    :cond_9
    return v0
.end method

.method public touchMoved(IFF)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "id",
            "x",
            "y"
        }
    .end annotation

    .line 2231
    iget v0, p0, LApplication/CRunApp;->touchCount:I

    if-eqz v0, :cond_0

    iget v0, p0, LApplication/CRunApp;->touchID:I

    if-ne p1, v0, :cond_0

    float-to-int p1, p2

    .line 2232
    iput p1, p0, LApplication/CRunApp;->mouseX:I

    float-to-int p2, p3

    .line 2233
    iput p2, p0, LApplication/CRunApp;->mouseY:I

    .line 2235
    iget-object p3, p0, LApplication/CRunApp;->container:LObjects/CCCA;

    if-eqz p3, :cond_0

    .line 2236
    iget p3, p0, LApplication/CRunApp;->absoluteX:I

    sub-int/2addr p1, p3

    iput p1, p0, LApplication/CRunApp;->mouseX:I

    .line 2237
    iget p1, p0, LApplication/CRunApp;->absoluteY:I

    sub-int/2addr p2, p1

    iput p2, p0, LApplication/CRunApp;->mouseY:I

    :cond_0
    return-void
.end method

.method public trackballMove(II)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "dx",
            "dy"
        }
    .end annotation

    .line 2165
    iget v0, p0, LApplication/CRunApp;->mouseX:I

    add-int/2addr v0, p1

    iput v0, p0, LApplication/CRunApp;->mouseX:I

    const/4 p1, 0x0

    if-gez v0, :cond_0

    .line 2168
    iput p1, p0, LApplication/CRunApp;->mouseX:I

    .line 2170
    :cond_0
    iget v0, p0, LApplication/CRunApp;->mouseX:I

    iget v1, p0, LApplication/CRunApp;->gaCxWin:I

    if-lt v0, v1, :cond_1

    add-int/lit8 v1, v1, -0x1

    .line 2172
    iput v1, p0, LApplication/CRunApp;->mouseX:I

    .line 2174
    :cond_1
    iget v0, p0, LApplication/CRunApp;->mouseY:I

    add-int/2addr v0, p2

    iput v0, p0, LApplication/CRunApp;->mouseY:I

    if-gez v0, :cond_2

    .line 2177
    iput p1, p0, LApplication/CRunApp;->mouseY:I

    .line 2179
    :cond_2
    iget p1, p0, LApplication/CRunApp;->mouseY:I

    iget p2, p0, LApplication/CRunApp;->gaCyWin:I

    if-lt p1, p2, :cond_3

    add-int/lit8 p2, p2, -0x1

    .line 2181
    iput p2, p0, LApplication/CRunApp;->mouseY:I

    :cond_3
    return-void
.end method

.method public updateWindowDimensions(II)V
    .locals 4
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

    .line 333
    iget v0, p0, LApplication/CRunApp;->nWindowUpdate:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, LApplication/CRunApp;->nWindowUpdate:I

    .line 335
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Updating window dimensions to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "x"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " (scaled "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p1, p1, LRuntime/MMFRuntime;->scaleX:F

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p1, p1, LRuntime/MMFRuntime;->scaleY:F

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 338
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p1, p1, LRuntime/MMFRuntime;->viewportX:I

    .line 339
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p2, p2, LRuntime/MMFRuntime;->viewportY:I

    .line 341
    iget-object v0, p0, LApplication/CRunApp;->container:LObjects/CCCA;

    :goto_0
    if-eqz v0, :cond_0

    int-to-float p1, p1

    .line 344
    iget v1, v0, LObjects/CCCA;->hoX:I

    iget-object v2, v0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, v2, LRuntime/MMFRuntime;->scaleX:F

    mul-float v1, v1, v2

    add-float/2addr p1, v1

    float-to-int p1, p1

    int-to-float p2, p2

    .line 345
    iget v1, v0, LObjects/CCCA;->hoY:I

    iget-object v2, v0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, v2, LRuntime/MMFRuntime;->scaleY:F

    mul-float v1, v1, v2

    add-float/2addr p2, v1

    float-to-int p2, p2

    .line 342
    iget-object v0, v0, LObjects/CCCA;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->container:LObjects/CCCA;

    goto :goto_0

    .line 348
    :cond_0
    iget v0, p0, LApplication/CRunApp;->gaCxWin:I

    int-to-float v0, v0

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->scaleX:F

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 349
    iget v1, p0, LApplication/CRunApp;->gaCyWin:I

    int-to-float v1, v1

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, v2, LRuntime/MMFRuntime;->scaleY:F

    mul-float v1, v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 351
    iget-object v2, p0, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    new-instance v3, LRuntime/MainView$LayoutParams;

    invoke-direct {v3, v0, v1, p1, p2}, LRuntime/MainView$LayoutParams;-><init>(IIII)V

    invoke-virtual {v2, v3}, LRuntime/ControlView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 p1, 0x40000000    # 2.0f

    .line 353
    invoke-static {v0, p1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 354
    invoke-static {v1, p1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 356
    iget-object v0, p0, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    invoke-virtual {v0, p2, p1}, LRuntime/ControlView;->measure(II)V

    .line 357
    iget-object p1, p0, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    invoke-virtual {p1}, LRuntime/ControlView;->invalidate()V

    .line 359
    iget-object p1, p0, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    invoke-virtual {p1}, LRuntime/ControlView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/ViewParent;->requestLayout()V

    return-void
.end method

.method public updateWindowPos()V
    .locals 3

    const/4 v0, 0x0

    .line 379
    iput v0, p0, LApplication/CRunApp;->absoluteX:I

    .line 380
    iput v0, p0, LApplication/CRunApp;->absoluteY:I

    .line 383
    iget-object v1, p0, LApplication/CRunApp;->container:LObjects/CCCA;

    if-eqz v1, :cond_0

    .line 385
    iget-object v2, p0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    iget v2, v2, LApplication/CRunApp;->absoluteX:I

    iget v1, v1, LObjects/CCCA;->hoX:I

    add-int/2addr v2, v1

    iget-object v1, p0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr v2, v1

    add-int/2addr v0, v2

    iput v0, p0, LApplication/CRunApp;->absoluteX:I

    .line 386
    iget v0, p0, LApplication/CRunApp;->absoluteY:I

    iget-object v1, p0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    iget v1, v1, LApplication/CRunApp;->absoluteY:I

    iget-object v2, p0, LApplication/CRunApp;->container:LObjects/CCCA;

    iget v2, v2, LObjects/CCCA;->hoY:I

    add-int/2addr v1, v2

    iget-object v2, p0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr v1, v2

    add-int/2addr v0, v1

    iput v0, p0, LApplication/CRunApp;->absoluteY:I

    :cond_0
    return-void
.end method
