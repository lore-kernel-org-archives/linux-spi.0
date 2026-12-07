Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664012;
	b=toJAnb2qO3hTDBVZtA+6pQSMul42R3IMNxD/KCh4Dafx8KZvN6KqdJQInEJKc32JPkJe
	 7NMAAKqsvOD6x94SVmM73UW0mzb4bGGtlfJ/moiHsaLZ7sXmiJylFBcGeBxtXGULYbQI0
	 g9wAu8d2uVWpby4+LuZQgtLPQFRpY1z8Gh9F0J6BKqWQkzQpmVXDqtL/t9LpV6Ey1nWWP
	 fGZVKqmPFERebGQdmJhS57fYkCdKwD0pIgiAiVSrjTGW3I1c0eXVokufiWTmGkdooYRpR
	 PTUAFxrrOTicTKyWXxGbrRvlkxUbZtxbpJ0mZ4IU+j+h1U4rycaB4JUfQoIzhPogFmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=02i98F1br/Cb0j4A1FC+SeWfn0oZptzp9uL8+ir1QSo=;
	b=YfBkd0TPUAMxPJKDemSERLk7wGk+4YC1k8vgIH4TkkWvyluJUUNeYDMZa2fPIXLjOpSo
	 rV0+onzRXHRB1R2C59TGZXkn3WktHaNjcGW5123szBbpKLkj/Hzo/09qfBseEdsuoOfjw
	 BIvo8TfGP2CIlGwkTjWXaA5GGNcJnuWo8rxBl27sBP+OHP7nEeuVgakXb51dE9jVaQUKK
	 IdBSKLVTkDzvnqakC7QYeiUEsI5pBTRPyBDq8nTCCnHorKfZCmn6pHs5lyAQ+XCOqc2W9
	 3UpbCDHKd5LgyQbSaCDLSR471eGin4MEZZ9J1MH9NKiRoV7Lao9DuCLrIBeILNTMDSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTtmCdfA;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5B1606A686
	for <linux-spi@vger.kernel.org>; Mon,  7 Dec 2026 17:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B5B1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTtmCdfA
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f045b921caso24667015ad.3
        for <linux-spi@vger.kernel.org>; Mon, 07 Dec 2026 09:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664010; x=1797268810; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=02i98F1br/Cb0j4A1FC+SeWfn0oZptzp9uL8+ir1QSo=;
        b=JTtmCdfARUbdXNAS9xwq0JW+6mQ0PZLOJgeCHlQ72nDTbaBrXCOsB86D/Vq0BzX4+K
         Tk4bMLT7mGVRNQRYtTnxl0t2XiKqGDqtp+TjNtFoLkI912UgbV6FenPscYRNxJxqpdD8
         4VVTlfvW/Jz/0z6nVPVaQ4yX6Vr/8G/R47oYlokPcqAK+sZTQWy5S3wJQmKJudChWSEq
         jRVeeYJMnJrkEOR8ncLHpNBOcOWuSNGXJ8PqUu3YYeodtmjRpoPxkaedh6QtO8EueZpC
         0jnZniKb3l3FLNeTzKZHq+M0UVhW7tHD1cte07tAnZKwPyarE+slHk06dJJNhsivQMaH
         CUpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664010; x=1797268810;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02i98F1br/Cb0j4A1FC+SeWfn0oZptzp9uL8+ir1QSo=;
        b=BVKXSQyS8o/9KZK32EXQpGEup6KgvTh2Tju9DmMmcOShgWhFz3T6LU+D1zdgXd3riu
         CM4KGgZYQwZY4imPtScf/pbTvfuowt0QbCJ1E0bZiDaNdI3osGZJCNcSF6UNYFK093gS
         sW0w+mTDQSdW0PGYm9Wm/AQysucVnHP9zJ6s7uJZhmxp9Xv0kl8kJJb0zGpu1TBSCX36
         tgq0XDIa21EcQRSRz4mQETLxjnpbZlMdUylBlAk3K0Jp7El4TteKy9MUjz3mMzfD9hHN
         7p2GKceJ2L7lWCqKvuSe/aSbEDGaeUYtNCfdNOWVA0+I2dWJ7dsUzP4MiihmPE93eiJ1
         bzyA==
X-Forwarded-Encrypted: i=1; AL+hErFDjdlj5lvbK8Nfr2xmLBcP9jPpMWG0Lm3Z1NRp3BlhD03YHebXRLw+fbvVf+ZL5C3+IyNKwiL3VF8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEQdYVWxb3az7xY3nVNN5Oqxrb9e6fBEoHIegDiS3Q7gOsmxqv
	S4pWKjTXK5ohhz5kJ4VU0griQtlTe1jkIpd/8E2aPj25fyzGLC8da3m6
X-Gm-Gg: AZFdTZfKHDSBmpqkIdpVSqWTpZ0x/qYx8tzFVLUPqypqfWzPWqjhdMB9Sc1HrJP9P0V
	wzR5ba7L/mKRFtiCvkhza/X2s/1D1xZnTUgTH59ZsZY9LW7ZuQBHHNNO3gj1yzbFwDcEd8kTbBj
	Z5t+lxLdvnII2YaXIQTbl4D4uUd4Fk0QBMvIl6n9LRRGwkZDSGNpTW7oesbIk5FMBPe2XA81yPo
	XBWT1WlqjfDVfPCwrWKxFQD0YA90RZEfi2uwaKce7qDLQkZcWFczQ0crLBsxda0XOoE7xxqStu8
	DnNlB+/OV3n6ZN1NNLOGBY7+PT0a6vi6J5o0vAWtEPc6jValoedKdJrHWmDUHPzOparhfJzQyRj
	Uc4iFCg9RODx61h98UeWoUM8IDjS8VXJN4Dt7ELHQvg4vlYPD3mONjSyhTBVWaZ7r6t4zu8oOOO
	9r3ze5+CaArxC1Aow0sAJ3myC4Gn7/JfPOBoYERSc5U4VS3m+ZQ7lh7xwtZIcAJres1zi/mpEsO
	CbTpTAxNKodfgaxdAJspNlTO2XhrRVdCdz3PLbg4eTk15Fw/BUy3Qfqk6fvEVJhzmfH/JR07aLO
	NA6Y5OfLHS8QRRwj8Looxec9WO2KSdZ5DDcx/XFAt9fwxn9PiFcYYuHlyq9h9/qQ0rnCLZiIuHx
	mfNgTjzeuJk5jJwPELAd/25Oo0Iilf0kDjKBeTPlb7FZB7IMUGLZu5YYWN3GL6osb
X-Received: by 2002:a17:903:1b4d:b0:2f0:22fe:65e5 with SMTP id d9443c01a7336-2f1ba231805mr107076625ad.60.1796664010223;
        Mon, 07 Dec 2026 09:20:10 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e830sm54546955ad.3.2026.12.07.09.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:20:09 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Han Xu <han.xu@nxp.com>,
	Haibo Chen <haibo.chen@nxp.com>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-spi@vger.kernel.org,
	imx@lists.linux.dev
Subject: [PATCH] spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op
Date: Tue,  8 Dec 2026 01:20:03 +0800
Message-Id: <20261207172003.59613-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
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
error paths. The patch was prepared with the help of an AI coding
assistant (Claude).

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

