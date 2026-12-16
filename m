Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411910;
	b=LBZ41dvN+vMjkDg2l9jarsECLDQEKVqiNxSzQMBj4ZdMb001tyaY5cMOscNud98ID7X2
	 2MsUs3Vm9onkxUhaFzTard7cucJhSdJx3Asfnfo67G4EpJpDVSPZ0SpZG/PE5pr/IiX+9
	 0OaXAx3xYvk2BphIYNQpd//6Gj3hV9bM1MHawpfDO2C3hRmCEzHGpXx/t/CLQKvqmXHQE
	 ixAy3/s6jQw980FkRtScb3Ct6CRiXOoeu+LP6HJbcc9ClqCRynCLQpyG3cRZzH2YPsLRs
	 6liVDtlUt4vJ79rRrs5OdKbX/0vmN23pmV3/sbJzvWx8faoPRe1lbxkc7LML+oCaiew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oOZaCyOXlEfMD7mFlz8J5vqRBduFVqg1O71RFwwjFHQ=;
	b=fujFmbpJNBsWC+0El/SwtKAVfITLIcBJWPQKbRdadh6jqbrcCdrRcRtfehFm8CfgOj8Z
	 BEjCU09VhnLRfx2/CKdGyEA/5zO/3dAafHEn8juW4qilLEUGLyBo73l+8aCDOVaf0QqSj
	 xkgGSpIbh42WdYhOYb5nckSKyG3mZ6OmIiRfwZjRd3PR4iLTGkA1egySbk+ppdQ4fMOt0
	 zd430pqjIiklJWcpf80vX+Zmfb+NoVFNpE0Vlk9Olnj3r3RzEV6qeJI8EuBsK7glFB3h7
	 ey72P7AGPtdz9KTPaQSfTlIv5CNXYxWrtucxCbqQidqhGmvEQmS7VYw43QXLsfK7qkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ6Dh21y;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9635606A32E
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 09:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9635606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ6Dh21y
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso1166160e87.2
        for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 01:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411908; x=1798016708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oOZaCyOXlEfMD7mFlz8J5vqRBduFVqg1O71RFwwjFHQ=;
        b=FZ6Dh21ydBajsw9yOuO1YaYSTAkPnPrVhZHkw4SFtajdtCnlwX3U/0IuH0vyaqERdI
         T0ncVfdiomXKzbBRJJDKQJyAhkyhSQFjKVLbsdeQrS5rdJpM9ptLw9yQ0RS4yV6BHqVg
         UdaWqQVBt2EsKTtKzkovuO0tuz29XgZNyBBiHGuZqiWOP18gmKSE5oJnID6/JxXvVTvq
         i24re1WBVHCaI27boUoVOHeafaHR9Y2zskS0QLDH93XQD2EVNfsxg/TmsXFAvkKvK46L
         +fD27Rw/JJbmAX1JwR4q4F0H7u6C2Bvg9TykW2CURHR3f6BIotRGZGfrBmi8OF9vwPWa
         DC6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411908; x=1798016708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oOZaCyOXlEfMD7mFlz8J5vqRBduFVqg1O71RFwwjFHQ=;
        b=dj0xRE2NzcC7zhMyEigA+qwEon1zxgS7MRhBFRtTCgqN1pu276vhPN7kHXrEOsTD2j
         QK802ANro63slSkpRwqYZqAaq97G1cd6KJUnoh619G30DHxgRE4aye9xLGqpFv4t1l29
         7Sdp8kuy4ZeLmCHJ9xqoGmqbfNtt6tq2Fu/Sjy2RNyDT+GMJFSgmwjun2yaXFJWtpyGD
         doHqJvXVVXK5fWf48B+UZojoIgyxbY9jUDL9e3qolNzyMoBkP4MOHD7kvpy4+wQZR7RA
         4xmqk2KwwC7fWPIWOCT8c3LZnCmbn3UX6wPaycty5KTzCU1jal8ufET+7zNPEC+x5BpS
         kiaw==
X-Forwarded-Encrypted: i=1; AL+hErGK4QgO+yMAkoa3ufntNSZKOFXbr5KNs3uNdhY2lSpb8KaCHITexHTFC/Ye2at4wvAkg+DcwsHAYbE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEP2lwGK2R3hCBZ0vpmg1016Dqh6kV+1JgFeuHRhH2UJkEiiCyS
	RIGDuoRDo32H8Y41xGtZma0tO13ONGV3DfSmGk/M+6QNkt/TzQCEF1Ll
X-Gm-Gg: AZFdTZdAzihN5+sTWrQQJJIVp/y858KVYKP0EfyVAjH38gI5ElUS6XVHOqEL1R5dpix
	k8idfrbCXbtNXw9vr9TW9KHQN4rE5iHOWBwwo4oPN22aRZiGf/1+6+boQqeEt5gl3hXTp6z1yOa
	d8ZZF2nZ3uRFboncVq0XqtL9c8fHeqNpwcBspOZ/gVpqJVE7GadOybDsxM487v1cPz/1+YPMa9d
	ein7fNupBTkB7Eb/m4WP/79KqfOMOAdvUJNYqTvXEat3gzBVRiqvO6qpnoBiLWeLdqliZ3rteek
	WRJ7KE+JCsgpd47bBmSIijihm3SbxUtqc8nAfZHyUQ09acMTvlZvjavGD/LvJ8htT1SdvTa21Ug
	JR4aMfQGE+3kpIlgb2CywpmwowKAlNwIM398+Rk5Q+e5Rk5l+Q4dzQKyyS8Ln44oAkxORCZQe2o
	PXGWeHiab5czq/VwkUjMZAb6eqdUrXQ2Gk0dTzyctnQklBfNfJ6se/NSNGDLCmw91hvLXBQOk4z
	U1DdlIXP/7dU3YzlXkhXHDzIHcbadcu0r2vSkrPKJTyIS0o/7JyWdyyfqwoOFnsbWpe4VRJW40a
	eE9sP5LLC67cujag/TV8nZVWWAD2795C1+uNfWBifNIJ0CNv0cqXvujU+nkv1nKf2O0BMEYE478
	=
X-Received: by 2002:a05:6512:220c:b0:5c3:b83e:c55f with SMTP id 2adb3069b0e04-5c54dd34912mr447331e87.35.1797411907561;
        Wed, 16 Dec 2026 01:05:07 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm4013218f8f.48.2026.12.16.01.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:05:07 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 1/4] spi: msc313-qspi: Stop the FSP command on timeout
Date: Wed, 16 Dec 2026 10:05:00 +0100
Message-ID: <20261216090503.1033030-2-angelo.compagnucci@gmail.com>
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

When an FSP command times out, the driver clears the done flag and
returns, but the command keeps running. If it ends later, it sets the
done flag again, and the poll of the next command returns at once: the
driver then reads the read buffer before that command has run.

Reset the FSP on timeout, so that the command cannot end later, and
clear the done flag before each command too.

Fixes: 5e184658110a ("spi: Add MStar/SigmaStar SPI flash controller driver")
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/spi/spi-msc313-qspi.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi-msc313-qspi.c b/drivers/spi/spi-msc313-qspi.c
index 57f9297e2b9c6..eec3a90b471d9 100644
--- a/drivers/spi/spi-msc313-qspi.c
+++ b/drivers/spi/spi-msc313-qspi.c
@@ -147,14 +147,21 @@ static int msc313_qspi_fsp_exec(struct msc313_qspi *qspi,
 	msc313_qspi_fsp_set_wbuf(qspi, buf, wlen);
 	writew(wlen, qspi->base + FSP_WSIZE);
 	writew(rlen, qspi->base + FSP_RSIZE);
+	writew(FSP_CLEAR_DONE, qspi->base + FSP_CLEAR);
 	writew(FSP_TRIGGER_GO, qspi->base + FSP_TRIGGER);
 
 	ret = readw_poll_timeout(qspi->base + FSP_DONE, val,
 				 val & FSP_DONE_FLAG, 0,
 				 MSC313_QSPI_TIMEOUT_US);
-	writew(FSP_CLEAR_DONE, qspi->base + FSP_CLEAR);
-	if (ret)
+	if (ret) {
+		/* Stop the command, so that it cannot end later */
+		writew(FSP_CTRL_EN, qspi->base + FSP_CTRL);
+		writew(FSP_CTRL_EN | FSP_CTRL_NRESET, qspi->base + FSP_CTRL);
+		writew(FSP_CLEAR_DONE, qspi->base + FSP_CLEAR);
 		return ret;
+	}
+
+	writew(FSP_CLEAR_DONE, qspi->base + FSP_CLEAR);
 
 	if (rlen)
 		msc313_qspi_fsp_get_rbuf(qspi, op->data.buf.in, rlen);
-- 
2.53.0

