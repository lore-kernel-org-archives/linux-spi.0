Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014798;
	b=Kla2JtuUMtk5UC6mzFfvYEPuOl5S5IAtOgYAFM61vUA9XjZd7w93Ti8BJLWbGbf9jJhS
	 gsjizlaqp7slatijYUywR/4JcifxlegyU0FGvQrIK+bWp/G++lW/wQp4FxUPKeB6hJVAT
	 uaN6yHleVAmANtGvEEDGGQNJ1Y8mhD2K0ePTqve9f2Xb4yCalT2zLyJkLuppl6pWI1hXd
	 IZQYRpMuz7/MoNPuH2I3y1do1wcIJeOcK8Rusnku9jxs+35Rg0iHTD6qqCG13SNRoPamn
	 HSU9znZ6/QMUCK3qdL9tMnmPkIfS/VBkvOwA97wiL3k+CNnr2k6/CDXjJ1Sk3ou4RQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ps/hQu9P5oOpoGJpzyn745yTPHGk8rzgLiMqfcDcVrI=;
	b=JPTXk5U3ljcH/lme4yEzIV34gS+049mBUb6nZ0nwi+Q6C760novYHq229HOQBv54g4u+
	 zMh+YjSd9yHS3+eo0FgoVh8cBRRqjU+VI2yOfxKHEOwbnQcT1leG8XpLi7h2F1FBKG/aA
	 mpbh4KHO7BMBeW1ezy+F9NapSQabMUqxVTEqk2aLWh0p4PK5oqVrHLFbANieWjZBCW2RG
	 7iDWDlKgBpKGTiS4t97UT1QOjJyGp9HFtl6pRguxa4XCB7930XziEYE/DNeqtAOSRuyuT
	 HsfNjabKfb9iQJNNFEM4InFdgQwpC1n2HL6Q9QkQAQ1g+lWYutRYsbAqh09v9zclU0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sUY1E6el;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857D8606A333
	for <linux-spi@vger.kernel.org>; Wed, 23 Dec 2026 08:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 857D8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sUY1E6el
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f71bcc2762so9361385ad.3
        for <linux-spi@vger.kernel.org>; Wed, 23 Dec 2026 00:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798014798; x=1798619598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ps/hQu9P5oOpoGJpzyn745yTPHGk8rzgLiMqfcDcVrI=;
        b=sUY1E6elVVsvjLykM/eQc0g6hJVDM1KKeYpjCxL0O3S4Mto5kTzWzYuGQ6JNeUCE5e
         XtpYzwL8xEb+PpsjSlfCsvmFwUMWyfbqGglgZcR13xBkZqRcFsEQQ/pz24XtC55aYhHq
         xZL0wTnntbHCz94ZsAvds3hrUwudyGWFdfoVsxI2pBHMVIVo4afo8VSG1lPuijda3sPR
         jg05a1DZ1yNI+IKmqde7Vtj2fD7lqqCzoFO+dbm+q9AARTl07COhdKWMeHlv3dnS6uvI
         +17Mx4P4F7L/jcfGvTn4u5i4pZaw0Of6kGCLM9r7r+2btC5Kd5BMbyfxes0ImRxFWq0C
         JNhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014798; x=1798619598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ps/hQu9P5oOpoGJpzyn745yTPHGk8rzgLiMqfcDcVrI=;
        b=mtJD92jAzK6V4NNEBpSYG4+KIGxh+nCQOT6RcR4ehjIycmLgzCgpESk4gUPFytw7rd
         63yPVTvrmCWGYr/wfvnA/oVueg/hjdz2nY6bJsICURasDhcmIQemhilyZBSCP6oaqHue
         XjJDM6ZJkq8KC4YG0QFTJGMFktufE9FUW9ZtI0WO4eApacHsEiGOoAvsspjAo9ehoSJN
         U8LJVehrqYog4Y9dCNOaLjlKkKbKQ/s1OtIQ/OGxxLYjC0qnKJtF4Dva3w2WRaxN/u3Z
         9AszCW46MlUq1cC+kl2z3iUfpBExD5x3/8ZuxDVKI4GesI6eSXy/b9UHPx7+xbuOPLGz
         PZJg==
X-Gm-Message-State: AB4q+uFcxV6bWm4oCh1nKMRLFRPEWwnTv5DKD0J1L5NCHBkGA0E78nLd
	NuDxlxo2halwnJp1VEWjx++M4fcFNjO62PFaod7I/AU4DyMsRWpN6f+v
X-Gm-Gg: AZFdTZdB5RFrPDNRUUcR6HQe4Z+5/zIVU+/8U79Ot+HUSfam3pBgH+YwQWUcmd9ECnJ
	Ds/H1JpLjJcYNAQ7K48a/ULfsZelOFZN3JGyv2GhlaO5b9ReY5IBCQ9SdDi1oWOSQDpduEpoQVX
	JZa1+zeSZlDuQK4vW2I4QGqzATS8sAmE+T92oLIFRw8ZnNRMLnit80/DR97YT9vvOYI05fUTHPr
	nx65Y2uH9wSoxGxdEJBLndm/dp0Qc+Kmzb1HOdG7ArfQGq/heW8a+1DcwVO3g5roG1N6OZst9WE
	lL3I1sG4H+7/ka3pYB+apdbvlzrFMhZ8yIqFt1VEfn1UhBkVDmB2qNOOzLxITP8hU4KgNMGRwSn
	pSRDgBg/a63aWDc5lUgRVR5WCtj8Q9hREhSnGmAbfgFrK+wBP9a2e/QG/AjQhOeI0di3+uQZE60
	t3etCIp4WHEZFiquS6TaJh2as9ne/uqbykk44jR50XXq2a3d4vYyL5Icjgv0qlMAHhQj3rPlsTi
	I/riIF1keLNI2Q8qD3JkTrhrMd4WhYHIHWOzjMCtk4gATWmr2O9lCJzUmr4o+pdsSy5WXw7/UlX
	991kBuUHVgMm+4NmWFo6d27340m7BJQhN39c7MrRUjsevfbXU+kXUjz8Kxhk/1Roj2qi3+u6EN2
	SLiZGeHMeaWT/
X-Received: by 2002:a17:902:c40c:b0:2f7:7250:3762 with SMTP id d9443c01a7336-2f772503e2emr41793925ad.34.1798014797802;
        Wed, 23 Dec 2026 00:33:17 -0800 (PST)
Received: from BIH-L-56496.youdao.internal ([103.135.240.82])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88282325ad.66.2026.12.23.00.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:33:17 -0800 (PST)
From: Wendi Mao <maowendi230@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org,
	Wendi Mao <maowendi230@gmail.com>
Subject: [PATCH 2/2] spi: oc-tiny: Compute baud divider per transfer instead of caching in setup
Date: Wed, 23 Dec 2026 16:32:55 +0800
Message-ID: <20261223083256.1807-3-maowendi230@gmail.com>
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

tiny_spi_setup() caches spi->max_speed_hz and its computed divider in
the controller-wide hw->speed_hz and hw->baud fields. Updating shared
controller state from ->setup() violates the SPI controller contract:
another device on the bus may be transferring concurrently, updating
hw->speed_hz before hw->baud can race with tiny_spi_setup_transfer(),
and another device's divider can leak into a transfer that does not
specify its own speed_hz.

Compute the divider directly in tiny_spi_setup_transfer() from
t->speed_hz (falling back to spi->max_speed_hz, and defaulting to 0 if
both are zero to avoid division by zero). Remove the shared hw->speed_hz
and hw->baud fields along with tiny_spi_setup().

Fixes: ce792580ea2c ("spi: add OpenCores tiny SPI driver")
Signed-off-by: Wendi Mao <maowendi230@gmail.com>
---
 drivers/spi/spi-oc-tiny.c | 21 ++-------------------
 1 file changed, 2 insertions(+), 19 deletions(-)

diff --git a/drivers/spi/spi-oc-tiny.c b/drivers/spi/spi-oc-tiny.c
index cc369bdea..7c173b60e 100644
--- a/drivers/spi/spi-oc-tiny.c
+++ b/drivers/spi/spi-oc-tiny.c
@@ -42,8 +42,6 @@ struct tiny_spi {
 	int irq;
 	unsigned int freq;
 	unsigned int baudwidth;
-	unsigned int baud;
-	unsigned int speed_hz;
 	unsigned int len;
 	unsigned int txc, rxc;
 	const u8 *txp;
@@ -75,27 +73,13 @@ static int tiny_spi_setup_transfer(struct spi_device *spi,
 				   struct spi_transfer *t)
 {
 	struct tiny_spi *hw = tiny_spi_to_hw(spi);
-	unsigned int baud = hw->baud;
+	unsigned int hz = (t && t->speed_hz) ? t->speed_hz : spi->max_speed_hz;
+	unsigned int baud = hz ? tiny_spi_baud(spi, hz) : 0;
 
-	if (t) {
-		if (t->speed_hz && t->speed_hz != hw->speed_hz)
-			baud = tiny_spi_baud(spi, t->speed_hz);
-	}
 	writel(baud, hw->base + TINY_SPI_BAUD);
 	return 0;
 }
 
-static int tiny_spi_setup(struct spi_device *spi)
-{
-	struct tiny_spi *hw = tiny_spi_to_hw(spi);
-
-	if (spi->max_speed_hz != hw->speed_hz) {
-		hw->speed_hz = spi->max_speed_hz;
-		hw->baud = tiny_spi_baud(spi, hw->speed_hz);
-	}
-	return 0;
-}
-
 static inline void tiny_spi_wait_txr(struct tiny_spi *hw)
 {
 	while (!(readb(hw->base + TINY_SPI_STATUS) &
@@ -225,7 +209,6 @@ static int tiny_spi_probe(struct platform_device *pdev)
 	/* setup the host state. */
 	host->bus_num = pdev->id;
 	host->mode_bits = SPI_CPOL | SPI_CPHA | SPI_CS_HIGH;
-	host->setup = tiny_spi_setup;
 	host->prepare_message = tiny_spi_prepare_message;
 	host->use_gpio_descriptors = true;
 
-- 
2.17.1

