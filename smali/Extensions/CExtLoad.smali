.class public LExtensions/CExtLoad;
.super Ljava/lang/Object;
.source "CExtLoad.java"


# instance fields
.field handle:S

.field name:Ljava/lang/String;

.field subType:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public loadInfo(LServices/CFile;)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 41
    invoke-virtual {p1}, LServices/CFile;->getFilePointer()I

    move-result v0

    int-to-long v0, v0

    .line 43
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    int-to-short v2, v2

    .line 44
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v3

    iput-short v3, p0, LExtensions/CExtLoad;->handle:S

    const/16 v3, 0xc

    .line 45
    invoke-virtual {p1, v3}, LServices/CFile;->skipBytes(I)I

    .line 46
    invoke-virtual {p1}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const/16 v4, 0x2e

    .line 47
    invoke-virtual {v3, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    .line 48
    iget-object v4, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {v4, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const/16 v4, 0x2d

    .line 49
    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    :goto_0
    const/16 v6, 0x5f

    if-lez v3, :cond_0

    .line 52
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    invoke-virtual {v8, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v6, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v6, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    .line 53
    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    goto :goto_0

    .line 55
    :cond_0
    iget-object v3, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const/16 v4, 0x20

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    :goto_1
    if-lez v3, :cond_1

    .line 58
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    invoke-virtual {v8, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v8, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v8, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    .line 59
    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    goto :goto_1

    .line 61
    :cond_1
    invoke-virtual {p1}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, LExtensions/CExtLoad;->subType:Ljava/lang/String;

    int-to-long v2, v2

    add-long/2addr v0, v2

    .line 63
    invoke-virtual {p1, v0, v1}, LServices/CFile;->seek(J)V

    return-void
.end method

.method public loadRunObject()LExtensions/CRunExtension;
    .locals 5

    .line 70
    sget-object v0, LRuntime/MMFRuntime;->nativeExtensions:Ljava/util/LinkedList;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CRun"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 72
    new-instance v0, LExtensions/CRunNativeExtension;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, LExtensions/CRunNativeExtension;-><init>(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 74
    :cond_0
    iget-object v0, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const-string v2, "Android"

    invoke-virtual {v0, v2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    .line 76
    new-instance v0, LExtensions/CRunAndroid;

    invoke-direct {v0}, LExtensions/CRunAndroid;-><init>()V

    goto/16 :goto_1

    .line 78
    :cond_1
    iget-object v0, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const-string v3, "OUYA"

    invoke-virtual {v0, v3}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_2

    .line 80
    new-instance v0, LExtensions/CRunOUYA;

    invoke-direct {v0}, LExtensions/CRunOUYA;-><init>()V

    goto/16 :goto_1

    .line 85
    :cond_2
    iget-object v0, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const-string v3, "FontPacker"

    invoke-virtual {v0, v3}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_3

    .line 87
    new-instance v0, LExtensions/CRunFontPacker;

    invoke-direct {v0}, LExtensions/CRunFontPacker;-><init>()V

    goto :goto_0

    :cond_3
    move-object v0, v1

    .line 90
    :goto_0
    iget-object v3, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const-string v4, "GPGLeaderboard"

    invoke-virtual {v3, v4}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_4

    .line 92
    new-instance v0, LExtensions/CRunGPGLeaderboard;

    invoke-direct {v0}, LExtensions/CRunGPGLeaderboard;-><init>()V

    .line 95
    :cond_4
    iget-object v3, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const-string v4, "GPGAchievement"

    invoke-virtual {v3, v4}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_5

    .line 97
    new-instance v0, LExtensions/CRunGPGAchievement;

    invoke-direct {v0}, LExtensions/CRunGPGAchievement;-><init>()V

    .line 100
    :cond_5
    iget-object v3, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const-string v4, "parser"

    invoke-virtual {v3, v4}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_6

    .line 102
    new-instance v0, LExtensions/CRunparser;

    invoke-direct {v0}, LExtensions/CRunparser;-><init>()V

    .line 105
    :cond_6
    iget-object v3, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const-string v4, "GPGCloud"

    invoke-virtual {v3, v4}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_7

    .line 107
    new-instance v0, LExtensions/CRunGPGCloud;

    invoke-direct {v0}, LExtensions/CRunGPGCloud;-><init>()V

    .line 110
    :cond_7
    iget-object v3, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const-string v4, "GPGConnect"

    invoke-virtual {v3, v4}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_8

    .line 112
    new-instance v0, LExtensions/CRunGPGConnect;

    invoke-direct {v0}, LExtensions/CRunGPGConnect;-><init>()V

    .line 115
    :cond_8
    iget-object v3, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const-string v4, "kcedit"

    invoke-virtual {v3, v4}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_9

    .line 117
    new-instance v0, LExtensions/CRunkcedit;

    invoke-direct {v0}, LExtensions/CRunkcedit;-><init>()V

    .line 120
    :cond_9
    iget-object v3, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const-string v4, "InAppAndroid"

    invoke-virtual {v3, v4}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_a

    .line 122
    new-instance v0, LExtensions/CRunInAppAndroid;

    invoke-direct {v0}, LExtensions/CRunInAppAndroid;-><init>()V

    .line 125
    :cond_a
    iget-object v3, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_b

    .line 127
    new-instance v0, LExtensions/CRunAndroid;

    invoke-direct {v0}, LExtensions/CRunAndroid;-><init>()V

    .line 130
    :cond_b
    iget-object v2, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const-string v3, "ObjectMover"

    invoke-virtual {v2, v3}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_c

    .line 132
    new-instance v0, LExtensions/CRunObjectMover;

    invoke-direct {v0}, LExtensions/CRunObjectMover;-><init>()V

    .line 135
    :cond_c
    iget-object v2, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const-string v3, "AndroidPlus"

    invoke-virtual {v2, v3}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_d

    .line 137
    new-instance v0, LExtensions/CRunAndroidPlus;

    invoke-direct {v0}, LExtensions/CRunAndroidPlus;-><init>()V

    .line 140
    :cond_d
    iget-object v2, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const-string v3, "CalcRect"

    invoke-virtual {v2, v3}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_e

    .line 142
    new-instance v0, LExtensions/CRunCalcRect;

    invoke-direct {v0}, LExtensions/CRunCalcRect;-><init>()V

    .line 145
    :cond_e
    iget-object v2, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const-string v3, "kcclock"

    invoke-virtual {v2, v3}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_f

    .line 147
    new-instance v0, LExtensions/CRunkcclock;

    invoke-direct {v0}, LExtensions/CRunkcclock;-><init>()V

    .line 150
    :cond_f
    iget-object v2, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const-string v3, "kcini"

    invoke-virtual {v2, v3}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_10

    .line 152
    new-instance v0, LExtensions/CRunkcini;

    invoke-direct {v0}, LExtensions/CRunkcini;-><init>()V

    .line 155
    :cond_10
    iget-object v2, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const-string v3, "kclist"

    invoke-virtual {v2, v3}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_11

    .line 157
    new-instance v0, LExtensions/CRunkclist;

    invoke-direct {v0}, LExtensions/CRunkclist;-><init>()V

    .line 160
    :cond_11
    iget-object v2, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    const-string v3, "MultipleTouch"

    invoke-virtual {v2, v3}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_12

    .line 162
    new-instance v0, LExtensions/CRunMultipleTouch;

    invoke-direct {v0}, LExtensions/CRunMultipleTouch;-><init>()V

    :cond_12
    :goto_1
    if-eqz v0, :cond_13

    .line 169
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Created extension: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-object v0

    .line 173
    :cond_13
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "*** MISSING EXTENSION: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LExtensions/CExtLoad;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-object v1
.end method
