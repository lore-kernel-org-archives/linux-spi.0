Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797369988;
	b=u88DkMIcTBjhW2dqvun9wvzZEK7XPTe+YasYgG5+lmxLmfn2ttY3sqHsnPXyuCXeASvM
	 CEurMREsV7qjiliDmUZW2s1xMKpET2furEbnNJv7NEp0A5XpuOJfJ9RUSig9AUCheYfjQ
	 Zf2EPk/omlAKfIr+2e8DQ5XGLh6CCvzPqbmw19qrhPVPdghE302vYa0gEo8a9cmfEU9QM
	 p9QKt7300X1MxG+R2HYfDmPrRAd2ApWDYs0mW74+1PkKHYqGImZB4LbFV2kYJUJDvuleJ
	 3xYWW6SbMzEVbCYioKZ4P+CDGJWNDGv1zuqzwUmfA7YOAENW/2YIvN1O3POOLyy5blw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3Mo5djaOkxa1bnW99B1xKFqbOXPW3O8oC31PSKSfnvc=;
	b=a+9t9QDBS0hsr+Rb2JZvxq7qITJ+bqCcav+nq2AarPVbFAmFI6uDcYxB9u3hrIaGxLxm
	 HIEbYq5/OnOzWMzFYxN5ZgkbMUtg0KkPWZNPZJGE8dZPF8xSLqpcsv5VqRUYXEMmgehCz
	 UwJxw5Do4bh/u7JdSmHr2+gQuGSj0XNPOj3Uxwtq07RWBU890riiGSQYleYnPgi7oB8wd
	 YzW3niCLONddTIQzvOaTsnvAr+Zgky1lcS5sSwDjsu44kRNwO9U9lli3Ljxj5635L2EIM
	 uN0ouCQ51hM4Mj9NMyvhLBkUEgXef1hh8wX89upLYKW4FTJInx5ENYEdOt0zBwaOMVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UiCZdJUe;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8D5606A322
	for <linux-spi@vger.kernel.org>; Tue, 15 Dec 2026 21:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F8D5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UiCZdJUe
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a4824d836so2113469eec.1
        for <linux-spi@vger.kernel.org>; Tue, 15 Dec 2026 13:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797369986; x=1797974786; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Mo5djaOkxa1bnW99B1xKFqbOXPW3O8oC31PSKSfnvc=;
        b=UiCZdJUeUdXnCvRoTUMhpYtbGg3EIxbJ4my/BcOmen90z6XSWFsIBqL2spm4iT/ZYC
         UMWyMupaR1/I/CutVGiBiOqCJ9Us2LrDldFvFsCxh8FdCgx2oqXsAVnpUWZt2OjngwKx
         znn60RRCpw/Fp1VO4Qd+4Y6WdqV+RM6hhVLuEwRKdglyfWdXRPOWoZT31FvvSRwFg2ty
         4rk4rPh5q6kPf3ovy01V+wJacGNSG5ifYupgSTDyXOy0SruZMFjRPgARrcGbY6FMl8KD
         5gNezaGkjGj62yqHyXKXWxE8oOYiXukKj/GbFKPH/VctM/I4FU8tsE9KAaH+jcx/CMOo
         cxpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797369986; x=1797974786;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Mo5djaOkxa1bnW99B1xKFqbOXPW3O8oC31PSKSfnvc=;
        b=F4qBGz1SnVyU0Fv/04pRBalEZV+d4NioHnrQvH7hrokV7DzQmoEm26RQa8YWo8peb8
         Th9v+OUdvDy53OfpFobtNIEtmRBeyBRpO1nzwkSkvYT8paUPKGlBlI9xCC80jUuc1rIZ
         eTzghtF0QYF6y1DKpiILiXsATpL6kecW7ICExZX4gijUcnXQXwGUiaCQS2boOQijyJ86
         hByvKj9yArJPvCMenUSed8kpPkw2z8kbEoS9IGxYrHSdFH/jnqB+3mlx/ziwa32Thv3P
         gHrLnVvLa6/n9oau+ywG/MkI51CVdFTzvOEEugm92am+30PurYxBGVEymptzW7iBJdG/
         W7pw==
X-Forwarded-Encrypted: i=1; AL+hErHWL7yqY8mQ9DJquL9+pDRfjQU4B4mr8V2CssPanGSxTs8RufgiydAS2MwyU5X4xFMIMAVtbveK4io=@vger.kernel.org
X-Gm-Message-State: AB4q+uENw9uBI87ngq3JYqPEpwzzH4frspUzrZli5OjSP8pFR+5iUlh9
	Ge1G9O3WlvTp+3d4v1X0StTxuOtk1lVP8wG6fmVuIagvpgRoroG5fLyiTwNeKfuPe/betU5Ef2M
	r7ns+8/mN62+apQ==
X-Received: from dybhj29.prod.google.com ([2002:a05:7301:281d:b0:386:b61f:b88e])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:2201:20b0:376:6530:248f with SMTP id 5a478bee46e88-38a546462d5mr566065eec.24.1797369986086;
 Tue, 15 Dec 2026 13:26:26 -0800 (PST)
Date: Tue, 15 Dec 2026 21:16:38 +0000
In-Reply-To: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com>
Message-ID: <1797369397.series_1_spi_aspeed.01.elbadrym@google.com>
Subject: [PATCH 1/2] spi: aspeed: Iterate HCLK dividers from fastest to
 slowest during calibration
From: Mo Elbadry <elbadrym@google.com>
To: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
	Mark Brown <broonie@kernel.org>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	linux-spi@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

aspeed_spi_do_calibration() currently sweeps HCLK dividers from slowest
(HCLK/5) to fastest (HCLK/hdiv_max) and runs data->calibrate() on every
divider below max_freq without stopping once a valid timing point is
found. Because each divider overwrites best_freq on success, the
calibration work performed on slower dividers is discarded whenever a
faster divider succeeds.

In addition, on AST2400/AST2500 (aspeed_spi_calibrate()), a subsequent
failing faster divider leaves its last failed sweep value in the timing
register after a slower divider already succeeded. On AST2600/AST2700
platforms where aspeed_spi_ast2600_calibrate() performs a full 2D
HCLK/DI delay sweep, calibrating every slower divider performs 2x-4x as
many calibration sweeps (1-3 redundant divider sweeps) during controller
probe and delays kernel boot unnecessarily.

Iterate from data->hdiv_max up to 5 (highest to lowest frequency) and
stop as soon as the highest valid SPI clock passes calibration. If a
faster divider fails calibration, the loop continues cleanly to the next
slower divider, preserving fallback behavior.

Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Notes (not for commit message):
- Cross-compiled (W=1 KCFLAGS="-Werror") for ARM64 & ARM32 (PM=y/n) and
  boot-tested backports on emulated AST2600/AST2700 QEMU targets; not yet
  tested on physical 50-100 MHz AST2600/AST2700 silicon (Step 8).
- Analysis and initial drafting assisted by an AI coding tool; reviewed
  and verified by the submitter (Documentation/process/generated-content.rst).

 drivers/spi/spi-aspeed-smc.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/spi/spi-aspeed-smc.c b/drivers/spi/spi-aspeed-smc.c
index e9fd9f3b55..8c7bdf24e3 100644
--- a/drivers/spi/spi-aspeed-smc.c
+++ b/drivers/spi/spi-aspeed-smc.c
@@ -1408,8 +1408,8 @@ static int aspeed_spi_do_calibration(struct aspeed_spi_chip *chip)
 			     golden_buf, 0x100);
 #endif
 
-	/* Now we iterate the HCLK dividers until we find our breaking point */
-	for (i = 5; i > data->hdiv_max - 1; i--) {
+	/* Iterate from fastest to slowest HCLK divider and stop at first pass */
+	for (i = data->hdiv_max; i <= 5; i++) {
 		u32 tv, freq;
 
 		freq = ahb_freq / i;
@@ -1420,11 +1420,12 @@ static int aspeed_spi_do_calibration(struct aspeed_spi_chip *chip)
 		tv = chip->ctl_val[ASPEED_SPI_READ] | ASPEED_SPI_HCLK_DIV(i);
 		writel(tv, chip->ctl);
 		dev_dbg(aspi->dev, "Trying HCLK/%d [%08x] ...", i, tv);
+		exec_calib = true;
 		rc = data->calibrate(chip, i, golden_buf, test_buf);
-		if (rc == 0)
+		if (rc == 0) {
 			best_freq = freq;
-
-		exec_calib = true;
+			break;
+		}
 	}
 
 end_calib:
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

