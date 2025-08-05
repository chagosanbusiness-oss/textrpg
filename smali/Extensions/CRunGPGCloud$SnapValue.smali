.class LExtensions/CRunGPGCloud$SnapValue;
.super Ljava/lang/Object;
.source "CRunGPGCloud.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LExtensions/CRunGPGCloud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SnapValue"
.end annotation


# instance fields
.field public Description:Ljava/lang/String;

.field public FileName:Ljava/lang/String;

.field public Icon:Ljava/lang/String;

.field public LastModify:J

.field public PlayedTime:J

.field public Player:Ljava/lang/String;

.field public Title:Ljava/lang/String;

.field final synthetic this$0:LExtensions/CRunGPGCloud;


# direct methods
.method constructor <init>(LExtensions/CRunGPGCloud;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 128
    iput-object p1, p0, LExtensions/CRunGPGCloud$SnapValue;->this$0:LExtensions/CRunGPGCloud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
