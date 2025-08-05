.class public LExtensions/CRunGPGCloud;
.super LExtensions/CRunExtension;
.source "CRunGPGCloud.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LExtensions/CRunGPGCloud$SnapValue;
    }
.end annotation


# static fields
.field public static final ACTDELETEGAME:I = 0x3

.field public static final ACTDISPLAYUI:I = 0x4

.field public static final ACTLOADGAME:I = 0x1

.field public static final ACTREADGAME:I = 0x0

.field public static final ACTSAVEGAME:I = 0x2

.field public static final CNDDELETED:I = 0x3

.field public static final CNDERROR:I = 0x5

.field public static final CNDLAUNCHCLOSED:I = 0x4

.field public static final CNDLOADED:I = 0x2

.field public static final CNDREAD:I = 0x0

.field public static final CNDSAVED:I = 0x1

.field public static final CND_LAST:I = 0x6

.field public static final EXPERROR:I = 0x0

.field public static final EXPERRORSTR:I = 0x1

.field public static final EXPREADSNAPSHOTQTY:I = 0x2

.field public static final EXPSNAPSHOT:I = 0xa

.field public static final EXPSNAPSHOTDESC:I = 0x5

.field public static final EXPSNAPSHOTFILE:I = 0x3

.field public static final EXPSNAPSHOTICON:I = 0x6

.field public static final EXPSNAPSHOTLTIME:I = 0x9

.field public static final EXPSNAPSHOTPLAYER:I = 0x7

.field public static final EXPSNAPSHOTPLAYT:I = 0x8

.field public static final EXPSNAPSHOTTITLE:I = 0x4

.field static final MAX_SNAPSHOT_RESOLVE_RETRIES:I = 0x3

.field private static final RC_LIST_SAVED_GAMES:I = 0x232a

.field private static final RC_LOAD_SNAPSHOT:I = 0x232d

.field private static final RC_SAVE_SNAPSHOT:I = 0x232c

.field private static final RC_SELECT_SNAPSHOT:I = 0x232b


# instance fields
.field private Error:Ljava/lang/String;

.field public IconImages:[S

.field ImagesNumbers:S

.field private SaveData:Ljava/lang/String;

.field private SnapQty:I

.field private final activity:Landroid/app/Activity;

.field private appEndOn:Z

.field private currentSaveName:Ljava/lang/String;

.field private description:Ljava/lang/String;

.field private expRet:LExpressions/CValue;

.field private finalStatus:I

.field private imageType:Ljava/lang/String;

.field private mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

.field mLoadingDialog:LServices/CustomProgressDialog;

.field private mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

.field private mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

.field private nError:I

.field private resultActCode:I

.field signin_other_error:I

.field private snapValues:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "LExtensions/CRunGPGCloud$SnapValue;",
            ">;"
        }
    .end annotation
.end field

.field private timePlayed:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 181
    invoke-direct {p0}, LExtensions/CRunExtension;-><init>()V

    const/4 v0, 0x0

    .line 89
    iput-object v0, p0, LExtensions/CRunGPGCloud;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 107
    iput-object v0, p0, LExtensions/CRunGPGCloud;->mLoadingDialog:LServices/CustomProgressDialog;

    const/4 v0, 0x0

    .line 138
    iput-boolean v0, p0, LExtensions/CRunGPGCloud;->appEndOn:Z

    .line 250
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "signin_other_error"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->getStringResourceByName(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, LExtensions/CRunGPGCloud;->signin_other_error:I

    .line 182
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const/4 v0, 0x1

    sput-boolean v0, LRuntime/MMFRuntime;->GPGCloud:Z

    .line 183
    new-instance v0, LExpressions/CValue;

    invoke-direct {v0}, LExpressions/CValue;-><init>()V

    iput-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    .line 184
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iput-object v0, p0, LExtensions/CRunGPGCloud;->activity:Landroid/app/Activity;

    return-void
.end method

.method private RestoreAutoEnd()V
    .locals 2

    .line 166
    iget-boolean v0, p0, LExtensions/CRunGPGCloud;->appEndOn:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 167
    iput-boolean v0, p0, LExtensions/CRunGPGCloud;->appEndOn:Z

    .line 168
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v0, LApplication/CRunApp;->hdr2Options:I

    or-int/lit16 v1, v1, 0x400

    iput v1, v0, LApplication/CRunApp;->hdr2Options:I

    :cond_0
    return-void
.end method

.method private SuspendAutoEnd()V
    .locals 2

    .line 174
    iget-boolean v0, p0, LExtensions/CRunGPGCloud;->appEndOn:Z

    if-nez v0, :cond_0

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    if-eqz v0, :cond_0

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v0, v0, 0x400

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 175
    iput-boolean v0, p0, LExtensions/CRunGPGCloud;->appEndOn:Z

    .line 176
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v1, v1, -0x401

    iput v1, v0, LApplication/CRunApp;->hdr2Options:I

    :cond_0
    return-void
.end method

.method static synthetic access$002(LExtensions/CRunGPGCloud;I)I
    .locals 0

    .line 56
    iput p1, p0, LExtensions/CRunGPGCloud;->nError:I

    return p1
.end method

.method static synthetic access$1000(LExtensions/CRunGPGCloud;)Landroid/app/Activity;
    .locals 0

    .line 56
    iget-object p0, p0, LExtensions/CRunGPGCloud;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$102(LExtensions/CRunGPGCloud;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 56
    iput-object p1, p0, LExtensions/CRunGPGCloud;->Error:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$202(LExtensions/CRunGPGCloud;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 56
    iput-object p1, p0, LExtensions/CRunGPGCloud;->currentSaveName:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$300(LExtensions/CRunGPGCloud;)Landroid/util/SparseArray;
    .locals 0

    .line 56
    iget-object p0, p0, LExtensions/CRunGPGCloud;->snapValues:Landroid/util/SparseArray;

    return-object p0
.end method

.method static synthetic access$400(LExtensions/CRunGPGCloud;)Lcom/google/android/gms/games/SnapshotsClient;
    .locals 0

    .line 56
    iget-object p0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    return-object p0
.end method

.method static synthetic access$500(LExtensions/CRunGPGCloud;)V
    .locals 0

    .line 56
    invoke-direct {p0}, LExtensions/CRunGPGCloud;->RestoreAutoEnd()V

    return-void
.end method

.method static synthetic access$602(LExtensions/CRunGPGCloud;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 56
    iput-object p1, p0, LExtensions/CRunGPGCloud;->SaveData:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$700(LExtensions/CRunGPGCloud;Lcom/google/android/gms/games/snapshot/Snapshot;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, LExtensions/CRunGPGCloud;->writeSnapshot(Lcom/google/android/gms/games/snapshot/Snapshot;)V

    return-void
.end method

.method static synthetic access$800(LExtensions/CRunGPGCloud;Ljava/lang/Exception;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, LExtensions/CRunGPGCloud;->handleException(Ljava/lang/Exception;)V

    return-void
.end method

.method static synthetic access$902(LExtensions/CRunGPGCloud;I)I
    .locals 0

    .line 56
    iput p1, p0, LExtensions/CRunGPGCloud;->SnapQty:I

    return p1
.end method

.method private actDeleteGame(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 485
    iget-object v0, p0, LExtensions/CRunGPGCloud;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 487
    iget-object v0, p0, LExtensions/CRunGPGCloud;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->isSignedIn()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 488
    invoke-virtual {p0, p1}, LExtensions/CRunGPGCloud;->deleteSnapshot(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private actDisplayUI(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 493
    iget-object v0, p0, LExtensions/CRunGPGCloud;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 494
    invoke-direct {p0}, LExtensions/CRunGPGCloud;->SuspendAutoEnd()V

    .line 495
    iget-object v0, p0, LExtensions/CRunGPGCloud;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->isSignedIn()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 496
    invoke-virtual {p0, p1, v1, v1}, LExtensions/CRunGPGCloud;->showSnapshots(Ljava/lang/String;ZZ)V

    :cond_0
    return-void
.end method

.method private actLoadGame(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 465
    iget-object v0, p0, LExtensions/CRunGPGCloud;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunGPGCloud;->currentSaveName:Ljava/lang/String;

    .line 466
    iget-object v0, p0, LExtensions/CRunGPGCloud;->rh:LRunLoop/CRun;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 467
    iget-object v0, p0, LExtensions/CRunGPGCloud;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->isSignedIn()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 468
    invoke-virtual {p0, v0, p1}, LExtensions/CRunGPGCloud;->loadFromSnapshot(Lcom/google/android/gms/games/snapshot/SnapshotMetadata;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private actReadGame(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 459
    iget-object p1, p0, LExtensions/CRunGPGCloud;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->isSignedIn()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 460
    invoke-direct {p0}, LExtensions/CRunGPGCloud;->readSnapshots()V

    :cond_0
    return-void
.end method

.method private actSaveGame(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 473
    iget-object v0, p0, LExtensions/CRunGPGCloud;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunGPGCloud;->currentSaveName:Ljava/lang/String;

    .line 474
    iget-object v0, p0, LExtensions/CRunGPGCloud;->rh:LRunLoop/CRun;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunGPGCloud;->description:Ljava/lang/String;

    .line 475
    iget-object v0, p0, LExtensions/CRunGPGCloud;->rh:LRunLoop/CRun;

    const/4 v1, 0x2

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    int-to-long v0, v0

    iput-wide v0, p0, LExtensions/CRunGPGCloud;->timePlayed:J

    .line 476
    iget-object v0, p0, LExtensions/CRunGPGCloud;->rh:LRunLoop/CRun;

    const/4 v1, 0x3

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunGPGCloud;->imageType:Ljava/lang/String;

    .line 477
    iget-object v0, p0, LExtensions/CRunGPGCloud;->rh:LRunLoop/CRun;

    const/4 v1, 0x4

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunGPGCloud;->SaveData:Ljava/lang/String;

    .line 479
    iget-object p1, p0, LExtensions/CRunGPGCloud;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->isSignedIn()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 480
    invoke-virtual {p0, p1}, LExtensions/CRunGPGCloud;->saveSnapshot(Lcom/google/android/gms/games/snapshot/SnapshotMetadata;)V

    :cond_0
    return-void
.end method

.method private cndDeleted(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method private cndError(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method private cndLaunchClosed(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method private cndLoaded(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method private cndRead(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method private cndSaved(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method private expError()LExpressions/CValue;
    .locals 2

    .line 507
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunGPGCloud;->nError:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 508
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expErrorStr()LExpressions/CValue;
    .locals 2

    .line 513
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunGPGCloud;->Error:Ljava/lang/String;

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 514
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expReadSnapshotQty()LExpressions/CValue;
    .locals 2

    .line 519
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunGPGCloud;->SnapQty:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 520
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expSnapshot()LExpressions/CValue;
    .locals 2

    .line 609
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 610
    iget-object v0, p0, LExtensions/CRunGPGCloud;->SaveData:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 611
    iget-object v1, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 612
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expSnapshotDesc()LExpressions/CValue;
    .locals 2

    .line 549
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 550
    iget-object v0, p0, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 551
    iget-object v1, p0, LExtensions/CRunGPGCloud;->snapValues:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 552
    iget-object v1, p0, LExtensions/CRunGPGCloud;->snapValues:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGCloud$SnapValue;

    iget-object v0, v0, LExtensions/CRunGPGCloud$SnapValue;->Description:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 554
    iget-object v1, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 556
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expSnapshotFile()LExpressions/CValue;
    .locals 2

    .line 525
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 526
    iget-object v0, p0, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 527
    iget-object v1, p0, LExtensions/CRunGPGCloud;->snapValues:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 528
    iget-object v1, p0, LExtensions/CRunGPGCloud;->snapValues:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGCloud$SnapValue;

    iget-object v0, v0, LExtensions/CRunGPGCloud$SnapValue;->FileName:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 530
    iget-object v1, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 532
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expSnapshotIcon()LExpressions/CValue;
    .locals 2

    .line 561
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 562
    iget-object v0, p0, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 563
    iget-object v1, p0, LExtensions/CRunGPGCloud;->snapValues:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 564
    iget-object v1, p0, LExtensions/CRunGPGCloud;->snapValues:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGCloud$SnapValue;

    iget-object v0, v0, LExtensions/CRunGPGCloud$SnapValue;->Icon:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 566
    iget-object v1, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 568
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expSnapshotLastModify()LExpressions/CValue;
    .locals 2

    .line 597
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 598
    iget-object v0, p0, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 599
    iget-object v1, p0, LExtensions/CRunGPGCloud;->snapValues:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 600
    iget-object v1, p0, LExtensions/CRunGPGCloud;->snapValues:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGCloud$SnapValue;

    iget-wide v0, v0, LExtensions/CRunGPGCloud$SnapValue;->LastModify:J

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 602
    iget-object v1, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 604
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expSnapshotPlayedTime()LExpressions/CValue;
    .locals 2

    .line 585
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 586
    iget-object v0, p0, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 587
    iget-object v1, p0, LExtensions/CRunGPGCloud;->snapValues:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 588
    iget-object v1, p0, LExtensions/CRunGPGCloud;->snapValues:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGCloud$SnapValue;

    iget-wide v0, v0, LExtensions/CRunGPGCloud$SnapValue;->PlayedTime:J

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 590
    iget-object v1, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 592
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expSnapshotPlayer()LExpressions/CValue;
    .locals 2

    .line 573
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 574
    iget-object v0, p0, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 575
    iget-object v1, p0, LExtensions/CRunGPGCloud;->snapValues:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 576
    iget-object v1, p0, LExtensions/CRunGPGCloud;->snapValues:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGCloud$SnapValue;

    iget-object v0, v0, LExtensions/CRunGPGCloud$SnapValue;->Player:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 578
    iget-object v1, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 580
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expSnapshotTitle()LExpressions/CValue;
    .locals 2

    .line 537
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 538
    iget-object v0, p0, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 539
    iget-object v1, p0, LExtensions/CRunGPGCloud;->snapValues:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 540
    iget-object v1, p0, LExtensions/CRunGPGCloud;->snapValues:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGCloud$SnapValue;

    iget-object v0, v0, LExtensions/CRunGPGCloud$SnapValue;->Title:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 542
    iget-object v1, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 544
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGCloud;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private handleException(Ljava/lang/Exception;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "exception"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1164
    iput v0, p0, LExtensions/CRunGPGCloud;->finalStatus:I

    .line 1166
    instance-of v1, p1, Lcom/google/android/gms/common/api/ApiException;

    if-eqz v1, :cond_0

    .line 1167
    check-cast p1, Lcom/google/android/gms/common/api/ApiException;

    .line 1168
    invoke-virtual {p1}, Lcom/google/android/gms/common/api/ApiException;->getStatusCode()I

    move-result p1

    iput p1, p0, LExtensions/CRunGPGCloud;->finalStatus:I

    .line 1171
    :cond_0
    iget p1, p0, LExtensions/CRunGPGCloud;->finalStatus:I

    const/16 v1, 0x67ca

    const/4 v2, 0x5

    if-ne p1, v1, :cond_1

    const/16 p1, 0x3e9

    .line 1172
    iput p1, p0, LExtensions/CRunGPGCloud;->nError:I

    const-string p1, "Snapshot not found"

    .line 1173
    iput-object p1, p0, LExtensions/CRunGPGCloud;->Error:Ljava/lang/String;

    .line 1174
    iget-object p1, p0, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    invoke-virtual {p1, v2, v0}, LObjects/CExtension;->pushEvent(II)V

    const-string p1, "Error: Snapshot not found"

    .line 1175
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const/16 v1, 0x67cc

    if-ne p1, v1, :cond_2

    const/16 p1, 0x3ea

    .line 1178
    iput p1, p0, LExtensions/CRunGPGCloud;->nError:I

    const-string p1, "Snapshot contents unavailable"

    .line 1179
    iput-object p1, p0, LExtensions/CRunGPGCloud;->Error:Ljava/lang/String;

    .line 1180
    iget-object p1, p0, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    invoke-virtual {p1, v2, v0}, LObjects/CExtension;->pushEvent(II)V

    const-string p1, "Error: Snapshot contents unavailable"

    .line 1181
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const/16 v1, 0x67cf

    if-ne p1, v1, :cond_3

    const/16 p1, 0x3eb

    .line 1184
    iput p1, p0, LExtensions/CRunGPGCloud;->nError:I

    const-string p1, "Snapshot folder unavailable"

    .line 1185
    iput-object p1, p0, LExtensions/CRunGPGCloud;->Error:Ljava/lang/String;

    .line 1186
    iget-object p1, p0, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    invoke-virtual {p1, v2, v0}, LObjects/CExtension;->pushEvent(II)V

    const-string p1, "Error: Snapshot folder unavailable"

    .line 1187
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_3
    :goto_0
    const/4 p1, -0x1

    .line 1189
    iput p1, p0, LExtensions/CRunGPGCloud;->finalStatus:I

    return-void
.end method

.method private readSnapshots()V
    .locals 5

    .line 930
    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    if-nez v0, :cond_0

    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eqz v0, :cond_0

    .line 931
    iget-object v1, p0, LExtensions/CRunGPGCloud;->activity:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/google/android/gms/games/Games;->getSnapshotsClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)Lcom/google/android/gms/games/SnapshotsClient;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    .line 932
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    if-nez v0, :cond_1

    return-void

    .line 935
    :cond_1
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v2, "loading_from_cloud"

    invoke-virtual {v1, v2}, LRuntime/MMFRuntime;->getStringResourceByName(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, ""

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, LRuntime/MMFRuntime;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 936
    new-instance v1, LServices/CustomProgressDialog;

    iget-object v2, p0, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    invoke-virtual {v2}, LObjects/CExtension;->getControlsContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, v0}, LServices/CustomProgressDialog;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v1, p0, LExtensions/CRunGPGCloud;->mLoadingDialog:LServices/CustomProgressDialog;

    .line 937
    invoke-virtual {v1}, LServices/CustomProgressDialog;->showProgressDialog()V

    .line 939
    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    invoke-interface {v0, v4}, Lcom/google/android/gms/games/SnapshotsClient;->load(Z)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v1, LExtensions/CRunGPGCloud$11;

    invoke-direct {v1, p0}, LExtensions/CRunGPGCloud$11;-><init>(LExtensions/CRunGPGCloud;)V

    .line 940
    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method private resolveSnapshotConflict(ILjava/lang/String;ILcom/google/android/gms/games/snapshot/SnapshotMetadata;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            "requestCode",
            "conflictId",
            "retryCount",
            "snapshotMetadata"
        }
    .end annotation

    .line 1070
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Resolving conflict retry count = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " conflictid = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1071
    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    if-nez v0, :cond_0

    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eqz v0, :cond_0

    .line 1072
    iget-object v1, p0, LExtensions/CRunGPGCloud;->activity:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/google/android/gms/games/Games;->getSnapshotsClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)Lcom/google/android/gms/games/SnapshotsClient;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    .line 1073
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    if-nez v0, :cond_1

    return-void

    :cond_1
    if-eqz p4, :cond_2

    .line 1078
    invoke-interface {p4}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->getUniqueName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1079
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Opening snapshot by metadata: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1080
    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    invoke-interface {v0, p4}, Lcom/google/android/gms/games/SnapshotsClient;->open(Lcom/google/android/gms/games/snapshot/SnapshotMetadata;)Lcom/google/android/gms/tasks/Task;

    move-result-object p4

    goto :goto_0

    .line 1082
    :cond_2
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Opening snapshot by name: "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, LExtensions/CRunGPGCloud;->currentSaveName:Ljava/lang/String;

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1083
    iget-object p4, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    iget-object v0, p0, LExtensions/CRunGPGCloud;->currentSaveName:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-interface {p4, v0, v1}, Lcom/google/android/gms/games/SnapshotsClient;->open(Ljava/lang/String;Z)Lcom/google/android/gms/tasks/Task;

    move-result-object p4

    .line 1085
    :goto_0
    iget-object v0, p0, LExtensions/CRunGPGCloud;->activity:Landroid/app/Activity;

    new-instance v1, LExtensions/CRunGPGCloud$13;

    invoke-direct {v1, p0}, LExtensions/CRunGPGCloud$13;-><init>(LExtensions/CRunGPGCloud;)V

    invoke-virtual {p4, v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p4

    iget-object v0, p0, LExtensions/CRunGPGCloud;->activity:Landroid/app/Activity;

    new-instance v1, LExtensions/CRunGPGCloud$12;

    invoke-direct {v1, p0, p2, p1, p3}, LExtensions/CRunGPGCloud$12;-><init>(LExtensions/CRunGPGCloud;Ljava/lang/String;II)V

    .line 1090
    invoke-virtual {p4, v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method private selectSnapshotItem(ILjava/util/ArrayList;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "requestCode",
            "items"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Lcom/google/android/gms/games/snapshot/SnapshotMetadata;",
            ">;)V"
        }
    .end annotation

    .line 1009
    new-instance v0, Ljava/util/ArrayList;

    .line 1010
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1011
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;

    .line 1012
    invoke-interface {v1}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->freeze()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1014
    :cond_0
    new-instance p2, Landroid/content/Intent;

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-class v2, Lcom/clickteam/special/SelectSnapshotActivity;

    invoke-direct {p2, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "snapshotmetaList"

    .line 1015
    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 1018
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0, p2, p1}, LRuntime/MMFRuntime;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private selectSnapshotItem(ILjava/util/ArrayList;Ljava/lang/String;I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "requestCode",
            "items",
            "conflictId",
            "retryCount"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Lcom/google/android/gms/games/snapshot/Snapshot;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 992
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 993
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/games/snapshot/Snapshot;

    .line 994
    invoke-interface {v1}, Lcom/google/android/gms/games/snapshot/Snapshot;->getMetadata()Lcom/google/android/gms/games/snapshot/SnapshotMetadata;

    move-result-object v1

    invoke-interface {v1}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->freeze()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 996
    :cond_0
    new-instance p2, Landroid/content/Intent;

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-class v2, Lcom/clickteam/special/SelectSnapshotActivity;

    invoke-direct {p2, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "snapshotmetaList"

    .line 997
    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    const-string v0, "conflictId"

    .line 1000
    invoke-virtual {p2, v0, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p3, "retrycount"

    .line 1001
    invoke-virtual {p2, p3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p3, "Starting activity to select snapshot"

    .line 1003
    invoke-static {p3}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1004
    sget-object p3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p3, p2, p1}, LRuntime/MMFRuntime;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private writeSnapshot(Lcom/google/android/gms/games/snapshot/Snapshot;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "snapshot"
        }
    .end annotation

    .line 840
    invoke-interface {p1}, Lcom/google/android/gms/games/snapshot/Snapshot;->getSnapshotContents()Lcom/google/android/gms/games/snapshot/SnapshotContents;

    move-result-object v0

    iget-object v1, p0, LExtensions/CRunGPGCloud;->SaveData:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/google/android/gms/games/snapshot/SnapshotContents;->writeBytes([B)Z

    .line 843
    invoke-virtual {p0}, LExtensions/CRunGPGCloud;->getScreenImage()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 846
    new-instance v1, Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange$Builder;

    invoke-direct {v1}, Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange$Builder;-><init>()V

    .line 847
    invoke-virtual {v1, v0}, Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange$Builder;->setCoverImage(Landroid/graphics/Bitmap;)Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange$Builder;

    move-result-object v0

    iget-object v1, p0, LExtensions/CRunGPGCloud;->description:Ljava/lang/String;

    .line 848
    invoke-virtual {v0, v1}, Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange$Builder;->setDescription(Ljava/lang/String;)Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange$Builder;

    move-result-object v0

    iget-wide v1, p0, LExtensions/CRunGPGCloud;->timePlayed:J

    .line 849
    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange$Builder;->setPlayedTimeMillis(J)Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange$Builder;

    move-result-object v0

    .line 850
    invoke-virtual {v0}, Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange$Builder;->build()Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange;

    move-result-object v0

    goto :goto_0

    .line 853
    :cond_0
    new-instance v0, Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange$Builder;

    invoke-direct {v0}, Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange$Builder;-><init>()V

    iget-object v1, p0, LExtensions/CRunGPGCloud;->description:Ljava/lang/String;

    .line 854
    invoke-virtual {v0, v1}, Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange$Builder;->setDescription(Ljava/lang/String;)Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange$Builder;

    move-result-object v0

    iget-wide v1, p0, LExtensions/CRunGPGCloud;->timePlayed:J

    .line 855
    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange$Builder;->setPlayedTimeMillis(J)Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange$Builder;

    move-result-object v0

    .line 856
    invoke-virtual {v0}, Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange$Builder;->build()Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    .line 860
    iget-object v1, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    invoke-interface {v1, p1, v0}, Lcom/google/android/gms/games/SnapshotsClient;->commitAndClose(Lcom/google/android/gms/games/snapshot/Snapshot;Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object v1, p0, LExtensions/CRunGPGCloud;->activity:Landroid/app/Activity;

    new-instance v2, LExtensions/CRunGPGCloud$8;

    invoke-direct {v2, p0, v0}, LExtensions/CRunGPGCloud$8;-><init>(LExtensions/CRunGPGCloud;Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange;)V

    invoke-virtual {p1, v1, v2}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunGPGCloud;->activity:Landroid/app/Activity;

    new-instance v1, LExtensions/CRunGPGCloud$7;

    invoke-direct {v1, p0}, LExtensions/CRunGPGCloud$7;-><init>(LExtensions/CRunGPGCloud;)V

    .line 875
    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    :cond_1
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

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 372
    :cond_0
    invoke-direct {p0, p2}, LExtensions/CRunGPGCloud;->actDisplayUI(LActions/CActExtension;)V

    goto :goto_0

    .line 369
    :cond_1
    invoke-direct {p0, p2}, LExtensions/CRunGPGCloud;->actDeleteGame(LActions/CActExtension;)V

    goto :goto_0

    .line 366
    :cond_2
    invoke-direct {p0, p2}, LExtensions/CRunGPGCloud;->actSaveGame(LActions/CActExtension;)V

    goto :goto_0

    .line 363
    :cond_3
    invoke-direct {p0, p2}, LExtensions/CRunGPGCloud;->actLoadGame(LActions/CActExtension;)V

    goto :goto_0

    .line 360
    :cond_4
    invoke-direct {p0, p2}, LExtensions/CRunGPGCloud;->actReadGame(LActions/CActExtension;)V

    :goto_0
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

    if-eqz p1, :cond_5

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 348
    :cond_0
    invoke-direct {p0, p2}, LExtensions/CRunGPGCloud;->cndError(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 346
    :cond_1
    invoke-direct {p0, p2}, LExtensions/CRunGPGCloud;->cndLaunchClosed(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 344
    :cond_2
    invoke-direct {p0, p2}, LExtensions/CRunGPGCloud;->cndDeleted(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 342
    :cond_3
    invoke-direct {p0, p2}, LExtensions/CRunGPGCloud;->cndLoaded(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 340
    :cond_4
    invoke-direct {p0, p2}, LExtensions/CRunGPGCloud;->cndSaved(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 338
    :cond_5
    invoke-direct {p0, p2}, LExtensions/CRunGPGCloud;->cndRead(LConditions/CCndExtension;)Z

    move-result p1

    return p1
.end method

.method public continueRunObject()V
    .locals 3

    .line 243
    iget v0, p0, LExtensions/CRunGPGCloud;->resultActCode:I

    const/4 v1, 0x0

    const/16 v2, 0x232a

    if-ne v0, v2, :cond_0

    .line 244
    iget-object v0, p0, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    const/4 v2, 0x4

    invoke-virtual {v0, v2, v1}, LObjects/CExtension;->pushEvent(II)V

    .line 245
    :cond_0
    iput v1, p0, LExtensions/CRunGPGCloud;->resultActCode:I

    return-void
.end method

.method public createRunObject(LServices/CBinaryFile;LRunLoop/CCreateObjectInfo;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "file",
            "cob",
            "version"
        }
    .end annotation

    .line 194
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    .line 195
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    .line 196
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    .line 197
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    .line 198
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    const/16 p2, 0x15

    .line 199
    invoke-virtual {p1, p2}, LServices/CBinaryFile;->readString(I)Ljava/lang/String;

    const/4 p2, 0x2

    if-ne p3, p2, :cond_0

    const/16 p2, 0x301

    .line 201
    invoke-virtual {p1, p2}, LServices/CBinaryFile;->readString(I)Ljava/lang/String;

    .line 202
    :cond_0
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result p2

    iput-short p2, p0, LExtensions/CRunGPGCloud;->ImagesNumbers:S

    .line 203
    new-array p3, p2, [S

    iput-object p3, p0, LExtensions/CRunGPGCloud;->IconImages:[S

    const/4 p3, 0x0

    if-lez p2, :cond_2

    const/4 p2, 0x0

    .line 207
    :goto_0
    iget-short v0, p0, LExtensions/CRunGPGCloud;->ImagesNumbers:S

    if-ge p2, v0, :cond_1

    .line 209
    iget-object v0, p0, LExtensions/CRunGPGCloud;->IconImages:[S

    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result v1

    aput-short v1, v0, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 212
    :cond_1
    iget-object p1, p0, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    iget-object p2, p0, LExtensions/CRunGPGCloud;->IconImages:[S

    invoke-virtual {p1, p2}, LObjects/CExtension;->loadImageList([S)V

    .line 215
    :cond_2
    invoke-virtual {p0}, LExtensions/CRunGPGCloud;->instanceCTSignInClient()Lcom/clickteam/special/CTSignInClient;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunGPGCloud;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_3

    .line 218
    invoke-virtual {p1}, Lcom/clickteam/special/CTSignInClient;->getAccount()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunGPGCloud;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eqz p1, :cond_3

    .line 220
    iget-object p2, p0, LExtensions/CRunGPGCloud;->activity:Landroid/app/Activity;

    invoke-static {p2, p1}, Lcom/google/android/gms/games/Games;->getSnapshotsClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)Lcom/google/android/gms/games/SnapshotsClient;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    :cond_3
    const-string p1, ""

    .line 223
    iput-object p1, p0, LExtensions/CRunGPGCloud;->Error:Ljava/lang/String;

    .line 224
    iput p3, p0, LExtensions/CRunGPGCloud;->nError:I

    .line 225
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, LExtensions/CRunGPGCloud;->snapValues:Landroid/util/SparseArray;

    return p3
.end method

.method deleteSnapshot(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "snapshotName"
        }
    .end annotation

    if-eqz p1, :cond_3

    .line 641
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 643
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    if-nez v0, :cond_1

    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eqz v0, :cond_1

    .line 644
    iget-object v1, p0, LExtensions/CRunGPGCloud;->activity:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/google/android/gms/games/Games;->getSnapshotsClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)Lcom/google/android/gms/games/SnapshotsClient;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    .line 645
    :cond_1
    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    if-nez v0, :cond_2

    return-void

    :cond_2
    const/4 v1, 0x0

    .line 649
    invoke-interface {v0, p1, v1}, Lcom/google/android/gms/games/SnapshotsClient;->open(Ljava/lang/String;Z)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunGPGCloud;->activity:Landroid/app/Activity;

    new-instance v1, LExtensions/CRunGPGCloud$3;

    invoke-direct {v1, p0}, LExtensions/CRunGPGCloud$3;-><init>(LExtensions/CRunGPGCloud;)V

    .line 650
    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunGPGCloud;->activity:Landroid/app/Activity;

    new-instance v1, LExtensions/CRunGPGCloud$2;

    invoke-direct {v1, p0}, LExtensions/CRunGPGCloud$2;-><init>(LExtensions/CRunGPGCloud;)V

    .line 675
    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    :cond_3
    :goto_0
    return-void
.end method

.method public destroyRunObject(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFast"
        }
    .end annotation

    .line 231
    iget-object p1, p0, LExtensions/CRunGPGCloud;->snapValues:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->clear()V

    return-void
.end method

.method public expression(I)LExpressions/CValue;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    return-object p1

    .line 404
    :pswitch_0
    invoke-direct {p0}, LExtensions/CRunGPGCloud;->expSnapshot()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 402
    :pswitch_1
    invoke-direct {p0}, LExtensions/CRunGPGCloud;->expSnapshotLastModify()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 400
    :pswitch_2
    invoke-direct {p0}, LExtensions/CRunGPGCloud;->expSnapshotPlayedTime()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 398
    :pswitch_3
    invoke-direct {p0}, LExtensions/CRunGPGCloud;->expSnapshotPlayer()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 396
    :pswitch_4
    invoke-direct {p0}, LExtensions/CRunGPGCloud;->expSnapshotIcon()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 394
    :pswitch_5
    invoke-direct {p0}, LExtensions/CRunGPGCloud;->expSnapshotDesc()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 392
    :pswitch_6
    invoke-direct {p0}, LExtensions/CRunGPGCloud;->expSnapshotTitle()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 390
    :pswitch_7
    invoke-direct {p0}, LExtensions/CRunGPGCloud;->expSnapshotFile()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 388
    :pswitch_8
    invoke-direct {p0}, LExtensions/CRunGPGCloud;->expReadSnapshotQty()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 386
    :pswitch_9
    invoke-direct {p0}, LExtensions/CRunGPGCloud;->expErrorStr()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 384
    :pswitch_a
    invoke-direct {p0}, LExtensions/CRunGPGCloud;->expError()LExpressions/CValue;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getNumberOfConditions()I
    .locals 1

    const/4 v0, 0x6

    return v0
.end method

.method getScreenImage()Landroid/graphics/Bitmap;
    .locals 11

    .line 783
    iget-object v0, p0, LExtensions/CRunGPGCloud;->imageType:Ljava/lang/String;

    const-string v1, "screenshot"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 784
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->mainView:LRuntime/MainView;

    const/4 v3, 0x1

    .line 785
    invoke-virtual {v0, v3}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    .line 786
    invoke-virtual {v0}, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-static {v3}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 787
    invoke-virtual {v0, v1}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    .line 789
    sget-object v0, LRuntime/SurfaceView;->inst:LRuntime/SurfaceView;

    invoke-virtual {v0}, LRuntime/SurfaceView;->drawBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 791
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v5

    invoke-static {v1, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 792
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v5, 0x0

    .line 794
    invoke-virtual {v4, v0, v5, v5, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 795
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->viewportX:I

    neg-int v0, v0

    int-to-float v0, v0

    sget-object v5, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v5, v5, LRuntime/MMFRuntime;->viewportY:I

    neg-int v5, v5

    int-to-float v5, v5

    invoke-virtual {v4, v3, v0, v5, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-object v1

    .line 800
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGCloud;->imageType:Ljava/lang/String;

    const-string v3, "none"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object v2

    .line 803
    :cond_1
    iget-object v0, p0, LExtensions/CRunGPGCloud;->imageType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v3, 0x41

    if-ge v0, v3, :cond_4

    iget-object v0, p0, LExtensions/CRunGPGCloud;->imageType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x30

    if-lt v0, v1, :cond_4

    .line 804
    iget-object v0, p0, LExtensions/CRunGPGCloud;->imageType:Ljava/lang/String;

    invoke-static {v0}, LServices/CServices;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 805
    iget-object v1, p0, LExtensions/CRunGPGCloud;->IconImages:[S

    array-length v3, v1

    if-lez v3, :cond_4

    const/4 v3, -0x1

    if-eq v0, v3, :cond_4

    iget-short v3, p0, LExtensions/CRunGPGCloud;->ImagesNumbers:S

    if-ge v0, v3, :cond_4

    .line 806
    aget-short v0, v1, v0

    .line 807
    iget-object v1, p0, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    invoke-virtual {v1}, LObjects/CExtension;->getImageBank()LBanks/CImageBank;

    move-result-object v1

    invoke-virtual {v1, v0}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v0

    if-nez v0, :cond_2

    return-object v2

    .line 812
    :cond_2
    invoke-virtual {v0}, LBanks/CImage;->getRawPixels()[I

    move-result-object v4

    if-nez v4, :cond_3

    return-object v2

    .line 819
    :cond_3
    invoke-virtual {v0}, LBanks/CImage;->getWidth()I

    move-result v1

    invoke-virtual {v0}, LBanks/CImage;->getHeight()I

    move-result v2

    invoke-virtual {v0}, LBanks/CImage;->getFormat()Landroid/graphics/Bitmap$Config;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    const/4 v5, 0x0

    .line 821
    invoke-virtual {v0}, LBanks/CImage;->getWidth()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual {v0}, LBanks/CImage;->getWidth()I

    move-result v9

    invoke-virtual {v0}, LBanks/CImage;->getHeight()I

    move-result v10

    move-object v3, v1

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-object v1

    :cond_4
    return-object v2
.end method

.method public handleRunObject()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method instanceCTSignInClient()Lcom/clickteam/special/CTSignInClient;
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.clickteam.special.CTSignInClient"

    .line 144
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "getInstance"

    .line 146
    move-object v3, v0

    check-cast v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 147
    move-object v2, v0

    check-cast v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 148
    check-cast v1, Lcom/clickteam/special/CTSignInClient;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v1

    .line 153
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method loadFromSnapshot(Lcom/google/android/gms/games/snapshot/SnapshotMetadata;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0
        }
        names = {
            "snapshotMetadata",
            "loadText"
        }
    .end annotation

    .line 690
    iget-object v0, p0, LExtensions/CRunGPGCloud;->currentSaveName:Ljava/lang/String;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 693
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    if-nez v0, :cond_1

    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eqz v0, :cond_1

    .line 694
    iget-object v1, p0, LExtensions/CRunGPGCloud;->activity:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/google/android/gms/games/Games;->getSnapshotsClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)Lcom/google/android/gms/games/SnapshotsClient;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    .line 695
    :cond_1
    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    if-nez v0, :cond_2

    return-void

    .line 714
    :cond_2
    new-instance v0, LServices/CustomProgressDialog;

    iget-object v1, p0, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    invoke-virtual {v1}, LObjects/CExtension;->getControlsContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p2}, LServices/CustomProgressDialog;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, LExtensions/CRunGPGCloud;->mLoadingDialog:LServices/CustomProgressDialog;

    .line 715
    invoke-direct {p0}, LExtensions/CRunGPGCloud;->SuspendAutoEnd()V

    .line 716
    iget-object p2, p0, LExtensions/CRunGPGCloud;->mLoadingDialog:LServices/CustomProgressDialog;

    invoke-virtual {p2}, LServices/CustomProgressDialog;->showProgressDialog()V

    const/4 p2, 0x3

    if-eqz p1, :cond_3

    .line 723
    invoke-interface {p1}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->getUniqueName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 724
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Opening snapshot by metadata: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 725
    iget-object p2, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    invoke-interface {p2, p1}, Lcom/google/android/gms/games/SnapshotsClient;->open(Lcom/google/android/gms/games/snapshot/SnapshotMetadata;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    goto :goto_0

    .line 727
    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Opening snapshot by name: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, LExtensions/CRunGPGCloud;->currentSaveName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 728
    iget-object p1, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    iget-object v0, p0, LExtensions/CRunGPGCloud;->currentSaveName:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1, p2}, Lcom/google/android/gms/games/SnapshotsClient;->open(Ljava/lang/String;ZI)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    :goto_0
    if-nez p1, :cond_4

    return-void

    .line 735
    :cond_4
    new-instance p2, LExtensions/CRunGPGCloud$6;

    invoke-direct {p2, p0}, LExtensions/CRunGPGCloud$6;-><init>(LExtensions/CRunGPGCloud;)V

    invoke-virtual {p1, p2}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance p2, LExtensions/CRunGPGCloud$5;

    invoke-direct {p2, p0}, LExtensions/CRunGPGCloud$5;-><init>(LExtensions/CRunGPGCloud;)V

    .line 740
    invoke-virtual {p1, p2}, Lcom/google/android/gms/tasks/Task;->continueWith(Lcom/google/android/gms/tasks/Continuation;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance p2, LExtensions/CRunGPGCloud$4;

    invoke-direct {p2, p0}, LExtensions/CRunGPGCloud$4;-><init>(LExtensions/CRunGPGCloud;)V

    .line 763
    invoke-virtual {p1, p2}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    :cond_5
    :goto_1
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "requestCode",
            "resultCode",
            "intent"
        }
    .end annotation

    const/16 v0, 0x232a

    const-string v1, ""

    if-ne p1, v0, :cond_2

    if-eqz p3, :cond_1

    const-string p1, "com.google.android.gms.games.SNAPSHOT_METADATA"

    .line 255
    invoke-virtual {p3, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 258
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;

    .line 259
    invoke-interface {p1}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->getUniqueName()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, LExtensions/CRunGPGCloud;->currentSaveName:Ljava/lang/String;

    .line 260
    invoke-virtual {p0, p1, v1}, LExtensions/CRunGPGCloud;->loadFromSnapshot(Lcom/google/android/gms/games/snapshot/SnapshotMetadata;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string p1, "com.google.android.gms.games.SNAPSHOT_NEW"

    .line 261
    invoke-virtual {p3, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 263
    new-instance p1, Ljava/math/BigInteger;

    const/16 p2, 0x119

    new-instance p3, Ljava/util/Random;

    invoke-direct {p3}, Ljava/util/Random;-><init>()V

    invoke-direct {p1, p2, p3}, Ljava/math/BigInteger;-><init>(ILjava/util/Random;)V

    const/16 p2, 0xd

    invoke-virtual {p1, p2}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object p1

    .line 264
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "snapshotTemp-"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunGPGCloud;->currentSaveName:Ljava/lang/String;

    const/4 p1, 0x0

    .line 265
    invoke-virtual {p0, p1}, LExtensions/CRunGPGCloud;->saveSnapshot(Lcom/google/android/gms/games/snapshot/SnapshotMetadata;)V

    .line 268
    :cond_1
    :goto_0
    iput v0, p0, LExtensions/CRunGPGCloud;->resultActCode:I

    goto/16 :goto_2

    :cond_2
    const/16 v0, 0x232b

    const/4 v2, -0x1

    const-string v3, "snapshotmeta"

    if-ne p1, v0, :cond_4

    const-string p1, "Selected a snapshot!"

    .line 272
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    if-ne p2, v2, :cond_9

    if-eqz p3, :cond_3

    .line 274
    invoke-virtual {p3, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 277
    invoke-virtual {p3, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;

    .line 278
    invoke-interface {p1}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->getUniqueName()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, LExtensions/CRunGPGCloud;->currentSaveName:Ljava/lang/String;

    .line 279
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "ok - loading "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, LExtensions/CRunGPGCloud;->currentSaveName:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 280
    invoke-virtual {p0, p1, v1}, LExtensions/CRunGPGCloud;->loadFromSnapshot(Lcom/google/android/gms/games/snapshot/SnapshotMetadata;Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_3
    const-string p1, "Expected snapshot metadata but found none."

    .line 282
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_4
    const-string v0, "resolving "

    const/4 v4, 0x3

    const-string v5, "retrycount"

    const-string v6, "conflictId"

    const/16 v7, 0x232d

    if-ne p1, v7, :cond_7

    .line 288
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Loading a snapshot resultCode = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, LRuntime/Log;->Log(Ljava/lang/String;)V

    if-ne p2, v2, :cond_6

    if-eqz p3, :cond_6

    .line 290
    invoke-virtual {p3, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 292
    invoke-virtual {p3, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 293
    invoke-virtual {p3, v5, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 296
    invoke-virtual {p3, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p3

    check-cast p3, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;

    if-nez p2, :cond_5

    .line 298
    invoke-virtual {p0, p3, v1}, LExtensions/CRunGPGCloud;->loadFromSnapshot(Lcom/google/android/gms/games/snapshot/SnapshotMetadata;Ljava/lang/String;)V

    goto :goto_1

    .line 300
    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 301
    invoke-direct {p0, p1, p2, v2, p3}, LExtensions/CRunGPGCloud;->resolveSnapshotConflict(ILjava/lang/String;ILcom/google/android/gms/games/snapshot/SnapshotMetadata;)V

    .line 305
    :cond_6
    :goto_1
    iput v7, p0, LExtensions/CRunGPGCloud;->resultActCode:I

    goto :goto_2

    :cond_7
    const/16 v1, 0x232c

    if-ne p1, v1, :cond_9

    if-ne p2, v2, :cond_9

    if-eqz p3, :cond_9

    .line 311
    invoke-virtual {p3, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_9

    .line 313
    invoke-virtual {p3, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 314
    invoke-virtual {p3, v5, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 317
    invoke-virtual {p3, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p3

    check-cast p3, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;

    if-nez p2, :cond_8

    .line 319
    invoke-virtual {p0, p3}, LExtensions/CRunGPGCloud;->saveSnapshot(Lcom/google/android/gms/games/snapshot/SnapshotMetadata;)V

    goto :goto_2

    .line 321
    :cond_8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 322
    invoke-direct {p0, p1, p2, v1, p3}, LExtensions/CRunGPGCloud;->resolveSnapshotConflict(ILjava/lang/String;ILcom/google/android/gms/games/snapshot/SnapshotMetadata;)V

    .line 327
    :cond_9
    :goto_2
    invoke-direct {p0}, LExtensions/CRunGPGCloud;->RestoreAutoEnd()V

    return-void
.end method

.method public onError(Ljava/lang/Exception;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "e",
            "s"
        }
    .end annotation

    const/16 v0, 0x3eb

    .line 446
    iput v0, p0, LExtensions/CRunGPGCloud;->nError:I

    .line 447
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunGPGCloud;->Error:Ljava/lang/String;

    .line 448
    iget-object p1, p0, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    const/4 p2, 0x5

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, LObjects/CExtension;->pushEvent(II)V

    return-void
.end method

.method public pauseRunObject()V
    .locals 0

    return-void
.end method

.method processOpenDataOrConflict(ILcom/google/android/gms/games/SnapshotsClient$DataOrConflict;I)Lcom/google/android/gms/games/snapshot/Snapshot;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "requestCode",
            "result",
            "retryCount"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict<",
            "Lcom/google/android/gms/games/snapshot/Snapshot;",
            ">;I)",
            "Lcom/google/android/gms/games/snapshot/Snapshot;"
        }
    .end annotation

    add-int/lit8 p3, p3, 0x1

    .line 1036
    invoke-virtual {p2}, Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict;->isConflict()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1037
    invoke-virtual {p2}, Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/snapshot/Snapshot;

    return-object p1

    :cond_0
    const-string v0, "Open resulted in a conflict!"

    .line 1040
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1042
    invoke-virtual {p2}, Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict;->getConflict()Lcom/google/android/gms/games/SnapshotsClient$SnapshotConflict;

    move-result-object p2

    .line 1043
    invoke-virtual {p2}, Lcom/google/android/gms/games/SnapshotsClient$SnapshotConflict;->getSnapshot()Lcom/google/android/gms/games/snapshot/Snapshot;

    move-result-object v0

    .line 1044
    invoke-virtual {p2}, Lcom/google/android/gms/games/SnapshotsClient$SnapshotConflict;->getConflictingSnapshot()Lcom/google/android/gms/games/snapshot/Snapshot;

    move-result-object v1

    .line 1046
    new-instance v2, Ljava/util/ArrayList;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 1047
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1048
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1051
    invoke-virtual {p2}, Lcom/google/android/gms/games/SnapshotsClient$SnapshotConflict;->getConflictId()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v2, p2, p3}, LExtensions/CRunGPGCloud;->selectSnapshotItem(ILjava/util/ArrayList;Ljava/lang/String;I)V

    const/4 p1, 0x0

    return-object p1
.end method

.method processSnapshotOpenResult(ILcom/google/android/gms/games/SnapshotsClient$DataOrConflict;I)Lcom/google/android/gms/games/snapshot/Snapshot;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "requestCode",
            "result",
            "retryCount"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict<",
            "Lcom/google/android/gms/games/snapshot/Snapshot;",
            ">;I)",
            "Lcom/google/android/gms/games/snapshot/Snapshot;"
        }
    .end annotation

    add-int/lit8 p3, p3, 0x1

    .line 1137
    invoke-virtual {p2}, Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict;->isConflict()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1138
    invoke-virtual {p2}, Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/snapshot/Snapshot;

    return-object p1

    :cond_0
    const-string v0, "Open resulted in a conflict!"

    .line 1141
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1143
    invoke-virtual {p2}, Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict;->getConflict()Lcom/google/android/gms/games/SnapshotsClient$SnapshotConflict;

    move-result-object p2

    .line 1144
    invoke-virtual {p2}, Lcom/google/android/gms/games/SnapshotsClient$SnapshotConflict;->getSnapshot()Lcom/google/android/gms/games/snapshot/Snapshot;

    move-result-object v0

    .line 1145
    invoke-virtual {p2}, Lcom/google/android/gms/games/SnapshotsClient$SnapshotConflict;->getConflictingSnapshot()Lcom/google/android/gms/games/snapshot/Snapshot;

    move-result-object v1

    .line 1147
    new-instance v2, Ljava/util/ArrayList;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 1148
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1149
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1152
    invoke-virtual {p2}, Lcom/google/android/gms/games/SnapshotsClient$SnapshotConflict;->getConflictId()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v2, p2, p3}, LExtensions/CRunGPGCloud;->selectSnapshotItem(ILjava/util/ArrayList;Ljava/lang/String;I)V

    const/4 p1, 0x0

    return-object p1
.end method

.method saveSnapshot(Lcom/google/android/gms/games/snapshot/SnapshotMetadata;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "snapshotMetadata"
        }
    .end annotation

    .line 893
    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    if-nez v0, :cond_0

    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eqz v0, :cond_0

    .line 894
    iget-object v1, p0, LExtensions/CRunGPGCloud;->activity:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/google/android/gms/games/Games;->getSnapshotsClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)Lcom/google/android/gms/games/SnapshotsClient;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    .line 895
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    if-nez v0, :cond_1

    return-void

    :cond_1
    if-eqz p1, :cond_2

    .line 900
    invoke-interface {p1}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->getUniqueName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 901
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Opening snapshot by metadata: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 902
    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    invoke-interface {v0, p1}, Lcom/google/android/gms/games/SnapshotsClient;->open(Lcom/google/android/gms/games/snapshot/SnapshotMetadata;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    goto :goto_0

    .line 904
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Opening snapshot by name: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, LExtensions/CRunGPGCloud;->currentSaveName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 905
    iget-object p1, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    iget-object v0, p0, LExtensions/CRunGPGCloud;->currentSaveName:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Lcom/google/android/gms/games/SnapshotsClient;->open(Ljava/lang/String;Z)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    .line 907
    :goto_0
    iget-object v0, p0, LExtensions/CRunGPGCloud;->activity:Landroid/app/Activity;

    new-instance v1, LExtensions/CRunGPGCloud$10;

    invoke-direct {v1, p0}, LExtensions/CRunGPGCloud$10;-><init>(LExtensions/CRunGPGCloud;)V

    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunGPGCloud;->activity:Landroid/app/Activity;

    new-instance v1, LExtensions/CRunGPGCloud$9;

    invoke-direct {v1, p0}, LExtensions/CRunGPGCloud$9;-><init>(LExtensions/CRunGPGCloud;)V

    .line 912
    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method showSnapshots(Ljava/lang/String;ZZ)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "title",
            "allowAdd",
            "allowDelete"
        }
    .end annotation

    .line 620
    iget-object v0, p0, LExtensions/CRunGPGCloud;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/clickteam/special/CTSignInClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 621
    invoke-direct {p0}, LExtensions/CRunGPGCloud;->SuspendAutoEnd()V

    .line 622
    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    if-nez v0, :cond_0

    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eqz v0, :cond_0

    .line 623
    iget-object v1, p0, LExtensions/CRunGPGCloud;->activity:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/google/android/gms/games/Games;->getSnapshotsClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)Lcom/google/android/gms/games/SnapshotsClient;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    .line 624
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGCloud;->mSnapshotsClient:Lcom/google/android/gms/games/SnapshotsClient;

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x5

    .line 627
    invoke-interface {v0, p1, p2, p3, v1}, Lcom/google/android/gms/games/SnapshotsClient;->getSelectSnapshotIntent(Ljava/lang/String;ZZI)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    .line 630
    new-instance p2, LExtensions/CRunGPGCloud$1;

    invoke-direct {p2, p0}, LExtensions/CRunGPGCloud$1;-><init>(LExtensions/CRunGPGCloud;)V

    invoke-virtual {p1, p2}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    :cond_2
    return-void
.end method
