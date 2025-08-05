.class public abstract LRuntime/MMFRuntime;
.super Landroid/app/Activity;
.source "MMFRuntime.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LRuntime/MMFRuntime$IMMResult;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static ADMOB:Z = false

.field public static final EXP_PATH:Ljava/lang/String;

.field public static FIRETV:Z = false

.field public static FONTPACK:Z = false

.field public static GPGCloud:Z = false

.field public static GPGEmail:Z = false

.field public static GPGMultiPlayer:Z = false

.field public static GPGObject:Z = false

.field public static NEXUSTV:Z = false

.field public static OUYA:Z = false

.field private static final PERMISSIONS_OBB_REQUEST:I = 0xedb2b1

.field private static final PERMISSIONS_REQUEST_API23:I = 0xbc5c88

.field public static appContext:Ljava/lang/ref/WeakReference; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field public static appVersion:Ljava/lang/String; = ""

.field public static authProvider:Ljava/lang/String; = null

.field public static debugLevel:I = 0x0

.field public static fromPause:Z = false

.field public static inst:LRuntime/MMFRuntime; = null

.field public static isDebuggable:Z = false

.field public static isShortOut:Z = false

.field public static joystickEmul:Z = false

.field public static nativeExtensions:Ljava/util/LinkedList; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static otherObjects:Ljava/util/LinkedList; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static packageName:Ljava/lang/String; = null

.field public static resolver:Landroid/content/ContentResolver; = null

.field public static result:LRuntime/MMFRuntime$IMMResult; = null

.field public static rooted:Z = false

.field public static sub_version:Ljava/lang/String; = "beta 06"

.field public static targetApi:I = 0x0

.field public static version:Ljava/lang/String; = "Fusion 293.0"


# instance fields
.field public ABI:Ljava/lang/String;

.field public HomeActionBar:Ljava/lang/String;

.field public IconActionBar:Ljava/lang/String;

.field public LogoActionBar:Ljava/lang/String;

.field public MenuActionBar:Ljava/lang/String;

.field public OuyaTouchPad:I

.field public adMobID:Ljava/lang/String;

.field public adMobTestDeviceID:Ljava/lang/String;

.field ai:Landroid/content/pm/ApplicationInfo;

.field public app:LApplication/CRunApp;

.field public askToDie:Z

.field public assetPackManager:Lcom/google/android/play/core/assetpacks/AssetPackManager;

.field private assetPackState:Lcom/google/android/play/core/assetpacks/AssetPackState;

.field public assetsAvailable:Z

.field public assetsSize:I

.field public bHardKey:Z

.field public batteryHealth:I

.field public batteryLevel:I

.field public batteryPlugged:I

.field public batteryReceived:Z

.field private batteryReceiver:Landroid/content/Intent;

.field public batteryScale:I

.field public batteryStatus:I

.field public charSet:Ljava/lang/String;

.field private colorActionBar:I

.field private colorActionText:I

.field private colorMenuBack:I

.field public colorMenuItem:I

.field private colorStatusBar:I

.field public container:Landroid/widget/RelativeLayout;

.field public countMe:I

.field created:Z

.field public currentHeight:I

.field public currentWidth:I

.field private decorView:Landroid/view/View;

.field public devOrientation:I

.field private disableAutoEnd:Z

.field public disableMenuBehavior:Z

.field protected displaySystemUIBar:Ljava/lang/Runnable;

.field public enableCrashReporting:Z

.field public enableLoggerReporting:Z

.field private enabled_obb:Z

.field public eventLine:I

.field public fontUtils:LServices/FontUtils;

.field public hideBar:Z

.field public immersive_mode:I

.field public initialUpdateDone:Z

.field public inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

.field public isBackPressed:Z

.field public isOnPause:Z

.field public isScreenOn:Z

.field public keyBoardCount:I

.field public keyBoardOn:Z

.field public lastACE:Ljava/lang/String;

.field protected mSplashDialog:Landroid/app/Dialog;

.field mainThread:Ljava/lang/Thread;

.field public mainView:LRuntime/MainView;

.field public menuMode:Z

.field protected nav_flag:I

.field private no_obb:Z

.field public obbAvailable:Z

.field public obbExpansion:Z

.field public obbMainSize:J

.field public obbMainVersion:I

.field public obbPatchSize:J

.field public obbPatchVersion:I

.field public onceup:Z

.field public orientation:I

.field private ouyareceiver:Landroid/content/BroadcastReceiver;

.field private permissionsApi23:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public receiver:Landroid/content/BroadcastReceiver;

.field public scaleX:F

.field public scaleY:F

.field public splashDismiss:Z

.field splashFlag:I

.field private splashScreen:Z

.field private splashTimeout:I

.field private timeBar:I

.field public timerTask:LApplication/CRunTimerTask;

.field public toRun:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field public touchManager:LRuntime/CTouchManager;

.field public viewportHeight:I

.field public viewportWidth:I

.field public viewportX:I

.field public viewportY:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 2000
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "Android"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "obb"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, LRuntime/MMFRuntime;->EXP_PATH:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 114
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 126
    iput-boolean v0, p0, LRuntime/MMFRuntime;->isScreenOn:Z

    .line 127
    iput-boolean v0, p0, LRuntime/MMFRuntime;->isOnPause:Z

    .line 128
    iput-boolean v0, p0, LRuntime/MMFRuntime;->isBackPressed:Z

    .line 130
    iput-boolean v0, p0, LRuntime/MMFRuntime;->splashScreen:Z

    .line 131
    iput-boolean v0, p0, LRuntime/MMFRuntime;->splashDismiss:Z

    const/4 v1, 0x0

    .line 157
    iput-object v1, p0, LRuntime/MMFRuntime;->fontUtils:LServices/FontUtils;

    .line 159
    iput v0, p0, LRuntime/MMFRuntime;->OuyaTouchPad:I

    const-string v2, "utf-8"

    .line 161
    iput-object v2, p0, LRuntime/MMFRuntime;->charSet:Ljava/lang/String;

    .line 163
    iput-object v1, p0, LRuntime/MMFRuntime;->inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    .line 168
    iput-boolean v0, p0, LRuntime/MMFRuntime;->askToDie:Z

    const-string v2, ""

    .line 172
    iput-object v2, p0, LRuntime/MMFRuntime;->lastACE:Ljava/lang/String;

    const v3, 0xcccccc

    .line 181
    iput v3, p0, LRuntime/MMFRuntime;->colorActionBar:I

    const v3, 0xffffff

    .line 182
    iput v3, p0, LRuntime/MMFRuntime;->colorActionText:I

    .line 185
    iput v0, p0, LRuntime/MMFRuntime;->colorStatusBar:I

    const v3, 0xffcccc

    .line 188
    iput v3, p0, LRuntime/MMFRuntime;->colorMenuBack:I

    const v3, 0xff4060

    .line 189
    iput v3, p0, LRuntime/MMFRuntime;->colorMenuItem:I

    .line 202
    iput v0, p0, LRuntime/MMFRuntime;->countMe:I

    .line 244
    iput-boolean v0, p0, LRuntime/MMFRuntime;->enableCrashReporting:Z

    .line 245
    iput-boolean v0, p0, LRuntime/MMFRuntime;->enableLoggerReporting:Z

    .line 260
    iput-object v2, p0, LRuntime/MMFRuntime;->adMobID:Ljava/lang/String;

    .line 261
    iput-object v2, p0, LRuntime/MMFRuntime;->adMobTestDeviceID:Ljava/lang/String;

    .line 263
    iput-object v1, p0, LRuntime/MMFRuntime;->mainView:LRuntime/MainView;

    .line 264
    iput-object v1, p0, LRuntime/MMFRuntime;->container:Landroid/widget/RelativeLayout;

    .line 266
    iput v0, p0, LRuntime/MMFRuntime;->orientation:I

    .line 267
    iput v0, p0, LRuntime/MMFRuntime;->keyBoardCount:I

    .line 268
    iput-boolean v0, p0, LRuntime/MMFRuntime;->keyBoardOn:Z

    .line 269
    iput-boolean v0, p0, LRuntime/MMFRuntime;->bHardKey:Z

    .line 276
    iput v0, p0, LRuntime/MMFRuntime;->immersive_mode:I

    .line 319
    iput-boolean v0, p0, LRuntime/MMFRuntime;->onceup:Z

    .line 540
    iput-boolean v0, p0, LRuntime/MMFRuntime;->created:Z

    .line 918
    iput-boolean v0, p0, LRuntime/MMFRuntime;->initialUpdateDone:Z

    .line 1635
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, LRuntime/MMFRuntime;->toRun:Ljava/util/Queue;

    .line 2551
    new-instance v0, LRuntime/MMFRuntime$10;

    invoke-direct {v0, p0}, LRuntime/MMFRuntime$10;-><init>(LRuntime/MMFRuntime;)V

    iput-object v0, p0, LRuntime/MMFRuntime;->displaySystemUIBar:Ljava/lang/Runnable;

    return-void
.end method

.method public static ClearAppCache(Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 1522
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1523
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1524
    invoke-static {p0}, LRuntime/MMFRuntime;->deleteDir(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "Cache destroyed ..."

    .line 1525
    invoke-static {p0}, LRuntime/Log;->Log(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p0, "Problem when destroying the Cache ..."

    .line 1528
    invoke-static {p0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method static synthetic access$000(LRuntime/MMFRuntime;)I
    .locals 0

    .line 114
    iget p0, p0, LRuntime/MMFRuntime;->timeBar:I

    return p0
.end method

.method static synthetic access$002(LRuntime/MMFRuntime;I)I
    .locals 0

    .line 114
    iput p1, p0, LRuntime/MMFRuntime;->timeBar:I

    return p1
.end method

.method static synthetic access$100(LRuntime/MMFRuntime;)Landroid/view/View;
    .locals 0

    .line 114
    iget-object p0, p0, LRuntime/MMFRuntime;->decorView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$200(LRuntime/MMFRuntime;)Z
    .locals 0

    .line 114
    iget-boolean p0, p0, LRuntime/MMFRuntime;->enabled_obb:Z

    return p0
.end method

.method static synthetic access$202(LRuntime/MMFRuntime;Z)Z
    .locals 0

    .line 114
    iput-boolean p1, p0, LRuntime/MMFRuntime;->enabled_obb:Z

    return p1
.end method

.method static synthetic access$300(LRuntime/MMFRuntime;)Landroid/content/BroadcastReceiver;
    .locals 0

    .line 114
    iget-object p0, p0, LRuntime/MMFRuntime;->ouyareceiver:Landroid/content/BroadcastReceiver;

    return-object p0
.end method

.method static synthetic access$302(LRuntime/MMFRuntime;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;
    .locals 0

    .line 114
    iput-object p1, p0, LRuntime/MMFRuntime;->ouyareceiver:Landroid/content/BroadcastReceiver;

    return-object p1
.end method

.method private assetToFile(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "asset"
        }
    .end annotation

    .line 471
    :try_start_0
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mmf/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LRuntime/MMFRuntime;->ABI:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, LRuntime/MMFRuntime;->inputStreamToFile(Ljava/io/InputStream;Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static checkRooted()Z
    .locals 10

    const/4 v0, 0x1

    .line 492
    :try_start_0
    new-instance v1, Ljava/io/File;

    const-string v2, "/system/app/Superuser.apk"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 493
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    return v0

    :catch_0
    nop

    .line 500
    :cond_0
    sget-object v1, Landroid/os/Build;->TAGS:Ljava/lang/String;

    if-eqz v1, :cond_1

    const-string v2, "test-keys"

    .line 501
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    :cond_1
    const/16 v1, 0x8

    const-string v2, "/sbin/su"

    const-string v3, "/system/bin/su"

    const-string v4, "/system/xbin/su"

    const-string v5, "/data/local/xbin/su"

    const-string v6, "/data/local/bin/su"

    const-string v7, "/system/sd/xbin/su"

    const-string v8, "/system/bin/failsafe/su"

    const-string v9, "/data/local/su"

    .line 506
    filled-new-array/range {v2 .. v9}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v1, :cond_3

    .line 521
    aget-object v6, v2, v5

    .line 523
    :try_start_1
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 526
    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return v0

    :catch_1
    nop

    if-eqz v3, :cond_2

    .line 531
    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    const-string v0, "Non Rooted"

    .line 534
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return v4
.end method

.method public static deleteDir(Ljava/io/File;)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dir"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 1533
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1534
    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1535
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_1

    .line 1536
    new-instance v3, Ljava/io/File;

    aget-object v4, v0, v2

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3}, LRuntime/MMFRuntime;->deleteDir(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_0

    return v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1544
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    return p0
.end method

.method public static doRestart()V
    .locals 7

    .line 1440
    :try_start_0
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1442
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1444
    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    .line 1445
    invoke-static {v0}, Landroid/content/Intent;->makeRestartActivityTask(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x14000000

    .line 1446
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 1448
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x17

    if-gt v2, v3, :cond_0

    .line 1449
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1, v0}, LRuntime/MMFRuntime;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :cond_0
    const v2, 0x36870

    .line 1453
    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    .line 1454
    invoke-static {v3, v2, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 1456
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v2, "alarm"

    invoke-virtual {v1, v2}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AlarmManager;

    const/4 v2, 0x1

    .line 1457
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x64

    add-long/2addr v3, v5

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    :goto_0
    const/4 v0, 0x0

    .line 1460
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    goto :goto_1

    :cond_1
    const-string v0, "Was not able to restart application, intent null"

    .line 1462
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const-string v0, "Was not able to restart application, PM null"

    .line 1465
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string v0, "Was not able to restart application"

    .line 1468
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public static doesFileExist(Landroid/content/Context;Ljava/lang/String;JZ)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "c",
            "fileName",
            "fileSize",
            "deleteFileOnMismatch"
        }
    .end annotation

    .line 2024
    new-instance v0, Ljava/io/File;

    invoke-static {p0, p1}, LRuntime/MMFRuntime;->generateSaveFileName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2025
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 2026
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide p0

    cmp-long v1, p0, p2

    if-nez v1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-eqz p4, :cond_1

    .line 2032
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private fillOptionsMenu(Landroid/view/Menu;)Z
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "menu"
        }
    .end annotation

    .line 1647
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->androidMenu:[LApplication/CRunApp$MenuEntry;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->androidMenu:[LApplication/CRunApp$MenuEntry;

    array-length v0, v0

    if-lez v0, :cond_a

    .line 1649
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Options menu not handled by an extension - using app menu ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->androidMenu:[LApplication/CRunApp$MenuEntry;

    array-length v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " options)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 1651
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/16 v5, 0xa

    if-le v2, v5, :cond_1

    sget v2, LRuntime/MMFRuntime;->targetApi:I

    if-le v2, v5, :cond_1

    iget-object v2, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-short v2, v2, LApplication/CRunApp;->gaFlags:S

    and-int/2addr v2, v3

    if-nez v2, :cond_1

    .line 1653
    iget-boolean v2, p0, LRuntime/MMFRuntime;->menuMode:Z

    if-nez v2, :cond_1

    .line 1655
    iget-object v0, p0, LRuntime/MMFRuntime;->MenuActionBar:Ljava/lang/String;

    const-string v2, ""

    if-nez v0, :cond_0

    .line 1656
    invoke-interface {p1, v1, v4, v1, v2}, Landroid/view/Menu;->addSubMenu(IIILjava/lang/CharSequence;)Landroid/view/SubMenu;

    move-result-object v0

    const-string v2, "drawable/ic_more_vert_white"

    invoke-virtual {p0, v2}, LRuntime/MMFRuntime;->getResourceID(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v0, v2}, Landroid/view/SubMenu;->setIcon(I)Landroid/view/SubMenu;

    move-result-object v0

    goto :goto_0

    .line 1658
    :cond_0
    invoke-interface {p1, v1, v4, v1, v2}, Landroid/view/Menu;->addSubMenu(IIILjava/lang/CharSequence;)Landroid/view/SubMenu;

    move-result-object v0

    iget-object v2, p0, LRuntime/MMFRuntime;->MenuActionBar:Ljava/lang/String;

    invoke-direct {p0, v2}, LRuntime/MMFRuntime;->getSpecialID(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v0, v2}, Landroid/view/SubMenu;->setIcon(I)Landroid/view/SubMenu;

    move-result-object v0

    .line 1659
    :goto_0
    invoke-interface {v0}, Landroid/view/SubMenu;->getItem()Landroid/view/MenuItem;

    move-result-object v2

    invoke-interface {v2, v3}, Landroid/view/MenuItem;->setShowAsAction(I)V

    :cond_1
    const/4 v2, 0x0

    .line 1663
    :goto_1
    iget-object v6, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v6, v6, LApplication/CRunApp;->androidMenu:[LApplication/CRunApp$MenuEntry;

    array-length v6, v6

    if-ge v2, v6, :cond_7

    .line 1665
    iget-object v6, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v6, v6, LApplication/CRunApp;->androidMenu:[LApplication/CRunApp$MenuEntry;

    aget-object v6, v6, v2

    .line 1666
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le v7, v5, :cond_2

    sget v7, LRuntime/MMFRuntime;->targetApi:I

    if-le v7, v5, :cond_2

    iget-object v7, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-short v7, v7, LApplication/CRunApp;->gaFlags:S

    and-int/2addr v7, v3

    if-nez v7, :cond_2

    iget-boolean v7, p0, LRuntime/MMFRuntime;->menuMode:Z

    if-nez v7, :cond_2

    .line 1667
    iget-object v7, v6, LApplication/CRunApp$MenuEntry;->title:Ljava/lang/String;

    invoke-interface {v0, v1, v2, v1, v7}, Landroid/view/SubMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v7

    iput-object v7, v6, LApplication/CRunApp$MenuEntry;->item:Landroid/view/MenuItem;

    goto :goto_2

    .line 1669
    :cond_2
    iget-object v7, v6, LApplication/CRunApp$MenuEntry;->title:Ljava/lang/String;

    invoke-interface {p1, v7}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v7

    iput-object v7, v6, LApplication/CRunApp$MenuEntry;->item:Landroid/view/MenuItem;

    .line 1672
    :goto_2
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v8, v4, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v1

    const-string v9, "drawable/optmenu%03d"

    invoke-static {v7, v9, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 1673
    invoke-virtual {p0, v7}, LRuntime/MMFRuntime;->getResourceID(Ljava/lang/String;)I

    move-result v8

    .line 1675
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Menu icon resource "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " -> res ID "

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1678
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le v7, v5, :cond_4

    iget-object v7, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-short v7, v7, LApplication/CRunApp;->gaFlags:S

    and-int/2addr v7, v3

    if-eqz v7, :cond_3

    iget-boolean v7, p0, LRuntime/MMFRuntime;->menuMode:Z

    if-eqz v7, :cond_4

    .line 1680
    :cond_3
    iget-object v7, v6, LApplication/CRunApp$MenuEntry;->item:Landroid/view/MenuItem;

    invoke-interface {v7, v3}, Landroid/view/MenuItem;->setShowAsAction(I)V

    :cond_4
    const/4 v7, -0x1

    if-eq v8, v7, :cond_5

    .line 1684
    iget-object v7, v6, LApplication/CRunApp$MenuEntry;->item:Landroid/view/MenuItem;

    invoke-interface {v7, v8}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 1686
    :cond_5
    iget-boolean v7, v6, LApplication/CRunApp$MenuEntry;->disabled:Z

    if-eqz v7, :cond_6

    .line 1687
    iget-object v6, v6, LApplication/CRunApp$MenuEntry;->item:Landroid/view/MenuItem;

    invoke-interface {v6, v1}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    .line 1690
    :cond_7
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/high16 v6, -0x1000000

    if-le v2, v5, :cond_8

    sget v2, LRuntime/MMFRuntime;->targetApi:I

    if-le v2, v5, :cond_8

    iget-object v2, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-short v2, v2, LApplication/CRunApp;->gaFlags:S

    and-int/2addr v2, v3

    if-nez v2, :cond_8

    iget-boolean v2, p0, LRuntime/MMFRuntime;->menuMode:Z

    if-nez v2, :cond_8

    const/4 p1, 0x0

    .line 1692
    :goto_3
    invoke-interface {v0}, Landroid/view/SubMenu;->size()I

    move-result v2

    if-ge p1, v2, :cond_9

    .line 1694
    invoke-interface {v0, p1}, Landroid/view/SubMenu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v2

    .line 1695
    new-instance v3, Landroid/text/SpannableString;

    invoke-interface {v0, p1}, Landroid/view/SubMenu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v5

    invoke-interface {v5}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 1696
    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    iget v7, p0, LRuntime/MMFRuntime;->colorMenuItem:I

    or-int/2addr v7, v6

    invoke-direct {v5, v7}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v3}, Landroid/text/SpannableString;->length()I

    move-result v7

    const/16 v8, 0x12

    invoke-virtual {v3, v5, v1, v7, v8}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 1697
    invoke-interface {v2, v3}, Landroid/view/MenuItem;->setTitle(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_8
    const/4 v0, 0x0

    .line 1703
    :goto_4
    invoke-interface {p1}, Landroid/view/Menu;->size()I

    move-result v2

    if-ge v0, v2, :cond_9

    .line 1705
    invoke-interface {p1, v0}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v2

    .line 1706
    new-instance v3, Landroid/text/SpannableString;

    invoke-interface {p1, v0}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v5

    invoke-interface {v5}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 1708
    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    iget v7, p0, LRuntime/MMFRuntime;->colorMenuItem:I

    or-int/2addr v7, v6

    invoke-direct {v5, v7}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v3}, Landroid/text/SpannableString;->length()I

    move-result v7

    invoke-virtual {v3, v5, v1, v7, v1}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 1709
    invoke-interface {v2, v3}, Landroid/view/MenuItem;->setTitle(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_9
    return v4

    :cond_a
    return v1
.end method

.method public static generateSaveFileName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "c",
            "fileName"
        }
    .end annotation

    .line 2008
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, LRuntime/MMFRuntime;->getSaveFilePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getAbsoluteAssetPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "assetPack",
            "relativeAssetPath"
        }
    .end annotation

    .line 441
    iget-object v0, p0, LRuntime/MMFRuntime;->assetPackManager:Lcom/google/android/play/core/assetpacks/AssetPackManager;

    if-nez v0, :cond_0

    .line 442
    invoke-direct {p0}, LRuntime/MMFRuntime;->initAssetPackManager()V

    .line 444
    :cond_0
    iget-object v0, p0, LRuntime/MMFRuntime;->assetPackManager:Lcom/google/android/play/core/assetpacks/AssetPackManager;

    invoke-interface {v0, p1}, Lcom/google/android/play/core/assetpacks/AssetPackManager;->getPackLocation(Ljava/lang/String;)Lcom/google/android/play/core/assetpacks/AssetPackLocation;

    move-result-object p1

    if-nez p1, :cond_1

    const/4 p1, 0x0

    return-object p1

    .line 451
    :cond_1
    invoke-virtual {p1}, Lcom/google/android/play/core/assetpacks/AssetPackLocation;->assetsPath()Ljava/lang/String;

    move-result-object p1

    .line 452
    invoke-static {p1, p2}, Lorg/apache/commons/io/FilenameUtils;->concat(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getActionBarHeight()I
    .locals 4

    .line 2321
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 2322
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x10102eb

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2323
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

    :goto_0
    return v0
.end method

.method public static getBuildConfigValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "fieldName"
        }
    .end annotation

    const-string v0, "Error: "

    const/4 v1, 0x0

    .line 1918
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".BuildConfig"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 1919
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 1920
    invoke-virtual {p0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 1926
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/IllegalAccessException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    goto :goto_0

    :catch_1
    move-exception p0

    .line 1924
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/NoSuchFieldException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    goto :goto_0

    :catch_2
    move-exception p0

    .line 1922
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/ClassNotFoundException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :goto_0
    return-object v1
.end method

.method public static getExpansionAPKFileName(Landroid/content/Context;ZI)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "c",
            "mainFile",
            "versionCode"
        }
    .end annotation

    .line 2004
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_0

    const-string p1, "main."

    goto :goto_0

    :cond_0
    const-string p1, "patch."

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".obb"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getInstance()Landroid/content/ContextWrapper;
    .locals 0

    return-object p0
.end method

.method public static getSaveFilePath(Landroid/content/Context;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "c"
        }
    .end annotation

    .line 2014
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    .line 2016
    invoke-virtual {p0}, Landroid/content/Context;->getObbDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getSpecialID(Ljava/lang/String;)I
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "res"
        }
    .end annotation

    const-string v0, "android."

    .line 2501
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "drawable"

    const/4 v2, 0x0

    const-string v3, "."

    const-string v4, "drawable."

    if-eqz v0, :cond_0

    invoke-virtual {p1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2505
    :try_start_0
    invoke-virtual {p1, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 2506
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v3, "android"

    invoke-virtual {v0, p1, v1, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    return v2

    .line 2514
    :cond_0
    invoke-virtual {p1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2518
    :try_start_1
    invoke-virtual {p1, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 2519
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, p1, v1, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return p1

    :catch_1
    return v2

    .line 2529
    :cond_1
    invoke-virtual {p0, p1}, LRuntime/MMFRuntime;->getResourceID(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private getStatusBarHeight()I
    .locals 4

    .line 2331
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "status_bar_height"

    const-string v2, "dimen"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    .line 2333
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private initAssetPackManager()V
    .locals 1

    .line 458
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, LServices/CServices;->isInternetConnected(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 459
    iget-object v0, p0, LRuntime/MMFRuntime;->assetPackManager:Lcom/google/android/play/core/assetpacks/AssetPackManager;

    if-nez v0, :cond_1

    .line 460
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/play/core/assetpacks/AssetPackManagerFactory;->getInstance(Landroid/content/Context;)Lcom/google/android/play/core/assetpacks/AssetPackManager;

    move-result-object v0

    iput-object v0, p0, LRuntime/MMFRuntime;->assetPackManager:Lcom/google/android/play/core/assetpacks/AssetPackManager;

    goto :goto_0

    :cond_0
    const-string v0, "NO Internet available ..."

    .line 463
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static installCrashReporter()V
    .locals 2

    .line 249
    sget v0, LRuntime/MMFRuntime;->debugLevel:I

    if-nez v0, :cond_0

    .line 250
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    new-instance v1, LRuntime/CrashReporter;

    invoke-direct {v1}, LRuntime/CrashReporter;-><init>()V

    .line 251
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    :cond_0
    return-void
.end method

.method private isClass(Ljava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "className"
        }
    .end annotation

    .line 2751
    :try_start_0
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method private setWindowFlag(IZ)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0
        }
        names = {
            "bits",
            "on"
        }
    .end annotation

    .line 479
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 480
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    if-eqz p2, :cond_0

    .line 482
    iget p2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/2addr p1, p2

    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    goto :goto_0

    .line 484
    :cond_0
    iget p2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    xor-int/lit8 p1, p1, -0x1

    and-int/2addr p1, p2

    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 486
    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public HideKeyboard(Landroid/view/View;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "view",
            "bHide"
        }
    .end annotation

    .line 1877
    iget-object v0, p0, LRuntime/MMFRuntime;->inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    if-nez v0, :cond_0

    const-string v0, "input_method"

    .line 1878
    invoke-virtual {p0, v0}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iput-object v0, p0, LRuntime/MMFRuntime;->inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    .line 1880
    :cond_0
    iget-object v0, p0, LRuntime/MMFRuntime;->inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_6

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_2

    .line 1886
    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    invoke-virtual {p1}, LRuntime/ControlView;->requestFocus()Z

    .line 1887
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getCurrentFocus()Landroid/view/View;

    move-result-object p1

    :cond_2
    const/4 v0, 0x0

    if-eqz p2, :cond_4

    if-nez p1, :cond_3

    .line 1892
    iget-object p1, p0, LRuntime/MMFRuntime;->inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    iget-object p2, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object p2, p2, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    invoke-virtual {p2}, LRuntime/ControlView;->getWindowToken()Landroid/os/IBinder;

    move-result-object p2

    sget-object v1, LRuntime/MMFRuntime;->result:LRuntime/MMFRuntime$IMMResult;

    invoke-virtual {p1, p2, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;ILandroid/os/ResultReceiver;)Z

    goto :goto_1

    .line 1894
    :cond_3
    monitor-enter p1

    .line 1895
    :try_start_0
    iget-object p2, p0, LRuntime/MMFRuntime;->inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    sget-object v2, LRuntime/MMFRuntime;->result:LRuntime/MMFRuntime$IMMResult;

    invoke-virtual {p2, v1, v0, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;ILandroid/os/ResultReceiver;)Z

    .line 1896
    monitor-exit p1

    goto :goto_1

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2

    :cond_4
    if-nez p1, :cond_5

    .line 1901
    iget-object p1, p0, LRuntime/MMFRuntime;->inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    iget-object p2, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object p2, p2, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    invoke-virtual {p2}, LRuntime/ControlView;->getWindowToken()Landroid/os/IBinder;

    move-result-object p2

    const/4 v1, 0x2

    invoke-virtual {p1, p2, v1, v0}, Landroid/view/inputmethod/InputMethodManager;->toggleSoftInputFromWindow(Landroid/os/IBinder;II)V

    goto :goto_1

    .line 1903
    :cond_5
    monitor-enter p1

    .line 1904
    :try_start_1
    iget-object p2, p0, LRuntime/MMFRuntime;->inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    sget-object v1, LRuntime/MMFRuntime;->result:LRuntime/MMFRuntime$IMMResult;

    invoke-virtual {p2, p1, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;ILandroid/os/ResultReceiver;)Z

    .line 1906
    monitor-exit p1

    goto :goto_1

    :catchall_1
    move-exception p2

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p2

    :cond_6
    :goto_1
    return-void
.end method

.method SetHomeAsUpIndicator(Landroid/app/ActionBar;Ljava/lang/Object;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "bar",
            "obj"
        }
    .end annotation

    .line 2460
    :try_start_0
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 2463
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p1

    .line 2465
    array-length v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, p1, v3

    .line 2467
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "setHomeAsUpIndicator"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    aput-object p2, v0, v2

    const/4 v5, 0x0

    .line 2470
    invoke-virtual {v4, v5, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2476
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Error: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public ToggleStatusBar(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "show"
        }
    .end annotation

    .line 2700
    sget-boolean v0, LRuntime/MMFRuntime;->OUYA:Z

    if-nez v0, :cond_6

    sget-boolean v0, LRuntime/MMFRuntime;->NEXUSTV:Z

    if-nez v0, :cond_6

    sget-boolean v0, LRuntime/MMFRuntime;->FIRETV:Z

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 2704
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x10

    if-ge v0, v1, :cond_2

    const/16 v0, 0x400

    if-nez p1, :cond_1

    .line 2707
    :try_start_0
    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget p1, p1, LApplication/CRunApp;->hdr2Options:I

    and-int/lit8 p1, p1, 0x40

    if-eqz p1, :cond_5

    .line 2708
    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, p1, LApplication/CRunApp;->hdr2Options:I

    and-int/lit8 v1, v1, -0x41

    iput v1, p1, LApplication/CRunApp;->hdr2Options:I

    .line 2709
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    goto :goto_1

    .line 2713
    :cond_1
    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget p1, p1, LApplication/CRunApp;->hdr2Options:I

    and-int/lit8 p1, p1, 0x40

    if-nez p1, :cond_5

    .line 2714
    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, p1, LApplication/CRunApp;->hdr2Options:I

    or-int/lit8 v1, v1, 0x40

    iput v1, p1, LApplication/CRunApp;->hdr2Options:I

    .line 2715
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->clearFlags(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 2721
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ToggleStatusBar exception: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    if-nez p1, :cond_3

    .line 2726
    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget p1, p1, LApplication/CRunApp;->hdr2Options:I

    and-int/lit8 p1, p1, 0x40

    if-eqz p1, :cond_4

    .line 2727
    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, p1, LApplication/CRunApp;->hdr2Options:I

    and-int/lit8 v0, v0, -0x41

    iput v0, p1, LApplication/CRunApp;->hdr2Options:I

    .line 2728
    iget p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    or-int/lit8 p1, p1, 0x4

    iput p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    goto :goto_0

    .line 2732
    :cond_3
    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget p1, p1, LApplication/CRunApp;->hdr2Options:I

    and-int/lit8 p1, p1, 0x40

    if-nez p1, :cond_4

    .line 2733
    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, p1, LApplication/CRunApp;->hdr2Options:I

    or-int/lit8 v0, v0, 0x40

    iput v0, p1, LApplication/CRunApp;->hdr2Options:I

    .line 2734
    iget p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    and-int/lit8 p1, p1, -0x5

    iput p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    :cond_4
    :goto_0
    const/16 p1, 0x1f4

    .line 2737
    invoke-virtual {p0, p1}, LRuntime/MMFRuntime;->VisibilityUiChange(I)V

    .line 2738
    invoke-virtual {p0}, LRuntime/MMFRuntime;->updateViewport()V

    :cond_5
    :goto_1
    const-string p1, "toggleStatusBar ..."

    .line 2740
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_6
    :goto_2
    return-void
.end method

.method public VisibilityUiChange(I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "time"
        }
    .end annotation

    .line 2567
    iget-object v0, p0, LRuntime/MMFRuntime;->decorView:Landroid/view/View;

    iget-object v1, p0, LRuntime/MMFRuntime;->displaySystemUIBar:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2568
    iget-object v0, p0, LRuntime/MMFRuntime;->decorView:Landroid/view/View;

    iget-object v1, p0, LRuntime/MMFRuntime;->displaySystemUIBar:Ljava/lang/Runnable;

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public askForPermission([Ljava/lang/String;LRuntime/PermissionsResultAction;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "permissions",
            "action"
        }
    .end annotation

    .line 1396
    invoke-virtual {p0, p1}, LRuntime/MMFRuntime;->hasAllPermissionsGranted([Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 1397
    iput-boolean v0, p0, LRuntime/MMFRuntime;->disableAutoEnd:Z

    .line 1398
    :cond_0
    invoke-static {}, LRuntime/PermissionsHelper;->getInstance()LRuntime/PermissionsHelper;

    move-result-object v0

    const v1, 0xbc5c88

    invoke-virtual {v0, p0, v1, p1, p2}, LRuntime/PermissionsHelper;->requestPermissionsIfNecessaryForResult(Landroid/app/Activity;I[Ljava/lang/String;LRuntime/PermissionsResultAction;)V

    return-void
.end method

.method protected backPressedDelayed()V
    .locals 1

    const-string v0, "BackPress delayed"

    .line 1329
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1330
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 1331
    invoke-virtual {p0}, LRuntime/MMFRuntime;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1332
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    :cond_0
    return-void
.end method

.method connectGoogleApiClient()V
    .locals 4

    :try_start_0
    const-string v0, "com.clickteam.special.CTSignInClient"

    .line 2817
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "connect"

    const/4 v2, 0x0

    .line 2819
    move-object v3, v2

    check-cast v3, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 2820
    move-object v1, v2

    check-cast v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2825
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public die()V
    .locals 4

    const-string v0, "MMFRuntime/die"

    .line 210
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 213
    sget-boolean v0, LRuntime/MMFRuntime;->OUYA:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, LRuntime/MMFRuntime;->ouyareceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    instance-of v1, v0, Landroid/content/BroadcastReceiver;

    if-eqz v1, :cond_0

    .line 214
    invoke-virtual {p0, v0}, LRuntime/MMFRuntime;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 215
    iput-object v0, p0, LRuntime/MMFRuntime;->ouyareceiver:Landroid/content/BroadcastReceiver;

    :cond_0
    const-string v0, "android.permission.CLEAR_APP_CACHE"

    .line 218
    invoke-virtual {p0, v0}, LRuntime/MMFRuntime;->hasManifestPermission(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 219
    invoke-static {p0}, LRuntime/MMFRuntime;->ClearAppCache(Landroid/content/Context;)V

    .line 221
    :cond_1
    iget-object v0, p0, LRuntime/MMFRuntime;->timerTask:LApplication/CRunTimerTask;

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    .line 222
    iput-boolean v1, v0, LApplication/CRunTimerTask;->dead:Z

    .line 224
    :cond_2
    iget-boolean v0, p0, LRuntime/MMFRuntime;->enableLoggerReporting:Z

    if-eqz v0, :cond_3

    .line 225
    invoke-static {}, LRuntime/Log;->GenerateLogcat()V

    .line 227
    :cond_3
    invoke-static {p0}, LRuntime/Log;->ResetAtStart(Landroid/content/Context;)V

    .line 228
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 229
    new-instance v1, LRuntime/MMFRuntime$1;

    invoke-direct {v1, p0}, LRuntime/MMFRuntime$1;-><init>(LRuntime/MMFRuntime;)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method disconnectGoogleApiClient()V
    .locals 4

    :try_start_0
    const-string v0, "com.clickteam.special.CTSignInClient"

    .line 2802
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "disconnect"

    const/4 v2, 0x0

    .line 2804
    move-object v3, v2

    check-cast v3, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 2805
    move-object v1, v2

    check-cast v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2810
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 1609
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    .line 1610
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    .line 1613
    iget-object v2, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_0

    if-nez v1, :cond_0

    .line 1615
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v1

    if-nez v1, :cond_0

    .line 1617
    iget-object v1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v1, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v1, v1, 0x800

    if-eqz v1, :cond_0

    .line 1618
    new-instance p1, LRuntime/MMFRuntime$7;

    invoke-direct {p1, p0, v0}, LRuntime/MMFRuntime$7;-><init>(LRuntime/MMFRuntime;I)V

    invoke-virtual {p0, p1}, LRuntime/MMFRuntime;->runOnRuntimeThread(Ljava/lang/Runnable;)V

    return v3

    .line 1632
    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    return v3
.end method

.method public doFinish()V
    .locals 2

    .line 2158
    invoke-virtual {p0}, LRuntime/MMFRuntime;->finish()V

    .line 2159
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->exit(I)V

    return-void
.end method

.method public executeSystemUIVisibility()V
    .locals 2

    .line 2576
    iget-object v0, p0, LRuntime/MMFRuntime;->decorView:Landroid/view/View;

    iget v1, p0, LRuntime/MMFRuntime;->nav_flag:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 2577
    invoke-virtual {p0}, LRuntime/MMFRuntime;->updateViewport()V

    return-void
.end method

.method public expansionFileDelivered(ZIJ)Z
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "mIsMain",
            "mFileVersion",
            "mFileSize"
        }
    .end annotation

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    cmp-long v3, p3, v1

    if-nez v3, :cond_0

    return v0

    .line 2042
    :cond_0
    iget-boolean v1, p0, LRuntime/MMFRuntime;->enabled_obb:Z

    if-eqz v1, :cond_1

    .line 2044
    invoke-static {p0, p1, p2}, LRuntime/MMFRuntime;->getExpansionAPKFileName(Landroid/content/Context;ZI)Ljava/lang/String;

    move-result-object p1

    .line 2045
    invoke-static {p0, p1, p3, p4, v0}, LRuntime/MMFRuntime;->doesFileExist(Landroid/content/Context;Ljava/lang/String;JZ)Z

    move-result p1

    return p1

    .line 2048
    :cond_1
    invoke-static {}, LRuntime/PermissionsHelper;->getInstance()LRuntime/PermissionsHelper;

    move-result-object p1

    const p2, 0xbc5c88

    const-string p3, "android.permission.READ_EXTERNAL_STORAGE"

    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object p3

    new-instance p4, LRuntime/MMFRuntime$9;

    invoke-direct {p4, p0}, LRuntime/MMFRuntime$9;-><init>(LRuntime/MMFRuntime;)V

    invoke-virtual {p1, p0, p2, p3, p4}, LRuntime/PermissionsHelper;->requestPermissionsIfNecessaryForResult(Landroid/app/Activity;I[Ljava/lang/String;LRuntime/PermissionsResultAction;)V

    return v0
.end method

.method public getActionBarColor()I
    .locals 4

    const/4 v0, 0x0

    .line 2229
    :try_start_0
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    if-nez v1, :cond_0

    const v1, 0x1020016

    .line 2232
    invoke-virtual {p0, v1}, LRuntime/MMFRuntime;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 2236
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 2237
    instance-of v2, v1, Landroid/view/View;

    if-eqz v2, :cond_0

    .line 2239
    check-cast v1, Landroid/view/View;

    .line 2240
    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 2241
    instance-of v2, v1, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v2, :cond_0

    .line 2242
    check-cast v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const v1, 0xffffff

    and-int/2addr v0, v1

    goto :goto_0

    :catch_0
    move-exception v1

    .line 2250
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return v0
.end method

.method public getAssetFromOBB(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resource"
        }
    .end annotation

    .line 2090
    iget-boolean v0, p0, LRuntime/MMFRuntime;->obbAvailable:Z

    if-eqz v0, :cond_0

    .line 2092
    :try_start_0
    iget v0, p0, LRuntime/MMFRuntime;->obbMainVersion:I

    iget v1, p0, LRuntime/MMFRuntime;->obbPatchVersion:I

    .line 2093
    invoke-static {p0, v0, v1}, Lcom/android/vending/expansion/zipfile/APKExpansionSupport;->getAPKExpansionZipFile(Landroid/content/Context;II)Lcom/android/vending/expansion/zipfile/ZipResourceFile;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2096
    invoke-virtual {v0, p1}, Lcom/android/vending/expansion/zipfile/ZipResourceFile;->getAssetFileDescriptor(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 2101
    sget-boolean v0, LRuntime/MMFRuntime;->isDebuggable:Z

    if-eqz v0, :cond_0

    .line 2102
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getDisplayUIMode()I
    .locals 1

    .line 2588
    iget v0, p0, LRuntime/MMFRuntime;->nav_flag:I

    return v0
.end method

.method public getGenericIDsByName(Ljava/lang/String;Ljava/lang/String;)I
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "location",
            "name"
        }
    .end annotation

    const/4 v0, -0x1

    .line 1594
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v2}, LRuntime/MMFRuntime;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1596
    invoke-virtual {p1, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    .line 1598
    invoke-virtual {p1, p2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v0, p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1601
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return v0
.end method

.method public getIDsByName(Ljava/lang/String;)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "name"
        }
    .end annotation

    .line 1578
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, LRuntime/MMFRuntime;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".R$id"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1580
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 1582
    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1585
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

    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public getInputStreamFromOBB(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resource"
        }
    .end annotation

    .line 2110
    iget-boolean v0, p0, LRuntime/MMFRuntime;->obbAvailable:Z

    if-eqz v0, :cond_0

    .line 2112
    :try_start_0
    iget v0, p0, LRuntime/MMFRuntime;->obbMainVersion:I

    iget v1, p0, LRuntime/MMFRuntime;->obbPatchVersion:I

    .line 2113
    invoke-static {p0, v0, v1}, Lcom/android/vending/expansion/zipfile/APKExpansionSupport;->getAPKExpansionZipFile(Landroid/content/Context;II)Lcom/android/vending/expansion/zipfile/ZipResourceFile;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2116
    invoke-virtual {v0, p1}, Lcom/android/vending/expansion/zipfile/ZipResourceFile;->getInputStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 2121
    sget-boolean v0, LRuntime/MMFRuntime;->isDebuggable:Z

    if-eqz v0, :cond_0

    .line 2122
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getMainThread()Ljava/lang/Thread;
    .locals 1

    .line 546
    iget-object v0, p0, LRuntime/MMFRuntime;->mainThread:Ljava/lang/Thread;

    return-object v0
.end method

.method public getManagerStoragePermission()V
    .locals 2

    .line 1427
    sget v0, LRuntime/MMFRuntime;->targetApi:I

    const/16 v1, 0x1d

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    .line 1428
    iput-boolean v0, p0, LRuntime/MMFRuntime;->disableAutoEnd:Z

    .line 1429
    invoke-static {}, LRuntime/PermissionsHelper;->getInstance()LRuntime/PermissionsHelper;

    move-result-object v0

    invoke-virtual {p0}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, LRuntime/PermissionsHelper;->askScopedStorage(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public getResourceID(Ljava/lang/String;)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "name"
        }
    .end annotation

    .line 1549
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v0

    .line 1552
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 1554
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getResourceID for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", package "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1556
    iget-boolean p1, p0, LRuntime/MMFRuntime;->obbAvailable:Z

    if-nez p1, :cond_0

    iget-boolean p1, p0, LRuntime/MMFRuntime;->assetsAvailable:Z

    :cond_0
    return v1
.end method

.method public getSoundFromAssets(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resource"
        }
    .end annotation

    const-string v0, ".mp3"

    const-string v1, ".wav"

    const-string v2, ".ogg"

    const-string v3, ".flac"

    const-string v4, ".mid"

    .line 2142
    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x5

    if-ge v1, v2, :cond_1

    .line 2146
    :try_start_0
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v2}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v0, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_0

    return-object v2

    :catch_0
    const-string v2, "Problem getting a sound from assets ..."

    .line 2150
    invoke-static {v2}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getSoundFromOBB(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resource"
        }
    .end annotation

    const-string v0, ".mp3"

    const-string v1, ".wav"

    const-string v2, ".ogg"

    const-string v3, ".flac"

    const-string v4, ".mid"

    .line 2130
    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x5

    if-ge v1, v2, :cond_1

    .line 2133
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v0, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, LRuntime/MMFRuntime;->getAssetFromOBB(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v2

    if-eqz v2, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getStringResourceByName(Ljava/lang/String;)I
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "string"
        }
    .end annotation

    .line 1564
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 1566
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "string"

    invoke-virtual {v1, p1, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 1568
    iget-boolean v0, p0, LRuntime/MMFRuntime;->obbAvailable:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, LRuntime/MMFRuntime;->assetsAvailable:Z

    :cond_0
    return p1
.end method

.method public hasAllPermissionsGranted([Ljava/lang/String;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "permissions"
        }
    .end annotation

    .line 1402
    invoke-static {}, LRuntime/PermissionsHelper;->getInstance()LRuntime/PermissionsHelper;

    move-result-object v0

    invoke-virtual {p0}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, LRuntime/PermissionsHelper;->hasAllPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public hasManagerStoragePermission()Z
    .locals 1

    .line 1435
    invoke-static {}, LRuntime/PermissionsHelper;->getInstance()LRuntime/PermissionsHelper;

    move-result-object v0

    invoke-virtual {v0}, LRuntime/PermissionsHelper;->hasExternalStorageManager()Z

    move-result v0

    return v0
.end method

.method public hasManifestPermission(Ljava/lang/String;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "permission"
        }
    .end annotation

    .line 1418
    invoke-static {}, LRuntime/PermissionsHelper;->getInstance()LRuntime/PermissionsHelper;

    move-result-object v0

    invoke-virtual {p0}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, LRuntime/PermissionsHelper;->hasManifestPermission(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public hasManifestPermissions([Ljava/lang/String;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "permissions"
        }
    .end annotation

    .line 1422
    invoke-static {}, LRuntime/PermissionsHelper;->getInstance()LRuntime/PermissionsHelper;

    move-result-object v0

    invoke-virtual {p0}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, LRuntime/PermissionsHelper;->hasManifestPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public hasPermissionBlocked(Ljava/lang/String;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "permission"
        }
    .end annotation

    .line 1414
    invoke-static {}, LRuntime/PermissionsHelper;->getInstance()LRuntime/PermissionsHelper;

    move-result-object v0

    invoke-virtual {p0}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, LRuntime/PermissionsHelper;->hasPermissionBlocked(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public hasPermissionDenied(Ljava/lang/String;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "permission"
        }
    .end annotation

    .line 1410
    invoke-static {}, LRuntime/PermissionsHelper;->getInstance()LRuntime/PermissionsHelper;

    move-result-object v0

    invoke-virtual {p0}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, LRuntime/PermissionsHelper;->hasPermissionDenied(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public hasPermissionGranted(Ljava/lang/String;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "permission"
        }
    .end annotation

    .line 1406
    invoke-static {}, LRuntime/PermissionsHelper;->getInstance()LRuntime/PermissionsHelper;

    move-result-object v0

    invoke-virtual {p0}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, LRuntime/PermissionsHelper;->hasPermission(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public hideSystemUI()V
    .locals 1

    const/4 v0, 0x0

    .line 2593
    invoke-virtual {p0, v0}, LRuntime/MMFRuntime;->hideSystemUI(I)V

    return-void
.end method

.method public hideSystemUI(I)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mode"
        }
    .end annotation

    .line 2598
    iput p1, p0, LRuntime/MMFRuntime;->immersive_mode:I

    const-string p1, "uimode"

    .line 2599
    invoke-virtual {p0, p1}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/UiModeManager;

    const/16 v0, 0x200

    const/16 v1, 0x12

    const/16 v2, 0x10

    const/16 v3, 0xe

    const/4 v4, 0x4

    const/4 v5, 0x1

    if-eqz p1, :cond_3

    .line 2601
    invoke-virtual {p1}, Landroid/app/UiModeManager;->getCurrentModeType()I

    move-result p1

    if-ne p1, v4, :cond_3

    .line 2602
    iget p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    or-int/2addr p1, v5

    iput p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    .line 2603
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v3, :cond_0

    .line 2604
    iget p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    .line 2606
    :cond_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v2, :cond_1

    .line 2608
    iget p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    or-int/2addr p1, v4

    iput p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    or-int/2addr p1, v0

    .line 2609
    iput p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    or-int/lit16 p1, p1, 0x400

    .line 2610
    iput p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    .line 2612
    :cond_1
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v1, :cond_2

    .line 2614
    iget p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    and-int/lit16 p1, p1, -0x801

    iput p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    and-int/lit16 p1, p1, -0x1001

    .line 2615
    iput p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    .line 2617
    :cond_2
    invoke-virtual {p0}, LRuntime/MMFRuntime;->executeSystemUIVisibility()V

    return-void

    .line 2621
    :cond_3
    iget p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    or-int/2addr p1, v5

    iput p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    .line 2622
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v3, :cond_4

    .line 2623
    iget p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    .line 2624
    :cond_4
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v2, :cond_5

    .line 2626
    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget p1, p1, LApplication/CRunApp;->hdr2Options:I

    and-int/lit8 p1, p1, 0x40

    if-nez p1, :cond_5

    .line 2628
    iget p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    or-int/2addr p1, v4

    iput p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    or-int/lit16 p1, p1, 0x400

    .line 2629
    iput p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    .line 2633
    :cond_5
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v1, :cond_7

    .line 2634
    iget p1, p0, LRuntime/MMFRuntime;->immersive_mode:I

    if-nez p1, :cond_6

    .line 2635
    iget p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    or-int/lit16 p1, p1, 0x1000

    iput p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    goto :goto_0

    .line 2638
    :cond_6
    iget p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    or-int/lit16 p1, p1, 0x800

    iput p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    .line 2641
    :cond_7
    :goto_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-le p1, v1, :cond_8

    .line 2642
    iget p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    or-int/lit16 p1, p1, 0x100

    iput p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    .line 2644
    :cond_8
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v1, :cond_9

    .line 2645
    invoke-direct {p0, v0, v5}, LRuntime/MMFRuntime;->setWindowFlag(IZ)V

    .line 2647
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-lt p1, v0, :cond_9

    const/high16 p1, -0x80000000

    .line 2648
    invoke-direct {p0, p1, v5}, LRuntime/MMFRuntime;->setWindowFlag(IZ)V

    .line 2651
    :cond_9
    invoke-virtual {p0}, LRuntime/MMFRuntime;->executeSystemUIVisibility()V

    const-string p1, "hideSystemUI ..."

    .line 2652
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method public inputAssetToCacheFile(Ljava/lang/String;Ljava/io/File;)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "assetname",
            "file"
        }
    .end annotation

    const/4 v0, 0x0

    .line 407
    :try_start_0
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    .line 408
    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    const/high16 v1, 0x10000

    new-array v2, v1, [B

    .line 411
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v3, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 412
    new-instance p2, Ljava/io/BufferedOutputStream;

    invoke-direct {p2, v3, v1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    const/4 v4, 0x0

    .line 416
    :goto_0
    invoke-virtual {p1, v2, v0, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_0

    .line 417
    invoke-virtual {p2, v2, v0, v5}, Ljava/io/BufferedOutputStream;->write([BII)V

    add-int/2addr v4, v5

    goto :goto_0

    .line 421
    :cond_0
    invoke-virtual {p2}, Ljava/io/BufferedOutputStream;->flush()V

    .line 422
    invoke-virtual {p2}, Ljava/io/BufferedOutputStream;->close()V

    .line 424
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V

    .line 425
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 427
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "inputAssetToFile: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " bytes"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    .line 431
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "inputAssetToFile: FAILED: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return v0
.end method

.method public inputAssetToFile(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "assetname",
            "filename"
        }
    .end annotation

    const/4 v0, 0x0

    .line 372
    :try_start_0
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    .line 373
    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    const/high16 v1, 0x10000

    new-array v2, v1, [B

    .line 376
    invoke-virtual {p0, p2, v0}, LRuntime/MMFRuntime;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object p2

    .line 377
    new-instance v3, Ljava/io/BufferedOutputStream;

    invoke-direct {v3, p2, v1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    const/4 v4, 0x0

    .line 381
    :goto_0
    invoke-virtual {p1, v2, v0, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_0

    .line 382
    invoke-virtual {v3, v2, v0, v5}, Ljava/io/BufferedOutputStream;->write([BII)V

    add-int/2addr v4, v5

    goto :goto_0

    .line 386
    :cond_0
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->flush()V

    .line 387
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->close()V

    .line 389
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->flush()V

    .line 390
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V

    .line 392
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "inputAssetToFile: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " bytes"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    .line 396
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "inputAssetToFile: FAILED: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return v0
.end method

.method public inputStreamToFile(Ljava/io/InputStream;Ljava/lang/String;)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "input",
            "filename"
        }
    .end annotation

    const/high16 v0, 0x10000

    const/4 v1, 0x0

    :try_start_0
    new-array v2, v0, [B

    .line 341
    invoke-virtual {p0, p2, v1}, LRuntime/MMFRuntime;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object p2

    .line 342
    new-instance v3, Ljava/io/BufferedOutputStream;

    invoke-direct {v3, p2, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    const/4 v4, 0x0

    .line 346
    :goto_0
    invoke-virtual {p1, v2, v1, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_0

    .line 347
    invoke-virtual {v3, v2, v1, v5}, Ljava/io/BufferedOutputStream;->write([BII)V

    add-int/2addr v4, v5

    goto :goto_0

    .line 351
    :cond_0
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->flush()V

    .line 352
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->close()V

    .line 354
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->flush()V

    .line 355
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V

    .line 357
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "inputStreamToFile: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " bytes"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    .line 361
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "inputStreamToFile: FAILED: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return v1
.end method

.method isConnectGoogleApiClient()Z
    .locals 4

    :try_start_0
    const-string v0, "com.clickteam.special.CTSignInClient"

    .line 2832
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "isConnected"

    const/4 v2, 0x0

    .line 2834
    move-object v3, v2

    check-cast v3, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 2835
    move-object v1, v2

    check-cast v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 2836
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 2841
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isScreenXOn()Z
    .locals 7

    .line 1336
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x14

    if-lt v0, v1, :cond_3

    const-string v0, "display"

    .line 1337
    invoke-virtual {p0, v0}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    .line 1338
    invoke-virtual {v0}, Landroid/hardware/display/DisplayManager;->getDisplays()[Landroid/view/Display;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    .line 1339
    invoke-virtual {v4}, Landroid/view/Display;->getState()I

    move-result v5

    const/4 v6, 0x2

    if-eq v5, v6, :cond_1

    .line 1340
    invoke-virtual {v4}, Landroid/view/Display;->getState()I

    move-result v4

    if-nez v4, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    const/4 v0, 0x1

    return v0

    :cond_2
    return v2

    :cond_3
    const-string v0, "power"

    .line 1347
    invoke-virtual {p0, v0}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 1348
    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    return v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 6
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

    .line 1355
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    const/4 v1, 0x0

    .line 1356
    iput-boolean v1, p0, LRuntime/MMFRuntime;->disableAutoEnd:Z

    .line 1358
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    if-nez v0, :cond_0

    return-void

    .line 1365
    :cond_0
    iget v2, v0, LRunLoop/CRun;->rhNObjects:I

    if-eqz v2, :cond_3

    .line 1367
    iget v2, v0, LRunLoop/CRun;->rhNObjects:I

    .line 1369
    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 1370
    array-length v3, v0

    :goto_0
    if-ge v1, v3, :cond_3

    aget-object v4, v0, v1

    if-eqz v4, :cond_1

    .line 1371
    instance-of v5, v4, LObjects/CExtension;

    if-eqz v5, :cond_1

    .line 1372
    check-cast v4, LObjects/CExtension;

    iget-object v4, v4, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {v4, p1, p2, p3}, LExtensions/CRunExtension;->onActivityResult(IILandroid/content/Intent;)V

    :cond_1
    add-int/lit8 v2, v2, -0x1

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method public onBackPressed()V
    .locals 8

    const-string v0, "OnBackPressed() ..."

    .line 1287
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1289
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    const/4 v1, 0x0

    .line 1292
    iput-boolean v1, p0, LRuntime/MMFRuntime;->isBackPressed:Z

    if-nez v0, :cond_0

    .line 1295
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void

    .line 1299
    :cond_0
    iget v2, v0, LRunLoop/CRun;->rhNObjects:I

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    .line 1301
    iget v2, v0, LRunLoop/CRun;->rhNObjects:I

    .line 1303
    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 1304
    array-length v4, v0

    const/4 v5, 0x1

    :goto_0
    if-ge v1, v4, :cond_4

    aget-object v6, v0, v1

    if-eqz v6, :cond_1

    .line 1305
    instance-of v7, v6, LObjects/CExtension;

    if-eqz v7, :cond_1

    .line 1306
    check-cast v6, LObjects/CExtension;

    iget-object v6, v6, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {v6}, LExtensions/CRunExtension;->onBackPressed()Z

    move-result v6

    and-int/2addr v5, v6

    :cond_1
    add-int/lit8 v2, v2, -0x1

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    const/4 v5, 0x1

    .line 1314
    :cond_4
    :goto_1
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v0, v0, 0x800

    if-nez v0, :cond_5

    if-eqz v5, :cond_5

    .line 1315
    iput-boolean v3, p0, LRuntime/MMFRuntime;->isBackPressed:Z

    .line 1316
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 1317
    new-instance v1, LRuntime/MMFRuntime$6;

    invoke-direct {v1, p0}, LRuntime/MMFRuntime$6;-><init>(LRuntime/MMFRuntime;)V

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_5
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "c"
        }
    .end annotation

    .line 299
    iget v0, p1, Landroid/content/res/Configuration;->hardKeyboardHidden:I

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    .line 301
    iput-boolean v3, p0, LRuntime/MMFRuntime;->keyBoardOn:Z

    goto :goto_0

    .line 303
    :cond_0
    iget v0, p1, Landroid/content/res/Configuration;->hardKeyboardHidden:I

    if-ne v0, v2, :cond_1

    .line 305
    iput-boolean v1, p0, LRuntime/MMFRuntime;->keyBoardOn:Z

    .line 308
    :cond_1
    :goto_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 310
    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    iput p1, p0, LRuntime/MMFRuntime;->orientation:I

    .line 312
    invoke-static {}, LServices/CServices;->getActualOrientation()I

    move-result p1

    iput p1, p0, LRuntime/MMFRuntime;->devOrientation:I

    .line 313
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->keyboard:I

    if-ne p1, v2, :cond_2

    const/4 v1, 0x1

    :cond_2
    iput-boolean v1, p0, LRuntime/MMFRuntime;->bHardKey:Z

    const-string p1, "Configuration Change ..."

    .line 315
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "savedInstanceState"
        }
    .end annotation

    const-string v0, ""

    const/4 v1, 0x0

    .line 555
    iput-object v1, p0, LRuntime/MMFRuntime;->ouyareceiver:Landroid/content/BroadcastReceiver;

    .line 556
    iput-object v1, p0, LRuntime/MMFRuntime;->receiver:Landroid/content/BroadcastReceiver;

    .line 557
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v2, v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    sput-boolean v2, LRuntime/MMFRuntime;->isDebuggable:Z

    .line 558
    invoke-static {p0}, LRuntime/Log;->isEnabledReport(Landroid/content/Context;)Z

    move-result v2

    iput-boolean v2, p0, LRuntime/MMFRuntime;->enableLoggerReporting:Z

    .line 559
    sput-boolean v3, LRuntime/MMFRuntime;->FIRETV:Z

    sput-boolean v3, LRuntime/MMFRuntime;->OUYA:Z

    sput-boolean v3, LRuntime/MMFRuntime;->NEXUSTV:Z

    .line 561
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    sput-object v2, LRuntime/MMFRuntime;->packageName:Ljava/lang/String;

    .line 562
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, LRuntime/MMFRuntime;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".provider"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, LRuntime/MMFRuntime;->authProvider:Ljava/lang/String;

    .line 564
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onCreate, runtime version: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, LRuntime/MMFRuntime;->version:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 565
    invoke-static {p0}, LRuntime/Log;->AboutToStart(Landroid/content/Context;)V

    .line 569
    :try_start_0
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p0}, LRuntime/MMFRuntime;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x80

    invoke-virtual {v2, v5, v6}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iput-object v2, p0, LRuntime/MMFRuntime;->ai:Landroid/content/pm/ApplicationInfo;

    .line 570
    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v5, "SPLASH_SCREEN_FLAG"

    invoke-virtual {v2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, LRuntime/MMFRuntime;->splashFlag:I

    and-int/lit8 v5, v2, 0x1

    if-eqz v5, :cond_2

    .line 572
    iput-boolean v4, p0, LRuntime/MMFRuntime;->splashScreen:Z

    and-int/lit8 v2, v2, 0x2

    if-nez v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .line 573
    :goto_1
    iput-boolean v2, p0, LRuntime/MMFRuntime;->splashDismiss:Z

    .line 574
    iget-object v2, p0, LRuntime/MMFRuntime;->ai:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v5, "SPLASH_SCREEN_TIME"

    invoke-virtual {v2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, LRuntime/MMFRuntime;->splashTimeout:I

    .line 577
    :cond_2
    iget-object v2, p0, LRuntime/MMFRuntime;->ai:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v5, "OBB_EXPMAIN_SIZE"

    invoke-virtual {v2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    int-to-long v5, v2

    const-wide/16 v7, 0x0

    cmp-long v2, v5, v7

    if-lez v2, :cond_3

    .line 579
    iput-wide v5, p0, LRuntime/MMFRuntime;->obbMainSize:J

    .line 580
    iget-object v2, p0, LRuntime/MMFRuntime;->ai:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v9, "OBB_EXPMAIN_VERSION"

    invoke-virtual {v2, v9}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, LRuntime/MMFRuntime;->obbMainVersion:I

    .line 582
    :cond_3
    iget-object v2, p0, LRuntime/MMFRuntime;->ai:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v9, "OBB_EXPPATCH_SIZE"

    invoke-virtual {v2, v9}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    int-to-long v9, v2

    cmp-long v2, v9, v7

    if-lez v2, :cond_4

    .line 584
    iput-wide v9, p0, LRuntime/MMFRuntime;->obbPatchSize:J

    .line 585
    iget-object v2, p0, LRuntime/MMFRuntime;->ai:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v11, "OBB_EXPPATCH_VERSION"

    invoke-virtual {v2, v11}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, LRuntime/MMFRuntime;->obbPatchVersion:I

    .line 588
    :cond_4
    iget-object v2, p0, LRuntime/MMFRuntime;->ai:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v11, "ASSETS_INSTALL"

    invoke-virtual {v2, v11, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, LRuntime/MMFRuntime;->assetsAvailable:Z

    add-long/2addr v5, v9

    cmp-long v2, v5, v7

    if-nez v2, :cond_5

    .line 591
    iput-boolean v4, p0, LRuntime/MMFRuntime;->no_obb:Z

    .line 594
    :cond_5
    iget-object v2, p0, LRuntime/MMFRuntime;->ai:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v5, "GPG_EMAIL"

    invoke-virtual {v2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_6

    const/4 v2, 0x1

    goto :goto_2

    :cond_6
    const/4 v2, 0x0

    :goto_2
    sput-boolean v2, LRuntime/MMFRuntime;->GPGEmail:Z
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    const-string v2, "onCreate, Meta Data empty"

    .line 597
    invoke-static {v2}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 604
    :goto_3
    :try_start_1
    invoke-static {}, LRuntime/MMFRuntime;->checkRooted()Z

    move-result v2

    sput-boolean v2, LRuntime/MMFRuntime;->rooted:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :catchall_0
    const-string v2, "Other Problem with rooted verification"

    .line 608
    invoke-static {v2}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :goto_4
    const/4 v2, 0x4

    const/4 v5, -0x1

    .line 613
    :try_start_2
    sget-object v6, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    const-string v7, "ouya"

    .line 615
    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-string v8, "pearlyn"

    if-ne v7, v5, :cond_8

    :try_start_3
    const-string v7, "cardhu"

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    if-ne v7, v5, :cond_8

    invoke-virtual {v6, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    if-eq v7, v5, :cond_7

    goto :goto_5

    .line 655
    :cond_7
    iput-object v1, p0, LRuntime/MMFRuntime;->ouyareceiver:Landroid/content/BroadcastReceiver;

    goto :goto_6

    .line 617
    :cond_8
    :goto_5
    sput-boolean v4, LRuntime/MMFRuntime;->OUYA:Z

    .line 618
    new-instance v7, Landroid/content/IntentFilter;

    invoke-direct {v7}, Landroid/content/IntentFilter;-><init>()V

    const-string v9, "tv.ouya.intent.action.OUYA_MENU_APPEARING"

    .line 619
    invoke-virtual {v7, v9}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v9, "tv.ouya.intent.category.GAME"

    .line 620
    invoke-virtual {v7, v9}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 621
    new-instance v9, LRuntime/MMFRuntime$2;

    invoke-direct {v9, p0}, LRuntime/MMFRuntime$2;-><init>(LRuntime/MMFRuntime;)V

    iput-object v9, p0, LRuntime/MMFRuntime;->ouyareceiver:Landroid/content/BroadcastReceiver;

    .line 652
    invoke-virtual {p0, v9, v7}, LRuntime/MMFRuntime;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 659
    :goto_6
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    const-string v9, "amazon.hardware.fire_tv"

    invoke-virtual {v7, v9}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_9

    .line 661
    sput-boolean v4, LRuntime/MMFRuntime;->FIRETV:Z

    goto :goto_7

    :cond_9
    const-string v7, "uimode"

    .line 664
    invoke-virtual {p0, v7}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/app/UiModeManager;

    .line 665
    invoke-virtual {v7}, Landroid/app/UiModeManager;->getCurrentModeType()I

    move-result v7

    if-eq v7, v2, :cond_a

    const-string v7, "molly"

    .line 666
    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    if-ne v7, v5, :cond_a

    .line 667
    invoke-virtual {v6, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    if-ne v7, v5, :cond_a

    const-string v7, "foster"

    .line 668
    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-eq v6, v5, :cond_b

    :cond_a
    sget-boolean v6, LRuntime/MMFRuntime;->OUYA:Z

    if-nez v6, :cond_b

    .line 669
    sput-boolean v4, LRuntime/MMFRuntime;->NEXUSTV:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v6

    .line 675
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Error retrieving device: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 678
    :cond_b
    :goto_7
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "MMFRuntime/OUYA: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v7, LRuntime/MMFRuntime;->OUYA:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 680
    sget-boolean v6, LRuntime/MMFRuntime;->OUYA:Z

    invoke-static {v6}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v6

    const-string v7, "OUYA"

    invoke-static {v7, v6}, LRuntime/CrashReporter;->addInfo(Ljava/lang/String;Ljava/lang/String;)V

    .line 682
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v6

    iput-object v6, p0, LRuntime/MMFRuntime;->mainThread:Ljava/lang/Thread;

    .line 686
    :try_start_4
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    invoke-virtual {p0}, LRuntime/MMFRuntime;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v6

    .line 687
    iget-object v7, v6, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    sput-object v7, LRuntime/MMFRuntime;->appVersion:Ljava/lang/String;

    .line 688
    iget-object v6, v6, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    sput v6, LRuntime/MMFRuntime;->targetApi:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_8

    :catchall_2
    move-exception v6

    .line 692
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Error retrieving app version: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 694
    sput-object v0, LRuntime/MMFRuntime;->appVersion:Ljava/lang/String;

    .line 697
    :goto_8
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "appVersion: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, LRuntime/MMFRuntime;->appVersion:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 699
    invoke-static {}, LRuntime/MMFRuntime;->installCrashReporter()V

    .line 701
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "Package"

    invoke-static {v7, v6}, LRuntime/CrashReporter;->addInfo(Ljava/lang/String;Ljava/lang/String;)V

    .line 703
    sput-object p0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    .line 704
    new-instance v6, Ljava/lang/ref/WeakReference;

    invoke-direct {v6, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v6, LRuntime/MMFRuntime;->appContext:Ljava/lang/ref/WeakReference;

    .line 705
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    sput-object v6, LRuntime/MMFRuntime;->resolver:Landroid/content/ContentResolver;

    .line 707
    iput v3, p0, LRuntime/MMFRuntime;->viewportY:I

    iput v3, p0, LRuntime/MMFRuntime;->viewportX:I

    const/high16 v6, 0x3f800000    # 1.0f

    .line 708
    iput v6, p0, LRuntime/MMFRuntime;->scaleY:F

    iput v6, p0, LRuntime/MMFRuntime;->scaleX:F

    .line 710
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getPackageName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 711
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v8

    iget-object v8, v8, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "/libs"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 710
    invoke-static {v6, v7}, LRuntime/Native;->init(Ljava/lang/String;Ljava/lang/String;)V

    .line 713
    invoke-static {}, LRuntime/Native;->getABI()Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, LRuntime/MMFRuntime;->ABI:Ljava/lang/String;

    .line 714
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ABI is "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, LRuntime/MMFRuntime;->ABI:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 716
    new-instance v6, Ljava/util/LinkedList;

    invoke-direct {v6}, Ljava/util/LinkedList;-><init>()V

    sput-object v6, LRuntime/MMFRuntime;->nativeExtensions:Ljava/util/LinkedList;

    .line 717
    new-instance v6, Ljava/util/LinkedList;

    invoke-direct {v6}, Ljava/util/LinkedList;-><init>()V

    sput-object v6, LRuntime/MMFRuntime;->otherObjects:Ljava/util/LinkedList;

    .line 721
    :try_start_5
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "mmf/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, LRuntime/MMFRuntime;->ABI:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 723
    array-length v7, v6
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    const/4 v8, 0x0

    :goto_9
    const-string v9, ".so"

    if-ge v8, v7, :cond_d

    :try_start_6
    aget-object v10, v6, v8

    .line 725
    invoke-virtual {v10, v9, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "CRun"

    .line 727
    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_c

    .line 729
    sget-object v10, LRuntime/MMFRuntime;->nativeExtensions:Ljava/util/LinkedList;

    invoke-virtual {v10, v9}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 733
    :cond_c
    sget-object v10, LRuntime/MMFRuntime;->otherObjects:Ljava/util/LinkedList;

    invoke-virtual {v10, v9}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    :goto_a
    add-int/lit8 v8, v8, 0x1

    goto :goto_9

    .line 737
    :cond_d
    sget-object v0, LRuntime/MMFRuntime;->otherObjects:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 739
    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    const-string v7, "/"

    if-eqz v6, :cond_e

    .line 741
    :try_start_7
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 743
    invoke-direct {p0, v6}, LRuntime/MMFRuntime;->assetToFile(Ljava/lang/String;)V

    .line 745
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, LRuntime/MMFRuntime;->getFilesDir()Ljava/io/File;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/System;->load(Ljava/lang/String;)V

    .line 747
    invoke-virtual {p0, v6}, LRuntime/MMFRuntime;->deleteFile(Ljava/lang/String;)Z

    goto :goto_b

    .line 750
    :cond_e
    sget-object v0, LRuntime/MMFRuntime;->nativeExtensions:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 752
    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f

    .line 754
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 756
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8}, LRuntime/MMFRuntime;->assetToFile(Ljava/lang/String;)V

    .line 758
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 759
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getFilesDir()Ljava/io/File;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 758
    invoke-static {v6, v8}, LRuntime/Native;->load(Ljava/lang/String;Ljava/lang/String;)V

    .line 761
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, LRuntime/MMFRuntime;->deleteFile(Ljava/lang/String;)Z

    goto :goto_c

    .line 764
    :cond_f
    sget-object v0, LRuntime/MMFRuntime;->otherObjects:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 766
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_10

    .line 768
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, LRuntime/MMFRuntime;->deleteFile(Ljava/lang/String;)Z
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    goto :goto_d

    :catch_1
    nop

    .line 778
    :cond_10
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 780
    sget-boolean p1, LRuntime/MMFRuntime;->OUYA:Z

    if-nez p1, :cond_11

    iget-boolean p1, p0, LRuntime/MMFRuntime;->splashScreen:Z

    if-eqz p1, :cond_11

    const-string p1, "onCreate, about to splash screen "

    .line 782
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 783
    invoke-virtual {p0}, LRuntime/MMFRuntime;->showSplashScreen()V

    .line 786
    :cond_11
    invoke-static {}, LRuntime/PermissionsHelper;->getInstance()LRuntime/PermissionsHelper;

    move-result-object p1

    invoke-virtual {p1, p0}, LRuntime/PermissionsHelper;->readManifestPermissions(Landroid/app/Activity;)V

    .line 788
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x17

    if-lt p1, v0, :cond_12

    const-string p1, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {p0, p1}, LRuntime/MMFRuntime;->hasPermissionGranted(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_13

    .line 789
    :cond_12
    iput-boolean v4, p0, LRuntime/MMFRuntime;->enabled_obb:Z

    .line 791
    :cond_13
    iget p1, p0, LRuntime/MMFRuntime;->obbMainVersion:I

    if-gtz p1, :cond_14

    iget v0, p0, LRuntime/MMFRuntime;->obbPatchVersion:I

    if-lez v0, :cond_17

    .line 793
    :cond_14
    iget-wide v6, p0, LRuntime/MMFRuntime;->obbMainSize:J

    invoke-virtual {p0, v4, p1, v6, v7}, LRuntime/MMFRuntime;->expansionFileDelivered(ZIJ)Z

    move-result p1

    if-nez p1, :cond_16

    iget p1, p0, LRuntime/MMFRuntime;->obbPatchVersion:I

    iget-wide v6, p0, LRuntime/MMFRuntime;->obbPatchSize:J

    .line 794
    invoke-virtual {p0, v3, p1, v6, v7}, LRuntime/MMFRuntime;->expansionFileDelivered(ZIJ)Z

    move-result p1

    if-eqz p1, :cond_15

    goto :goto_e

    :cond_15
    const/4 p1, 0x0

    goto :goto_f

    :cond_16
    :goto_e
    const/4 p1, 0x1

    :goto_f
    iput-boolean p1, p0, LRuntime/MMFRuntime;->obbAvailable:Z

    .line 796
    :cond_17
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Obb Expansion Pack available?: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, LRuntime/MMFRuntime;->obbAvailable:Z

    const-string v6, "yes"

    const-string v7, "no"

    if-eqz v0, :cond_18

    move-object v0, v6

    goto :goto_10

    :cond_18
    move-object v0, v7

    :goto_10
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 798
    new-instance p1, LApplication/CRunApp;

    invoke-direct {p1}, LApplication/CRunApp;-><init>()V

    iput-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    .line 799
    iget-boolean v0, p0, LRuntime/MMFRuntime;->no_obb:Z

    if-nez v0, :cond_19

    iget-boolean v0, p0, LRuntime/MMFRuntime;->enabled_obb:Z

    if-eqz v0, :cond_1a

    .line 800
    :cond_19
    invoke-virtual {p1, v1}, LApplication/CRunApp;->load(Ljava/lang/String;)Z

    .line 802
    :cond_1a
    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-short p1, p1, LApplication/CRunApp;->gaFlags:S

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_1b

    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget p1, p1, LApplication/CRunApp;->hdr2Options:I

    and-int/lit8 p1, p1, 0x40

    if-eqz p1, :cond_1c

    :cond_1b
    const-string p1, "style/Theme.Fusion_actionbar"

    .line 803
    invoke-virtual {p0, p1}, LRuntime/MMFRuntime;->getResourceID(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, LRuntime/MMFRuntime;->setTheme(I)V

    .line 805
    :cond_1c
    new-instance p1, Landroid/widget/RelativeLayout;

    invoke-direct {p1, p0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, LRuntime/MMFRuntime;->container:Landroid/widget/RelativeLayout;

    .line 806
    new-instance p1, LRuntime/MainView;

    invoke-direct {p1, p0}, LRuntime/MainView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, LRuntime/MMFRuntime;->mainView:LRuntime/MainView;

    .line 808
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {p1, v5, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 809
    iget-object v0, p0, LRuntime/MMFRuntime;->container:Landroid/widget/RelativeLayout;

    iget-object v1, p0, LRuntime/MMFRuntime;->mainView:LRuntime/MainView;

    invoke-virtual {v0, v1, p1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 813
    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    invoke-virtual {p1}, LApplication/CRunApp;->createControlView()V

    .line 815
    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, p1, LApplication/CRunApp;->widthSetting:I

    iget-object v1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v1, LApplication/CRunApp;->heightSetting:I

    invoke-virtual {p1, v0, v1}, LApplication/CRunApp;->updateWindowDimensions(II)V

    .line 817
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, LRuntime/MMFRuntime;->decorView:Landroid/view/View;

    .line 818
    iput v3, p0, LRuntime/MMFRuntime;->nav_flag:I

    .line 820
    sget-boolean p1, LRuntime/MMFRuntime;->OUYA:Z

    if-nez p1, :cond_1d

    sget-boolean p1, LRuntime/MMFRuntime;->NEXUSTV:Z

    if-nez p1, :cond_1d

    sget-boolean p1, LRuntime/MMFRuntime;->FIRETV:Z

    if-nez p1, :cond_1d

    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget p1, p1, LApplication/CRunApp;->hdr2Options:I

    and-int/lit8 p1, p1, 0x40

    if-nez p1, :cond_1d

    .line 823
    iget p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    .line 824
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x10

    if-lt p1, v0, :cond_1d

    .line 825
    iget p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    or-int/2addr p1, v2

    iput p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    .line 828
    :cond_1d
    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-short p1, p1, LApplication/CRunApp;->gaFlags:S

    and-int/lit8 p1, p1, 0x2

    if-nez p1, :cond_1f

    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget p1, p1, LApplication/CRunApp;->hdr2Options:I

    and-int/lit8 p1, p1, 0x40

    if-nez p1, :cond_1e

    goto :goto_11

    .line 832
    :cond_1e
    invoke-virtual {p0, v4}, LRuntime/MMFRuntime;->toggleActionBar(Z)V

    goto :goto_12

    .line 829
    :cond_1f
    :goto_11
    invoke-virtual {p0, v3}, LRuntime/MMFRuntime;->toggleActionBar(Z)V

    .line 835
    :goto_12
    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget p1, p1, LApplication/CRunApp;->hdr2Options:I

    const/high16 v0, 0x200000

    and-int/2addr p1, v0

    if-eqz p1, :cond_20

    .line 836
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x23

    invoke-virtual {p1, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    goto :goto_13

    .line 838
    :cond_20
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x13

    invoke-virtual {p1, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 840
    :goto_13
    iget-object p1, p0, LRuntime/MMFRuntime;->container:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, p1}, LRuntime/MMFRuntime;->setContentView(Landroid/view/View;)V

    .line 842
    iget-boolean p1, p0, LRuntime/MMFRuntime;->no_obb:Z

    if-nez p1, :cond_21

    iget-boolean p1, p0, LRuntime/MMFRuntime;->enabled_obb:Z

    if-eqz p1, :cond_22

    .line 843
    :cond_21
    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    invoke-virtual {p1}, LApplication/CRunApp;->startApplication()Z

    .line 846
    :cond_22
    new-instance p1, LRuntime/MMFRuntime$IMMResult;

    invoke-direct {p1, p0}, LRuntime/MMFRuntime$IMMResult;-><init>(LRuntime/MMFRuntime;)V

    sput-object p1, LRuntime/MMFRuntime;->result:LRuntime/MMFRuntime$IMMResult;

    .line 849
    new-instance p1, LServices/FontUtils;

    invoke-direct {p1}, LServices/FontUtils;-><init>()V

    iput-object p1, p0, LRuntime/MMFRuntime;->fontUtils:LServices/FontUtils;

    .line 851
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Cloud object used: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "Extensions.CRunGPGCloud"

    invoke-direct {p0, v0}, LRuntime/MMFRuntime;->isClass(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_23

    goto :goto_14

    :cond_23
    move-object v6, v7

    :goto_14
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 853
    sget-boolean p1, LRuntime/MMFRuntime;->GPGObject:Z

    if-eqz p1, :cond_25

    .line 854
    invoke-direct {p0, v0}, LRuntime/MMFRuntime;->isClass(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_24

    .line 855
    sget-boolean p1, LRuntime/MMFRuntime;->GPGEmail:Z

    invoke-virtual {p0, v4, p1}, LRuntime/MMFRuntime;->startGoogleApiClient(ZZ)V

    goto :goto_15

    .line 857
    :cond_24
    sget-boolean p1, LRuntime/MMFRuntime;->GPGEmail:Z

    invoke-virtual {p0, v3, p1}, LRuntime/MMFRuntime;->startGoogleApiClient(ZZ)V

    :cond_25
    :goto_15
    const/16 p1, 0x5dc

    .line 860
    iput p1, p0, LRuntime/MMFRuntime;->timeBar:I

    .line 862
    iget-object p1, p0, LRuntime/MMFRuntime;->container:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->requestFocus()Z

    .line 864
    iput-boolean v4, p0, LRuntime/MMFRuntime;->created:Z

    .line 865
    iput-boolean v3, p0, LRuntime/MMFRuntime;->hideBar:Z

    .line 866
    iput-boolean v3, p0, LRuntime/MMFRuntime;->disableAutoEnd:Z

    .line 867
    iput-boolean v4, p0, LRuntime/MMFRuntime;->isScreenOn:Z

    .line 869
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " onCreated nav Flags: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, LRuntime/MMFRuntime;->nav_flag:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 870
    iget-object p1, p0, LRuntime/MMFRuntime;->decorView:Landroid/view/View;

    new-instance v0, LRuntime/MMFRuntime$3;

    invoke-direct {v0, p0}, LRuntime/MMFRuntime$3;-><init>(LRuntime/MMFRuntime;)V

    .line 871
    invoke-virtual {p1, v0}, Landroid/view/View;->setOnSystemUiVisibilityChangeListener(Landroid/view/View$OnSystemUiVisibilityChangeListener;)V

    .line 879
    invoke-virtual {p0}, LRuntime/MMFRuntime;->setDisplayUIMode()V

    .line 881
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, LRuntime/MMFRuntime$4;

    invoke-direct {v0, p0}, LRuntime/MMFRuntime$4;-><init>(LRuntime/MMFRuntime;)V

    const-wide/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "menu"
        }
    .end annotation

    .line 1737
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 1740
    sget v0, LRuntime/MMFRuntime;->targetApi:I

    const/16 v2, 0xa

    if-le v0, v2, :cond_0

    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->androidMenu:[LApplication/CRunApp$MenuEntry;

    if-eqz v0, :cond_0

    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->androidMenu:[LApplication/CRunApp$MenuEntry;

    array-length v0, v0

    if-lez v0, :cond_0

    .line 1744
    invoke-direct {p0, p1}, LRuntime/MMFRuntime;->fillOptionsMenu(Landroid/view/Menu;)Z

    .line 1745
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p1

    return p1

    :cond_0
    return v1

    .line 1751
    :cond_1
    iget v2, v0, LRunLoop/CRun;->rhNObjects:I

    if-eqz v2, :cond_5

    .line 1753
    iget v2, v0, LRunLoop/CRun;->rhNObjects:I

    .line 1754
    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    array-length v3, v0

    move v4, v2

    const/4 v2, 0x0

    :goto_0
    if-ge v1, v3, :cond_4

    aget-object v5, v0, v1

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    .line 1755
    instance-of v7, v5, LObjects/CExtension;

    if-eqz v7, :cond_2

    check-cast v5, LObjects/CExtension;

    iget-object v5, v5, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    .line 1756
    invoke-virtual {v5, p1}, LExtensions/CRunExtension;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result v5

    if-ne v5, v6, :cond_2

    if-nez v2, :cond_2

    const/4 v2, 0x1

    :cond_2
    add-int/lit8 v4, v4, -0x1

    if-nez v4, :cond_3

    goto :goto_1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    move v1, v2

    :cond_5
    if-nez v1, :cond_6

    .line 1774
    invoke-direct {p0, p1}, LRuntime/MMFRuntime;->fillOptionsMenu(Landroid/view/Menu;)Z

    .line 1775
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p1

    return p1

    :cond_6
    return v1
.end method

.method protected onDestroy()V
    .locals 2

    const-string v0, "Ending Application"

    .line 1191
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1192
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 1193
    iget-object v0, p0, LRuntime/MMFRuntime;->decorView:Landroid/view/View;

    iget-object v1, p0, LRuntime/MMFRuntime;->displaySystemUIBar:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onLowMemory()V
    .locals 1

    const-string v0, "Low memory detected ..."

    .line 1489
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1490
    invoke-super {p0}, Landroid/app/Activity;->onLowMemory()V

    return-void
.end method

.method public onMenuItemSelected(ILandroid/view/MenuItem;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "id",
            "item"
        }
    .end annotation

    .line 1784
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onMenuItemSelected(ILandroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "intent"
        }
    .end annotation

    .line 1496
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 1498
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-nez v0, :cond_0

    return-void

    .line 1503
    :cond_0
    iget v1, v0, LRunLoop/CRun;->rhNObjects:I

    if-eqz v1, :cond_3

    .line 1505
    iget v1, v0, LRunLoop/CRun;->rhNObjects:I

    .line 1507
    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 1508
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v0, v3

    if-eqz v4, :cond_1

    .line 1509
    instance-of v5, v4, LObjects/CExtension;

    if-eqz v5, :cond_1

    .line 1510
    check-cast v4, LObjects/CExtension;

    iget-object v4, v4, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {v4, p1}, LExtensions/CRunExtension;->onNewIntent(Landroid/content/Intent;)V

    add-int/lit8 v1, v1, -0x1

    :cond_1
    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "item"
        }
    .end annotation

    .line 1790
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->androidMenu:[LApplication/CRunApp$MenuEntry;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    if-eqz v4, :cond_1

    .line 1793
    iget-object v5, v4, LApplication/CRunApp$MenuEntry;->item:Landroid/view/MenuItem;

    if-ne v5, p1, :cond_0

    .line 1795
    iget-object v5, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v5, v5, LApplication/CRunApp;->androidObjects:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LExtensions/CRunAndroid;

    .line 1797
    iget-object v7, v4, LApplication/CRunApp$MenuEntry;->id:Ljava/lang/String;

    iput-object v7, v6, LExtensions/CRunAndroid;->menuItem:Ljava/lang/String;

    .line 1799
    iget-object v7, v6, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v7}, LObjects/CExtension;->getEventCount()I

    move-result v7

    iput v7, v6, LExtensions/CRunAndroid;->menuItemEvent:I

    .line 1800
    iget-object v7, v6, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    const/16 v8, 0x14

    invoke-virtual {v7, v8, v2}, LObjects/CExtension;->generateEvent(II)V

    .line 1802
    iget-object v7, v6, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v7}, LObjects/CExtension;->getEventCount()I

    move-result v7

    iput v7, v6, LExtensions/CRunAndroid;->anyMenuItemEvent:I

    .line 1803
    iget-object v6, v6, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    const/16 v7, 0x15

    invoke-virtual {v6, v7, v2}, LObjects/CExtension;->generateEvent(II)V

    goto :goto_1

    .line 1807
    :cond_0
    iget-object v4, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v4, v4, LApplication/CRunApp;->androidObjects:Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LExtensions/CRunAndroid;

    .line 1809
    iget-object v6, v5, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v6}, LObjects/CExtension;->getEventCount()I

    move-result v6

    iput v6, v5, LExtensions/CRunAndroid;->menuButtonEvent:I

    .line 1810
    iget-object v5, v5, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    const/16 v6, 0xc

    invoke-virtual {v5, v6, v2}, LObjects/CExtension;->generateEvent(II)V

    goto :goto_2

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-eqz p1, :cond_3

    .line 1817
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_3

    .line 1818
    invoke-virtual {p0}, LRuntime/MMFRuntime;->onBackPressed()V

    .line 1820
    :cond_3
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method protected onPause()V
    .locals 2

    const-string v0, "onPause"

    .line 1199
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1200
    iget-object v0, p0, LRuntime/MMFRuntime;->receiver:Landroid/content/BroadcastReceiver;

    instance-of v1, v0, Landroid/content/BroadcastReceiver;

    if-eqz v1, :cond_0

    .line 1201
    invoke-virtual {p0, v0}, LRuntime/MMFRuntime;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    const/4 v0, 0x0

    .line 1202
    iput-object v0, p0, LRuntime/MMFRuntime;->receiver:Landroid/content/BroadcastReceiver;

    .line 1204
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 1206
    invoke-virtual {p0}, LRuntime/MMFRuntime;->isScreenXOn()Z

    move-result v0

    iput-boolean v0, p0, LRuntime/MMFRuntime;->isScreenOn:Z

    const/4 v0, 0x1

    .line 1207
    iput-boolean v0, p0, LRuntime/MMFRuntime;->isOnPause:Z

    .line 1209
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    if-eqz v0, :cond_2

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, LRuntime/MMFRuntime;->isScreenOn:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, LRuntime/MMFRuntime;->disableAutoEnd:Z

    if-nez v0, :cond_2

    .line 1210
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v0, v0, 0x400

    if-nez v0, :cond_1

    iget-boolean v0, p0, LRuntime/MMFRuntime;->isBackPressed:Z

    if-eqz v0, :cond_2

    :cond_1
    const-string v0, "Requesting application to end"

    .line 1211
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1212
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    const/4 v1, -0x2

    iput-short v1, v0, LRunLoop/CRun;->rhQuit:S

    .line 1217
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Screen is: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, LRuntime/MMFRuntime;->isScreenOn:Z

    if-eqz v1, :cond_3

    const-string v1, "yes"

    goto :goto_0

    :cond_3
    const-string v1, "no"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1219
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    if-eqz v0, :cond_5

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v0, :cond_5

    iget-boolean v0, p0, LRuntime/MMFRuntime;->isBackPressed:Z

    if-nez v0, :cond_5

    iget-boolean v0, p0, LRuntime/MMFRuntime;->isScreenOn:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, LRuntime/MMFRuntime;->disableAutoEnd:Z

    if-nez v0, :cond_4

    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v0, v0, 0x400

    if-nez v0, :cond_5

    .line 1221
    :cond_4
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    invoke-virtual {v0}, LRunLoop/CRun;->pause()V

    .line 1223
    :cond_5
    invoke-virtual {p0}, LRuntime/MMFRuntime;->isScreenXOn()Z

    move-result v0

    iput-boolean v0, p0, LRuntime/MMFRuntime;->isScreenOn:Z

    return-void
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "menu"
        }
    .end annotation

    .line 1725
    iget-boolean p1, p0, LRuntime/MMFRuntime;->disableMenuBehavior:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "requestCode",
            "permissions",
            "grantResults"
        }
    .end annotation

    .line 1385
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/4 v0, 0x0

    .line 1386
    iput-boolean v0, p0, LRuntime/MMFRuntime;->disableAutoEnd:Z

    const v0, 0xbc5c88

    if-ne p1, v0, :cond_0

    const-string p1, "Starting by onrequest permission ..."

    .line 1388
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    const-string p1, "On Request "

    .line 1390
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1391
    invoke-static {}, LRuntime/PermissionsHelper;->getInstance()LRuntime/PermissionsHelper;

    move-result-object p1

    invoke-virtual {p1, p0, p2, p3}, LRuntime/PermissionsHelper;->notifyPermissionsChange(Landroid/app/Activity;[Ljava/lang/String;[I)V

    :cond_0
    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "savedInstanceState"
        }
    .end annotation

    .line 1484
    invoke-super {p0, p1}, Landroid/app/Activity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onResume()V
    .locals 5

    const-string v0, "onResume"

    .line 1231
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1233
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->keyboard:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, LRuntime/MMFRuntime;->bHardKey:Z

    .line 1235
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 1236
    iget-object v0, p0, LRuntime/MMFRuntime;->receiver:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_1

    .line 1238
    new-instance v0, LRuntime/MMFRuntime$5;

    invoke-direct {v0, p0}, LRuntime/MMFRuntime$5;-><init>(LRuntime/MMFRuntime;)V

    iput-object v0, p0, LRuntime/MMFRuntime;->receiver:Landroid/content/BroadcastReceiver;

    .line 1255
    :cond_1
    iget-object v0, p0, LRuntime/MMFRuntime;->receiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_2

    .line 1256
    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v3}, LRuntime/MMFRuntime;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    iput-object v0, p0, LRuntime/MMFRuntime;->batteryReceiver:Landroid/content/Intent;

    .line 1258
    :cond_2
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    if-eqz v0, :cond_6

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v0, :cond_6

    .line 1259
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    invoke-virtual {v0}, LRunLoop/CRun;->reinitDisplay()V

    .line 1260
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget-boolean v0, v0, LRunLoop/CRun;->bPaused:Z

    if-eqz v0, :cond_5

    .line 1261
    iget-boolean v0, p0, LRuntime/MMFRuntime;->isScreenOn:Z

    if-eqz v0, :cond_4

    .line 1262
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rh2PauseCompteur:I

    if-le v0, v2, :cond_3

    .line 1264
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget-object v3, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v3, v3, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rh4EventCount:I

    iput v3, v0, LRunLoop/CRun;->returnPausedEvent:I

    .line 1265
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    iput v2, v0, LRunLoop/CRun;->rh2PauseCompteur:I

    .line 1267
    :cond_3
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    invoke-virtual {v0}, LRunLoop/CRun;->resume()V

    goto :goto_1

    .line 1270
    :cond_4
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    invoke-virtual {v0}, LRunLoop/CRun;->resume()V

    goto :goto_1

    .line 1274
    :cond_5
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    invoke-virtual {v0}, LRunLoop/CRun;->resume()V

    .line 1278
    :goto_1
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    if-eqz v0, :cond_6

    .line 1279
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    invoke-virtual {v0}, LRuntime/ControlView;->requestLayout()V

    .line 1281
    :cond_6
    invoke-virtual {p0}, LRuntime/MMFRuntime;->isScreenXOn()Z

    move-result v0

    iput-boolean v0, p0, LRuntime/MMFRuntime;->isScreenOn:Z

    .line 1282
    iput-boolean v1, p0, LRuntime/MMFRuntime;->isOnPause:Z

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "savedInstanceState"
        }
    .end annotation

    .line 1479
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onStart()V
    .locals 6

    const-string v0, "Entering OnStart ..."

    .line 1158
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1159
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    .line 1161
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v0, :cond_2

    .line 1163
    iget v1, v0, LRunLoop/CRun;->rhNObjects:I

    if-eqz v1, :cond_2

    .line 1165
    iget v1, v0, LRunLoop/CRun;->rhNObjects:I

    .line 1167
    iget-object v0, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 1168
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    if-eqz v4, :cond_0

    .line 1169
    instance-of v5, v4, LObjects/CExtension;

    if-eqz v5, :cond_0

    .line 1170
    check-cast v4, LObjects/CExtension;

    iget-object v4, v4, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {v4}, LExtensions/CRunExtension;->onStart()V

    :cond_0
    add-int/lit8 v1, v1, -0x1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    const-string v0, "onStart"

    .line 1178
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method protected onStop()V
    .locals 1

    const-string v0, "onStop"

    .line 1184
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1185
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method

.method public removeSplashScreen()V
    .locals 1

    .line 1942
    iget-object v0, p0, LRuntime/MMFRuntime;->mSplashDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 1943
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 1944
    iput-object v0, p0, LRuntime/MMFRuntime;->mSplashDialog:Landroid/app/Dialog;

    const/4 v0, 0x0

    .line 1945
    iput-boolean v0, p0, LRuntime/MMFRuntime;->splashScreen:Z

    :cond_0
    return-void
.end method

.method public resetSystemUIVisibility()V
    .locals 2

    .line 2572
    iget-object v0, p0, LRuntime/MMFRuntime;->decorView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method public runOnRuntimeThread(Ljava/lang/Runnable;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "r"
        }
    .end annotation

    .line 1639
    iget-object v0, p0, LRuntime/MMFRuntime;->toRun:Ljava/util/Queue;

    monitor-enter v0

    .line 1641
    :try_start_0
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v1, v1, LRuntime/MMFRuntime;->toRun:Ljava/util/Queue;

    invoke-interface {v1, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 1642
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public sendBack()V
    .locals 1

    const-string v0, "MMFRuntime/sendback"

    .line 239
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 241
    invoke-virtual {p0, v0}, LRuntime/MMFRuntime;->moveTaskToBack(Z)Z

    return-void
.end method

.method public setActionBarColor(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "color"
        }
    .end annotation

    .line 2194
    :try_start_0
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    const/high16 v1, -0x1000000

    if-eqz v0, :cond_0

    .line 2197
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    or-int/2addr v1, p1

    invoke-direct {v2, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 2198
    invoke-virtual {v0, v2}, Landroid/app/ActionBar;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_0
    const v0, 0x1020016

    .line 2203
    invoke-virtual {p0, v0}, LRuntime/MMFRuntime;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2207
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2208
    instance-of v2, v0, Landroid/view/View;

    if-eqz v2, :cond_1

    .line 2210
    check-cast v0, Landroid/view/View;

    or-int/2addr v1, p1

    .line 2211
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 2215
    :cond_1
    :goto_0
    iput p1, p0, LRuntime/MMFRuntime;->colorActionBar:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 2219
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

    :goto_1
    return-void
.end method

.method public setActionBarTextColor(I)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "color"
        }
    .end annotation

    .line 2259
    :try_start_0
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "action_bar_title"

    const-string v2, "id"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/high16 v1, -0x1000000

    if-lez v0, :cond_1

    .line 2262
    invoke-virtual {p0, v0}, LRuntime/MMFRuntime;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    or-int/2addr v1, p1

    .line 2265
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 2269
    :cond_0
    new-instance v0, Landroid/text/SpannableString;

    invoke-virtual {p0}, LRuntime/MMFRuntime;->getActionBar()Landroid/app/ActionBar;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/ActionBar;->getTitle()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 2270
    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    or-int/2addr v1, p1

    invoke-direct {v2, v1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/4 v1, 0x0

    invoke-interface {v0}, Landroid/text/Spannable;->length()I

    move-result v3

    const/16 v4, 0x12

    invoke-interface {v0, v2, v1, v3, v4}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 2271
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/ActionBar;->setTitle(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_1
    const v0, 0x1020016

    .line 2277
    invoke-virtual {p0, v0}, LRuntime/MMFRuntime;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2281
    check-cast v0, Landroid/widget/TextView;

    or-int/2addr v1, p1

    .line 2282
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2285
    :cond_2
    :goto_0
    iput p1, p0, LRuntime/MMFRuntime;->colorActionText:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 2289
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

    :goto_1
    return-void
.end method

.method public setActionBarTitle(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "title"
        }
    .end annotation

    .line 2484
    :try_start_0
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2487
    invoke-virtual {v0, p1}, Landroid/app/ActionBar;->setTitle(Ljava/lang/CharSequence;)V

    .line 2488
    iget p1, p0, LRuntime/MMFRuntime;->colorActionText:I

    invoke-virtual {p0, p1}, LRuntime/MMFRuntime;->setActionBarTextColor(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2494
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

    :cond_0
    :goto_0
    return-void
.end method

.method public setDisplayHomeUp(I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "flag"
        }
    .end annotation

    .line 2411
    :try_start_0
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_6

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 2416
    invoke-virtual {v0, p1}, Landroid/app/ActionBar;->setHomeButtonEnabled(Z)V

    .line 2417
    invoke-virtual {v0, p1}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    goto :goto_2

    :cond_0
    const/4 v1, 0x0

    const/16 v2, 0x11

    const/4 v3, 0x1

    if-ne p1, v3, :cond_3

    .line 2421
    invoke-virtual {v0, v3}, Landroid/app/ActionBar;->setHomeButtonEnabled(Z)V

    .line 2422
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le p1, v2, :cond_2

    .line 2424
    iget-object p1, p0, LRuntime/MMFRuntime;->HomeActionBar:Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 2425
    invoke-direct {p0, p1}, LRuntime/MMFRuntime;->getSpecialID(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, LRuntime/MMFRuntime;->SetHomeAsUpIndicator(Landroid/app/ActionBar;Ljava/lang/Object;)V

    goto :goto_0

    .line 2427
    :cond_1
    invoke-virtual {p0, v0, v1}, LRuntime/MMFRuntime;->SetHomeAsUpIndicator(Landroid/app/ActionBar;Ljava/lang/Object;)V

    .line 2429
    :cond_2
    :goto_0
    invoke-virtual {v0, v3}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    goto :goto_2

    .line 2433
    :cond_3
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le p1, v2, :cond_5

    .line 2435
    iget-object p1, p0, LRuntime/MMFRuntime;->HomeActionBar:Ljava/lang/String;

    if-eqz p1, :cond_4

    .line 2436
    invoke-direct {p0, p1}, LRuntime/MMFRuntime;->getSpecialID(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, LRuntime/MMFRuntime;->SetHomeAsUpIndicator(Landroid/app/ActionBar;Ljava/lang/Object;)V

    goto :goto_1

    .line 2438
    :cond_4
    invoke-virtual {p0, v0, v1}, LRuntime/MMFRuntime;->SetHomeAsUpIndicator(Landroid/app/ActionBar;Ljava/lang/Object;)V

    .line 2440
    :cond_5
    :goto_1
    invoke-virtual {v0}, Landroid/app/ActionBar;->getDisplayOptions()I

    move-result p1

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_6

    .line 2441
    invoke-virtual {v0, v3}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 2449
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

    :cond_6
    :goto_2
    return-void
.end method

.method public setDisplayLogo(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "flag"
        }
    .end annotation

    .line 2358
    :try_start_0
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    if-lez p1, :cond_0

    .line 2363
    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayShowHomeEnabled(Z)V

    goto/16 :goto_2

    :cond_0
    const/4 v2, 0x1

    if-gez p1, :cond_4

    .line 2367
    iget-object p1, p0, LRuntime/MMFRuntime;->LogoActionBar:Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 2368
    invoke-direct {p0, p1}, LRuntime/MMFRuntime;->getSpecialID(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/app/ActionBar;->setLogo(I)V

    .line 2369
    :cond_1
    iget-object p1, p0, LRuntime/MMFRuntime;->IconActionBar:Ljava/lang/String;

    if-eqz p1, :cond_2

    .line 2370
    invoke-direct {p0, p1}, LRuntime/MMFRuntime;->getSpecialID(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/app/ActionBar;->setLogo(I)V

    .line 2372
    :cond_2
    iget-object p1, p0, LRuntime/MMFRuntime;->LogoActionBar:Ljava/lang/String;

    if-nez p1, :cond_3

    iget-object p1, p0, LRuntime/MMFRuntime;->IconActionBar:Ljava/lang/String;

    if-nez p1, :cond_3

    .line 2373
    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayUseLogoEnabled(Z)V

    goto :goto_0

    .line 2375
    :cond_3
    invoke-virtual {v0, v2}, Landroid/app/ActionBar;->setDisplayUseLogoEnabled(Z)V

    .line 2377
    :goto_0
    invoke-virtual {v0}, Landroid/app/ActionBar;->getDisplayOptions()I

    move-result p1

    and-int/2addr p1, v2

    if-eqz p1, :cond_8

    .line 2378
    invoke-virtual {v0, v2}, Landroid/app/ActionBar;->setDisplayShowHomeEnabled(Z)V

    goto :goto_2

    .line 2383
    :cond_4
    iget-object p1, p0, LRuntime/MMFRuntime;->LogoActionBar:Ljava/lang/String;

    if-eqz p1, :cond_5

    .line 2384
    invoke-direct {p0, p1}, LRuntime/MMFRuntime;->getSpecialID(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/app/ActionBar;->setLogo(I)V

    .line 2385
    :cond_5
    iget-object p1, p0, LRuntime/MMFRuntime;->IconActionBar:Ljava/lang/String;

    if-eqz p1, :cond_6

    .line 2386
    invoke-direct {p0, p1}, LRuntime/MMFRuntime;->getSpecialID(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/app/ActionBar;->setLogo(I)V

    .line 2388
    :cond_6
    iget-object p1, p0, LRuntime/MMFRuntime;->LogoActionBar:Ljava/lang/String;

    if-nez p1, :cond_7

    iget-object p1, p0, LRuntime/MMFRuntime;->IconActionBar:Ljava/lang/String;

    if-nez p1, :cond_7

    .line 2389
    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayUseLogoEnabled(Z)V

    goto :goto_1

    .line 2391
    :cond_7
    invoke-virtual {v0, v2}, Landroid/app/ActionBar;->setDisplayUseLogoEnabled(Z)V

    .line 2393
    :goto_1
    invoke-virtual {v0, v2}, Landroid/app/ActionBar;->setDisplayShowHomeEnabled(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 2402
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

    :cond_8
    :goto_2
    return-void
.end method

.method public setDisplayTitle(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "flag"
        }
    .end annotation

    .line 2342
    :try_start_0
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 2345
    :goto_0
    invoke-virtual {v0, p1}, Landroid/app/ActionBar;->setDisplayShowTitleEnabled(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 2350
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

    :cond_1
    :goto_1
    return-void
.end method

.method public setDisplayUIMode()V
    .locals 1

    .line 2581
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-short v0, v0, LApplication/CRunApp;->gaFlags:S

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit8 v0, v0, 0x40

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 2582
    invoke-virtual {p0, v0}, LRuntime/MMFRuntime;->hideSystemUI(I)V

    goto :goto_0

    .line 2584
    :cond_0
    invoke-virtual {p0}, LRuntime/MMFRuntime;->showSystemUI()V

    :goto_0
    return-void
.end method

.method public setFrameRate(I)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "frameRate"
        }
    .end annotation

    .line 892
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setFrameRate to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    const-wide/16 v0, 0x0

    if-eqz p1, :cond_0

    const/16 v2, 0x3e8

    .line 894
    div-int/2addr v2, p1

    int-to-long v2, v2

    goto :goto_0

    :cond_0
    move-wide v2, v0

    .line 896
    :goto_0
    iget-object p1, p0, LRuntime/MMFRuntime;->timerTask:LApplication/CRunTimerTask;

    if-eqz p1, :cond_2

    .line 898
    iget-boolean p1, p1, LApplication/CRunTimerTask;->dead:Z

    if-nez p1, :cond_1

    iget-object p1, p0, LRuntime/MMFRuntime;->timerTask:LApplication/CRunTimerTask;

    iget-wide v4, p1, LApplication/CRunTimerTask;->interval:J

    cmp-long p1, v4, v2

    if-nez p1, :cond_1

    return-void

    .line 901
    :cond_1
    iget-object p1, p0, LRuntime/MMFRuntime;->timerTask:LApplication/CRunTimerTask;

    monitor-enter p1

    .line 903
    :try_start_0
    iget-object v4, p0, LRuntime/MMFRuntime;->timerTask:LApplication/CRunTimerTask;

    const/4 v5, 0x1

    iput-boolean v5, v4, LApplication/CRunTimerTask;->dead:Z

    const/4 v4, 0x0

    .line 904
    iput-object v4, p0, LRuntime/MMFRuntime;->timerTask:LApplication/CRunTimerTask;

    .line 905
    monitor-exit p1

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_2
    :goto_1
    cmp-long p1, v2, v0

    if-eqz p1, :cond_3

    const-string p1, "Interval setting..."

    .line 910
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 911
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    .line 912
    new-instance v0, LApplication/CRunTimerTask;

    invoke-direct {v0, p1, v2, v3}, LApplication/CRunTimerTask;-><init>(Landroid/os/Handler;J)V

    iput-object v0, p0, LRuntime/MMFRuntime;->timerTask:LApplication/CRunTimerTask;

    .line 914
    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_3
    return-void
.end method

.method public setStatusBarColor(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "color"
        }
    .end annotation

    .line 2296
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    const/16 v0, 0xff

    .line 2298
    invoke-virtual {p0, p1, v0}, LRuntime/MMFRuntime;->setStatusBarColor(II)V

    :cond_0
    return-void
.end method

.method public setStatusBarColor(II)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "color",
            "alpha"
        }
    .end annotation

    .line 2305
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_1

    .line 2307
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0xff

    const/high16 v2, 0x4000000

    if-ne p2, v1, :cond_0

    .line 2309
    invoke-virtual {v0, v2}, Landroid/view/Window;->clearFlags(I)V

    goto :goto_0

    .line 2311
    :cond_0
    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    :goto_0
    const/high16 v1, -0x80000000

    .line 2313
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    .line 2314
    invoke-virtual {v0, p1}, Landroid/view/Window;->setStatusBarColor(I)V

    :cond_1
    return-void
.end method

.method public showSplashScreen()V
    .locals 6

    .line 1955
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 1961
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xc

    if-le v1, v2, :cond_0

    .line 1962
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 1963
    invoke-virtual {v0, v1}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 1964
    iget v0, v1, Landroid/graphics/Point;->x:I

    .line 1965
    iget v1, v1, Landroid/graphics/Point;->y:I

    goto :goto_0

    .line 1969
    :cond_0
    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v1

    .line 1970
    invoke-virtual {v0}, Landroid/view/Display;->getHeight()I

    move-result v0

    move v5, v1

    move v1, v0

    move v0, v5

    .line 1973
    :goto_0
    new-instance v2, Landroid/app/Dialog;

    new-instance v3, Landroid/view/ContextThemeWrapper;

    const v4, 0x103012a

    invoke-direct {v3, p0, v4}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    const-string v4, "values/splash_screen"

    invoke-virtual {p0, v4}, LRuntime/MMFRuntime;->getResourceID(Ljava/lang/String;)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v2, p0, LRuntime/MMFRuntime;->mSplashDialog:Landroid/app/Dialog;

    const/4 v3, 0x1

    .line 1974
    invoke-virtual {v2, v3}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 1975
    iget-object v2, p0, LRuntime/MMFRuntime;->mSplashDialog:Landroid/app/Dialog;

    const-string v3, "layout/fragment_splash_screen"

    invoke-virtual {p0, v3}, LRuntime/MMFRuntime;->getResourceID(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->setContentView(I)V

    .line 1976
    iget-object v2, p0, LRuntime/MMFRuntime;->mSplashDialog:Landroid/app/Dialog;

    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1977
    iget-object v2, p0, LRuntime/MMFRuntime;->mSplashDialog:Landroid/app/Dialog;

    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/16 v4, 0x11

    invoke-virtual {v2, v4}, Landroid/view/Window;->setGravity(I)V

    .line 1978
    iget-object v2, p0, LRuntime/MMFRuntime;->mSplashDialog:Landroid/app/Dialog;

    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    add-int/lit8 v0, v0, 0xa

    add-int/lit8 v1, v1, 0xa

    invoke-virtual {v2, v0, v1}, Landroid/view/Window;->setLayout(II)V

    .line 1979
    iget-object v0, p0, LRuntime/MMFRuntime;->mSplashDialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 1980
    iget-object v0, p0, LRuntime/MMFRuntime;->mSplashDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 1982
    iget-object v0, p0, LRuntime/MMFRuntime;->mSplashDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1984
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 1985
    new-instance v1, LRuntime/MMFRuntime$8;

    invoke-direct {v1, p0}, LRuntime/MMFRuntime$8;-><init>(LRuntime/MMFRuntime;)V

    iget v2, p0, LRuntime/MMFRuntime;->splashTimeout:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public showSystemUI()V
    .locals 2

    .line 2657
    iget v0, p0, LRuntime/MMFRuntime;->nav_flag:I

    and-int/lit8 v0, v0, -0x2

    iput v0, p0, LRuntime/MMFRuntime;->nav_flag:I

    .line 2658
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xe

    if-lt v0, v1, :cond_0

    .line 2659
    iget v0, p0, LRuntime/MMFRuntime;->nav_flag:I

    and-int/lit8 v0, v0, -0x3

    iput v0, p0, LRuntime/MMFRuntime;->nav_flag:I

    .line 2661
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x10

    if-lt v0, v1, :cond_2

    .line 2663
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_1

    .line 2664
    iget v0, p0, LRuntime/MMFRuntime;->nav_flag:I

    and-int/lit8 v0, v0, -0x5

    iput v0, p0, LRuntime/MMFRuntime;->nav_flag:I

    .line 2666
    :cond_1
    iget v0, p0, LRuntime/MMFRuntime;->nav_flag:I

    and-int/lit16 v0, v0, -0x201

    iput v0, p0, LRuntime/MMFRuntime;->nav_flag:I

    and-int/lit16 v0, v0, -0x401

    .line 2667
    iput v0, p0, LRuntime/MMFRuntime;->nav_flag:I

    and-int/lit16 v0, v0, -0x101

    .line 2668
    iput v0, p0, LRuntime/MMFRuntime;->nav_flag:I

    .line 2670
    :cond_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x12

    if-lt v0, v1, :cond_3

    .line 2671
    iget v0, p0, LRuntime/MMFRuntime;->nav_flag:I

    and-int/lit16 v0, v0, -0x801

    iput v0, p0, LRuntime/MMFRuntime;->nav_flag:I

    and-int/lit16 v0, v0, -0x1001

    .line 2672
    iput v0, p0, LRuntime/MMFRuntime;->nav_flag:I

    .line 2675
    :cond_3
    invoke-virtual {p0}, LRuntime/MMFRuntime;->executeSystemUIVisibility()V

    const-string v0, "showSystemUI ..."

    .line 2676
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method startGoogleApiClient(Z)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bEmail"
        }
    .end annotation

    const/4 v0, 0x2

    :try_start_0
    new-array v1, v0, [Ljava/lang/Class;

    .line 2763
    const-class v2, Landroid/app/Activity;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 2764
    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "com.clickteam.special.CTSignInClient"

    .line 2766
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 2768
    invoke-virtual {v2, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p0, v0, v3

    .line 2769
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    aput-object p1, v0, v4

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2774
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method startGoogleApiClient(ZZ)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "bCloudBased",
            "bEmail"
        }
    .end annotation

    const/4 v0, 0x3

    :try_start_0
    new-array v1, v0, [Ljava/lang/Class;

    .line 2783
    const-class v2, Landroid/app/Activity;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 2784
    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    .line 2785
    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "com.clickteam.special.CTSignInClient"

    .line 2787
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 2789
    invoke-virtual {v2, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p0, v0, v3

    .line 2790
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    aput-object p1, v0, v4

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    aput-object p1, v0, v5

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2795
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Error: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public toggleActionBar(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "showbar"
        }
    .end annotation

    const/16 v0, 0xa

    if-nez p1, :cond_0

    .line 2170
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le p1, v0, :cond_1

    .line 2171
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getActionBar()Landroid/app/ActionBar;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 2173
    invoke-virtual {p1}, Landroid/app/ActionBar;->hide()V

    .line 2174
    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-short v0, p1, LApplication/CRunApp;->gaFlags:S

    or-int/lit8 v0, v0, 0x2

    int-to-short v0, v0

    iput-short v0, p1, LApplication/CRunApp;->gaFlags:S

    goto :goto_0

    .line 2178
    :cond_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le p1, v0, :cond_1

    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget p1, p1, LApplication/CRunApp;->hdr2Options:I

    and-int/lit8 p1, p1, 0x40

    if-eqz p1, :cond_1

    .line 2179
    invoke-virtual {p0}, LRuntime/MMFRuntime;->getActionBar()Landroid/app/ActionBar;

    move-result-object p1

    if-eqz p1, :cond_1

    const/16 v0, 0x1a

    .line 2181
    invoke-virtual {p1, v0}, Landroid/app/ActionBar;->setDisplayOptions(I)V

    .line 2182
    invoke-virtual {p1}, Landroid/app/ActionBar;->show()V

    .line 2183
    iget-object p1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-short v0, p1, LApplication/CRunApp;->gaFlags:S

    and-int/lit8 v0, v0, -0x3

    int-to-short v0, v0

    iput-short v0, p1, LApplication/CRunApp;->gaFlags:S

    .line 2187
    :cond_1
    :goto_0
    invoke-virtual {p0}, LRuntime/MMFRuntime;->updateViewport()V

    return-void
.end method

.method public toggleNavigationBar(ZI)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "showBar",
            "value"
        }
    .end annotation

    .line 2681
    iget v0, p0, LRuntime/MMFRuntime;->nav_flag:I

    and-int/lit8 v0, v0, -0x2

    iput v0, p0, LRuntime/MMFRuntime;->nav_flag:I

    .line 2682
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xe

    if-lt v0, v1, :cond_0

    .line 2683
    iget v0, p0, LRuntime/MMFRuntime;->nav_flag:I

    and-int/lit8 v0, v0, -0x3

    iput v0, p0, LRuntime/MMFRuntime;->nav_flag:I

    :cond_0
    if-nez p1, :cond_2

    const/4 p1, 0x1

    if-le p2, p1, :cond_1

    .line 2686
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v1, :cond_2

    .line 2687
    iget p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    goto :goto_0

    .line 2690
    :cond_1
    iget p2, p0, LRuntime/MMFRuntime;->nav_flag:I

    or-int/2addr p1, p2

    iput p1, p0, LRuntime/MMFRuntime;->nav_flag:I

    .line 2694
    :cond_2
    :goto_0
    invoke-virtual {p0}, LRuntime/MMFRuntime;->executeSystemUIVisibility()V

    const-string p1, "toggleNavigationBar ..."

    .line 2695
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method public updateViewport()V
    .locals 7

    .line 922
    iget-boolean v0, p0, LRuntime/MMFRuntime;->created:Z

    if-eqz v0, :cond_13

    iget-boolean v0, p0, LRuntime/MMFRuntime;->isOnPause:Z

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 925
    :cond_0
    sget-object v0, LRuntime/SurfaceView;->inst:LRuntime/SurfaceView;

    if-eqz v0, :cond_1

    .line 926
    sget-object v0, LRuntime/SurfaceView;->inst:LRuntime/SurfaceView;

    invoke-virtual {v0}, LRuntime/SurfaceView;->makeCurrent()Z

    .line 928
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Thread "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " updating viewport"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 930
    sget v0, LRuntime/MainView;->currentWidth:I

    iput v0, p0, LRuntime/MMFRuntime;->currentWidth:I

    .line 931
    sget v0, LRuntime/MainView;->currentHeight:I

    iput v0, p0, LRuntime/MMFRuntime;->currentHeight:I

    .line 933
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Android.MMFRuntime updating viewport - width "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, LRuntime/MMFRuntime;->currentWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", height "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, LRuntime/MMFRuntime;->currentHeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 938
    iput v0, p0, LRuntime/MMFRuntime;->scaleY:F

    iput v0, p0, LRuntime/MMFRuntime;->scaleX:F

    .line 940
    iget-object v1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    if-eqz v1, :cond_2

    iget-object v1, v1, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v1, :cond_2

    .line 941
    iget-object v1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->run:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    invoke-virtual {v1}, LApplication/CRunFrame;->initSize()V

    .line 943
    :cond_2
    iget-object v1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v1, LApplication/CRunApp;->gaCxWin:I

    int-to-float v1, v1

    iget-object v2, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v2, v2, LApplication/CRunApp;->heightSetting:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 944
    iget v2, p0, LRuntime/MMFRuntime;->currentWidth:I

    int-to-float v3, v2

    iget v4, p0, LRuntime/MMFRuntime;->currentHeight:I

    int-to-float v5, v4

    div-float/2addr v3, v5

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v2, :cond_c

    if-eqz v4, :cond_c

    .line 948
    iget-object v2, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-short v2, v2, LApplication/CRunApp;->viewMode:S

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_2

    .line 1075
    :pswitch_0
    iput v0, p0, LRuntime/MMFRuntime;->scaleY:F

    iput v0, p0, LRuntime/MMFRuntime;->scaleX:F

    .line 1077
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCxWin:I

    int-to-float v0, v0

    iget v1, p0, LRuntime/MMFRuntime;->scaleX:F

    mul-float v0, v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, p0, LRuntime/MMFRuntime;->viewportWidth:I

    .line 1078
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCyWin:I

    int-to-float v0, v0

    iget v1, p0, LRuntime/MMFRuntime;->scaleY:F

    mul-float v0, v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, p0, LRuntime/MMFRuntime;->viewportHeight:I

    .line 1080
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-short v0, v0, LApplication/CRunApp;->viewMode:S

    const/4 v1, 0x7

    if-ne v0, v1, :cond_5

    .line 1082
    iget v0, p0, LRuntime/MMFRuntime;->viewportWidth:I

    iget v1, p0, LRuntime/MMFRuntime;->currentWidth:I

    if-lt v0, v1, :cond_3

    iget v0, p0, LRuntime/MMFRuntime;->viewportHeight:I

    iget v2, p0, LRuntime/MMFRuntime;->currentHeight:I

    if-ge v0, v2, :cond_4

    .line 1084
    :cond_3
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    int-to-float v1, v1

    iget v2, p0, LRuntime/MMFRuntime;->scaleX:F

    div-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    iput v1, v0, LApplication/CRunApp;->gaCxWin:I

    .line 1085
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, p0, LRuntime/MMFRuntime;->currentHeight:I

    int-to-float v1, v1

    iget v2, p0, LRuntime/MMFRuntime;->scaleY:F

    div-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    iput v1, v0, LApplication/CRunApp;->gaCyWin:I

    .line 1088
    :cond_4
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCxWin:I

    int-to-float v0, v0

    iget v1, p0, LRuntime/MMFRuntime;->scaleX:F

    mul-float v0, v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, p0, LRuntime/MMFRuntime;->viewportWidth:I

    .line 1089
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCyWin:I

    int-to-float v0, v0

    iget v1, p0, LRuntime/MMFRuntime;->scaleY:F

    mul-float v0, v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, p0, LRuntime/MMFRuntime;->viewportHeight:I

    .line 1092
    :cond_5
    iget v0, p0, LRuntime/MMFRuntime;->currentWidth:I

    div-int/lit8 v0, v0, 0x2

    iget v1, p0, LRuntime/MMFRuntime;->viewportWidth:I

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    iput v0, p0, LRuntime/MMFRuntime;->viewportX:I

    .line 1093
    iget v0, p0, LRuntime/MMFRuntime;->currentHeight:I

    div-int/lit8 v0, v0, 0x2

    iget v1, p0, LRuntime/MMFRuntime;->viewportHeight:I

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    iput v0, p0, LRuntime/MMFRuntime;->viewportY:I

    .line 1095
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v0, LApplication/CRunApp;->gaCxWin:I

    iget-object v2, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v2, v2, LApplication/CRunApp;->gaCyWin:I

    invoke-virtual {v0, v1, v2}, LApplication/CRunApp;->updateWindowDimensions(II)V

    goto :goto_0

    .line 1055
    :pswitch_1
    iget v0, p0, LRuntime/MMFRuntime;->currentWidth:I

    int-to-float v0, v0

    iget-object v1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v1, LApplication/CRunApp;->gaCxWin:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    iput v0, p0, LRuntime/MMFRuntime;->scaleX:F

    .line 1056
    iget v0, p0, LRuntime/MMFRuntime;->currentHeight:I

    int-to-float v0, v0

    iget-object v1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v1, LApplication/CRunApp;->gaCyWin:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    iput v0, p0, LRuntime/MMFRuntime;->scaleY:F

    .line 1058
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCxWin:I

    int-to-float v0, v0

    iget v1, p0, LRuntime/MMFRuntime;->scaleX:F

    mul-float v0, v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, p0, LRuntime/MMFRuntime;->viewportWidth:I

    .line 1059
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCyWin:I

    int-to-float v0, v0

    iget v1, p0, LRuntime/MMFRuntime;->scaleY:F

    mul-float v0, v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, p0, LRuntime/MMFRuntime;->viewportHeight:I

    .line 1061
    iget v1, p0, LRuntime/MMFRuntime;->currentWidth:I

    div-int/lit8 v1, v1, 0x2

    iget v2, p0, LRuntime/MMFRuntime;->viewportWidth:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iput v1, p0, LRuntime/MMFRuntime;->viewportX:I

    .line 1062
    iget v1, p0, LRuntime/MMFRuntime;->currentHeight:I

    div-int/lit8 v1, v1, 0x2

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v1, v0

    iput v1, p0, LRuntime/MMFRuntime;->viewportY:I

    .line 1064
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v0, LApplication/CRunApp;->gaCxWin:I

    iget-object v2, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v2, v2, LApplication/CRunApp;->gaCyWin:I

    invoke-virtual {v0, v1, v2}, LApplication/CRunApp;->updateWindowDimensions(II)V

    :goto_0
    const/4 v5, 0x1

    goto/16 :goto_2

    :pswitch_2
    cmpg-float v0, v1, v3

    if-gez v0, :cond_6

    .line 1030
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v0, LApplication/CRunApp;->gaCxWin:I

    int-to-float v1, v1

    div-float/2addr v1, v3

    float-to-int v1, v1

    iput v1, v0, LApplication/CRunApp;->gaCyWin:I

    goto :goto_1

    .line 1032
    :cond_6
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v0, LApplication/CRunApp;->gaCyWin:I

    int-to-float v1, v1

    mul-float v1, v1, v3

    float-to-int v1, v1

    iput v1, v0, LApplication/CRunApp;->gaCxWin:I

    .line 1034
    :goto_1
    iget v0, p0, LRuntime/MMFRuntime;->currentWidth:I

    int-to-float v0, v0

    iget-object v1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v1, LApplication/CRunApp;->gaCxWin:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget v1, p0, LRuntime/MMFRuntime;->currentHeight:I

    int-to-float v1, v1

    iget-object v2, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v2, v2, LApplication/CRunApp;->gaCyWin:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, LRuntime/MMFRuntime;->scaleY:F

    iput v0, p0, LRuntime/MMFRuntime;->scaleX:F

    .line 1039
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCxWin:I

    int-to-float v0, v0

    iget v1, p0, LRuntime/MMFRuntime;->scaleX:F

    mul-float v0, v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, p0, LRuntime/MMFRuntime;->viewportWidth:I

    .line 1040
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCyWin:I

    int-to-float v0, v0

    iget v1, p0, LRuntime/MMFRuntime;->scaleY:F

    mul-float v0, v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, p0, LRuntime/MMFRuntime;->viewportHeight:I

    .line 1042
    iget v1, p0, LRuntime/MMFRuntime;->currentWidth:I

    div-int/lit8 v1, v1, 0x2

    iget v2, p0, LRuntime/MMFRuntime;->viewportWidth:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iput v1, p0, LRuntime/MMFRuntime;->viewportX:I

    .line 1043
    iget v1, p0, LRuntime/MMFRuntime;->currentHeight:I

    div-int/lit8 v1, v1, 0x2

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v1, v0

    iput v1, p0, LRuntime/MMFRuntime;->viewportY:I

    .line 1045
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v0, LApplication/CRunApp;->gaCxWin:I

    iget-object v2, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v2, v2, LApplication/CRunApp;->gaCyWin:I

    invoke-virtual {v0, v1, v2}, LApplication/CRunApp;->updateWindowDimensions(II)V

    goto :goto_0

    .line 1001
    :pswitch_3
    iget v0, p0, LRuntime/MMFRuntime;->currentWidth:I

    int-to-float v0, v0

    iget-object v1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v1, LApplication/CRunApp;->gaCxWin:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget v1, p0, LRuntime/MMFRuntime;->currentHeight:I

    int-to-float v1, v1

    iget-object v2, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v2, v2, LApplication/CRunApp;->gaCyWin:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, LRuntime/MMFRuntime;->scaleY:F

    iput v0, p0, LRuntime/MMFRuntime;->scaleX:F

    .line 1004
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCxWin:I

    int-to-float v0, v0

    iget v1, p0, LRuntime/MMFRuntime;->scaleX:F

    mul-float v0, v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, p0, LRuntime/MMFRuntime;->viewportWidth:I

    .line 1005
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCyWin:I

    int-to-float v0, v0

    iget v1, p0, LRuntime/MMFRuntime;->scaleY:F

    mul-float v0, v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, p0, LRuntime/MMFRuntime;->viewportHeight:I

    .line 1007
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-short v0, v0, LApplication/CRunApp;->viewMode:S

    const/4 v1, 0x3

    if-ne v0, v1, :cond_9

    .line 1008
    iget v0, p0, LRuntime/MMFRuntime;->viewportWidth:I

    iget v1, p0, LRuntime/MMFRuntime;->currentWidth:I

    if-ge v0, v1, :cond_7

    .line 1009
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    int-to-float v1, v1

    iget v2, p0, LRuntime/MMFRuntime;->scaleX:F

    div-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    iput v1, v0, LApplication/CRunApp;->gaCxWin:I

    .line 1011
    :cond_7
    iget v0, p0, LRuntime/MMFRuntime;->viewportHeight:I

    iget v1, p0, LRuntime/MMFRuntime;->currentHeight:I

    if-ge v0, v1, :cond_8

    .line 1012
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    int-to-float v1, v1

    iget v2, p0, LRuntime/MMFRuntime;->scaleY:F

    div-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    iput v1, v0, LApplication/CRunApp;->gaCyWin:I

    .line 1014
    :cond_8
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCxWin:I

    int-to-float v0, v0

    iget v1, p0, LRuntime/MMFRuntime;->scaleX:F

    mul-float v0, v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, p0, LRuntime/MMFRuntime;->viewportWidth:I

    .line 1015
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCyWin:I

    int-to-float v0, v0

    iget v1, p0, LRuntime/MMFRuntime;->scaleY:F

    mul-float v0, v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, p0, LRuntime/MMFRuntime;->viewportHeight:I

    .line 1018
    :cond_9
    iget v0, p0, LRuntime/MMFRuntime;->currentWidth:I

    div-int/lit8 v0, v0, 0x2

    iget v1, p0, LRuntime/MMFRuntime;->viewportWidth:I

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    iput v0, p0, LRuntime/MMFRuntime;->viewportX:I

    .line 1019
    iget v0, p0, LRuntime/MMFRuntime;->currentHeight:I

    div-int/lit8 v0, v0, 0x2

    iget v1, p0, LRuntime/MMFRuntime;->viewportHeight:I

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    iput v0, p0, LRuntime/MMFRuntime;->viewportY:I

    .line 1021
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v0, LApplication/CRunApp;->gaCxWin:I

    iget-object v2, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v2, v2, LApplication/CRunApp;->gaCyWin:I

    invoke-virtual {v0, v1, v2}, LApplication/CRunApp;->updateWindowDimensions(II)V

    goto/16 :goto_0

    .line 954
    :pswitch_4
    iget v0, p0, LRuntime/MMFRuntime;->currentWidth:I

    iput v0, p0, LRuntime/MMFRuntime;->viewportWidth:I

    .line 955
    iget v0, p0, LRuntime/MMFRuntime;->currentHeight:I

    iput v0, p0, LRuntime/MMFRuntime;->viewportHeight:I

    .line 957
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    if-eqz v0, :cond_b

    .line 958
    iget v0, p0, LRuntime/MMFRuntime;->viewportWidth:I

    iget-object v1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->leWidth:I

    if-le v0, v1, :cond_a

    .line 959
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->leWidth:I

    iput v0, p0, LRuntime/MMFRuntime;->viewportWidth:I

    .line 961
    :cond_a
    iget v0, p0, LRuntime/MMFRuntime;->viewportHeight:I

    iget-object v1, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->leHeight:I

    if-le v0, v1, :cond_b

    .line 962
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->leHeight:I

    iput v0, p0, LRuntime/MMFRuntime;->viewportHeight:I

    .line 966
    :cond_b
    iget v0, p0, LRuntime/MMFRuntime;->currentWidth:I

    div-int/lit8 v0, v0, 0x2

    iget v1, p0, LRuntime/MMFRuntime;->viewportWidth:I

    div-int/lit8 v2, v1, 0x2

    sub-int/2addr v0, v2

    iput v0, p0, LRuntime/MMFRuntime;->viewportX:I

    .line 967
    iget v0, p0, LRuntime/MMFRuntime;->currentHeight:I

    div-int/lit8 v0, v0, 0x2

    iget v2, p0, LRuntime/MMFRuntime;->viewportHeight:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v0, v2

    iput v0, p0, LRuntime/MMFRuntime;->viewportY:I

    .line 969
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iput v1, v0, LApplication/CRunApp;->gaCxWin:I

    .line 970
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, p0, LRuntime/MMFRuntime;->viewportHeight:I

    iput v1, v0, LApplication/CRunApp;->gaCyWin:I

    .line 972
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, p0, LRuntime/MMFRuntime;->viewportWidth:I

    iget v2, p0, LRuntime/MMFRuntime;->viewportHeight:I

    invoke-virtual {v0, v1, v2}, LApplication/CRunApp;->updateWindowDimensions(II)V

    goto :goto_2

    .line 982
    :pswitch_5
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCxWin:I

    iput v0, p0, LRuntime/MMFRuntime;->viewportWidth:I

    .line 983
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCyWin:I

    iput v0, p0, LRuntime/MMFRuntime;->viewportHeight:I

    .line 985
    iget v1, p0, LRuntime/MMFRuntime;->currentWidth:I

    div-int/lit8 v1, v1, 0x2

    iget v2, p0, LRuntime/MMFRuntime;->viewportWidth:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iput v1, p0, LRuntime/MMFRuntime;->viewportX:I

    .line 986
    iget v1, p0, LRuntime/MMFRuntime;->currentHeight:I

    div-int/lit8 v1, v1, 0x2

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v1, v0

    iput v1, p0, LRuntime/MMFRuntime;->viewportY:I

    .line 988
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v0, LApplication/CRunApp;->gaCxWin:I

    iget-object v2, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v2, v2, LApplication/CRunApp;->gaCyWin:I

    invoke-virtual {v0, v1, v2}, LApplication/CRunApp;->updateWindowDimensions(II)V

    .line 1104
    :cond_c
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "uV: initialUpdateDone "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, LRuntime/MMFRuntime;->initialUpdateDone:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", GLRenderer is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1106
    iget-boolean v0, p0, LRuntime/MMFRuntime;->initialUpdateDone:Z

    if-nez v0, :cond_d

    .line 1108
    iput-boolean v6, p0, LRuntime/MMFRuntime;->initialUpdateDone:Z

    .line 1112
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    invoke-virtual {v0, v6}, LApplication/CRunApp;->setSurfaceEnabled(Z)V

    goto/16 :goto_3

    .line 1116
    :cond_d
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    if-eqz v0, :cond_e

    const-string v0, "Setting renderer limits..."

    .line 1118
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1120
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v0, LRuntime/MMFRuntime;->viewportX:I

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCxWin:I

    add-int/2addr v1, v0

    sput v1, LOpenGL/GLRenderer;->limitX:I

    .line 1121
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    sget v1, LOpenGL/GLRenderer;->limitX:I

    invoke-virtual {v0, v1}, LOpenGL/GLRenderer;->setLimitX(I)V

    .line 1123
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v0, LRuntime/MMFRuntime;->viewportY:I

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCyWin:I

    add-int/2addr v1, v0

    sput v1, LOpenGL/GLRenderer;->limitY:I

    .line 1124
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    sget v1, LOpenGL/GLRenderer;->limitY:I

    invoke-virtual {v0, v1}, LOpenGL/GLRenderer;->setLimitY(I)V

    .line 1126
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v0, v5}, LOpenGL/GLRenderer;->updateViewport(Z)V

    .line 1129
    :cond_e
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    if-eqz v0, :cond_13

    .line 1133
    iget-object v0, v0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    if-eqz v0, :cond_f

    .line 1134
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    invoke-virtual {v0}, LApplication/CRunFrame;->updateSize()V

    .line 1138
    :cond_f
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    if-eqz v0, :cond_10

    .line 1139
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    invoke-virtual {v0}, LRuntime/ControlView;->invalidate()V

    .line 1141
    :cond_10
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v0, :cond_11

    .line 1142
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    const/16 v1, 0x84

    invoke-virtual {v0, v1}, LRunLoop/CRun;->redrawLevel(I)V

    .line 1144
    :cond_11
    iget-boolean v0, p0, LRuntime/MMFRuntime;->splashScreen:Z

    if-eqz v0, :cond_12

    iget-boolean v0, p0, LRuntime/MMFRuntime;->splashDismiss:Z

    if-eqz v0, :cond_12

    .line 1145
    invoke-virtual {p0}, LRuntime/MMFRuntime;->removeSplashScreen()V

    .line 1148
    :cond_12
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz v0, :cond_13

    .line 1149
    iget-object v0, p0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    invoke-virtual {v0}, LRunLoop/CRun;->updateBckgEffectTexture()V

    :cond_13
    :goto_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
