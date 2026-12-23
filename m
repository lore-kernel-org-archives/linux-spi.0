Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014794;
	b=G4rlsd0mtDL4OfGog1YsZRc2nJ7Um8FI91qQ8sWMoFJDEcZcilk9zKLFq5fhbMqKMYKA
	 9GDLFfobbrJ3crZ2XlVQmKOuBXI+zG07dWKjKS6OqwBlfrEpuC8VftAbEF+y04aEyR7tv
	 VD3yPDTJWrPdcRyMe3IMScjN3jaWkKnwKwBBEgE8Nw4/pJpP+ne9sZ8aje8wSRiN5dPL7
	 R64Eybbo7ryh7/+PoHBnMitsNrpFvR3Ojx6kZc3KvXjMACNM4RyH6W6iPvFzyv2vXiVND
	 5eHTDqXdRvMrW8qfw5JG+QAFYIN8VYhpmgYfU3q1OeGYE58VK64kXd6sZ092zCSNVZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YZTNJvED7ccr81ueHenP67f9nB89Ub3Uq6p/ayyR+Uo=;
	b=Bk4Np7auMQVNKDNJ35wGCVvHg5i4UFvWeZnybFvzh6XlkWdMySTV6m1EbPHqZK8esmkL
	 uL280Xwd5mUsmfLX60mvcd47iPbD245bL/Zj1mrOVIXGNJV8vy7MeoGXurMJ2hz0HuRXL
	 4AbHAviTAuHljAtzmspB03lSVgmMvIRSKEPzTS5+sGVHqYQAt23TTXPl6YYmFpg/qv7KJ
	 q78edvyQ3GMDYsJnP+yu9vJ2ks0zTh9en/xwvBkzlen/ZujDhUM0Z039s5cU3WNHAxa8t
	 9ofvi2kJRIA6C4LQsCEoWCfEJCZ0tdMHkgDZEIJI1jgj9+DmeGvnYhaLNVEj4DqBdCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNnT1jSv;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323E5606A333
	for <linux-spi@vger.kernel.org>; Wed, 23 Dec 2026 08:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 323E5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNnT1jSv
Received: by mail-pj2-f3.google.com with SMTP id d9443c01a7336-2f0f18feff0so8542285ad.1
        for <linux-spi@vger.kernel.org>; Wed, 23 Dec 2026 00:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798014793; x=1798619593; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YZTNJvED7ccr81ueHenP67f9nB89Ub3Uq6p/ayyR+Uo=;
        b=VNnT1jSvutHJoILbgFM/VbIST+6lSOq0gH3w5MKNzpZzT05A5JMxTkIBtvODvSGF4c
         4zOecsvU4rlYXMyBJxrHDN06p0mvbhW5gH1y5wu8Ff6OaJS3SDqbT+iXIfur6RVj+sYM
         N7gFwU3OeNuU1/F3suSZWBnles49xGuDlj/OJv3AAvFXwvtgtT073/h3ec+ywpF/dFNe
         6GhyiTBodYqYB8uDreiZre9V/YY0R81jEmCIiUQPUQtYeqBM+7BdmgkptzP7kVmi5ScL
         lcphNkcthgAkVC13gO4iWa/Uuo2q5LflEenT4/OGoDI/GPET9HY6DzuUKYjAXneiXFN/
         zz+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014793; x=1798619593;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YZTNJvED7ccr81ueHenP67f9nB89Ub3Uq6p/ayyR+Uo=;
        b=dLcdsS0pNfuaECP1bbbsiCAGbA98NYtno+c5CPOMQTpAEpY5mKX9ikwngWkwJgl/o8
         Fpbe7Oz9B+CklapEZh6z/G1y6pEUy7AXthrUX90PCpHd4MKozCoZyQcc4t2l/Ztb/Xm7
         eXdsOjQtYZKvgmvTm3Cg5uvPsgYgshau+CHbMstSGpC0aHIqRnv4pAnELti2JHPuwHab
         oKhF/n6qU1c4shkTTNGgvWWZuDTNhEcKY1v9iAlqSmGNmmwOURr3rcsKaXQfbV3TmMEu
         4ZRmySqO+kKK8Bcex0oPJRJCwhbX0BlUCc1qAyff3CMYzdIeZWMQ0Jco6lWn5VO8pCxj
         xZ2A==
X-Gm-Message-State: AB4q+uGozv5JAC+zY+k/DoHbACY/i6UgnLW2Jl1JAlUhx5lQV+o6Pgn0
	pU/XrBZaGyVgyU6InkmGChNP0VAartuiRB9tDGElXGmjoJiFhLcm1QITToB86oRRy4o=
X-Gm-Gg: AZFdTZfNTytEYhGfCLw1ooBQD4RtcvQOpYBoAxpo+VgHuyKfwFw/YHukdGqFZacJx4+
	QHpB2q2cyckLHm7z7linTev1gO4epoSz+SnXRrsX4xsHSvx/Rytg6RZ8Xio9eGciVcQYtLJN3iL
	b1Bw07pYNbzDfGKoTdi4aOLUoSnk9jOAkbQKzqeOygUrGWY5deH6Dg/lY9hgcpC3Sx0Mn/6ft+l
	cGrD6ROIQCeu9tDznpI/a0Vbkj5m2hJChknewWyyh21Gcx1YX/MF04/ETDC+tjaM99xl1adm66n
	nWa3ffB3AiUB+NPpQCHUMJAxA8tguV2D4IaQNK8ZcXx7m+/FsbNnSJbcRrV2z9ivnu95bVk02zy
	EFR5/xFnhKZyJ8ISDs8IDtW8iMrJ7k1oUYwTHG8zKgSJil51BYlnd2FJannSoAlr2F2WLvkf+25
	dRkLY2qRBUirxzSs52UW39M1i9peurCMGlYscaGSHV06Y24dTc6CY699QzeFNTaYMldUJ+NNZAR
	fS89CIFa/ZiXlwkhcI740DY/dGyTNK6OeQW04KO0XAIWDdDbDIayeHduHFBhAtImg4GQukZesbF
	j/ReJTPZNtGWQW0+Hgg3UBLY6VsX7dusV5GyXIyer0OLCNZ0AKhK7TDMeLJDPmHj+1XIX/wz8nJ
	5Q40WpJkwszWo4G5WoFDTgPMX8cdRVeHFgg==
X-Received: by 2002:a17:903:2b0f:b0:2f5:643a:a870 with SMTP id d9443c01a7336-2f7723d6109mr40314275ad.54.1798014793396;
        Wed, 23 Dec 2026 00:33:13 -0800 (PST)
Received: from BIH-L-56496.youdao.internal ([103.135.240.82])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88282325ad.66.2026.12.23.00.33.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:33:13 -0800 (PST)
From: Wendi Mao <maowendi230@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org,
	Wendi Mao <maowendi230@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] spi: oc-tiny: Set SPI mode in prepare_message before asserting CS
Date: Wed, 23 Dec 2026 16:32:54 +0800
Message-ID: <20261223083256.1807-2-maowendi230@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261223083256.1807-1-maowendi230@gmail.com>
References: <20261223083256.1807-1-maowendi230@gmail.com>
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

The driver has two issues with how it programs the SPI mode into
TINY_SPI_CONTROL:

1. tiny_spi_setup() stores spi->mode & SPI_MODE_X_MASK in the
   controller-wide struct tiny_spi (hw->mode). When multiple devices
   with different modes share the bus, setting up one device overwrites
   hw->mode for all others.

2. tiny_spi_setup_transfer() writes TINY_SPI_CONTROL from
   spi_bitbang_transfer_one(), which runs after the SPI core has already
   asserted the GPIO chip select in spi_transfer_one_message(). In the
   OpenCores tiny_spi core, SCLK idles at the CPOL level driven from
   TINY_SPI_CONTROL, so updating CPOL while chip select is active
   toggles SCLK on a selected device and produces a spurious clock edge
   for CPOL=1 transfers (on the first transfer after reset or when
   switching from a CPOL=0 device to a CPOL=1 device).

Write msg->spi->mode & SPI_MODE_X_MASK to TINY_SPI_CONTROL in a new
->prepare_message() callback, which the SPI core calls before asserting
chip select, and drop the shared hw->mode field.

Fixes: ce792580ea2c ("spi: add OpenCores tiny SPI driver")
Cc: stable@vger.kernel.org
Signed-off-by: Wendi Mao <maowendi230@gmail.com>
---
 drivers/spi/spi-oc-tiny.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/spi/spi-oc-tiny.c b/drivers/spi/spi-oc-tiny.c
index 1cd2a934c..cc369bdea 100644
--- a/drivers/spi/spi-oc-tiny.c
+++ b/drivers/spi/spi-oc-tiny.c
@@ -44,7 +44,6 @@ struct tiny_spi {
 	unsigned int baudwidth;
 	unsigned int baud;
 	unsigned int speed_hz;
-	unsigned int mode;
 	unsigned int len;
 	unsigned int txc, rxc;
 	const u8 *txp;
@@ -63,6 +62,15 @@ static unsigned int tiny_spi_baud(struct spi_device *spi, unsigned int hz)
 	return min(DIV_ROUND_UP(hw->freq, hz * 2), (1U << hw->baudwidth)) - 1;
 }
 
+static int tiny_spi_prepare_message(struct spi_controller *host,
+				    struct spi_message *msg)
+{
+	struct tiny_spi *hw = spi_controller_get_devdata(host);
+
+	writel(msg->spi->mode & SPI_MODE_X_MASK, hw->base + TINY_SPI_CONTROL);
+	return 0;
+}
+
 static int tiny_spi_setup_transfer(struct spi_device *spi,
 				   struct spi_transfer *t)
 {
@@ -74,7 +82,6 @@ static int tiny_spi_setup_transfer(struct spi_device *spi,
 			baud = tiny_spi_baud(spi, t->speed_hz);
 	}
 	writel(baud, hw->base + TINY_SPI_BAUD);
-	writel(hw->mode, hw->base + TINY_SPI_CONTROL);
 	return 0;
 }
 
@@ -86,7 +93,6 @@ static int tiny_spi_setup(struct spi_device *spi)
 		hw->speed_hz = spi->max_speed_hz;
 		hw->baud = tiny_spi_baud(spi, hw->speed_hz);
 	}
-	hw->mode = spi->mode & SPI_MODE_X_MASK;
 	return 0;
 }
 
@@ -220,6 +226,7 @@ static int tiny_spi_probe(struct platform_device *pdev)
 	host->bus_num = pdev->id;
 	host->mode_bits = SPI_CPOL | SPI_CPHA | SPI_CS_HIGH;
 	host->setup = tiny_spi_setup;
+	host->prepare_message = tiny_spi_prepare_message;
 	host->use_gpio_descriptors = true;
 
 	hw = spi_controller_get_devdata(host);
-- 
2.17.1

