Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798838107;
	b=sINLftOaSK2trp+K/kSNScNxT0Woxn3Aql0DwvlZWIyqrgv02jC2y8GrePHrT8Xjzzp1
	 8fkjfNpz1xJnjrUeMaFoTH08GWBsyAQmfNCw7Wz5hVsf98oefxRiYkPDgdlJWXY1GMFsI
	 6mpTPsDe2rXTirbQad/FzrCGH4ABARqwy7TQkbv4dWj0vvBYxJQYn3aAyd/HZiLIsQisf
	 Ph1nd0AwfjgSmkRkcyEnN3w/w6zycjjREWfQJnxQ2vRQ+tbYzBwZJqdqsKAoHNehTPT27
	 M5IcFQlUr8NlNg24+Y5vL73lvX5uRmDHaT0Ef7u/d/84dbW536dWgXVpMJ7QIj2JLiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798838107;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zmLPUapUw4PICUZnCzCkgBbzxk0iHV7YPD3imyus8Ds=;
	b=kRD9IE1byai9vqB4JMtIbirxAFGEiDDhUZBa/Xz+fG0bm6N5zi3FQO2GMIgA6RhO5Umt
	 FZXWRBiItepmVAMdJ4NeTODoLiI8i301hHsK/o4YSQtixFIBSFD5U+YaYT3lbGt302MiN
	 P9D9qoSQRIvoIo9lR2q753SROaLGoE6O2GGvaQybBK080p2vfY8eetGAEm4s7/6YIWCy9
	 hwI2VXE/5pFobn2vNcfxGNpXCYNhGtrUt2oC/KBK6Fp2osZVnBLskyee+rQE6+RQDufo8
	 Y6eh2GRPSuQSRQOtRdwRLM1g30GQT+y+PBBMimc+USDXR6pIyFFD/o2W0eyX1iyMPAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=exS8hITn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58AE9606A31F
	for <linux-spi@vger.kernel.org>; Fri,  1 Jan 2027 21:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=exS8hITn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4B871F000C4;
	Fri,  1 Jan 2027 21:15:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798838106;
	bh=zmLPUapUw4PICUZnCzCkgBbzxk0iHV7YPD3imyus8Ds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=exS8hITnTzZI+MTpKXwh9qNyez3N1c3UqyCq9BzCLkwlVtWOlATUXqna1f5TrB+St
	 8pn29+xQZzhr2GwRVMKSAr3kqLiT9KLWcA8GJgUyOQED18LLRNZWY7LNZJ4HWTBo6l
	 fR/X7PQH/niUo59kcW3dOHm/lmTxoITEModJ6Y6VUTPvmNBNWggcnMadO4xunRQ2IW
	 v90S+pPyYRYA2d+HLWc1txGnbpJjut//qEtnAyM1DeAuYXMTF87FztORnLMSrrvAOm
	 lJP5KYjzB3ooptBn/P38e4iNSUWmdonGnagNXIKY1Nb7vvc/VD3rC74aENO+luHiRr
	 oGlbPlYltNJhQ==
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
Subject: [PATCH 5/5] spi: Test spi_async() in atomic context
Date: Fri,  1 Jan 2027 16:14:58 -0500
Message-ID: <20270101211458.666075-6-sashal@kernel.org>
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

Check that spi_async() doesn't split or optimize a message with
interrupts disabled, and that an error from optimizing it later ends up
in the status of the message.

Also expect exact counts after a queue error again: spi_sync() has
optimized the message by then, spi_async() has not.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/tests/spi-core-kunit.c | 67 ++++++++++++++++++++++++++----
 1 file changed, 60 insertions(+), 7 deletions(-)

diff --git a/drivers/spi/tests/spi-core-kunit.c b/drivers/spi/tests/spi-core-kunit.c
index 36a5da0692350..a9327bbc77ea8 100644
--- a/drivers/spi/tests/spi-core-kunit.c
+++ b/drivers/spi/tests/spi-core-kunit.c
@@ -4,6 +4,7 @@
 #include <kunit/test.h>
 #include <linux/completion.h>
 #include <linux/errno.h>
+#include <linux/irqflags.h>
 #include <linux/jiffies.h>
 #include <linux/spi/spi.h>
 
@@ -12,8 +13,9 @@ struct spi_core_test_ctx {
 	struct spi_device *spi;
 	int (*queued_transfer)(struct spi_device *spi, struct spi_message *msg);
 	int optimize_count, unoptimize_count;
-	int transfer_err;
-	bool bad_opt_state;
+	int transfer_err, optimize_err;
+	int xfer_count;
+	bool bad_opt_state, optimize_irqs_off, queued_split;
 	struct spi_transfer xfer;
 	struct spi_message msg;
 	struct completion done;
@@ -24,6 +26,11 @@ static int spi_core_test_optimize(struct spi_message *msg)
 {
 	struct spi_core_test_ctx *ctx = spi_controller_get_devdata(msg->spi->controller);
 
+	if (irqs_disabled())
+		ctx->optimize_irqs_off = true;
+	if (ctx->optimize_err)
+		return ctx->optimize_err;
+
 	ctx->optimize_count++;
 	msg->opt_state = ctx;
 	return 0;
@@ -41,10 +48,14 @@ static int spi_core_test_unoptimize(struct spi_message *msg)
 
 static int spi_core_test_xfer_one(struct spi_controller *ctlr, struct spi_message *msg)
 {
+	struct spi_core_test_ctx *ctx = spi_controller_get_devdata(ctlr);
 	struct spi_transfer *xfer;
 
-	list_for_each_entry(xfer, &msg->transfers, transfer_list)
+	ctx->xfer_count = 0;
+	list_for_each_entry(xfer, &msg->transfers, transfer_list) {
 		msg->actual_length += xfer->len;
+		ctx->xfer_count++;
+	}
 	msg->status = 0;
 	spi_finalize_current_message(ctlr);
 	return 0;
@@ -56,6 +67,7 @@ static int spi_core_test_transfer(struct spi_device *spi,
 	struct spi_core_test_ctx *ctx =
 		spi_controller_get_devdata(spi->controller);
 
+	ctx->queued_split = !list_is_singular(&msg->transfers);
 	if (ctx->transfer_err)
 		return ctx->transfer_err;
 
@@ -232,11 +244,11 @@ static void spi_core_queue_error_test(struct kunit *test)
 	}
 
 	/*
-	 * If the core has optimized the message, it is unoptimized on queue
-	 * error. Pre-optimized messages stay optimized.
+	 * spi_sync() unoptimizes the message on queue error, spi_async() has
+	 * not optimized it yet. Pre-optimized messages stay optimized.
 	 */
-	opt = ctx->optimize_count;
-	check_state(test, ctx, opt, p->pre_opt ? opt - 1 : opt, p->pre_opt);
+	opt = p->pre_opt || p->use_sync;
+	check_state(test, ctx, opt, opt && !p->pre_opt, p->pre_opt);
 	if (p->pre_opt)
 		spi_unoptimize_message(&ctx->msg);
 
@@ -250,8 +262,49 @@ static void spi_core_queue_error_test(struct kunit *test)
 	check_state(test, ctx, opt + 1, opt + 1, false);
 }
 
+/* spi_async() can be called in atomic context, but splitting and optimizing can sleep. */
+static void spi_core_async_atomic_test(struct kunit *test)
+{
+	struct spi_core_test_ctx *ctx;
+	unsigned long flags;
+	int ret;
+
+	if (IS_ENABLED(CONFIG_PREEMPT_RT))
+		kunit_skip(test, "spi_async() takes sleeping locks on PREEMPT_RT");
+
+	ctx = spi_core_test_ctx_new(test);
+
+	local_irq_save(flags);
+	ret = spi_async(ctx->spi, &ctx->msg);
+	local_irq_restore(flags);
+
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_NE(test, wait_for_completion_timeout(&ctx->done, msecs_to_jiffies(1000)), 0);
+	KUNIT_EXPECT_EQ(test, ctx->msg.status, 0);
+	KUNIT_EXPECT_EQ(test, ctx->msg.actual_length, sizeof(ctx->tx));
+	KUNIT_EXPECT_FALSE(test, ctx->queued_split);
+	KUNIT_EXPECT_FALSE(test, ctx->optimize_irqs_off);
+	KUNIT_EXPECT_EQ(test, ctx->xfer_count, 2);
+	check_state(test, ctx, 1, 1, false);
+}
+
+/* The message is queued by then, so the error is reported in its status. */
+static void spi_core_async_optimize_error_test(struct kunit *test)
+{
+	struct spi_core_test_ctx *ctx = spi_core_test_ctx_new(test);
+
+	ctx->optimize_err = -ENOMEM;
+	KUNIT_ASSERT_EQ(test, spi_async(ctx->spi, &ctx->msg), 0);
+	KUNIT_ASSERT_NE(test, wait_for_completion_timeout(&ctx->done, msecs_to_jiffies(1000)), 0);
+	KUNIT_EXPECT_EQ(test, ctx->msg.status, -ENOMEM);
+	KUNIT_EXPECT_EQ(test, ctx->msg.actual_length, 0);
+	check_state(test, ctx, 0, 0, false);
+}
+
 static struct kunit_case spi_core_optimize_cases[] = {
 	KUNIT_CASE_PARAM(spi_core_queue_error_test, spi_core_err_gen_params),
+	KUNIT_CASE(spi_core_async_atomic_test),
+	KUNIT_CASE(spi_core_async_optimize_error_test),
 	{}
 };
 
-- 
2.53.0

