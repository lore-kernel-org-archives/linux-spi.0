Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107955;
	b=SK3scydXJEhRTEdlme0m31Qs+FHL/2AF9ZO4Ast/9YFOtVcwq2VwHA7A82/DH6cAUUK1
	 zHyHOO8xXVm+QFLbC7/+D58Hb2tNnrK/SODS+s0KVhfTginWo2KP9QeXR1b1nRMCL9t2t
	 zDuEZEWaeDo4VbV1yCCT5wnXk2Whmy8xTYQ+SWHVyGDpOJDGUHFKiQIEw/8PH3tCu1waC
	 dcPQh5akfXTLOaraxPj3SMk9SzV68Y5AA3LQ0wjK8mBpKMBZeTg2mHhjE+so4xIgbJ8g5
	 8GfG3fd0hG5smrh+t608Tp3WazWO53XRIOTvIktIWrNt6bHP7d57c5NAywcn2qY+92w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UK55OOIk4CHGVDF2qzCwLKDejCymDHEEanZqmnhR/fM=;
	b=Z8lt+AUAnmFwdzwhU9P2fDUPTG9fXepf7YJaTu8AtAF2o5VohDuIOZgNBGCVb8ulOjZP
	 uQsUtQB02vhwEnEXhRUdXjUQUrVKIsJfxsgbwY+p5nv/1Zd6hJpIea7ImH6is7y7PEHpa
	 uL/SGDL9JBs73qgHlr413SywSkSIQy2LOEHGmor0+F5HDNcn+QPLADwosIhDTIg8hiGOH
	 90AyyXfSsj1MVB7htiuS0BTmhS2EliDLIEAhIobqtQvBLDM3mwpe5rBHHCGNu3XMQ8oFt
	 kcDXQqjN7MMgZeyYZGrrnCcy7/F3s+/hDAGz1t6ZTzF3gltS+hpSxQai/lO+2ptSA4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SgV9Z6VZ;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90979606A68C
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 06:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90979606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SgV9Z6VZ
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f07a960666so87387775ad.1
        for <linux-spi@vger.kernel.org>; Mon, 30 Nov 2026 22:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796107954; x=1796712754; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UK55OOIk4CHGVDF2qzCwLKDejCymDHEEanZqmnhR/fM=;
        b=SgV9Z6VZw8Nhys7JWzIOvXUWWL8dFferlsIaiQvl6DLdoKybawqqstCiickpM+YUWA
         lVTmXNfgOKV2sI0wwse+aywS3UQpvP5yc8ciUmS7sREZZtlnq4tpXlqs1YVDj3QwfSta
         7xCXwir3HcafdSuoEcpqDru9PUfDEXtfj7yJw+FkZlKOSdxHfZIyQQkGuPPNoZGhXex0
         rUi8PzrVcvwczN3Ggsr0ZGlfhHlN5Lo6Z5pZt0sindAbSiD8NHRRgviulTPaMQTgypwb
         N3F9SMSao1kZQQKV+Ic4ZsM+H3cFYV5rl2sj8ROyddL5dTxU1xnYlKZ7bejNd6qPRQad
         Q3Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107954; x=1796712754;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UK55OOIk4CHGVDF2qzCwLKDejCymDHEEanZqmnhR/fM=;
        b=GV2zvd+kvonGycOMtgkst9smleiCyn9f/MNFrV9kdk74OxSEds/O2xZKGjzLscfifL
         NcnzPdK9pUThPcAss4Qk8C4GyT6xgDkxy5V+Btvc4U0tWh7oym0ciEZC79FlceRzd9zC
         pF4hNnLLfZ1Zn6kztq1MpZL6rvKK7A1yzFsJ2ITDVYgoYUGCQuz1NoL70Kz5VASshwE2
         mmlFuiEJkIMfkwLZRwlwGn6gACf3ftNgM3N8/c5XtRj+FaV/FU3nFeuMz60e8A9Z00Ea
         psR3aYKct+GOtRUsUhuo45BENdG4RESEWA56vgaHPBTjGVYzsf7ucRnJNj9KVkhLHZtL
         CsQw==
X-Gm-Message-State: APuU4Z+CRVeeEQgzTToV8/DOpWd9lwWRN1FlaTwNO1JL3k7QBFREj3yj
	ewfvSE/UhdPZpAAKo7zgMwrudV7uF3bed0wMlRRDtHwHbQE2EQBvC5UF
X-Gm-Gg: AZFdTZc765+aPpijpx/i2iJ+916WBaroe/laIXx4XgL0a8x/fhr89oRGZ/3hd+GONb6
	gW2nwMFt5LscvFO7TJUdT6MHo91Cp8kLpoIffn/uWNve+pkiUhjJEvMkBFMb+s5N1xMAGBo/Qo0
	SHsqkKjLG/AuRpTzgxT4gnWn44wym36HTpVMemVIZpyPvtIN3pyADSpgKtW5FscY9yQl34clHnh
	Gk9xs28Ig74na28Axq7c7yFQNtx7Bq6yx/iub4QDuwtteNkpdX+WFjWRa4/llzpKZukmySqgFPh
	C7aZFfWTiFdlGk4Tzs/MGv5SW47AoVAm9SzXgQDMQPlyz3iCirHR5INi5I6/UzzqAc6b+YFDTcS
	7Mz8GxvTQ3D3c9xbyz7adslcOrbBzEEZ9ec/dkGxXTbeEjAwWPJ6y6QXKxvZ/2Yxwy5nALAnffc
	JPeZBpTmPVHHMZv2QM1GN71hgyr1jhsfqCNiuipAzqg5dBtK/Ano7cZCMd+Vk+xsntpYLxRSy+X
	p9MSnO1LWwdTwlHbeNb7FyqtKO7bjdB0sGAUeIygF/viteEdV/bIeuktlY5eiEL5FMWzTBzB2bA
	fgjYKmkyTPFTPC9aEtMksYdY1o+tAhrw4TdrNgNaP2hPBfRZvA==
X-Received: by 2002:a17:903:41c6:b0:2ed:f9c:3e5b with SMTP id d9443c01a7336-2f03f17d5e7mr398819275ad.52.1796107953666;
        Mon, 30 Nov 2026 22:52:33 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120769sm179187345ad.57.2026.11.30.22.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:52:33 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
	by twhmp6px (Postfix) with ESMTPS id C37114168D41;
	Tue,  1 Dec 2026 14:52:30 +0800 (CST)
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org,
	linux-api@vger.kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	alvinzhou@mxic.com.tw
Subject: [PATCH v2 2/3] spi: spidev_test: Add an option to request DTR transfers
Date: Tue,  1 Dec 2026 14:52:01 +0800
Message-Id: <20261201065202.2667609-3-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201065202.2667609-1-chengminglin@mxic.com.tw>
References: <20261201065202.2667609-1-chengminglin@mxic.com.tw>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add a -x/--dtr option setting SPI_IOC_XFER_DTR on every transfer of the
message, so that Double Transfer Rate transfers can be exercised with
spidev_test. Like the bus width options, it applies to all the
transfers. Report it along with the other device settings.

The message is then sent with SPI_IOC_MESSAGE_FLAGS, so that the
request cannot be silently ignored. Kernels without
SPI_IOC_MESSAGE_FLAGS and controllers without DTR support both reject
it, in which case spidev_test reports that the message could not be
sent.

Signed-off-by: Cheng Ming Lin <chengminglin@mxic.com.tw>
---
 tools/spi/spidev_test.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/tools/spi/spidev_test.c b/tools/spi/spidev_test.c
index 5bd3159f6..5eee86131 100644
--- a/tools/spi/spidev_test.c
+++ b/tools/spi/spidev_test.c
@@ -41,6 +41,7 @@ static char *output_file;
 static uint32_t speed = 500000;
 static uint16_t delay;
 static uint16_t word_delay;
+static int dtr;
 static int verbose;
 static int transfer_size = -1;
 static int transfers = 1;
@@ -169,6 +170,7 @@ static void transfer(int fd, uint8_t const * const tx, uint8_t const * const rx,
 			.word_delay_usecs = word_delay,
 			.speed_hz = speed,
 			.bits_per_word = bits,
+			.flags = dtr ? SPI_IOC_XFER_DTR : 0,
 		};
 
 		if (tx_buf)
@@ -199,7 +201,10 @@ static void transfer(int fd, uint8_t const * const tx, uint8_t const * const rx,
 		}
 	}
 
-	ret = ioctl(fd, SPI_IOC_MESSAGE(effective_transfers), tr);
+	if (dtr)
+		ret = ioctl(fd, SPI_IOC_MESSAGE_FLAGS(effective_transfers), tr);
+	else
+		ret = ioctl(fd, SPI_IOC_MESSAGE(effective_transfers), tr);
 	free(tr);
 	if (ret < 0) {
 		const size_t dump_len = min_t(size_t, len, 256);
@@ -211,6 +216,8 @@ static void transfer(int fd, uint8_t const * const tx, uint8_t const * const rx,
 				printf("... (%zu more bytes)\n", len - dump_len);
 		}
 		errno = saved_errno;
+		if (dtr && errno == ENOTTY)
+			pabort("this kernel does not support DTR requests");
 		pabort("can't send spi message");
 	}
 
@@ -244,7 +251,7 @@ static void transfer(int fd, uint8_t const * const tx, uint8_t const * const rx,
 
 static void print_usage(const char *prog)
 {
-	printf("Usage: %s [-2348CDFHILMNOPRSTZbcdiloprstvwz]\n", prog);
+	printf("Usage: %s [-2348CDFHILMNOPRSTZbcdiloprstvwxz]\n", prog);
 	puts("general device settings:\n"
 		 "  -D --device         device to use (default /dev/spidev1.1)\n"
 		 "  -s --speed          max speed (Hz)\n"
@@ -262,6 +269,7 @@ static void print_usage(const char *prog)
 		 "  -2 --dual           dual transfer\n"
 		 "  -4 --quad           quad transfer\n"
 		 "  -8 --octal          octal transfer\n"
+		 "  -x --dtr            double transfer rate\n"
 		 "  -3 --3wire          SI/SO signals shared\n"
 		 "  -Z --3wire-hiz      high impedance turnaround\n"
 		 "data:\n"
@@ -318,12 +326,13 @@ static void parse_opts(int argc, char *argv[])
 			{ "mosi-idle-low", 0, 0, 'M' },
 			{ "predictable",   1, 0, 'P' },
 			{ "transfers",     1, 0, 'T' },
+			{ "dtr",           0, 0, 'x' },
 			{ "verbose",       0, 0, 'v' },
 			{ NULL, 0, 0, 0 },
 		};
 		int c;
 
-		c = getopt_long(argc, argv, "D:s:d:w:b:i:o:lctrHOLC3ZFMNR248p:P:T:vS:zI:",
+		c = getopt_long(argc, argv, "D:s:d:w:b:i:o:lctrHOLC3ZFMNR248p:P:T:vS:zI:x",
 				lopts, NULL);
 
 		if (c == -1)
@@ -429,6 +438,9 @@ static void parse_opts(int argc, char *argv[])
 		case 'I':
 			iterations = atoi(optarg);
 			break;
+		case 'x':
+			dtr = 1;
+			break;
 		default:
 			print_usage(argv[0]);
 		}
@@ -648,6 +660,8 @@ int main(int argc, char *argv[])
 	printf("spi mode: 0x%x\n", mode);
 	printf("bits per word: %u\n", bits);
 	printf("max speed: %u Hz (%u kHz)\n", speed, speed/1000);
+	if (dtr)
+		printf("dtr: on\n");
 
 	if (input_tx)
 		transfer_escaped_string(fd, input_tx);
-- 
2.25.1

