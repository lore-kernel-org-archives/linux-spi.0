Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798838105;
	b=aFoez+An4JAWYHPvbv2yxI6rrGvnWFRa4+w6PonCVdUJFUiw7rQ8d6TE9W5RBLLRysMo
	 k8CULvqXR7EdHgXC9TzVECi3fmf7iQ4xBUFvPYEIyADNi99u0xAkmvcr2L7k5M5WxT+dx
	 2gVH6Y53JyP44MKyk7ivQYDLeDgk1rTNyFeLPHch18SB1hpycJeR/bcxcDiejixGQLWeU
	 uf/TKP/n8kmhLE5u4F4oiJUdwd8DwgsvaDceZ3vgWolMblzzkdivdCo9dFi1tveVK32II
	 EXxUVsmHrSSuV43IYJY7xh8Fxjuz4rU2XFgYIyjnrLn7ukjT/1BSGOfAkoG9VZAVYBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798838105;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tbHpwN2ve3MJT3cI0xEsnCl8Dj8oUcnUE+DieV9dJsQ=;
	b=QFQK8E6KIoHJogrWTkhJfs2hMvjs3pMSUEiZ2tz9vguklz0xK1NEhwy79DwTRVi/yCX5
	 mysSKwp+VbdKTISfLXLf4VXnm0Zgzok4REo8nOU0SgkdF47h6IHwOXi3GoJjCEiQ4Fgv/
	 fJ9CDdjte4J2V9WTQq+qluObbVk2qz8NvIt4jr/KJCRcEWO4Gdn215bcw1e+LKn198XNd
	 PfnvbDMjLmnMwL1c8cv0Maxa1mEHdC6oO0xfiZhxkTU2nmOV90yTJvhZAnv6U+9StdG5I
	 kDsm2oUFiJo4fn2CBRfwfGrYal1i5pxwj5SZMJc3cpP9zietMzOxCwKp2LFxON6beXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oH2JvTLv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE665606A686;
	Fri,  1 Jan 2027 21:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oH2JvTLv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83E461F000D2;
	Fri,  1 Jan 2027 21:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798838105;
	bh=tbHpwN2ve3MJT3cI0xEsnCl8Dj8oUcnUE+DieV9dJsQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oH2JvTLvdJn3ql5dWCuZY87zdU6o2avEyzTV9jk2MK5NzQFXjPJlGlX84uBmhkavj
	 rGBP0J+Dy0B4vgJ0pTLlnzQHx3nD3skPl+2h/vskrhiYmepSClLjOSO/2Za63joVZf
	 feHRsbbNhON2nX7WL1cIeennbknk+xDzi1u2qhwMvsaH2RsoNKhuANNrnkDowax1I4
	 wah3eUeiZ661CZQsQx99YkCaoqrS53/uJDaWqiiY2DHvCm8e8IJQDIGbmNsJZoSy7r
	 UP2bhUnuwZICnnJ0tRZOmA/aSxOcn3uvhmanOgc9dwB4RpHEUl0ZfPLE85nigkJyUe
	 Khdu/LIs00+MQ==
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
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 4/5] spi: Fix sleeping in atomic context in spi_async()
Date: Fri,  1 Jan 2027 16:14:57 -0500
Message-ID: <20270101211458.666075-5-sashal@kernel.org>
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

spi_async() can be called in atomic context, for example from an
interrupt handler. If the driver has not called spi_optimize_message(),
spi_async() optimizes the message itself, and that can sleep:

- Transfers above the controller's maximum size are split. The new
  transfers are allocated with GFP_KERNEL.

- The ->optimize_message() callback of the controller may allocate memory
  too. The one of spi-axi-spi-engine allocates a program, for example.

With a test-only size limit in spi-gpio, the interrupt handler of
mrf24j40 triggers:

  BUG: sleeping function called from invalid context at include/linux/sched/mm.h:322
  in_atomic(): 1, irqs_disabled(): 128, non_block: 0, pid: 0, name: swapper/0
  [...]
   __kmalloc_noprof
   __spi_split_transfer_maxsize
   __spi_optimize_message
   spi_async
   mrf24j40_isr
   __handle_irq_event_percpu

Only validate the message in spi_async() and let the message pump
optimize it. The pump can sleep, and it already split the transfers
before commit fab53fea21a9 ("spi: move splitting transfers to
spi_optimize_message()").

If optimizing fails, the message now completes with the error in its
status, as spi_async() can no longer return it. Undo the splits if one of
them fails, so that the driver doesn't get back a half split message.

Controllers with their own ->transfer() don't use the message pump and
still optimize in the caller.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 7b1d87af14d9 ("spi: add spi_optimize_message() APIs")
Fixes: fab53fea21a9 ("spi: move splitting transfers to spi_optimize_message()")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi.c | 67 ++++++++++++++++++++++++++++++++++-------------
 1 file changed, 49 insertions(+), 18 deletions(-)

diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
index 131359a4c3696..021d70cd6724b 100644
--- a/drivers/spi/spi.c
+++ b/drivers/spi/spi.c
@@ -1971,6 +1971,8 @@ static void spi_idle_runtime_pm(struct spi_controller *ctlr)
 	}
 }
 
+static int __spi_optimize_message(struct spi_message *msg);
+
 static int __spi_pump_transfer_message(struct spi_controller *ctlr,
 		struct spi_message *msg, bool was_busy)
 {
@@ -2009,6 +2011,18 @@ static int __spi_pump_transfer_message(struct spi_controller *ctlr,
 
 	trace_spi_message_start(msg);
 
+	/* spi_async() can't do this, as it may be called in atomic context */
+	if (!msg->optimized && !ctlr->defer_optimize_message) {
+		ret = __spi_optimize_message(msg);
+		if (ret) {
+			dev_err(&ctlr->dev, "failed to optimize message: %d\n",
+				ret);
+			msg->status = ret;
+			spi_finalize_current_message(ctlr);
+			return ret;
+		}
+	}
+
 	if (ctlr->prepare_message) {
 		ret = ctlr->prepare_message(ctlr, msg);
 		if (ret) {
@@ -2365,7 +2379,7 @@ static void __spi_unoptimize_message(struct spi_message *msg)
  * @msg: the message to unoptimize
  *
  * This function is used to unoptimize a message if and only if it was
- * optimized by the core (via spi_maybe_optimize_message()).
+ * optimized by the core (i.e. not via spi_optimize_message()).
  */
 static void spi_maybe_unoptimize_message(struct spi_message *msg)
 {
@@ -4740,31 +4754,28 @@ static int spi_split_transfers(struct spi_message *msg)
 }
 
 /*
- * __spi_optimize_message - shared implementation for spi_optimize_message()
- *                          and spi_maybe_optimize_message()
- * @spi: the device that will be used for the message
- * @msg: the message to optimize
+ * __spi_optimize_message - shared implementation for spi_optimize_message(),
+ *                          spi_maybe_optimize_message() and the message pump
+ * @msg: the message to optimize, already checked by __spi_validate()
  *
- * Peripheral drivers will call spi_optimize_message() and the spi core will
- * call spi_maybe_optimize_message() instead of calling this directly.
+ * Peripheral drivers will call spi_optimize_message() instead of calling this
+ * directly.
  *
  * It is not valid to call this on a message that has already been optimized.
  *
+ * Context: can sleep
  * Return: zero on success, else a negative error code
  */
-static int __spi_optimize_message(struct spi_device *spi,
-				  struct spi_message *msg)
+static int __spi_optimize_message(struct spi_message *msg)
 {
-	struct spi_controller *ctlr = spi->controller;
+	struct spi_controller *ctlr = msg->spi->controller;
 	int ret;
 
-	ret = __spi_validate(spi, msg);
-	if (ret)
-		return ret;
-
 	ret = spi_split_transfers(msg);
-	if (ret)
+	if (ret) {
+		spi_res_release(ctlr, msg);
 		return ret;
+	}
 
 	if (ctlr->optimize_message) {
 		ret = ctlr->optimize_message(msg);
@@ -4788,6 +4799,8 @@ static int __spi_optimize_message(struct spi_device *spi,
 static int spi_maybe_optimize_message(struct spi_device *spi,
 				      struct spi_message *msg)
 {
+	int ret;
+
 	if (spi->controller->defer_optimize_message) {
 		msg->spi = spi;
 		return 0;
@@ -4796,7 +4809,11 @@ static int spi_maybe_optimize_message(struct spi_device *spi,
 	if (msg->pre_optimized)
 		return 0;
 
-	return __spi_optimize_message(spi, msg);
+	ret = __spi_validate(spi, msg);
+	if (ret)
+		return ret;
+
+	return __spi_optimize_message(msg);
 }
 
 /**
@@ -4830,7 +4847,11 @@ int spi_optimize_message(struct spi_device *spi, struct spi_message *msg)
 	if (spi->controller->defer_optimize_message)
 		return 0;
 
-	ret = __spi_optimize_message(spi, msg);
+	ret = __spi_validate(spi, msg);
+	if (ret)
+		return ret;
+
+	ret = __spi_optimize_message(msg);
 	if (ret)
 		return ret;
 
@@ -4956,7 +4977,17 @@ int spi_async(struct spi_device *spi, struct spi_message *message)
 	int ret;
 	unsigned long flags;
 
-	ret = spi_maybe_optimize_message(spi, message);
+	/*
+	 * Optimizing a message can sleep, so leave it to the message pump.
+	 * Controllers without a queue have no pump.
+	 */
+	if (ctlr->queued && !ctlr->defer_optimize_message &&
+	    !message->pre_optimized) {
+		message->optimized = false;
+		ret = __spi_validate(spi, message);
+	} else {
+		ret = spi_maybe_optimize_message(spi, message);
+	}
 	if (ret)
 		return ret;
 
-- 
2.53.0

