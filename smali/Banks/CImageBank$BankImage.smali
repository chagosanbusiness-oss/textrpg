.class LBanks/CImageBank$BankImage;
.super LBanks/CImage;
.source "CImageBank.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LBanks/CImageBank;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "BankImage"
.end annotation


# instance fields
.field public slot:LBanks/CImageBank$BankSlot;

.field final synthetic this$0:LBanks/CImageBank;


# direct methods
.method public constructor <init>(LBanks/CImageBank;LBanks/CImageBank$BankSlot;LServices/CFile;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            "this$0",
            "slot",
            "file"
        }
    .end annotation

    .line 113
    iput-object p1, p0, LBanks/CImageBank$BankImage;->this$0:LBanks/CImageBank;

    invoke-direct {p0}, LBanks/CImage;-><init>()V

    .line 114
    iput-object p2, p0, LBanks/CImageBank$BankImage;->slot:LBanks/CImageBank$BankSlot;

    .line 120
    iget-boolean p1, p2, LBanks/CImageBank$BankSlot;->antialiased:Z

    sget p2, LRuntime/SurfaceView;->ES:I

    invoke-virtual {p0, p1, p3, p2}, LBanks/CImageBank$BankImage;->allocNative4(ZLServices/CFile;I)V

    return-void
.end method

.method public constructor <init>(LBanks/CImageBank;LBanks/CImageBank$BankSlot;[IIIIIII)V
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "this$0",
            "slot",
            "img",
            "xSpot",
            "ySpot",
            "xAP",
            "yAP",
            "width",
            "height"
        }
    .end annotation

    move-object v11, p0

    move-object v0, p2

    move-object v1, p1

    .line 154
    iput-object v1, v11, LBanks/CImageBank$BankImage;->this$0:LBanks/CImageBank;

    invoke-direct {p0}, LBanks/CImage;-><init>()V

    .line 155
    iput-object v0, v11, LBanks/CImageBank$BankImage;->slot:LBanks/CImageBank$BankSlot;

    .line 157
    iget-boolean v1, v0, LBanks/CImageBank$BankSlot;->antialiased:Z

    iget-short v2, v0, LBanks/CImageBank$BankSlot;->handle:S

    sget v10, LRuntime/SurfaceView;->ES:I

    move-object v0, p0

    move-object v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    invoke-virtual/range {v0 .. v10}, LBanks/CImageBank$BankImage;->allocNative2(ZS[IIIIIIII)V

    return-void
.end method


# virtual methods
.method public onDestroy()V
    .locals 3

    const/4 v0, 0x0

    .line 166
    :try_start_0
    new-instance v1, LBanks/CImageInfo;

    invoke-direct {v1}, LBanks/CImageInfo;-><init>()V

    .line 169
    invoke-virtual {p0}, LBanks/CImageBank$BankImage;->getXAP()I

    move-result v2

    iput v2, v1, LBanks/CImageInfo;->xAP:I

    .line 170
    invoke-virtual {p0}, LBanks/CImageBank$BankImage;->getYAP()I

    move-result v2

    iput v2, v1, LBanks/CImageInfo;->yAP:I

    .line 171
    invoke-virtual {p0}, LBanks/CImageBank$BankImage;->getXSpot()I

    move-result v2

    iput v2, v1, LBanks/CImageInfo;->xSpot:I

    .line 172
    invoke-virtual {p0}, LBanks/CImageBank$BankImage;->getYSpot()I

    move-result v2

    iput v2, v1, LBanks/CImageInfo;->ySpot:I

    .line 173
    invoke-virtual {p0}, LBanks/CImageBank$BankImage;->getResampling()Z

    move-result v2

    iput-boolean v2, v1, LBanks/CImageInfo;->antialias:Z

    .line 176
    iget-object v2, p0, LBanks/CImageBank$BankImage;->slot:LBanks/CImageBank$BankSlot;

    iput-object v1, v2, LBanks/CImageBank$BankSlot;->info_backup:LBanks/CImageInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 180
    iget-object v1, p0, LBanks/CImageBank$BankImage;->slot:LBanks/CImageBank$BankSlot;

    iput-object v0, v1, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    return-void

    :catchall_0
    move-exception v1

    iget-object v2, p0, LBanks/CImageBank$BankImage;->slot:LBanks/CImageBank$BankSlot;

    iput-object v0, v2, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    .line 181
    throw v1
.end method
