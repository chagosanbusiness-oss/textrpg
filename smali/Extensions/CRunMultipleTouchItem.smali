.class public LExtensions/CRunMultipleTouchItem;
.super Ljava/lang/Object;
.source "CRunMultipleTouchItem.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field public dragX:F

.field public dragY:F

.field public free:Z

.field public id:I

.field public startX:F

.field public startY:F

.field public x:F

.field public y:F


# direct methods
.method public constructor <init>(IFF)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "id",
            "x",
            "y"
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput p1, p0, LExtensions/CRunMultipleTouchItem;->id:I

    .line 37
    iput p2, p0, LExtensions/CRunMultipleTouchItem;->x:F

    iput p2, p0, LExtensions/CRunMultipleTouchItem;->dragX:F

    iput p2, p0, LExtensions/CRunMultipleTouchItem;->startX:F

    .line 38
    iput p3, p0, LExtensions/CRunMultipleTouchItem;->y:F

    iput p3, p0, LExtensions/CRunMultipleTouchItem;->dragY:F

    iput p3, p0, LExtensions/CRunMultipleTouchItem;->startY:F

    const/4 p1, 0x0

    .line 40
    iput-boolean p1, p0, LExtensions/CRunMultipleTouchItem;->free:Z

    return-void
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 1

    .line 47
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const-string v0, "Not clonnable ..."

    .line 51
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method
