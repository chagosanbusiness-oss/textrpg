.class public LExtensions/CRunAndroidPlus;
.super LExtensions/CRunExtension;
.source "CRunAndroidPlus.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LExtensions/CRunAndroidPlus$ScreenSynchronize;
    }
.end annotation


# static fields
.field public static final ACTASKACCOUNT:I = 0x33

.field public static final ACTASKFORGC:I = 0x35

.field public static final ACTBARCOLOR:I = 0x20

.field public static final ACTBARTITLE:I = 0x26

.field public static final ACTBARTXTCOLOR:I = 0x21

.field public static final ACTCHANGEDATETIME:I = 0x15

.field public static final ACTDEVICEVOL:I = 0x1e

.field public static final ACTDISABLETOUCH:I = 0x4

.field public static final ACTDISPHOME:I = 0x25

.field public static final ACTDISPLOGO:I = 0x24

.field public static final ACTDISPMENU:I = 0x28

.field public static final ACTDISPTITLE:I = 0x23

.field public static final ACTEMULATEJOYSTICK:I = 0x7

.field public static final ACTENABLETOUCH:I = 0x5

.field public static final ACTFLASHLIGHT:I = 0x19

.field public static final ACTINJECTKEY:I = 0x17

.field public static final ACTLANDSCAPE:I = 0x1c

.field public static final ACTMENTXTCOLOR:I = 0x27

.field public static final ACTMSGALIGN:I = 0x2e

.field public static final ACTMSGDURATION:I = 0x2f

.field public static final ACTMSGHOFFSET:I = 0x30

.field public static final ACTMSGSHOW:I = 0x32

.field public static final ACTMSGVOFSSET:I = 0x31

.field public static final ACTPORTRAIT:I = 0x1b

.field public static final ACTREADLOCALE:I = 0x12

.field public static final ACTREADTIMEZONE:I = 0x14

.field public static final ACTREFRESH:I = 0x3

.field public static final ACTRELEASEJOYSTICK:I = 0x8

.field public static final ACTREQBATTOPTIGNORED:I = 0x34

.field public static final ACTRESTOREFLAG:I = 0x2

.field public static final ACTSAVEFLAG:I = 0x0

.field public static final ACTSETFLAG:I = 0x1

.field public static final ACTSETHOME:I = 0x2b

.field public static final ACTSETICON:I = 0x29

.field public static final ACTSETINMERSIVE:I = 0x1f

.field public static final ACTSETLANGUAGE:I = 0x13

.field public static final ACTSETLOCALBRIGHT:I = 0x10

.field public static final ACTSETLOGO:I = 0x2a

.field public static final ACTSETMENU:I = 0x2c

.field public static final ACTSETPREFBOOL:I = 0xd

.field public static final ACTSETPREFFLOAT:I = 0xc

.field public static final ACTSETPREFINT:I = 0xb

.field public static final ACTSETPREFNAME:I = 0x9

.field public static final ACTSETPREFSTRING:I = 0xa

.field public static final ACTSETSYSBRIGHT:I = 0x11

.field public static final ACTSHAREIMAGE:I = 0xe

.field public static final ACTSHARETEXT:I = 0xf

.field public static final ACTSHORTCUT:I = 0x2d

.field public static final ACTSTARTAPK:I = 0x18

.field public static final ACTSTARTEMULJOYSTICK:I = 0x6

.field public static final ACTSTARTREADMEM:I = 0x36

.field public static final ACTSTARTSLEEP:I = 0x16

.field public static final ACTSTATUSCOLOR:I = 0x22

.field public static final ACTSTATUSCOLTR:I = 0x38

.field public static final ACTSTOPREADMEM:I = 0x37

.field public static final ACTTOANY:I = 0x1d

.field public static final ACTWAKEUP:I = 0x1a

.field public static final CNDACCOUNTCANCEL:I = 0x10

.field public static final CNDACCOUNTOK:I = 0xf

.field public static final CNDAPPFROMPAUSE:I = 0xd

.field public static final CNDDISLANDSCAPE:I = 0x8

.field public static final CNDDISPLAYADJUST:I = 0x1

.field public static final CNDDISPLAYCENTER:I = 0x0

.field public static final CNDDISPLAYFITI:I = 0x2

.field public static final CNDDISPLAYFITIA:I = 0x3

.field public static final CNDDISPLAYFITO:I = 0x4

.field public static final CNDDISPLAYSTRETCH:I = 0x5

.field public static final CNDDISTABLET:I = 0x7

.field public static final CNDDISTOUCHENABLE:I = 0x6

.field public static final CNDISBATTOPTIGNORED:I = 0x11

.field public static final CNDISEXPAVAILABLE:I = 0xc

.field public static final CNDLOCALELIST:I = 0xa

.field public static final CNDSHAREOK:I = 0x9

.field public static final CNDSHAREWITHRESULT:I = 0xe

.field public static final CNDTIMEZONELIST:I = 0xb

.field public static final CND_LAST:I = 0x12

.field public static final EXPGETACTIONBARCOLOR:I = 0x1e

.field public static final EXPGETACTIONBARHEIGHT:I = 0x1d

.field public static final EXPGETDARKERCOLOR:I = 0x1b

.field public static final EXPGETDEFAULTLOCALE:I = 0x13

.field public static final EXPGETDEFAULTTIMEZONEGMT:I = 0x18

.field public static final EXPGETDEFAULTTIMEZONEID:I = 0x17

.field public static final EXPGETDEVICEVOL:I = 0x1a

.field public static final EXPGETDMODE:I = 0x0

.field public static final EXPGETFREEMEM:I = 0x21

.field public static final EXPGETGOOGLEACCOUNT:I = 0x1f

.field public static final EXPGETKEYBHEIGHT:I = 0x27

.field public static final EXPGETLIGHTERCOLOR:I = 0x1c

.field public static final EXPGETLOCALBRIGHT:I = 0xe

.field public static final EXPGETLOCALE:I = 0x11

.field public static final EXPGETLOCALECOUNTRY:I = 0x12

.field public static final EXPGETLOCALEQTY:I = 0x10

.field public static final EXPGETMAXMEM:I = 0x23

.field public static final EXPGETNATIVEMEM:I = 0x24

.field public static final EXPGETORIGDMODE:I = 0x2

.field public static final EXPGETPREFBOOL:I = 0xd

.field public static final EXPGETPREFFLOAT:I = 0xc

.field public static final EXPGETPREFINTEGER:I = 0xb

.field public static final EXPGETPREFSTRING:I = 0xa

.field public static final EXPGETSAVEDMODE:I = 0x1

.field public static final EXPGETSCREENDENSITY:I = 0x8

.field public static final EXPGETSCREENDENSRATIO:I = 0x9

.field public static final EXPGETSCREENDPIHORZ:I = 0x6

.field public static final EXPGETSCREENDPIVERT:I = 0x7

.field public static final EXPGETSCREENHEIGHT:I = 0x5

.field public static final EXPGETSCREENSIZE:I = 0x3

.field public static final EXPGETSCREENWIDTH:I = 0x4

.field public static final EXPGETSYSBRIGHT:I = 0xf

.field public static final EXPGETTIMEZONEGMT:I = 0x16

.field public static final EXPGETTIMEZONEID:I = 0x15

.field public static final EXPGETTIMEZONEQTY:I = 0x14

.field public static final EXPGETTOPVWHEIGHT:I = 0x26

.field public static final EXPGETTOPVWWIDTH:I = 0x25

.field public static final EXPGETTOTALMEM:I = 0x20

.field public static final EXPGETUNIQUEHARDID:I = 0x19

.field public static final EXPGETUSEDMEM:I = 0x22

.field static HOF_TRUEEVENT:S = 0x2s

.field public static final REQUEST_ACCOUNTCODE:I = 0xa962639

.field public static final SHARED_OK:I = 0x98c6b9

.field private static screenSizeDensDPI:I = 0x0

.field private static screenSizeDensRatio:F = 0.0f

.field private static screenSizeDpiHorz:D = 0.0

.field private static screenSizeDpiVert:D = 0.0

.field private static screenSizeHeight:D = -1.0

.field private static screenSizeWidth:D = -1.0


# instance fields
.field private ActualMode:I

.field private KeyBoardHeight:LExtensions/KeyboardHeight;

.field private OriginalMode:I

.field private PreferenceName:Ljava/lang/String;

.field private ReadMemoryDelay:I

.field private SavedMode:I

.field private app:LApplication/CRunApp;

.field private appEndOn:Z

.field private autorelease:I

.field private camManager:Landroid/hardware/camera2/CameraManager;

.field private camera:Landroid/hardware/Camera;

.field private cameraId:Ljava/lang/String;

.field private dRet:LExpressions/CValue;

.field private emulEvent:I

.field private enabled_perms_cam:Z

.field private freeSize:D

.field private googleAccount:Ljava/lang/String;

.field private googleAcctRet:I

.field private final handlerMem:Landroid/os/Handler;

.field private horizontalOffset:I

.field private isBatteryOptimized:Z

.field private islandscape:Z

.field private istablet:Z

.field private keyboardHeight:I

.field private lastCmd:B

.field private localeEvent:I

.field private locs:[Ljava/util/Locale;

.field private manifest_camera:Z

.field private maxSize:D

.field private nativeSize:D

.field private once_perms_cam:Z

.field private prefsPrivate:Landroid/content/SharedPreferences;

.field private run:LRunLoop/CRun;

.field private final runMem:Ljava/lang/Runnable;

.field private screenListener:LExtensions/ScreenListener$OnScreenResultListener;

.field private screenSizeInches:D

.field screenSync:LExtensions/CRunAndroidPlus$ScreenSynchronize;

.field private screenbright:F

.field private shareRes:I

.field private shareRet:Ljava/lang/Boolean;

.field private systembright:I

.field private timezoneEvent:I

.field private timezones:[Ljava/lang/String;

.field private toastDuration:I

.field private toastGravity:I

.field private totalSize:D

.field private usedSize:D

.field private verticalOffset:I

.field private wl:Landroid/os/PowerManager$WakeLock;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 6

    .line 376
    invoke-direct {p0}, LExtensions/CRunExtension;-><init>()V

    const/4 v0, 0x0

    .line 228
    iput-boolean v0, p0, LExtensions/CRunAndroidPlus;->islandscape:Z

    .line 229
    iput-boolean v0, p0, LExtensions/CRunAndroidPlus;->istablet:Z

    .line 230
    iput-boolean v0, p0, LExtensions/CRunAndroidPlus;->isBatteryOptimized:Z

    const-wide/high16 v1, -0x4010000000000000L    # -1.0

    .line 232
    iput-wide v1, p0, LExtensions/CRunAndroidPlus;->screenSizeInches:D

    const/4 v3, 0x0

    .line 241
    iput-object v3, p0, LExtensions/CRunAndroidPlus;->locs:[Ljava/util/Locale;

    .line 258
    iput-object v3, p0, LExtensions/CRunAndroidPlus;->app:LApplication/CRunApp;

    .line 259
    iput-object v3, p0, LExtensions/CRunAndroidPlus;->run:LRunLoop/CRun;

    const-wide/16 v4, 0x0

    .line 271
    iput-wide v4, p0, LExtensions/CRunAndroidPlus;->freeSize:D

    .line 272
    iput-wide v4, p0, LExtensions/CRunAndroidPlus;->totalSize:D

    .line 273
    iput-wide v1, p0, LExtensions/CRunAndroidPlus;->usedSize:D

    .line 274
    iput-wide v1, p0, LExtensions/CRunAndroidPlus;->maxSize:D

    .line 275
    iput-wide v1, p0, LExtensions/CRunAndroidPlus;->nativeSize:D

    .line 284
    iput-object v3, p0, LExtensions/CRunAndroidPlus;->wl:Landroid/os/PowerManager$WakeLock;

    .line 517
    iput-boolean v0, p0, LExtensions/CRunAndroidPlus;->appEndOn:Z

    .line 1332
    iput-object v3, p0, LExtensions/CRunAndroidPlus;->cameraId:Ljava/lang/String;

    .line 2226
    new-instance v1, LExtensions/CRunAndroidPlus$25;

    invoke-direct {v1, p0}, LExtensions/CRunAndroidPlus$25;-><init>(LExtensions/CRunAndroidPlus;)V

    iput-object v1, p0, LExtensions/CRunAndroidPlus;->screenListener:LExtensions/ScreenListener$OnScreenResultListener;

    .line 2234
    new-instance v1, LExtensions/CRunAndroidPlus$ScreenSynchronize;

    invoke-direct {v1, p0}, LExtensions/CRunAndroidPlus$ScreenSynchronize;-><init>(LExtensions/CRunAndroidPlus;)V

    iput-object v1, p0, LExtensions/CRunAndroidPlus;->screenSync:LExtensions/CRunAndroidPlus$ScreenSynchronize;

    .line 2434
    new-instance v1, LExtensions/CRunAndroidPlus$26;

    invoke-direct {v1, p0}, LExtensions/CRunAndroidPlus$26;-><init>(LExtensions/CRunAndroidPlus;)V

    iput-object v1, p0, LExtensions/CRunAndroidPlus;->runMem:Ljava/lang/Runnable;

    .line 377
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, p0, LExtensions/CRunAndroidPlus;->handlerMem:Landroid/os/Handler;

    .line 378
    new-instance v1, LExpressions/CValue;

    invoke-direct {v1, v0}, LExpressions/CValue;-><init>(I)V

    iput-object v1, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-void
.end method

.method private static CheckCPU(Ljava/lang/String;)Z
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "s"
        }
    .end annotation

    .line 2332
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 2334
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 2336
    aget-char v4, p0, v2

    const/16 v5, 0x30

    if-ne v4, v5, :cond_0

    add-int/lit8 v3, v3, 0x1

    .line 2338
    :cond_0
    div-int/lit8 v4, v0, 0x2

    if-le v3, v4, :cond_1

    return v1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method private static ReadCPUinfo()Ljava/lang/String;
    .locals 5

    .line 2302
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    .line 2303
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :try_start_0
    const-string v1, "/system/bin/cat"

    const-string v2, "/proc/cpuinfo"

    .line 2306
    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 2307
    new-instance v2, Ljava/lang/ProcessBuilder;

    invoke-direct {v2, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 2309
    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    .line 2310
    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    const/16 v2, 0x400

    new-array v2, v2, [B

    .line 2313
    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    .line 2314
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v2}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 2316
    :cond_0
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 2318
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 2320
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private RestoreAutoEnd()V
    .locals 2

    .line 525
    iget-boolean v0, p0, LExtensions/CRunAndroidPlus;->appEndOn:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 526
    iput-boolean v0, p0, LExtensions/CRunAndroidPlus;->appEndOn:Z

    .line 527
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

    .line 533
    iget-boolean v0, p0, LExtensions/CRunAndroidPlus;->appEndOn:Z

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

    .line 534
    iput-boolean v0, p0, LExtensions/CRunAndroidPlus;->appEndOn:Z

    .line 535
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v1, v1, -0x401

    iput v1, v0, LApplication/CRunApp;->hdr2Options:I

    :cond_0
    return-void
.end method

.method static synthetic access$002(LExtensions/CRunAndroidPlus;F)F
    .locals 0

    .line 96
    iput p1, p0, LExtensions/CRunAndroidPlus;->screenbright:F

    return p1
.end method

.method static synthetic access$102(LExtensions/CRunAndroidPlus;I)I
    .locals 0

    .line 96
    iput p1, p0, LExtensions/CRunAndroidPlus;->keyboardHeight:I

    return p1
.end method

.method static synthetic access$200(LExtensions/CRunAndroidPlus;)Landroid/hardware/Camera;
    .locals 0

    .line 96
    iget-object p0, p0, LExtensions/CRunAndroidPlus;->camera:Landroid/hardware/Camera;

    return-object p0
.end method

.method static synthetic access$202(LExtensions/CRunAndroidPlus;Landroid/hardware/Camera;)Landroid/hardware/Camera;
    .locals 0

    .line 96
    iput-object p1, p0, LExtensions/CRunAndroidPlus;->camera:Landroid/hardware/Camera;

    return-object p1
.end method

.method static synthetic access$302(LExtensions/CRunAndroidPlus;Z)Z
    .locals 0

    .line 96
    iput-boolean p1, p0, LExtensions/CRunAndroidPlus;->enabled_perms_cam:Z

    return p1
.end method

.method static synthetic access$400(LExtensions/CRunAndroidPlus;)I
    .locals 0

    .line 96
    iget p0, p0, LExtensions/CRunAndroidPlus;->ReadMemoryDelay:I

    return p0
.end method

.method static synthetic access$500(LExtensions/CRunAndroidPlus;)Landroid/os/Handler;
    .locals 0

    .line 96
    iget-object p0, p0, LExtensions/CRunAndroidPlus;->handlerMem:Landroid/os/Handler;

    return-object p0
.end method

.method private actActionBarTitle(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1664
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 1665
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LExtensions/CRunAndroidPlus$17;

    invoke-direct {v1, p0, p1}, LExtensions/CRunAndroidPlus$17;-><init>(LExtensions/CRunAndroidPlus;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private actAskAccount(LActions/CActExtension;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    const-string p1, "com.google"

    .line 1848
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v0 .. v7}, Lcom/google/android/gms/common/AccountPicker;->newChooseAccountIntent(Landroid/accounts/Account;Ljava/util/ArrayList;[Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    move-result-object p1

    .line 1849
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->SuspendAutoEnd()V

    .line 1850
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const v1, 0xa962639

    invoke-virtual {v0, p1, v1}, LRuntime/MMFRuntime;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "Activity not found"

    .line 1852
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private actAskGCforFreeMemory(LActions/CActExtension;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1880
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p1

    .line 1881
    invoke-virtual {p1}, Ljava/lang/Runtime;->gc()V

    .line 1882
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Used memory(MB): "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, LExtensions/CRunAndroidPlus;->getUsedMemorySize()J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    long-to-double v0, v0

    const-wide/high16 v2, 0x4090000000000000L    # 1024.0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    div-double/2addr v0, v2

    double-to-int v0, v0

    :try_start_1
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1884
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Request failed with error:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private actBarColor(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1574
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamColour(LRunLoop/CRun;I)I

    move-result p1

    .line 1575
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LExtensions/CRunAndroidPlus$11;

    invoke-direct {v1, p0, p1}, LExtensions/CRunAndroidPlus$11;-><init>(LExtensions/CRunAndroidPlus;I)V

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private actBarTextColor(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1589
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamColour(LRunLoop/CRun;I)I

    move-result p1

    .line 1590
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LExtensions/CRunAndroidPlus$12;

    invoke-direct {v1, p0, p1}, LExtensions/CRunAndroidPlus$12;-><init>(LExtensions/CRunAndroidPlus;I)V

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private actChangeTimeSettings(LActions/CActExtension;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1280
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.DATE_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1281
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->SuspendAutoEnd()V

    .line 1282
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0, p1}, LRuntime/MMFRuntime;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private actDeviceVolume(LActions/CActExtension;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1520
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    cmpl-float v2, p1, v0

    if-lez v2, :cond_0

    const/high16 p1, 0x42c80000    # 100.0f

    :cond_0
    const/4 v2, 0x0

    cmpg-float v3, p1, v2

    if-gez v3, :cond_1

    const/4 p1, 0x0

    .line 1528
    :cond_1
    invoke-virtual {p0}, LExtensions/CRunAndroidPlus;->getDeviceVolume()F

    move-result v2

    cmpl-float v2, v2, p1

    if-nez v2, :cond_2

    return-void

    .line 1531
    :cond_2
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v2}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "audio"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/AudioManager;

    if-eqz v2, :cond_3

    const/4 v3, 0x3

    .line 1533
    invoke-virtual {v2, v3}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v4

    div-float/2addr p1, v0

    int-to-float v0, v4

    mul-float p1, p1, v0

    .line 1535
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 1536
    invoke-virtual {v2, v3, p1, v1}, Landroid/media/AudioManager;->setStreamVolume(III)V

    :cond_3
    return-void
.end method

.method private actDisableTouch(LActions/CActExtension;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1018
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->mainView:LRuntime/MainView;

    if-eqz p1, :cond_0

    .line 1019
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->mainView:LRuntime/MainView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, LExtensions/CRunAndroidPlus;->enableDisableViewGroup(Landroid/view/ViewGroup;Z)V

    :cond_0
    return-void
.end method

.method private actDisplayHomeUp(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1649
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 1650
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LExtensions/CRunAndroidPlus$16;

    invoke-direct {v1, p0, p1}, LExtensions/CRunAndroidPlus$16;-><init>(LExtensions/CRunAndroidPlus;I)V

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private actDisplayLogo(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1634
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 1635
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LExtensions/CRunAndroidPlus$15;

    invoke-direct {v1, p0, p1}, LExtensions/CRunAndroidPlus$15;-><init>(LExtensions/CRunAndroidPlus;I)V

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private actDisplayMenuMode(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1693
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    if-eqz p1, :cond_0

    .line 1694
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const/4 v0, 0x1

    iput-boolean v0, p1, LRuntime/MMFRuntime;->menuMode:Z

    goto :goto_0

    .line 1696
    :cond_0
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iput-boolean v1, p1, LRuntime/MMFRuntime;->menuMode:Z

    .line 1698
    :goto_0
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v0, LExtensions/CRunAndroidPlus$19;

    invoke-direct {v0, p0}, LExtensions/CRunAndroidPlus$19;-><init>(LExtensions/CRunAndroidPlus;)V

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private actDisplayTitle(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1619
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 1620
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LExtensions/CRunAndroidPlus$14;

    invoke-direct {v1, p0, p1}, LExtensions/CRunAndroidPlus$14;-><init>(LExtensions/CRunAndroidPlus;I)V

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private actEmulateJoystick(LActions/CActExtension;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1044
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v0

    .line 1045
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 1047
    sget-boolean v1, LRuntime/MMFRuntime;->joystickEmul:Z

    if-nez v1, :cond_0

    return-void

    :cond_0
    if-ge v0, v2, :cond_1

    const/4 v1, 0x4

    if-le v0, v1, :cond_1

    return-void

    :cond_1
    const/16 v1, 0x3f

    if-gez p1, :cond_2

    if-le p1, v1, :cond_2

    return-void

    :cond_2
    add-int/lit8 v0, v0, -0x1

    .line 1058
    sget-object v3, LApplication/CJoystickEmulated;->rhPlayer:[B

    .line 1060
    sget-boolean v4, LApplication/CJoystickEmulated;->autorelease:Z

    if-eqz v4, :cond_3

    iget-byte v4, p0, LExtensions/CRunAndroidPlus;->lastCmd:B

    and-int/lit8 v4, v4, 0x30

    if-eqz v4, :cond_3

    .line 1061
    aget-byte v4, v3, v0

    and-int/lit8 v4, v4, 0xf

    int-to-byte v4, v4

    aput-byte v4, v3, v0

    .line 1063
    :cond_3
    aget-byte v4, v3, v0

    and-int/2addr p1, v1

    int-to-byte p1, p1

    iput-byte p1, p0, LExtensions/CRunAndroidPlus;->lastCmd:B

    or-int/2addr p1, v4

    int-to-byte p1, p1

    aput-byte p1, v3, v0

    .line 1065
    iget-object p1, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getEventCount()I

    move-result p1

    add-int/2addr p1, v2

    iput p1, p0, LExtensions/CRunAndroidPlus;->emulEvent:I

    return-void
.end method

.method private actEnableTouch(LActions/CActExtension;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1026
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->mainView:LRuntime/MainView;

    if-eqz p1, :cond_0

    .line 1027
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->mainView:LRuntime/MainView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, LExtensions/CRunAndroidPlus;->enableDisableViewGroup(Landroid/view/ViewGroup;Z)V

    :cond_0
    return-void
.end method

.method private actFlashLight(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1411
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 1412
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "android.permission.CAMERA"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, LExtensions/CRunAndroidPlus$6;

    invoke-direct {v2, p0, p1}, LExtensions/CRunAndroidPlus$6;-><init>(LExtensions/CRunAndroidPlus;I)V

    invoke-virtual {v0, v1, v2}, LRuntime/MMFRuntime;->askForPermission([Ljava/lang/String;LRuntime/PermissionsResultAction;)V

    return-void
.end method

.method private actInjectKey(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1291
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 1292
    invoke-static {p1}, LServices/CServices;->simulateKey(I)V

    return-void
.end method

.method private actLandscape(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1481
    :try_start_0
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    invoke-virtual {p1, v1, v0}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1486
    :catch_0
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LExtensions/CRunAndroidPlus$8;

    invoke-direct {v1, p0, v0}, LExtensions/CRunAndroidPlus$8;-><init>(LExtensions/CRunAndroidPlus;I)V

    invoke-virtual {p1, v1}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private actMenuTextColor(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1679
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v1, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, LActions/CActExtension;->getParamColour(LRunLoop/CRun;I)I

    move-result p1

    iput p1, v0, LRuntime/MMFRuntime;->colorMenuItem:I

    .line 1680
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v0, LExtensions/CRunAndroidPlus$18;

    invoke-direct {v0, p0}, LExtensions/CRunAndroidPlus$18;-><init>(LExtensions/CRunAndroidPlus;)V

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private actPortrait(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1457
    :try_start_0
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    invoke-virtual {p1, v1, v0}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1462
    :catch_0
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LExtensions/CRunAndroidPlus$7;

    invoke-direct {v1, p0, v0}, LExtensions/CRunAndroidPlus$7;-><init>(LExtensions/CRunAndroidPlus;I)V

    invoke-virtual {p1, v1}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private actReadLocale(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1220
    iget-object p1, p0, LExtensions/CRunAndroidPlus;->locs:[Ljava/util/Locale;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 1221
    iput-object p1, p0, LExtensions/CRunAndroidPlus;->locs:[Ljava/util/Locale;

    .line 1224
    :cond_0
    invoke-static {}, Ljava/util/Locale;->getAvailableLocales()[Ljava/util/Locale;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunAndroidPlus;->locs:[Ljava/util/Locale;

    if-eqz p1, :cond_1

    .line 1227
    iget-object p1, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getEventCount()I

    move-result p1

    iput p1, p0, LExtensions/CRunAndroidPlus;->localeEvent:I

    .line 1228
    iget-object p1, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    const/16 v0, 0xa

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->generateEvent(II)V

    :cond_1
    return-void
.end method

.method private actReadTimezone(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1267
    iget-object p1, p0, LExtensions/CRunAndroidPlus;->timezones:[Ljava/lang/String;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 1268
    iput-object p1, p0, LExtensions/CRunAndroidPlus;->timezones:[Ljava/lang/String;

    .line 1270
    :cond_0
    invoke-static {}, Ljava/util/TimeZone;->getAvailableIDs()[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunAndroidPlus;->timezones:[Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 1273
    iget-object p1, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getEventCount()I

    move-result p1

    iput p1, p0, LExtensions/CRunAndroidPlus;->timezoneEvent:I

    .line 1274
    iget-object p1, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    const/16 v0, 0xb

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->generateEvent(II)V

    :cond_1
    return-void
.end method

.method private actRefresh(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1013
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p1}, LRuntime/MMFRuntime;->updateViewport()V

    return-void
.end method

.method private actReleaseJoystick(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1069
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 1071
    sget-boolean v0, LRuntime/MMFRuntime;->joystickEmul:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    if-lt p1, v0, :cond_2

    const/4 v0, 0x4

    if-le p1, v0, :cond_1

    goto :goto_0

    :cond_1
    add-int/lit8 p1, p1, -0x1

    .line 1079
    sget-object v0, LApplication/CJoystickEmulated;->rhPlayer:[B

    .line 1080
    aget-byte v2, v0, p1

    and-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, v0, p1

    :cond_2
    :goto_0
    return-void
.end method

.method private actReqIgnoreBattOpt(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1858
    :try_start_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x17

    if-lt p1, v0, :cond_1

    .line 1859
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 1860
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 1861
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v2, "power"

    invoke-virtual {v1, v2}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    .line 1862
    invoke-virtual {v1, v0}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"

    .line 1863
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    :cond_0
    const-string v1, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    .line 1865
    invoke-virtual {p1, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1866
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 1868
    :goto_0
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->SuspendAutoEnd()V

    .line 1869
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0, p1}, LRuntime/MMFRuntime;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string p1, "Request failed ..."

    .line 1872
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_1
    :goto_1
    return-void
.end method

.method private actRestoreFlag(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1009
    iget p1, p0, LExtensions/CRunAndroidPlus;->SavedMode:I

    iput p1, p0, LExtensions/CRunAndroidPlus;->ActualMode:I

    return-void
.end method

.method private actSaveFlag(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 997
    iget p1, p0, LExtensions/CRunAndroidPlus;->ActualMode:I

    iput p1, p0, LExtensions/CRunAndroidPlus;->SavedMode:I

    return-void
.end method

.method private actSetFlag(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1001
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    const/4 v0, -0x1

    if-le p1, v0, :cond_0

    const/16 v0, 0x8

    if-ge p1, v0, :cond_0

    .line 1003
    iput p1, p0, LExtensions/CRunAndroidPlus;->ActualMode:I

    .line 1004
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->app:LApplication/CRunApp;

    int-to-short p1, p1

    iput-short p1, v0, LApplication/CRunApp;->viewMode:S

    :cond_0
    return-void
.end method

.method private actSetHomeIcon(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1750
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1751
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    .line 1752
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iput-object p1, v0, LRuntime/MMFRuntime;->HomeActionBar:Ljava/lang/String;

    goto :goto_0

    .line 1754
    :cond_0
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const/4 v0, 0x0

    iput-object v0, p1, LRuntime/MMFRuntime;->HomeActionBar:Ljava/lang/String;

    .line 1756
    :goto_0
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v0, LExtensions/CRunAndroidPlus$22;

    invoke-direct {v0, p0}, LExtensions/CRunAndroidPlus$22;-><init>(LExtensions/CRunAndroidPlus;)V

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private actSetIcon(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1712
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1713
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    .line 1714
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iput-object p1, v0, LRuntime/MMFRuntime;->IconActionBar:Ljava/lang/String;

    goto :goto_0

    .line 1716
    :cond_0
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const/4 v0, 0x0

    iput-object v0, p1, LRuntime/MMFRuntime;->IconActionBar:Ljava/lang/String;

    .line 1718
    :goto_0
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v0, LExtensions/CRunAndroidPlus$20;

    invoke-direct {v0, p0}, LExtensions/CRunAndroidPlus$20;-><init>(LExtensions/CRunAndroidPlus;)V

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private actSetImmersive(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1551
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 1552
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-lt v0, v1, :cond_0

    .line 1553
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LExtensions/CRunAndroidPlus$10;

    invoke-direct {v1, p0, p1}, LExtensions/CRunAndroidPlus$10;-><init>(LExtensions/CRunAndroidPlus;I)V

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private actSetLocalBright(LActions/CActExtension;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1192
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpDouble(LRunLoop/CRun;I)D

    move-result-wide v0

    double-to-float p1, v0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    float-to-double v0, p1

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpg-double v4, v0, v2

    if-gtz v4, :cond_0

    .line 1194
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LExtensions/CRunAndroidPlus$3;

    invoke-direct {v1, p0, p1}, LExtensions/CRunAndroidPlus$3;-><init>(LExtensions/CRunAndroidPlus;F)V

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private actSetLogo(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1731
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1732
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    .line 1733
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iput-object p1, v0, LRuntime/MMFRuntime;->LogoActionBar:Ljava/lang/String;

    goto :goto_0

    .line 1735
    :cond_0
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const/4 v0, 0x0

    iput-object v0, p1, LRuntime/MMFRuntime;->LogoActionBar:Ljava/lang/String;

    .line 1737
    :goto_0
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v0, LExtensions/CRunAndroidPlus$21;

    invoke-direct {v0, p0}, LExtensions/CRunAndroidPlus$21;-><init>(LExtensions/CRunAndroidPlus;)V

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private actSetMenuIcon(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1769
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1770
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    .line 1771
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iput-object p1, v0, LRuntime/MMFRuntime;->MenuActionBar:Ljava/lang/String;

    goto :goto_0

    .line 1773
    :cond_0
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const/4 v0, 0x0

    iput-object v0, p1, LRuntime/MMFRuntime;->MenuActionBar:Ljava/lang/String;

    .line 1775
    :goto_0
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v0, LExtensions/CRunAndroidPlus$23;

    invoke-direct {v0, p0}, LExtensions/CRunAndroidPlus$23;-><init>(LExtensions/CRunAndroidPlus;)V

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private actSetPrefBool(LActions/CActExtension;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1123
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    .line 1124
    iget-object v2, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v3}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 1125
    iget-object v2, p0, LExtensions/CRunAndroidPlus;->prefsPrivate:Landroid/content/SharedPreferences;

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    .line 1126
    iget-object v2, p0, LExtensions/CRunAndroidPlus;->prefsPrivate:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    if-eqz p1, :cond_0

    .line 1128
    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 1130
    :cond_0
    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    :cond_1
    :goto_0
    return-void
.end method

.method private actSetPrefFloat(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1113
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    .line 1114
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, LActions/CActExtension;->getParamExpFloat(LRunLoop/CRun;I)F

    move-result p1

    .line 1115
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->prefsPrivate:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 1116
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->prefsPrivate:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 1117
    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 1118
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_0
    return-void
.end method

.method private actSetPrefInteger(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1103
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    .line 1104
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 1105
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->prefsPrivate:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 1106
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->prefsPrivate:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 1107
    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1108
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_0
    return-void
.end method

.method private actSetPrefName(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1084
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 1085
    iput-object v0, p0, LExtensions/CRunAndroidPlus;->PreferenceName:Ljava/lang/String;

    .line 1086
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 1087
    iput-object p1, p0, LExtensions/CRunAndroidPlus;->PreferenceName:Ljava/lang/String;

    .line 1088
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, p0, LExtensions/CRunAndroidPlus;->PreferenceName:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, LRuntime/MMFRuntime;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunAndroidPlus;->prefsPrivate:Landroid/content/SharedPreferences;

    :cond_0
    return-void
.end method

.method private actSetPrefString(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1093
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    .line 1094
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 1095
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->prefsPrivate:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 1096
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->prefsPrivate:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 1097
    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1098
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_0
    return-void
.end method

.method private actSetShortcutInstall(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1315
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 1316
    new-instance v0, Landroid/content/Intent;

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10000000

    .line 1317
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 v1, 0x4000000

    .line 1318
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1320
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "android.intent.extra.shortcut.INTENT"

    .line 1321
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v0, "android.intent.extra.shortcut.NAME"

    .line 1322
    invoke-virtual {v1, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1323
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    .line 1324
    invoke-virtual {p1}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v2, "mipmap/ic_launcher"

    .line 1325
    invoke-virtual {v0, v2}, LRuntime/MMFRuntime;->getResourceID(Ljava/lang/String;)I

    move-result v0

    .line 1324
    invoke-static {p1, v0}, Landroid/content/Intent$ShortcutIconResource;->fromContext(Landroid/content/Context;I)Landroid/content/Intent$ShortcutIconResource;

    move-result-object p1

    const-string v0, "android.intent.extra.shortcut.ICON_RESOURCE"

    .line 1323
    invoke-virtual {v1, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string p1, "com.android.launcher.action.INSTALL_SHORTCUT"

    .line 1326
    invoke-virtual {v1, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1327
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p1}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private actSetSystemBright(LActions/CActExtension;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    const-string v0, "screen_brightness"

    .line 1207
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    int-to-double v1, p1

    const-wide v3, 0x4004666666666666L    # 2.55

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v1, v1, v3

    double-to-int p1, v1

    if-ltz p1, :cond_0

    const/16 v1, 0xff

    if-gt p1, v1, :cond_0

    .line 1210
    :try_start_0
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 1211
    invoke-static {v1, v0, p1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 1212
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p1}, LRuntime/MMFRuntime;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p1, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, LExtensions/CRunAndroidPlus;->systembright:I
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private actSetlanguage(LActions/CActExtension;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1233
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 1234
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x2

    if-lt v0, v2, :cond_5

    const-string v0, "_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_2

    .line 1237
    :cond_0
    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v3}, LRuntime/MMFRuntime;->getBaseContext()Landroid/content/Context;

    move-result-object v3

    .line 1242
    :try_start_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1244
    aget-object v0, p1, v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, ""

    if-lez v0, :cond_1

    .line 1245
    :try_start_1
    aget-object v0, p1, v1

    goto :goto_0

    :cond_1
    move-object v0, v4

    :goto_0
    const/4 v1, 0x1

    .line 1246
    aget-object v5, p1, v1

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_2

    .line 1247
    aget-object v4, p1, v1

    .line 1249
    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    if-gt p1, v2, :cond_4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result p1

    if-le p1, v2, :cond_3

    goto :goto_1

    .line 1252
    :cond_3
    new-instance p1, Ljava/util/Locale;

    invoke-direct {p1, v0, v4}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1254
    invoke-static {p1}, Ljava/util/Locale;->setDefault(Ljava/util/Locale;)V

    .line 1256
    new-instance v0, Landroid/content/res/Configuration;

    invoke-direct {v0}, Landroid/content/res/Configuration;-><init>()V

    .line 1257
    iput-object p1, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 1258
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 1259
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 1258
    invoke-virtual {p1, v0, v1}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V
    :try_end_1
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :cond_4
    :goto_1
    return-void

    :catch_0
    const-string p1, "Malformed Language string ..."

    .line 1261
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_5
    :goto_2
    return-void
.end method

.method private actShareImage(LActions/CActExtension;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1135
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    .line 1136
    iget-object v2, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v3}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 1138
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1140
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_3

    const-string v3, "http"

    .line 1142
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v4, "android.intent.extra.STREAM"

    if-eqz v3, :cond_0

    const-string v3, "image/jpeg"

    .line 1143
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1145
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 1144
    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    goto :goto_1

    .line 1149
    :cond_0
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1152
    sget-object v5, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v5}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    .line 1154
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x18

    if-ge v6, v7, :cond_1

    .line 1155
    invoke-static {v3}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v3

    goto :goto_0

    .line 1158
    :cond_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 1159
    invoke-virtual {v5}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ".provider"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1158
    invoke-static {v5, v6, v3}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v3

    .line 1162
    :goto_0
    invoke-direct {p0, v5, v3}, LExtensions/CRunAndroidPlus;->getMimeType(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 1164
    invoke-virtual {v2, v5}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1166
    :cond_2
    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1170
    :cond_3
    :goto_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4

    const-string v0, "text/plain"

    .line 1171
    invoke-virtual {v2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1173
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_5

    const-string v0, "android.intent.extra.TEXT"

    .line 1174
    invoke-virtual {v2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1176
    :cond_5
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->SuspendAutoEnd()V

    .line 1177
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunAndroidPlus;->shareRet:Ljava/lang/Boolean;

    .line 1178
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v0, "Share Image and Text"

    invoke-static {v2, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    const v1, 0x98c6b9

    invoke-virtual {p1, v0, v1}, LRuntime/MMFRuntime;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private actShareText(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1182
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 1183
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.SEND"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "text/plain"

    .line 1184
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "android.intent.extra.TEXT"

    .line 1185
    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1186
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->SuspendAutoEnd()V

    .line 1187
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunAndroidPlus;->shareRet:Ljava/lang/Boolean;

    .line 1188
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "Share Text"

    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    const v1, 0x98c6b9

    invoke-virtual {p1, v0, v1}, LRuntime/MMFRuntime;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private actStartApk(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1296
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 1299
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 1301
    :try_start_0
    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string v0, "android.intent.category.LAUNCHER"

    .line 1304
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1306
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0, p1}, LRuntime/MMFRuntime;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 1303
    :cond_0
    new-instance p1, Landroid/content/pm/PackageManager$NameNotFoundException;

    invoke-direct {p1}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>()V

    throw p1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const-string p1, "Package Not Found ..."

    .line 1308
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private actStartEmulJoystick(LActions/CActExtension;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1033
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v0

    .line 1034
    iget-object v2, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v3}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    iput p1, p0, LExtensions/CRunAndroidPlus;->autorelease:I

    if-eqz v0, :cond_0

    .line 1036
    sput-boolean v3, LRuntime/MMFRuntime;->joystickEmul:Z

    goto :goto_0

    .line 1038
    :cond_0
    sput-boolean v1, LRuntime/MMFRuntime;->joystickEmul:Z

    .line 1040
    :goto_0
    iget p1, p0, LExtensions/CRunAndroidPlus;->autorelease:I

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    sput-boolean v1, LApplication/CJoystickEmulated;->autorelease:Z

    return-void
.end method

.method private actStartMemoryRead(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1891
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    iput p1, p0, LExtensions/CRunAndroidPlus;->ReadMemoryDelay:I

    .line 1892
    iget-object p1, p0, LExtensions/CRunAndroidPlus;->handlerMem:Landroid/os/Handler;

    iget-object v0, p0, LExtensions/CRunAndroidPlus;->runMem:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1893
    iget-object p1, p0, LExtensions/CRunAndroidPlus;->handlerMem:Landroid/os/Handler;

    iget-object v0, p0, LExtensions/CRunAndroidPlus;->runMem:Ljava/lang/Runnable;

    iget v1, p0, LExtensions/CRunAndroidPlus;->ReadMemoryDelay:I

    int-to-long v1, v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private actStartToSleep(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1286
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    mul-int/lit16 p1, p1, 0x3e8

    .line 1287
    invoke-virtual {p0, p1}, LExtensions/CRunAndroidPlus;->turnScreenOff(I)V

    return-void
.end method

.method private actStatusColor(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1604
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamColour(LRunLoop/CRun;I)I

    move-result p1

    .line 1605
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LExtensions/CRunAndroidPlus$13;

    invoke-direct {v1, p0, p1}, LExtensions/CRunAndroidPlus$13;-><init>(LExtensions/CRunAndroidPlus;I)V

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private actStatusColorAlpha(LActions/CActExtension;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1903
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamColour(LRunLoop/CRun;I)I

    move-result v0

    .line 1904
    iget-object v2, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v3}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/16 v1, 0xff

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 1905
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v2, LExtensions/CRunAndroidPlus$24;

    invoke-direct {v2, p0, v0, p1}, LExtensions/CRunAndroidPlus$24;-><init>(LExtensions/CRunAndroidPlus;II)V

    invoke-virtual {v1, v2}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private actStopMemoryRead(LActions/CActExtension;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    const p1, 0x7fffffff

    .line 1897
    iput p1, p0, LExtensions/CRunAndroidPlus;->ReadMemoryDelay:I

    .line 1898
    iget-object p1, p0, LExtensions/CRunAndroidPlus;->handlerMem:Landroid/os/Handler;

    iget-object v0, p0, LExtensions/CRunAndroidPlus;->runMem:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private actToAny(LActions/CActExtension;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1504
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v0, LExtensions/CRunAndroidPlus$9;

    invoke-direct {v0, p0}, LExtensions/CRunAndroidPlus$9;-><init>(LExtensions/CRunAndroidPlus;)V

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private actToastAlign(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1789
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 1791
    iput v1, p0, LExtensions/CRunAndroidPlus;->toastGravity:I

    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_0

    or-int/lit8 v0, v1, 0x1

    .line 1794
    iput v0, p0, LExtensions/CRunAndroidPlus;->toastGravity:I

    :cond_0
    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_1

    .line 1797
    iget v0, p0, LExtensions/CRunAndroidPlus;->toastGravity:I

    or-int/lit8 v0, v0, 0x10

    iput v0, p0, LExtensions/CRunAndroidPlus;->toastGravity:I

    :cond_1
    and-int/lit8 v0, p1, 0x4

    if-eqz v0, :cond_2

    .line 1800
    iget v0, p0, LExtensions/CRunAndroidPlus;->toastGravity:I

    or-int/lit8 v0, v0, 0x3

    iput v0, p0, LExtensions/CRunAndroidPlus;->toastGravity:I

    :cond_2
    and-int/lit8 v0, p1, 0x8

    if-eqz v0, :cond_3

    .line 1803
    iget v0, p0, LExtensions/CRunAndroidPlus;->toastGravity:I

    or-int/lit8 v0, v0, 0x30

    iput v0, p0, LExtensions/CRunAndroidPlus;->toastGravity:I

    :cond_3
    and-int/lit8 v0, p1, 0x10

    if-eqz v0, :cond_4

    .line 1806
    iget v0, p0, LExtensions/CRunAndroidPlus;->toastGravity:I

    or-int/lit8 v0, v0, 0x5

    iput v0, p0, LExtensions/CRunAndroidPlus;->toastGravity:I

    :cond_4
    and-int/lit8 p1, p1, 0x20

    if-eqz p1, :cond_5

    .line 1809
    iget p1, p0, LExtensions/CRunAndroidPlus;->toastGravity:I

    or-int/lit8 p1, p1, 0x50

    iput p1, p0, LExtensions/CRunAndroidPlus;->toastGravity:I

    :cond_5
    return-void
.end method

.method private actToastDuration(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1814
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 1816
    iput v0, p0, LExtensions/CRunAndroidPlus;->toastDuration:I

    goto :goto_0

    .line 1818
    :cond_0
    iput v1, p0, LExtensions/CRunAndroidPlus;->toastDuration:I

    :goto_0
    return-void
.end method

.method private actToastHorzOffset(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1822
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    iput p1, p0, LExtensions/CRunAndroidPlus;->horizontalOffset:I

    return-void
.end method

.method private actToastShow(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1831
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 1834
    :try_start_0
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, p0, LExtensions/CRunAndroidPlus;->toastDuration:I

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1838
    iget v0, p0, LExtensions/CRunAndroidPlus;->toastGravity:I

    iget v1, p0, LExtensions/CRunAndroidPlus;->horizontalOffset:I

    iget v2, p0, LExtensions/CRunAndroidPlus;->verticalOffset:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/widget/Toast;->setGravity(III)V

    .line 1839
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 1836
    :cond_0
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "failed"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const-string p1, "Toast failed ..."

    .line 1841
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private actToastVertOffset(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1826
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    iput p1, p0, LExtensions/CRunAndroidPlus;->verticalOffset:I

    return-void
.end method

.method private actWakeUp(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1443
    :try_start_0
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v0, "power"

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    const/4 v0, 0x1

    const-string v1, "app:ALARM_FUSION"

    .line 1444
    invoke-virtual {p1, v0, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunAndroidPlus;->wl:Landroid/os/PowerManager$WakeLock;

    .line 1446
    invoke-virtual {p1}, Landroid/os/PowerManager$WakeLock;->acquire()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1448
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1449
    iget-object p1, p0, LExtensions/CRunAndroidPlus;->wl:Landroid/os/PowerManager$WakeLock;

    if-eqz p1, :cond_0

    .line 1450
    invoke-virtual {p1}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_0
    :goto_0
    return-void
.end method

.method private cndDisplayAdjust(LConditions/CCndExtension;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 915
    iget p1, p0, LExtensions/CRunAndroidPlus;->ActualMode:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    return v0

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private cndDisplayFitI(LConditions/CCndExtension;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 921
    iget p1, p0, LExtensions/CRunAndroidPlus;->ActualMode:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private cndDisplayFitIA(LConditions/CCndExtension;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 927
    iget p1, p0, LExtensions/CRunAndroidPlus;->ActualMode:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private cndDisplayFitO(LConditions/CCndExtension;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 933
    iget p1, p0, LExtensions/CRunAndroidPlus;->ActualMode:I

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private cndDisplayStretch(LConditions/CCndExtension;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 939
    iget p1, p0, LExtensions/CRunAndroidPlus;->ActualMode:I

    const/4 v0, 0x5

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private cndDisplaycenter(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 909
    iget p1, p0, LExtensions/CRunAndroidPlus;->ActualMode:I

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private cndIsLandscape(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 957
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->mainView:LRuntime/MainView;

    if-eqz p1, :cond_0

    iget-boolean p1, p0, LExtensions/CRunAndroidPlus;->islandscape:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private cndIsTablet(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 951
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->mainView:LRuntime/MainView;

    if-eqz p1, :cond_0

    iget-boolean p1, p0, LExtensions/CRunAndroidPlus;->istablet:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private cndSharewithResult(LConditions/CCndExtension;)Z
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 963
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    if-nez p1, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    const/4 v0, -0x2

    :goto_0
    const/4 v2, 0x1

    if-ne p1, v2, :cond_1

    const/4 v0, 0x0

    :cond_1
    const/4 v3, 0x2

    if-ne p1, v3, :cond_2

    const/4 v0, 0x1

    .line 971
    :cond_2
    iget p1, p0, LExtensions/CRunAndroidPlus;->shareRes:I

    if-ne v0, p1, :cond_3

    return v2

    :cond_3
    return v1
.end method

.method private cndTouchEnable(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 945
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->mainView:LRuntime/MainView;

    if-eqz p1, :cond_0

    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->mainView:LRuntime/MainView;

    invoke-virtual {p1}, LRuntime/MainView;->isFocusableInTouchMode()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public static deviceInch(Landroid/app/Activity;)D
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "activity"
        }
    .end annotation

    .line 320
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    .line 321
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 326
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xe

    if-le v1, v2, :cond_0

    .line 327
    invoke-virtual {p0, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 329
    :try_start_0
    const-class v1, Landroid/view/Display;

    const-string v2, "getRawHeight"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 330
    const-class v2, Landroid/view/Display;

    const-string v4, "getRawWidth"

    new-array v5, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Object;

    .line 331
    invoke-virtual {v2, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    new-array v2, v3, [Ljava/lang/Object;

    .line 332
    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 334
    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    .line 347
    :cond_0
    :goto_0
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 348
    invoke-virtual {p0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 349
    iget p0, v1, Landroid/graphics/Point;->x:I

    .line 350
    iget v1, v1, Landroid/graphics/Point;->y:I

    .line 352
    iget v2, v0, Landroid/util/DisplayMetrics;->xdpi:F

    .line 353
    iget v3, v0, Landroid/util/DisplayMetrics;->ydpi:F

    int-to-float p0, p0

    div-float/2addr p0, v2

    float-to-double v4, p0

    .line 355
    sput-wide v4, LExtensions/CRunAndroidPlus;->screenSizeWidth:D

    int-to-float p0, v1

    div-float/2addr p0, v3

    float-to-double v4, p0

    .line 356
    sput-wide v4, LExtensions/CRunAndroidPlus;->screenSizeHeight:D

    float-to-double v1, v2

    .line 357
    sput-wide v1, LExtensions/CRunAndroidPlus;->screenSizeDpiHorz:D

    float-to-double v1, v3

    .line 358
    sput-wide v1, LExtensions/CRunAndroidPlus;->screenSizeDpiVert:D

    .line 359
    iget p0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    sput p0, LExtensions/CRunAndroidPlus;->screenSizeDensDPI:I

    .line 360
    iget p0, v0, Landroid/util/DisplayMetrics;->density:F

    sput p0, LExtensions/CRunAndroidPlus;->screenSizeDensRatio:F

    .line 362
    sget-wide v0, LExtensions/CRunAndroidPlus;->screenSizeWidth:D

    mul-double v0, v0, v0

    sget-wide v2, LExtensions/CRunAndroidPlus;->screenSizeHeight:D

    mul-double v2, v2, v2

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    return-wide v0
.end method

.method public static enableDisableViewGroup(Landroid/view/ViewGroup;Z)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "viewGroup",
            "enabled"
        }
    .end annotation

    .line 548
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 550
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 551
    invoke-virtual {v2, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 552
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_0

    .line 553
    check-cast v2, Landroid/view/ViewGroup;

    invoke-static {v2, p1}, LExtensions/CRunAndroidPlus;->enableDisableViewGroup(Landroid/view/ViewGroup;Z)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private expGetActionBarColor()LExpressions/CValue;
    .locals 4

    .line 2128
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 2130
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xb

    if-lt v1, v2, :cond_0

    .line 2131
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x10102db

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2132
    iget v0, v0, Landroid/util/TypedValue;->data:I

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/TypedValue;->complexToDimensionPixelSize(ILandroid/util/DisplayMetrics;)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 2134
    :goto_0
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    const v2, 0xffffff

    and-int/2addr v0, v2

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 2135
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetActionBarHeight()LExpressions/CValue;
    .locals 5

    .line 2111
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 2113
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v2, 0x0

    const/16 v3, 0xb

    if-lt v1, v3, :cond_1

    .line 2114
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v3, 0x10102eb

    const/4 v4, 0x1

    invoke-virtual {v1, v3, v0, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2115
    iget v0, v0, Landroid/util/TypedValue;->data:I

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/TypedValue;->complexToDimensionPixelSize(ILandroid/util/DisplayMetrics;)I

    move-result v2

    :cond_0
    if-nez v2, :cond_1

    .line 2118
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 2119
    invoke-virtual {v0}, Landroid/app/ActionBar;->getHeight()I

    move-result v2

    .line 2122
    :cond_1
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    invoke-virtual {v0, v2}, LExpressions/CValue;->forceInt(I)V

    .line 2123
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetDMode()LExpressions/CValue;
    .locals 2

    .line 1924
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunAndroidPlus;->ActualMode:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1925
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetDarkerColor()LExpressions/CValue;
    .locals 3

    .line 2098
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 2099
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    const v2, 0xfefefe

    and-int/2addr v0, v2

    shr-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 2100
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetDefaultLocale()LExpressions/CValue;
    .locals 2

    .line 2044
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 2045
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetDefaultTimeZoneGMT()LExpressions/CValue;
    .locals 3

    .line 2080
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2}, Ljava/util/TimeZone;->getDisplayName(ZI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 2081
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetDefaultTimeZoneID()LExpressions/CValue;
    .locals 2

    .line 2075
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 2076
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetDeviceVolume()LExpressions/CValue;
    .locals 3

    .line 2092
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    invoke-virtual {p0}, LExtensions/CRunAndroidPlus;->getDeviceVolume()F

    move-result v1

    float-to-double v1, v1

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    .line 2093
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetFreeMemoryMB()LExpressions/CValue;
    .locals 3

    .line 2154
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    iget-wide v1, p0, LExtensions/CRunAndroidPlus;->freeSize:D

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    .line 2155
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetGoogleAccount()LExpressions/CValue;
    .locals 2

    .line 2139
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 2140
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->googleAccount:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 2141
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 2143
    :cond_0
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetKeyboardHeight()LExpressions/CValue;
    .locals 2

    .line 2189
    iget v0, p0, LExtensions/CRunAndroidPlus;->keyboardHeight:I

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    .line 2190
    :goto_0
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 2191
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLighterColor()LExpressions/CValue;
    .locals 3

    .line 2104
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 2105
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    const v2, 0x7f7f7f

    and-int/2addr v0, v2

    shl-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 2106
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLocalBright()LExpressions/CValue;
    .locals 3

    .line 2011
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunAndroidPlus;->screenbright:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float v1, v1, v2

    float-to-double v1, v1

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    .line 2012
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLocale()LExpressions/CValue;
    .locals 3

    .line 2028
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 2029
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 2030
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->locs:[Ljava/util/Locale;

    if-eqz v1, :cond_0

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 2031
    iget-object v2, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    aget-object v0, v1, v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 2032
    :cond_0
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLocaleCountry()LExpressions/CValue;
    .locals 3

    .line 2036
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 2037
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 2038
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->locs:[Ljava/util/Locale;

    if-eqz v1, :cond_0

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 2039
    iget-object v2, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    aget-object v0, v1, v0

    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 2040
    :cond_0
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetLocaleQty()LExpressions/CValue;
    .locals 2

    .line 2021
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 2022
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->locs:[Ljava/util/Locale;

    if-eqz v0, :cond_0

    array-length v1, v0

    if-lez v1, :cond_0

    .line 2023
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    array-length v0, v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 2024
    :cond_0
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetMaxMemoryMB()LExpressions/CValue;
    .locals 3

    .line 2166
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    iget-wide v1, p0, LExtensions/CRunAndroidPlus;->maxSize:D

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    .line 2167
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetNativeMemoryMB()LExpressions/CValue;
    .locals 3

    .line 2172
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    iget-wide v1, p0, LExtensions/CRunAndroidPlus;->nativeSize:D

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    .line 2173
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetOrigDMode()LExpressions/CValue;
    .locals 2

    .line 1934
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunAndroidPlus;->ActualMode:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1935
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetPrefBool()LExpressions/CValue;
    .locals 3

    .line 2002
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 2003
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->prefsPrivate:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 2004
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->prefsPrivate:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 2005
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 2007
    :cond_0
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetPrefFloat()LExpressions/CValue;
    .locals 4

    .line 1993
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 1994
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->prefsPrivate:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 1995
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->prefsPrivate:Landroid/content/SharedPreferences;

    const/high16 v2, -0x40800000    # -1.0f

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    .line 1996
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    float-to-double v2, v0

    invoke-virtual {v1, v2, v3}, LExpressions/CValue;->forceDouble(D)V

    .line 1998
    :cond_0
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetPrefInteger()LExpressions/CValue;
    .locals 4

    .line 1984
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 1985
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceInt(I)V

    .line 1986
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->prefsPrivate:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 1987
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    iget-object v3, p0, LExtensions/CRunAndroidPlus;->prefsPrivate:Landroid/content/SharedPreferences;

    invoke-interface {v3, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1989
    :cond_0
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetPrefString()LExpressions/CValue;
    .locals 3

    .line 1974
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 1975
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    const-string v2, "<noprefs>"

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1976
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->prefsPrivate:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 1977
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->prefsPrivate:Landroid/content/SharedPreferences;

    const-string v2, "<empty>"

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1978
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1980
    :cond_0
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetSaveDMode()LExpressions/CValue;
    .locals 2

    .line 1929
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunAndroidPlus;->SavedMode:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1930
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetScreenDPIHorizontal()LExpressions/CValue;
    .locals 3

    .line 1954
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    sget-wide v1, LExtensions/CRunAndroidPlus;->screenSizeDpiHorz:D

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    .line 1955
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetScreenDPIVertical()LExpressions/CValue;
    .locals 3

    .line 1959
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    sget-wide v1, LExtensions/CRunAndroidPlus;->screenSizeDpiVert:D

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    .line 1960
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetScreenDensityDPI()LExpressions/CValue;
    .locals 2

    .line 1964
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    sget v1, LExtensions/CRunAndroidPlus;->screenSizeDensDPI:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1965
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetScreenDensityRatio()LExpressions/CValue;
    .locals 3

    .line 1969
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    sget v1, LExtensions/CRunAndroidPlus;->screenSizeDensRatio:F

    float-to-double v1, v1

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    .line 1970
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetScreenHeight()LExpressions/CValue;
    .locals 3

    .line 1949
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    sget-wide v1, LExtensions/CRunAndroidPlus;->screenSizeHeight:D

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    .line 1950
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetScreenSize()LExpressions/CValue;
    .locals 3

    .line 1939
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    iget-wide v1, p0, LExtensions/CRunAndroidPlus;->screenSizeInches:D

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    .line 1940
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetScreenWidth()LExpressions/CValue;
    .locals 3

    .line 1944
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    sget-wide v1, LExtensions/CRunAndroidPlus;->screenSizeWidth:D

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    .line 1945
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetSystemBright()LExpressions/CValue;
    .locals 3

    .line 2016
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunAndroidPlus;->systembright:I

    int-to-float v1, v1

    const v2, 0x40233333    # 2.55f

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-double v1, v1

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    .line 2017
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetTimeZoneGMT()LExpressions/CValue;
    .locals 3

    .line 2065
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 2066
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 2067
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->timezones:[Ljava/lang/String;

    if-eqz v1, :cond_0

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 2068
    aget-object v0, v1, v0

    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    .line 2069
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2}, Ljava/util/TimeZone;->getDisplayName(ZI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 2071
    :cond_0
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetTimeZoneID()LExpressions/CValue;
    .locals 3

    .line 2056
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 2057
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 2058
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->timezones:[Ljava/lang/String;

    if-eqz v1, :cond_0

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 2059
    iget-object v2, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 2061
    :cond_0
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetTimeZoneQty()LExpressions/CValue;
    .locals 2

    .line 2049
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 2050
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->timezones:[Ljava/lang/String;

    if-eqz v0, :cond_0

    array-length v1, v0

    if-lez v1, :cond_0

    .line 2051
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    array-length v0, v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 2052
    :cond_0
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetTopViewHeight()LExpressions/CValue;
    .locals 2

    .line 2184
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v1, v1, LRuntime/MMFRuntime;->container:Landroid/widget/RelativeLayout;

    if-nez v1, :cond_0

    const/4 v1, -0x1

    goto :goto_0

    :cond_0
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v1, v1, LRuntime/MMFRuntime;->container:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result v1

    :goto_0
    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 2185
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetTopViewWidth()LExpressions/CValue;
    .locals 2

    .line 2178
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v1, v1, LRuntime/MMFRuntime;->container:Landroid/widget/RelativeLayout;

    if-nez v1, :cond_0

    const/4 v1, -0x1

    goto :goto_0

    :cond_0
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v1, v1, LRuntime/MMFRuntime;->container:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v1

    :goto_0
    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 2179
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetTotalMemoryMB()LExpressions/CValue;
    .locals 3

    .line 2148
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    iget-wide v1, p0, LExtensions/CRunAndroidPlus;->totalSize:D

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    .line 2149
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetUniqueHardwareID()LExpressions/CValue;
    .locals 2

    .line 2086
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    invoke-static {}, LExtensions/CRunAndroidPlus;->getUniqueBuildID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 2087
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetUsedMemoryMB()LExpressions/CValue;
    .locals 3

    .line 2160
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    iget-wide v1, p0, LExtensions/CRunAndroidPlus;->usedSize:D

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    .line 2161
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->dRet:LExpressions/CValue;

    return-object v0
.end method

.method private static getIMEI(Landroid/app/Activity;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "activity"
        }
    .end annotation

    const-string v0, "phone"

    .line 2326
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    .line 2327
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getMACAddress(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "interfaceName"
        }
    .end annotation

    const-string v0, ""

    .line 2282
    :try_start_0
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    move-result-object v1

    .line 2283
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/NetworkInterface;

    if-eqz p0, :cond_0

    .line 2285
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 2287
    :cond_0
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->getHardwareAddress()[B

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    .line 2289
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 2290
    :goto_1
    array-length v4, p0

    const/4 v5, 0x1

    if-ge v3, v4, :cond_2

    const-string v4, "%02Xy"

    new-array v5, v5, [Ljava/lang/Object;

    .line 2291
    aget-byte v6, p0, v3

    invoke-static {v6}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v6

    aput-object v6, v5, v2

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 2292
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_3

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    sub-int/2addr p0, v5

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 2293
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_4
    return-object v0
.end method

.method private getMimeType(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "uri"
        }
    .end annotation

    .line 984
    invoke-virtual {p2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "content"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 985
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    .line 986
    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 989
    :cond_0
    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    .line 988
    invoke-static {p1}, Landroid/webkit/MimeTypeMap;->getFileExtensionFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 990
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object p2

    .line 991
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 990
    invoke-virtual {p2, p1}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private static getUniqueBuildID()Ljava/lang/String;
    .locals 5

    .line 2347
    invoke-static {}, LExtensions/CRunAndroidPlus;->ReadCPUinfo()Ljava/lang/String;

    move-result-object v0

    const-string v1, ": "

    .line 2350
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_0

    const/4 v1, 0x1

    const-string v2, ":"

    .line 2353
    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    move v1, v2

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    if-ltz v1, :cond_2

    const-string v3, "\n"

    .line 2356
    invoke-virtual {v0, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    add-int/2addr v1, v2

    if-ge v3, v1, :cond_1

    .line 2358
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 2360
    :cond_1
    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    const-string v0, ""

    .line 2364
    :goto_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-ge v1, v2, :cond_3

    .line 2365
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Landroid/os/Build;->BOARD:Ljava/lang/String;

    .line 2366
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    rem-int/lit8 v2, v2, 0xa

    sget-object v3, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 2367
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    rem-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    sget-object v3, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    .line 2368
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    rem-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    sget-object v3, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    .line 2369
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    rem-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    sget-object v3, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 2370
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    rem-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 2371
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    rem-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    sget-object v3, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    .line 2372
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    rem-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 2374
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Landroid/os/Build;->BOARD:Ljava/lang/String;

    .line 2375
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    rem-int/lit8 v2, v2, 0xa

    sget-object v3, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 2376
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    rem-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    sget-object v3, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    .line 2377
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    rem-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    sget-object v3, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 2378
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    rem-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 2379
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    rem-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    sget-object v3, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    .line 2380
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    rem-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_2
    const/4 v2, 0x0

    .line 2383
    invoke-static {v0}, LExtensions/CRunAndroidPlus;->CheckCPU(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_3

    :cond_4
    move-object v0, v2

    :goto_3
    if-nez v0, :cond_5

    .line 2385
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v3, "android.permission.READ_PHONE_STATE"

    invoke-virtual {v2, v3}, LRuntime/MMFRuntime;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_5

    .line 2386
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {v0}, LExtensions/CRunAndroidPlus;->getIMEI(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    :cond_5
    if-nez v0, :cond_6

    .line 2388
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "android_id"

    invoke-static {v0, v2}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_6
    if-eqz v0, :cond_7

    .line 2389
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_8

    :cond_7
    const-string v0, "wlan0"

    .line 2390
    invoke-static {v0}, LExtensions/CRunAndroidPlus;->getMACAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2392
    :cond_8
    new-instance v2, Ljava/util/UUID;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    int-to-long v3, v1

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    int-to-long v0, v0

    invoke-direct {v2, v3, v4, v0, v1}, Ljava/util/UUID;-><init>(JJ)V

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static isExternalStorageAvailable()Z
    .locals 2

    .line 2404
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mounted"

    .line 2405
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static isExternalStorageReadOnly()Z
    .locals 2

    .line 2396
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mounted_ro"

    .line 2397
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static isLandscape()Z
    .locals 2

    .line 304
    invoke-static {}, LExtensions/CRunAndroidPlus;->screenSize()Landroid/graphics/Point;

    move-result-object v0

    .line 305
    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    if-le v1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isLocale()Z
    .locals 4

    .line 604
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    iget-object v0, v0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    .line 605
    iget v1, p0, LExtensions/CRunAndroidPlus;->localeEvent:I

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-ne v1, v3, :cond_0

    return v2

    .line 608
    :cond_0
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    iget-short v1, v1, LObjects/CExtension;->hoFlags:S

    sget-short v3, LExtensions/CRunAndroidPlus;->HOF_TRUEEVENT:S

    and-int/2addr v1, v3

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    return v3

    .line 611
    :cond_1
    iget v0, v0, LRunLoop/CRun;->rh4EventCount:I

    iget v1, p0, LExtensions/CRunAndroidPlus;->localeEvent:I

    if-ne v0, v1, :cond_2

    return v3

    :cond_2
    return v2
.end method

.method public static isScreenOn()Z
    .locals 1

    .line 315
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->isScreenXOn()Z

    move-result v0

    return v0
.end method

.method public static isTablet(Landroid/content/Context;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 373
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 p0, p0, 0xf

    const/4 v0, 0x3

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isTenInch(Landroid/content/Context;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 368
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 p0, p0, 0xf

    const/4 v0, 0x4

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isTimeZone()Z
    .locals 4

    .line 618
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    iget-object v0, v0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    .line 619
    iget v1, p0, LExtensions/CRunAndroidPlus;->timezoneEvent:I

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-ne v1, v3, :cond_0

    return v2

    .line 622
    :cond_0
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    iget-short v1, v1, LObjects/CExtension;->hoFlags:S

    sget-short v3, LExtensions/CRunAndroidPlus;->HOF_TRUEEVENT:S

    and-int/2addr v1, v3

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    return v3

    .line 625
    :cond_1
    iget v0, v0, LRunLoop/CRun;->rh4EventCount:I

    iget v1, p0, LExtensions/CRunAndroidPlus;->timezoneEvent:I

    if-ne v0, v1, :cond_2

    return v3

    :cond_2
    return v2
.end method

.method public static screenOffDuration()I
    .locals 3

    .line 310
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "screen_off_timeout"

    const/16 v2, 0x3a98

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static screenSize()Landroid/graphics/Point;
    .locals 4

    .line 288
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 289
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 291
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0xd

    if-le v2, v3, :cond_0

    .line 292
    invoke-virtual {v0, v1}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    goto :goto_0

    .line 295
    :cond_0
    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v2

    iput v2, v1, Landroid/graphics/Point;->x:I

    .line 296
    invoke-virtual {v0}, Landroid/view/Display;->getHeight()I

    move-result v0

    iput v0, v1, Landroid/graphics/Point;->y:I

    :goto_0
    return-object v1
.end method


# virtual methods
.method LedOFF()V
    .locals 3

    .line 1374
    iget-boolean v0, p0, LExtensions/CRunAndroidPlus;->enabled_perms_cam:Z

    if-nez v0, :cond_0

    return-void

    .line 1376
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1

    .line 1377
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->camManager:Landroid/hardware/camera2/CameraManager;

    if-eqz v0, :cond_2

    .line 1379
    :try_start_0
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->cameraId:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "flash OFF method error in device ..."

    .line 1381
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    goto :goto_0

    .line 1387
    :cond_1
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->camera:Landroid/hardware/Camera;

    if-eqz v0, :cond_2

    .line 1388
    new-instance v0, LExtensions/CRunAndroidPlus$5;

    invoke-direct {v0, p0}, LExtensions/CRunAndroidPlus$5;-><init>(LExtensions/CRunAndroidPlus;)V

    .line 1405
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_2
    :goto_0
    return-void
.end method

.method LedON()V
    .locals 4

    .line 1336
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_0

    .line 1337
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "camera"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    iput-object v0, p0, LExtensions/CRunAndroidPlus;->camManager:Landroid/hardware/camera2/CameraManager;

    const/4 v0, 0x0

    .line 1338
    iput-object v0, p0, LExtensions/CRunAndroidPlus;->cameraId:Ljava/lang/String;

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x2

    if-ge v0, v1, :cond_1

    .line 1342
    :try_start_0
    iget-object v1, p0, LExtensions/CRunAndroidPlus;->camManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v1}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v0

    iput-object v1, p0, LExtensions/CRunAndroidPlus;->cameraId:Ljava/lang/String;

    .line 1343
    iget-object v2, p0, LExtensions/CRunAndroidPlus;->camManager:Landroid/hardware/camera2/CameraManager;

    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3}, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1351
    :cond_0
    new-instance v0, LExtensions/CRunAndroidPlus$4;

    invoke-direct {v0, p0}, LExtensions/CRunAndroidPlus$4;-><init>(LExtensions/CRunAndroidPlus;)V

    .line 1369
    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->run()V

    :cond_1
    :goto_1
    return-void
.end method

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

    goto/16 :goto_0

    .line 808
    :pswitch_0
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actStatusColorAlpha(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 805
    :pswitch_1
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actStopMemoryRead(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 802
    :pswitch_2
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actStartMemoryRead(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 799
    :pswitch_3
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actAskGCforFreeMemory(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 796
    :pswitch_4
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actReqIgnoreBattOpt(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 793
    :pswitch_5
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actAskAccount(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 790
    :pswitch_6
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actToastShow(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 787
    :pswitch_7
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actToastVertOffset(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 784
    :pswitch_8
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actToastHorzOffset(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 781
    :pswitch_9
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actToastDuration(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 778
    :pswitch_a
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actToastAlign(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 775
    :pswitch_b
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actSetShortcutInstall(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 772
    :pswitch_c
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actSetMenuIcon(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 769
    :pswitch_d
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actSetHomeIcon(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 766
    :pswitch_e
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actSetLogo(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 763
    :pswitch_f
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actSetIcon(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 760
    :pswitch_10
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actDisplayMenuMode(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 757
    :pswitch_11
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actMenuTextColor(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 754
    :pswitch_12
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actActionBarTitle(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 751
    :pswitch_13
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actDisplayHomeUp(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 748
    :pswitch_14
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actDisplayLogo(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 745
    :pswitch_15
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actDisplayTitle(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 742
    :pswitch_16
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actStatusColor(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 739
    :pswitch_17
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actBarTextColor(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 736
    :pswitch_18
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actBarColor(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 733
    :pswitch_19
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actSetImmersive(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 730
    :pswitch_1a
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actDeviceVolume(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 727
    :pswitch_1b
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actToAny(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 724
    :pswitch_1c
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actLandscape(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 721
    :pswitch_1d
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actPortrait(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 718
    :pswitch_1e
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actWakeUp(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 715
    :pswitch_1f
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actFlashLight(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 712
    :pswitch_20
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actStartApk(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 709
    :pswitch_21
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actInjectKey(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 706
    :pswitch_22
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actStartToSleep(LActions/CActExtension;)V

    goto/16 :goto_0

    .line 703
    :pswitch_23
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actChangeTimeSettings(LActions/CActExtension;)V

    goto :goto_0

    .line 697
    :pswitch_24
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actReadTimezone(LActions/CActExtension;)V

    goto :goto_0

    .line 694
    :pswitch_25
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actSetlanguage(LActions/CActExtension;)V

    goto :goto_0

    .line 691
    :pswitch_26
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actReadLocale(LActions/CActExtension;)V

    goto :goto_0

    .line 688
    :pswitch_27
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actSetSystemBright(LActions/CActExtension;)V

    goto :goto_0

    .line 685
    :pswitch_28
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actSetLocalBright(LActions/CActExtension;)V

    goto :goto_0

    .line 682
    :pswitch_29
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actShareText(LActions/CActExtension;)V

    goto :goto_0

    .line 679
    :pswitch_2a
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actShareImage(LActions/CActExtension;)V

    goto :goto_0

    .line 676
    :pswitch_2b
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actSetPrefBool(LActions/CActExtension;)V

    goto :goto_0

    .line 673
    :pswitch_2c
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actSetPrefFloat(LActions/CActExtension;)V

    goto :goto_0

    .line 670
    :pswitch_2d
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actSetPrefInteger(LActions/CActExtension;)V

    goto :goto_0

    .line 667
    :pswitch_2e
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actSetPrefString(LActions/CActExtension;)V

    goto :goto_0

    .line 664
    :pswitch_2f
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actSetPrefName(LActions/CActExtension;)V

    goto :goto_0

    .line 661
    :pswitch_30
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actReleaseJoystick(LActions/CActExtension;)V

    goto :goto_0

    .line 658
    :pswitch_31
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actEmulateJoystick(LActions/CActExtension;)V

    goto :goto_0

    .line 655
    :pswitch_32
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actStartEmulJoystick(LActions/CActExtension;)V

    goto :goto_0

    .line 652
    :pswitch_33
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actEnableTouch(LActions/CActExtension;)V

    goto :goto_0

    .line 649
    :pswitch_34
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actDisableTouch(LActions/CActExtension;)V

    goto :goto_0

    .line 646
    :pswitch_35
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actRefresh(LActions/CActExtension;)V

    goto :goto_0

    .line 643
    :pswitch_36
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actRestoreFlag(LActions/CActExtension;)V

    goto :goto_0

    .line 640
    :pswitch_37
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actSetFlag(LActions/CActExtension;)V

    goto :goto_0

    .line 637
    :pswitch_38
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->actSaveFlag(LActions/CActExtension;)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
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

    const/4 v0, 0x1

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    return p1

    .line 598
    :pswitch_0
    iget-boolean p1, p0, LExtensions/CRunAndroidPlus;->isBatteryOptimized:Z

    return p1

    :pswitch_1
    return v0

    .line 592
    :pswitch_2
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->cndSharewithResult(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    :pswitch_3
    return v0

    .line 588
    :pswitch_4
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean p1, p1, LRuntime/MMFRuntime;->obbAvailable:Z

    return p1

    .line 586
    :pswitch_5
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->isTimeZone()Z

    move-result p1

    return p1

    .line 584
    :pswitch_6
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->isLocale()Z

    move-result p1

    return p1

    :pswitch_7
    return v0

    .line 580
    :pswitch_8
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->cndIsLandscape(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 578
    :pswitch_9
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->cndIsTablet(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 576
    :pswitch_a
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->cndTouchEnable(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 574
    :pswitch_b
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->cndDisplayStretch(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 572
    :pswitch_c
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->cndDisplayFitO(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 570
    :pswitch_d
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->cndDisplayFitIA(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 568
    :pswitch_e
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->cndDisplayFitI(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 566
    :pswitch_f
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->cndDisplayAdjust(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 564
    :pswitch_10
    invoke-direct {p0, p2}, LExtensions/CRunAndroidPlus;->cndDisplaycenter(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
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
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public continueRunObject()V
    .locals 3

    .line 464
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->shareRet:Ljava/lang/Boolean;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 465
    iget v0, p0, LExtensions/CRunAndroidPlus;->shareRes:I

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    .line 466
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    const/16 v2, 0x9

    invoke-virtual {v0, v2, v1}, LObjects/CExtension;->pushEvent(II)V

    .line 467
    :cond_0
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    const/16 v2, 0xe

    invoke-virtual {v0, v2, v1}, LObjects/CExtension;->pushEvent(II)V

    .line 468
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunAndroidPlus;->shareRet:Ljava/lang/Boolean;

    .line 470
    :cond_1
    iget v0, p0, LExtensions/CRunAndroidPlus;->googleAcctRet:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2

    .line 471
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    const/16 v2, 0xf

    invoke-virtual {v0, v2, v1}, LObjects/CExtension;->pushEvent(II)V

    .line 472
    :cond_2
    iget v0, p0, LExtensions/CRunAndroidPlus;->googleAcctRet:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_3

    .line 473
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    const/16 v2, 0x10

    invoke-virtual {v0, v2, v1}, LObjects/CExtension;->pushEvent(II)V

    .line 475
    :cond_3
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    const/16 v2, 0xd

    invoke-virtual {v0, v2, v1}, LObjects/CExtension;->pushEvent(II)V

    .line 477
    iput-boolean v1, p0, LExtensions/CRunAndroidPlus;->isBatteryOptimized:Z

    .line 478
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_4

    .line 479
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "power"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 480
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, LExtensions/CRunAndroidPlus;->isBatteryOptimized:Z

    .line 481
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->RestoreAutoEnd()V

    .line 485
    :cond_4
    :try_start_0
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->wl:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_5

    .line 486
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 490
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->wl:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_5

    .line 491
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    const/4 v0, 0x0

    .line 492
    iput-object v0, p0, LExtensions/CRunAndroidPlus;->wl:Landroid/os/PowerManager$WakeLock;

    :cond_5
    :goto_0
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

    .line 388
    iget-object p1, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    iget-object p1, p1, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iput-object p1, p0, LExtensions/CRunAndroidPlus;->run:LRunLoop/CRun;

    .line 389
    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iput-object p1, p0, LExtensions/CRunAndroidPlus;->app:LApplication/CRunApp;

    .line 391
    iget-short p1, p1, LApplication/CRunApp;->viewMode:S

    iput p1, p0, LExtensions/CRunAndroidPlus;->ActualMode:I

    .line 392
    iget-object p1, p0, LExtensions/CRunAndroidPlus;->app:LApplication/CRunApp;

    iget-short p1, p1, LApplication/CRunApp;->viewMode:S

    iput p1, p0, LExtensions/CRunAndroidPlus;->OriginalMode:I

    .line 393
    invoke-static {}, LExtensions/CRunAndroidPlus;->isLandscape()Z

    move-result p1

    iput-boolean p1, p0, LExtensions/CRunAndroidPlus;->islandscape:Z

    .line 394
    iget-object p1, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getControlsContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, LExtensions/CRunAndroidPlus;->isTablet(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, LExtensions/CRunAndroidPlus;->istablet:Z

    .line 395
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {p1}, LExtensions/CRunAndroidPlus;->deviceInch(Landroid/app/Activity;)D

    move-result-wide p1

    iput-wide p1, p0, LExtensions/CRunAndroidPlus;->screenSizeInches:D

    const/4 p1, -0x1

    .line 397
    iput p1, p0, LExtensions/CRunAndroidPlus;->emulEvent:I

    .line 401
    :try_start_0
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p1}, LRuntime/MMFRuntime;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "screen_brightness"

    invoke-static {p1, p2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, LExtensions/CRunAndroidPlus;->systembright:I

    .line 402
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance p2, LExtensions/CRunAndroidPlus$1;

    invoke-direct {p2, p0}, LExtensions/CRunAndroidPlus$1;-><init>(LExtensions/CRunAndroidPlus;)V

    invoke-virtual {p1, p2}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    :goto_0
    const/4 p1, 0x0

    .line 412
    iput p1, p0, LExtensions/CRunAndroidPlus;->toastDuration:I

    const/16 p2, 0x11

    .line 413
    iput p2, p0, LExtensions/CRunAndroidPlus;->toastGravity:I

    .line 415
    iput-boolean p1, p0, LExtensions/CRunAndroidPlus;->isBatteryOptimized:Z

    .line 416
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x17

    if-lt p2, p3, :cond_0

    .line 417
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string p3, "power"

    invoke-virtual {p2, p3}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/PowerManager;

    .line 418
    sget-object p3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p3}, LRuntime/MMFRuntime;->getPackageName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result p2

    iput-boolean p2, p0, LExtensions/CRunAndroidPlus;->isBatteryOptimized:Z

    .line 421
    :cond_0
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x16

    if-le p2, p3, :cond_1

    .line 422
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string p3, "android.permission.CAMERA"

    invoke-virtual {p2, p3}, LRuntime/MMFRuntime;->hasPermissionGranted(Ljava/lang/String;)Z

    move-result p2

    iput-boolean p2, p0, LExtensions/CRunAndroidPlus;->once_perms_cam:Z

    goto :goto_1

    :cond_1
    const/4 p2, 0x1

    .line 424
    iput-boolean p2, p0, LExtensions/CRunAndroidPlus;->enabled_perms_cam:Z

    :goto_1
    const p2, 0x7fffffff

    .line 426
    iput p2, p0, LExtensions/CRunAndroidPlus;->ReadMemoryDelay:I

    .line 428
    new-instance p2, LExtensions/KeyboardHeight;

    sget-object p3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-direct {p2, p3}, LExtensions/KeyboardHeight;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p2}, LExtensions/KeyboardHeight;->init()LExtensions/KeyboardHeight;

    move-result-object p2

    iput-object p2, p0, LExtensions/CRunAndroidPlus;->KeyBoardHeight:LExtensions/KeyboardHeight;

    .line 429
    new-instance p3, LExtensions/CRunAndroidPlus$2;

    invoke-direct {p3, p0}, LExtensions/CRunAndroidPlus$2;-><init>(LExtensions/CRunAndroidPlus;)V

    invoke-virtual {p2, p3}, LExtensions/KeyboardHeight;->setHeightListener(LExtensions/KeyboardHeight$HeightListener;)LExtensions/KeyboardHeight;

    return p1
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

    const/4 p1, 0x0

    .line 441
    sput-boolean p1, LRuntime/MMFRuntime;->joystickEmul:Z

    .line 442
    sput-boolean p1, LApplication/CJoystickEmulated;->autorelease:Z

    .line 443
    iget-object p1, p0, LExtensions/CRunAndroidPlus;->KeyBoardHeight:LExtensions/KeyboardHeight;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, LExtensions/KeyboardHeight;->setHeightListener(LExtensions/KeyboardHeight$HeightListener;)LExtensions/KeyboardHeight;

    .line 444
    iget-object p1, p0, LExtensions/CRunAndroidPlus;->wl:Landroid/os/PowerManager$WakeLock;

    if-eqz p1, :cond_0

    .line 445
    invoke-virtual {p1}, Landroid/os/PowerManager$WakeLock;->release()V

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

    .line 897
    :pswitch_0
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetKeyboardHeight()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 895
    :pswitch_1
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetTopViewHeight()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 893
    :pswitch_2
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetTopViewWidth()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 891
    :pswitch_3
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetNativeMemoryMB()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 889
    :pswitch_4
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetMaxMemoryMB()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 887
    :pswitch_5
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetUsedMemoryMB()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 885
    :pswitch_6
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetFreeMemoryMB()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 883
    :pswitch_7
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetTotalMemoryMB()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 881
    :pswitch_8
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetGoogleAccount()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 879
    :pswitch_9
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetActionBarColor()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 877
    :pswitch_a
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetActionBarHeight()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 875
    :pswitch_b
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetLighterColor()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 873
    :pswitch_c
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetDarkerColor()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 871
    :pswitch_d
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetDeviceVolume()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 869
    :pswitch_e
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetUniqueHardwareID()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 867
    :pswitch_f
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetDefaultTimeZoneGMT()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 865
    :pswitch_10
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetDefaultTimeZoneID()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 863
    :pswitch_11
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetTimeZoneGMT()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 861
    :pswitch_12
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetTimeZoneID()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 859
    :pswitch_13
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetTimeZoneQty()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 857
    :pswitch_14
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetDefaultLocale()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 855
    :pswitch_15
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetLocaleCountry()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 853
    :pswitch_16
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetLocale()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 851
    :pswitch_17
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetLocaleQty()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 849
    :pswitch_18
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetSystemBright()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 847
    :pswitch_19
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetLocalBright()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 845
    :pswitch_1a
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetPrefBool()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 843
    :pswitch_1b
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetPrefFloat()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 841
    :pswitch_1c
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetPrefInteger()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 839
    :pswitch_1d
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetPrefString()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 837
    :pswitch_1e
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetScreenDensityRatio()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 835
    :pswitch_1f
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetScreenDensityDPI()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 833
    :pswitch_20
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetScreenDPIVertical()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 831
    :pswitch_21
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetScreenDPIHorizontal()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 829
    :pswitch_22
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetScreenHeight()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 827
    :pswitch_23
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetScreenWidth()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 825
    :pswitch_24
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetScreenSize()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 823
    :pswitch_25
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetOrigDMode()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 821
    :pswitch_26
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetSaveDMode()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 819
    :pswitch_27
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->expGetDMode()LExpressions/CValue;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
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

.method public getDeviceVolume()F
    .locals 3

    .line 1541
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    if-eqz v0, :cond_0

    const/4 v1, 0x3

    .line 1543
    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v2

    int-to-float v2, v2

    .line 1544
    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v2, v0

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float v2, v2, v0

    .line 1545
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getNumberOfConditions()I
    .locals 1

    const/16 v0, 0x12

    return v0
.end method

.method public getUsedMemorySize()J
    .locals 11

    const-wide/16 v0, -0x1

    .line 2417
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    .line 2418
    invoke-virtual {v2}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v3

    .line 2419
    invoke-virtual {v2}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    sub-long v5, v0, v3

    long-to-double v3, v3

    const-wide/high16 v7, 0x4130000000000000L    # 1048576.0

    .line 2422
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v3, v7

    const-wide v9, 0x408f400000000000L    # 1000.0

    mul-double v3, v3, v9

    double-to-int v3, v3

    int-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v3, v9

    :try_start_1
    iput-wide v3, p0, LExtensions/CRunAndroidPlus;->freeSize:D
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    long-to-double v0, v0

    .line 2423
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v7

    mul-double v0, v0, v9

    double-to-int v0, v0

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v9

    :try_start_2
    iput-wide v0, p0, LExtensions/CRunAndroidPlus;->totalSize:D
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    long-to-double v0, v5

    .line 2424
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v7

    mul-double v0, v0, v9

    double-to-int v0, v0

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v9

    :try_start_3
    iput-wide v0, p0, LExtensions/CRunAndroidPlus;->usedSize:D

    .line 2425
    invoke-virtual {v2}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    long-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v7

    mul-double v0, v0, v9

    double-to-int v0, v0

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v9

    :try_start_4
    iput-wide v0, p0, LExtensions/CRunAndroidPlus;->maxSize:D

    .line 2426
    invoke-static {}, Landroid/os/Debug;->getNativeHeapAllocatedSize()J

    move-result-wide v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    long-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v7

    mul-double v0, v0, v9

    double-to-int v0, v0

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v9

    :try_start_5
    iput-wide v0, p0, LExtensions/CRunAndroidPlus;->nativeSize:D
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    goto :goto_0

    :catch_0
    move-wide v0, v5

    :catch_1
    move-wide v5, v0

    :goto_0
    return-wide v5
.end method

.method public handleRunObject()I
    .locals 2

    .line 450
    sget-boolean v0, LApplication/CJoystickEmulated;->autorelease:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, LExtensions/CRunAndroidPlus;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getEventCount()I

    move-result v0

    iget v1, p0, LExtensions/CRunAndroidPlus;->emulEvent:I

    if-gt v0, v1, :cond_0

    .line 451
    invoke-static {}, LApplication/CJoystickEmulated;->release()V

    :cond_0
    const/4 v0, 0x0

    return v0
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
            "data"
        }
    .end annotation

    const/4 v0, 0x1

    const v1, 0x98c6b9

    if-ne p1, v1, :cond_0

    .line 501
    iput p2, p0, LExtensions/CRunAndroidPlus;->shareRes:I

    .line 502
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, LExtensions/CRunAndroidPlus;->shareRet:Ljava/lang/Boolean;

    :cond_0
    const v1, 0xa962639

    if-ne p1, v1, :cond_2

    const/4 p1, 0x0

    .line 505
    iput p1, p0, LExtensions/CRunAndroidPlus;->googleAcctRet:I

    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    const-string p1, "authAccount"

    .line 507
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LExtensions/CRunAndroidPlus;->googleAccount:Ljava/lang/String;

    .line 508
    iput v0, p0, LExtensions/CRunAndroidPlus;->googleAcctRet:I

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 510
    iput-object p1, p0, LExtensions/CRunAndroidPlus;->googleAccount:Ljava/lang/String;

    const/4 p1, 0x2

    .line 511
    iput p1, p0, LExtensions/CRunAndroidPlus;->googleAcctRet:I

    .line 514
    :cond_2
    :goto_0
    invoke-direct {p0}, LExtensions/CRunAndroidPlus;->RestoreAutoEnd()V

    return-void
.end method

.method public pauseRunObject()V
    .locals 1

    .line 458
    iget-object v0, p0, LExtensions/CRunAndroidPlus;->wl:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    .line 459
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_0
    return-void
.end method

.method public turnScreenOff(I)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "wait"
        }
    .end annotation

    .line 2239
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    .line 2241
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.SCREEN_ON"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.action.SCREEN_OFF"

    .line 2242
    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 2244
    new-instance v2, LExtensions/ScreenListener;

    iget-object v3, p0, LExtensions/CRunAndroidPlus;->screenListener:LExtensions/ScreenListener$OnScreenResultListener;

    invoke-direct {v2, v3}, LExtensions/ScreenListener;-><init>(LExtensions/ScreenListener$OnScreenResultListener;)V

    .line 2245
    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 2249
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v3, "stay_on_while_plugged_in"

    const/4 v4, 0x0

    invoke-static {v1, v3, v4}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 2253
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v5, "screen_off_timeout"

    .line 2252
    invoke-static {v1, v5, v4}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 2260
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const/16 v6, 0xa

    .line 2259
    invoke-static {v4, v5, v6}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 2266
    iget-object v4, p0, LExtensions/CRunAndroidPlus;->screenSync:LExtensions/CRunAndroidPlus$ScreenSynchronize;

    int-to-long v6, p1

    invoke-virtual {v4, v6, v7}, LExtensions/CRunAndroidPlus$ScreenSynchronize;->doWait(J)V

    .line 2270
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p1, v5, v1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 2274
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const/4 v1, 0x3

    invoke-static {p1, v3, v1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 2277
    invoke-virtual {v0, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method
