.class public Lcom/clickteam/special/CTSignInClient;
.super Ljava/lang/Object;
.source "CTSignInClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/clickteam/special/CTSignInClient$OnSignInListener;,
        Lcom/clickteam/special/CTSignInClient$ErrorStatus;
    }
.end annotation


# static fields
.field private static LastLoginStatus:I = 0x0

.field private static TAG:Ljava/lang/String; = "MMFRuntime"

.field private static activity:Landroid/app/Activity; = null

.field private static firstTime:Z = true

.field private static ho:LObjects/CExtension;

.field private static mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

.field private static mGoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

.field private static mSignInListener:Lcom/clickteam/special/CTSignInClient$OnSignInListener;

.field private static packageName:Ljava/lang/String;


# instance fields
.field private appEndOn:Z

.field public errMsg:Lcom/clickteam/special/CTSignInClient$ErrorStatus;

.field signin_other_error:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "activity",
            "bEmail"
        }
    .end annotation

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;

    invoke-direct {v0, p0}, Lcom/clickteam/special/CTSignInClient$ErrorStatus;-><init>(Lcom/clickteam/special/CTSignInClient;)V

    iput-object v0, p0, Lcom/clickteam/special/CTSignInClient;->errMsg:Lcom/clickteam/special/CTSignInClient$ErrorStatus;

    const/4 v0, 0x0

    .line 66
    iput-boolean v0, p0, Lcom/clickteam/special/CTSignInClient;->appEndOn:Z

    .line 326
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v2, "signin_other_error"

    invoke-virtual {v1, v2}, LRuntime/MMFRuntime;->getStringResourceByName(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/clickteam/special/CTSignInClient;->signin_other_error:I

    .line 84
    sput-object p1, Lcom/clickteam/special/CTSignInClient;->activity:Landroid/app/Activity;

    .line 85
    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/clickteam/special/CTSignInClient;->packageName:Ljava/lang/String;

    const/4 v1, 0x1

    .line 86
    sput-boolean v1, Lcom/clickteam/special/CTSignInClient;->firstTime:Z

    .line 88
    sget-object v1, Lcom/clickteam/special/CTSignInClient;->mGoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    if-nez v1, :cond_1

    if-eqz p2, :cond_0

    .line 91
    new-instance p2, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    sget-object v1, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;->DEFAULT_GAMES_SIGN_IN:Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    invoke-direct {p2, v1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;-><init>(Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;)V

    .line 93
    invoke-virtual {p2}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->requestEmail()Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    move-result-object p2

    sget-object v1, Lcom/google/android/gms/games/Games;->SCOPE_GAMES_SNAPSHOTS:Lcom/google/android/gms/common/api/Scope;

    new-array v2, v0, [Lcom/google/android/gms/common/api/Scope;

    .line 94
    invoke-virtual {p2, v1, v2}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->requestScopes(Lcom/google/android/gms/common/api/Scope;[Lcom/google/android/gms/common/api/Scope;)Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    move-result-object p2

    sget-object v1, Lcom/google/android/gms/games/Games;->SCOPE_GAMES_LITE:Lcom/google/android/gms/common/api/Scope;

    new-array v0, v0, [Lcom/google/android/gms/common/api/Scope;

    .line 95
    invoke-virtual {p2, v1, v0}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->requestScopes(Lcom/google/android/gms/common/api/Scope;[Lcom/google/android/gms/common/api/Scope;)Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    move-result-object p2

    .line 96
    invoke-virtual {p2}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->build()Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    move-result-object p2

    .line 91
    invoke-static {p1, p2}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->getClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;)Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    move-result-object p1

    sput-object p1, Lcom/clickteam/special/CTSignInClient;->mGoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    goto :goto_0

    .line 99
    :cond_0
    new-instance p2, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    sget-object v1, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;->DEFAULT_GAMES_SIGN_IN:Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    invoke-direct {p2, v1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;-><init>(Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;)V

    sget-object v1, Lcom/google/android/gms/games/Games;->SCOPE_GAMES_SNAPSHOTS:Lcom/google/android/gms/common/api/Scope;

    new-array v2, v0, [Lcom/google/android/gms/common/api/Scope;

    .line 101
    invoke-virtual {p2, v1, v2}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->requestScopes(Lcom/google/android/gms/common/api/Scope;[Lcom/google/android/gms/common/api/Scope;)Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    move-result-object p2

    sget-object v1, Lcom/google/android/gms/games/Games;->SCOPE_GAMES_LITE:Lcom/google/android/gms/common/api/Scope;

    new-array v0, v0, [Lcom/google/android/gms/common/api/Scope;

    .line 102
    invoke-virtual {p2, v1, v0}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->requestScopes(Lcom/google/android/gms/common/api/Scope;[Lcom/google/android/gms/common/api/Scope;)Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    move-result-object p2

    .line 103
    invoke-virtual {p2}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->build()Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    move-result-object p2

    .line 99
    invoke-static {p1, p2}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->getClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;)Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    move-result-object p1

    sput-object p1, Lcom/clickteam/special/CTSignInClient;->mGoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    .line 106
    :cond_1
    :goto_0
    sput-object p0, Lcom/clickteam/special/CTSignInClient;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;ZZ)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "activity",
            "bCloudBased",
            "bEmail"
        }
    .end annotation

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;

    invoke-direct {v0, p0}, Lcom/clickteam/special/CTSignInClient$ErrorStatus;-><init>(Lcom/clickteam/special/CTSignInClient;)V

    iput-object v0, p0, Lcom/clickteam/special/CTSignInClient;->errMsg:Lcom/clickteam/special/CTSignInClient$ErrorStatus;

    const/4 v0, 0x0

    .line 66
    iput-boolean v0, p0, Lcom/clickteam/special/CTSignInClient;->appEndOn:Z

    .line 326
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v2, "signin_other_error"

    invoke-virtual {v1, v2}, LRuntime/MMFRuntime;->getStringResourceByName(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/clickteam/special/CTSignInClient;->signin_other_error:I

    .line 110
    sput-object p1, Lcom/clickteam/special/CTSignInClient;->activity:Landroid/app/Activity;

    .line 111
    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/clickteam/special/CTSignInClient;->packageName:Ljava/lang/String;

    const/4 v1, 0x1

    .line 112
    sput-boolean v1, Lcom/clickteam/special/CTSignInClient;->firstTime:Z

    if-eqz p2, :cond_1

    .line 115
    sget-object v1, Lcom/clickteam/special/CTSignInClient;->mGoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    if-nez v1, :cond_3

    if-eqz p3, :cond_0

    .line 118
    new-instance p3, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    sget-object v1, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;->DEFAULT_GAMES_SIGN_IN:Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    invoke-direct {p3, v1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;-><init>(Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;)V

    .line 120
    invoke-virtual {p3}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->requestEmail()Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    move-result-object p3

    sget-object v1, Lcom/google/android/gms/games/Games;->SCOPE_GAMES_SNAPSHOTS:Lcom/google/android/gms/common/api/Scope;

    new-array v2, v0, [Lcom/google/android/gms/common/api/Scope;

    .line 121
    invoke-virtual {p3, v1, v2}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->requestScopes(Lcom/google/android/gms/common/api/Scope;[Lcom/google/android/gms/common/api/Scope;)Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    move-result-object p3

    sget-object v1, Lcom/google/android/gms/games/Games;->SCOPE_GAMES_LITE:Lcom/google/android/gms/common/api/Scope;

    new-array v0, v0, [Lcom/google/android/gms/common/api/Scope;

    .line 122
    invoke-virtual {p3, v1, v0}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->requestScopes(Lcom/google/android/gms/common/api/Scope;[Lcom/google/android/gms/common/api/Scope;)Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    move-result-object p3

    .line 123
    invoke-virtual {p3}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->build()Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    move-result-object p3

    .line 118
    invoke-static {p1, p3}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->getClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;)Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    move-result-object p1

    sput-object p1, Lcom/clickteam/special/CTSignInClient;->mGoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    goto :goto_0

    .line 126
    :cond_0
    new-instance p3, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    sget-object v1, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;->DEFAULT_GAMES_SIGN_IN:Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    invoke-direct {p3, v1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;-><init>(Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;)V

    sget-object v1, Lcom/google/android/gms/games/Games;->SCOPE_GAMES_SNAPSHOTS:Lcom/google/android/gms/common/api/Scope;

    new-array v2, v0, [Lcom/google/android/gms/common/api/Scope;

    .line 128
    invoke-virtual {p3, v1, v2}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->requestScopes(Lcom/google/android/gms/common/api/Scope;[Lcom/google/android/gms/common/api/Scope;)Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    move-result-object p3

    sget-object v1, Lcom/google/android/gms/games/Games;->SCOPE_GAMES_LITE:Lcom/google/android/gms/common/api/Scope;

    new-array v0, v0, [Lcom/google/android/gms/common/api/Scope;

    .line 129
    invoke-virtual {p3, v1, v0}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->requestScopes(Lcom/google/android/gms/common/api/Scope;[Lcom/google/android/gms/common/api/Scope;)Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    move-result-object p3

    .line 130
    invoke-virtual {p3}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->build()Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    move-result-object p3

    .line 126
    invoke-static {p1, p3}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->getClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;)Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    move-result-object p1

    sput-object p1, Lcom/clickteam/special/CTSignInClient;->mGoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    goto :goto_0

    .line 137
    :cond_1
    sget-object v1, Lcom/clickteam/special/CTSignInClient;->mGoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    if-nez v1, :cond_3

    if-eqz p3, :cond_2

    .line 140
    new-instance p3, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    sget-object v1, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;->DEFAULT_GAMES_SIGN_IN:Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    invoke-direct {p3, v1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;-><init>(Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;)V

    .line 142
    invoke-virtual {p3}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->requestEmail()Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    move-result-object p3

    sget-object v1, Lcom/google/android/gms/games/Games;->SCOPE_GAMES_LITE:Lcom/google/android/gms/common/api/Scope;

    new-array v0, v0, [Lcom/google/android/gms/common/api/Scope;

    .line 143
    invoke-virtual {p3, v1, v0}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->requestScopes(Lcom/google/android/gms/common/api/Scope;[Lcom/google/android/gms/common/api/Scope;)Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    move-result-object p3

    .line 144
    invoke-virtual {p3}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->build()Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    move-result-object p3

    .line 140
    invoke-static {p1, p3}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->getClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;)Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    move-result-object p1

    sput-object p1, Lcom/clickteam/special/CTSignInClient;->mGoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    goto :goto_0

    .line 147
    :cond_2
    new-instance p3, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    sget-object v1, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;->DEFAULT_GAMES_SIGN_IN:Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    invoke-direct {p3, v1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;-><init>(Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;)V

    sget-object v1, Lcom/google/android/gms/games/Games;->SCOPE_GAMES_LITE:Lcom/google/android/gms/common/api/Scope;

    new-array v0, v0, [Lcom/google/android/gms/common/api/Scope;

    .line 149
    invoke-virtual {p3, v1, v0}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->requestScopes(Lcom/google/android/gms/common/api/Scope;[Lcom/google/android/gms/common/api/Scope;)Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    move-result-object p3

    .line 150
    invoke-virtual {p3}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->build()Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    move-result-object p3

    .line 147
    invoke-static {p1, p3}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->getClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;)Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    move-result-object p1

    sput-object p1, Lcom/clickteam/special/CTSignInClient;->mGoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    .line 155
    :cond_3
    :goto_0
    sput-object p0, Lcom/clickteam/special/CTSignInClient;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    .line 156
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "isCloud: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_4

    const-string p2, "yes"

    goto :goto_1

    :cond_4
    const-string p2, "no"

    :goto_1
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CT"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private RestoreAutoEnd()V
    .locals 2

    .line 69
    iget-boolean v0, p0, Lcom/clickteam/special/CTSignInClient;->appEndOn:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 70
    iput-boolean v0, p0, Lcom/clickteam/special/CTSignInClient;->appEndOn:Z

    .line 71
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

    .line 77
    iget-boolean v0, p0, Lcom/clickteam/special/CTSignInClient;->appEndOn:Z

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

    .line 78
    iput-boolean v0, p0, Lcom/clickteam/special/CTSignInClient;->appEndOn:Z

    .line 79
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v1, v1, -0x401

    iput v1, v0, LApplication/CRunApp;->hdr2Options:I

    :cond_0
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 30
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()Lcom/clickteam/special/CTSignInClient;
    .locals 1

    .line 30
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    return-object v0
.end method

.method public static getGoogleSigInClient()Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;
    .locals 1

    .line 163
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->mGoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    return-object v0
.end method

.method public static getInstance()Lcom/clickteam/special/CTSignInClient;
    .locals 1

    .line 160
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    return-object v0
.end method

.method public static isSignedIn()Z
    .locals 1

    .line 254
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->getLastSignedInAccount(Landroid/content/Context;)Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static onSignDisconnected()V
    .locals 1

    .line 322
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->mSignInListener:Lcom/clickteam/special/CTSignInClient$OnSignInListener;

    if-eqz v0, :cond_0

    .line 323
    invoke-interface {v0}, Lcom/clickteam/special/CTSignInClient$OnSignInListener;->onSignDisconnected()V

    :cond_0
    return-void
.end method

.method public static onSignError(Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "s",
            "mode"
        }
    .end annotation

    .line 318
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->mSignInListener:Lcom/clickteam/special/CTSignInClient$OnSignInListener;

    if-eqz v0, :cond_0

    .line 319
    invoke-interface {v0, p0, p1}, Lcom/clickteam/special/CTSignInClient$OnSignInListener;->onSignError(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public static onSignInComplete(Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "account",
            "mode"
        }
    .end annotation

    .line 294
    sget-boolean v0, Lcom/clickteam/special/CTSignInClient;->firstTime:Z

    if-eqz v0, :cond_0

    .line 295
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->activity:Landroid/app/Activity;

    invoke-static {v0, p0}, Lcom/google/android/gms/games/Games;->getGamesClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)Lcom/google/android/gms/games/GamesClient;

    move-result-object v0

    .line 296
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v1, v1, LRuntime/MMFRuntime;->mainView:LRuntime/MainView;

    invoke-interface {v0, v1}, Lcom/google/android/gms/games/GamesClient;->setViewForPopups(Landroid/view/View;)Lcom/google/android/gms/tasks/Task;

    const/16 v1, 0x31

    .line 297
    invoke-interface {v0, v1}, Lcom/google/android/gms/games/GamesClient;->setGravityForPopups(I)Lcom/google/android/gms/tasks/Task;

    const/4 v0, 0x0

    .line 298
    sput-boolean v0, Lcom/clickteam/special/CTSignInClient;->firstTime:Z

    :cond_0
    const/4 v0, 0x1

    .line 300
    sput v0, Lcom/clickteam/special/CTSignInClient;->LastLoginStatus:I

    .line 301
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 302
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget v1, Lcom/clickteam/special/CTSignInClient;->LastLoginStatus:I

    const-string v2, "Login_Status"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 303
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->mSignInListener:Lcom/clickteam/special/CTSignInClient$OnSignInListener;

    if-eqz v0, :cond_1

    .line 304
    invoke-interface {v0, p0, p1}, Lcom/clickteam/special/CTSignInClient$OnSignInListener;->onSignInComplete(Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;I)V

    :cond_1
    return-void
.end method

.method public static onSignOutComplete(Ljava/lang/Void;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "result"
        }
    .end annotation

    .line 307
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    .line 308
    sput v1, Lcom/clickteam/special/CTSignInClient;->LastLoginStatus:I

    .line 309
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget v1, Lcom/clickteam/special/CTSignInClient;->LastLoginStatus:I

    const-string v2, "Login_Status"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 310
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->mSignInListener:Lcom/clickteam/special/CTSignInClient$OnSignInListener;

    if-eqz v0, :cond_0

    .line 311
    invoke-interface {v0, p0}, Lcom/clickteam/special/CTSignInClient$OnSignInListener;->onSignOutComplete(Ljava/lang/Void;)V

    :cond_0
    return-void
.end method

.method public static onSignPending(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "status"
        }
    .end annotation

    .line 314
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->mSignInListener:Lcom/clickteam/special/CTSignInClient$OnSignInListener;

    if-eqz v0, :cond_0

    .line 315
    invoke-interface {v0, p0}, Lcom/clickteam/special/CTSignInClient$OnSignInListener;->onSignPending(I)V

    :cond_0
    return-void
.end method

.method public static processResult(Landroid/content/Intent;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "intent"
        }
    .end annotation

    .line 258
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    invoke-direct {v0}, Lcom/clickteam/special/CTSignInClient;->RestoreAutoEnd()V

    .line 260
    invoke-static {p0}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->getSignedInAccountFromIntent(Landroid/content/Intent;)Lcom/google/android/gms/tasks/Task;

    move-result-object p0

    const/4 v0, 0x0

    .line 263
    :try_start_0
    const-class v1, Lcom/google/android/gms/common/api/ApiException;

    invoke-virtual {p0, v1}, Lcom/google/android/gms/tasks/Task;->getResult(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 264
    invoke-static {p0, v0}, Lcom/clickteam/special/CTSignInClient;->onSignInComplete(Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;I)V
    :try_end_0
    .catch Lcom/google/android/gms/common/api/ApiException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 266
    sget-object v1, Lcom/clickteam/special/CTSignInClient;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    invoke-virtual {v1, p0}, Lcom/clickteam/special/CTSignInClient;->errorMessage(Lcom/google/android/gms/common/api/ApiException;)Lcom/clickteam/special/CTSignInClient$ErrorStatus;

    move-result-object p0

    iput-object p0, v1, Lcom/clickteam/special/CTSignInClient;->errMsg:Lcom/clickteam/special/CTSignInClient$ErrorStatus;

    const-string p0, "When LogIn with dialog ..."

    .line 267
    invoke-static {p0, v0}, Lcom/clickteam/special/CTSignInClient;->onSignError(Ljava/lang/String;I)V

    .line 268
    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->onSignDisconnected()V

    :goto_0
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public errorMessage(Lcom/google/android/gms/common/api/ApiException;)Lcom/clickteam/special/CTSignInClient$ErrorStatus;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "e"
        }
    .end annotation

    .line 330
    new-instance v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;

    invoke-direct {v0, p0}, Lcom/clickteam/special/CTSignInClient$ErrorStatus;-><init>(Lcom/clickteam/special/CTSignInClient;)V

    .line 331
    invoke-virtual {p1}, Lcom/google/android/gms/common/api/ApiException;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 332
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 334
    :cond_0
    sget-object v1, Lcom/clickteam/special/CTSignInClient;->activity:Landroid/app/Activity;

    iget v2, p0, Lcom/clickteam/special/CTSignInClient;->signin_other_error:I

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    :cond_1
    const/4 v2, 0x0

    .line 336
    iput v2, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->code:I

    .line 337
    iput-object v1, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->message:Ljava/lang/String;

    if-eqz p1, :cond_9

    .line 340
    invoke-virtual {p1}, Lcom/google/android/gms/common/api/ApiException;->getStatusCode()I

    move-result v1

    const/4 v3, 0x2

    if-eq v1, v3, :cond_8

    const/4 v3, 0x3

    if-eq v1, v3, :cond_7

    const/4 v3, 0x4

    if-eq v1, v3, :cond_6

    const/4 v3, 0x6

    if-eq v1, v3, :cond_5

    const/16 v3, 0x8

    const/16 v4, 0x3f0

    if-eq v1, v3, :cond_4

    const/16 v3, 0x10

    const-string v5, "User cancelled ..."

    if-eq v1, v3, :cond_3

    const/16 v3, 0x30d5

    if-eq v1, v3, :cond_2

    .line 378
    invoke-virtual {p1}, Lcom/google/android/gms/common/api/ApiException;->getStatusCode()I

    move-result v1

    iput v1, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->code:I

    .line 379
    invoke-virtual {p1}, Lcom/google/android/gms/common/api/ApiException;->getStatusCode()I

    move-result p1

    invoke-static {p1}, Lcom/google/android/gms/games/GamesClientStatusCodes;->getStatusCodeString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->message:Ljava/lang/String;

    goto :goto_0

    .line 373
    :cond_2
    iput v4, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->code:I

    .line 374
    iput-object v5, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->message:Ljava/lang/String;

    goto :goto_0

    :cond_3
    const/16 p1, 0x3f8

    .line 368
    iput p1, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->code:I

    .line 369
    iput-object v5, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->message:Ljava/lang/String;

    goto :goto_0

    .line 363
    :cond_4
    iput v4, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->code:I

    const-string p1, "Error wrong settings ..."

    .line 364
    iput-object p1, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->message:Ljava/lang/String;

    goto :goto_0

    :cond_5
    const/16 p1, 0x3ee

    .line 358
    iput p1, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->code:I

    const-string p1, "Network error connection ..."

    .line 359
    iput-object p1, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->message:Ljava/lang/String;

    goto :goto_0

    :cond_6
    const/16 p1, 0x3ec

    .line 353
    iput p1, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->code:I

    const-string p1, "Login not properly configured to access the game service ..."

    .line 354
    iput-object p1, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->message:Ljava/lang/String;

    goto :goto_0

    :cond_7
    const/16 p1, 0x3eb

    .line 348
    iput p1, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->code:I

    const-string p1, "Game not correctly licensed ..."

    .line 349
    iput-object p1, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->message:Ljava/lang/String;

    goto :goto_0

    :cond_8
    const/16 p1, 0x3ea

    .line 343
    iput p1, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->code:I

    const-string p1, "Sign in failed ..."

    .line 344
    iput-object p1, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->message:Ljava/lang/String;

    .line 383
    :cond_9
    :goto_0
    sget-boolean p1, LRuntime/MMFRuntime;->isDebuggable:Z

    if-eqz p1, :cond_a

    iget-object p1, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->message:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_a

    .line 384
    new-instance p1, Landroid/app/AlertDialog$Builder;

    sget-object v1, Lcom/clickteam/special/CTSignInClient;->activity:Landroid/app/Activity;

    invoke-direct {p1, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->message:Ljava/lang/String;

    .line 385
    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const v1, 0x104000a

    const/4 v3, 0x0

    .line 386
    invoke-virtual {p1, v1, v3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 387
    invoke-virtual {p1, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 388
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_a
    return-object v0
.end method

.method public getAccount()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;
    .locals 1

    .line 199
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz v0, :cond_0

    .line 200
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->getLastSignedInAccount(Landroid/content/Context;)Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getLastErrorCode()I
    .locals 1

    .line 395
    iget-object v0, p0, Lcom/clickteam/special/CTSignInClient;->errMsg:Lcom/clickteam/special/CTSignInClient$ErrorStatus;

    iget v0, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->code:I

    return v0
.end method

.method public getLastErrorMessage()Ljava/lang/String;
    .locals 1

    .line 400
    iget-object v0, p0, Lcom/clickteam/special/CTSignInClient;->errMsg:Lcom/clickteam/special/CTSignInClient$ErrorStatus;

    iget-object v0, v0, Lcom/clickteam/special/CTSignInClient$ErrorStatus;->message:Ljava/lang/String;

    return-object v0
.end method

.method public isConnected()Z
    .locals 1

    .line 165
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->mGoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setOnSignInListener(LObjects/CExtension;Lcom/clickteam/special/CTSignInClient$OnSignInListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "h",
            "listener"
        }
    .end annotation

    .line 290
    sput-object p2, Lcom/clickteam/special/CTSignInClient;->mSignInListener:Lcom/clickteam/special/CTSignInClient$OnSignInListener;

    .line 291
    sput-object p1, Lcom/clickteam/special/CTSignInClient;->ho:LObjects/CExtension;

    return-void
.end method

.method public signInAuto(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "RC_IN"
        }
    .end annotation

    .line 213
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->TAG:Ljava/lang/String;

    const-string v1, "signInAuto()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "Login_Status"

    const/4 v2, 0x0

    .line 215
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 217
    invoke-direct {p0}, Lcom/clickteam/special/CTSignInClient;->SuspendAutoEnd()V

    .line 218
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->mGoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    invoke-virtual {v0}, Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;->getSignInIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 220
    sget-object v1, Lcom/clickteam/special/CTSignInClient;->activity:Landroid/app/Activity;

    invoke-virtual {v1, v0, p1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 223
    :cond_0
    invoke-virtual {p0}, Lcom/clickteam/special/CTSignInClient;->signInSilently()V

    :cond_1
    :goto_0
    return-void
.end method

.method public signInNormal(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "RC_IN"
        }
    .end annotation

    .line 205
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->TAG:Ljava/lang/String;

    const-string v1, "signIn()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    invoke-direct {p0}, Lcom/clickteam/special/CTSignInClient;->SuspendAutoEnd()V

    .line 207
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->mGoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    invoke-virtual {v0}, Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;->getSignInIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 209
    sget-object v1, Lcom/clickteam/special/CTSignInClient;->activity:Landroid/app/Activity;

    invoke-virtual {v1, v0, p1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_0
    return-void
.end method

.method public signInSilently()V
    .locals 3

    .line 168
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->TAG:Ljava/lang/String;

    const-string v1, "signInSilently()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    sget-object v0, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;->DEFAULT_GAMES_SIGN_IN:Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    .line 170
    sget-object v1, Lcom/clickteam/special/CTSignInClient;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->getLastSignedInAccount(Landroid/content/Context;)Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v1

    .line 171
    invoke-virtual {v0}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;->getScopeArray()[Lcom/google/android/gms/common/api/Scope;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->hasPermissions(Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;[Lcom/google/android/gms/common/api/Scope;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 172
    invoke-static {v1, v0}, Lcom/clickteam/special/CTSignInClient;->onSignInComplete(Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;I)V

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x32

    .line 174
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 175
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->mGoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    invoke-virtual {v0}, Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;->silentSignIn()Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    sget-object v1, Lcom/clickteam/special/CTSignInClient;->activity:Landroid/app/Activity;

    new-instance v2, Lcom/clickteam/special/CTSignInClient$1;

    invoke-direct {v2, p0}, Lcom/clickteam/special/CTSignInClient$1;-><init>(Lcom/clickteam/special/CTSignInClient;)V

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    :goto_0
    return-void
.end method

.method public signOut()V
    .locals 3

    .line 228
    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->isSignedIn()Z

    move-result v0

    if-nez v0, :cond_0

    .line 229
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->TAG:Ljava/lang/String;

    const-string v1, "you already signOut()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 233
    :cond_0
    sget-object v0, Lcom/clickteam/special/CTSignInClient;->mGoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    invoke-virtual {v0}, Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;->signOut()Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    sget-object v1, Lcom/clickteam/special/CTSignInClient;->activity:Landroid/app/Activity;

    new-instance v2, Lcom/clickteam/special/CTSignInClient$2;

    invoke-direct {v2, p0}, Lcom/clickteam/special/CTSignInClient$2;-><init>(Lcom/clickteam/special/CTSignInClient;)V

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method public signOutByUI()V
    .locals 1

    const/4 v0, 0x0

    .line 250
    invoke-static {v0}, Lcom/clickteam/special/CTSignInClient;->onSignOutComplete(Ljava/lang/Void;)V

    return-void
.end method
