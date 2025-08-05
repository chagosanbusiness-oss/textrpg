.class public LExtensions/CRunGPGConnect;
.super LExtensions/CRunExtension;
.source "CRunGPGConnect.java"

# interfaces
.implements Lcom/clickteam/special/CTSignInClient$OnSignInListener;


# static fields
.field public static final ACTDGIFTBYFIELD:I = 0xa

.field public static final ACTDREQUESTALL:I = 0x9

.field public static final ACTDWISHBYFIELD:I = 0xb

.field public static final ACTGIFTBYFIELD:I = 0x7

.field public static final ACTLOGDEFACCOUNT:I = 0x0

.field public static final ACTLOGINAUTO:I = 0xe

.field public static final ACTLOGINBUTTON:I = 0x1

.field public static final ACTLOGOUT:I = 0xc

.field public static final ACTOPENINBOX:I = 0x4

.field public static final ACTREADPLAYERINFO:I = 0xd

.field public static final ACTREADPLAYERSTATS:I = 0xf

.field public static final ACTREADREQUESTS:I = 0x5

.field public static final ACTREQUESTALL:I = 0x6

.field public static final ACTSENDGIFT:I = 0x2

.field public static final ACTSENDWISH:I = 0x3

.field public static final ACTWISHBYFIELD:I = 0x8

.field public static final CNDACCEPTEDGIFTS:I = 0x7

.field public static final CNDACCEPTEDWISHS:I = 0x8

.field public static final CNDGIFTSENT:I = 0x3

.field public static final CNDISGOOGLESERVICES:I = 0xd

.field public static final CNDISPLAYGAMES:I = 0xc

.field public static final CNDLOCALPLAYER:I = 0x1

.field public static final CNDLOGINFAILED:I = 0x2

.field public static final CNDLOGINOK:I = 0x0

.field public static final CNDLOGOUTOK:I = 0xe

.field public static final CNDONERROR:I = 0xb

.field public static final CNDONPLAYERINFO:I = 0xf

.field public static final CNDONPLAYERSTATS:I = 0x10

.field public static final CNDONUICLOSED:I = 0xa

.field public static final CNDPENDGIFTS:I = 0x5

.field public static final CNDPENDWISHS:I = 0x6

.field public static final CNDREADREQUESTS:I = 0x9

.field public static final CNDWISHSENT:I = 0x4

.field public static final CND_LAST:I = 0x11

.field private static final DEFAULT_LIFETIME:I = 0x7

.field public static final EXPCONVTIMESTAMP:I = 0xc

.field public static final EXPDATABLOCK:I = 0xd

.field public static final EXPERROR:I = 0x0

.field public static final EXPERRORSTR:I = 0x1

.field public static final EXPLASTGIFTSQTY:I = 0x5

.field public static final EXPLASTLOGSTATUS:I = 0x10

.field public static final EXPLASTWISHQTY:I = 0x6

.field public static final EXPPLAYERALIAS:I = 0x2

.field public static final EXPPLAYEREMAIL:I = 0x11

.field public static final EXPPLAYERID:I = 0x3

.field public static final EXPPLAYERIMG:I = 0xf

.field public static final EXPPLAYERURL:I = 0x4

.field public static final EXPPLAYSERVSTAT:I = 0xe

.field public static final EXPPLAYSTATAVGS:I = 0x13

.field public static final EXPPLAYSTATDAYL:I = 0x14

.field public static final EXPPLAYSTATNOP:I = 0x15

.field public static final EXPPLAYSTATNOS:I = 0x16

.field public static final EXPPLAYSTATSEP:I = 0x17

.field public static final EXPPLAYSTATSPP:I = 0x18

.field public static final EXPREQPLAYERID:I = 0x8

.field public static final EXPREQPLAYERNAME:I = 0x9

.field public static final EXPREQUESTIDX:I = 0xa

.field public static final EXPREQUESTQTY:I = 0x7

.field public static final EXPREQUESTTYPE:I = 0xb

.field public static final EXPSERVERCODE:I = 0x12

.field private static GPC_AUTO:I = 0x1

.field private static GPC_EMAIL:I = 0x10

.field private static GPC_TOKEN:I = 0x2

.field private static final PLAY_SERVICES_RESOLUTION_REQUEST:I = 0x75bc98f

.field private static final RC_SIGN_IN:I = 0x2329


# instance fields
.field private Error:I

.field public IconImages:[S

.field ImagesNumbers:S

.field private PhotoImagePath:Ljava/lang/String;

.field private PhotoUrl:Ljava/lang/String;

.field private PlayerId:Ljava/lang/String;

.field private PlayerName:Ljava/lang/String;

.field private StatsAvgSessions:F

.field private StatsDaysLastPlay:I

.field private StatsNumOfPurchases:I

.field private StatsNumOfSessions:I

.field private StatsSessionPerct:F

.field private StatsSpendPerct:F

.field private activity:Landroid/app/Activity;

.field private bEmail:Z

.field private bPlayerOk:Z

.field private bToken:Z

.field private expRet:LExpressions/CValue;

.field private flag:I

.field private isGoogleServicesInstalled:Z

.field private isPlayGamesAvailable:Z

.field private lastLoginStatus:I

.field private mAutoStartSignInFlow:Z

.field private mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

.field private mPlayersClient:Lcom/google/android/gms/games/PlayersClient;

.field private mSignInClicked:Z

.field private mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

.field private playServicesStatus:I

.field private resultSentOk:I

.field private szError:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 243
    invoke-direct {p0}, LExtensions/CRunExtension;-><init>()V

    const/4 v0, 0x0

    .line 150
    iput-boolean v0, p0, LExtensions/CRunGPGConnect;->mSignInClicked:Z

    const/4 v0, 0x1

    .line 154
    iput-boolean v0, p0, LExtensions/CRunGPGConnect;->mAutoStartSignInFlow:Z

    const-string v1, ""

    .line 167
    iput-object v1, p0, LExtensions/CRunGPGConnect;->szError:Ljava/lang/String;

    const/4 v1, 0x0

    .line 171
    iput-object v1, p0, LExtensions/CRunGPGConnect;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 172
    iput-object v1, p0, LExtensions/CRunGPGConnect;->mPlayersClient:Lcom/google/android/gms/games/PlayersClient;

    .line 244
    sput-boolean v0, LRuntime/MMFRuntime;->GPGObject:Z

    .line 245
    new-instance v0, LExpressions/CValue;

    invoke-direct {v0}, LExpressions/CValue;-><init>()V

    iput-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    .line 246
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iput-object v0, p0, LExtensions/CRunGPGConnect;->activity:Landroid/app/Activity;

    return-void
.end method

.method static synthetic access$002(LExtensions/CRunGPGConnect;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 65
    iput-object p1, p0, LExtensions/CRunGPGConnect;->PlayerName:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1002(LExtensions/CRunGPGConnect;F)F
    .locals 0

    .line 65
    iput p1, p0, LExtensions/CRunGPGConnect;->StatsSpendPerct:F

    return p1
.end method

.method static synthetic access$102(LExtensions/CRunGPGConnect;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 65
    iput-object p1, p0, LExtensions/CRunGPGConnect;->PlayerId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$202(LExtensions/CRunGPGConnect;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 65
    iput-object p1, p0, LExtensions/CRunGPGConnect;->PhotoUrl:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$300(LExtensions/CRunGPGConnect;Ljava/lang/Exception;Ljava/lang/String;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2}, LExtensions/CRunGPGConnect;->onError(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$402(LExtensions/CRunGPGConnect;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 65
    iput-object p1, p0, LExtensions/CRunGPGConnect;->PhotoImagePath:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$502(LExtensions/CRunGPGConnect;F)F
    .locals 0

    .line 65
    iput p1, p0, LExtensions/CRunGPGConnect;->StatsAvgSessions:F

    return p1
.end method

.method static synthetic access$602(LExtensions/CRunGPGConnect;I)I
    .locals 0

    .line 65
    iput p1, p0, LExtensions/CRunGPGConnect;->StatsDaysLastPlay:I

    return p1
.end method

.method static synthetic access$702(LExtensions/CRunGPGConnect;I)I
    .locals 0

    .line 65
    iput p1, p0, LExtensions/CRunGPGConnect;->StatsNumOfPurchases:I

    return p1
.end method

.method static synthetic access$802(LExtensions/CRunGPGConnect;I)I
    .locals 0

    .line 65
    iput p1, p0, LExtensions/CRunGPGConnect;->StatsNumOfSessions:I

    return p1
.end method

.method static synthetic access$902(LExtensions/CRunGPGConnect;F)F
    .locals 0

    .line 65
    iput p1, p0, LExtensions/CRunGPGConnect;->StatsSessionPerct:F

    return p1
.end method

.method private actDismissGiftByField(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    return-void
.end method

.method private actDismissRequestAll(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    return-void
.end method

.method private actDismissWishByField(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    return-void
.end method

.method private actGiftByField(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    return-void
.end method

.method private actLogDefAccount(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 561
    iget-object p1, p0, LExtensions/CRunGPGConnect;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->isSignedIn()Z

    move-result p1

    if-nez p1, :cond_0

    .line 562
    iget-object p1, p0, LExtensions/CRunGPGConnect;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    invoke-virtual {p1}, Lcom/clickteam/special/CTSignInClient;->signInSilently()V

    :cond_0
    return-void
.end method

.method private actLogInAuto(LActions/CActExtension;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 636
    iget-object p1, p0, LExtensions/CRunGPGConnect;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    .line 637
    iput-boolean v0, p0, LExtensions/CRunGPGConnect;->mSignInClicked:Z

    const/16 v0, 0x2329

    .line 638
    invoke-virtual {p1, v0}, Lcom/clickteam/special/CTSignInClient;->signInAuto(I)V

    :cond_0
    return-void
.end method

.method private actLogInButton(LActions/CActExtension;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 568
    iget-object p1, p0, LExtensions/CRunGPGConnect;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    .line 569
    iput-boolean v0, p0, LExtensions/CRunGPGConnect;->mSignInClicked:Z

    const/16 v0, 0x2329

    .line 570
    invoke-virtual {p1, v0}, Lcom/clickteam/special/CTSignInClient;->signInNormal(I)V

    :cond_0
    return-void
.end method

.method private actLogOut(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 616
    iget-object p1, p0, LExtensions/CRunGPGConnect;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->isSignedIn()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 617
    iget-object p1, p0, LExtensions/CRunGPGConnect;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    invoke-virtual {p1}, Lcom/clickteam/special/CTSignInClient;->signOut()V

    .line 618
    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->isSignedIn()Z

    move-result p1

    iput-boolean p1, p0, LExtensions/CRunGPGConnect;->bPlayerOk:Z

    :cond_0
    return-void
.end method

.method private actOpenInBox(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    return-void
.end method

.method private actReadPlayerInfo(LActions/CActExtension;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 625
    iget-object p1, p0, LExtensions/CRunGPGConnect;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->isSignedIn()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 626
    iget-object p1, p0, LExtensions/CRunGPGConnect;->mPlayersClient:Lcom/google/android/gms/games/PlayersClient;

    if-eqz p1, :cond_0

    .line 627
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->fillPlayerData()V

    goto :goto_0

    .line 629
    :cond_0
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "No Player Info ..."

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    const-string v0, "Error during login"

    invoke-direct {p0, p1, v0}, LExtensions/CRunGPGConnect;->onError(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private actReadPlayerStats(LActions/CActExtension;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 644
    iget-object p1, p0, LExtensions/CRunGPGConnect;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->isSignedIn()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 645
    iget-object p1, p0, LExtensions/CRunGPGConnect;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eqz p1, :cond_0

    .line 646
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->readPlayerStats()V

    goto :goto_0

    .line 648
    :cond_0
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "No Player Info ..."

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    const-string v0, "Error during login"

    invoke-direct {p0, p1, v0}, LExtensions/CRunGPGConnect;->onError(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private actReadRequests(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    return-void
.end method

.method private actRequestAll(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    return-void
.end method

.method private actSendGift(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    return-void
.end method

.method private actSendWish(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    return-void
.end method

.method private actWishByField(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    return-void
.end method

.method private static checkPlayServices(Landroid/app/Activity;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "activity"
        }
    .end annotation

    .line 209
    invoke-static {}, Lcom/google/android/gms/common/GoogleApiAvailability;->getInstance()Lcom/google/android/gms/common/GoogleApiAvailability;

    move-result-object v0

    .line 210
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/GoogleApiAvailability;->isGooglePlayServicesAvailable(Landroid/content/Context;)I

    move-result v1

    if-eqz v1, :cond_1

    .line 212
    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/GoogleApiAvailability;->isUserResolvableError(I)Z

    move-result v2

    if-eqz v2, :cond_0

    const v2, 0x75bc98f

    .line 213
    invoke-virtual {v0, p0, v1, v2}, Lcom/google/android/gms/common/GoogleApiAvailability;->getErrorDialog(Landroid/app/Activity;II)Landroid/app/Dialog;

    move-result-object p0

    .line 214
    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    goto :goto_0

    :cond_0
    const-string v0, "Error this device can not run Play services ..."

    .line 216
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 217
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :goto_0
    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private cndLocalPlayer(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 523
    iget-object p1, p0, LExtensions/CRunGPGConnect;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_0

    .line 524
    iget-boolean p1, p0, LExtensions/CRunGPGConnect;->bPlayerOk:Z

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private cndLoginFailed(LConditions/CCndExtension;)Z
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

.method private cndLoginOk(LConditions/CCndExtension;)Z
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

.method private cndOnError(LConditions/CCndExtension;)Z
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

.method private cndOnLogOutOK(LConditions/CCndExtension;)Z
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

.method private cndOnPlayerInfo(LConditions/CCndExtension;)Z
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

.method private cndOnPlayerStats(LConditions/CCndExtension;)Z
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

.method private expAverageSessionsMinutes()LExpressions/CValue;
    .locals 3

    .line 802
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const-wide/high16 v1, -0x4010000000000000L    # -1.0

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    .line 803
    iget-object v0, p0, LExtensions/CRunGPGConnect;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eqz v0, :cond_0

    .line 804
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunGPGConnect;->StatsAvgSessions:F

    float-to-double v1, v1

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    .line 806
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expConvertTimestamp()LExpressions/CValue;
    .locals 5

    .line 747
    iget-object v0, p0, LExtensions/CRunGPGConnect;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 748
    iget-object v1, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 749
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xd

    if-ne v1, v2, :cond_0

    .line 750
    new-instance v1, Ljava/text/SimpleDateFormat;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "yyyy-MM-dd HH:mm:ss.SSS"

    invoke-direct {v1, v3, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 751
    new-instance v2, Ljava/util/Date;

    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 752
    iget-object v1, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 754
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expDataRequests()LExpressions/CValue;
    .locals 2

    .line 759
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 760
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expDaysLastPlayed()LExpressions/CValue;
    .locals 2

    .line 811
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 812
    iget-object v0, p0, LExtensions/CRunGPGConnect;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eqz v0, :cond_0

    .line 813
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunGPGConnect;->StatsDaysLastPlay:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 815
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expError()LExpressions/CValue;
    .locals 2

    .line 661
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunGPGConnect;->Error:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 662
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expErrorStr()LExpressions/CValue;
    .locals 2

    .line 667
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunGPGConnect;->szError:Ljava/lang/String;

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 668
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLastLoginStatus()LExpressions/CValue;
    .locals 2

    .line 781
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunGPGConnect;->lastLoginStatus:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 782
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expLastGiftsQty()LExpressions/CValue;
    .locals 2

    .line 701
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 702
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expLastWishQty()LExpressions/CValue;
    .locals 2

    .line 707
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 708
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expNumberOfPurchases()LExpressions/CValue;
    .locals 2

    .line 820
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 821
    iget-object v0, p0, LExtensions/CRunGPGConnect;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eqz v0, :cond_0

    .line 822
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunGPGConnect;->StatsNumOfPurchases:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 824
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expNumberOfSessions()LExpressions/CValue;
    .locals 2

    .line 829
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 830
    iget-object v0, p0, LExtensions/CRunGPGConnect;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eqz v0, :cond_0

    .line 831
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunGPGConnect;->StatsNumOfSessions:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 833
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expPlayServicesStatus()LExpressions/CValue;
    .locals 2

    .line 765
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {v0}, Lcom/google/android/gms/common/GooglePlayServicesUtil;->isGooglePlayServicesAvailable(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, LExtensions/CRunGPGConnect;->playServicesStatus:I

    .line 766
    iget-object v1, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 767
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expPlayerAlias()LExpressions/CValue;
    .locals 2

    .line 673
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 674
    iget-object v0, p0, LExtensions/CRunGPGConnect;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eqz v0, :cond_0

    .line 675
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunGPGConnect;->PlayerName:Ljava/lang/String;

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 677
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expPlayerEmail()LExpressions/CValue;
    .locals 2

    .line 787
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 788
    iget-object v0, p0, LExtensions/CRunGPGConnect;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, LExtensions/CRunGPGConnect;->bEmail:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;->getEmail()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 789
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunGPGConnect;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    invoke-virtual {v1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;->getEmail()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 791
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expPlayerId()LExpressions/CValue;
    .locals 2

    .line 682
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 683
    iget-object v0, p0, LExtensions/CRunGPGConnect;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eqz v0, :cond_0

    .line 684
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunGPGConnect;->PlayerId:Ljava/lang/String;

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 686
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expPlayerImagePath()LExpressions/CValue;
    .locals 2

    .line 772
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 773
    iget-object v0, p0, LExtensions/CRunGPGConnect;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eqz v0, :cond_0

    .line 774
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunGPGConnect;->PhotoImagePath:Ljava/lang/String;

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 776
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expPlayerURL()LExpressions/CValue;
    .locals 2

    .line 691
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 692
    iget-object v0, p0, LExtensions/CRunGPGConnect;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eqz v0, :cond_0

    .line 693
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunGPGConnect;->PhotoUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 695
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expReqPlayerId()LExpressions/CValue;
    .locals 2

    .line 719
    iget-object v0, p0, LExtensions/CRunGPGConnect;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    .line 720
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 721
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expReqPlayerName()LExpressions/CValue;
    .locals 2

    .line 726
    iget-object v0, p0, LExtensions/CRunGPGConnect;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    .line 727
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 728
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expRequestIdx()LExpressions/CValue;
    .locals 2

    .line 733
    iget-object v0, p0, LExtensions/CRunGPGConnect;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    .line 734
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 735
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expRequestQty()LExpressions/CValue;
    .locals 2

    .line 713
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 714
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expRequestType()LExpressions/CValue;
    .locals 2

    .line 740
    iget-object v0, p0, LExtensions/CRunGPGConnect;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    .line 741
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 742
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expServerTokenCode()LExpressions/CValue;
    .locals 2

    .line 796
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 797
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expSessionsPercentile()LExpressions/CValue;
    .locals 3

    .line 838
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const-wide/high16 v1, -0x4010000000000000L    # -1.0

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    .line 839
    iget-object v0, p0, LExtensions/CRunGPGConnect;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eqz v0, :cond_0

    .line 840
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunGPGConnect;->StatsSessionPerct:F

    float-to-double v1, v1

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    .line 842
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expSpendPercentile()LExpressions/CValue;
    .locals 3

    .line 847
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    const-wide/high16 v1, -0x4010000000000000L    # -1.0

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    .line 848
    iget-object v0, p0, LExtensions/CRunGPGConnect;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eqz v0, :cond_0

    .line 849
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunGPGConnect;->StatsSpendPerct:F

    float-to-double v1, v1

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    .line 851
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGConnect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private fillPlayerData()V
    .locals 2

    .line 915
    iget-object v0, p0, LExtensions/CRunGPGConnect;->mPlayersClient:Lcom/google/android/gms/games/PlayersClient;

    invoke-interface {v0}, Lcom/google/android/gms/games/PlayersClient;->getCurrentPlayer()Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v1, LExtensions/CRunGPGConnect$1;

    invoke-direct {v1, p0}, LExtensions/CRunGPGConnect$1;-><init>(LExtensions/CRunGPGConnect;)V

    .line 916
    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method public static isGooglePlayInstalled(Landroid/content/Context;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 192
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.android.vending"

    const/4 v2, 0x1

    .line 196
    invoke-virtual {p0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 197
    iget-object v1, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v1, p0}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_0

    const-string v1, "Market"

    .line 198
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p0, :cond_0

    const/4 v0, 0x1

    :catch_0
    :cond_0
    return v0
.end method

.method private onError(Ljava/lang/Exception;Ljava/lang/String;)V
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

    const/16 v0, 0x3e9

    .line 908
    iput v0, p0, LExtensions/CRunGPGConnect;->Error:I

    .line 909
    iput-object p2, p0, LExtensions/CRunGPGConnect;->szError:Ljava/lang/String;

    .line 910
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "OnError: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 911
    iget-object p1, p0, LExtensions/CRunGPGConnect;->ho:LObjects/CExtension;

    const/16 p2, 0xb

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, LObjects/CExtension;->pushEvent(II)V

    return-void
.end method

.method private readPlayerStats()V
    .locals 2

    .line 971
    iget-object v0, p0, LExtensions/CRunGPGConnect;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-nez v0, :cond_0

    return-void

    .line 973
    :cond_0
    iget-object v1, p0, LExtensions/CRunGPGConnect;->activity:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/google/android/gms/games/Games;->getPlayerStatsClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)Lcom/google/android/gms/games/PlayerStatsClient;

    move-result-object v0

    const/4 v1, 0x1

    .line 974
    invoke-interface {v0, v1}, Lcom/google/android/gms/games/PlayerStatsClient;->loadPlayerStats(Z)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v1, LExtensions/CRunGPGConnect$3;

    invoke-direct {v1, p0}, LExtensions/CRunGPGConnect$3;-><init>(LExtensions/CRunGPGConnect;)V

    .line 975
    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    return-void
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

    .line 444
    :pswitch_0
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->actReadPlayerStats(LActions/CActExtension;)V

    goto :goto_0

    .line 441
    :pswitch_1
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->actLogInAuto(LActions/CActExtension;)V

    goto :goto_0

    .line 438
    :pswitch_2
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->actReadPlayerInfo(LActions/CActExtension;)V

    goto :goto_0

    .line 435
    :pswitch_3
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->actLogOut(LActions/CActExtension;)V

    goto :goto_0

    .line 432
    :pswitch_4
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->actDismissWishByField(LActions/CActExtension;)V

    goto :goto_0

    .line 429
    :pswitch_5
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->actDismissGiftByField(LActions/CActExtension;)V

    goto :goto_0

    .line 426
    :pswitch_6
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->actDismissRequestAll(LActions/CActExtension;)V

    goto :goto_0

    .line 423
    :pswitch_7
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->actWishByField(LActions/CActExtension;)V

    goto :goto_0

    .line 420
    :pswitch_8
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->actGiftByField(LActions/CActExtension;)V

    goto :goto_0

    .line 417
    :pswitch_9
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->actRequestAll(LActions/CActExtension;)V

    goto :goto_0

    .line 414
    :pswitch_a
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->actReadRequests(LActions/CActExtension;)V

    goto :goto_0

    .line 411
    :pswitch_b
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->actOpenInBox(LActions/CActExtension;)V

    goto :goto_0

    .line 408
    :pswitch_c
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->actSendWish(LActions/CActExtension;)V

    goto :goto_0

    .line 405
    :pswitch_d
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->actSendGift(LActions/CActExtension;)V

    goto :goto_0

    .line 402
    :pswitch_e
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->actLogInButton(LActions/CActExtension;)V

    goto :goto_0

    .line 399
    :pswitch_f
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->actLogDefAccount(LActions/CActExtension;)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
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

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    return p1

    .line 387
    :pswitch_0
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->cndOnPlayerStats(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 385
    :pswitch_1
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->cndOnPlayerInfo(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 383
    :pswitch_2
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->cndOnLogOutOK(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 381
    :pswitch_3
    iget-boolean p1, p0, LExtensions/CRunGPGConnect;->isGoogleServicesInstalled:Z

    return p1

    .line 379
    :pswitch_4
    iget-boolean p1, p0, LExtensions/CRunGPGConnect;->isPlayGamesAvailable:Z

    return p1

    .line 377
    :pswitch_5
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->cndOnError(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 366
    :cond_0
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->cndLoginFailed(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 364
    :cond_1
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->cndLocalPlayer(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 362
    :cond_2
    invoke-direct {p0, p2}, LExtensions/CRunGPGConnect;->cndLoginOk(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    :pswitch_data_0
    .packed-switch 0xb
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public continueRunObject()V
    .locals 1

    .line 332
    iget-object v0, p0, LExtensions/CRunGPGConnect;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz v0, :cond_0

    .line 333
    invoke-virtual {v0}, Lcom/clickteam/special/CTSignInClient;->signInSilently()V

    .line 336
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGConnect;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz v0, :cond_1

    .line 337
    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->isSignedIn()Z

    move-result v0

    iput-boolean v0, p0, LExtensions/CRunGPGConnect;->bPlayerOk:Z

    .line 339
    :cond_1
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {v0}, LExtensions/CRunGPGConnect;->checkPlayServices(Landroid/app/Activity;)Z

    move-result v0

    iput-boolean v0, p0, LExtensions/CRunGPGConnect;->isGoogleServicesInstalled:Z

    .line 340
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {v0}, Lcom/google/android/gms/common/GooglePlayServicesUtil;->isGooglePlayServicesAvailable(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, LExtensions/CRunGPGConnect;->playServicesStatus:I

    const/4 v0, 0x0

    .line 341
    iput v0, p0, LExtensions/CRunGPGConnect;->resultSentOk:I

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

    .line 258
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    .line 259
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    .line 260
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    .line 261
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    .line 262
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result p2

    iput p2, p0, LExtensions/CRunGPGConnect;->flag:I

    const/16 p2, 0x41

    .line 263
    invoke-virtual {p1, p2}, LServices/CBinaryFile;->readString(I)Ljava/lang/String;

    const/16 p2, 0x15

    .line 264
    invoke-virtual {p1, p2}, LServices/CBinaryFile;->readString(I)Ljava/lang/String;

    .line 265
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result p2

    iput-short p2, p0, LExtensions/CRunGPGConnect;->ImagesNumbers:S

    .line 266
    new-array p3, p2, [S

    iput-object p3, p0, LExtensions/CRunGPGConnect;->IconImages:[S

    const/4 p3, 0x0

    if-lez p2, :cond_1

    const/4 p2, 0x0

    .line 270
    :goto_0
    iget-short v0, p0, LExtensions/CRunGPGConnect;->ImagesNumbers:S

    if-ge p2, v0, :cond_0

    .line 272
    iget-object v0, p0, LExtensions/CRunGPGConnect;->IconImages:[S

    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result v1

    aput-short v1, v0, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 275
    :cond_0
    iget-object p1, p0, LExtensions/CRunGPGConnect;->ho:LObjects/CExtension;

    iget-object p2, p0, LExtensions/CRunGPGConnect;->IconImages:[S

    invoke-virtual {p1, p2}, LObjects/CExtension;->loadImageList([S)V

    .line 278
    :cond_1
    iput-boolean p3, p0, LExtensions/CRunGPGConnect;->bPlayerOk:Z

    .line 279
    iput-boolean p3, p0, LExtensions/CRunGPGConnect;->bEmail:Z

    .line 280
    iget p1, p0, LExtensions/CRunGPGConnect;->flag:I

    sget p2, LExtensions/CRunGPGConnect;->GPC_EMAIL:I

    and-int/2addr p2, p1

    const/4 v0, 0x1

    if-eqz p2, :cond_2

    .line 281
    iput-boolean v0, p0, LExtensions/CRunGPGConnect;->bEmail:Z

    .line 282
    :cond_2
    iput-boolean p3, p0, LExtensions/CRunGPGConnect;->bToken:Z

    .line 283
    sget p2, LExtensions/CRunGPGConnect;->GPC_TOKEN:I

    and-int/2addr p1, p2

    if-eqz p1, :cond_3

    .line 284
    iput-boolean v0, p0, LExtensions/CRunGPGConnect;->bToken:Z

    .line 285
    :cond_3
    iget-object p1, p0, LExtensions/CRunGPGConnect;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-nez p1, :cond_4

    .line 286
    invoke-virtual {p0}, LExtensions/CRunGPGConnect;->instanceCTSignInClient()Lcom/clickteam/special/CTSignInClient;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunGPGConnect;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    .line 288
    :cond_4
    iget-object p1, p0, LExtensions/CRunGPGConnect;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_5

    .line 289
    iget-object p2, p0, LExtensions/CRunGPGConnect;->ho:LObjects/CExtension;

    invoke-virtual {p1, p2, p0}, Lcom/clickteam/special/CTSignInClient;->setOnSignInListener(LObjects/CExtension;Lcom/clickteam/special/CTSignInClient$OnSignInListener;)V

    .line 290
    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->isSignedIn()Z

    move-result p1

    iput-boolean p1, p0, LExtensions/CRunGPGConnect;->bPlayerOk:Z

    .line 293
    :cond_5
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {p1}, LExtensions/CRunGPGConnect;->checkPlayServices(Landroid/app/Activity;)Z

    move-result p1

    iput-boolean p1, p0, LExtensions/CRunGPGConnect;->isGoogleServicesInstalled:Z

    .line 294
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {p1}, Lcom/google/android/gms/common/GooglePlayServicesUtil;->isGooglePlayServicesAvailable(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, LExtensions/CRunGPGConnect;->playServicesStatus:I

    const-string p1, ""

    .line 296
    iput-object p1, p0, LExtensions/CRunGPGConnect;->PlayerName:Ljava/lang/String;

    .line 297
    iput-object p1, p0, LExtensions/CRunGPGConnect;->PlayerId:Ljava/lang/String;

    .line 298
    iput-object p1, p0, LExtensions/CRunGPGConnect;->PhotoUrl:Ljava/lang/String;

    const/high16 p1, -0x40800000    # -1.0f

    .line 300
    iput p1, p0, LExtensions/CRunGPGConnect;->StatsAvgSessions:F

    const/4 p2, -0x1

    .line 301
    iput p2, p0, LExtensions/CRunGPGConnect;->StatsDaysLastPlay:I

    .line 302
    iput p2, p0, LExtensions/CRunGPGConnect;->StatsNumOfPurchases:I

    .line 303
    iput p2, p0, LExtensions/CRunGPGConnect;->StatsNumOfSessions:I

    .line 304
    iput p1, p0, LExtensions/CRunGPGConnect;->StatsSessionPerct:F

    .line 305
    iput p1, p0, LExtensions/CRunGPGConnect;->StatsSpendPerct:F

    return p3
.end method

.method public destroyRunObject(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFast"
        }
    .end annotation

    .line 312
    iget-object p1, p0, LExtensions/CRunGPGConnect;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 313
    invoke-virtual {p1, v0, v0}, Lcom/clickteam/special/CTSignInClient;->setOnSignInListener(LObjects/CExtension;Lcom/clickteam/special/CTSignInClient$OnSignInListener;)V

    :cond_0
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

    .line 504
    :pswitch_0
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expSpendPercentile()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 502
    :pswitch_1
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expSessionsPercentile()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 500
    :pswitch_2
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expNumberOfSessions()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 498
    :pswitch_3
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expNumberOfPurchases()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 496
    :pswitch_4
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expDaysLastPlayed()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 494
    :pswitch_5
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expAverageSessionsMinutes()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 492
    :pswitch_6
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expServerTokenCode()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 490
    :pswitch_7
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expPlayerEmail()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 488
    :pswitch_8
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expGetLastLoginStatus()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 486
    :pswitch_9
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expPlayerImagePath()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 484
    :pswitch_a
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expPlayServicesStatus()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 482
    :pswitch_b
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expDataRequests()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 480
    :pswitch_c
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expConvertTimestamp()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 478
    :pswitch_d
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expRequestType()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 476
    :pswitch_e
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expRequestIdx()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 474
    :pswitch_f
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expReqPlayerName()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 472
    :pswitch_10
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expReqPlayerId()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 470
    :pswitch_11
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expRequestQty()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 468
    :pswitch_12
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expLastWishQty()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 466
    :pswitch_13
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expLastGiftsQty()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 464
    :pswitch_14
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expPlayerURL()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 462
    :pswitch_15
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expPlayerId()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 460
    :pswitch_16
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expPlayerAlias()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 458
    :pswitch_17
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expErrorStr()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 456
    :pswitch_18
    invoke-direct {p0}, LExtensions/CRunGPGConnect;->expError()LExpressions/CValue;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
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

    const/16 v0, 0x11

    return v0
.end method

.method public handleRunObject()I
    .locals 3

    .line 319
    iget-object v0, p0, LExtensions/CRunGPGConnect;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    if-eqz v0, :cond_0

    iget v1, p0, LExtensions/CRunGPGConnect;->flag:I

    sget v2, LExtensions/CRunGPGConnect;->GPC_AUTO:I

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    .line 320
    iput-boolean v1, p0, LExtensions/CRunGPGConnect;->mSignInClicked:Z

    const/16 v1, 0x2329

    .line 321
    invoke-virtual {v0, v1}, Lcom/clickteam/special/CTSignInClient;->signInAuto(I)V

    :cond_0
    const/4 v0, 0x2

    return v0
.end method

.method instanceCTSignInClient()Lcom/clickteam/special/CTSignInClient;
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.clickteam.special.CTSignInClient"

    .line 227
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "getInstance"

    .line 229
    move-object v3, v0

    check-cast v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 230
    move-object v2, v0

    check-cast v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 231
    check-cast v1, Lcom/clickteam/special/CTSignInClient;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v1

    .line 236
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method public makePlayerIcon(Landroid/net/Uri;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "uri"
        }
    .end annotation

    .line 941
    new-instance v0, Landroid/widget/ImageView;

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 942
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/common/images/ImageManager;->create(Landroid/content/Context;)Lcom/google/android/gms/common/images/ImageManager;

    move-result-object v0

    .line 943
    new-instance v1, LExtensions/CRunGPGConnect$2;

    invoke-direct {v1, p0}, LExtensions/CRunGPGConnect$2;-><init>(LExtensions/CRunGPGConnect;)V

    invoke-virtual {v0, v1, p1}, Lcom/google/android/gms/common/images/ImageManager;->loadImage(Lcom/google/android/gms/common/images/ImageManager$OnImageLoadedListener;Landroid/net/Uri;)V

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 2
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

    .line 347
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "requestCode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " resultCode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " intent: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_0

    move-object p2, p3

    goto :goto_0

    :cond_0
    const-string p2, "null"

    :goto_0
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, LRuntime/Log;->Log(Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 348
    iput p2, p0, LExtensions/CRunGPGConnect;->resultSentOk:I

    const/16 p2, 0x2329

    if-ne p1, p2, :cond_1

    .line 350
    invoke-static {p3}, Lcom/clickteam/special/CTSignInClient;->processResult(Landroid/content/Intent;)Z

    .line 352
    :cond_1
    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->isSignedIn()Z

    move-result p1

    iput-boolean p1, p0, LExtensions/CRunGPGConnect;->bPlayerOk:Z

    return-void
.end method

.method public onSignDisconnected()V
    .locals 1

    const/4 v0, 0x0

    .line 885
    iput v0, p0, LExtensions/CRunGPGConnect;->lastLoginStatus:I

    return-void
.end method

.method public onSignError(Ljava/lang/String;I)V
    .locals 2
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

    .line 895
    iget-object v0, p0, LExtensions/CRunGPGConnect;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    invoke-virtual {v0}, Lcom/clickteam/special/CTSignInClient;->getLastErrorCode()I

    move-result v0

    iput v0, p0, LExtensions/CRunGPGConnect;->Error:I

    .line 896
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, LExtensions/CRunGPGConnect;->mCTSignInClient:Lcom/clickteam/special/CTSignInClient;

    invoke-virtual {p1}, Lcom/clickteam/special/CTSignInClient;->getLastErrorMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunGPGConnect;->szError:Ljava/lang/String;

    const/4 p1, 0x2

    const/16 v0, 0xb

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    .line 898
    iget-object p2, p0, LExtensions/CRunGPGConnect;->ho:LObjects/CExtension;

    invoke-virtual {p2, v0, v1}, LObjects/CExtension;->pushEvent(II)V

    .line 899
    iget-object p2, p0, LExtensions/CRunGPGConnect;->ho:LObjects/CExtension;

    invoke-virtual {p2, p1, v1}, LObjects/CExtension;->pushEvent(II)V

    goto :goto_0

    .line 902
    :cond_0
    iget-object p2, p0, LExtensions/CRunGPGConnect;->ho:LObjects/CExtension;

    invoke-virtual {p2, v0, v1}, LObjects/CExtension;->activityEvent(II)V

    .line 903
    iget-object p2, p0, LExtensions/CRunGPGConnect;->ho:LObjects/CExtension;

    invoke-virtual {p2, p1, v1}, LObjects/CExtension;->activityEvent(II)V

    :goto_0
    return-void
.end method

.method public onSignInComplete(Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;I)V
    .locals 2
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

    .line 861
    iget-object v0, p0, LExtensions/CRunGPGConnect;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eq v0, p1, :cond_0

    .line 862
    iput-object p1, p0, LExtensions/CRunGPGConnect;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 864
    :cond_0
    iget-object p1, p0, LExtensions/CRunGPGConnect;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    if-eqz p1, :cond_1

    .line 865
    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->isSignedIn()Z

    move-result p1

    iput-boolean p1, p0, LExtensions/CRunGPGConnect;->bPlayerOk:Z

    :cond_1
    const/4 p1, 0x1

    .line 868
    iput p1, p0, LExtensions/CRunGPGConnect;->lastLoginStatus:I

    .line 869
    iget-object v0, p0, LExtensions/CRunGPGConnect;->activity:Landroid/app/Activity;

    iget-object v1, p0, LExtensions/CRunGPGConnect;->mSignedInAccount:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    invoke-static {v0, v1}, Lcom/google/android/gms/games/Games;->getPlayersClient(Landroid/app/Activity;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)Lcom/google/android/gms/games/PlayersClient;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunGPGConnect;->mPlayersClient:Lcom/google/android/gms/games/PlayersClient;

    const/4 v0, 0x0

    if-ne p2, p1, :cond_2

    .line 871
    iget-object p1, p0, LExtensions/CRunGPGConnect;->ho:LObjects/CExtension;

    invoke-virtual {p1, v0, v0}, LObjects/CExtension;->pushEvent(II)V

    goto :goto_0

    .line 873
    :cond_2
    iget-object p1, p0, LExtensions/CRunGPGConnect;->ho:LObjects/CExtension;

    invoke-virtual {p1, v0, v0}, LObjects/CExtension;->activityEvent(II)V

    :goto_0
    return-void
.end method

.method public onSignOutComplete(Ljava/lang/Void;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "result"
        }
    .end annotation

    const/4 p1, 0x0

    .line 878
    iput p1, p0, LExtensions/CRunGPGConnect;->lastLoginStatus:I

    const/4 v0, 0x0

    .line 879
    iput-object v0, p0, LExtensions/CRunGPGConnect;->mPlayersClient:Lcom/google/android/gms/games/PlayersClient;

    .line 880
    iget-object v0, p0, LExtensions/CRunGPGConnect;->ho:LObjects/CExtension;

    const/16 v1, 0xe

    invoke-virtual {v0, v1, p1}, LObjects/CExtension;->pushEvent(II)V

    return-void
.end method

.method public onSignPending(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "status"
        }
    .end annotation

    .line 890
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OnPending status: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method public pauseRunObject()V
    .locals 0

    return-void
.end method
