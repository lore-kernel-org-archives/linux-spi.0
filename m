Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740975;
	b=bt1lCEe9KDa3TZ6Nx7M0ODFpmIIBp4Xr7IRAVaxOp4wl8cd8eqNe+knBZPhfpYEzpPpA
	 ukXO7qEx8KiZRlmV4/Lo4PmPw6ods56Plegrn57iIS6e3MojIzoaBmhFfQv9ZrwAx3IyX
	 tTPwKJlMk8KSZZ39SW5UV9ni8+MNSq8GZManQeA52RT2eD0Dh0gESHC5cQT2GNbhRYcGm
	 zVDjJmrGcB2Wljto5OAyz23aJ++MjYR4jPx3cw1Wi0oOOO8P94/Qgqj8iogOTQKaf+bc9
	 eoip6X8Z86G1iQM9vrDRXOKEnfGS5Ifc3thrmHAlbQ4t+cgkgWttphPhBwEZubrt5VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2qEoD9G2RrrQ4+FAt2hdXwB15psdnOfOJM9g0c2mMXs=;
	b=N/pJwRs8A22ec2JiJqQgsIau8jC618I567T1MaXiX+o4jgOa/7k2whpykis2AvIKOT09
	 P01U5k5u8op/TfBi+9NVjR4RTCyi27XKwIg9BOVwyqcdAnwEgeFv5xgnlmqqTUJI33+4Y
	 SSUGRtSBJDZbWuWaUOPJOpTm4O9WIBZy4vZTgusoEvmq/WuKkCIs4VyJKc1G0FowUWDmq
	 SJv9skrdvRmuI1kVSNYxXLVdYjCvgfNVuWvJflwNmAkBUdqY3yxeVz/yV4SFyKlMCH/6l
	 Ed5BrhpsqGW+SxapWXA/Y+xxgJyTnbkQfgUVMMmzjFwZBAqtcZo4X5ERGGaRwsYVWHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SFVgCR+v;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA080606A31D
	for <linux-spi@vger.kernel.org>; Tue,  8 Dec 2026 14:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA080606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SFVgCR+v
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso4014865e9.3
        for <linux-spi@vger.kernel.org>; Tue, 08 Dec 2026 06:42:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796740973; x=1797345773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2qEoD9G2RrrQ4+FAt2hdXwB15psdnOfOJM9g0c2mMXs=;
        b=SFVgCR+vS6QAuG3runcU6fvLZYTbtMrqgnZ/iCrJsYCvquHTh+6NNZYXKFJw2mNAPk
         PbBCRJX4Sn/I1McfoGbVLyHSVDzOnT+FKLVoxhWPh3Qx1VWP+Pabw5Pt2rcjUVfGkKHN
         iruALJkr5QBPfHtS8DRXpeURComVOLmXXc0lVKjul7U1yohai6qEpiHaJAzlcSG9HkUm
         L5KcEHUWJg6wCUeQS7lBNNnbOrMiyC1sjI3HPHErNujOKm+iC9Kx0pC+rUV5iwYH0lxw
         tgXfwF2Wyku85VtsjTce8uQ76BE/xpDtdndtyj1fw3rpson3OdUTNQHnqCzcR2IhSzG7
         MCig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740973; x=1797345773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2qEoD9G2RrrQ4+FAt2hdXwB15psdnOfOJM9g0c2mMXs=;
        b=thkfdWIdi0jnjr3cq0vAP/hZLKL2VnEV5kCeZG2X81ehZqCzI/NLSvya4WwE94PITc
         oPAZZsYxyBnyHl0Xz8fK3JB5mB1ik2CXRdkAfpDy8tRvLS065i3koG3ldo2kOtFrFWmw
         bcRgP3OH40uvIBqd1mVml1E7MXTNuUvUEihBE8xPQ9lKfbG5epkWQW5C50dxEsgPepJ6
         wPqBkHMSFAD8xoO9WGLc+YnYNRcnb5VKdmUM9KD3f4/91qX+10ucMBcLk4UKKHYoICZV
         fjw06uQkljlvQjzQrVj+AUbDw6O9gBjv7xWv9vZYhs8sYDM+kiGXza7ngUF90QP9SiFm
         3qlg==
X-Forwarded-Encrypted: i=1; AL+hErG6bqAmUMp9n1zkotwnz1zGKGAmpCF4QfwGKAdfyQzltMsj7pi/O9aiV5Y4GmVXc5bz5hXDW7Z/aUA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fV4TKeQCZ8/TsBfBZYGF//anb5/E7Re9It8vIShp7trBbEBIA
	U7lUvbKnCdJk4P8M5BVtXtKg6DghJN/VidNR3uFbXxGsXjmYcvHv9QtG
X-Gm-Gg: AZFdTZfWsxbD0AcOhx5u3QQzHYkUVYC+lGAdKqVHBGggvSpngGVpJohIYsZBXP6JE2P
	2FD5/xZO+yvyg2RSIAbztpNcgKM1PKkvUN/33yu4yul5sBDoHOizBIG8W9OKYp131DbcZ2DJHMw
	WhrifY70HpHh62IXU8OwUfza2rxRMHdve8KcZSl53fr5xOh2hgVmmAGsi45A+vqYc5rELy+fxbb
	Uty9p3l8CTTi5XqoZmDJKK1400r/x2CAaXMUxMqhsuyb2LBlLLPCiCKBwNX1t8AfDRUqXfFhhHL
	ie6FbqfiFQWSf9UGiA0oxteWNGmMEZw9CfBAgHnCGJ8Ip/HSfgjtn/qjXSb9MA7TCFFPQa9fq0Z
	XCnSDGMEoWhPZ7NSkYI6z6yOreHfaScfmQwLmZ7MIyF/jG7TzUfUhohtcYc+TgfU3TOwSlPLLMz
	MLAKsNVT9CDkEpmLqwKmz2Tvkg6nlgkYtpMMF9ZquOCtEcPbzBT++EJAEjy0P2xrKcU/R02qXYR
	SoTwIq6vytkFGlVmCXUvwjmQalRB6AKpJxVbVpGggjT3tDA8/HBBP+P1QRnk4MRq26U1UEG2CVX
	MNRKIUFUQRMUwHMOjAQCXHGccrD2pCPLLcas1d8k/ABuvESyHIM=
X-Received: by 2002:a05:600c:8b46:b0:4b0:a307:46f8 with SMTP id 5b1f17b1804b1-4bbeb8bdaa7mr295332635e9.10.1796740972371;
        Tue, 08 Dec 2026 06:42:52 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c51f77sm134635775e9.12.2026.12.08.06.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:42:52 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	linux-spi@vger.kernel.org
Cc: Ryan Wanner <ryan.wanner@microchip.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Radu Pirea <radu.pirea@microchip.com>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 3/3] spi: atmel: allow changing bits_per_word between transfers
Date: Tue,  8 Dec 2026 15:42:46 +0100
Message-ID: <20261208144246.2309050-4-angelo.compagnucci@gmail.com>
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

The controller supports 8 to 16 bits per word, as its bits_per_word_mask
says, but the word size is written in the chip select register only by
setup(): a transfer with another word size fails with -ENOPROTOOPT
("you can't yet change bits_per_word in transfers").

The MIPI DBI panel drivers send commands in 8 bit words and pixels in 16
bit words when the controller supports them, so no frame reaches an
ILI9341 panel on an Arietta G25 (SAM9G25):

  ili9341 spi0.0: SPI transfer failed: -92

The DMA and PIO paths already follow the word size of each transfer:
when it differs from the configured one, update the BITS field of the
chip select register instead of failing.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v2 -> v3:
  - No change

Changes v1 -> v2:
  - Rebased on spi/for-next

 drivers/spi/spi-atmel.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/spi/spi-atmel.c b/drivers/spi/spi-atmel.c
index 93d5971ac57bd..cfac334b99cad 100644
--- a/drivers/spi/spi-atmel.c
+++ b/drivers/spi/spi-atmel.c
@@ -1464,9 +1464,18 @@ static int atmel_spi_one_transfer(struct spi_controller *host,
 	asd = spi->controller_state;
 	bits = (asd->csr >> 4) & 0xf;
 	if (bits != xfer->bits_per_word - 8) {
-		dev_dbg(&spi->dev,
-			"you can't yet change bits_per_word in transfers\n");
-		return -ENOPROTOOPT;
+		int chip_select;
+
+		if (spi_get_csgpiod(spi, 0))
+			chip_select = as->native_cs_for_gpio;
+		else
+			chip_select = spi_get_chipselect(spi, 0);
+
+		/* The chip select is active: only the word size changes */
+		asd->csr = SPI_BFINS(BITS, xfer->bits_per_word - 8, asd->csr);
+		spi_writel(as, CSR0 + 4 * chip_select, asd->csr);
+		if (atmel_spi_is_v2(as))
+			spi_writel(as, CSR0, asd->csr);
 	}
 
 	/*
-- 
2.53.0

