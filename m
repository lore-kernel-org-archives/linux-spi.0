Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961562;
	b=k4gnYLmWHCMeqqA6fxevyA6rWMSX/C0Ca13wkE5Vg4fyyE+Td259eM2bXg4c08DC8jbf
	 RkvjxJ9Ju29C7JhsAL42W36GWKvbdbCOS8A0BSuoII3Ty1y/flINWHJl433+N0fJOtdtQ
	 xwNuF+otkN7+BkqshICDqJlleHIrKEP1f/+TVoT6xqz1F1HYwhZXZ9Zm22B67uYJqXoqP
	 rr9IkFjble3CdGOnrisZLUYLaS0faUqaAyIuTxVHMdxJzYSLgFYZvMNST65oYyi4OqiRi
	 hi7ZY/qsXcJDgozt2SzJuWvch6dStOqPvC1zZ2G2wV/VfiDb2bHB/y1R2aLnyjvLZQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961562;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Date:Subject:To:Cc:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-OQ-MSGID;
	bh=6KkSQao2Vwyqt0fNL34rQ4QD/6dOaS1YcJvIiF+Mwm8=;
	b=GTvLJqYwC/uVUz+wt+PhLQ3Zf4jlxD0x1zmBcN1VzM0O1qwN2sBXIIK+yY0/rwvjamjp
	 YJEb74+ujWRAoc5bGi7T8BMZK4434/MWgcHQOcnHFUp3L5pFS9CPOLcJ4k5tLxL56uCQE
	 TCmky82xYUUCcnW5wPZySY6vNlq3JuEvt/miDkQrCjRZtbkCBughKrXqlbNKoS6nkiNon
	 SK0gyZCsi274TxHNYEh2ZUSNeCiBpqG1h3+U5EoyAezMttRHbi0P7zQTgMnqff1n0W+QA
	 /fSFqcxhf8wk6Pk32iBydKKrele3zyIxFEzpw3NEmrcZ1GNE5mrgKis39ANspHQ2pdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="KOfZ/PvI";
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53BE606A323;
	Sun, 29 Nov 2026 14:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C53BE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=KOfZ/PvI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795961557; bh=6KkSQao2Vwyqt0fNL34rQ4QD/6dOaS1YcJvIiF+Mwm8=;
	h=From:Date:Subject:To:Cc;
	b=KOfZ/PvItShh3ICG+fNRClu1oRAvOF5jSHMNZxqHuaeeWwyStNXe6X6sip6s/sPit
	 higz62GB5gAQ0fsz1tMcC+g9AHKQvXnAW+U1HKfnhmWkopO1jwUA5Gp+yPQi/g0FnR
	 c704Rd3xfF9DBt45d3hVEnhghoj1bm6s7aDh0qgA=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795961494tk7ue9wfu
Message-ID: <tencent_A1AF5465507D4851046481AE8A930A20EF06@qq.com>
X-QQ-XMAILINFO: MpYZqmNm/7vMODNUhSCA7yyLVceZ1V4UUWM0zBh/y1NUVV9YMyoisYEheZ3t7+
	 MKvMy4TKqWObbFRoLKPIS1kSE+aObBkD85w68hnongo5G0DjIRoTRtztuKH8zLk05ojdjb5DLUe3
	 O+GEWlcoxcaknMzPJsm9QX1eieHORZjDlVQ3vmEPfyJ+xKrRO/ugUI+rPFhEsY7oGfzZwXwl4heA
	 RHHQ9nARqxzUFzykjOCEGom1GwafatMuRC+4GNgFNSTabWwWHJH9VVxo6cDNYzDHBVGaQAbNfmX+
	 OQ5vrKz86f3AWje1uPO7QEzyRDesEETPvWalMZlsGdYxjjXflP8g/XHuxq3hZp7rMaoUkipsSr0p
	 G0c/mnP8/a5QDmjY+dMAxORgYIDJZUDL04P6oVbUGWngR0CUW5ZzK58vb844UhbWPkh9MAbuI82e
	 Pv26ugRprcwmzuFASbTAKpINTuTdwns6icXaF+w+pn/9n6TkhFEiGX9ucWK2sh+BiFk/95Gm1nfp
	 lnxqaFk3LMYbpCchIvsY2wloI0DqFbF7U68wJeWBUYVVU3aqQgXrgMJ9v8IzMh+fXpijB9cdEj7R
	 J93w6BDUQJhcU7mLDlhWoKKHYi8dMbCmvkeqJ2d7LLsxtCn6IAFgYcBX/WmddTxWahbU+4AP42CP
	 GLyPBC3pIY1HZD+iQsn8M7zqgt0NEA8p6FF2hwRHkZoaPh4vrbfqbwizDVslpTUQ0IStDOquwVl0
	 izGOI8/XMsb0L88aiSWmPyAeKb/kSUDAOlsJfDIxy4em3iw9/WrkyeNtUbVfZLJ7jouBqFc0AT2v
	 acfGF8yaStXvr39iKaCnHoKbPNh+iUZ0ngjK44vJ33zZbVVBLAbAcxj3hLyTQxRUqo0gT496oApX
	 2WQ0BZkc6TqEs7jMsvG0EXfQahAM8ZiS9wnTSobHkr8gLEM9A1Qie0Zhkijm9LyMCb97GlsxTz4H
	 He2DqjpCsf4etM6SBQbV+44MHMIKFbz4X9QJOipZ7ZPJ7bvT3NQqru1X30GAR68r6a/dcgb2Gvg0
	 rHK7bAEoGhSXTWO77xr2cKL0jkK+69CGMqNlzfuDqb9XhB844Qr4ObMv7u7nLJlktItKgHSg==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 16:40:13 +0400
Subject: [PATCH] spi: amlogic-spisg: fix managed clock ownership
To: Sunny Luo <sunny.luo@amlogic.com>, Xianwei Zhao <xianwei.zhao@amlogic.com>,
 Mark Brown <broonie@kernel.org>
Cc: linux-amlogic@lists.infradead.org, linux-spi@vger.kernel.org,
 linux-kernel@vger.kernel.org
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-OQ-MSGID: <f4fd7dd7f6381b29a266.1.20261129141134509848@1298662399.qq.com>

devm_clk_get_enabled() registers automatic cleanup for core and pclk,
but the driver also disables both clocks manually during initialization,
runtime PM, and removal. Devres later releases the original managed
enable again.

Obtain both clock handles with devm_clk_get(). Enable core at the start
of clock initialization and disable it on all later setup errors. Enable
pclk explicitly only while configuring the divider, and balance that
temporary enable. The divider-derived sclk now owns the parent enable,
so disable sclk before core in probe error and active-remove cleanup.

Fixes: cef9991e04ae ("spi: Add Amlogic SPISG driver")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/spi/spi-amlogic-spisg.c | 46 ++++++++++++++++++++++++---------
 1 file changed, 34 insertions(+), 12 deletions(-)

diff --git a/drivers/spi/spi-amlogic-spisg.c b/drivers/spi/spi-amlogic-spisg.c
index c59df9b115eed..0b44875628858 100644
--- a/drivers/spi/spi-amlogic-spisg.c
+++ b/drivers/spi/spi-amlogic-spisg.c
@@ -692,16 +692,29 @@ static int aml_spisg_clk_init(struct spisg_device *spisg, void __iomem *base)
 	char name[32];
 	int ret, i;
 
-	spisg->core = devm_clk_get_enabled(dev, "core");
+	spisg->core = devm_clk_get(dev, "core");
 	if (IS_ERR(spisg->core)) {
 		dev_err(dev, "core clock request failed\n");
 		return PTR_ERR(spisg->core);
 	}
 
-	spisg->pclk = devm_clk_get_enabled(dev, "pclk");
+	ret = clk_prepare_enable(spisg->core);
+	if (ret) {
+		dev_err(dev, "core clock enable failed\n");
+		return ret;
+	}
+
+	spisg->pclk = devm_clk_get(dev, "pclk");
 	if (IS_ERR(spisg->pclk)) {
 		dev_err(dev, "pclk clock request failed\n");
-		return PTR_ERR(spisg->pclk);
+		ret = PTR_ERR(spisg->pclk);
+		goto err_disable_core;
+	}
+
+	ret = clk_prepare_enable(spisg->pclk);
+	if (ret) {
+		dev_err(dev, "pclk clock enable failed\n");
+		goto err_disable_core;
 	}
 
 	clk_set_min_rate(spisg->pclk, SPISG_PCLK_RATE_MIN);
@@ -709,8 +722,10 @@ static int aml_spisg_clk_init(struct spisg_device *spisg, void __iomem *base)
 	clk_disable_unprepare(spisg->pclk);
 
 	tbl = devm_kzalloc_objs(dev, *tbl, (DIV_NUM + 1));
-	if (!tbl)
-		return -ENOMEM;
+	if (!tbl) {
+		ret = -ENOMEM;
+		goto err_disable_core;
+	}
 
 	for (i = 0; i < DIV_NUM; i++) {
 		tbl[i].val = i + SPISG_CLK_DIV_MIN - 1;
@@ -719,8 +734,10 @@ static int aml_spisg_clk_init(struct spisg_device *spisg, void __iomem *base)
 	spisg->tbl = tbl;
 
 	div = devm_kzalloc_obj(dev, *div);
-	if (!div)
-		return -ENOMEM;
+	if (!div) {
+		ret = -ENOMEM;
+		goto err_disable_core;
+	}
 
 	div->flags = CLK_DIVIDER_ROUND_CLOSEST;
 	div->reg = base + SPISG_REG_CFG_BUS;
@@ -745,20 +762,25 @@ static int aml_spisg_clk_init(struct spisg_device *spisg, void __iomem *base)
 	ret = devm_clk_hw_register(dev, &div->hw);
 	if (ret) {
 		dev_err(dev, "clock registration failed\n");
-		return ret;
+		goto err_disable_core;
 	}
 
 	spisg->sclk = devm_clk_hw_get_clk(dev, &div->hw, NULL);
 	if (IS_ERR(spisg->sclk)) {
 		dev_err(dev, "get clock failed\n");
-		return PTR_ERR(spisg->sclk);
+		ret = PTR_ERR(spisg->sclk);
+		goto err_disable_core;
 	}
 
 	ret = clk_prepare_enable(spisg->sclk);
 	if (ret)
-		return ret;
+		goto err_disable_core;
 
 	return 0;
+
+err_disable_core:
+	clk_disable_unprepare(spisg->core);
+	return ret;
 }
 
 static int aml_spisg_probe(struct platform_device *pdev)
@@ -869,9 +891,9 @@ static int aml_spisg_probe(struct platform_device *pdev)
 
 	return 0;
 out_clk:
+	clk_disable_unprepare(spisg->sclk);
 	if (spisg->core)
 		clk_disable_unprepare(spisg->core);
-	clk_disable_unprepare(spisg->pclk);
 
 	return ret;
 }
@@ -884,8 +906,8 @@ static void aml_spisg_remove(struct platform_device *pdev)
 
 	if (!pm_runtime_suspended(&pdev->dev)) {
 		pinctrl_pm_select_sleep_state(&spisg->pdev->dev);
+		clk_disable_unprepare(spisg->sclk);
 		clk_disable_unprepare(spisg->core);
-		clk_disable_unprepare(spisg->pclk);
 	}
 }
 
-- 
2.34.1

