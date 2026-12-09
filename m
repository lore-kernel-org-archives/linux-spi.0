Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823796;
	b=E8KIcUgcV+lMSrE6m2FZ9pr06vZDQZSQtAcpuRZHmhT6v73dZVTIIwA4d2Qi7wjG9Wtx
	 /mkpR/oF+VIcjzM0UNifWI+Xe3qw3Xla3Hepjkx4M80LJRJPdFkirSHXN2unnhzJHv/7x
	 Do5e6+yxu1dXOEnRrrNTYXbipz2s+o7LVDOhuecWew1T5jBecUFGNnvBIULlNQ4ht9WUv
	 akVcc/VD/C9aIWQUwAR89TFbx0SA/WvkMuVZLxXI/fvBXWmfPa0d3gRR7sA/KwrWotwtb
	 M3AoPMRoPVbjuCAYEOfDn28gtBtLnnMuRCMUvlmy3VBWzdy2M94ZM1sSm4b9i7QqZUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZAmLkRxMDwlGd/wpcRsYwnOp04+4jYpnZpK00xgSnnE=;
	b=AJR/1gn7ncAuZm4SvAvjo0ancS6G9trcudLNEtmHzsedykEGa7eVz7UkX+penCAdP1IA
	 CzF5p2R4mD18MBKJHnt0Nowo2/2jBHvuAefHlXqQP7lhWiVc048bSI6P3uzwVFsIYaTSS
	 dEGO0pvTztbluMSu/RYXVGb/WOUftFz0oezODvZImMf+ZK9JfgHbM5tKPVz7j7wStrYuv
	 zxHdeKDO6xfym+4cADM6Rrrf5AoGkoMTauHhyVEaR+iMFDLYTMNNg6PO8dBMhtU6FNsBt
	 7zCRH07Oi+55n77wIm9WXLGApSo0oZS9XHT2FnCwaYTm//JsQegMJ81j03kFcXD0WJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLD59Cbk;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F839606A330
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 13:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F839606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLD59Cbk
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so503622b3a.3
        for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 05:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823795; x=1797428595; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZAmLkRxMDwlGd/wpcRsYwnOp04+4jYpnZpK00xgSnnE=;
        b=bLD59CbkdLr+LUYz3He7umy2MN8X1b/KYGSd3nWUhkeMWHrw5ZtY5dKI+THBbcIYYW
         3Oiv7y+kemcxMC6xcJncYiv9dvxJeR2q1Ntt6yMBzj/u2fHojVXK42e1nnjTlHquWTN1
         gWoumVswKWqnXnmJYVNvSray87ZKcgso+GTJmPO0qQXCrtTSopKnXLP6qRSdlE+yHvZ7
         AweAvf8iCqDThFZIq1efuUp96xnzayhvf6bIVDBWU5Ejai31y9V4Wn6IZ+OUMmN00+6B
         Ty0dsHDXR3vg3KnMNwFm/UUcZSJITECHKnHDtDLL0tBcH0fh98G2ZJWwrFkPxyLmu+Gy
         mdNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823795; x=1797428595;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZAmLkRxMDwlGd/wpcRsYwnOp04+4jYpnZpK00xgSnnE=;
        b=AjCYESP6PJis0qai9YJGAOK7KCTr/rDMd80JPnBFLLt/++OSiTBfUmebm+p9008TcG
         Rc8D00xHxQ42275XTMAdVc+MJv0L8WxhA0be495kiBzcSxGSee7rZhT3t8A0/Zaff3zv
         r+5yu7z7llCoBfQIJ5QiR2q54dS9LfoQfaEhOAtUJcCTByGQqbRZlQHY4LBRQoeP3LZP
         ADfvj7Ka/u/3jJdX0/gnoNYUzMiuWlCNKsHb3u0STO4v9ZwkTPismG5r8zlh5doCeCRi
         q8cEumG2LzSFUpekpUkQI5C5QTucPgAH5xqbQwLNzdQTUMt/vXdq3Ra3rgAdn+sVbadc
         Xehw==
X-Forwarded-Encrypted: i=1; AL+hErGXiBxeVt4LxL0q2RWttD8tzyR9WqXueXwYZyh5jUWQHj2h3JDeHfQiNICaH9EkBEO8138X02n/euU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxY/5gfxFKoSXFKx0wztgjHuIw2BTBt5oI9NgNZjc8ScRl/Jtg
	aNSnnLzB/CBFykCe3hEBqnbpubfHk7DsI6tO+jLwgMBfRki2C92PfJnj
X-Gm-Gg: AZFdTZciwCvHNJL3rAaPAWOcxhyBPPkBmy1FbwXqLhVJOaNjqq6lgaSkpe4CLS+4PwC
	UKtJxXpUSo1PEyPAGnAz2rhh92460u4A6n6Y+zDm8GPxkcLqgzRIlfz+vZioWAYdKtrFd9WzbO/
	CBRB56BFywJ0l1MF5GDa39hdvach/2TbtSiMU/Rn/G95zJsQbsPScJoO8rrQh8xWAymwwNoBXGK
	TQEOhSQfnPU9zH9l7f6F7LpPbTdxPRhnsV2VkyA7a1Q0WMHdP4r44gFZ1vHfTmOt7r6Z8rItrNm
	Uv8XLAL1+ShCXBnD8sGyrgFq/avIuc3PSNVlT/3gZ1KjCmvit8ZNSVPNuIDII5mOSWt7f19+U4F
	2asWsZzPbxN/CeEq9ra54l7gwishmkdvPKUXs4VzwSri2T2URjVtjmsCRTJyRBh1FYuJ6Ex+BzF
	pGgxckbZttcj5ij3c7D7TZ4m0YrqG4xhAn6Ewf6ngbTNluI8R4Yck3fIfFBeI3rz+t8ZBw172og
	rAPoynfE8u8y794sMaMUB//efop5NsSMTo8laxY2RydHellDdgK8+kM5XVc54XMGLyu1vWo3gpX
	X2guqReUE0kg/va0JlaLF5PHTEVFAF9V3+DQmZwepgmWcJMLqvMteYNHLwWBB1f2OCrVTRbFngs
	fxT6y1EiuH2TZzLcDMSADo8kgjpRKFPi0fowKM0jHNq8=
X-Received: by 2002:a17:90b:1a82:b0:3a8:59d3:5317 with SMTP id 98e67ed59e1d1-3b86f38735amr3308747a91.32.1796823795371;
        Wed, 09 Dec 2026 05:43:15 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-7932-5069-162a-9c7d-6588.dynamic-ip6.hinet.net. [2001:b011:2005:7932:5069:162a:9c7d:6588])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846513efsm2252415a91.11.2026.12.09.05.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:43:14 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	linux-spi@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 2/3] spi: Use pm_runtime_resume_and_get() to simplify error handling
Date: Wed,  9 Dec 2026 21:42:48 +0800
Message-Id: <20261209134249.28957-3-s921975628@gmail.com>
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

pm_runtime_resume_and_get() drops the usage counter itself when the
resume fails. Use it instead of pm_runtime_get_sync() followed by
pm_runtime_put_noidle() on the error path.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 drivers/spi/spi-rockchip-sfc.c | 12 ++++--------
 drivers/spi/spi.c              |  3 +--
 2 files changed, 5 insertions(+), 10 deletions(-)

diff --git a/drivers/spi/spi-rockchip-sfc.c b/drivers/spi/spi-rockchip-sfc.c
index decec541d47cf..67f10668e48e8 100644
--- a/drivers/spi/spi-rockchip-sfc.c
+++ b/drivers/spi/spi-rockchip-sfc.c
@@ -529,11 +529,9 @@ static int rockchip_sfc_exec_mem_op(struct spi_mem *mem, const struct spi_mem_op
 	int ret;
 	u8 cs = spi_get_chipselect(mem->spi, 0);
 
-	ret = pm_runtime_get_sync(sfc->dev);
-	if (ret < 0) {
-		pm_runtime_put_noidle(sfc->dev);
+	ret = pm_runtime_resume_and_get(sfc->dev);
+	if (ret < 0)
 		return ret;
-	}
 
 	if (unlikely(op->max_freq != sfc->speed[cs]) &&
 	    !has_acpi_companion(sfc->dev)) {
@@ -803,11 +801,9 @@ static int rockchip_sfc_resume(struct device *dev)
 
 	pinctrl_pm_select_default_state(dev);
 
-	ret = pm_runtime_get_sync(dev);
-	if (ret < 0) {
-		pm_runtime_put_noidle(dev);
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
 		return ret;
-	}
 
 	rockchip_sfc_init(sfc);
 
diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
index 439ba043bcbf7..f23f0be2b999c 100644
--- a/drivers/spi/spi.c
+++ b/drivers/spi/spi.c
@@ -4346,9 +4346,8 @@ static int spi_set_cs_timing(struct spi_device *spi)
 
 	if (spi->controller->set_cs_timing && !spi_get_csgpiod(spi, 0)) {
 		if (spi->controller->auto_runtime_pm) {
-			status = pm_runtime_get_sync(parent);
+			status = pm_runtime_resume_and_get(parent);
 			if (status < 0) {
-				pm_runtime_put_noidle(parent);
 				dev_err(&spi->controller->dev, "Failed to power device: %d\n",
 					status);
 				return status;
-- 
2.34.1

