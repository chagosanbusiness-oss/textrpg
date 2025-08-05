.class public LRunLoop/CSaveGlobalText;
.super Ljava/lang/Object;
.source "CSaveGlobalText.java"


# instance fields
.field public rsMini:I

.field public text:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, LRunLoop/CSaveGlobalText;->text:Ljava/lang/String;

    const/4 v0, 0x0

    .line 28
    iput v0, p0, LRunLoop/CSaveGlobalText;->rsMini:I

    return-void
.end method
