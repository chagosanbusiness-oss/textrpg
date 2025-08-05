.class public LExtensions/CRunInAppAndroid$RandomString;
.super Ljava/lang/Object;
.source "CRunInAppAndroid.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LExtensions/CRunInAppAndroid;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RandomString"
.end annotation


# instance fields
.field private final buf:[C

.field private final random:Ljava/util/Random;

.field private final symbols:[C

.field final synthetic this$0:LExtensions/CRunInAppAndroid;


# direct methods
.method public constructor <init>(LExtensions/CRunInAppAndroid;I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            "this$0",
            "length"
        }
    .end annotation

    .line 1875
    iput-object p1, p0, LExtensions/CRunInAppAndroid$RandomString;->this$0:LExtensions/CRunInAppAndroid;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x42

    new-array p1, p1, [C

    .line 1869
    iput-object p1, p0, LExtensions/CRunInAppAndroid$RandomString;->symbols:[C

    .line 1871
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, LExtensions/CRunInAppAndroid$RandomString;->random:Ljava/util/Random;

    const/4 p1, 0x0

    :goto_0
    const/16 v0, 0xa

    if-ge p1, v0, :cond_0

    .line 1877
    iget-object v0, p0, LExtensions/CRunInAppAndroid$RandomString;->symbols:[C

    add-int/lit8 v1, p1, 0x30

    int-to-char v1, v1

    aput-char v1, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    const/16 p1, 0xa

    :goto_1
    const/16 v1, 0x24

    if-ge p1, v1, :cond_1

    .line 1879
    iget-object v1, p0, LExtensions/CRunInAppAndroid$RandomString;->symbols:[C

    add-int/lit8 v2, p1, 0x61

    sub-int/2addr v2, v0

    int-to-char v2, v2

    aput-char v2, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x1

    if-lt p2, p1, :cond_2

    .line 1883
    new-array p1, p2, [C

    iput-object p1, p0, LExtensions/CRunInAppAndroid$RandomString;->buf:[C

    return-void

    .line 1882
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "length < 1: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method


# virtual methods
.method public nextString()Ljava/lang/String;
    .locals 5

    const/4 v0, 0x0

    .line 1887
    :goto_0
    iget-object v1, p0, LExtensions/CRunInAppAndroid$RandomString;->buf:[C

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 1888
    iget-object v2, p0, LExtensions/CRunInAppAndroid$RandomString;->symbols:[C

    iget-object v3, p0, LExtensions/CRunInAppAndroid$RandomString;->random:Ljava/util/Random;

    array-length v4, v2

    invoke-virtual {v3, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    aget-char v2, v2, v3

    aput-char v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1889
    :cond_0
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, LExtensions/CRunInAppAndroid$RandomString;->buf:[C

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method
