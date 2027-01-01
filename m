Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798838101;
	b=H5Q8dB3ieLIGL4Lnf1JWHtq/LA6B0lZKaOfLqoe5plS5poEVelZ/BS4d+aGHaoaQjQGd
	 Kht7lY7JxfFaWiMCrfEIMu4qEfjF3x2VKREzBVGZuNFU97geHRfnCAHvGK5AW4T7v+hKN
	 9U/EypQho3LnZuqrdueP2EmRwcCs48F3sC9T1dICg9GOZvnymUZI9Wiff4GdhuN5LigfH
	 /+aJCpftznzyLtvPZDEyPBnt3XaV5aJ8A4fvP/D1DxyakPIfPkHpqvNRtTCjSkP/iZxZS
	 uIueJ0hjvj+fQwuaeEmkcL9d475u7QrYvL/7Ep+WsFSNObqXvdtqryXXGwug9TwvctQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798838101;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jOVlr4HGN6cF1hJ/hPReAwUIWziqN6WhhkLxvKz23+w=;
	b=1DuCg99gmsg7+WOyw8EsqEZvs0AvPjOpkKeHU7Zyo0c00fe3auelkosA+F9ZjsA4VoTm
	 aeKz1IHZB+l3p/h6CFkyVPTNerK27m4E2Vk0yzJvnTPc4Y+pKQ9dpnBgUD5DrkC1ZmLT6
	 lSCxqffZ3jd7oaQ2aaDAKZFoUw+RxrbwlFsheBUs57K9QA8PWZ9MYW0NtiFuAXB79bjBQ
	 LeJ9QcXqv9N1s5EK8QYJPEARnERqCXKsF2AOK9aEsVGgwCdDPFXUIUrMMfi+nVmP3K1Ga
	 QggDjjiYTBQHjdEVubejWqY4vL8idcjvTphu7Y+6r0wm+nGWQGgN1dlsBaxHKMXjGfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvESww5z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D674F606A31F;
	Fri,  1 Jan 2027 21:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvESww5z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7115F1F000D1;
	Fri,  1 Jan 2027 21:15:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798838101;
	bh=jOVlr4HGN6cF1hJ/hPReAwUIWziqN6WhhkLxvKz23+w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jvESww5zd8+760obbra9XhOQeZUfV1QA9t2xBGT09yKgEDWyM1mcgmzpuJNb0tPoO
	 w/4+NebSvV2+XelOdo7QGf9UBRSH/hhWuLhWLbpA3molJWk8U1vH93bPZMbnWm3VBF
	 yjoBVEG4dxkzNL5YfX8Z5v+dqCUmQ0IKqMsQ3K8A18038iBSgRt/rbNCemWfNrqQDA
	 UQtcLCVV7L1wdNeLzZnzD/zOvxXyX5DwHNWtW+9OQGnSFV3mI5YTIO9mjWwq1iFH8b
	 7aOrZRb9OMVPHlnaug0BjtVwVt3oUh/86DRcuYIuE7zrnTlLbenrQb14tSm4xb0dbN
	 XwCLPfIdLwPzQ==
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
Subject: [PATCH 1/5] spi: Use the irq-safe u64_stats helpers for the statistics
Date: Fri,  1 Jan 2027 16:14:54 -0500
Message-ID: <20270101211458.666075-2-sashal@kernel.org>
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

The statistics of the SPI core are per-CPU u64_stats counters. On a
32-bit kernel they are guarded by a seqcount, and the writers don't
disable interrupts. Drivers like at86rf230 and mrf24j40 call spi_async()
from their hard interrupt handler, and it counts the call in the same
statistics. That update can nest in one that runs in task context on the
same CPU. Booting a 32-bit ARM kernel with PROVE_LOCKING and mrf24j40 on
spi-gpio in QEMU gives

  WARNING: inconsistent lock state
  inconsistent {HARDIRQ-ON-W} -> {IN-HARDIRQ-W} usage.
  swapper/0/0 [HC1[1]:SC0[0]:HE0:SE1] takes:
  (&__s->seq#2){?.+.}-{0:0}, at: __spi_async+0x34/0x158
  {HARDIRQ-ON-W} state was registered at:
    u64_stats_update_begin
    __spi_sync
    spi_sync
    regmap_spi_write
    [...]
    mrf24j40_probe
  Call trace:
    u64_stats_update_begin
    __spi_async
    spi_async
    mrf24j40_isr

The nested update makes the sequence count even while the interrupted
one is half done, so a reader of the statistics in sysfs can get a
half-updated counter. In a VM, with a test module as the controller and
transfers of 1 GiB, "bytes" was sometimes 2^32 too low.

Use u64_stats_update_begin_irqsave() and
u64_stats_update_end_irqrestore(), as u64_stats_sync.h asks for if a
writer can run in interrupt context. On a 64-bit kernel they do not
disable interrupts, so nothing changes there.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 6598b91b5ac3 ("spi: spi.c: Convert statistics to per-cpu u64_stats_t")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi.c       |  5 +++--
 include/linux/spi/spi.h | 10 ++++++----
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
index 198cd81715239..131359a4c3696 100644
--- a/drivers/spi/spi.c
+++ b/drivers/spi/spi.c
@@ -496,13 +496,14 @@ static void spi_statistics_add_transfer_stats(struct spi_statistics __percpu *pc
 {
 	int l2len = min(fls(xfer->len), SPI_STATISTICS_HISTO_SIZE) - 1;
 	struct spi_statistics *stats;
+	unsigned long flags;
 
 	if (l2len < 0)
 		l2len = 0;
 
 	get_cpu();
 	stats = this_cpu_ptr(pcpu_stats);
-	u64_stats_update_begin(&stats->syncp);
+	flags = u64_stats_update_begin_irqsave(&stats->syncp);
 
 	u64_stats_inc(&stats->transfers);
 	u64_stats_inc(&stats->transfer_bytes_histo[l2len]);
@@ -513,7 +514,7 @@ static void spi_statistics_add_transfer_stats(struct spi_statistics __percpu *pc
 	if (spi_valid_rxbuf(msg, xfer))
 		u64_stats_add(&stats->bytes_rx, xfer->len);
 
-	u64_stats_update_end(&stats->syncp);
+	u64_stats_update_end_irqrestore(&stats->syncp, flags);
 	put_cpu();
 }
 
diff --git a/include/linux/spi/spi.h b/include/linux/spi/spi.h
index f62b21af5d752..97aa990bad917 100644
--- a/include/linux/spi/spi.h
+++ b/include/linux/spi/spi.h
@@ -97,22 +97,24 @@ struct spi_statistics {
 #define SPI_STATISTICS_ADD_TO_FIELD(pcpu_stats, field, count)		\
 	do {								\
 		struct spi_statistics *__lstats;			\
+		unsigned long __lflags;					\
 		get_cpu();						\
 		__lstats = this_cpu_ptr(pcpu_stats);			\
-		u64_stats_update_begin(&__lstats->syncp);		\
+		__lflags = u64_stats_update_begin_irqsave(&__lstats->syncp); \
 		u64_stats_add(&__lstats->field, count);			\
-		u64_stats_update_end(&__lstats->syncp);			\
+		u64_stats_update_end_irqrestore(&__lstats->syncp, __lflags); \
 		put_cpu();						\
 	} while (0)
 
 #define SPI_STATISTICS_INCREMENT_FIELD(pcpu_stats, field)		\
 	do {								\
 		struct spi_statistics *__lstats;			\
+		unsigned long __lflags;					\
 		get_cpu();						\
 		__lstats = this_cpu_ptr(pcpu_stats);			\
-		u64_stats_update_begin(&__lstats->syncp);		\
+		__lflags = u64_stats_update_begin_irqsave(&__lstats->syncp); \
 		u64_stats_inc(&__lstats->field);			\
-		u64_stats_update_end(&__lstats->syncp);			\
+		u64_stats_update_end_irqrestore(&__lstats->syncp, __lflags); \
 		put_cpu();						\
 	} while (0)
 
-- 
2.53.0

