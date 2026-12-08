Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740973;
	b=AHjFnIaJXReLZmwdtiKzbV/ym8tmwKtx3Iefetfm0I7XYatwHkWx9LETd/M4XG5oZ0y4
	 r2JDwg2el78AOFbKXCUymlVNakz0fw+fe279tf2q5ywgyBTB3DuO2KpLosj5ub2xOYbp3
	 k5iqQL90EEuieraeaKFjrygye/LkdSR6v5JQaf2vnmNBvjdIrmJdDFYvHOd6znU/YDCKt
	 WLvoIyI/mPw9qYlKogGBe4yhxA0vzy6/1VRq/43+bDOVrKSfNteMv7CrCOM4M+d6LyAor
	 YmyyXcmrAjybyjIhdFKiuBPPQ/hlF/qi22vIkM4T9EocPud+VRA236Sve5T2PpweL5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B0bQeQBS4w5BIgYhIsPBAEho0I6vgT6AJgA/SXblSoQ=;
	b=GxVZFZ0K3BrOa4OEvOuj6v9DBEZFelSB1iZZh0ouwCSgW21eqBuUus+lZsAf4JDqKFei
	 MbJApY9qnddhbnojiR5WfL+gq1jDCKbkgDOIKHiNQBPF60dJuONvhDa/GNJCLgWGqLah2
	 8hAsjIJ+4qt5VaXm0xwFQZm3vZhsHbmDd/bcTkvuZL2mJ2R4j5Usea+83cVjD9fwV6bUv
	 SdzhVltq0NhLZHWhMnyODvNnx6mEfHY5TvYNM564MurcUD2ybjJTYlaSBbzqmeomE71TQ
	 jPoWHY8gk8Nx6AQf95lwu3kyiZS+mpzgUtADMf353tUQ9sw7ESxJZMiow101Pdsu3LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z60ZN56P;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B21A1606A31D
	for <linux-spi@vger.kernel.org>; Tue,  8 Dec 2026 14:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B21A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z60ZN56P
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so36413895e9.0
        for <linux-spi@vger.kernel.org>; Tue, 08 Dec 2026 06:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796740971; x=1797345771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B0bQeQBS4w5BIgYhIsPBAEho0I6vgT6AJgA/SXblSoQ=;
        b=z60ZN56PL9kfC0fltBCASmUY8ldUy3gI9/I/ZtDrFh4w/bWAN62PKGlq2inTStSfLq
         MkkIn/kOE2GD3LmIAPC9Cpz/OGLORlHF0lSJUvUT3OPvBRSVTC24nDP6g9dOA2yKlCRQ
         4DHXITiUJFF7B0jqDk1x+mxrY0n6RFzvp5mYyfgselBLfMgYXvBE4SxptXcS1uKNT4uZ
         yuFRhIOVSinZCphtQJ96vgSF+TW5WwI2mb6aBSwLWhkh8nZrSfzU5Bub0SXmuZcLRlAm
         jmxB1c9Lqrh2id4I+E7N7MUZR/80/b3Y8pCHN4jLpPQZkTeIoMvcI2KrPQ3T5YwXUCNr
         n7RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740971; x=1797345771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B0bQeQBS4w5BIgYhIsPBAEho0I6vgT6AJgA/SXblSoQ=;
        b=gWdzuKYlBWdFzXuj10soe+5LuUcKNFhoYwNsu8Uq6B5tg4WUb7FwictPK0Qd0Iw9PT
         7aQ38tdd7B/c8zUeWdhhvzMMx34L3uiEQLAUYGPTVkHSDmObncyfmxrWngudm09vZ8wI
         UVjL39dihPFbQmjPxyNl7ay3Vx0Zaz+UTm6tMxy/3F5u5qqZwa+Jtcu7DK3I0ySZi+CU
         KsqU8eCGqPJzcmFl9tkIKoVkbRDpscaIpLXusPES6odx00gC0+Aq10ZGTQcMMwPwunCw
         XbZWGkzR0JYeG7E165h+42a3Idxw/xxR7lbY3pPvYCSTSdhbocdlIxcM72Si3/k7NBY8
         EaXg==
X-Forwarded-Encrypted: i=1; AL+hErEsziXh+JYS6tThSXhycyaOpC4mPvJ2oOoy3DUv54uUXLpXT/Kaxl1o9+cIGQsZmCeIPUudtjqForw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZBjdncLy9Z4yiUJMUrfqV4nL+RD3z63HZHe9zGBP47IBzCE5B
	WStHfzw7KXmru2FtIpzK0QC28dN3yL/ANj1/+LH+28bn0x3N6ZM10M22
X-Gm-Gg: AZFdTZfDOHgf7p9l6Nop5Bxxb6maCMgufiW2zkJCzveb22S3xTs0uFcNv+Noc4TCeRh
	CDg42tu09bbaDHypjTzQzyI+EppNq0LaO7bfXKvxMCEJWK2Alv9vILwd6zZiRFTR/qRCUK0S3N5
	ol+a0qyBLNCvVUPgW0XLG/lmyXjY6/OtiCZKUORV/XJjeXrPdSen+bJnIM2oBjuOdweg4FbfJ1w
	JmHzovx1bJfaSi8/KqqQOpXQMo25WV4HDJA8GblurjJlTAR9I1+qAOiRmzQ0b+K69PTLtxB79Nj
	YZoeh7j6mWo80jmXcRY4emabIY9kD9c5nypr6r8HqSXiVwUuk8mKPUFf5Y2plWsXu5cKJk8Outh
	Q5ZRBjHXFzgoY4KVdnQKN35vbCnUrtUrtw/PJ/RKzu0QFyTFA0/n9yxPe0TErEMXa+SFbXUy5fa
	bPWiC4zsnbYSVQ3Yd2fPeDGWTxjoOmdwbt/BfCBv18iNKOS+uExwUcA95C7VAu5u5N+vUdygGlV
	JNwnq2Bqmw8mbJnr0flLC2EmFcnD1tCyeQpNH2f2PdzEYeHjyAABx7j0rJ2ERSdkf1TzYR6or72
	rEKpPbPmiGjt3iMapETNdyTwpzXckfHUkRLRR2yOyYZBhFPxb44=
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bbeb8eb672mr311622805e9.26.1796740971147;
        Tue, 08 Dec 2026 06:42:51 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c51f77sm134635775e9.12.2026.12.08.06.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:42:50 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	linux-spi@vger.kernel.org
Cc: Ryan Wanner <ryan.wanner@microchip.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Radu Pirea <radu.pirea@microchip.com>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/3] spi: atmel: limit transfers to the bounce buffer size
Date: Tue,  8 Dec 2026 15:42:45 +0100
Message-ID: <20261208144246.2309050-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208144246.2309050-1-angelo.compagnucci@gmail.com>
References: <20261208144246.2309050-1-angelo.compagnucci@gmail.com>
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

On SAM9 SoCs (CONFIG_SOC_SAM_V4_V5) a DMA transfer from or to a vmalloc
buffer goes through bounce buffers of SPI_MAX_DMA_XFER bytes. The whole
transfer is copied in them though, whatever its length, and nothing
limits the length of a transfer: a longer one is copied past the end of
the buffer.

The MIPI DBI panel drivers send a whole frame from the framebuffer, a
vmalloc buffer, in one transfer: 153600 bytes for a 320x240 ILI9341
panel. On an Arietta G25 (SAM9G25), once the driver accepts their 16 bit
transfers, the first frame oopses:

  Unable to handle kernel paging request at virtual address c8915000 when write
  PC is at mmiocpy+0x34/0x2a0
   mmiocpy from atmel_spi_one_transfer+0x4f0/0x77c

When the bounce buffers are in use, report SPI_MAX_DMA_XFER as the
maximum transfer size, so that longer transfers are split.
SPI_MAX_DMA_XFER is even, so the split transfers keep whole 16 bit
words.

Fixes: a9889ed62d06 ("spi: atmel: Implements transfers with bounce buffer")
Cc: stable@vger.kernel.org
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v2 -> v3:
  - No change

Changes v1 -> v2:
  - SPI_MAX_DMA_XFER is now even, see the previous patch [Mark Brown]
  - Rebased on spi/for-next

 drivers/spi/spi-atmel.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/spi/spi-atmel.c b/drivers/spi/spi-atmel.c
index 6343686d1a5b4..93d5971ac57bd 100644
--- a/drivers/spi/spi-atmel.c
+++ b/drivers/spi/spi-atmel.c
@@ -594,6 +594,12 @@ static void atmel_spi_release_dma(void *data)
 	}
 }
 
+/* Transfers from vmalloc buffers are copied in the bounce buffers */
+static size_t atmel_spi_max_transfer_size(struct spi_device *spi)
+{
+	return SPI_MAX_DMA_XFER;
+}
+
 static int atmel_spi_configure_dma(struct spi_controller *host,
 				   struct atmel_spi *as)
 {
@@ -640,6 +646,8 @@ static int atmel_spi_configure_dma(struct spi_controller *host,
 			err = -ENOMEM;
 			goto err_release_dma;
 		}
+
+		host->max_transfer_size = atmel_spi_max_transfer_size;
 	}
 
 	err = devm_add_action_or_reset(dev, atmel_spi_release_dma, host);
-- 
2.53.0

