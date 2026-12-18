Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587646;
	b=PC4NVwAjjsCI/6U6LAFbyga2htN3vPNoxwL5O3QEr0Oh69AlNIbfZIrgJ2aGGZkeN6YC
	 vIyhIhCd6XnQ/AXNWEV+ra4zR+wOaLbBoe9qFzfC/QFr1B03sA3dZjBRsi+53Vmk+NT5o
	 9aWbnQzgC19oj4mdfzMD8MKy0esH0iUlYMWBbr4DTTz/z0o75w0pU4yxWdoutH4+Ihl6h
	 f9HsYby23JJ7D/MpvpelP8tQRHnrc5Emjv2fsfPtp1NAXYR+ichGZ0AhCr5rMzB7+QF5I
	 QYHq05Oe9poR8PyhRyvFRiXWrsYgppvAM7sj5jBbzP6wjuai/BGfcMIRK79CNNoDEGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o+wsWJ1ZYsAxWyRPMgITJj8p6t5qeCDVMO1IgTsongc=;
	b=h97oX2AbidrlqNL/5iai2de3ZIHwuxcZ526sUy1OdF+QazfgU96JaNUYnBuMZuUtOKGm
	 XYqk1Vg8guzddj4AlIlQy7LJK0o2UqTWH4EdlEae5J5GwHyYjgzfC2Oqri6hH44BSWO9u
	 zijnLTGv8VlUz+XVAlkfszKOJ7LpVWV3Hh5+FDniaI+jBOGGMHXs3i4WDiJHcqa9Aj3ag
	 UUZJ9/iaeCzWW+1poIjR0OrjqBqRfGGe0EzaVyKgmLmOzVFlZjxA/biPzuATqYS3TMoq1
	 bPlWnRy8B2yqwUudxz5egJxZAWWseNCQjLh+7qr034Ieppo8AvKgFS1MYxnB8C+4bbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Mzx2iUQd;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0BA606A690
	for <linux-spi@vger.kernel.org>; Fri, 18 Dec 2026 09:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A0BA606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Mzx2iUQd
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04bea9a93so14080775ad.3
        for <linux-spi@vger.kernel.org>; Fri, 18 Dec 2026 01:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797587645; x=1798192445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o+wsWJ1ZYsAxWyRPMgITJj8p6t5qeCDVMO1IgTsongc=;
        b=Mzx2iUQdc+UkrvF6tusCvwJHE+hN2hBjFrCKe13Kc7uIBoRrIiXIo3Gdofa3NY6MWI
         ckzL9BzwbWTlA7XkKKHpztzZ3skcyii3E0YlckPlZ0WSBnXzKsqUsVS9u/9vm/hr1col
         8DOUCfu2jg9DDVe2YBzL2Mlfga9vYJGfz67LSBkyhvTWJh8/cwqx88UEU8bsbHkRSjii
         cBN0/kNWs3yL/N/QpJngfAVxyCAnwuFoabWUKuO6VBrgE5BAN6LFukB74deD+8kmCW5I
         0ZowQvInNG3wAgkW2HLk0JG4RD+M+QlDxbqnW5RJCJpKkaEnRQE8lha00l5RpIwimPTf
         d56g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587645; x=1798192445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o+wsWJ1ZYsAxWyRPMgITJj8p6t5qeCDVMO1IgTsongc=;
        b=pi4VrqIRk7Usi/wVNc8tnjU7jqhFya+hQfSEa/g3hjqfgMGWUfMeFiPt9yawIzmS9h
         Rc830UK9IfxDGtxX2IdIqa7nENQHP5b2RYiVhxrYXZESUc1GZ0LlTeJjesjKFP3gO2md
         62YPnAl0a6rZBm764uXi3jB7c6qu5Vd+ofXvNCSSPyI7/0tncumTecRsKvjlxRNn7doN
         BDLaW5r1YV8rGqlfDi5czaNyswExJBUcostSapVzBUQhQJZudCljs6e7zZM1LYrRnJAj
         fvDBt4Ma71rOQajFhXOpmcK27gPdnxv3M9O7zm0yOkE6IoX/rp7ky+dII3utoWpopo/A
         pU2g==
X-Forwarded-Encrypted: i=1; AL+hErE7+Lz43iM9CBs7ioBXasvhb4FiWY4e7YgFRKS4ERWRZHQbQwvEbtPEZaAyfa7HQvHyXZgMYU5Lyho=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZH3MTOQC0RHkvc8m/ZdsBGpKbGGPI9Kr6SHPwgLq059OLGYgZ
	AE+W/pXvD9v/JWUfareZfbiUOT9HR14X05YFuqm0l7HVrlr2ZzBeEljzSCEp2CTlpJ0=
X-Gm-Gg: AZFdTZc4oytgl88tZPjScgNSt3ysPx+3ADX9Tg7RivIZcuf1wDTAA8oK8HTYEP0KHku
	cIUyFmyreTpQpwdxX8ohCNif0V67xRzXZP2qiY9lCf+13KUwv/lDKsPk8nyl878nDMs7d0WUeib
	HTxE0XgLIInNNVJca97142Ll21Vc59De/LU900aTRAT+N8AjicdtZ3umP4bc7PRSPAvmfuWsgQy
	G1HH6m3p6TWHvTbJWzmMdcHcJDMpVA2mseonYmfTFTQ0sv202uiMl9saSW8uZcqBZeoSomBcblc
	GoEAzCslUopg/jKCuevZ6Tzr/ULG1NpwFoPUDC8tsPTd41yKoyfi+Bo0Iw6JKJiJhvQbqjgCkQO
	jf73wYvFjnvsMYjgXw22gpvVJEaH7Y5bi0/Qb20mmRxtdRRkZkPEERhxoyFEhxHA6R/s3m018nV
	XjhdXFEJu8uxQtv9Z0MNyRtNMHtBTUfRb++InHMEcMH1GlYy3n7HV9n6oFNIwkxz3IJPQiYKypk
	8jK68W6TrS1ViLSZ5/CWwcd33I6YkAQtx65q7pjfVin8GaUxJqPcLPTmqLwYHwRokHp5uGdSqfu
	DTJDDjK551pEWjVvTDhNohdnX5UJhdY5FBKmwyut+G9y0tdruq1fGtLkeDCoQXnyYDhIPrVXNAS
	VFsksBBNX+3jZbfthy+3o+fPuXLLqy8QnrVg=
X-Received: by 2002:a17:902:ec8b:b0:2ef:dd60:39c2 with SMTP id d9443c01a7336-2f548c78b3dmr47457585ad.29.1797587645372;
        Fri, 18 Dec 2026 01:54:05 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm92605955ad.49.2026.12.18.01.54.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:54:05 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Mark Brown <broonie@kernel.org>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>
Cc: Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openbmc@lists.ozlabs.org,
	linux-spi@vger.kernel.org
Subject: [RFC PATCH 1/2] spi: npcm-fiu: hoist UMA read setup and poll MMIO directly
Date: Fri, 18 Dec 2026 09:54:02 +0000
Message-ID: <20261218095403.4156599-2-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218095403.4156599-1-william@wkennington.com>
References: <20261218095403.4156599-1-william@wkennington.com>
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

npcm_fiu_read() performs addressed UMA reads in 16-byte chunks by calling
npcm_fiu_uma_read() on every iteration. Each chunk goes through regmap for
UMA_CTS, UMA_CMD, UMA_ADDR, UMA_CFG, the EXEC_DONE write,
regmap_read_poll_timeout() (reading ktime_get() on every poll), and the
four data registers, even though chip select, opcode, bus widths, dummy
count, and chunk length (for every full 16-byte chunk) stay constant.

Store regbase in struct npcm_fiu_spi during npcm_fiu_probe() and issue
direct MMIO accesses inside npcm_fiu_read(), leaving pure UMA mode and
existing SW_CS handling unchanged. npcm_mtd_regmap_config is uncached and
npcm_fiu_exec_op() runs under spi_mem_access_start() (holding
ctlr->bus_lock_mutex and ctlr->io_mutex), so direct MMIO stays serialized
and cannot leave cached regmap state stale.

Prepare UMA_CTS (preserving all bits except DEV_NUM and setting
EXEC_DONE), write UMA_CMD, and build the invariant UMA_CFG bits once
before the loop. Write UMA_CFG only when readlen changes (including the
first chunk, since NPCM_FIU_UMA_CFG_CMDSIZ keeps cfg non-zero). Start each
chunk with writel() to order prior writel_relaxed() writes, poll EXEC_DONE
with readl_relaxed() and check ktime_get() every 64 spins (starting the
UMA_MICRO_SEC_TIMEOUT deadline at spin 64 so healthy transfers skip clock
reads, with a final readl() check before returning -ETIMEDOUT), and keep
do { ... } while (currlen > 0) with an else if (readlen) guard so
zero-length addressed reads behave as before without calling memcpy().

On a downstream Linux 5.15 NPCM7xx system reading SPI-NOR in single-wire
UMA mode (combined with the next patch, a companion spi_nor_read() yield
patch, commit ca6263a0c950 ("mtd_blkdevs: avoid soft lockups with some
mtd/spi devices"), and removal of a downstream per-16-byte cond_resched()
in npcm_fiu_read()), a 1 MiB raw mtd read at nice -15 dropped from 2.06 s
to 0.64 s at bs=4096 and from 1.87 s to 0.65 s at bs=65536; full-boot
read_ticks fell from 103,410 ms (80,568 sectors) to 35,182 ms (79,474
sectors, with squashfs_readahead() EOF clamping also applied).

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Notes:
- Target tree: broonie/spi.git for-next (drivers/spi/spi-npcm-fiu.c is
  identical between v7.4-rc7 and spi/for-next). See cover letter for
  series summary, build details, and tool-assisted disclosure.
- Runtime testing: tested this exact helper-split revision together with
  patch 2/2 (and without any extra spi_nor_read() yield patch) on an
  ARMv7 NPCM7xx board running v7.4-rc7 (CONFIG_PREEMPT_VOLUNTARY=y, SMP)
  in single-wire addressed UMA mode (direct read disabled). Passed 5/5
  SHA-256 slice checks against the raw image: 64 KiB at 0, 17 bytes at
  65539, 65537 bytes at 65539, 131073 bytes at 7012359, and the full
  44,630,016-byte rootfs at 5963776, with no ETIMEDOUT or kernel
  warnings. An earlier pre-split revision of this patch (with the
  identical patch 2/2 diff) additionally passed 256 KiB at 5963776 and
  direct 17-byte reads with bs=1 and bs=17 (8/8 SHA-256 total). Not
  exercised: zero-length addressed reads, -ETIMEDOUT timeout path, SPIX
  mode, direct-mapped reads, SW_CS, and multi-wire UMA reads.

 drivers/spi/spi-npcm-fiu.c | 149 ++++++++++++++++++++++++++++---------
 1 file changed, 115 insertions(+), 34 deletions(-)

diff --git a/drivers/spi/spi-npcm-fiu.c b/drivers/spi/spi-npcm-fiu.c
index 9c0a655a54b3..7ac4cb773299 100644
--- a/drivers/spi/spi-npcm-fiu.c
+++ b/drivers/spi/spi-npcm-fiu.c
@@ -9,6 +9,8 @@
 #include <linux/ioport.h>
 #include <linux/clk.h>
 #include <linux/platform_device.h>
+#include <linux/ktime.h>
+#include <linux/processor.h>
 #include <linux/io.h>
 #include <linux/vmalloc.h>
 #include <linux/regmap.h>
@@ -250,6 +252,7 @@ struct npcm_fiu_spi {
 	struct spi_mem_op drd_op;
 	struct resource *res_mem;
 	struct regmap *regmap;
+	void __iomem *regbase;
 	unsigned long clkrate;
 	struct device *dev;
 	struct clk *clk;
@@ -332,8 +335,8 @@ static ssize_t npcm_fiu_direct_write(struct spi_mem_dirmap_desc *desc,
 }
 
 static int npcm_fiu_uma_read(struct spi_mem *mem,
-			     const struct spi_mem_op *op, u32 addr,
-			      bool is_address_size, u8 *data, u32 data_size)
+			     const struct spi_mem_op *op, u8 *data,
+			     u32 data_size)
 {
 	struct npcm_fiu_spi *fiu =
 		spi_controller_get_devdata(mem->spi->controller);
@@ -353,22 +356,7 @@ static int npcm_fiu_uma_read(struct spi_mem *mem,
 			    NPCM_FIU_UMA_CTS_DEV_NUM_SHIFT));
 	regmap_update_bits(fiu->regmap, NPCM_FIU_UMA_CMD,
 			   NPCM_FIU_UMA_CMD_CMD, op->cmd.opcode);
-
-	if (is_address_size) {
-		uma_cfg |= ilog2(op->cmd.buswidth);
-		uma_cfg |= ilog2(op->addr.buswidth)
-			<< NPCM_FIU_UMA_CFG_ADBPCK_SHIFT;
-		if (op->dummy.nbytes)
-			uma_cfg |= ilog2(op->dummy.buswidth)
-				<< NPCM_FIU_UMA_CFG_DBPCK_SHIFT;
-		uma_cfg |= ilog2(op->data.buswidth)
-			<< NPCM_FIU_UMA_CFG_RDBPCK_SHIFT;
-		uma_cfg |= op->dummy.nbytes << NPCM_FIU_UMA_CFG_DBSIZ_SHIFT;
-		uma_cfg |= op->addr.nbytes << NPCM_FIU_UMA_CFG_ADDSIZ_SHIFT;
-		regmap_write(fiu->regmap, NPCM_FIU_UMA_ADDR, addr);
-	} else {
-		regmap_write(fiu->regmap, NPCM_FIU_UMA_ADDR, 0x0);
-	}
+	regmap_write(fiu->regmap, NPCM_FIU_UMA_ADDR, 0x0);
 
 	uma_cfg |= data_size << NPCM_FIU_UMA_CFG_RDATSIZ_SHIFT;
 	regmap_write(fiu->regmap, NPCM_FIU_UMA_CFG, uma_cfg);
@@ -495,29 +483,122 @@ static int npcm_fiu_manualwrite(struct spi_mem *mem,
 	return 0;
 }
 
-static int npcm_fiu_read(struct spi_mem *mem, const struct spi_mem_op *op)
+static int npcm_fiu_uma_wait_done(void __iomem *regbase)
+{
+	bool has_deadline = false;
+	ktime_t deadline = 0;
+	u32 spins = 0;
+
+	while (readl_relaxed(regbase + NPCM_FIU_UMA_CTS) &
+	       NPCM_FIU_UMA_CTS_EXEC_DONE) {
+		if (unlikely((++spins & 0x3f) == 0)) {
+			ktime_t now = ktime_get();
+
+			if (!has_deadline) {
+				deadline = ktime_add_us(now,
+							UMA_MICRO_SEC_TIMEOUT);
+				has_deadline = true;
+			} else if (ktime_after(now, deadline)) {
+				if (readl(regbase + NPCM_FIU_UMA_CTS) &
+				    NPCM_FIU_UMA_CTS_EXEC_DONE)
+					return -ETIMEDOUT;
+				break;
+			}
+		}
+		cpu_relax();
+	}
+	/* Order UMA_DR0..DR3 reads after observing EXEC_DONE clear. */
+	rmb();
+
+	return 0;
+}
+
+static void npcm_fiu_read_uma_data(void __iomem *regbase, u8 *buf, u32 readlen)
+{
+	u32 data_reg[4];
+
+	if (likely(readlen == CHUNK_SIZE)) {
+		data_reg[0] = readl_relaxed(regbase + NPCM_FIU_UMA_DR0);
+		data_reg[1] = readl_relaxed(regbase + NPCM_FIU_UMA_DR1);
+		data_reg[2] = readl_relaxed(regbase + NPCM_FIU_UMA_DR2);
+		data_reg[3] = readl_relaxed(regbase + NPCM_FIU_UMA_DR3);
+		memcpy(buf, data_reg, CHUNK_SIZE);
+	} else if (readlen) {
+		u32 j;
+
+		for (j = 0; j < DIV_ROUND_UP(readlen, 4); j++)
+			data_reg[j] = readl_relaxed(regbase +
+						    NPCM_FIU_UMA_DR0 + j * 4);
+		memcpy(buf, data_reg, readlen);
+	}
+}
+
+static int npcm_fiu_read_chunk(void __iomem *regbase, u32 cts, u32 cfg,
+			       u32 *cur_cfg, u32 addr, u8 *buf, u32 readlen)
 {
-	u8 *data = op->data.buf.in;
-	int i, readlen, currlen;
-	u8 *buf_ptr;
-	u32 addr;
 	int ret;
 
-	i = 0;
-	currlen = op->data.nbytes;
+	if (unlikely(cfg != *cur_cfg)) {
+		writel_relaxed(cfg, regbase + NPCM_FIU_UMA_CFG);
+		*cur_cfg = cfg;
+	}
+	writel_relaxed(addr, regbase + NPCM_FIU_UMA_ADDR);
+	writel(cts, regbase + NPCM_FIU_UMA_CTS);
 
-	do {
-		addr = ((u32)op->addr.val + i);
-		readlen = min_t(int, currlen, 16);
+	ret = npcm_fiu_uma_wait_done(regbase);
+	if (ret)
+		return ret;
 
-		buf_ptr = data + i;
-		ret = npcm_fiu_uma_read(mem, op, addr, true, buf_ptr,
-					readlen);
+	npcm_fiu_read_uma_data(regbase, buf, readlen);
+	return 0;
+}
+
+static int npcm_fiu_read(struct spi_mem *mem, const struct spi_mem_op *op)
+{
+	struct npcm_fiu_spi *fiu =
+		spi_controller_get_devdata(mem->spi->controller);
+	void __iomem *regbase = fiu->regbase;
+	u8 *data = op->data.buf.in;
+	u32 i = 0, currlen = op->data.nbytes;
+	u32 cts, cmd, uma_cfg_base;
+	u32 cur_cfg = 0; /* CMDSIZ keeps every valid cfg non-zero */
+
+	cts = readl(regbase + NPCM_FIU_UMA_CTS);
+	cts &= ~NPCM_FIU_UMA_CTS_DEV_NUM;
+	cts |= (spi_get_chipselect(mem->spi, 0) <<
+		NPCM_FIU_UMA_CTS_DEV_NUM_SHIFT) |
+	       NPCM_FIU_UMA_CTS_EXEC_DONE;
+
+	cmd = readl(regbase + NPCM_FIU_UMA_CMD);
+	cmd = (cmd & ~NPCM_FIU_UMA_CMD_CMD) | op->cmd.opcode;
+	writel_relaxed(cmd, regbase + NPCM_FIU_UMA_CMD);
+
+	uma_cfg_base = NPCM_FIU_UMA_CFG_CMDSIZ;
+	uma_cfg_base |= ilog2(op->cmd.buswidth);
+	uma_cfg_base |= ilog2(op->addr.buswidth) <<
+		NPCM_FIU_UMA_CFG_ADBPCK_SHIFT;
+	if (op->dummy.nbytes)
+		uma_cfg_base |= ilog2(op->dummy.buswidth) <<
+			NPCM_FIU_UMA_CFG_DBPCK_SHIFT;
+	uma_cfg_base |= ilog2(op->data.buswidth) <<
+		NPCM_FIU_UMA_CFG_RDBPCK_SHIFT;
+	uma_cfg_base |= op->dummy.nbytes << NPCM_FIU_UMA_CFG_DBSIZ_SHIFT;
+	uma_cfg_base |= op->addr.nbytes << NPCM_FIU_UMA_CFG_ADDSIZ_SHIFT;
+
+	do {
+		u32 readlen = min(currlen, CHUNK_SIZE);
+		u32 cfg = uma_cfg_base |
+			  (readlen << NPCM_FIU_UMA_CFG_RDATSIZ_SHIFT);
+		int ret;
+
+		ret = npcm_fiu_read_chunk(regbase, cts, cfg, &cur_cfg,
+					  (u32)op->addr.val + i,
+					  data + i, readlen);
 		if (ret)
 			return ret;
 
 		i += readlen;
-		currlen -= 16;
+		currlen -= readlen;
 	} while (currlen > 0);
 
 	return 0;
@@ -572,8 +653,7 @@ static int npcm_fiu_exec_op(struct spi_mem *mem, const struct spi_mem_op *op)
 	if (op->data.dir == SPI_MEM_DATA_IN) {
 		if (!op->addr.nbytes) {
 			buf = op->data.buf.in;
-			ret = npcm_fiu_uma_read(mem, op, op->addr.val, false,
-						buf, op->data.nbytes);
+			ret = npcm_fiu_uma_read(mem, op, buf, op->data.nbytes);
 		} else {
 			ret = npcm_fiu_read(mem, op);
 		}
@@ -729,6 +809,7 @@ static int npcm_fiu_probe(struct platform_device *pdev)
 	regbase = devm_platform_ioremap_resource_byname(pdev, "control");
 	if (IS_ERR(regbase))
 		return PTR_ERR(regbase);
+	fiu->regbase = regbase;
 
 	fiu->regmap = devm_regmap_init_mmio(dev, regbase,
 					    &npcm_mtd_regmap_config);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

