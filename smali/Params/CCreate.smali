.class public abstract LParams/CCreate;
.super LParams/CPosition;
.source "CCreate.java"


# instance fields
.field public cdpHFII:S

.field public cdpOi:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, LParams/CPosition;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract load(LApplication/CRunApp;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation
.end method
