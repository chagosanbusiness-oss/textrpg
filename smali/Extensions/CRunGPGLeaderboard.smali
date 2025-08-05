.class public LExtensions/CRunGPGLeaderboard;
.super LExtensions/CRunExtension;
.source "CRunGPGLeaderboard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LExtensions/CRunGPGLeaderboard$LBScore;,
        LExtensions/CRunGPGLeaderboard$LBLeaderboard;
    }
.end annotation


# static fields
.field public static final ACTDISPLAYSUI:I = 0x9

.field public static final ACTDISPLAYUI:I = 0x7

.field public static final ACTREADLEADBCS:I = 0x1

.field public static final ACTREADLEADBTS:I = 0x2

.field public static final ACTREQPLAYERSCORE:I = 0x8

.field public static final ACTREQUESTLIST:I = 0x0

.field public static final ACTSETLEADBID:I = 0x3

.field public static final ACTSUBMITSCORECUR:I = 0x6

.field public static final ACTSUBMITSCORERAW:I = 0x4

.field public static final ACTSUBMITSCORETIME:I = 0x5

.field public static final CNDONERROR:I = 0x6

.field public static final CNDONLEADCLOSE:I = 0x0

.field public static final CNDONREADSCORE:I = 0x5

.field public static final CNDONSCORESUBMIT:I = 0x4

.field public static final CNDREADLEADBCS:I = 0x2

.field public static final CNDREADLEADBS:I = 0x1

.field public static final CNDREADLEADBTS:I = 0x3

.field public static final CND_LAST:I = 0x7

.field public static final EXPERROR:I = 0x0

.field public static final EXPERRORSTR:I = 0x1

.field public static final EXPGETICON:I = 0x5

.field public static final EXPGETLBCSQTY:I = 0x14

.field public static final EXPGETLBDICONCS:I = 0x18

.field public static final EXPGETLBDICONTP:I = 0xf

.field public static final EXPGETLBDNAMECS:I = 0x17

.field public static final EXPGETLBDNAMETP:I = 0xe

.field public static final EXPGETLBDRANKCS:I = 0x15

.field public static final EXPGETLBDRANKTP:I = 0xc

.field public static final EXPGETLBDSCORECS:I = 0x16

.field public static final EXPGETLBDSCORETP:I = 0xd

.field public static final EXPGETLBRANKCS:I = 0x19

.field public static final EXPGETLBRANKTP:I = 0x10

.field public static final EXPGETLBRAWSCORECS:I = 0x1a

.field public static final EXPGETLBRAWSCORETP:I = 0x11

.field public static final EXPGETLBSICON:I = 0x9

.field public static final EXPGETLBSID:I = 0x7

.field public static final EXPGETLBSNAME:I = 0x8

.field public static final EXPGETLBSOR:I = 0xa

.field public static final EXPGETLBSQTY:I = 0x6

.field public static final EXPGETLBTAGCS:I = 0x1b

.field public static final EXPGETLBTAGTP:I = 0x12

.field public static final EXPGETLBTIMECS:I = 0x1c

.field public static final EXPGETLBTIMETP:I = 0x13

.field public static final EXPGETLBTSQTY:I = 0xb

.field public static final EXPGETNAME:I = 0x4

.field public static final EXPGETRANK:I = 0x2

.field public static final EXPGETSCORE:I = 0x3

.field private static final RC_LEADERBOARD:I = 0xd51b

.field private static final RC_LEADERBOARDS:I = 0xd51c


# instance fields
.field private CenteredScore:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "LExtensions/CRunGPGLeaderboard$LBScore;",
            ">;"
        }
    .end annotation
.end field

.field private CenteredScoreQty:I

.field private Error:Ljava/lang/String;

.field public LBID:Ljava/lang/String;

.field public LBIcon:Ljava/lang/String;

.field public LBName:Ljava/lang/String;

.field public LBOrder:I

.field private LB_Qty:I

.field private LEADERBOARD_ID:Ljava/lang/String;

.field private PlayerIcon:Ljava/lang/String;

.field private PlayerName:Ljava/lang/String;

.field private READ_CS_ID:Ljava/lang/String;

.field private READ_TS_ID:Ljava/lang/String;

.field private Rank:Ljava/lang/String;

.field private Score:Ljava/lang/String;

.field private TopScore:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "LExtensions/CRunGPGLeaderboard$LBScore;",
            ">;"
        }
    .end annotation
.end field

.field private TopScoreQty:I

.field private final activity:Landroid/app/Activity;

.field private appEndOn:Z

.field private expRet:LExpressions/CValue;

.field private leaderboardLists:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "LExtensions/CRunGPGLeaderboard$LBLeaderboard;",
            ">;"
        }
    .end annotation
.end field

.field private mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

.field private mLeaderboardsClient:Lcom/google/android/gms/games/LeaderboardsClient;

.field private mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

.field private nError:I

.field private resultActCode:I

.field signin_other_error:I

.field private stillAlive:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 192
    invoke-direct {p0}, LExtensions/CRunExtension;-><init>()V

    const/4 v0, 0x0

    .line 103
    iput-object v0, p0, LExtensions/CRunGPGLeaderboard;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    const/4 v0, 0x0

    .line 174
    iput-boolean v0, p0, LExtensions/CRunGPGLeaderboard;->appEndOn:Z

    .line 260
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "signin_other_error"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->getStringResourceByName(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, LExtensions/CRunGPGLeaderboard;->signin_other_error:I

    .line 193
    new-instance v0, LExpressions/CValue;

    invoke-direct {v0}, LExpressions/CValue;-><init>()V

    iput-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    .line 194
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iput-object v0, p0, LExtensions/CRunGPGLeaderboard;->activity:Landroid/app/Activity;

    return-void
.end method

.method private LeaderBoardSubmitScoreCheckResults(Lcom/google/android/gms/games/leaderboard/ScoreSubmissionData;IJ)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "scoreSubmissionData",
            "time_span",
            "value"
        }
    .end annotation

    .line 462
    iget-boolean v0, p0, LExtensions/CRunGPGLeaderboard;->stillAlive:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x6

    const/16 v1, 0x3ea

    const/4 v2, 0x0

    if-nez p1, :cond_1

    .line 466
    iput v1, p0, LExtensions/CRunGPGLeaderboard;->nError:I

    const-string p1, "Error when submitting score"

    .line 467
    iput-object p1, p0, LExtensions/CRunGPGLeaderboard;->Error:Ljava/lang/String;

    .line 468
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {p1, v0, v2}, LObjects/CExtension;->pushEvent(II)V

    return-void

    .line 472
    :cond_1
    monitor-enter p1

    .line 474
    :try_start_0
    invoke-virtual {p1, p2}, Lcom/google/android/gms/games/leaderboard/ScoreSubmissionData;->getScoreResult(I)Lcom/google/android/gms/games/leaderboard/ScoreSubmissionData$Result;

    move-result-object p2

    iget-wide v3, p2, Lcom/google/android/gms/games/leaderboard/ScoreSubmissionData$Result;->rawScore:J

    cmp-long p2, v3, p3

    if-nez p2, :cond_2

    .line 475
    iget-object p2, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    const/4 p3, 0x4

    invoke-virtual {p2, p3, v2}, LObjects/CExtension;->pushEvent(II)V

    goto :goto_0

    .line 478
    :cond_2
    iput v1, p0, LExtensions/CRunGPGLeaderboard;->nError:I

    const-string p2, "Error when submitting score"

    .line 479
    iput-object p2, p0, LExtensions/CRunGPGLeaderboard;->Error:Ljava/lang/String;

    .line 480
    iget-object p2, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {p2, v0, v2}, LObjects/CExtension;->pushEvent(II)V

    .line 482
    :goto_0
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2
.end method

.method private RestoreAutoEnd()V
    .locals 2

    .line 177
    iget-boolean v0, p0, LExtensions/CRunGPGLeaderboard;->appEndOn:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 178
    iput-boolean v0, p0, LExtensions/CRunGPGLeaderboard;->appEndOn:Z

    .line 179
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

    .line 185
    iget-boolean v0, p0, LExtensions/CRunGPGLeaderboard;->appEndOn:Z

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

    .line 186
    iput-boolean v0, p0, LExtensions/CRunGPGLeaderboard;->appEndOn:Z

    .line 187
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v1, v1, -0x401

    iput v1, v0, LApplication/CRunApp;->hdr2Options:I

    :cond_0
    return-void
.end method

.method static synthetic access$002(LExtensions/CRunGPGLeaderboard;I)I
    .locals 0

    .line 35
    iput p1, p0, LExtensions/CRunGPGLeaderboard;->nError:I

    return p1
.end method

.method static synthetic access$1000(LExtensions/CRunGPGLeaderboard;Lcom/google/android/gms/games/leaderboard/ScoreSubmissionData;IJ)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2, p3, p4}, LExtensions/CRunGPGLeaderboard;->LeaderBoardSubmitScoreCheckResults(Lcom/google/android/gms/games/leaderboard/ScoreSubmissionData;IJ)V

    return-void
.end method

.method static synthetic access$102(LExtensions/CRunGPGLeaderboard;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 35
    iput-object p1, p0, LExtensions/CRunGPGLeaderboard;->Error:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1102(LExtensions/CRunGPGLeaderboard;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 35
    iput-object p1, p0, LExtensions/CRunGPGLeaderboard;->Score:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1202(LExtensions/CRunGPGLeaderboard;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 35
    iput-object p1, p0, LExtensions/CRunGPGLeaderboard;->Rank:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1302(LExtensions/CRunGPGLeaderboard;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 35
    iput-object p1, p0, LExtensions/CRunGPGLeaderboard;->PlayerName:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1402(LExtensions/CRunGPGLeaderboard;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 35
    iput-object p1, p0, LExtensions/CRunGPGLeaderboard;->PlayerIcon:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$200(LExtensions/CRunGPGLeaderboard;)Z
    .locals 0

    .line 35
    iget-boolean p0, p0, LExtensions/CRunGPGLeaderboard;->stillAlive:Z

    return p0
.end method

.method static synthetic access$300(LExtensions/CRunGPGLeaderboard;)Landroid/util/SparseArray;
    .locals 0

    .line 35
    iget-object p0, p0, LExtensions/CRunGPGLeaderboard;->leaderboardLists:Landroid/util/SparseArray;

    return-object p0
.end method

.method static synthetic access$402(LExtensions/CRunGPGLeaderboard;I)I
    .locals 0

    .line 35
    iput p1, p0, LExtensions/CRunGPGLeaderboard;->LB_Qty:I

    return p1
.end method

.method static synthetic access$500(LExtensions/CRunGPGLeaderboard;)Landroid/util/SparseArray;
    .locals 0

    .line 35
    iget-object p0, p0, LExtensions/CRunGPGLeaderboard;->CenteredScore:Landroid/util/SparseArray;

    return-object p0
.end method

.method static synthetic access$602(LExtensions/CRunGPGLeaderboard;I)I
    .locals 0

    .line 35
    iput p1, p0, LExtensions/CRunGPGLeaderboard;->CenteredScoreQty:I

    return p1
.end method

.method static synthetic access$700(LExtensions/CRunGPGLeaderboard;)I
    .locals 0

    .line 35
    iget p0, p0, LExtensions/CRunGPGLeaderboard;->TopScoreQty:I

    return p0
.end method

.method static synthetic access$712(LExtensions/CRunGPGLeaderboard;I)I
    .locals 1

    .line 35
    iget v0, p0, LExtensions/CRunGPGLeaderboard;->TopScoreQty:I

    add-int/2addr v0, p1

    iput v0, p0, LExtensions/CRunGPGLeaderboard;->TopScoreQty:I

    return v0
.end method

.method static synthetic access$800(LExtensions/CRunGPGLeaderboard;)Landroid/util/SparseArray;
    .locals 0

    .line 35
    iget-object p0, p0, LExtensions/CRunGPGLeaderboard;->TopScore:Landroid/util/SparseArray;

    return-object p0
.end method

.method static synthetic access$900(LExtensions/CRunGPGLeaderboard;)Lcom/google/android/gms/games/LeaderboardsClient;
    .locals 0

    .line 35
    iget-object p0, p0, LExtensions/CRunGPGLeaderboard;->mLeaderboardsClient:Lcom/google/android/gms/games/LeaderboardsClient;

    return-object p0
.end method

.method private actDisplayLBUI(LActions/CActExtension;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 739
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->fillAccount()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 741
    :cond_0
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/clickteam/special/CTSignInClient;->isConnected()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->LEADERBOARD_ID:Ljava/lang/String;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0x8

    if-le p1, v0, :cond_1

    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->mLeaderboardsClient:Lcom/google/android/gms/games/LeaderboardsClient;

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    .line 742
    iput-boolean p1, p0, LExtensions/CRunGPGLeaderboard;->stillAlive:Z

    .line 743
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->SuspendAutoEnd()V

    .line 744
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->mLeaderboardsClient:Lcom/google/android/gms/games/LeaderboardsClient;

    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->LEADERBOARD_ID:Ljava/lang/String;

    invoke-interface {p1, v0}, Lcom/google/android/gms/games/LeaderboardsClient;->getLeaderboardIntent(Ljava/lang/String;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance v0, LExtensions/CRunGPGLeaderboard$14;

    invoke-direct {v0, p0}, LExtensions/CRunGPGLeaderboard$14;-><init>(LExtensions/CRunGPGLeaderboard;)V

    .line 745
    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance v0, LExtensions/CRunGPGLeaderboard$13;

    invoke-direct {v0, p0}, LExtensions/CRunGPGLeaderboard$13;-><init>(LExtensions/CRunGPGLeaderboard;)V

    .line 750
    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    :cond_1
    return-void
.end method

.method private actDisplayLBsUI(LActions/CActExtension;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 819
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->fillAccount()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 821
    :cond_0
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/clickteam/special/CTSignInClient;->isConnected()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    .line 822
    iput-boolean p1, p0, LExtensions/CRunGPGLeaderboard;->stillAlive:Z

    .line 823
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->SuspendAutoEnd()V

    .line 824
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->mLeaderboardsClient:Lcom/google/android/gms/games/LeaderboardsClient;

    invoke-interface {p1}, Lcom/google/android/gms/games/LeaderboardsClient;->getAllLeaderboardsIntent()Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance v0, LExtensions/CRunGPGLeaderboard$18;

    invoke-direct {v0, p0}, LExtensions/CRunGPGLeaderboard$18;-><init>(LExtensions/CRunGPGLeaderboard;)V

    .line 825
    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance v0, LExtensions/CRunGPGLeaderboard$17;

    invoke-direct {v0, p0}, LExtensions/CRunGPGLeaderboard$17;-><init>(LExtensions/CRunGPGLeaderboard;)V

    .line 831
    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    :cond_1
    return-void
.end method

.method private actReadCenterScoreLB(LActions/CActExtension;)V
    .locals 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 528
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    .line 529
    iget-object v2, p0, LExtensions/CRunGPGLeaderboard;->rh:LRunLoop/CRun;

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v3}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v2

    .line 530
    iget-object v4, p0, LExtensions/CRunGPGLeaderboard;->rh:LRunLoop/CRun;

    const/4 v5, 0x2

    invoke-virtual {p1, v4, v5}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v4

    .line 531
    iget-object v6, p0, LExtensions/CRunGPGLeaderboard;->rh:LRunLoop/CRun;

    const/4 v7, 0x3

    invoke-virtual {p1, v6, v7}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 533
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_0

    return-void

    :cond_0
    const/16 v6, 0x19

    .line 536
    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v6, p1}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 538
    iput-boolean v3, p0, LExtensions/CRunGPGLeaderboard;->stillAlive:Z

    const-string p1, " "

    const-string v6, ""

    .line 539
    invoke-virtual {v0, p1, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunGPGLeaderboard;->READ_CS_ID:Ljava/lang/String;

    if-nez v2, :cond_1

    const/4 v9, 0x0

    goto :goto_0

    :cond_1
    if-ne v2, v3, :cond_2

    const/4 v9, 0x1

    goto :goto_0

    :cond_2
    const/4 v9, 0x2

    :goto_0
    const/4 v10, 0x0

    .line 543
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lcom/clickteam/special/CTSignInClient;->getAccount()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object p1

    if-nez p1, :cond_3

    goto :goto_1

    .line 545
    :cond_3
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->fillAccount()Z

    move-result p1

    if-nez p1, :cond_4

    return-void

    .line 547
    :cond_4
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lcom/clickteam/special/CTSignInClient;->isConnected()Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object v7, p0, LExtensions/CRunGPGLeaderboard;->mLeaderboardsClient:Lcom/google/android/gms/games/LeaderboardsClient;

    if-eqz v7, :cond_5

    .line 548
    iget-object v8, p0, LExtensions/CRunGPGLeaderboard;->READ_CS_ID:Ljava/lang/String;

    const/4 v12, 0x1

    invoke-interface/range {v7 .. v12}, Lcom/google/android/gms/games/LeaderboardsClient;->loadPlayerCenteredScores(Ljava/lang/String;IIIZ)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->activity:Landroid/app/Activity;

    new-instance v1, LExtensions/CRunGPGLeaderboard$4;

    invoke-direct {v1, p0}, LExtensions/CRunGPGLeaderboard$4;-><init>(LExtensions/CRunGPGLeaderboard;)V

    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->activity:Landroid/app/Activity;

    new-instance v1, LExtensions/CRunGPGLeaderboard$3;

    invoke-direct {v1, p0}, LExtensions/CRunGPGLeaderboard$3;-><init>(LExtensions/CRunGPGLeaderboard;)V

    .line 572
    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    :cond_5
    :goto_1
    return-void
.end method

.method private actReadTopScoreLB(LActions/CActExtension;)V
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 586
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    .line 587
    iget-object v2, p0, LExtensions/CRunGPGLeaderboard;->rh:LRunLoop/CRun;

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v3}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v2

    .line 588
    iget-object v4, p0, LExtensions/CRunGPGLeaderboard;->rh:LRunLoop/CRun;

    const/4 v5, 0x2

    invoke-virtual {p1, v4, v5}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v4

    .line 589
    iget-object v6, p0, LExtensions/CRunGPGLeaderboard;->rh:LRunLoop/CRun;

    const/4 v7, 0x3

    invoke-virtual {p1, v6, v7}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 591
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_0

    return-void

    .line 594
    :cond_0
    iput-boolean v3, p0, LExtensions/CRunGPGLeaderboard;->stillAlive:Z

    const-string v6, ""

    .line 595
    invoke-virtual {v0, v6, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunGPGLeaderboard;->READ_TS_ID:Ljava/lang/String;

    if-nez v2, :cond_1

    const/4 v8, 0x0

    goto :goto_0

    :cond_1
    if-ne v2, v3, :cond_2

    const/4 v8, 0x1

    goto :goto_0

    :cond_2
    const/4 v8, 0x2

    :goto_0
    const/4 v9, 0x0

    .line 599
    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/16 v0, 0x19

    if-le p1, v0, :cond_3

    const/16 v10, 0x19

    goto :goto_1

    :cond_3
    move v10, p1

    .line 603
    :goto_1
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->fillAccount()Z

    move-result v0

    if-nez v0, :cond_4

    return-void

    .line 605
    :cond_4
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/clickteam/special/CTSignInClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->mLeaderboardsClient:Lcom/google/android/gms/games/LeaderboardsClient;

    if-eqz v0, :cond_5

    .line 607
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->TopScore:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 608
    iput v1, p0, LExtensions/CRunGPGLeaderboard;->TopScoreQty:I

    .line 610
    iget-object v6, p0, LExtensions/CRunGPGLeaderboard;->mLeaderboardsClient:Lcom/google/android/gms/games/LeaderboardsClient;

    iget-object v7, p0, LExtensions/CRunGPGLeaderboard;->READ_TS_ID:Ljava/lang/String;

    const/4 v11, 0x1

    invoke-interface/range {v6 .. v11}, Lcom/google/android/gms/games/LeaderboardsClient;->loadTopScores(Ljava/lang/String;IIIZ)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->activity:Landroid/app/Activity;

    new-instance v2, LExtensions/CRunGPGLeaderboard$6;

    invoke-direct {v2, p0, p1}, LExtensions/CRunGPGLeaderboard$6;-><init>(LExtensions/CRunGPGLeaderboard;I)V

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->activity:Landroid/app/Activity;

    new-instance v1, LExtensions/CRunGPGLeaderboard$5;

    invoke-direct {v1, p0}, LExtensions/CRunGPGLeaderboard$5;-><init>(LExtensions/CRunGPGLeaderboard;)V

    .line 647
    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    :cond_5
    return-void
.end method

.method private actReqPlayerScore(LActions/CActExtension;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 761
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v0

    .line 762
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->rh:LRunLoop/CRun;

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 763
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/clickteam/special/CTSignInClient;->getAccount()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 765
    :cond_0
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->fillAccount()Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    .line 767
    :cond_1
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/clickteam/special/CTSignInClient;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->LEADERBOARD_ID:Ljava/lang/String;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0x8

    if-le v1, v3, :cond_2

    .line 768
    invoke-direct {p0, v0, p1}, LExtensions/CRunGPGLeaderboard;->loadScoreFromLeaderBoard(II)V

    .line 769
    :cond_2
    iput-boolean v2, p0, LExtensions/CRunGPGLeaderboard;->stillAlive:Z

    :cond_3
    :goto_0
    return-void
.end method

.method private actRequestList(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 488
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/clickteam/special/CTSignInClient;->getAccount()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 490
    :cond_0
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->fillAccount()Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    .line 492
    :cond_1
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/clickteam/special/CTSignInClient;->isConnected()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->mLeaderboardsClient:Lcom/google/android/gms/games/LeaderboardsClient;

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    .line 493
    iput-boolean v0, p0, LExtensions/CRunGPGLeaderboard;->stillAlive:Z

    .line 495
    invoke-interface {p1, v0}, Lcom/google/android/gms/games/LeaderboardsClient;->loadLeaderboardMetadata(Z)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->activity:Landroid/app/Activity;

    new-instance v1, LExtensions/CRunGPGLeaderboard$2;

    invoke-direct {v1, p0}, LExtensions/CRunGPGLeaderboard$2;-><init>(LExtensions/CRunGPGLeaderboard;)V

    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->activity:Landroid/app/Activity;

    new-instance v1, LExtensions/CRunGPGLeaderboard$1;

    invoke-direct {v1, p0}, LExtensions/CRunGPGLeaderboard$1;-><init>(LExtensions/CRunGPGLeaderboard;)V

    .line 515
    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    :cond_2
    :goto_0
    return-void
.end method

.method private actSetLeadboardID(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 661
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunGPGLeaderboard;->LEADERBOARD_ID:Ljava/lang/String;

    return-void
.end method

.method private actSubmitScoreCurrency(LActions/CActExtension;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 714
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    int-to-float p1, p1

    .line 715
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->fillAccount()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 717
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/clickteam/special/CTSignInClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->LEADERBOARD_ID:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x8

    if-le v0, v1, :cond_1

    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->mLeaderboardsClient:Lcom/google/android/gms/games/LeaderboardsClient;

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    .line 718
    iput-boolean v1, p0, LExtensions/CRunGPGLeaderboard;->stillAlive:Z

    const v1, 0x49742400    # 1000000.0f

    mul-float p1, p1, v1

    float-to-long v1, p1

    .line 720
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->LEADERBOARD_ID:Ljava/lang/String;

    invoke-interface {v0, p1, v1, v2}, Lcom/google/android/gms/games/LeaderboardsClient;->submitScoreImmediate(Ljava/lang/String;J)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->activity:Landroid/app/Activity;

    new-instance v3, LExtensions/CRunGPGLeaderboard$12;

    invoke-direct {v3, p0, v1, v2}, LExtensions/CRunGPGLeaderboard$12;-><init>(LExtensions/CRunGPGLeaderboard;J)V

    invoke-virtual {p1, v0, v3}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->activity:Landroid/app/Activity;

    new-instance v1, LExtensions/CRunGPGLeaderboard$11;

    invoke-direct {v1, p0}, LExtensions/CRunGPGLeaderboard$11;-><init>(LExtensions/CRunGPGLeaderboard;)V

    .line 725
    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    :cond_1
    return-void
.end method

.method private actSubmitScoreRaw(LActions/CActExtension;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 665
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 666
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->fillAccount()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 668
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/clickteam/special/CTSignInClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->LEADERBOARD_ID:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x8

    if-le v0, v1, :cond_1

    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->mLeaderboardsClient:Lcom/google/android/gms/games/LeaderboardsClient;

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    .line 669
    iput-boolean v1, p0, LExtensions/CRunGPGLeaderboard;->stillAlive:Z

    int-to-long v1, p1

    .line 671
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->LEADERBOARD_ID:Ljava/lang/String;

    invoke-interface {v0, p1, v1, v2}, Lcom/google/android/gms/games/LeaderboardsClient;->submitScoreImmediate(Ljava/lang/String;J)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->activity:Landroid/app/Activity;

    new-instance v3, LExtensions/CRunGPGLeaderboard$8;

    invoke-direct {v3, p0, v1, v2}, LExtensions/CRunGPGLeaderboard$8;-><init>(LExtensions/CRunGPGLeaderboard;J)V

    invoke-virtual {p1, v0, v3}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->activity:Landroid/app/Activity;

    new-instance v1, LExtensions/CRunGPGLeaderboard$7;

    invoke-direct {v1, p0}, LExtensions/CRunGPGLeaderboard$7;-><init>(LExtensions/CRunGPGLeaderboard;)V

    .line 676
    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    :cond_1
    return-void
.end method

.method private actSubmitScoreTime(LActions/CActExtension;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 689
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    int-to-float p1, p1

    .line 690
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->fillAccount()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 692
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/clickteam/special/CTSignInClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->LEADERBOARD_ID:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x8

    if-le v0, v1, :cond_1

    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->mLeaderboardsClient:Lcom/google/android/gms/games/LeaderboardsClient;

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    .line 693
    iput-boolean v1, p0, LExtensions/CRunGPGLeaderboard;->stillAlive:Z

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float p1, p1, v1

    float-to-long v1, p1

    .line 695
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->LEADERBOARD_ID:Ljava/lang/String;

    invoke-interface {v0, p1, v1, v2}, Lcom/google/android/gms/games/LeaderboardsClient;->submitScoreImmediate(Ljava/lang/String;J)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->activity:Landroid/app/Activity;

    new-instance v3, LExtensions/CRunGPGLeaderboard$10;

    invoke-direct {v3, p0, v1, v2}, LExtensions/CRunGPGLeaderboard$10;-><init>(LExtensions/CRunGPGLeaderboard;J)V

    invoke-virtual {p1, v0, v3}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->activity:Landroid/app/Activity;

    new-instance v1, LExtensions/CRunGPGLeaderboard$9;

    invoke-direct {v1, p0}, LExtensions/CRunGPGLeaderboard$9;-><init>(LExtensions/CRunGPGLeaderboard;)V

    .line 700
    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    :cond_1
    return-void
.end method

.method private expErrorStr()LExpressions/CValue;
    .locals 2

    .line 854
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->Error:Ljava/lang/String;

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 855
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expErrorValue()LExpressions/CValue;
    .locals 2

    .line 848
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunGPGLeaderboard;->nError:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 849
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBCenterScoreQty()LExpressions/CValue;
    .locals 2

    .line 1041
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunGPGLeaderboard;->CenteredScoreQty:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1042
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBDisplayIconCenterScore()LExpressions/CValue;
    .locals 2

    .line 1083
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1084
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1085
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->CenteredScore:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 1086
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->CenteredScore:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGLeaderboard$LBScore;

    iget-object v0, v0, LExtensions/CRunGPGLeaderboard$LBScore;->LBDisplayIconScore:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1088
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1090
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBDisplayIconTopScore()LExpressions/CValue;
    .locals 2

    .line 983
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 984
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 985
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->TopScore:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 986
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->TopScore:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGLeaderboard$LBScore;

    iget-object v0, v0, LExtensions/CRunGPGLeaderboard$LBScore;->LBDisplayIconScore:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 988
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 990
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBDisplayNameCenterScore()LExpressions/CValue;
    .locals 2

    .line 1071
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1072
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1073
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->CenteredScore:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 1074
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->CenteredScore:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGLeaderboard$LBScore;

    iget-object v0, v0, LExtensions/CRunGPGLeaderboard$LBScore;->LBDisplayNameScore:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1076
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1078
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBDisplayNameTopScore()LExpressions/CValue;
    .locals 2

    .line 971
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 972
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 973
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->TopScore:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 974
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->TopScore:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGLeaderboard$LBScore;

    iget-object v0, v0, LExtensions/CRunGPGLeaderboard$LBScore;->LBDisplayNameScore:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 976
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 978
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBDisplayRankCenterScore()LExpressions/CValue;
    .locals 2

    .line 1047
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1048
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1049
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->CenteredScore:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 1050
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->CenteredScore:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGLeaderboard$LBScore;

    iget-object v0, v0, LExtensions/CRunGPGLeaderboard$LBScore;->LBDisplayRankScore:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1052
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1054
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBDisplayRankTopScore()LExpressions/CValue;
    .locals 2

    .line 947
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 948
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 949
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->TopScore:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 950
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->TopScore:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGLeaderboard$LBScore;

    iget-object v0, v0, LExtensions/CRunGPGLeaderboard$LBScore;->LBDisplayRankScore:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 952
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 954
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBDisplayScoreCenterScore()LExpressions/CValue;
    .locals 2

    .line 1059
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1060
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1061
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->CenteredScore:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 1062
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->CenteredScore:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGLeaderboard$LBScore;

    iget-object v0, v0, LExtensions/CRunGPGLeaderboard$LBScore;->LBDisplayScoreScore:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1064
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1066
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBDisplayScoreTopScore()LExpressions/CValue;
    .locals 2

    .line 959
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 960
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 961
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->TopScore:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 962
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->TopScore:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGLeaderboard$LBScore;

    iget-object v0, v0, LExtensions/CRunGPGLeaderboard$LBScore;->LBDisplayScoreScore:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 964
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 966
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBRankCenterScore()LExpressions/CValue;
    .locals 3

    .line 1095
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1096
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1097
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->CenteredScore:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 1098
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->CenteredScore:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGLeaderboard$LBScore;

    iget-wide v0, v0, LExtensions/CRunGPGLeaderboard$LBScore;->LBRankScore:J

    .line 1099
    iget-object v2, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    long-to-int v1, v0

    invoke-virtual {v2, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1101
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBRankTopScore()LExpressions/CValue;
    .locals 3

    .line 995
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 996
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 997
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->TopScore:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 998
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->TopScore:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGLeaderboard$LBScore;

    iget-wide v0, v0, LExtensions/CRunGPGLeaderboard$LBScore;->LBRankScore:J

    .line 999
    iget-object v2, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    long-to-int v1, v0

    invoke-virtual {v2, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1001
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBRawScoreCenterScore()LExpressions/CValue;
    .locals 3

    .line 1106
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1107
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1108
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->CenteredScore:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 1109
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->CenteredScore:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGLeaderboard$LBScore;

    iget-wide v0, v0, LExtensions/CRunGPGLeaderboard$LBScore;->LBRawScoreScore:J

    .line 1110
    iget-object v2, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    long-to-int v1, v0

    invoke-virtual {v2, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1112
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBRawScoreTopScore()LExpressions/CValue;
    .locals 3

    .line 1006
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1007
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1008
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->TopScore:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 1009
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->TopScore:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGLeaderboard$LBScore;

    iget-wide v0, v0, LExtensions/CRunGPGLeaderboard$LBScore;->LBRawScoreScore:J

    .line 1010
    iget-object v2, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    long-to-int v1, v0

    invoke-virtual {v2, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1012
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBTagCenterScore()LExpressions/CValue;
    .locals 2

    .line 1117
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1118
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1119
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->CenteredScore:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 1120
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->CenteredScore:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGLeaderboard$LBScore;

    iget-object v0, v0, LExtensions/CRunGPGLeaderboard$LBScore;->LBTag:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1122
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1124
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBTagTopScore()LExpressions/CValue;
    .locals 2

    .line 1017
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1018
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1019
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->TopScore:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 1020
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->TopScore:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGLeaderboard$LBScore;

    iget-object v0, v0, LExtensions/CRunGPGLeaderboard$LBScore;->LBTag:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1022
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1024
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBTimeCenterScore()LExpressions/CValue;
    .locals 2

    .line 1129
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1130
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1131
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->CenteredScore:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 1132
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->CenteredScore:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGLeaderboard$LBScore;

    iget-wide v0, v0, LExtensions/CRunGPGLeaderboard$LBScore;->LBTimeScore:J

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1134
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1136
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBTimeTopScore()LExpressions/CValue;
    .locals 2

    .line 1029
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1030
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1031
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->TopScore:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 1032
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->TopScore:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGLeaderboard$LBScore;

    iget-wide v0, v0, LExtensions/CRunGPGLeaderboard$LBScore;->LBTimeScore:J

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1034
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1036
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBTopScoreQty()LExpressions/CValue;
    .locals 2

    .line 941
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunGPGLeaderboard;->TopScoreQty:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 942
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBsID()LExpressions/CValue;
    .locals 2

    .line 894
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 895
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 896
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->leaderboardLists:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 897
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->leaderboardLists:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGLeaderboard$LBLeaderboard;

    iget-object v0, v0, LExtensions/CRunGPGLeaderboard$LBLeaderboard;->LBID:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 899
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 901
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBsIcon()LExpressions/CValue;
    .locals 2

    .line 918
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 919
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 920
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->leaderboardLists:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 921
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->leaderboardLists:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGLeaderboard$LBLeaderboard;

    iget-object v0, v0, LExtensions/CRunGPGLeaderboard$LBLeaderboard;->LBIcon:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 923
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 925
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBsName()LExpressions/CValue;
    .locals 2

    .line 906
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 907
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 908
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->leaderboardLists:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 909
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->leaderboardLists:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGLeaderboard$LBLeaderboard;

    iget-object v0, v0, LExtensions/CRunGPGLeaderboard$LBLeaderboard;->LBName:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 911
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 913
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBsOrder()LExpressions/CValue;
    .locals 2

    .line 930
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 931
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 932
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->leaderboardLists:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-le v1, v0, :cond_0

    if-ltz v0, :cond_0

    .line 933
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->leaderboardLists:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunGPGLeaderboard$LBLeaderboard;

    iget v0, v0, LExtensions/CRunGPGLeaderboard$LBLeaderboard;->LBOrder:I

    .line 934
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 936
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLBsQty()LExpressions/CValue;
    .locals 2

    .line 888
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunGPGLeaderboard;->LB_Qty:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 889
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetPlayerIcon()LExpressions/CValue;
    .locals 2

    .line 880
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 881
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->PlayerIcon:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 882
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 883
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetPlayerName()LExpressions/CValue;
    .locals 2

    .line 872
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 873
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->PlayerName:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 874
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 875
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetPlayerRank()LExpressions/CValue;
    .locals 2

    .line 860
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->Rank:Ljava/lang/String;

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 861
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetPlayerScore()LExpressions/CValue;
    .locals 2

    .line 866
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->Score:Ljava/lang/String;

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 867
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private fillAccount()Z
    .locals 2

    .line 226
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    invoke-virtual {v0}, Lcom/clickteam/special/CTSignInClient;->getAccount()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 228
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    invoke-virtual {v0}, Lcom/clickteam/special/CTSignInClient;->getAccount()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunGPGLeaderboard;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 229
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard;->activity:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/google/android/gms/games/Games;->getLeaderboardsClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)Lcom/google/android/gms/games/LeaderboardsClient;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunGPGLeaderboard;->mLeaderboardsClient:Lcom/google/android/gms/games/LeaderboardsClient;

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private loadScoreFromLeaderBoard(II)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "flgSpan",
            "flgColl"
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    .line 776
    :goto_0
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->LEADERBOARD_ID:Ljava/lang/String;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_2

    goto :goto_1

    .line 782
    :cond_2
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->fillAccount()Z

    move-result p1

    if-nez p1, :cond_3

    return-void

    .line 784
    :cond_3
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->mLeaderboardsClient:Lcom/google/android/gms/games/LeaderboardsClient;

    if-eqz p1, :cond_4

    iget-boolean p2, p0, LExtensions/CRunGPGLeaderboard;->stillAlive:Z

    if-eqz p2, :cond_4

    .line 785
    iget-object p2, p0, LExtensions/CRunGPGLeaderboard;->LEADERBOARD_ID:Ljava/lang/String;

    invoke-interface {p1, p2, v0, v1}, Lcom/google/android/gms/games/LeaderboardsClient;->loadCurrentPlayerLeaderboardScore(Ljava/lang/String;II)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object p2, p0, LExtensions/CRunGPGLeaderboard;->activity:Landroid/app/Activity;

    new-instance v0, LExtensions/CRunGPGLeaderboard$16;

    invoke-direct {v0, p0}, LExtensions/CRunGPGLeaderboard$16;-><init>(LExtensions/CRunGPGLeaderboard;)V

    invoke-virtual {p1, p2, v0}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object p2, p0, LExtensions/CRunGPGLeaderboard;->activity:Landroid/app/Activity;

    new-instance v0, LExtensions/CRunGPGLeaderboard$15;

    invoke-direct {v0, p0}, LExtensions/CRunGPGLeaderboard$15;-><init>(LExtensions/CRunGPGLeaderboard;)V

    .line 808
    invoke-virtual {p1, p2, v0}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    :cond_4
    return-void

    :cond_5
    :goto_1
    const/16 p1, 0x3f3

    .line 777
    iput p1, p0, LExtensions/CRunGPGLeaderboard;->nError:I

    const-string p1, "Invalid leaderboard ID"

    .line 778
    iput-object p1, p0, LExtensions/CRunGPGLeaderboard;->Error:Ljava/lang/String;

    .line 779
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    const/4 p2, 0x6

    invoke-virtual {p1, p2, v1}, LObjects/CExtension;->pushEvent(II)V

    return-void
.end method

.method private onCenterScoreRead(LConditions/CCndExtension;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 433
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 434
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->READ_CS_ID:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method private onError(LConditions/CCndExtension;)Z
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

.method private onLeadBoardClose(LConditions/CCndExtension;)Z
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

.method private onLeaderboardList(LConditions/CCndExtension;)Z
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

.method private onReadScore(LConditions/CCndExtension;)Z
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

.method private onScoreSubmitted(LConditions/CCndExtension;)Z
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

.method private onTopScoreRead(LConditions/CCndExtension;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 424
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 425
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->READ_TS_ID:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method


# virtual methods
.method public action(ILActions/CActExtension;)V
    .locals 0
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

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 333
    :pswitch_0
    invoke-direct {p0, p2}, LExtensions/CRunGPGLeaderboard;->actDisplayLBsUI(LActions/CActExtension;)V

    goto :goto_0

    .line 330
    :pswitch_1
    invoke-direct {p0, p2}, LExtensions/CRunGPGLeaderboard;->actReqPlayerScore(LActions/CActExtension;)V

    goto :goto_0

    .line 327
    :pswitch_2
    invoke-direct {p0, p2}, LExtensions/CRunGPGLeaderboard;->actDisplayLBUI(LActions/CActExtension;)V

    goto :goto_0

    .line 324
    :pswitch_3
    invoke-direct {p0, p2}, LExtensions/CRunGPGLeaderboard;->actSubmitScoreCurrency(LActions/CActExtension;)V

    goto :goto_0

    .line 321
    :pswitch_4
    invoke-direct {p0, p2}, LExtensions/CRunGPGLeaderboard;->actSubmitScoreTime(LActions/CActExtension;)V

    goto :goto_0

    .line 318
    :pswitch_5
    invoke-direct {p0, p2}, LExtensions/CRunGPGLeaderboard;->actSubmitScoreRaw(LActions/CActExtension;)V

    goto :goto_0

    .line 315
    :pswitch_6
    invoke-direct {p0, p2}, LExtensions/CRunGPGLeaderboard;->actSetLeadboardID(LActions/CActExtension;)V

    goto :goto_0

    .line 312
    :pswitch_7
    invoke-direct {p0, p2}, LExtensions/CRunGPGLeaderboard;->actReadTopScoreLB(LActions/CActExtension;)V

    goto :goto_0

    .line 309
    :pswitch_8
    invoke-direct {p0, p2}, LExtensions/CRunGPGLeaderboard;->actReadCenterScoreLB(LActions/CActExtension;)V

    goto :goto_0

    .line 306
    :pswitch_9
    invoke-direct {p0, p2}, LExtensions/CRunGPGLeaderboard;->actRequestList(LActions/CActExtension;)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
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

.method public condition(ILConditions/CCndExtension;)Z
    .locals 0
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

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    return p1

    .line 294
    :pswitch_0
    invoke-direct {p0, p2}, LExtensions/CRunGPGLeaderboard;->onError(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 292
    :pswitch_1
    invoke-direct {p0, p2}, LExtensions/CRunGPGLeaderboard;->onReadScore(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 290
    :pswitch_2
    invoke-direct {p0, p2}, LExtensions/CRunGPGLeaderboard;->onScoreSubmitted(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 288
    :pswitch_3
    invoke-direct {p0, p2}, LExtensions/CRunGPGLeaderboard;->onTopScoreRead(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 286
    :pswitch_4
    invoke-direct {p0, p2}, LExtensions/CRunGPGLeaderboard;->onCenterScoreRead(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 284
    :pswitch_5
    invoke-direct {p0, p2}, LExtensions/CRunGPGLeaderboard;->onLeaderboardList(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 282
    :pswitch_6
    invoke-direct {p0, p2}, LExtensions/CRunGPGLeaderboard;->onLeadBoardClose(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public continueRunObject()V
    .locals 3

    .line 254
    iget v0, p0, LExtensions/CRunGPGLeaderboard;->resultActCode:I

    const/4 v1, 0x0

    const v2, 0xd51b

    if-ne v0, v2, :cond_0

    .line 255
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    invoke-virtual {v0, v1, v1}, LObjects/CExtension;->pushEvent(II)V

    .line 257
    :cond_0
    iput v1, p0, LExtensions/CRunGPGLeaderboard;->resultActCode:I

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

    .line 202
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-nez p1, :cond_0

    .line 203
    invoke-virtual {p0}, LExtensions/CRunGPGLeaderboard;->instanceCTSignInClient()Lcom/clickteam/special/CTSignInClient;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunGPGLeaderboard;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    :cond_0
    const/4 p1, 0x0

    .line 205
    iput p1, p0, LExtensions/CRunGPGLeaderboard;->nError:I

    const-string p2, ""

    .line 206
    iput-object p2, p0, LExtensions/CRunGPGLeaderboard;->Error:Ljava/lang/String;

    .line 207
    iput-object p2, p0, LExtensions/CRunGPGLeaderboard;->Rank:Ljava/lang/String;

    .line 208
    iput-object p2, p0, LExtensions/CRunGPGLeaderboard;->Score:Ljava/lang/String;

    .line 210
    iput-object p2, p0, LExtensions/CRunGPGLeaderboard;->READ_TS_ID:Ljava/lang/String;

    .line 211
    iput-object p2, p0, LExtensions/CRunGPGLeaderboard;->READ_CS_ID:Ljava/lang/String;

    .line 212
    iput-object p2, p0, LExtensions/CRunGPGLeaderboard;->PlayerName:Ljava/lang/String;

    .line 213
    iput-object p2, p0, LExtensions/CRunGPGLeaderboard;->PlayerIcon:Ljava/lang/String;

    .line 215
    new-instance p2, Landroid/util/SparseArray;

    invoke-direct {p2}, Landroid/util/SparseArray;-><init>()V

    iput-object p2, p0, LExtensions/CRunGPGLeaderboard;->leaderboardLists:Landroid/util/SparseArray;

    .line 216
    new-instance p2, Landroid/util/SparseArray;

    invoke-direct {p2}, Landroid/util/SparseArray;-><init>()V

    iput-object p2, p0, LExtensions/CRunGPGLeaderboard;->CenteredScore:Landroid/util/SparseArray;

    .line 217
    new-instance p2, Landroid/util/SparseArray;

    invoke-direct {p2}, Landroid/util/SparseArray;-><init>()V

    iput-object p2, p0, LExtensions/CRunGPGLeaderboard;->TopScore:Landroid/util/SparseArray;

    .line 218
    iput-boolean p1, p0, LExtensions/CRunGPGLeaderboard;->stillAlive:Z

    .line 220
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->fillAccount()Z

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

    .line 237
    iput-object p1, p0, LExtensions/CRunGPGLeaderboard;->leaderboardLists:Landroid/util/SparseArray;

    .line 238
    iput-object p1, p0, LExtensions/CRunGPGLeaderboard;->CenteredScore:Landroid/util/SparseArray;

    .line 239
    iput-object p1, p0, LExtensions/CRunGPGLeaderboard;->TopScore:Landroid/util/SparseArray;

    const/4 p1, 0x0

    .line 240
    iput-boolean p1, p0, LExtensions/CRunGPGLeaderboard;->stillAlive:Z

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

    .line 401
    :pswitch_0
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBTimeCenterScore()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 399
    :pswitch_1
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBTagCenterScore()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 397
    :pswitch_2
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBRawScoreCenterScore()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 395
    :pswitch_3
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBRankCenterScore()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 393
    :pswitch_4
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBDisplayIconCenterScore()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 391
    :pswitch_5
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBDisplayNameCenterScore()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 389
    :pswitch_6
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBDisplayScoreCenterScore()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 387
    :pswitch_7
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBDisplayRankCenterScore()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 385
    :pswitch_8
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBCenterScoreQty()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 383
    :pswitch_9
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBTimeTopScore()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 381
    :pswitch_a
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBTagTopScore()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 379
    :pswitch_b
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBRawScoreTopScore()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 377
    :pswitch_c
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBRankTopScore()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 375
    :pswitch_d
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBDisplayIconTopScore()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 373
    :pswitch_e
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBDisplayNameTopScore()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 371
    :pswitch_f
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBDisplayScoreTopScore()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 369
    :pswitch_10
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBDisplayRankTopScore()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 367
    :pswitch_11
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBTopScoreQty()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 365
    :pswitch_12
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBsOrder()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 363
    :pswitch_13
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBsIcon()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 361
    :pswitch_14
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBsName()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 359
    :pswitch_15
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBsID()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 357
    :pswitch_16
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetLBsQty()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 355
    :pswitch_17
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetPlayerIcon()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 353
    :pswitch_18
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetPlayerName()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 351
    :pswitch_19
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetPlayerScore()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 349
    :pswitch_1a
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expGetPlayerRank()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 347
    :pswitch_1b
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expErrorStr()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 345
    :pswitch_1c
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->expErrorValue()LExpressions/CValue;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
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

    const/4 v0, 0x7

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

    .line 154
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "getInstance"

    .line 156
    move-object v3, v0

    check-cast v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 157
    move-object v2, v0

    check-cast v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 158
    check-cast v1, Lcom/clickteam/special/CTSignInClient;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v1

    .line 163
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10,
            0x0
        }
        names = {
            "requestCode",
            "resultCode",
            "intent"
        }
    .end annotation

    const p3, 0xd51b

    if-eq p1, p3, :cond_0

    const v0, 0xd51c

    if-ne p1, v0, :cond_3

    :cond_0
    const/16 p1, 0x2711

    if-ne p2, p1, :cond_1

    .line 266
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    invoke-virtual {p1}, Lcom/clickteam/special/CTSignInClient;->signOutByUI()V

    goto :goto_0

    :cond_1
    const/16 p1, 0x2712

    if-ne p2, p1, :cond_2

    const-string p1, "error"

    .line 269
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 270
    :cond_2
    :goto_0
    iput p3, p0, LExtensions/CRunGPGLeaderboard;->resultActCode:I

    .line 272
    :cond_3
    invoke-direct {p0}, LExtensions/CRunGPGLeaderboard;->RestoreAutoEnd()V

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

    const/16 p1, 0x3ea

    .line 127
    iput p1, p0, LExtensions/CRunGPGLeaderboard;->nError:I

    .line 128
    iput-object p2, p0, LExtensions/CRunGPGLeaderboard;->Error:Ljava/lang/String;

    .line 129
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    const/4 p2, 0x6

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, LObjects/CExtension;->pushEvent(II)V

    return-void
.end method

.method public pauseRunObject()V
    .locals 0

    return-void
.end method
