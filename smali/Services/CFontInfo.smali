.class public LServices/CFontInfo;
.super Ljava/lang/Object;
.source "CFontInfo.java"


# instance fields
.field public font:Landroid/graphics/Typeface;

.field public lfFaceName:Ljava/lang/String;

.field public lfHeight:I

.field public lfItalic:B

.field public lfStrikeOut:B

.field public lfUnderline:B

.field public lfWeight:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 35
    iput v0, p0, LServices/CFontInfo;->lfHeight:I

    .line 36
    iput v0, p0, LServices/CFontInfo;->lfWeight:I

    .line 37
    iput-byte v0, p0, LServices/CFontInfo;->lfItalic:B

    .line 38
    iput-byte v0, p0, LServices/CFontInfo;->lfUnderline:B

    .line 39
    iput-byte v0, p0, LServices/CFontInfo;->lfStrikeOut:B

    const/4 v0, 0x0

    .line 40
    iput-object v0, p0, LServices/CFontInfo;->lfFaceName:Ljava/lang/String;

    .line 41
    iput-object v0, p0, LServices/CFontInfo;->font:Landroid/graphics/Typeface;

    return-void
.end method


# virtual methods
.method public copy(LServices/CFontInfo;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "f"
        }
    .end annotation

    .line 48
    iget v0, p1, LServices/CFontInfo;->lfHeight:I

    iput v0, p0, LServices/CFontInfo;->lfHeight:I

    .line 49
    iget v0, p1, LServices/CFontInfo;->lfWeight:I

    iput v0, p0, LServices/CFontInfo;->lfWeight:I

    .line 50
    iget-byte v0, p1, LServices/CFontInfo;->lfItalic:B

    iput-byte v0, p0, LServices/CFontInfo;->lfItalic:B

    .line 51
    iget-byte v0, p1, LServices/CFontInfo;->lfUnderline:B

    iput-byte v0, p0, LServices/CFontInfo;->lfUnderline:B

    .line 52
    iget-byte v0, p1, LServices/CFontInfo;->lfStrikeOut:B

    iput-byte v0, p0, LServices/CFontInfo;->lfStrikeOut:B

    .line 53
    iget-object p1, p1, LServices/CFontInfo;->lfFaceName:Ljava/lang/String;

    iput-object p1, p0, LServices/CFontInfo;->lfFaceName:Ljava/lang/String;

    return-void
.end method

.method public createFont()Landroid/graphics/Typeface;
    .locals 5

    .line 69
    iget-object v0, p0, LServices/CFontInfo;->font:Landroid/graphics/Typeface;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 70
    iput-object v1, p0, LServices/CFontInfo;->font:Landroid/graphics/Typeface;

    .line 72
    :cond_0
    iget-object v0, p0, LServices/CFontInfo;->font:Landroid/graphics/Typeface;

    if-nez v0, :cond_8

    .line 74
    iget-object v0, p0, LServices/CFontInfo;->lfFaceName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 75
    iget-object v2, p0, LServices/CFontInfo;->lfFaceName:Ljava/lang/String;

    const-string v3, "Arial"

    invoke-virtual {v2, v3}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v0

    :goto_0
    const/4 v0, 0x0

    .line 80
    iget-byte v2, p0, LServices/CFontInfo;->lfItalic:B

    const/16 v3, 0x1f4

    if-eqz v2, :cond_2

    iget v4, p0, LServices/CFontInfo;->lfWeight:I

    if-lt v4, v3, :cond_2

    const/4 v0, 0x3

    goto :goto_1

    :cond_2
    if-eqz v2, :cond_3

    const/4 v0, 0x2

    .line 90
    :cond_3
    iget v2, p0, LServices/CFontInfo;->lfWeight:I

    if-lt v2, v3, :cond_4

    const/4 v0, 0x1

    :cond_4
    :goto_1
    if-eqz v1, :cond_7

    .line 103
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v2, v2, LRuntime/MMFRuntime;->fontUtils:LServices/FontUtils;

    invoke-virtual {v2, v1}, LServices/FontUtils;->isFontInternal(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 104
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->fontUtils:LServices/FontUtils;

    invoke-virtual {v0, v1}, LServices/FontUtils;->InternalFontPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, LServices/CFontInfo;->font:Landroid/graphics/Typeface;

    goto :goto_2

    .line 106
    :cond_5
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v2, v2, LRuntime/MMFRuntime;->fontUtils:LServices/FontUtils;

    iget-boolean v2, v2, LServices/FontUtils;->packed:Z

    if-eqz v2, :cond_6

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v2, v2, LRuntime/MMFRuntime;->fontUtils:LServices/FontUtils;

    invoke-virtual {v2, v1}, LServices/FontUtils;->isFontPacked(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 107
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v2, v2, LRuntime/MMFRuntime;->fontUtils:LServices/FontUtils;

    iget-byte v3, p0, LServices/CFontInfo;->lfItalic:B

    iget v4, p0, LServices/CFontInfo;->lfWeight:I

    invoke-virtual {v2, v1, v3, v4, v0}, LServices/FontUtils;->loadFontFromAssets(Ljava/lang/String;III)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, LServices/CFontInfo;->font:Landroid/graphics/Typeface;

    goto :goto_2

    .line 110
    :cond_6
    invoke-static {v1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, LServices/CFontInfo;->font:Landroid/graphics/Typeface;

    goto :goto_2

    .line 113
    :cond_7
    invoke-static {v1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, LServices/CFontInfo;->font:Landroid/graphics/Typeface;

    .line 115
    :cond_8
    :goto_2
    iget-object v0, p0, LServices/CFontInfo;->font:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public equals(LServices/CFontInfo;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "f"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 60
    :cond_0
    iget v1, p0, LServices/CFontInfo;->lfHeight:I

    iget v2, p1, LServices/CFontInfo;->lfHeight:I

    if-ne v1, v2, :cond_1

    iget v1, p0, LServices/CFontInfo;->lfWeight:I

    iget v2, p1, LServices/CFontInfo;->lfWeight:I

    if-ne v1, v2, :cond_1

    iget-byte v1, p0, LServices/CFontInfo;->lfItalic:B

    iget-byte v2, p1, LServices/CFontInfo;->lfItalic:B

    if-ne v1, v2, :cond_1

    iget-byte v1, p0, LServices/CFontInfo;->lfUnderline:B

    iget-byte v2, p1, LServices/CFontInfo;->lfUnderline:B

    if-ne v1, v2, :cond_1

    iget-byte v1, p0, LServices/CFontInfo;->lfStrikeOut:B

    iget-byte v2, p1, LServices/CFontInfo;->lfStrikeOut:B

    if-ne v1, v2, :cond_1

    iget-object v1, p0, LServices/CFontInfo;->lfFaceName:Ljava/lang/String;

    iget-object p1, p1, LServices/CFontInfo;->lfFaceName:Ljava/lang/String;

    .line 65
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method public read(Ljava/io/DataInputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "stream"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 128
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, LServices/CFontInfo;->lfHeight:I

    .line 129
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, LServices/CFontInfo;->lfWeight:I

    .line 130
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v0

    iput-byte v0, p0, LServices/CFontInfo;->lfItalic:B

    .line 131
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v0

    iput-byte v0, p0, LServices/CFontInfo;->lfUnderline:B

    .line 132
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v0

    iput-byte v0, p0, LServices/CFontInfo;->lfStrikeOut:B

    .line 133
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LServices/CFontInfo;->lfFaceName:Ljava/lang/String;

    return-void
.end method

.method public write(Ljava/io/DataOutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "stream"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 119
    iget v0, p0, LServices/CFontInfo;->lfHeight:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 120
    iget v0, p0, LServices/CFontInfo;->lfWeight:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 121
    iget-byte v0, p0, LServices/CFontInfo;->lfItalic:B

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 122
    iget-byte v0, p0, LServices/CFontInfo;->lfUnderline:B

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 123
    iget-byte v0, p0, LServices/CFontInfo;->lfStrikeOut:B

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 124
    iget-object v0, p0, LServices/CFontInfo;->lfFaceName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    return-void
.end method
