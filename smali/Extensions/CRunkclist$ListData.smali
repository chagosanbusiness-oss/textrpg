.class public LExtensions/CRunkclist$ListData;
.super Ljava/lang/Object;
.source "CRunkclist.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LExtensions/CRunkclist;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ListData"
.end annotation


# instance fields
.field public data:Ljava/lang/String;

.field public storage:I

.field final synthetic this$0:LExtensions/CRunkclist;


# direct methods
.method public constructor <init>(LExtensions/CRunkclist;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 107
    iput-object p1, p0, LExtensions/CRunkclist$ListData;->this$0:LExtensions/CRunkclist;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getData()Ljava/lang/String;
    .locals 1

    .line 112
    iget-object v0, p0, LExtensions/CRunkclist$ListData;->data:Ljava/lang/String;

    return-object v0
.end method

.method public getStorage()I
    .locals 1

    .line 118
    iget v0, p0, LExtensions/CRunkclist$ListData;->storage:I

    return v0
.end method

.method public setData(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "data"
        }
    .end annotation

    .line 115
    iput-object p1, p0, LExtensions/CRunkclist$ListData;->data:Ljava/lang/String;

    return-void
.end method

.method public setStorage(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "storage"
        }
    .end annotation

    .line 121
    iput p1, p0, LExtensions/CRunkclist$ListData;->storage:I

    return-void
.end method
