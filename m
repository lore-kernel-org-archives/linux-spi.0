Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411911;
	b=M2uW1I7LFdT/ZtJZ0NWq6i+5Vked0kO7kA4/3Kfmrx0O8vdz497QDDmypKxN6d2r+nCf
	 IvomqMJqJmcJ/fzRsbRs6MuysYjAWBRYb3uHijRRxuD7WrYVCyvN/L3MYwguPGRISwDdI
	 CMHvWAWPufn/9C8+jeVi1TAOrqQFu0XlZLc3lX9xb4Yd86F2mR6suIwozVwPIrCtBSGcj
	 kkehJpE+FJW4lv+FfxIClXBt1/ijIsZtUOb4kiLIB1ntAXs+H2HEJTUjzd1VgLXr4gKeM
	 Wm8G2OV24z76K5u/FUXltoS3g8vE6tl3aaJqJoDhFCd57ebYjYMNdS6tWG8uEJwWZFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pThmefox150aAwFn0t79LutWxItq1jXtvOzsUPmXcd8=;
	b=vwt3PMvLnDW6v3ZON6YJkq8ChjxqePXlk+Yp6NwlfovOV3CiAUZLdTGtqkfBoCl2emME
	 B9d+Qv4NDAa+rwzBMdfRjfLO4kX9VVvR2YZohe7M6zbO2haVa6Twt2QBasSoDsLvDVeSj
	 /xpUOQRPssdU5eonzHlR1fjyjYaecJMr9SEcEAWjLcOFAAQastEz6myYG9/MGHs0p8vji
	 KB4HCpOU645JJ2Uu72jT6wsgkfd2HI7bBK00q45E62f+M958I9XktkhTAyMhL/YDcehD0
	 l4DstM4HnRVfMHEVPKMDOMd4eHSSc2toRajGHH0FuvL/iIPTbshSb3RAiBqt0QsW2Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEKLXEbW;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7817606A331
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 09:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7817606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEKLXEbW
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so9944935e9.3
        for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 01:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411909; x=1798016709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pThmefox150aAwFn0t79LutWxItq1jXtvOzsUPmXcd8=;
        b=KEKLXEbWbR8vTU1bC6/ROE+gw0M7Rzo85XXIKNb1MOFqoN4XCWlYAxcf9o0CYoRPvn
         88l7ebPUGO/gnO74VuL+JAYpJmVvmaKWx/bc6s5E3hQ6sOsfRFdSB+T+AgFOOeW9lnBJ
         IawNQ0ZxzVeiUIvD4zLfdHg4qC+EDWI84X053jOUUGS5okykDxXBWwxOrXYh6SejhEx2
         L5Ke2DCk4e0FFSGgdwBRyj25L/P+ZiclNt1nkhS713ypBmr09hn8b8q4vL7MGd0/fTQq
         VtLMuOSylCMd8jz8kAfInAITgGzhCRBr2jMzWkUVUnoxZaQzgma42hndrgMaJL6icHuQ
         ANAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411909; x=1798016709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pThmefox150aAwFn0t79LutWxItq1jXtvOzsUPmXcd8=;
        b=XsM08TF6diO0y5vzVvC9NjY68OsLieE0yF+S5K4qtJPuSWRhadgJqIkfUfVFmqdKyX
         oLcNYmiywBTqArhlI6u4wsvTc5v441mxzls4nvNEbiwhREDJO4Mc4Uku+lb6CBDR5LC9
         9dztZQNN2LWHosAoSjDtrWv9V3nQlV2gF+870IOoGLZaVgDNVcRgdfbV4ednmCP6uzGF
         TgxnvmHG2sznjXw2dJJdDejWjGot+yDVnPagIVDqiJFIkFnrc10t/eJbm4c9v30SZDKm
         di5jKHmFZuEtPrzXNtRoRSC4L7QlC52v4Hmg4xs/cQoTkXAwe0C8uVWVzEPiL5pb4Zq1
         HkEQ==
X-Forwarded-Encrypted: i=1; AL+hErFExJO5yJrh6Ewc0XihMQf74z3qWQ+mFaCAKaIq8lb4YqVp3oYSf2b8q6e8w2Q6j8f9MtAg8C9FHVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uESUoji27XnLpTShNnhlimTX9NMgcTyJDRc3W5mtgSbZaYRED6p
	Fv4LSY3sx0Ooi1bbs9jE3gmSRfqSaDOqEl5uakXOjgjmt4b+uK/cYx6o
X-Gm-Gg: AZFdTZeRQPBaQWKiFAKPqLDX3U5QvdcUn4zTv1NA9VSALN1xXXHj3kfdqDThZl30X2t
	MxhGwg0/iueDvE398OPKQDN3UwJU1G8pyVjkUTQyD/OHf4P6D5U3HDzY0dqGxdoprN+smPAhJrk
	wfQ37iCNc8MdTkx9tQUVzPSw8Uj1w71HfwknvTERUPTgSx14zWESUq11qfHt4Af8Tj98nlnT7zQ
	CaavznhA+c1ui22OWFEqE6r/JyuoM9sDkUia62EU2EvU2jO72rtlIXwpDSZ8aWrq6hIagrVb8Es
	1LE2avz20ZFq1p0Y99S5E8GA7gtHquuomV7caj1RhBwGk49sQAhQfqeTK5IULeifzML3uYu7b+v
	A7ZaQwlFc5ASwrirmOm+k3M0Rk6sLjZjMb5E5UGaS7DPHjSGzRmZ2kAq67yMluNWmDdFHh4D2Sq
	+BQbPNnB0SRhZRZ9z8Tu8Khe2OxLSRwIgClssq9mLXdDgexBnUQ63VgL8phjNlteKzaIwBH26vC
	lq5jNkEDyZr8o1XsPSxUxBu95LBR2tASIdFXkkKv0ly2jwzOEFwaYlmAIawKHfzqxC83+eZv7P5
	wsGLBhv8F7XKByhR89PzBngMtFifuewnWBGyVB4ORt8Fm3r2rEgx3BGlShcpPRXIewg10+KVJGM
	=
X-Received: by 2002:a05:600d:b:b0:4bd:88c7:f604 with SMTP id 5b1f17b1804b1-4bd936cc60emr24615615e9.24.1797411908963;
        Wed, 16 Dec 2026 01:05:08 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm4013218f8f.48.2026.12.16.01.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:05:08 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 2/4] spi: msc313-qspi: Read back the window setup before using the window
Date: Wed, 16 Dec 2026 10:05:01 +0100
Message-ID: <20261216090503.1033030-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
References: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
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

A window read takes its opcode and bus width from the QSPI registers,
which the driver writes just before. The writes can be posted, and the
window is in another region, so nothing makes them land before the
read: the read can go out with the setup of the previous op.

Read the mode register back before reading the window.

Fixes: 5e184658110a ("spi: Add MStar/SigmaStar SPI flash controller driver")
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/spi/spi-msc313-qspi.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/spi/spi-msc313-qspi.c b/drivers/spi/spi-msc313-qspi.c
index eec3a90b471d9..8dca04e84f582 100644
--- a/drivers/spi/spi-msc313-qspi.c
+++ b/drivers/spi/spi-msc313-qspi.c
@@ -232,6 +232,8 @@ static void msc313_qspi_window_read(struct msc313_qspi *qspi,
 
 	writew(func, qspi->base + QSPI_FUNC);
 	writew(mode, qspi->base + QSPI_MODE_SEL);
+	/* The window is another region: the setup must land first */
+	readw(qspi->base + QSPI_MODE_SEL);
 
 	memcpy_fromio(op->data.buf.in, qspi->window + op->addr.val,
 		      op->data.nbytes);
-- 
2.53.0

