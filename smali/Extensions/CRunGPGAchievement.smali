.class public LExtensions/CRunGPGAchievement;
.super LExtensions/CRunExtension;
.source "CRunGPGAchievement.java"


# static fields
.field public static final ACTDISPLAYUI:I = 0x4

.field public static final ACTINCACHIEV:I = 0x2

.field public static final ACTREADACHIEV:I = 0x0

.field public static final ACTREADALL:I = 0x3

.field public static final ACTUNLOCK:I = 0x1

.field public static final CNDALLREADED:I = 0x3

.field public static final CNDAREADED:I = 0x0

.field public static final CNDASENT:I = 0x1

.field public static final CNDAUICLOSED:I = 0x4

.field public static final CNDAUNLOCKED:I = 0x2

.field public static final CNDERROR:I = 0x5

.field public static final CND_LAST:I = 0x6

.field public static final EXPERROR:I = 0x0

.field public static final EXPERRORSTR:I = 0x1

.field public static final EXPFINDINDEX:I = 0x12

.field public static final EXPGETACHDESC:I = 0x5

.field public static final EXPGETACHDESC2:I = 0x14

.field public static final EXPGETACHFORCURRENTSTEP:I = 0xd

.field public static final EXPGETACHFORCURRENTSTEP2:I = 0x1a

.field public static final EXPGETACHFORTOTALSTEPS:I = 0xe

.field public static final EXPGETACHFORTOTALSTEPS2:I = 0x1b

.field public static final EXPGETACHICON1:I = 0x6

.field public static final EXPGETACHICON12:I = 0x15

.field public static final EXPGETACHICON2:I = 0x8

.field public static final EXPGETACHICON22:I = 0x17

.field public static final EXPGETACHID:I = 0x3

.field public static final EXPGETACHNAME:I = 0x4

.field public static final EXPGETACHNAME2:I = 0x13

.field public static final EXPGETACHQTY:I = 0x2

.field public static final EXPGETACHSTATE:I = 0xb

.field public static final EXPGETACHSTATE2:I = 0x18

.field public static final EXPGETACHTIMESTAMP:I = 0x10

.field public static final EXPGETACHTIMESTAMP2:I = 0x1d

.field public static final EXPGETACHTOTALSTEPS:I = 0xf

.field public static final EXPGETACHTOTALSTEPS2:I = 0x1c

.field public static final EXPGETACHTYPE:I = 0xc

.field public static final EXPGETACHTYPE2:I = 0x19

.field public static final EXPGETACHVALUE:I = 0x7

.field public static final EXPGETACHVALUE2:I = 0x16

.field public static final EXPGETACHXPVALUE:I = 0x11

.field public static final EXPGETACHXPVALUE2:I = 0x1e

.field public static final EXPGETAINT:I = 0x9

.field public static final EXPGETASTR:I = 0xa

.field private static final RC_ACHIEVEMENTS:I = 0xd2f1


# instance fields
.field private AchResult:Ljava/lang/String;

.field private AchievementsQty:I

.field private Error:Ljava/lang/String;

.field private achHash:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/google/android/gms/games/achievement/AchievementEntity;",
            ">;"
        }
    .end annotation
.end field

.field private final activity:Landroid/app/Activity;

.field private appEndOn:Z

.field private checkStatus:Z

.field private expRet:LExpressions/CValue;

.field private mAchievementId:Ljava/lang/String;

.field private mAchievementsClient:Lcom/google/android/gms/games/AchievementsClient;

.field private mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

.field private nAchResult:I

.field private nError:I

.field private nReadType:I

.field private resultActCode:I

.field signin_other_error:I

.field private stillAlive:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 111
    invoke-direct {p0}, LExtensions/CRunExtension;-><init>()V

    const-string v0, ""

    .line 98
    iput-object v0, p0, LExtensions/CRunGPGAchievement;->mAchievementId:Ljava/lang/String;

    .line 99
    iput-object v0, p0, LExtensions/CRunGPGAchievement;->AchResult:Ljava/lang/String;

    const/4 v0, -0x1

    .line 100
    iput v0, p0, LExtensions/CRunGPGAchievement;->nAchResult:I

    const/4 v0, 0x0

    .line 101
    iput v0, p0, LExtensions/CRunGPGAchievement;->nReadType:I

    .line 139
    iput-boolean v0, p0, LExtensions/CRunGPGAchievement;->appEndOn:Z

    .line 200
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "signin_other_error"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->getStringResourceByName(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, LExtensions/CRunGPGAchievement;->signin_other_error:I

    .line 112
    new-instance v0, LExpressions/CValue;

    invoke-direct {v0}, LExpressions/CValue;-><init>()V

    iput-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    .line 113
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iput-object v0, p0, LExtensions/CRunGPGAchievement;->activity:Landroid/app/Activity;

    return-void
.end method

.method private RestoreAutoEnd()V
    .locals 2

    .line 142
    iget-boolean v0, p0, LExtensions/CRunGPGAchievement;->appEndOn:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 143
    iput-boolean v0, p0, LExtensions/CRunGPGAchievement;->appEndOn:Z

    .line 144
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

    .line 150
    iget-boolean v0, p0, LExtensions/CRunGPGAchievement;->appEndOn:Z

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

    .line 151
    iput-boolean v0, p0, LExtensions/CRunGPGAchievement;->appEndOn:Z

    .line 152
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v1, v1, -0x401

    iput v1, v0, LApplication/CRunApp;->hdr2Options:I

    :cond_0
    return-void
.end method

.method private WorkWithAchievements(Lcom/google/android/gms/games/AnnotatedData;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "res"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/games/AnnotatedData<",
            "Lcom/google/android/gms/games/achievement/AchievementBuffer;",
            ">;)V"
        }
    .end annotation

    .line 397
    monitor-enter p1

    .line 400
    :try_start_0
    invoke-virtual {p1}, Lcom/google/android/gms/games/AnnotatedData;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/games/achievement/AchievementBuffer;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/16 v0, 0x3ed

    .line 403
    iput v0, p0, LExtensions/CRunGPGAchievement;->nError:I

    const-string v0, "Problem Reading Achievements..."

    .line 404
    iput-object v0, p0, LExtensions/CRunGPGAchievement;->Error:Ljava/lang/String;

    .line 405
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    const/4 v2, 0x5

    invoke-virtual {v0, v2, v1}, LObjects/CExtension;->pushEvent(II)V

    .line 406
    monitor-exit p1

    return-void

    .line 409
    :cond_0
    invoke-virtual {v0}, Lcom/google/android/gms/games/achievement/AchievementBuffer;->getCount()I

    move-result v2

    iput v2, p0, LExtensions/CRunGPGAchievement;->AchievementsQty:I

    .line 411
    iput v1, p0, LExtensions/CRunGPGAchievement;->nError:I

    const-string v2, ""

    .line 412
    iput-object v2, p0, LExtensions/CRunGPGAchievement;->Error:Ljava/lang/String;

    .line 414
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    if-nez v2, :cond_1

    .line 415
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    iput-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    .line 417
    :cond_1
    iget v2, p0, LExtensions/CRunGPGAchievement;->nReadType:I

    if-nez v2, :cond_3

    .line 418
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->clear()V

    const/4 v2, 0x0

    .line 420
    :goto_0
    iget v3, p0, LExtensions/CRunGPGAchievement;->AchievementsQty:I

    if-ge v2, v3, :cond_2

    .line 421
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    new-instance v4, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v0, v2}, Lcom/google/android/gms/games/achievement/AchievementBuffer;->get(I)Lcom/google/android/gms/games/achievement/Achievement;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/google/android/gms/games/achievement/AchievementEntity;-><init>(Lcom/google/android/gms/games/achievement/Achievement;)V

    invoke-virtual {v3, v2, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 423
    :cond_2
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    const/4 v3, 0x3

    invoke-virtual {v2, v3, v1}, LObjects/CExtension;->pushEvent(II)V

    goto :goto_3

    :cond_3
    const/4 v2, 0x0

    .line 426
    :goto_1
    iget v3, p0, LExtensions/CRunGPGAchievement;->AchievementsQty:I

    if-ge v2, v3, :cond_8

    const-string v3, ""

    .line 429
    iput-object v3, p0, LExtensions/CRunGPGAchievement;->AchResult:Ljava/lang/String;

    const/4 v3, -0x1

    .line 430
    iput v3, p0, LExtensions/CRunGPGAchievement;->nAchResult:I

    .line 432
    new-instance v3, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v0, v2}, Lcom/google/android/gms/games/achievement/AchievementBuffer;->get(I)Lcom/google/android/gms/games/achievement/Achievement;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/google/android/gms/games/achievement/AchievementEntity;-><init>(Lcom/google/android/gms/games/achievement/Achievement;)V

    .line 433
    iget-object v4, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    new-instance v5, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v0, v2}, Lcom/google/android/gms/games/achievement/AchievementBuffer;->get(I)Lcom/google/android/gms/games/achievement/Achievement;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/google/android/gms/games/achievement/AchievementEntity;-><init>(Lcom/google/android/gms/games/achievement/Achievement;)V

    invoke-virtual {v4, v2, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 435
    iget-object v4, p0, LExtensions/CRunGPGAchievement;->mAchievementId:Ljava/lang/String;

    invoke-virtual {v3}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getAchievementId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 436
    invoke-virtual {v3}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getState()I

    move-result v2

    const/4 v4, 0x2

    if-eq v2, v4, :cond_5

    .line 438
    invoke-virtual {v3}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getFormattedCurrentSteps()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 440
    iput-object v2, p0, LExtensions/CRunGPGAchievement;->AchResult:Ljava/lang/String;

    .line 441
    :cond_4
    invoke-virtual {v3}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getCurrentSteps()I

    move-result v2

    iput v2, p0, LExtensions/CRunGPGAchievement;->nAchResult:I

    .line 443
    :cond_5
    invoke-virtual {v3}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getState()I

    move-result v2

    if-nez v2, :cond_6

    .line 444
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v2, v4, v1}, LObjects/CExtension;->pushEvent(II)V

    .line 446
    :cond_6
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v2, v1, v1}, LObjects/CExtension;->pushEvent(II)V

    goto :goto_2

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 450
    :cond_8
    :goto_2
    iput-boolean v1, p0, LExtensions/CRunGPGAchievement;->checkStatus:Z

    .line 453
    :goto_3
    invoke-virtual {v0}, Lcom/google/android/gms/games/achievement/AchievementBuffer;->release()V

    .line 454
    monitor-exit p1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :goto_4
    throw v0

    :goto_5
    goto :goto_4
.end method

.method static synthetic access$000(LExtensions/CRunGPGAchievement;)Z
    .locals 0

    .line 35
    iget-boolean p0, p0, LExtensions/CRunGPGAchievement;->stillAlive:Z

    return p0
.end method

.method static synthetic access$100(LExtensions/CRunGPGAchievement;Lcom/google/android/gms/games/AnnotatedData;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, LExtensions/CRunGPGAchievement;->WorkWithAchievements(Lcom/google/android/gms/games/AnnotatedData;)V

    return-void
.end method

.method static synthetic access$202(LExtensions/CRunGPGAchievement;I)I
    .locals 0

    .line 35
    iput p1, p0, LExtensions/CRunGPGAchievement;->nError:I

    return p1
.end method

.method static synthetic access$302(LExtensions/CRunGPGAchievement;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 35
    iput-object p1, p0, LExtensions/CRunGPGAchievement;->Error:Ljava/lang/String;

    return-object p1
.end method

.method private actDisplayUI(LActions/CActExtension;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 579
    iget-object p1, p0, LExtensions/CRunGPGAchievement;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/clickteam/special/CTSignInClient;->getAccount()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 581
    :cond_0
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, p0, LExtensions/CRunGPGAchievement;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    invoke-virtual {v0}, Lcom/clickteam/special/CTSignInClient;->getAccount()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/google/android/gms/games/Games;->getAchievementsClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)Lcom/google/android/gms/games/AchievementsClient;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunGPGAchievement;->mAchievementsClient:Lcom/google/android/gms/games/AchievementsClient;

    .line 582
    iget-object p1, p0, LExtensions/CRunGPGAchievement;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->isSignedIn()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, LExtensions/CRunGPGAchievement;->mAchievementsClient:Lcom/google/android/gms/games/AchievementsClient;

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    .line 583
    iput-boolean p1, p0, LExtensions/CRunGPGAchievement;->stillAlive:Z

    .line 584
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->SuspendAutoEnd()V

    .line 585
    iget-object p1, p0, LExtensions/CRunGPGAchievement;->mAchievementsClient:Lcom/google/android/gms/games/AchievementsClient;

    invoke-interface {p1}, Lcom/google/android/gms/games/AchievementsClient;->getAchievementsIntent()Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance v0, LExtensions/CRunGPGAchievement$8;

    invoke-direct {v0, p0}, LExtensions/CRunGPGAchievement$8;-><init>(LExtensions/CRunGPGAchievement;)V

    .line 586
    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance v0, LExtensions/CRunGPGAchievement$7;

    invoke-direct {v0, p0}, LExtensions/CRunGPGAchievement$7;-><init>(LExtensions/CRunGPGAchievement;)V

    .line 592
    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    :cond_1
    :goto_0
    return-void
.end method

.method private actIncAchiev(LActions/CActExtension;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 523
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    .line 524
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->rh:LRunLoop/CRun;

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 525
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, LExtensions/CRunGPGAchievement;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/clickteam/special/CTSignInClient;->getAccount()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 527
    :cond_0
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v3, p0, LExtensions/CRunGPGAchievement;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    invoke-virtual {v3}, Lcom/clickteam/special/CTSignInClient;->getAccount()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/google/android/gms/games/Games;->getAchievementsClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)Lcom/google/android/gms/games/AchievementsClient;

    move-result-object v1

    iput-object v1, p0, LExtensions/CRunGPGAchievement;->mAchievementsClient:Lcom/google/android/gms/games/AchievementsClient;

    .line 528
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->isSignedIn()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, LExtensions/CRunGPGAchievement;->mAchievementsClient:Lcom/google/android/gms/games/AchievementsClient;

    if-eqz v1, :cond_1

    .line 529
    iput-object v0, p0, LExtensions/CRunGPGAchievement;->mAchievementId:Ljava/lang/String;

    .line 530
    iput-boolean v2, p0, LExtensions/CRunGPGAchievement;->stillAlive:Z

    .line 531
    invoke-interface {v1, v0, p1}, Lcom/google/android/gms/games/AchievementsClient;->incrementImmediate(Ljava/lang/String;I)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance v0, LExtensions/CRunGPGAchievement$4;

    invoke-direct {v0, p0}, LExtensions/CRunGPGAchievement$4;-><init>(LExtensions/CRunGPGAchievement;)V

    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance v0, LExtensions/CRunGPGAchievement$3;

    invoke-direct {v0, p0}, LExtensions/CRunGPGAchievement$3;-><init>(LExtensions/CRunGPGAchievement;)V

    .line 538
    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    :cond_1
    :goto_0
    return-void
.end method

.method private actReadAchiev(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 459
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 460
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, LExtensions/CRunGPGAchievement;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/clickteam/special/CTSignInClient;->getAccount()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 462
    :cond_0
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v1, p0, LExtensions/CRunGPGAchievement;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    invoke-virtual {v1}, Lcom/clickteam/special/CTSignInClient;->getAccount()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/google/android/gms/games/Games;->getAchievementsClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)Lcom/google/android/gms/games/AchievementsClient;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunGPGAchievement;->mAchievementsClient:Lcom/google/android/gms/games/AchievementsClient;

    .line 463
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->isSignedIn()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, LExtensions/CRunGPGAchievement;->mAchievementsClient:Lcom/google/android/gms/games/AchievementsClient;

    if-eqz v0, :cond_1

    .line 464
    iput-object p1, p0, LExtensions/CRunGPGAchievement;->mAchievementId:Ljava/lang/String;

    const/4 p1, 0x1

    .line 465
    iput p1, p0, LExtensions/CRunGPGAchievement;->nReadType:I

    .line 466
    iput-boolean p1, p0, LExtensions/CRunGPGAchievement;->stillAlive:Z

    .line 467
    invoke-interface {v0, p1}, Lcom/google/android/gms/games/AchievementsClient;->load(Z)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance v0, LExtensions/CRunGPGAchievement$1;

    invoke-direct {v0, p0}, LExtensions/CRunGPGAchievement$1;-><init>(LExtensions/CRunGPGAchievement;)V

    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    :cond_1
    :goto_0
    return-void
.end method

.method private actReadAll(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 551
    iget-object p1, p0, LExtensions/CRunGPGAchievement;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/clickteam/special/CTSignInClient;->getAccount()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 553
    :cond_0
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, p0, LExtensions/CRunGPGAchievement;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    invoke-virtual {v0}, Lcom/clickteam/special/CTSignInClient;->getAccount()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/google/android/gms/games/Games;->getAchievementsClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)Lcom/google/android/gms/games/AchievementsClient;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunGPGAchievement;->mAchievementsClient:Lcom/google/android/gms/games/AchievementsClient;

    .line 554
    iget-object p1, p0, LExtensions/CRunGPGAchievement;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->isSignedIn()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, LExtensions/CRunGPGAchievement;->mAchievementsClient:Lcom/google/android/gms/games/AchievementsClient;

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 555
    iput v0, p0, LExtensions/CRunGPGAchievement;->nReadType:I

    const/4 v0, 0x1

    .line 556
    iput-boolean v0, p0, LExtensions/CRunGPGAchievement;->stillAlive:Z

    .line 557
    invoke-interface {p1, v0}, Lcom/google/android/gms/games/AchievementsClient;->load(Z)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunGPGAchievement;->activity:Landroid/app/Activity;

    new-instance v1, LExtensions/CRunGPGAchievement$6;

    invoke-direct {v1, p0}, LExtensions/CRunGPGAchievement$6;-><init>(LExtensions/CRunGPGAchievement;)V

    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunGPGAchievement;->activity:Landroid/app/Activity;

    new-instance v1, LExtensions/CRunGPGAchievement$5;

    invoke-direct {v1, p0}, LExtensions/CRunGPGAchievement$5;-><init>(LExtensions/CRunGPGAchievement;)V

    .line 566
    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    :cond_1
    :goto_0
    return-void
.end method

.method private actUnlock(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 491
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 492
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, LExtensions/CRunGPGAchievement;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/clickteam/special/CTSignInClient;->getAccount()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 494
    :cond_0
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v1, p0, LExtensions/CRunGPGAchievement;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    invoke-virtual {v1}, Lcom/clickteam/special/CTSignInClient;->getAccount()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/google/android/gms/games/Games;->getAchievementsClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)Lcom/google/android/gms/games/AchievementsClient;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunGPGAchievement;->mAchievementsClient:Lcom/google/android/gms/games/AchievementsClient;

    .line 495
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->isSignedIn()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, LExtensions/CRunGPGAchievement;->mAchievementsClient:Lcom/google/android/gms/games/AchievementsClient;

    if-eqz v0, :cond_1

    .line 496
    iput-object p1, p0, LExtensions/CRunGPGAchievement;->mAchievementId:Ljava/lang/String;

    const/4 v1, 0x1

    .line 497
    iput-boolean v1, p0, LExtensions/CRunGPGAchievement;->stillAlive:Z

    .line 498
    invoke-interface {v0, p1}, Lcom/google/android/gms/games/AchievementsClient;->unlockImmediate(Ljava/lang/String;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance v0, LExtensions/CRunGPGAchievement$2;

    invoke-direct {v0, p0}, LExtensions/CRunGPGAchievement$2;-><init>(LExtensions/CRunGPGAchievement;)V

    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    :cond_1
    :goto_0
    return-void
.end method

.method private cndAReaded(LConditions/CCndExtension;)Z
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

.method private cndASent(LConditions/CCndExtension;)Z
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

.method private cndAUIClosed(LConditions/CCndExtension;)Z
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

.method private cndAUnlocked(LConditions/CCndExtension;)Z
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

.method private cndAllReaded(LConditions/CCndExtension;)Z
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

.method private expError()LExpressions/CValue;
    .locals 2

    .line 609
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunGPGAchievement;->nError:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 610
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expErrorStr()LExpressions/CValue;
    .locals 2

    .line 615
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunGPGAchievement;->Error:Ljava/lang/String;

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 616
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAInt()LExpressions/CValue;
    .locals 2

    .line 698
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunGPGAchievement;->nAchResult:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 699
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAStr()LExpressions/CValue;
    .locals 2

    .line 704
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunGPGAchievement;->AchResult:Ljava/lang/String;

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 705
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchDesc()LExpressions/CValue;
    .locals 3

    .line 651
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 652
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 653
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 654
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v0}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getDescription()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 656
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 658
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchDescByID()LExpressions/CValue;
    .locals 4

    .line 824
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 825
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 826
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 827
    :goto_0
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 828
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 829
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v3}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getAchievementId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 830
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v2}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getDescription()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 832
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v3, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 836
    :cond_1
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchForCurrentStep()LExpressions/CValue;
    .locals 3

    .line 732
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 733
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 734
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 735
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v0}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getFormattedCurrentSteps()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 737
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 739
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchForCurrentStepByID()LExpressions/CValue;
    .locals 4

    .line 923
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 924
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 925
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 926
    :goto_0
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 927
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 928
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v3}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getAchievementId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 929
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v2}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getFormattedCurrentSteps()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 931
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v3, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 935
    :cond_1
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchForTotalSteps()LExpressions/CValue;
    .locals 3

    .line 744
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 745
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 746
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 747
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v0}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getFormattedTotalSteps()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 749
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 751
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchForTotalStepsByID()LExpressions/CValue;
    .locals 4

    .line 940
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 941
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 942
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 943
    :goto_0
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 944
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 945
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v3}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getAchievementId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 946
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v2}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getFormattedTotalSteps()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 948
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v3, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 952
    :cond_1
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchIcon1()LExpressions/CValue;
    .locals 3

    .line 663
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 664
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 665
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 666
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v0}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getUnlockedImageUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 668
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 670
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchIcon1ByID()LExpressions/CValue;
    .locals 4

    .line 841
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 842
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 843
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 844
    :goto_0
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 845
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 846
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v3}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getAchievementId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 847
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v2}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getUnlockedImageUrl()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 849
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v3, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 853
    :cond_1
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchIcon2()LExpressions/CValue;
    .locals 3

    .line 686
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 687
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 688
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 689
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v0}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getRevealedImageUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 691
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 693
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchIcon2ByID()LExpressions/CValue;
    .locals 4

    .line 874
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 875
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 876
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 877
    :goto_0
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 878
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 879
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v3}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getAchievementId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 880
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v2}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getRevealedImageUrl()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 882
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v3, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 886
    :cond_1
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchId()LExpressions/CValue;
    .locals 3

    .line 627
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 628
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 629
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 630
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v0}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getAchievementId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 632
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 634
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchName()LExpressions/CValue;
    .locals 3

    .line 639
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 640
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 641
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 642
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v0}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 644
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 646
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchNameByID()LExpressions/CValue;
    .locals 4

    .line 807
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 808
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 809
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 810
    :goto_0
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 811
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 812
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v3}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getAchievementId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 813
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v2}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 815
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v3, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 819
    :cond_1
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchQty()LExpressions/CValue;
    .locals 2

    .line 621
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunGPGAchievement;->AchievementsQty:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 622
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchState()LExpressions/CValue;
    .locals 3

    .line 710
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 711
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 712
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 713
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v0}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getState()I

    move-result v0

    .line 714
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 716
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchStateByID()LExpressions/CValue;
    .locals 4

    .line 891
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 892
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 893
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 894
    :goto_0
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 895
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 896
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v3}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getAchievementId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 897
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v2}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getState()I

    move-result v2

    .line 898
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v3, v2}, LExpressions/CValue;->forceInt(I)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 902
    :cond_1
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchTimeStamp()LExpressions/CValue;
    .locals 3

    .line 767
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 768
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 769
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 770
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v0}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getLastUpdatedTimestamp()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 772
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 774
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchTimeStampByID()LExpressions/CValue;
    .locals 4

    .line 973
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 974
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 975
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 976
    :goto_0
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 977
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 978
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v3}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getAchievementId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 979
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v2}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getLastUpdatedTimestamp()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 981
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v3, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 985
    :cond_1
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchTotalSteps()LExpressions/CValue;
    .locals 3

    .line 756
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 757
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 758
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 759
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v0}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getTotalSteps()I

    move-result v0

    .line 760
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 762
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchTotalStepsByID()LExpressions/CValue;
    .locals 4

    .line 957
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 958
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 959
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 960
    :goto_0
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 961
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 962
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v3}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getAchievementId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 963
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v2}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getTotalSteps()I

    move-result v2

    .line 964
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v3, v2}, LExpressions/CValue;->forceInt(I)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 968
    :cond_1
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchType()LExpressions/CValue;
    .locals 3

    .line 721
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 722
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 723
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 724
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v0}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getType()I

    move-result v0

    .line 725
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 727
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchTypeByID()LExpressions/CValue;
    .locals 4

    .line 907
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 908
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 909
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 910
    :goto_0
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 911
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 912
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v3}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getAchievementId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 913
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v2}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getType()I

    move-result v2

    .line 914
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v3, v2}, LExpressions/CValue;->forceInt(I)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 918
    :cond_1
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchValue()LExpressions/CValue;
    .locals 3

    .line 675
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 676
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 677
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 678
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v0}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getCurrentSteps()I

    move-result v0

    .line 679
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 681
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchValueByID()LExpressions/CValue;
    .locals 4

    .line 858
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 859
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 860
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 861
    :goto_0
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 862
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 863
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v3}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getAchievementId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 864
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v2}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getCurrentSteps()I

    move-result v2

    .line 865
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v3, v2}, LExpressions/CValue;->forceInt(I)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 869
    :cond_1
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchXPValue()LExpressions/CValue;
    .locals 3

    .line 779
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 780
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 781
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 782
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v0}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getXpValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 784
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 786
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetAchXPValueByID()LExpressions/CValue;
    .locals 4

    .line 990
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 991
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 992
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 993
    :goto_0
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 994
    iget-object v2, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 995
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v3}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getAchievementId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 996
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v2}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getXpValue()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 998
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v3, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1002
    :cond_1
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetIndexFromID()LExpressions/CValue;
    .locals 5

    .line 791
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 793
    iget-object v1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    .line 794
    :goto_0
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 795
    iget-object v3, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    .line 796
    iget-object v4, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/games/achievement/AchievementEntity;

    invoke-virtual {v4}, Lcom/google/android/gms/games/achievement/AchievementEntity;->getAchievementId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v1, v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    move v2, v1

    .line 801
    :cond_2
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    invoke-virtual {v0, v2}, LExpressions/CValue;->forceInt(I)V

    .line 802
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->expRet:LExpressions/CValue;

    return-object v0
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

    .line 271
    :cond_0
    invoke-direct {p0, p2}, LExtensions/CRunGPGAchievement;->actDisplayUI(LActions/CActExtension;)V

    goto :goto_0

    .line 268
    :cond_1
    invoke-direct {p0, p2}, LExtensions/CRunGPGAchievement;->actReadAll(LActions/CActExtension;)V

    goto :goto_0

    .line 265
    :cond_2
    invoke-direct {p0, p2}, LExtensions/CRunGPGAchievement;->actIncAchiev(LActions/CActExtension;)V

    goto :goto_0

    .line 262
    :cond_3
    invoke-direct {p0, p2}, LExtensions/CRunGPGAchievement;->actUnlock(LActions/CActExtension;)V

    goto :goto_0

    .line 259
    :cond_4
    invoke-direct {p0, p2}, LExtensions/CRunGPGAchievement;->actReadAchiev(LActions/CActExtension;)V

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

    .line 247
    :cond_0
    invoke-direct {p0, p2}, LExtensions/CRunGPGAchievement;->cndError(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 245
    :cond_1
    invoke-direct {p0, p2}, LExtensions/CRunGPGAchievement;->cndAUIClosed(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 243
    :cond_2
    invoke-direct {p0, p2}, LExtensions/CRunGPGAchievement;->cndAllReaded(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 241
    :cond_3
    invoke-direct {p0, p2}, LExtensions/CRunGPGAchievement;->cndAUnlocked(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 239
    :cond_4
    invoke-direct {p0, p2}, LExtensions/CRunGPGAchievement;->cndASent(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 237
    :cond_5
    invoke-direct {p0, p2}, LExtensions/CRunGPGAchievement;->cndAReaded(LConditions/CCndExtension;)Z

    move-result p1

    return p1
.end method

.method public continueRunObject()V
    .locals 3

    .line 192
    iget v0, p0, LExtensions/CRunGPGAchievement;->resultActCode:I

    const/4 v1, 0x0

    const v2, 0xd2f1

    if-ne v0, v2, :cond_0

    .line 193
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    const/4 v2, 0x4

    invoke-virtual {v0, v2, v1}, LObjects/CExtension;->pushEvent(II)V

    .line 194
    :cond_0
    iget v0, p0, LExtensions/CRunGPGAchievement;->resultActCode:I

    const/4 v2, -0x2

    if-ne v0, v2, :cond_1

    .line 195
    iget-object v0, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    const/4 v2, 0x5

    invoke-virtual {v0, v2, v1}, LObjects/CExtension;->pushEvent(II)V

    .line 197
    :cond_1
    iput v1, p0, LExtensions/CRunGPGAchievement;->resultActCode:I

    return-void
.end method

.method public createRunObject(LServices/CBinaryFile;LRunLoop/CCreateObjectInfo;I)Z
    .locals 0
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

    .line 165
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    .line 167
    iget-object p1, p0, LExtensions/CRunGPGAchievement;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-nez p1, :cond_0

    .line 168
    invoke-virtual {p0}, LExtensions/CRunGPGAchievement;->instanceCTSignInClient()Lcom/clickteam/special/CTSignInClient;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunGPGAchievement;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    :cond_0
    const/4 p1, 0x0

    .line 170
    iput p1, p0, LExtensions/CRunGPGAchievement;->nError:I

    const-string p2, ""

    .line 171
    iput-object p2, p0, LExtensions/CRunGPGAchievement;->Error:Ljava/lang/String;

    .line 172
    iput-boolean p1, p0, LExtensions/CRunGPGAchievement;->checkStatus:Z

    .line 173
    iput-boolean p1, p0, LExtensions/CRunGPGAchievement;->stillAlive:Z

    return p1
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

    const/4 p1, 0x0

    .line 179
    iput-object p1, p0, LExtensions/CRunGPGAchievement;->achHash:Landroid/util/SparseArray;

    const/4 p1, 0x0

    .line 180
    iput-boolean p1, p0, LExtensions/CRunGPGAchievement;->stillAlive:Z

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

    .line 343
    :pswitch_0
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchXPValueByID()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 341
    :pswitch_1
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchTimeStampByID()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 339
    :pswitch_2
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchTotalStepsByID()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 337
    :pswitch_3
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchForTotalStepsByID()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 335
    :pswitch_4
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchForCurrentStepByID()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 333
    :pswitch_5
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchTypeByID()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 331
    :pswitch_6
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchStateByID()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 329
    :pswitch_7
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchIcon2ByID()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 327
    :pswitch_8
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchValueByID()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 325
    :pswitch_9
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchIcon1ByID()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 323
    :pswitch_a
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchDescByID()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 321
    :pswitch_b
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchNameByID()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 319
    :pswitch_c
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetIndexFromID()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 317
    :pswitch_d
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchXPValue()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 315
    :pswitch_e
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchTimeStamp()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 313
    :pswitch_f
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchTotalSteps()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 311
    :pswitch_10
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchForTotalSteps()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 309
    :pswitch_11
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchForCurrentStep()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 307
    :pswitch_12
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchType()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 305
    :pswitch_13
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchState()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 303
    :pswitch_14
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAStr()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 301
    :pswitch_15
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAInt()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 299
    :pswitch_16
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchIcon2()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 297
    :pswitch_17
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchValue()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 295
    :pswitch_18
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchIcon1()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 293
    :pswitch_19
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchDesc()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 291
    :pswitch_1a
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchName()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 289
    :pswitch_1b
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchId()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 287
    :pswitch_1c
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expGetAchQty()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 285
    :pswitch_1d
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expErrorStr()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 283
    :pswitch_1e
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->expError()LExpressions/CValue;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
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

    .line 119
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "getInstance"

    .line 121
    move-object v3, v0

    check-cast v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 122
    move-object v2, v0

    check-cast v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 123
    check-cast v1, Lcom/clickteam/special/CTSignInClient;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v1

    .line 128
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x0
        }
        names = {
            "requestCode",
            "resultCode",
            "intent"
        }
    .end annotation

    const p3, 0xd2f1

    if-ne p1, p3, :cond_3

    if-nez p2, :cond_0

    .line 206
    iput p3, p0, LExtensions/CRunGPGAchievement;->resultActCode:I

    const/4 p1, 0x0

    .line 207
    iput p1, p0, LExtensions/CRunGPGAchievement;->nError:I

    const-string p2, ""

    .line 208
    iput-object p2, p0, LExtensions/CRunGPGAchievement;->Error:Ljava/lang/String;

    .line 209
    iget-object p2, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    const/4 p3, 0x4

    invoke-virtual {p2, p3, p1}, LObjects/CExtension;->activityEvent(II)V

    goto :goto_1

    :cond_0
    const/16 p1, 0x2711

    if-ne p2, p1, :cond_1

    .line 213
    iget-object p1, p0, LExtensions/CRunGPGAchievement;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    invoke-virtual {p1}, Lcom/clickteam/special/CTSignInClient;->signOutByUI()V

    goto :goto_0

    :cond_1
    const/16 p1, 0x2712

    if-ne p2, p1, :cond_2

    .line 215
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p2, p0, LExtensions/CRunGPGAchievement;->signin_other_error:I

    invoke-virtual {p1, p2}, LRuntime/MMFRuntime;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 216
    new-instance p2, Landroid/app/AlertDialog$Builder;

    sget-object p3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-direct {p2, p3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 217
    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const p2, 0x104000a

    const/4 p3, 0x0

    .line 218
    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 219
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_2
    :goto_0
    const/4 p1, -0x2

    .line 221
    iput p1, p0, LExtensions/CRunGPGAchievement;->resultActCode:I

    const/16 p1, 0x3ed

    .line 222
    iput p1, p0, LExtensions/CRunGPGAchievement;->nError:I

    const-string p1, "Problem Displaying Achievements ..."

    .line 223
    iput-object p1, p0, LExtensions/CRunGPGAchievement;->Error:Ljava/lang/String;

    .line 227
    :cond_3
    :goto_1
    invoke-direct {p0}, LExtensions/CRunGPGAchievement;->RestoreAutoEnd()V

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

    .line 385
    iput v0, p0, LExtensions/CRunGPGAchievement;->nError:I

    .line 386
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

    iput-object p1, p0, LExtensions/CRunGPGAchievement;->Error:Ljava/lang/String;

    .line 387
    iget-object p1, p0, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    const/4 p2, 0x5

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, LObjects/CExtension;->pushEvent(II)V

    return-void
.end method

.method public pauseRunObject()V
    .locals 0

    return-void
.end method
