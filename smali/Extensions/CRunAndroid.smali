.class public LExtensions/CRunAndroid;
.super LExtensions/CRunExtension;
.source "CRunAndroid.java"


# instance fields
.field private IsControllerDPAD:Z

.field private IsControllerGamepad:Z

.field private IsControllerJoystick:Z

.field public anyIntentEvent:I

.field public anyMenuItemEvent:I

.field public asyncLoadCompleteEvent:I

.field public asyncLoadFailedEvent:I

.field public backButtonEvent:I

.field private controllerQty:I

.field deviceID:Ljava/lang/String;

.field private enabled_account:Z

.field private enabled_read:Z

.field private expression_request:Z

.field google_email:Ljava/lang/String;

.field private inputDevListener:Landroid/hardware/input/InputManager$InputDeviceListener;

.field private inputManager:Landroid/hardware/input/InputManager;

.field public intentEvent:I

.field intentIn:Landroid/content/Intent;

.field intentOut:Landroid/content/Intent;

.field intentsIn:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/content/BroadcastReceiver;",
            ">;"
        }
    .end annotation
.end field

.field private keyguardManager:Landroid/app/KeyguardManager;

.field private lastId:I

.field public lastKeyPressed:I

.field private lock:Landroid/app/KeyguardManager$KeyguardLock;

.field logTag:Ljava/lang/String;

.field public menuButtonEvent:I

.field public menuItem:Ljava/lang/String;

.field public menuItemEvent:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 80
    invoke-direct {p0}, LExtensions/CRunExtension;-><init>()V

    const-string v0, ""

    .line 82
    iput-object v0, p0, LExtensions/CRunAndroid;->deviceID:Ljava/lang/String;

    .line 85
    iput-object v0, p0, LExtensions/CRunAndroid;->google_email:Ljava/lang/String;

    const/4 v0, 0x0

    .line 89
    iput-object v0, p0, LExtensions/CRunAndroid;->keyguardManager:Landroid/app/KeyguardManager;

    .line 90
    iput-object v0, p0, LExtensions/CRunAndroid;->lock:Landroid/app/KeyguardManager$KeyguardLock;

    const/4 v0, 0x0

    .line 103
    iput v0, p0, LExtensions/CRunAndroid;->controllerQty:I

    .line 109
    new-instance v0, LExtensions/CRunAndroid$1;

    invoke-direct {v0, p0}, LExtensions/CRunAndroid$1;-><init>(LExtensions/CRunAndroid;)V

    iput-object v0, p0, LExtensions/CRunAndroid;->inputDevListener:Landroid/hardware/input/InputManager$InputDeviceListener;

    const/4 v0, -0x1

    .line 281
    iput v0, p0, LExtensions/CRunAndroid;->menuButtonEvent:I

    .line 282
    iput v0, p0, LExtensions/CRunAndroid;->backButtonEvent:I

    .line 283
    iput v0, p0, LExtensions/CRunAndroid;->intentEvent:I

    .line 284
    iput v0, p0, LExtensions/CRunAndroid;->anyIntentEvent:I

    .line 286
    iput v0, p0, LExtensions/CRunAndroid;->menuItemEvent:I

    .line 287
    iput v0, p0, LExtensions/CRunAndroid;->anyMenuItemEvent:I

    .line 290
    iput v0, p0, LExtensions/CRunAndroid;->asyncLoadCompleteEvent:I

    .line 291
    iput v0, p0, LExtensions/CRunAndroid;->asyncLoadFailedEvent:I

    return-void
.end method

.method private CaptureFromScreen(Ljava/lang/String;IIII)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "filename",
            "x",
            "y",
            "w",
            "h"
        }
    .end annotation

    .line 1429
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/4 v1, 0x1

    .line 1430
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1433
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v2, v2, LRuntime/MMFRuntime;->mainView:LRuntime/MainView;

    .line 1434
    invoke-virtual {v2, v1}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    .line 1435
    invoke-virtual {v2}, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-static {v3}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v3

    const/4 v4, 0x0

    .line 1436
    invoke-virtual {v2, v4}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    const/4 v2, -0x1

    if-ne p4, v2, :cond_0

    .line 1439
    sget-object p4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p4, p4, LRuntime/MMFRuntime;->currentWidth:I

    sget-object v4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v4, v4, LRuntime/MMFRuntime;->viewportX:I

    mul-int/lit8 v4, v4, 0x2

    sub-int/2addr p4, v4

    int-to-float p4, p4

    sget-object v4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v4, v4, LRuntime/MMFRuntime;->scaleX:F

    div-float/2addr p4, v4

    float-to-int p4, p4

    :cond_0
    if-ne p5, v2, :cond_1

    .line 1441
    sget-object p5, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p5, p5, LRuntime/MMFRuntime;->currentHeight:I

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, v2, LRuntime/MMFRuntime;->viewportY:I

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr p5, v2

    int-to-float p5, p5

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, v2, LRuntime/MMFRuntime;->scaleY:F

    div-float/2addr p5, v2

    float-to-int p5, p5

    .line 1444
    :cond_1
    sget-object v2, LRuntime/SurfaceView;->inst:LRuntime/SurfaceView;

    invoke-virtual {v2, p2, p3, p4, p5}, LRuntime/SurfaceView;->drawBitmap(IIII)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 1447
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p4

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p5

    invoke-static {p3, p4, p5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p3

    .line 1449
    new-instance p4, Landroid/graphics/Canvas;

    invoke-direct {p4, p3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 p5, 0x0

    .line 1451
    invoke-virtual {p4, p2, p5, p5, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1452
    invoke-virtual {p4, v3, p5, p5, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    const-string p4, "\\."

    .line 1454
    invoke-virtual {p1, p4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p4

    .line 1455
    array-length p5, p4

    sub-int/2addr p5, v1

    aget-object p4, p4, p5

    if-nez p4, :cond_2

    .line 1458
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".jpg"

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1459
    :cond_2
    sget-object p5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p4, p5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p4

    const-string p5, "png"

    invoke-virtual {p4, p5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 1462
    :goto_0
    new-instance p4, Ljava/io/File;

    invoke-direct {p4, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1466
    :try_start_0
    sget-object p4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {p4, p3, p1}, LServices/CServices;->saveImage(Landroid/content/Context;Landroid/graphics/Bitmap;Ljava/lang/String;)V

    .line 1467
    invoke-direct {p0, p1}, LExtensions/CRunAndroid;->galleryAddPic(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 1469
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 1472
    :goto_1
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    .line 1473
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 1475
    invoke-virtual {p3}, Landroid/graphics/Bitmap;->recycle()V

    return-void
.end method

.method private CheckForInputDevices(II)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "id",
            "mode"
        }
    .end annotation

    .line 1505
    invoke-static {}, Landroid/view/InputDevice;->getDeviceIds()[I

    move-result-object p1

    .line 1507
    array-length p2, p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v1, p2, :cond_5

    aget v5, p1, v1

    .line 1508
    invoke-static {v5}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v5

    .line 1509
    invoke-virtual {v5}, Landroid/view/InputDevice;->isVirtual()Z

    move-result v6

    if-eqz v6, :cond_0

    goto/16 :goto_1

    .line 1512
    :cond_0
    invoke-virtual {v5}, Landroid/view/InputDevice;->getName()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    .line 1513
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "name: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " hasSources: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Landroid/view/InputDevice;->getSources()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "MMFRuntime"

    invoke-static {v8, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const-string v7, "roller"

    .line 1514
    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1

    const-string v7, "pad"

    .line 1515
    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1

    const-string v7, "joystick"

    .line 1516
    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1

    const-string v7, "virtual"

    .line 1517
    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1

    const-string v7, "razer"

    .line 1518
    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1

    const-string v7, "nintendo"

    .line 1519
    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 1521
    :cond_1
    invoke-virtual {v5}, Landroid/view/InputDevice;->getSources()I

    move-result v5

    and-int/lit16 v6, v5, 0x401

    const/16 v7, 0x401

    if-ne v6, v7, :cond_2

    add-int/lit8 v2, v2, 0x1

    :cond_2
    const v6, 0x1000010

    and-int v7, v5, v6

    if-ne v7, v6, :cond_3

    add-int/lit8 v3, v3, 0x1

    :cond_3
    and-int/lit16 v5, v5, 0x201

    const/16 v6, 0x201

    if-ne v5, v6, :cond_4

    add-int/lit8 v4, v4, 0x1

    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_5
    const/4 p1, 0x1

    if-lez v2, :cond_6

    const/4 p2, 0x1

    goto :goto_2

    :cond_6
    const/4 p2, 0x0

    .line 1535
    :goto_2
    iput-boolean p2, p0, LExtensions/CRunAndroid;->IsControllerGamepad:Z

    if-lez v3, :cond_7

    const/4 p2, 0x1

    goto :goto_3

    :cond_7
    const/4 p2, 0x0

    .line 1536
    :goto_3
    iput-boolean p2, p0, LExtensions/CRunAndroid;->IsControllerJoystick:Z

    if-lez v4, :cond_8

    const/4 v0, 0x1

    .line 1537
    :cond_8
    iput-boolean v0, p0, LExtensions/CRunAndroid;->IsControllerDPAD:Z

    .line 1538
    sget-boolean p2, LRuntime/MMFRuntime;->FIRETV:Z

    if-nez p2, :cond_a

    sget-boolean p2, LRuntime/MMFRuntime;->OUYA:Z

    if-nez p2, :cond_a

    sget-boolean p2, LRuntime/MMFRuntime;->NEXUSTV:Z

    if-nez p2, :cond_a

    iget-boolean p2, p0, LExtensions/CRunAndroid;->IsControllerJoystick:Z

    if-nez p2, :cond_9

    if-nez p2, :cond_9

    iget-boolean p2, p0, LExtensions/CRunAndroid;->IsControllerDPAD:Z

    if-eqz p2, :cond_a

    .line 1540
    :cond_9
    sput-boolean p1, LRuntime/MMFRuntime;->NEXUSTV:Z

    .line 1541
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {p1}, LExtensions/CRunNEXUSTV;->init(Landroid/content/Context;)V

    :cond_a
    return-void
.end method

.method static synthetic access$000(LExtensions/CRunAndroid;II)V
    .locals 0

    .line 80
    invoke-direct {p0, p1, p2}, LExtensions/CRunAndroid;->CheckForInputDevices(II)V

    return-void
.end method

.method static synthetic access$100(LExtensions/CRunAndroid;)V
    .locals 0

    .line 80
    invoke-direct {p0}, LExtensions/CRunAndroid;->getPhoneID()V

    return-void
.end method

.method static synthetic access$200(LExtensions/CRunAndroid;)V
    .locals 0

    .line 80
    invoke-direct {p0}, LExtensions/CRunAndroid;->getAccountEmail()V

    return-void
.end method

.method static synthetic access$300(LExtensions/CRunAndroid;Ljava/lang/String;IIII)V
    .locals 0

    .line 80
    invoke-direct/range {p0 .. p5}, LExtensions/CRunAndroid;->CaptureFromScreen(Ljava/lang/String;IIII)V

    return-void
.end method

.method static synthetic access$402(LExtensions/CRunAndroid;I)I
    .locals 0

    .line 80
    iput p1, p0, LExtensions/CRunAndroid;->lastId:I

    return p1
.end method

.method private galleryAddPic(Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 513
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MEDIA_SCANNER_SCAN_FILE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 514
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 516
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-ge p1, v2, :cond_0

    .line 517
    invoke-static {v1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    goto :goto_0

    .line 520
    :cond_0
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p1}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 521
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 522
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".provider"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 521
    invoke-static {p1, v2, v1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 525
    :goto_0
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/4 p1, 0x1

    .line 526
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 527
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private getAccount(Landroid/accounts/AccountManager;)Landroid/accounts/Account;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "accountManager"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 1184
    iget-boolean v0, p0, LExtensions/CRunAndroid;->enabled_account:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v0, "AndroidRuntime"

    const-string v2, "permission granted for accounts"

    .line 1187
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "com.google"

    .line 1188
    invoke-virtual {p1, v0}, Landroid/accounts/AccountManager;->getAccountsByType(Ljava/lang/String;)[Landroid/accounts/Account;

    move-result-object p1

    .line 1189
    array-length v0, p1

    if-lez v0, :cond_0

    const/4 v0, 0x0

    .line 1191
    aget-object v1, p1, v0

    :cond_0
    return-object v1
.end method

.method private getAccountEmail()V
    .locals 1

    const/4 v0, 0x1

    .line 271
    iput-boolean v0, p0, LExtensions/CRunAndroid;->enabled_account:Z

    .line 272
    invoke-direct {p0}, LExtensions/CRunAndroid;->getEmail()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunAndroid;->google_email:Ljava/lang/String;

    return-void
.end method

.method private getEmail()Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    .line 1169
    :try_start_0
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/accounts/AccountManager;->get(Landroid/content/Context;)Landroid/accounts/AccountManager;

    move-result-object v1

    .line 1170
    invoke-direct {p0, v1}, LExtensions/CRunAndroid;->getAccount(Landroid/accounts/AccountManager;)Landroid/accounts/Account;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1173
    iget-object v0, v1, Landroid/accounts/Account;->name:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    :cond_0
    :goto_0
    if-nez v0, :cond_1

    const-string v0, ""

    :cond_1
    return-object v0
.end method

.method private static getManufacturerSerialNumber()Ljava/lang/String;
    .locals 7

    :try_start_0
    const-string v0, "android.os.SystemProperties"

    .line 1157
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "get"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    .line 1158
    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Ljava/lang/String;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "ril.serialnumber"

    aput-object v3, v2, v5

    const-string v3, "unknown"

    aput-object v3, v2, v6

    .line 1159
    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method private getPhoneID()V
    .locals 1

    const/4 v0, 0x1

    .line 265
    iput-boolean v0, p0, LExtensions/CRunAndroid;->enabled_read:Z

    .line 266
    invoke-direct {p0}, LExtensions/CRunAndroid;->getThisPhoneId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunAndroid;->deviceID:Ljava/lang/String;

    return-void
.end method

.method private getThisPhoneId()Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    .line 1483
    :try_start_0
    invoke-virtual {p0}, LExtensions/CRunAndroid;->getTelephonyManager()Landroid/telephony/TelephonyManager;

    move-result-object v1

    .line 1484
    iget-boolean v2, p0, LExtensions/CRunAndroid;->enabled_read:Z

    if-eqz v2, :cond_1

    if-eqz v1, :cond_1

    .line 1485
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_0

    .line 1486
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getImei()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 1488
    :cond_0
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 1493
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MMFRuntime"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    if-nez v0, :cond_2

    const-string v0, ""

    :cond_2
    return-object v0
.end method

.method private static isOnWIFI()Z
    .locals 5

    .line 488
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 492
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    const/4 v4, 0x1

    if-ge v2, v3, :cond_1

    .line 495
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    .line 496
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v0

    if-ne v0, v4, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    .line 501
    :cond_1
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 503
    invoke-virtual {v0, v4}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    return v0

    :cond_2
    return v1
.end method


# virtual methods
.method public action(ILActions/CActExtension;)V
    .locals 14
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

    move-object v8, p0

    move-object/from16 v0, p2

    const-string v1, "ALARM_RECEIVE"

    const-string v2, "keyguard"

    const-string v3, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v4, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v5, "Error starting intent: "

    const-string v6, "MMFRuntime"

    const/4 v7, -0x1

    const/4 v9, 0x2

    const-string v10, "android.permission.DISABLE_KEYGUARD"

    const/4 v11, 0x0

    const/4 v12, 0x1

    const/4 v13, 0x0

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_9

    .line 1071
    :pswitch_0
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v1, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v1

    .line 1072
    iget-object v2, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v2, v12}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v0

    const-string v2, "\\|"

    .line 1073
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1074
    array-length v2, v1

    if-lez v2, :cond_19

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v2, v1}, LRuntime/MMFRuntime;->hasManifestPermissions([Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 1076
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v3, LExtensions/CRunAndroid$15;

    invoke-direct {v3, p0, v0}, LExtensions/CRunAndroid$15;-><init>(LExtensions/CRunAndroid;I)V

    invoke-virtual {v2, v1, v3}, LRuntime/MMFRuntime;->askForPermission([Ljava/lang/String;LRuntime/PermissionsResultAction;)V

    goto/16 :goto_9

    .line 1066
    :pswitch_1
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getManagerStoragePermission()V

    goto/16 :goto_9

    .line 1047
    :pswitch_2
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v1, v13}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v0

    .line 1048
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x13

    if-lt v1, v2, :cond_19

    .line 1049
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v2, LExtensions/CRunAndroid$14;

    invoke-direct {v2, p0, v0}, LExtensions/CRunAndroid$14;-><init>(LExtensions/CRunAndroid;I)V

    invoke-virtual {v1, v2}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    goto/16 :goto_9

    .line 1043
    :pswitch_3
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iput-boolean v13, v0, LRuntime/MMFRuntime;->disableMenuBehavior:Z

    goto/16 :goto_9

    .line 1039
    :pswitch_4
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iput-boolean v12, v0, LRuntime/MMFRuntime;->disableMenuBehavior:Z

    goto/16 :goto_9

    .line 1031
    :pswitch_5
    iput-boolean v13, v8, LExtensions/CRunAndroid;->IsControllerGamepad:Z

    .line 1032
    iput-boolean v13, v8, LExtensions/CRunAndroid;->IsControllerJoystick:Z

    .line 1033
    iput-boolean v13, v8, LExtensions/CRunAndroid;->IsControllerDPAD:Z

    .line 1035
    invoke-direct {p0, v7, v13}, LExtensions/CRunAndroid;->CheckForInputDevices(II)V

    goto/16 :goto_9

    .line 992
    :pswitch_6
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v1, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v5

    .line 993
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v1, v12}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v6

    .line 994
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v1, v9}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v7

    .line 995
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v9

    .line 996
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v0

    add-int v1, v9, v6

    .line 998
    iget-object v2, v8, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    iget-object v2, v2, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhLevelSx:I

    if-gt v1, v2, :cond_3

    if-ltz v9, :cond_3

    if-gez v6, :cond_0

    goto :goto_0

    :cond_0
    add-int v1, v0, v7

    .line 1000
    iget-object v2, v8, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    iget-object v2, v2, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhLevelSy:I

    if-gt v1, v2, :cond_3

    if-ltz v0, :cond_3

    if-gez v7, :cond_1

    goto :goto_0

    .line 1003
    :cond_1
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_19

    .line 1004
    invoke-static {v5}, LServices/CServices;->allowWriteFileMode(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    move-object v1, p0

    move-object v2, v5

    move v3, v6

    move v4, v7

    move v5, v9

    move v6, v0

    .line 1005
    invoke-direct/range {v1 .. v6}, LExtensions/CRunAndroid;->CaptureFromScreen(Ljava/lang/String;IIII)V

    goto/16 :goto_9

    .line 1007
    :cond_2
    sget-object v10, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object v11

    new-instance v12, LExtensions/CRunAndroid$13;

    move-object v1, v12

    move-object v2, p0

    move-object v3, v5

    move v4, v6

    move v5, v7

    move v6, v9

    move v7, v0

    invoke-direct/range {v1 .. v7}, LExtensions/CRunAndroid$13;-><init>(LExtensions/CRunAndroid;Ljava/lang/String;IIII)V

    invoke-virtual {v10, v11, v12}, LRuntime/MMFRuntime;->askForPermission([Ljava/lang/String;LRuntime/PermissionsResultAction;)V

    goto/16 :goto_9

    :cond_3
    :goto_0
    return-void

    .line 987
    :pswitch_7
    iget-object v1, v8, LExtensions/CRunAndroid;->intentOut:Landroid/content/Intent;

    iget-object v2, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v2, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v3, v12}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    goto/16 :goto_9

    .line 978
    :pswitch_8
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v1, v13}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v0

    if-lez v0, :cond_4

    .line 979
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "iso-8859-1"

    iput-object v1, v0, LRuntime/MMFRuntime;->charSet:Ljava/lang/String;

    goto/16 :goto_9

    .line 981
    :cond_4
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "utf-8"

    iput-object v1, v0, LRuntime/MMFRuntime;->charSet:Ljava/lang/String;

    goto/16 :goto_9

    .line 973
    :pswitch_9
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v0, LApplication/CRunApp;->hdr2Options:I

    or-int/lit16 v1, v1, 0x400

    iput v1, v0, LApplication/CRunApp;->hdr2Options:I

    goto/16 :goto_9

    .line 968
    :pswitch_a
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v1, v1, -0x401

    iput v1, v0, LApplication/CRunApp;->hdr2Options:I

    goto/16 :goto_9

    .line 963
    :pswitch_b
    iget-object v1, v8, LExtensions/CRunAndroid;->intentOut:Landroid/content/Intent;

    iget-object v2, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v2, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    goto/16 :goto_9

    .line 956
    :pswitch_c
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iput-boolean v12, v0, LRuntime/MMFRuntime;->hideBar:Z

    .line 957
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const/16 v1, 0x202

    invoke-virtual {v0, v13, v1}, LRuntime/MMFRuntime;->toggleNavigationBar(ZI)V

    goto/16 :goto_9

    .line 951
    :pswitch_d
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iput-boolean v13, v0, LRuntime/MMFRuntime;->hideBar:Z

    .line 952
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0, v13, v12}, LRuntime/MMFRuntime;->toggleNavigationBar(ZI)V

    goto/16 :goto_9

    .line 946
    :pswitch_e
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iput-boolean v13, v0, LRuntime/MMFRuntime;->hideBar:Z

    .line 947
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0, v12, v12}, LRuntime/MMFRuntime;->toggleNavigationBar(ZI)V

    goto/16 :goto_9

    .line 923
    :pswitch_f
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LExtensions/CRunAndroid$12;

    invoke-direct {v1, p0}, LExtensions/CRunAndroid$12;-><init>(LExtensions/CRunAndroid;)V

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    goto/16 :goto_9

    .line 908
    :pswitch_10
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0, v10}, LRuntime/MMFRuntime;->hasManifestPermission(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    goto/16 :goto_9

    .line 911
    :cond_5
    iget-object v0, v8, LExtensions/CRunAndroid;->keyguardManager:Landroid/app/KeyguardManager;

    if-nez v0, :cond_6

    .line 912
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0, v2}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    iput-object v0, v8, LExtensions/CRunAndroid;->keyguardManager:Landroid/app/KeyguardManager;

    .line 913
    iget-object v2, v8, LExtensions/CRunAndroid;->lock:Landroid/app/KeyguardManager$KeyguardLock;

    if-nez v2, :cond_6

    .line 914
    invoke-virtual {v0, v1}, Landroid/app/KeyguardManager;->newKeyguardLock(Ljava/lang/String;)Landroid/app/KeyguardManager$KeyguardLock;

    move-result-object v0

    iput-object v0, v8, LExtensions/CRunAndroid;->lock:Landroid/app/KeyguardManager$KeyguardLock;

    .line 917
    :cond_6
    iget-object v0, v8, LExtensions/CRunAndroid;->lock:Landroid/app/KeyguardManager$KeyguardLock;

    if-eqz v0, :cond_19

    .line 918
    invoke-virtual {v0}, Landroid/app/KeyguardManager$KeyguardLock;->reenableKeyguard()V

    goto/16 :goto_9

    .line 892
    :pswitch_11
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0, v10}, LRuntime/MMFRuntime;->hasManifestPermission(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    goto/16 :goto_9

    .line 895
    :cond_7
    iget-object v0, v8, LExtensions/CRunAndroid;->keyguardManager:Landroid/app/KeyguardManager;

    if-nez v0, :cond_8

    .line 896
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0, v2}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    iput-object v0, v8, LExtensions/CRunAndroid;->keyguardManager:Landroid/app/KeyguardManager;

    .line 897
    iget-object v2, v8, LExtensions/CRunAndroid;->lock:Landroid/app/KeyguardManager$KeyguardLock;

    if-nez v2, :cond_8

    .line 898
    invoke-virtual {v0, v1}, Landroid/app/KeyguardManager;->newKeyguardLock(Ljava/lang/String;)Landroid/app/KeyguardManager$KeyguardLock;

    move-result-object v0

    iput-object v0, v8, LExtensions/CRunAndroid;->lock:Landroid/app/KeyguardManager$KeyguardLock;

    .line 901
    :cond_8
    iget-object v0, v8, LExtensions/CRunAndroid;->lock:Landroid/app/KeyguardManager$KeyguardLock;

    if-eqz v0, :cond_19

    .line 902
    invoke-virtual {v0}, Landroid/app/KeyguardManager$KeyguardLock;->disableKeyguard()V

    goto/16 :goto_9

    .line 876
    :pswitch_12
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LExtensions/CRunAndroid$11;

    invoke-direct {v1, p0}, LExtensions/CRunAndroid$11;-><init>(LExtensions/CRunAndroid;)V

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    goto/16 :goto_9

    .line 849
    :pswitch_13
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v1, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v2

    .line 850
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_19

    .line 851
    invoke-static {v2}, LServices/CServices;->allowWriteFileMode(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v6, -0x1

    move-object v1, p0

    .line 852
    invoke-direct/range {v1 .. v6}, LExtensions/CRunAndroid;->CaptureFromScreen(Ljava/lang/String;IIII)V

    goto/16 :goto_9

    .line 854
    :cond_9
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object v1

    new-instance v3, LExtensions/CRunAndroid$10;

    invoke-direct {v3, p0, v2}, LExtensions/CRunAndroid$10;-><init>(LExtensions/CRunAndroid;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v3}, LRuntime/MMFRuntime;->askForPermission([Ljava/lang/String;LRuntime/PermissionsResultAction;)V

    goto/16 :goto_9

    .line 833
    :pswitch_14
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LExtensions/CRunAndroid$9;

    invoke-direct {v1, p0}, LExtensions/CRunAndroid$9;-><init>(LExtensions/CRunAndroid;)V

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    goto/16 :goto_9

    .line 816
    :pswitch_15
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LExtensions/CRunAndroid$8;

    invoke-direct {v1, p0}, LExtensions/CRunAndroid$8;-><init>(LExtensions/CRunAndroid;)V

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    goto/16 :goto_9

    .line 802
    :pswitch_16
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LExtensions/CRunAndroid$7;

    invoke-direct {v1, p0}, LExtensions/CRunAndroid$7;-><init>(LExtensions/CRunAndroid;)V

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    goto/16 :goto_9

    .line 787
    :pswitch_17
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LExtensions/CRunAndroid$6;

    invoke-direct {v1, p0}, LExtensions/CRunAndroid$6;-><init>(LExtensions/CRunAndroid;)V

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    goto/16 :goto_9

    .line 769
    :pswitch_18
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v1, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    .line 771
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->androidMenu:[LApplication/CRunApp$MenuEntry;

    if-nez v1, :cond_a

    goto/16 :goto_9

    .line 774
    :cond_a
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->androidMenu:[LApplication/CRunApp$MenuEntry;

    array-length v2, v1

    :goto_1
    if-ge v13, v2, :cond_c

    aget-object v3, v1, v13

    .line 776
    iget-object v4, v3, LApplication/CRunApp$MenuEntry;->id:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b

    .line 778
    iput-boolean v12, v3, LApplication/CRunApp$MenuEntry;->disabled:Z

    goto :goto_2

    :cond_b
    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    .line 782
    :cond_c
    :goto_2
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->invalidateOptionsMenu()V

    goto/16 :goto_9

    .line 749
    :pswitch_19
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v1, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    .line 751
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->androidMenu:[LApplication/CRunApp$MenuEntry;

    if-nez v1, :cond_d

    goto/16 :goto_9

    .line 754
    :cond_d
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->androidMenu:[LApplication/CRunApp$MenuEntry;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_3
    if-ge v3, v2, :cond_f

    aget-object v4, v1, v3

    .line 756
    iget-object v5, v4, LApplication/CRunApp$MenuEntry;->id:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_e

    .line 758
    iput-boolean v13, v4, LApplication/CRunApp$MenuEntry;->disabled:Z

    goto :goto_4

    :cond_e
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 763
    :cond_f
    :goto_4
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->invalidateOptionsMenu()V

    goto/16 :goto_9

    .line 725
    :pswitch_1a
    :try_start_0
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v1, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v1

    .line 726
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_10

    .line 727
    iget-object v2, v8, LExtensions/CRunAndroid;->intentOut:Landroid/content/Intent;

    invoke-virtual {v2, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 729
    :cond_10
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v1, v12}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v1

    .line 730
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_11

    .line 731
    iget-object v2, v8, LExtensions/CRunAndroid;->intentOut:Landroid/content/Intent;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 733
    :cond_11
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v2, v8, LExtensions/CRunAndroid;->intentOut:Landroid/content/Intent;

    iget-object v3, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v3, v9}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v1, v0}, LRuntime/MMFRuntime;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception v0

    .line 738
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 741
    :goto_5
    iput-object v11, v8, LExtensions/CRunAndroid;->intentOut:Landroid/content/Intent;

    .line 742
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iput-object v0, v8, LExtensions/CRunAndroid;->intentOut:Landroid/content/Intent;

    goto/16 :goto_9

    .line 714
    :pswitch_1b
    iget-object v1, v8, LExtensions/CRunAndroid;->intentsIn:Ljava/util/Map;

    iget-object v2, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v2, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_19

    .line 717
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1, v0}, LRuntime/MMFRuntime;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    goto/16 :goto_9

    .line 680
    :pswitch_1c
    :try_start_1
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v1, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    .line 681
    iget-object v1, v8, LExtensions/CRunAndroid;->intentsIn:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_12

    goto/16 :goto_9

    .line 684
    :cond_12
    new-instance v1, LExtensions/CRunAndroid$5;

    invoke-direct {v1, p0}, LExtensions/CRunAndroid$5;-><init>(LExtensions/CRunAndroid;)V

    .line 701
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 702
    invoke-virtual {v2, v1, v3}, LRuntime/MMFRuntime;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 704
    iget-object v2, v8, LExtensions/CRunAndroid;->intentsIn:Ljava/util/Map;

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_9

    .line 673
    :pswitch_1d
    iget-object v1, v8, LExtensions/CRunAndroid;->intentOut:Landroid/content/Intent;

    iget-object v2, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v2, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v3, v12}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v0

    int-to-long v3, v0

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    goto/16 :goto_9

    .line 668
    :pswitch_1e
    iget-object v1, v8, LExtensions/CRunAndroid;->intentOut:Landroid/content/Intent;

    iget-object v2, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v2, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v3, v12}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_6

    :cond_13
    const/4 v12, 0x0

    :goto_6
    invoke-virtual {v1, v2, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    goto/16 :goto_9

    .line 663
    :pswitch_1f
    iget-object v1, v8, LExtensions/CRunAndroid;->intentOut:Landroid/content/Intent;

    iget-object v2, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v2, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v3, v12}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto/16 :goto_9

    .line 658
    :pswitch_20
    iget-object v1, v8, LExtensions/CRunAndroid;->intentOut:Landroid/content/Intent;

    iget-object v2, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v2, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    goto/16 :goto_9

    .line 653
    :pswitch_21
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0, v11, v12}, LRuntime/MMFRuntime;->HideKeyboard(Landroid/view/View;Z)V

    goto/16 :goto_9

    .line 648
    :pswitch_22
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0, v11, v13}, LRuntime/MMFRuntime;->HideKeyboard(Landroid/view/View;Z)V

    goto/16 :goto_9

    .line 638
    :pswitch_23
    invoke-virtual {p0}, LExtensions/CRunAndroid;->getVibrator()Landroid/os/Vibrator;

    move-result-object v1

    if-eqz v1, :cond_15

    .line 639
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v3, "android.permission.VIBRATE"

    invoke-virtual {v2, v3}, LRuntime/MMFRuntime;->hasManifestPermission(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_14

    goto :goto_7

    .line 642
    :cond_14
    iget-object v2, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v2, v13}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v0

    int-to-long v2, v0

    invoke-virtual {v1, v2, v3}, Landroid/os/Vibrator;->vibrate(J)V

    goto/16 :goto_9

    :cond_15
    :goto_7
    return-void

    .line 614
    :pswitch_24
    :try_start_2
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v1, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v1

    .line 615
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_16

    .line 616
    iget-object v2, v8, LExtensions/CRunAndroid;->intentOut:Landroid/content/Intent;

    invoke-virtual {v2, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 618
    :cond_16
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v1, v12}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    .line 619
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_17

    .line 620
    iget-object v1, v8, LExtensions/CRunAndroid;->intentOut:Landroid/content/Intent;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 622
    :cond_17
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v1, v8, LExtensions/CRunAndroid;->intentOut:Landroid/content/Intent;

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->startActivity(Landroid/content/Intent;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_8

    :catchall_1
    move-exception v0

    .line 627
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 630
    :goto_8
    iput-object v11, v8, LExtensions/CRunAndroid;->intentOut:Landroid/content/Intent;

    .line 631
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iput-object v0, v8, LExtensions/CRunAndroid;->intentOut:Landroid/content/Intent;

    goto/16 :goto_9

    .line 595
    :pswitch_25
    :try_start_3
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v1, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "://"

    .line 597
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ne v1, v7, :cond_18

    .line 598
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "http://"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 600
    :cond_18
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 601
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->startActivity(Landroid/content/Intent;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_9

    .line 588
    :pswitch_26
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0, v12}, LRuntime/MMFRuntime;->ToggleStatusBar(Z)V

    goto :goto_9

    .line 584
    :pswitch_27
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0, v13}, LRuntime/MMFRuntime;->ToggleStatusBar(Z)V

    goto :goto_9

    .line 573
    :pswitch_28
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LExtensions/CRunAndroid$4;

    invoke-direct {v1, p0}, LExtensions/CRunAndroid$4;-><init>(LExtensions/CRunAndroid;)V

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_9

    .line 561
    :pswitch_29
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LExtensions/CRunAndroid$3;

    invoke-direct {v1, p0}, LExtensions/CRunAndroid$3;-><init>(LExtensions/CRunAndroid;)V

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_9

    .line 556
    :pswitch_2a
    iget-object v1, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v1, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, LExtensions/CRunAndroid;->logTag:Ljava/lang/String;

    goto :goto_9

    .line 552
    :pswitch_2b
    iget-object v1, v8, LExtensions/CRunAndroid;->logTag:Ljava/lang/String;

    iget-object v2, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v2, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9

    .line 549
    :pswitch_2c
    iget-object v1, v8, LExtensions/CRunAndroid;->logTag:Ljava/lang/String;

    iget-object v2, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v2, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9

    .line 546
    :pswitch_2d
    iget-object v1, v8, LExtensions/CRunAndroid;->logTag:Ljava/lang/String;

    iget-object v2, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v2, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9

    .line 543
    :pswitch_2e
    iget-object v1, v8, LExtensions/CRunAndroid;->logTag:Ljava/lang/String;

    iget-object v2, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v2, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9

    .line 540
    :pswitch_2f
    iget-object v1, v8, LExtensions/CRunAndroid;->logTag:Ljava/lang/String;

    iget-object v2, v8, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0, v2, v13}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :catch_0
    :catchall_2
    :cond_19
    :goto_9
    return-void

    :pswitch_data_0
    .packed-switch 0x0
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
    .locals 3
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

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    return v2

    .line 474
    :pswitch_1
    iget-object p1, p0, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v2}, LConditions/CCndExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 475
    iget p2, p0, LExtensions/CRunAndroid;->lastId:I

    if-ne p1, p2, :cond_0

    return v1

    :cond_0
    return v2

    .line 469
    :pswitch_2
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p1}, LRuntime/MMFRuntime;->hasManagerStoragePermission()Z

    move-result p1

    return p1

    .line 465
    :pswitch_3
    iget-object p1, p0, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v2}, LConditions/CCndExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 466
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p2, p1}, LRuntime/MMFRuntime;->hasPermissionBlocked(Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 461
    :pswitch_4
    iget-object p1, p0, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v2}, LConditions/CCndExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 462
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p2, p1}, LRuntime/MMFRuntime;->hasPermissionDenied(Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 458
    :pswitch_5
    iget-boolean p1, p0, LExtensions/CRunAndroid;->IsControllerDPAD:Z

    return p1

    .line 455
    :pswitch_6
    iget-boolean p1, p0, LExtensions/CRunAndroid;->IsControllerJoystick:Z

    return p1

    .line 451
    :pswitch_7
    iget-boolean p1, p0, LExtensions/CRunAndroid;->IsControllerGamepad:Z

    return p1

    .line 445
    :pswitch_8
    iget-object p1, p0, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v2}, LConditions/CCndExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 446
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p2, p1}, LRuntime/MMFRuntime;->hasPermissionGranted(Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 441
    :pswitch_9
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean p1, p1, LRuntime/MMFRuntime;->keyBoardOn:Z

    return p1

    :pswitch_a
    return v1

    .line 429
    :pswitch_b
    iget-object p1, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getEventCount()I

    move-result p1

    iget p2, p0, LExtensions/CRunAndroid;->anyMenuItemEvent:I

    if-ne p1, p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1

    .line 424
    :pswitch_c
    iget-object p1, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getEventCount()I

    move-result p1

    iget v0, p0, LExtensions/CRunAndroid;->menuItemEvent:I

    if-ne p1, v0, :cond_2

    iget-object p1, p0, LExtensions/CRunAndroid;->menuItem:Ljava/lang/String;

    iget-object v0, p0, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    .line 425
    invoke-virtual {p2, v0, v2}, LConditions/CCndExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    return v1

    .line 420
    :pswitch_d
    iget-object p1, p0, LExtensions/CRunAndroid;->intentIn:Landroid/content/Intent;

    if-eqz p1, :cond_3

    iget-object p1, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getEventCount()I

    move-result p1

    iget p2, p0, LExtensions/CRunAndroid;->anyIntentEvent:I

    if-ne p1, p2, :cond_3

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    :goto_2
    return v1

    .line 415
    :pswitch_e
    iget-object p1, p0, LExtensions/CRunAndroid;->intentIn:Landroid/content/Intent;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object p1, p0, LExtensions/CRunAndroid;->intentIn:Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v2}, LConditions/CCndExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    .line 416
    invoke-virtual {p1}, LObjects/CExtension;->getEventCount()I

    move-result p1

    iget p2, p0, LExtensions/CRunAndroid;->intentEvent:I

    if-ne p1, p2, :cond_4

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    :goto_3
    return v1

    .line 406
    :pswitch_f
    iget-object p1, p0, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v2}, LConditions/CCndExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    if-ltz p1, :cond_7

    .line 408
    iget-object p2, p0, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    iget-object p2, p2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object p2, p2, LApplication/CRunApp;->keyBuffer:[B

    array-length p2, p2

    if-lt p1, p2, :cond_5

    goto :goto_5

    .line 411
    :cond_5
    iget-object p2, p0, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    iget-object p2, p2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object p2, p2, LApplication/CRunApp;->keyBuffer:[B

    aget-byte p1, p2, p1

    if-eqz p1, :cond_6

    goto :goto_4

    :cond_6
    const/4 v1, 0x0

    :goto_4
    return v1

    :cond_7
    :goto_5
    return v2

    .line 402
    :pswitch_10
    iget-object p1, p0, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->keyBuffer:[B

    const/16 p2, 0x52

    aget-byte p1, p1, p2

    if-eqz p1, :cond_8

    goto :goto_6

    :cond_8
    const/4 v1, 0x0

    :goto_6
    return v1

    .line 398
    :pswitch_11
    iget-object p1, p0, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->keyBuffer:[B

    const/4 p2, 0x4

    aget-byte p1, p1, p2

    if-eqz p1, :cond_9

    goto :goto_7

    :cond_9
    const/4 v1, 0x0

    :goto_7
    return v1

    .line 388
    :pswitch_12
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    if-eqz p1, :cond_b

    .line 390
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result p1

    if-nez p1, :cond_a

    goto :goto_8

    :cond_a
    return v1

    :cond_b
    :goto_8
    return v2

    .line 384
    :pswitch_13
    sget-boolean p1, LRuntime/MMFRuntime;->rooted:Z

    return p1

    .line 380
    :pswitch_14
    iget-object p1, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getEventCount()I

    move-result p1

    iget p2, p0, LExtensions/CRunAndroid;->menuButtonEvent:I

    if-ne p1, p2, :cond_c

    goto :goto_9

    :cond_c
    const/4 v1, 0x0

    :goto_9
    return v1

    .line 372
    :pswitch_15
    iget-object p1, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getEventCount()I

    move-result p1

    iget p2, p0, LExtensions/CRunAndroid;->backButtonEvent:I

    if-ne p1, p2, :cond_d

    goto :goto_a

    :cond_d
    const/4 v1, 0x0

    :goto_a
    return v1

    .line 365
    :pswitch_16
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean p1, p1, LRuntime/MMFRuntime;->batteryReceived:Z

    if-nez p1, :cond_e

    return v2

    .line 368
    :cond_e
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p1, p1, LRuntime/MMFRuntime;->batteryStatus:I

    const/4 p2, 0x5

    if-ne p1, p2, :cond_f

    goto :goto_b

    :cond_f
    const/4 v1, 0x0

    :goto_b
    return v1

    .line 358
    :pswitch_17
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean p1, p1, LRuntime/MMFRuntime;->batteryReceived:Z

    if-nez p1, :cond_10

    return v2

    .line 361
    :cond_10
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p1, p1, LRuntime/MMFRuntime;->batteryStatus:I

    const/4 p2, 0x3

    if-ne p1, p2, :cond_11

    goto :goto_c

    :cond_11
    const/4 v1, 0x0

    :goto_c
    return v1

    .line 351
    :pswitch_18
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean p1, p1, LRuntime/MMFRuntime;->batteryReceived:Z

    if-nez p1, :cond_12

    return v2

    .line 354
    :cond_12
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p1, p1, LRuntime/MMFRuntime;->batteryStatus:I

    if-ne p1, v0, :cond_13

    goto :goto_d

    :cond_13
    const/4 v1, 0x0

    :goto_d
    return v1

    .line 344
    :pswitch_19
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean p1, p1, LRuntime/MMFRuntime;->batteryReceived:Z

    if-nez p1, :cond_14

    return v2

    .line 347
    :cond_14
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p1, p1, LRuntime/MMFRuntime;->batteryPlugged:I

    if-ne p1, v0, :cond_15

    goto :goto_e

    :cond_15
    const/4 v1, 0x0

    :goto_e
    return v1

    .line 337
    :pswitch_1a
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean p1, p1, LRuntime/MMFRuntime;->batteryReceived:Z

    if-nez p1, :cond_16

    return v2

    .line 340
    :cond_16
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p1, p1, LRuntime/MMFRuntime;->batteryPlugged:I

    if-ne p1, v1, :cond_17

    goto :goto_f

    :cond_17
    const/4 v1, 0x0

    :goto_f
    return v1

    .line 329
    :pswitch_1b
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean p1, p1, LRuntime/MMFRuntime;->batteryReceived:Z

    if-nez p1, :cond_18

    return v2

    .line 332
    :cond_18
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p1, p1, LRuntime/MMFRuntime;->batteryPlugged:I

    if-eq p1, v1, :cond_1a

    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p1, p1, LRuntime/MMFRuntime;->batteryPlugged:I

    if-ne p1, v0, :cond_19

    goto :goto_10

    :cond_19
    const/4 v1, 0x0

    :cond_1a
    :goto_10
    return v1

    .line 319
    :pswitch_1c
    :try_start_0
    invoke-virtual {p0}, LExtensions/CRunAndroid;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    return v2

    .line 304
    :pswitch_1d
    invoke-virtual {p0}, LExtensions/CRunAndroid;->getTelephonyManager()Landroid/telephony/TelephonyManager;

    move-result-object p1

    if-nez p1, :cond_1b

    return v2

    .line 309
    :cond_1b
    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->isNetworkRoaming()Z

    move-result p1

    return p1

    .line 300
    :pswitch_1e
    sget-object p1, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object p1, p1, LOpenGL/GLRenderer;->gpuVendor:Ljava/lang/String;

    const-string p2, "Android"

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_1c

    goto :goto_11

    :cond_1c
    const/4 v1, 0x0

    :goto_11
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1e
        :pswitch_1d
        :pswitch_0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_0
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
    .end packed-switch
.end method

.method public continueRunObject()V
    .locals 0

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

    .line 158
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    iput-object p1, p0, LExtensions/CRunAndroid;->intentOut:Landroid/content/Intent;

    .line 159
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, LExtensions/CRunAndroid;->intentsIn:Ljava/util/Map;

    .line 161
    iget-object p1, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getApplication()LApplication/CRunApp;

    move-result-object p1

    iget-object p1, p1, LApplication/CRunApp;->appName:Ljava/lang/String;

    iput-object p1, p0, LExtensions/CRunAndroid;->logTag:Ljava/lang/String;

    .line 163
    iget-object p1, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getApplication()LApplication/CRunApp;

    move-result-object p1

    iget-object p1, p1, LApplication/CRunApp;->androidObjects:Ljava/util/Set;

    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 165
    iput-boolean p1, p0, LExtensions/CRunAndroid;->enabled_read:Z

    .line 166
    iput-boolean p1, p0, LExtensions/CRunAndroid;->enabled_account:Z

    .line 169
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string p3, "android.permission.READ_PHONE_STATE"

    const/16 v0, 0x16

    const/4 v1, 0x1

    if-le p2, v0, :cond_0

    .line 170
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p2, p3}, LRuntime/MMFRuntime;->hasPermissionGranted(Ljava/lang/String;)Z

    move-result p2

    iput-boolean p2, p0, LExtensions/CRunAndroid;->enabled_read:Z

    goto :goto_0

    .line 172
    :cond_0
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p2, p3}, LRuntime/MMFRuntime;->hasManifestPermission(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 173
    iput-boolean v1, p0, LExtensions/CRunAndroid;->enabled_read:Z

    .line 176
    :cond_1
    :goto_0
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string p3, "android.permission.GET_ACCOUNTS"

    if-le p2, v0, :cond_2

    .line 177
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p2, p3}, LRuntime/MMFRuntime;->hasPermissionGranted(Ljava/lang/String;)Z

    move-result p2

    iput-boolean p2, p0, LExtensions/CRunAndroid;->enabled_account:Z

    goto :goto_1

    .line 179
    :cond_2
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p2, p3}, LRuntime/MMFRuntime;->hasManifestPermission(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 180
    iput-boolean v1, p0, LExtensions/CRunAndroid;->enabled_account:Z

    .line 182
    :cond_3
    :goto_1
    iput-boolean p1, p0, LExtensions/CRunAndroid;->IsControllerGamepad:Z

    .line 183
    iput-boolean p1, p0, LExtensions/CRunAndroid;->IsControllerJoystick:Z

    .line 184
    iput-boolean p1, p0, LExtensions/CRunAndroid;->IsControllerDPAD:Z

    .line 186
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string p2, "input"

    invoke-virtual {p1, p2}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/input/InputManager;

    iput-object p1, p0, LExtensions/CRunAndroid;->inputManager:Landroid/hardware/input/InputManager;

    .line 187
    iget-object p2, p0, LExtensions/CRunAndroid;->inputDevListener:Landroid/hardware/input/InputManager$InputDeviceListener;

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/hardware/input/InputManager;->registerInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;Landroid/os/Handler;)V

    const-string p1, ""

    .line 190
    iput-object p1, p0, LExtensions/CRunAndroid;->google_email:Ljava/lang/String;

    .line 192
    iput-object p1, p0, LExtensions/CRunAndroid;->deviceID:Ljava/lang/String;

    const/4 p1, -0x1

    .line 193
    iput p1, p0, LExtensions/CRunAndroid;->lastId:I

    return v1
.end method

.method public destroyRunObject(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFast"
        }
    .end annotation

    .line 201
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean p1, p1, LRuntime/MMFRuntime;->keyBoardOn:Z

    if-eqz p1, :cond_0

    .line 202
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, LRuntime/MMFRuntime;->HideKeyboard(Landroid/view/View;Z)V

    .line 204
    :cond_0
    iget-object p1, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getApplication()LApplication/CRunApp;

    move-result-object p1

    iget-object p1, p1, LApplication/CRunApp;->androidObjects:Ljava/util/Set;

    invoke-interface {p1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 206
    iget-object p1, p0, LExtensions/CRunAndroid;->intentsIn:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/BroadcastReceiver;

    .line 207
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1, v0}, LRuntime/MMFRuntime;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    goto :goto_0

    .line 209
    :cond_1
    iget-object p1, p0, LExtensions/CRunAndroid;->intentsIn:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 211
    iget-object p1, p0, LExtensions/CRunAndroid;->inputManager:Landroid/hardware/input/InputManager;

    if-eqz p1, :cond_2

    .line 212
    iget-object v0, p0, LExtensions/CRunAndroid;->inputDevListener:Landroid/hardware/input/InputManager$InputDeviceListener;

    invoke-virtual {p1, v0}, Landroid/hardware/input/InputManager;->unregisterInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;)V

    :cond_2
    return-void
.end method

.method public expression(I)LExpressions/CValue;
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    const-string v0, "music"

    const-string v1, "download"

    const-string v2, "videos"

    const-string v3, "documents"

    const-string v4, "dcim"

    const-string v5, "movies"

    const-string v6, "pictures"

    const/4 v7, 0x0

    const-string v8, ""

    packed-switch p1, :pswitch_data_0

    .line 1422
    new-instance p1, LExpressions/CValue;

    invoke-direct {p1, v7}, LExpressions/CValue;-><init>(I)V

    return-object p1

    .line 1393
    :pswitch_0
    iget-object p1, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    .line 1396
    :try_start_0
    invoke-virtual {p1, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 1397
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v0, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    :goto_0
    move-object v8, p1

    goto/16 :goto_1

    .line 1398
    :cond_0
    invoke-virtual {p1, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1399
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v0, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1400
    :cond_1
    invoke-virtual {p1, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1401
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v0, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1402
    :cond_2
    invoke-virtual {p1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1403
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOCUMENTS:Ljava/lang/String;

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1404
    :cond_3
    invoke-virtual {p1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1405
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v0, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1406
    :cond_4
    invoke-static {p1, v1}, LServices/CServices;->containsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1407
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1408
    :cond_5
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 1409
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v0, Landroid/os/Environment;->DIRECTORY_MUSIC:Ljava/lang/String;

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1411
    :cond_6
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    .line 1417
    :catch_0
    :goto_1
    new-instance p1, LExpressions/CValue;

    invoke-direct {p1, v8}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1388
    :pswitch_1
    new-instance p1, LExpressions/CValue;

    iget v0, p0, LExtensions/CRunAndroid;->lastKeyPressed:I

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(I)V

    return-object p1

    :pswitch_2
    const-string p1, "SECONDARY_STORAGE"

    .line 1380
    invoke-static {p1}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 1381
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_8

    :cond_7
    const-string p1, "EXTERNAL_SDCARD_STORAGE"

    .line 1382
    invoke-static {p1}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_8

    goto :goto_2

    :cond_8
    move-object v8, p1

    .line 1386
    :goto_2
    new-instance p1, LExpressions/CValue;

    invoke-direct {p1, v8}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1378
    :pswitch_3
    new-instance p1, LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunAndroid;->google_email:Ljava/lang/String;

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1375
    :pswitch_4
    new-instance p1, LExpressions/CValue;

    invoke-static {}, LExtensions/CRunAndroid;->getManufacturerSerialNumber()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1353
    :pswitch_5
    iget-object p1, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    .line 1355
    invoke-virtual {p1, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 1356
    sget-object p1, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-static {p1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    goto :goto_3

    .line 1357
    :cond_9
    invoke-virtual {p1, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 1358
    sget-object p1, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    invoke-static {p1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    goto :goto_3

    .line 1359
    :cond_a
    invoke-virtual {p1, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b

    .line 1360
    sget-object p1, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    invoke-static {p1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    goto :goto_3

    .line 1361
    :cond_b
    invoke-virtual {p1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 1362
    sget-object p1, Landroid/os/Environment;->DIRECTORY_DOCUMENTS:Ljava/lang/String;

    invoke-static {p1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    goto :goto_3

    .line 1363
    :cond_c
    invoke-virtual {p1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 1364
    sget-object p1, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    invoke-static {p1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    goto :goto_3

    .line 1365
    :cond_d
    invoke-static {p1, v1}, LServices/CServices;->containsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 1366
    sget-object p1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {p1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    goto :goto_3

    .line 1367
    :cond_e
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 1368
    sget-object p1, Landroid/os/Environment;->DIRECTORY_MUSIC:Ljava/lang/String;

    invoke-static {p1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    .line 1371
    :cond_f
    :goto_3
    new-instance p1, LExpressions/CValue;

    invoke-direct {p1, v8}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1349
    :pswitch_6
    new-instance p1, LExpressions/CValue;

    sget-object v0, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1345
    :pswitch_7
    new-instance p1, LExpressions/CValue;

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1341
    :pswitch_8
    new-instance p1, LExpressions/CValue;

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1337
    :pswitch_9
    new-instance p1, LExpressions/CValue;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(I)V

    return-object p1

    .line 1333
    :pswitch_a
    new-instance p1, LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunAndroid;->menuItem:Ljava/lang/String;

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1324
    :pswitch_b
    iget-object p1, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    .line 1326
    iget-object v0, p0, LExtensions/CRunAndroid;->intentIn:Landroid/content/Intent;

    if-nez v0, :cond_10

    .line 1327
    new-instance p1, LExpressions/CValue;

    invoke-direct {p1, v7}, LExpressions/CValue;-><init>(I)V

    return-object p1

    .line 1329
    :cond_10
    new-instance v1, LExpressions/CValue;

    invoke-virtual {v0, p1, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-direct {v1, p1}, LExpressions/CValue;-><init>(I)V

    return-object v1

    .line 1315
    :pswitch_c
    iget-object p1, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    .line 1317
    iget-object v0, p0, LExtensions/CRunAndroid;->intentIn:Landroid/content/Intent;

    if-nez v0, :cond_11

    .line 1318
    new-instance p1, LExpressions/CValue;

    invoke-direct {p1, v8}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1320
    :cond_11
    new-instance v1, LExpressions/CValue;

    invoke-virtual {v0, p1, v7}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    invoke-direct {v1, p1}, LExpressions/CValue;-><init>(I)V

    return-object v1

    .line 1304
    :pswitch_d
    iget-object p1, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    .line 1306
    iget-object v0, p0, LExtensions/CRunAndroid;->intentIn:Landroid/content/Intent;

    if-nez v0, :cond_12

    .line 1307
    new-instance p1, LExpressions/CValue;

    invoke-direct {p1, v8}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1309
    :cond_12
    invoke-virtual {v0, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1311
    new-instance v0, LExpressions/CValue;

    if-nez p1, :cond_13

    goto :goto_4

    :cond_13
    move-object v8, p1

    :goto_4
    invoke-direct {v0, v8}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 1297
    :pswitch_e
    iget-object p1, p0, LExtensions/CRunAndroid;->intentIn:Landroid/content/Intent;

    if-eqz p1, :cond_15

    invoke-virtual {p1}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_14

    goto :goto_5

    .line 1300
    :cond_14
    new-instance p1, LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunAndroid;->intentIn:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1298
    :cond_15
    :goto_5
    new-instance p1, LExpressions/CValue;

    invoke-direct {p1, v8}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1290
    :pswitch_f
    iget-object p1, p0, LExtensions/CRunAndroid;->intentIn:Landroid/content/Intent;

    if-eqz p1, :cond_17

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_16

    goto :goto_6

    .line 1293
    :cond_16
    new-instance p1, LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunAndroid;->intentIn:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1291
    :cond_17
    :goto_6
    new-instance p1, LExpressions/CValue;

    invoke-direct {p1, v8}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1286
    :pswitch_10
    new-instance p1, LExpressions/CValue;

    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object v0, v0, LOpenGL/GLRenderer;->glVersion:Ljava/lang/String;

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1280
    :pswitch_11
    new-instance p1, LExpressions/CValue;

    invoke-direct {p1, v7}, LExpressions/CValue;-><init>(I)V

    return-object p1

    .line 1275
    :pswitch_12
    new-instance p1, LExpressions/CValue;

    sget-object v0, LRuntime/MMFRuntime;->version:Ljava/lang/String;

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1271
    :pswitch_13
    new-instance p1, LExpressions/CValue;

    sget-object v0, LRuntime/MMFRuntime;->appVersion:Ljava/lang/String;

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1267
    :pswitch_14
    new-instance p1, LExpressions/CValue;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1263
    :pswitch_15
    new-instance p1, LExpressions/CValue;

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1259
    :pswitch_16
    new-instance p1, LExpressions/CValue;

    invoke-static {}, LServices/CServices;->getAndroidID()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1255
    :pswitch_17
    new-instance p1, LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunAndroid;->rh:LRunLoop/CRun;

    invoke-virtual {v0}, LRunLoop/CRun;->getTempPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1251
    :pswitch_18
    new-instance p1, LExpressions/CValue;

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1247
    :pswitch_19
    new-instance p1, LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getApplication()LApplication/CRunApp;

    move-result-object v0

    iget v0, v0, LApplication/CRunApp;->gaCyWin:I

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(I)V

    return-object p1

    .line 1244
    :pswitch_1a
    new-instance p1, LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getApplication()LApplication/CRunApp;

    move-result-object v0

    iget v0, v0, LApplication/CRunApp;->gaCxWin:I

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(I)V

    return-object p1

    .line 1238
    :pswitch_1b
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean p1, p1, LRuntime/MMFRuntime;->batteryReceived:Z

    if-nez p1, :cond_18

    .line 1239
    new-instance p1, LExpressions/CValue;

    const/4 v0, -0x1

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(I)V

    return-object p1

    .line 1241
    :cond_18
    new-instance p1, LExpressions/CValue;

    const/high16 v0, 0x42c80000    # 100.0f

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->batteryLevel:I

    int-to-float v1, v1

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, v2, LRuntime/MMFRuntime;->batteryScale:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    mul-float v1, v1, v0

    float-to-double v0, v1

    invoke-direct {p1, v0, v1}, LExpressions/CValue;-><init>(D)V

    return-object p1

    .line 1234
    :pswitch_1c
    new-instance p1, LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getApplication()LApplication/CRunApp;

    move-result-object v0

    iget-object v0, v0, LApplication/CRunApp;->appName:Ljava/lang/String;

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1231
    :pswitch_1d
    new-instance p1, LExpressions/CValue;

    invoke-direct {p1, v8}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1221
    :pswitch_1e
    invoke-virtual {p0}, LExtensions/CRunAndroid;->getTelephonyManager()Landroid/telephony/TelephonyManager;

    move-result-object p1

    if-nez p1, :cond_19

    .line 1224
    new-instance p1, LExpressions/CValue;

    invoke-direct {p1, v8}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1226
    :cond_19
    new-instance v0, LExpressions/CValue;

    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 1216
    :pswitch_1f
    new-instance p1, LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunAndroid;->deviceID:Ljava/lang/String;

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1212
    :pswitch_20
    new-instance p1, LExpressions/CValue;

    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object v0, v0, LOpenGL/GLRenderer;->gpuVendor:Ljava/lang/String;

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 1209
    :pswitch_21
    new-instance p1, LExpressions/CValue;

    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object v0, v0, LOpenGL/GLRenderer;->gpu:Ljava/lang/String;

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(Ljava/lang/String;)V

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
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

.method public getActiveNetworkInfo()Landroid/net/NetworkInfo;
    .locals 1

    .line 144
    invoke-virtual {p0}, LExtensions/CRunAndroid;->getConnectivityManager()Landroid/net/ConnectivityManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    return-object v0
.end method

.method public getConnectivityManager()Landroid/net/ConnectivityManager;
    .locals 2

    .line 133
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    return-object v0
.end method

.method public getNumberOfConditions()I
    .locals 1

    const/16 v0, 0x19

    return v0
.end method

.method public getTelephonyManager()Landroid/telephony/TelephonyManager;
    .locals 2

    .line 128
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "phone"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    return-object v0
.end method

.method public getVibrator()Landroid/os/Vibrator;
    .locals 2

    .line 138
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "vibrator"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    return-object v0
.end method

.method public handleRunObject()I
    .locals 3

    .line 217
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 218
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v2, "android.permission.READ_PHONE_STATE"

    invoke-virtual {v1, v2}, LRuntime/MMFRuntime;->hasManifestPermission(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 219
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 220
    :cond_0
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v2, "android.permission.GET_ACCOUNTS"

    invoke-virtual {v1, v2}, LRuntime/MMFRuntime;->hasManifestPermission(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 221
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 223
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    .line 224
    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 226
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v2, LExtensions/CRunAndroid$2;

    invoke-direct {v2, p0}, LExtensions/CRunAndroid$2;-><init>(LExtensions/CRunAndroid;)V

    invoke-virtual {v0, v1, v2}, LRuntime/MMFRuntime;->askForPermission([Ljava/lang/String;LRuntime/PermissionsResultAction;)V

    const/4 v0, -0x1

    const/4 v1, 0x0

    .line 244
    invoke-direct {p0, v0, v1}, LExtensions/CRunAndroid;->CheckForInputDevices(II)V

    const/4 v0, 0x2

    return v0
.end method

.method public onNewIntent(Landroid/content/Intent;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "intent"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 253
    iput-object p1, p0, LExtensions/CRunAndroid;->intentIn:Landroid/content/Intent;

    .line 255
    iget-object p1, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getEventCount()I

    move-result p1

    iput p1, p0, LExtensions/CRunAndroid;->intentEvent:I

    .line 256
    iget-object p1, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    const/16 v0, 0x12

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->generateEvent(II)V

    .line 258
    iget-object p1, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getEventCount()I

    move-result p1

    iput p1, p0, LExtensions/CRunAndroid;->anyIntentEvent:I

    .line 259
    iget-object p1, p0, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    const/16 v0, 0x13

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->generateEvent(II)V

    :cond_0
    return-void
.end method
