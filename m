Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823791;
	b=nGqJzySD7L8eplqD/NyzZ76FhYdctnFA4pDW6ckiAA28siDaTaVLBBIFYTAbVtSWldwy
	 YHUXsMVZR13V+W+8I3wLNBw17c6jPjlh2Si6FgHkXG3rJRqTeZzaBnmNjgFJP0oUB17qa
	 Rg4W9YrCelpbc3It/DRoC4nlLEeynEe55KhjRArS3avXAqUY5Kur+gPaZyvUQJAONVTqd
	 3HoUsnsOekn0LG3kZvHbNg7lXj/wZgqoddy//1Jib9/pB0TatTMsiRA7xDGe13mTDYqgE
	 pN7LWo20z9wVpIknj4UqnR5YNp0HIcvE2vK43FHu1egG4VWgDeagHOoJWkEEmlKicLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SpjyZEkIcXSlyMETfqDB9FzqoCo/1w9oTxY1vVlWc9k=;
	b=x+D6TpKi8m6O07RkKQlAtcTXhtwSAyDTJtVlg8sLuW3bHS8NhTe1oJnQrAQRoxrqAHoc
	 NyjrxiBnmfM7T1yYfk//4O3UpOrYw3CzsT3XWGij1Sn24fONXs5CMBlHAGPHCta17HU08
	 TGOH6F4W9QNt2kmgddwyh8a1kW21iwOVn3E4FjFqS5CAnnIU6ejO43uE/RhvljpuYJ3kz
	 sc4GSk5i9JxczYY9u8q07dCa6N3TzPf6yhlKXb6cgFNYynFFcg8781yZ6wWaiReqAL+aj
	 jgOzyCXgvyPXShgJ/XIebRF8C//P5gMTtfLZG6d+TRcTyCOGj3c4EjVMvbRnOlBpSYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggMECTIk;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7817606A334
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 13:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7817606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggMECTIk
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso472295a91.0
        for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 05:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823790; x=1797428590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SpjyZEkIcXSlyMETfqDB9FzqoCo/1w9oTxY1vVlWc9k=;
        b=ggMECTIkgU0AGrIAjhtt4+hyqx/ZegzVZv4A2iaRxS+6nj0KUA3fTLvNFlKEgmle6l
         YwUkLZo60jw5zp8hbbS2ZWMzUr1MNmjObWpNq0YMUR2sEvebiscOjaYOaOyEplMxUT5c
         4WNQYEMmVDXHRohqIuaGJbIKJ5rU2HM8o0+nIVTGB+9epzhQVxjeyKzT8LFGvPmDvDSC
         cq48fTJ3f9cUeL6f/nyoOaABYg8txLtRv5JQtw9+XZDMGMNQM4W6skDgSV1oYVcVpKcJ
         4aQQjEJGj2rmxfso1eTOWSkMd+Nh3ZA82kBK39HNnkfsrlHIfJ4ODv3tMDFRN9uqtE1+
         kz1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823790; x=1797428590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SpjyZEkIcXSlyMETfqDB9FzqoCo/1w9oTxY1vVlWc9k=;
        b=OsvRAzzgi9Oe3nZKsF3LUwR9KGucXgctmgcQBToCsvuoEsf9reUDVV9I+iWUMpww9Y
         YiANLDYBgujzlRU3A+Y/E1o45McM/8YTOkF8fhZNgvn3gZoA7SGBzb8VuHwWBkswkrL6
         zhms/bn0qSZAyDXo1+JQWeK5Hx6riiy2iZo8piXw3lCTwsKEsLxt5kuUEMRtEgimTA2M
         dRkqIFCmJHvwVinBtzJ6wos/GKnVcFa2GKbqkXQZ7Z5QgZxICOFe0z/Hs78X5qBqTm0J
         2ANDkeMsA8ij519h7umstSLYES/+qp6rpMKrzJfFS3rmeRUsawYntGHTYxpoMvvI+l0K
         LwhA==
X-Forwarded-Encrypted: i=1; AL+hErEO75K9PBreDFy6iDlwe6EeEq6LM42/wU4AmXZGlqj/4hhOx2cxzLiikyckxM89SWc1fdUfOCN6fOc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUNNd63VRdknCadgpn2r9G3/NBd+2oAMcJYKFiAfKDKQw9SYnc
	T+XYJN2odeCa81fCm1M5+khZkjZb6Ebi2q/F+U9FCzZoTWAvPHrH7qhD
X-Gm-Gg: AZFdTZcGSnjylEyQGHp101VrX/YNGOeeFF4jVkgqTx8H0hK/Bgn5WFQ1mlht6fsfGBw
	OFR2gxShoeAN+axZ3tTuaZfC7h0ok7dmx+vUkLkAP0vUUbVKnHY3wf0oC0B+/fpdNVeNYNr30wc
	defptBF5nmP984VuTlEIJJJfivfsLDLEvP/pLHKtnBQS5OVxUppkDVjmtqE0YtL/NhOiqV8eBq2
	AMeZvuYtkY2kAfCXP+NURxVhqLBAnyI8UPYxoIJ3AqgDGFEipnQksClbw5/wpDTvz7+ByULvJsl
	by2Spzl38aa+ZCBMFzHXeyszNPLhLc99n3gPbGko6zgaOjUdmhU0Zu0XLT2ty9I3Hu8H34Sx1lC
	KDBlK0MMY3Niinxxp3cy3dzZZG1KJ8Q/Xo/dYeksqwWB6X+iVF8ZYtqX/Rr4K0VibxvTQNiygxl
	OeWR3JOmSu3SF6wknhzoHQCwgf2CF8/5xfvG14pt69ACfl6e0ffgpDPqnVQ9HsbI+TTbqa0ss3s
	NMca1Fu20uYi4bjw5aG3G6OYyyGLLwJeia9pxS4qObG4gwplhRuOlDJkmgWEvCfGNouQwIH0bJ9
	WGfogQFiQlUvX/zM7HyWApDqMaVDKgCRtMT2VJI55CKzFH3fPvK/RWZHvtxDnrOmp7sRDq0r4A3
	riSfBZDx3fRBKk9WBowG9m3rpEriCGwO6DI1V2Wo2esE=
X-Received: by 2002:a17:90b:4ad1:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b86f32deaemr3218460a91.31.1796823789858;
        Wed, 09 Dec 2026 05:43:09 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-7932-5069-162a-9c7d-6588.dynamic-ip6.hinet.net. [2001:b011:2005:7932:5069:162a:9c7d:6588])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846513efsm2252415a91.11.2026.12.09.05.43.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:43:09 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	linux-spi@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Han Xu <han.xu@nxp.com>,
	Haibo Chen <haibo.chen@nxp.com>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	imx@lists.linux.dev
Subject: [PATCH 1/3] spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op
Date: Wed,  9 Dec 2026 21:42:47 +0800
Message-Id: <20261209134249.28957-2-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209134249.28957-1-s921975628@gmail.com>
References: <20261209134249.28957-1-s921975628@gmail.com>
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

pm_runtime_get_sync() increments the usage counter even when it fails,
and the error path here does not drop it. Use pm_runtime_resume_and_get()
instead, which leaves the counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths.

 drivers/spi/spi-nxp-fspi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-nxp-fspi.c b/drivers/spi/spi-nxp-fspi.c
index 66cb58f95fdb1..814b4feefc8e6 100644
--- a/drivers/spi/spi-nxp-fspi.c
+++ b/drivers/spi/spi-nxp-fspi.c
@@ -1136,7 +1136,7 @@ static int nxp_fspi_exec_op(struct spi_mem *mem, const struct spi_mem_op *op)
 
 	guard(mutex)(&f->lock);
 
-	err = pm_runtime_get_sync(f->dev);
+	err = pm_runtime_resume_and_get(f->dev);
 	if (err < 0) {
 		dev_err(f->dev, "Failed to enable clock %d\n", __LINE__);
 		return err;
-- 
2.34.1

