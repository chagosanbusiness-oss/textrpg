.class public LApplication/CRunApp$MenuEntry;
.super Ljava/lang/Object;
.source "CRunApp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LApplication/CRunApp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MenuEntry"
.end annotation


# instance fields
.field public disabled:Z

.field public id:Ljava/lang/String;

.field public item:Landroid/view/MenuItem;

.field final synthetic this$0:LApplication/CRunApp;

.field public title:Ljava/lang/String;


# direct methods
.method public constructor <init>(LApplication/CRunApp;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 189
    iput-object p1, p0, LApplication/CRunApp$MenuEntry;->this$0:LApplication/CRunApp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
