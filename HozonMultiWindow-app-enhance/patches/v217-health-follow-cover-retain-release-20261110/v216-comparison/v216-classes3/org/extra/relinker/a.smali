.class public Lorg/extra/relinker/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lorg/extra/relinker/c$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/extra/relinker/a$a;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(Ljava/io/InputStream;Ljava/io/OutputStream;)J
    .registers 8

    const/16 v0, 0x1000

    new-array v0, v0, [B

    const-wide/16 v1, 0x0

    .line 176
    :goto_6
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_11

    .line 183
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    return-wide v1

    :cond_11
    const/4 v4, 0x0

    .line 184
    invoke-virtual {p2, v0, v4, v3}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v3, v3

    add-long/2addr v1, v3

    goto :goto_6
.end method

.method private a(Landroid/content/Context;[Ljava/lang/String;Ljava/lang/String;Lorg/extra/relinker/d;)Lorg/extra/relinker/a$a;
    .registers 21

    move-object/from16 v0, p2

    .line 12
    invoke-direct/range {p0 .. p1}, Lorg/extra/relinker/a;->a(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v6, v3

    move v5, v4

    :goto_b
    if-ge v5, v2, :cond_87

    aget-object v7, v1, v5

    move v8, v4

    :goto_10
    add-int/lit8 v9, v8, 0x1

    const/4 v10, 0x5

    const/4 v11, 0x1

    if-ge v8, v10, :cond_24

    .line 16
    :try_start_16
    new-instance v8, Ljava/util/zip/ZipFile;

    new-instance v12, Ljava/io/File;

    invoke-direct {v12, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v8, v12, v11}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;I)V
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_20} :catch_22

    move-object v6, v8

    goto :goto_24

    :catch_22
    move v8, v9

    goto :goto_10

    :cond_24
    :goto_24
    if-nez v6, :cond_2b

    move-object/from16 v13, p3

    move-object/from16 v10, p4

    goto :goto_83

    :cond_2b
    move v8, v4

    :goto_2c
    add-int/lit8 v9, v8, 0x1

    if-ge v8, v10, :cond_7c

    .line 31
    array-length v8, v0

    move v12, v4

    :goto_32
    if-ge v12, v8, :cond_75

    aget-object v13, v0, v12

    .line 32
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "lib"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-char v15, Ljava/io/File;->separatorChar:C

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-char v13, Ljava/io/File;->separatorChar:C

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-object/from16 v13, p3

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x2

    new-array v15, v15, [Ljava/lang/Object;

    aput-object v14, v15, v4

    aput-object v7, v15, v11

    const-string v4, "Looking for %s in APK %s..."

    move-object/from16 v10, p4

    .line 35
    invoke-virtual {v10, v4, v15}, Lorg/extra/relinker/d;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 37
    invoke-virtual {v6, v14}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v4

    if-eqz v4, :cond_70

    .line 40
    new-instance v0, Lorg/extra/relinker/a$a;

    invoke-direct {v0, v6, v4}, Lorg/extra/relinker/a$a;-><init>(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)V

    return-object v0

    :cond_70
    add-int/lit8 v12, v12, 0x1

    const/4 v4, 0x0

    const/4 v10, 0x5

    goto :goto_32

    :cond_75
    move-object/from16 v13, p3

    move-object/from16 v10, p4

    move v8, v9

    const/4 v10, 0x5

    goto :goto_2c

    :cond_7c
    move-object/from16 v13, p3

    move-object/from16 v10, p4

    .line 46
    :try_start_80
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->close()V
    :try_end_83
    .catch Ljava/io/IOException; {:try_start_80 .. :try_end_83} :catch_83

    :catch_83
    :goto_83
    add-int/lit8 v5, v5, 0x1

    const/4 v4, 0x0

    goto :goto_b

    :cond_87
    return-object v3
.end method

.method private a(Ljava/io/Closeable;)V
    .registers 2

    if-eqz p1, :cond_5

    .line 185
    :try_start_2
    invoke-interface {p1}, Ljava/io/Closeable;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_5} :catch_5

    :catch_5
    :cond_5
    return-void
.end method

.method private a(Landroid/content/Context;)[Ljava/lang/String;
    .registers 6

    .line 1
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 3
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/16 v3, 0x15

    if-lt v0, v3, :cond_20

    iget-object v0, p1, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    if-eqz v0, :cond_20

    array-length v3, v0

    if-eqz v3, :cond_20

    .line 6
    array-length v3, v0

    add-int/2addr v3, v2

    new-array v3, v3, [Ljava/lang/String;

    .line 7
    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    aput-object p1, v3, v1

    .line 8
    array-length p1, v0

    invoke-static {v0, v1, v3, v2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v3

    :cond_20
    new-array v0, v2, [Ljava/lang/String;

    .line 11
    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    aput-object p1, v0, v1

    return-object v0
.end method


# virtual methods
.method public a(Landroid/content/Context;[Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lorg/extra/relinker/d;)V
    .registers 15

    const/4 v0, 0x0

    .line 47
    :try_start_1
    invoke-direct {p0, p1, p2, p3, p5}, Lorg/extra/relinker/a;->a(Landroid/content/Context;[Ljava/lang/String;Ljava/lang/String;Lorg/extra/relinker/d;)Lorg/extra/relinker/a$a;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_97

    if-eqz p1, :cond_8e

    const/4 p2, 0x0

    move v1, p2

    :goto_9
    add-int/lit8 v2, v1, 0x1

    const/4 v3, 0x5

    if-ge v1, v3, :cond_81

    :try_start_e
    const-string v1, "Found %s! Extracting..."

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    aput-object p3, v4, p2

    .line 55
    invoke-virtual {p5, v1, v4}, Lorg/extra/relinker/d;->a(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_18
    .catchall {:try_start_e .. :try_end_18} :catchall_94

    .line 57
    :try_start_18
    invoke-virtual {p4}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_25

    invoke-virtual {p4}, Ljava/io/File;->createNewFile()Z

    move-result v1
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_22} :catch_7f
    .catchall {:try_start_18 .. :try_end_22} :catchall_94

    if-nez v1, :cond_25

    goto :goto_7f

    .line 68
    :cond_25
    :try_start_25
    iget-object v1, p1, Lorg/extra/relinker/a$a;->a:Ljava/util/zip/ZipFile;

    iget-object v4, p1, Lorg/extra/relinker/a$a;->b:Ljava/util/zip/ZipEntry;

    invoke-virtual {v1, v4}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_2d
    .catch Ljava/io/FileNotFoundException; {:try_start_25 .. :try_end_2d} :catch_77
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_2d} :catch_71
    .catchall {:try_start_25 .. :try_end_2d} :catchall_68

    .line 69
    :try_start_2d
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, p4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_32
    .catch Ljava/io/FileNotFoundException; {:try_start_2d .. :try_end_32} :catch_78
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_32} :catch_72
    .catchall {:try_start_2d .. :try_end_32} :catchall_66

    .line 70
    :try_start_32
    invoke-direct {p0, v1, v4}, Lorg/extra/relinker/a;->a(Ljava/io/InputStream;Ljava/io/OutputStream;)J

    move-result-wide v5

    .line 71
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/FileDescriptor;->sync()V

    .line 72
    invoke-virtual {p4}, Ljava/io/File;->length()J

    move-result-wide v7
    :try_end_41
    .catch Ljava/io/FileNotFoundException; {:try_start_32 .. :try_end_41} :catch_79
    .catch Ljava/io/IOException; {:try_start_32 .. :try_end_41} :catch_73
    .catchall {:try_start_32 .. :try_end_41} :catchall_63

    cmp-long v5, v5, v7

    if-eqz v5, :cond_4c

    .line 83
    :try_start_45
    invoke-direct {p0, v1}, Lorg/extra/relinker/a;->a(Ljava/io/Closeable;)V

    .line 84
    invoke-direct {p0, v4}, Lorg/extra/relinker/a;->a(Ljava/io/Closeable;)V

    goto :goto_7f

    .line 85
    :cond_4c
    invoke-direct {p0, v1}, Lorg/extra/relinker/a;->a(Ljava/io/Closeable;)V

    .line 86
    invoke-direct {p0, v4}, Lorg/extra/relinker/a;->a(Ljava/io/Closeable;)V

    .line 90
    invoke-virtual {p4, v3, p2}, Ljava/io/File;->setReadable(ZZ)Z

    .line 91
    invoke-virtual {p4, v3, p2}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 92
    invoke-virtual {p4, v3}, Ljava/io/File;->setWritable(Z)Z
    :try_end_5b
    .catchall {:try_start_45 .. :try_end_5b} :catchall_94

    .line 99
    :try_start_5b
    iget-object p1, p1, Lorg/extra/relinker/a$a;->a:Ljava/util/zip/ZipFile;

    if-eqz p1, :cond_62

    .line 100
    invoke-virtual {p1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_62
    .catch Ljava/io/IOException; {:try_start_5b .. :try_end_62} :catch_62

    :catch_62
    :cond_62
    return-void

    :catchall_63
    move-exception p2

    move-object v0, v4

    goto :goto_6a

    :catchall_66
    move-exception p2

    goto :goto_6a

    :catchall_68
    move-exception p2

    move-object v1, v0

    .line 101
    :goto_6a
    :try_start_6a
    invoke-direct {p0, v1}, Lorg/extra/relinker/a;->a(Ljava/io/Closeable;)V

    .line 102
    invoke-direct {p0, v0}, Lorg/extra/relinker/a;->a(Ljava/io/Closeable;)V

    .line 103
    throw p2

    :catch_71
    move-object v1, v0

    :catch_72
    move-object v4, v0

    .line 104
    :catch_73
    invoke-direct {p0, v1}, Lorg/extra/relinker/a;->a(Ljava/io/Closeable;)V

    goto :goto_7c

    :catch_77
    move-object v1, v0

    :catch_78
    move-object v4, v0

    .line 106
    :catch_79
    invoke-direct {p0, v1}, Lorg/extra/relinker/a;->a(Ljava/io/Closeable;)V

    .line 105
    :goto_7c
    invoke-direct {p0, v4}, Lorg/extra/relinker/a;->a(Ljava/io/Closeable;)V

    :catch_7f
    :goto_7f
    move v1, v2

    goto :goto_9

    :cond_81
    const-string p2, "FATAL! Couldn\'t extract the library from the APK!"

    .line 117
    invoke-virtual {p5, p2}, Lorg/extra/relinker/d;->a(Ljava/lang/String;)V
    :try_end_86
    .catchall {:try_start_6a .. :try_end_86} :catchall_94

    .line 120
    :try_start_86
    iget-object p1, p1, Lorg/extra/relinker/a$a;->a:Ljava/util/zip/ZipFile;

    if-eqz p1, :cond_8d

    .line 121
    invoke-virtual {p1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_8d
    .catch Ljava/io/IOException; {:try_start_86 .. :try_end_8d} :catch_8d

    :catch_8d
    :cond_8d
    return-void

    .line 122
    :cond_8e
    :try_start_8e
    new-instance p2, Lorg/extra/relinker/b;

    invoke-direct {p2, p3}, Lorg/extra/relinker/b;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_94
    .catchall {:try_start_8e .. :try_end_94} :catchall_94

    :catchall_94
    move-exception p2

    move-object v0, p1

    goto :goto_98

    :catchall_97
    move-exception p2

    :goto_98
    if-eqz v0, :cond_a1

    .line 169
    :try_start_9a
    iget-object p1, v0, Lorg/extra/relinker/a$a;->a:Ljava/util/zip/ZipFile;

    if-eqz p1, :cond_a1

    .line 170
    invoke-virtual {p1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_a1
    .catch Ljava/io/IOException; {:try_start_9a .. :try_end_a1} :catch_a1

    .line 173
    :catch_a1
    :cond_a1
    throw p2
.end method
