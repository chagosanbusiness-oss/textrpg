.class public LEvents/CForEach;
.super Ljava/lang/Object;
.source "CForEach.java"


# static fields
.field private static STEP:I = 0x10


# instance fields
.field public index:I

.field public length:I

.field public name:Ljava/lang/String;

.field public next:LEvents/CForEach;

.field public number:I

.field public objects:[LObjects/CObject;

.field public oi:I

.field public stop:Ljava/lang/Boolean;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput-object v0, p0, LEvents/CForEach;->next:LEvents/CForEach;

    const/4 v0, 0x0

    .line 32
    iput v0, p0, LEvents/CForEach;->number:I

    .line 33
    sget v0, LEvents/CForEach;->STEP:I

    iput v0, p0, LEvents/CForEach;->length:I

    .line 34
    new-array v0, v0, [LObjects/CObject;

    iput-object v0, p0, LEvents/CForEach;->objects:[LObjects/CObject;

    return-void
.end method


# virtual methods
.method public addObject(LObjects/CObject;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pHo"
        }
    .end annotation

    .line 41
    iget v0, p0, LEvents/CForEach;->number:I

    iget v1, p0, LEvents/CForEach;->length:I

    if-lt v0, v1, :cond_1

    .line 43
    sget v0, LEvents/CForEach;->STEP:I

    add-int/2addr v1, v0

    new-array v0, v1, [LObjects/CObject;

    const/4 v1, 0x0

    .line 45
    :goto_0
    iget v2, p0, LEvents/CForEach;->length:I

    if-ge v1, v2, :cond_0

    .line 46
    iget-object v2, p0, LEvents/CForEach;->objects:[LObjects/CObject;

    aget-object v2, v2, v1

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 47
    :cond_0
    iput-object v0, p0, LEvents/CForEach;->objects:[LObjects/CObject;

    .line 48
    sget v0, LEvents/CForEach;->STEP:I

    add-int/2addr v2, v0

    iput v2, p0, LEvents/CForEach;->length:I

    .line 50
    :cond_1
    iget-object v0, p0, LEvents/CForEach;->objects:[LObjects/CObject;

    iget v1, p0, LEvents/CForEach;->number:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, LEvents/CForEach;->number:I

    aput-object p1, v0, v1

    return-void
.end method
