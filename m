Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798838104;
	b=jCbemy8zBSGg73q6j8CJiu37Fz6RGzi5EsBjhNjOxj+zyQqQrFuac+hMCGBNr4F03wy9
	 P3s1LHTh3Psuv3jQa67vC+5CLsLJKv5P2ZPqZOrRSQaM1+8IRwjFhzURuXf12X6rB7hke
	 48Oms7sD/W2cfgpo40BX1ZLIrI8S+l5kUzCFTRHnGp1hJux382sABhuVAjb45KnTUVKZs
	 IGreN/87r4rPc6/IK05qEiX5kQtsH6+lNlYHJq3f4xUP2q06T6xRFSprfM1CP3Nb+vaYb
	 OJKnMqgHNQMSmOf7A0LJjN+vTXpGc4fknq3yoIDHalzCrV9dORgS0JNy9ZFiG6PUr0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798838104;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=655BO1Scku+yM0D1rMD41RTLr44lDNvpqr7UbHC44lg=;
	b=fnCmDxYRGNLbK0sBUO+88DUHdxe4KJx1Nu2QMhMzYSK1c+sXHt6OAlhZPh6+65muPktr
	 FzAc/FVi4YujXaES+ntbeec4OX/Ykls/TasjybzLxSUHYzmOE6B8ylV8MzwGNtIbkHDPp
	 +892g2qvBVECke0Oe8yrzN65dR94TZKw+QMgSRp62s8LjRxQKrU3dGlyIT53EHHBIJlb2
	 G30PmXPbdqg5UonrMvakl7HbYm+y+WH3w26Od3nWrHuqd2xPMouW0tIry5KYSwO1nnwJP
	 +mVKQueu35mOWVdEt2z0E4nRULsX5M2hP9PCpALb4nMzYKQL2clGlC1oqJZVlncbFDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PddGJHl/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B9C7606A686
	for <linux-spi@vger.kernel.org>; Fri,  1 Jan 2027 21:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PddGJHl/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35B3B1F000C4;
	Fri,  1 Jan 2027 21:15:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798838104;
	bh=655BO1Scku+yM0D1rMD41RTLr44lDNvpqr7UbHC44lg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PddGJHl/mOfpBwIORAdkwMjiVPtsfiiYI9ZZMCmcLskDSmRYkhHLKthVpPNp7HTF7
	 sIawJGF4wpNk9VeddpjZLNEWPcJ80+p+waDG0UCJwwjUldMwz6FjRtnrhI75iFHP84
	 KA7wjZkpvc3cNCbyV+2guxIn5zGgu+uIoRUiCzwbyPq/i2I2xnNxxGsbEAgQBhtcrs
	 b5wFF/cn42aEzeEUTS1RYMd4B50WVy+ZrFShZDPMaqoccOZev4ezmpu1kyqrCfN0aM
	 PH1S/qDU0iEOnWq7fOmLhPiauw/tIojuH0BbsQrMKMRStSI+qtpXAcFD9hVis+qHnz
	 HN2CMNa5iCdeQ==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	Jonathan Cameron <Jonathan.Cameron@huawei.com>,
	Joseph CT Chan <josephctchan@google.com>,
	David Jander <david@protonic.nl>,
	=?UTF-8?q?Th=C3=A9o=20Lebrun?= <theo.lebrun@bootlin.com>,
	Dhruva Gole <d-gole@ti.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	linux-spi@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 3/5] spi: Don't expect spi_async() to optimize a message in the KUnit test
Date: Fri,  1 Jan 2027 16:14:56 -0500
Message-ID: <20270101211458.666075-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101211458.666075-1-sashal@kernel.org>
References: <20270101211458.666075-1-sashal@kernel.org>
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

The test for queue errors expects that spi_async() has optimized the
message once before it returns the error. The next patch leaves this to
the message pump, which never sees a message that wasn't queued.

Only expect that a message which was optimized is unoptimized again.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/tests/spi-core-kunit.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/spi/tests/spi-core-kunit.c b/drivers/spi/tests/spi-core-kunit.c
index 5ddd6c574170d..36a5da0692350 100644
--- a/drivers/spi/tests/spi-core-kunit.c
+++ b/drivers/spi/tests/spi-core-kunit.c
@@ -203,7 +203,7 @@ static void spi_core_queue_error_test(struct kunit *test)
 {
 	const struct spi_core_err_param *p = test->param_value;
 	struct spi_core_test_ctx *ctx = spi_core_test_ctx_new(test);
-	int exp = p->exp, ret;
+	int exp = p->exp, opt, ret;
 
 	ctx->ctlr->must_async = p->must_async;
 	if (p->pre_opt)
@@ -231,8 +231,12 @@ static void spi_core_queue_error_test(struct kunit *test)
 		return;
 	}
 
-	/* Core-optimized messages are unoptimized on queue error; pre-optimized stay optimized. */
-	check_state(test, ctx, 1, p->pre_opt ? 0 : 1, p->pre_opt);
+	/*
+	 * If the core has optimized the message, it is unoptimized on queue
+	 * error. Pre-optimized messages stay optimized.
+	 */
+	opt = ctx->optimize_count;
+	check_state(test, ctx, opt, p->pre_opt ? opt - 1 : opt, p->pre_opt);
 	if (p->pre_opt)
 		spi_unoptimize_message(&ctx->msg);
 
@@ -243,7 +247,7 @@ static void spi_core_queue_error_test(struct kunit *test)
 	KUNIT_ASSERT_NE(test, wait_for_completion_timeout(&ctx->done, msecs_to_jiffies(1000)), 0);
 	KUNIT_EXPECT_EQ(test, ctx->msg.status, 0);
 	/* Resubmitting the message after the transient error clears succeeds cleanly. */
-	check_state(test, ctx, 2, 2, false);
+	check_state(test, ctx, opt + 1, opt + 1, false);
 }
 
 static struct kunit_case spi_core_optimize_cases[] = {
-- 
2.53.0

