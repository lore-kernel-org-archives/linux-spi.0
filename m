Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798838103;
	b=IhiTCXRNkcTWyrdo1SpHoQhG7JKXFhAF1FyPlU9FU43+8L232SD0NfkaFMDjJZvuMFJC
	 Y54Wk4o3UoqzveqsJ5LdCvudCrWHOJP3G0iO1ArWQ3Y0Z3qvrPzD4NdSpW3lS/E4flOuo
	 25MZIZ1fYi4lofzOTNOcs/qYDuyasutE+0nR/kyBfadsthE7663dTzqo8U2j1KxJAQZxF
	 R45wsg/U2Y99P53XaTEZk11jnPTrmDwEQ2wdUI0O+Iw84qQkwUdxQHl4/1zo8Yh+b0Xjp
	 gvaIWW8kXQccC+1w+1gzYpMVNwZH3eT0rHSmovQu7lHArEOUBe+gOzlVbQKVKNLAAeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798838103;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HAuvbAVOP4yawhEwDiwMrLL2w2hyH+St+MNer1/5K2k=;
	b=pIeyU+nzwEQrGo0pfp1x68mds5cJR3O2cTjMc1a/IiehnMmPQuWRFG9c90L6ebr4H1AX
	 5OvA7A8m6r7+gz1X4nYbhxjLinLQEYKkpEOFfgoxrmKCmpJbRVkld54ziyjy0fkdbkPB9
	 LRIxGKcjihnHaBhtzRdZnTdoVtOPymvys067a7Fxn9rgveccEIbnXX8NByaoa9w/WKwdA
	 BTc58EhGz4NYSNUTKJmUO8adoYF4G8MEVUaM5ZfUli5kX96KEMutXJL8T4KQ8bgzBPaV1
	 VLT4S7eNSsZPKED2hQHCWeWDdYb3Sh6Z+nVGFoRfWZsPywW1e3/xeHXASfzWfGF/aFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnXJWoj6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 663FF606A687;
	Fri,  1 Jan 2027 21:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnXJWoj6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0BB81F000D2;
	Fri,  1 Jan 2027 21:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798838102;
	bh=HAuvbAVOP4yawhEwDiwMrLL2w2hyH+St+MNer1/5K2k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gnXJWoj6MUQrw5+zsYcPnoQYvCwvwGUV1TCJleL8n/OfgqX8LBIAYTHdeSkIjGndw
	 bVfiLKN9u5rW0OJ8UfxiI3p0g9lVXR6MAwjFv6fPwSrZ4RPj+zmUAwgVUn8VX1EQKO
	 yyKQNjs/XSm5bCVEwKsKu3roRAn45MKaWlqijdme5uThNRRNefJ2c3lvxBgzD7uWdm
	 wrmra1n0ZhZR26+5b8rM0Bvrr6Rh5oLOrbWYAphvVTYXkTkEhB3HUnnLKQPodBmLDr
	 1lSlxvaSvYyBC0KlZtH9lyvL4aZ3qrexmcKyVFGbTOGawruCjmUcUsVgkppdbcO9RO
	 79cWWvzNtEwtA==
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
Subject: [PATCH 2/5] spi: spi-mem: Use the irq-safe u64_stats helpers for the statistics
Date: Fri,  1 Jan 2027 16:14:55 -0500
Message-ID: <20270101211458.666075-3-sashal@kernel.org>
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

spi_mem_add_op_stats() updates the per-CPU statistics of the controller
without disabling interrupts. If the controller also does regular
transfers, the driver of another device on it may call spi_async() from
hard interrupt context, which updates another counter that is guarded by
the same seqcount on a 32-bit kernel. lockdep reports an inconsistent
lock state for that, and a reader of the statistics can get a
half-updated counter.

Use u64_stats_update_begin_irqsave() and
u64_stats_update_end_irqrestore(), as the SPI core does. On a 64-bit
kernel they do not disable interrupts.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: e63aef9c9121 ("spi: spi-mem: add statistics support to ->exec_op() calls")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-mem.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
index ccee0982e62fb..17e427983d972 100644
--- a/drivers/spi/spi-mem.c
+++ b/drivers/spi/spi-mem.c
@@ -353,11 +353,12 @@ static void spi_mem_add_op_stats(struct spi_statistics __percpu *pcpu_stats,
 				 const struct spi_mem_op *op, int exec_op_ret)
 {
 	struct spi_statistics *stats;
+	unsigned long flags;
 	u64 len, l2len;
 
 	get_cpu();
 	stats = this_cpu_ptr(pcpu_stats);
-	u64_stats_update_begin(&stats->syncp);
+	flags = u64_stats_update_begin_irqsave(&stats->syncp);
 
 	/*
 	 * We do not have the concept of messages or transfers. Let's consider
@@ -388,7 +389,7 @@ static void spi_mem_add_op_stats(struct spi_statistics __percpu *pcpu_stats,
 	else if (exec_op_ret)
 		u64_stats_inc(&stats->errors);
 
-	u64_stats_update_end(&stats->syncp);
+	u64_stats_update_end_irqrestore(&stats->syncp, flags);
 	put_cpu();
 }
 
-- 
2.53.0

