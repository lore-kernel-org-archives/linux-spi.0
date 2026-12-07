Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608075;
	b=WtGZtpsFr7fG+W/FYzcNv6ETwXlJXPi7EfSXMTaR4O9q+2IBhrL2LHZQimD5LLnCqHOH
	 +zdAPuKp2WcNJCshFs1FUYk228H+FOVTA96HLPBsAPxlAGZU1WxRzlPNOGnH0EZq+COTX
	 yxKGNt5+ZtnVUZF/B2v9ehTKVuOLlhVeboItdAqqBzYZepb3tkv8qDpaiR9IeUxOTISW/
	 JAgT/gBNmGm0Nwg0bG98l7xDHUtJENcEgF238uCZEbJHt8uL0lBvO3XK3F8nfLvttLA5H
	 uI/e0d4ovFQPPfNJz1QzFF762pbdbO2kwMarArAlSZmbRcygv0IQuyKIkPI36/hPIDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608075;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=uvc73h74so5UNRGvaA5O8k7aG4JH899n/jLXcCRM0ZU=;
	b=wiK2nJms+tLdan04KFKpVaj05IaNykNUXc91bua63z43Dbk1xuRA4WsYBE8U9vrVaDQk
	 qY01nPA2T8dsttgtfkEcyCFyLXxnJSawcp94MhFcaiUGvM0TRGGdowa1Ke6xV/mXnHRwH
	 IazKA6eJXXEP0vGolKmc46SrD2c0FNmx3ZaSCSgKZCHGt58AGglHsonB2dQOZB3dWoh3a
	 7U65eW6Y/qDKKypI4XlDJs0LmUTRIkaLHO+kiTAs5c70P2UextosPtgHQTOl9H5775Heg
	 LidK7k62D6XniYRB6OWlhE+AGEfe6nNK1/+AvL4LLuXDWa3I6sNcrlkby+5ZqtG3eWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41996606A322;
	Mon,  7 Dec 2026 01:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41996606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [223.64.69.66])
	by gateway (Coremail) with SMTP id _____8Cxf9NIEBZr5UQmAA--.41231S3;
	Mon, 07 Dec 2026 09:47:52 +0800 (CST)
Received: from kernelserver (unknown [223.64.69.66])
	by front1 (Coremail) with SMTP id qMiowJDxxMxHEBZrvRU6AA--.21589S2;
	Mon, 07 Dec 2026 09:47:52 +0800 (CST)
From: Binbin Zhou <zhoubinbin@loongson.cn>
To: Binbin Zhou <zhoubb.aaron@gmail.com>,
	Huacai Chen <chenhuacai@loongson.cn>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yinbo Zhu <zhuyinbo@loongson.cn>,
	Mark Brown <broonie@kernel.org>
Cc: Huacai Chen <chenhuacai@kernel.org>,
	Xuerui Wang <kernel@xen0n.name>,
	loongarch@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-spi@vger.kernel.org,
	Bingxiong Li <libingxiong@loongson.cn>,
	Binbin Zhou <zhoubinbin@loongson.cn>
Subject: [PATCH v3 4/5] spi: loongson: Add DMA support to SPI-IO driver
Date: Mon,  7 Dec 2026 09:47:43 +0800
Message-ID: <9b20f6a96679e125e42641bdf09ea5c101810767.1796607746.git.zhoubinbin@loongson.cn>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <cover.1796607746.git.zhoubinbin@loongson.cn>
References: <cover.1796607746.git.zhoubinbin@loongson.cn>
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
X-CM-TRANSID:qMiowJDxxMxHEBZrvRU6AA--.21589S2
X-CM-SenderInfo: p2kr3uplqex0o6or00hjvr0hdfq/1tbiAgEOCGsU0oEIQAAAsh
X-Coremail-Antispam: 1Uk129KBj9fXoWftw47CFyfWFyUurW7uF47WrX_yoW5Jw4kAo
	WxWr9Yqw40gw10ga4jqr4rKrW7XF1rur4DArs3Gw1ktayqya4UJryagw47uw1fXF1ayFW3
	Za4fKFWxGF4IqFn5l-sFpf9Il3svdjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8wcxFpf
	9Il3svdxBIdaVrn0xqx4xG64xvF2IEw4CE5I8CrVC2j2Jv73VFW2AGmfu7bjvjm3AaLaJ3
	UjIYCTnIWjp_UUUY17kC6x804xWl14x267AKxVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI
	8IcIk0rVWrJVCq3wAFIxvE14AKwVWUGVWUXwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xG
	Y2AK021l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14
	v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q6rW5McIj6I8E87Iv
	67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
	Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Xr0_Ar1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUcHUqUUUUU

Request the "tx" and "rx" DMA channels from the DMA engine. If neither
channel is provided (e.g. when DMA providers are not yet available),
gracefully fall back to interrupt-only mode instead of failing probe;
if only one channel is specified, fail with -EINVAL.

DMA is enabled for transfers that meet all of: four-byte alignment,
length at or above the runtime-tunable dma_threshold, and both TX
and RX buffers present. If DMA setup fails before the bus starts,
delegate fallback to the SPI core via SPI_TRANS_FAIL_NO_START.

Signed-off-by: Binbin Zhou <zhoubinbin@loongson.cn>
---
 drivers/spi/spi-loongson-io.c | 476 ++++++++++++++++++++++++++++++++--
 1 file changed, 457 insertions(+), 19 deletions(-)

diff --git a/drivers/spi/spi-loongson-io.c b/drivers/spi/spi-loongson-io.c
index fc4c624279a7..b971095bfa7f 100644
--- a/drivers/spi/spi-loongson-io.c
+++ b/drivers/spi/spi-loongson-io.c
@@ -7,6 +7,8 @@
 #include <linux/bitfield.h>
 #include <linux/clk.h>
 #include <linux/completion.h>
+#include <linux/dmaengine.h>
+#include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
@@ -42,11 +44,20 @@
 
 /* Bitfields of LOONGSON_SPI_IO_CR2_REG */
 #define LOONGSON_SPI_IO_CR2_RXFTHLV		GENMASK(1, 0)
+#define LOONGSON_SPI_IO_CR2_RXDMAEN		BIT(7)
 #define LOONGSON_SPI_IO_CR2_TXFTHLV		GENMASK(9, 8)
+#define LOONGSON_SPI_IO_CR2_TXDMAEN		BIT(15)
+
+#define LOONGSON_SPI_IO_CR2_DMAEN_MASK		(LOONGSON_SPI_IO_CR2_RXDMAEN | \
+						 LOONGSON_SPI_IO_CR2_TXDMAEN)
+
+#define LOONGSON_SPI_IO_CR2_MAX_FTHLV		FIELD_MAX(LOONGSON_SPI_IO_CR2_RXFTHLV)
 
 /* Bitfields of LOONGSON_SPI_IO_CR3_REG */
 #define LOONGSON_SPI_IO_CR3_TSIZE		GENMASK(15, 0)
 
+#define LOONGSON_SPI_IO_MAX_FRAMES		(FIELD_MAX(LOONGSON_SPI_IO_CR3_TSIZE) + 1)
+
 /* Bitfields of LOONGSON_SPI_IO_CR4_REG */
 #define LOONGSON_SPI_IO_CR4_CTSIZE		GENMASK(15, 0)
 
@@ -126,6 +137,8 @@
  * Driver-side software chunk size, not a hardware limit: the FIFO is serviced
  * four bytes at a time and each transfer's timeout has a one second floor, so
  * split oversized messages into pieces that comfortably fit.
+ * DMA-capable messages are split at the 16-bit TSIZE limit instead and are divided
+ * into hardware chunks inside loongson_spi_dma_transfer().
  */
 #define LOONGSON_SPI_IO_XFER_CHUNK_SIZE		SZ_64K
 
@@ -133,10 +146,12 @@
  * enum xfer_mode - Loongson SPI transfer mode
  * @XFER_IDLE: no transfer is in progress
  * @XFER_INTERRUPT: interrupt-driven batch transfer
+ * @XFER_DMA: DMA-driven transfer
  */
 enum xfer_mode {
 	XFER_IDLE,
 	XFER_INTERRUPT,
+	XFER_DMA,
 };
 
 /**
@@ -156,6 +171,8 @@ enum xfer_mode {
  * @xfer_ret: result of the current transfer
  * @batch_size: number of bytes in the current interrupt batch
  * @xfer_completion: completion signaled when the current transfer finishes
+ * @dma_rx_completion: completion signaled when the RX DMA descriptor retires
+ * @phys_base: physical base address used for DMA slave configuration
  * @xfer_mode: current transfer mode
  */
 struct loongson_spi_priv {
@@ -175,9 +192,17 @@ struct loongson_spi_priv {
 	int			xfer_ret;
 	u32			batch_size;
 	struct completion	xfer_completion;
+	struct completion	dma_rx_completion;
+
+	phys_addr_t		phys_base;
 	enum xfer_mode		xfer_mode;
 };
 
+/* Module parameter: DMA threshold (bytes), adjustable at runtime */
+static unsigned int dma_threshold = 1024;
+module_param(dma_threshold, uint, 0644);
+MODULE_PARM_DESC(dma_threshold, "Minimum 4-byte aligned transfer length in bytes to use DMA (default 1024)");
+
 static void loongson_spi_writel(struct loongson_spi_priv *priv, u32 reg, u32 data)
 {
 	writel(data, priv->base + reg);
@@ -295,12 +320,21 @@ static unsigned long loongson_spi_io_timeout(struct loongson_spi_priv *priv,
 /**
  * loongson_spi_io_set_thresh() - Program the FIFO thresholds
  * @priv: controller private data
+ * @is_dma: true selects the maximum threshold (4 bytes) for DMA; false selects
+ *          the minimum, i.e. one frame aligned up to DSIZE, for interrupt-driven
+ *          batches
  */
-static void loongson_spi_io_set_thresh(struct loongson_spi_priv *priv)
+static void loongson_spi_io_set_thresh(struct loongson_spi_priv *priv, bool is_dma)
 {
+	u32 val = 0;
+
+	if (is_dma)
+		val = FIELD_PREP(LOONGSON_SPI_IO_CR2_RXFTHLV, LOONGSON_SPI_IO_CR2_MAX_FTHLV) |
+		      FIELD_PREP(LOONGSON_SPI_IO_CR2_TXFTHLV, LOONGSON_SPI_IO_CR2_MAX_FTHLV);
+
 	loongson_spi_update_bits(priv, LOONGSON_SPI_IO_CR2_REG,
 				 LOONGSON_SPI_IO_CR2_RXFTHLV | LOONGSON_SPI_IO_CR2_TXFTHLV,
-				 0);
+				 val);
 }
 
 /**
@@ -437,14 +471,27 @@ static int loongson_spi_io_setup(struct spi_device *spi)
  * loongson_spi_io_optimize_message() - Split oversized transfers once
  * @msg: message to optimize
  *
+ * IRQ-driven transfers are split at %LOONGSON_SPI_IO_XFER_CHUNK_SIZE so each
+ * batch stays short.
+ *
+ * DMA-capable messages are split at LOONGSON_SPI_IO_MAX_FRAMES * 4 bytes
+ * (256 KiB). For 32-bit frames this equals one full 16-bit TSIZE chunk; for
+ * 16-bit and 8-bit frames it spans two and four chunks respectively.
+ * loongson_spi_dma_transfer() divides the transfer into 65536-frame chunks
+ * internally, so a single DMA descriptor pair covers the whole split
+ * transfer instead of remapping the message per 64 KiB.
+ *
  * Return: 0 on success, or a negative error code.
  */
 static int loongson_spi_io_optimize_message(struct spi_message *msg)
 {
 	struct spi_controller *ctrl = msg->spi->controller;
+	size_t maxsize = LOONGSON_SPI_IO_XFER_CHUNK_SIZE;
+
+	if (ctrl->dma_tx && ctrl->dma_rx)
+		maxsize = (size_t)LOONGSON_SPI_IO_MAX_FRAMES * 4;
 
-	return spi_split_transfers_maxsize(ctrl, msg,
-					   LOONGSON_SPI_IO_XFER_CHUNK_SIZE);
+	return spi_split_transfers_maxsize(ctrl, msg, maxsize);
 }
 
 /**
@@ -452,8 +499,9 @@ static int loongson_spi_io_optimize_message(struct spi_message *msg)
  * @ctrl: SPI controller
  * @msg: message that is about to be transferred
  *
- * Runs before spi_map_msg(). Only resets message-scoped FIFO/status state;
- * the interrupt path programs its own thresholds per transfer.
+ * Runs before spi_map_msg(), so tx_sg/rx_sg are not available yet. Only resets
+ * message-scoped FIFO/status state; the DMA or interrupt path programs its own
+ * thresholds per transfer.
  *
  * Return: always 0.
  */
@@ -468,6 +516,44 @@ static int loongson_spi_io_prepare_message(struct spi_controller *ctrl,
 	return 0;
 }
 
+/**
+ * loongson_spi_can_dma() - Check whether a transfer can use DMA
+ * @ctlr: SPI controller
+ * @spi: SPI target device
+ * @xfer: SPI transfer to check
+ *
+ * DMA requires both channels, no prior fallback, non-NULL TX and RX buffers
+ * with four-byte aligned addresses, a non-zero four-byte-aligned length, and
+ * a transfer at least as large as dma_threshold.
+ *
+ * Return: true when DMA is supported for @xfer.
+ */
+static bool loongson_spi_can_dma(struct spi_controller *ctlr, struct spi_device *spi,
+				 struct spi_transfer *xfer)
+{
+	if (!ctlr->dma_tx || !ctlr->dma_rx)
+		return false;
+
+	/* Once the core has fallen back to interrupt, stop probing DMA. */
+	if (ctlr->fallback)
+		return false;
+
+	if (!xfer->len || (xfer->len % 4))
+		return false;
+
+	if (!xfer->tx_buf || !xfer->rx_buf)
+		return false;
+
+	if (!IS_ALIGNED((unsigned long)xfer->tx_buf, 4) ||
+	    !IS_ALIGNED((unsigned long)xfer->rx_buf, 4))
+		return false;
+
+	if (xfer->len < dma_threshold)
+		return false;
+
+	return true;
+}
+
 /**
  * loongson_spi_io_start_batch() - Start one interrupt-driven FIFO batch
  * @priv: controller private data
@@ -505,14 +591,244 @@ static void loongson_spi_io_start_batch(struct loongson_spi_priv *priv)
 				 LOONGSON_SPI_IO_CR1_START_MASK);
 }
 
+/**
+ * loongson_spi_dma_rx_complete() - RX DMA descriptor completion callback
+ * @data: controller private data
+ *
+ * Signals that every frame requested by the RX descriptor has been written
+ * to memory. Used by loongson_spi_dma_transfer() to drain the RX FIFO on
+ * success before terminating the channels.
+ */
+static void loongson_spi_dma_rx_complete(void *data)
+{
+	struct loongson_spi_priv *priv = data;
+
+	complete(&priv->dma_rx_completion);
+}
+
+/**
+ * loongson_spi_dma_config_and_submit() - Prepare RX and TX slave DMA
+ * @priv: controller private data
+ * @xfer: SPI transfer with scatterlists mapped by SPI core
+ *
+ * Configure both DMA channels for the shared data register and submit RX
+ * before TX. RX uses DMA_PREP_INTERRUPT with a completion callback so the
+ * transfer path can wait for the RX FIFO to be drained. Descriptors remain
+ * pending until the caller issues them.
+ *
+ * Return: 0 on success, or a negative error code on configuration,
+ * preparation or submission failure.
+ */
+static int loongson_spi_dma_config_and_submit(struct loongson_spi_priv *priv,
+					      struct spi_transfer *xfer)
+{
+	struct spi_controller *ctrl = priv->controller;
+	struct dma_async_tx_descriptor *tx_desc, *rx_desc;
+	struct dma_slave_config tx_cfg = {0}, rx_cfg = {0};
+	struct device *dev = priv->dev;
+	int ret;
+
+	tx_cfg.direction = DMA_MEM_TO_DEV;
+	tx_cfg.dst_addr = priv->phys_base + LOONGSON_SPI_IO_DR_REG;
+	tx_cfg.dst_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
+	tx_cfg.dst_maxburst = 1;
+
+	ret = dmaengine_slave_config(ctrl->dma_tx, &tx_cfg);
+	if (ret) {
+		dev_err(dev, "TX DMA config failed: %d", ret);
+		return ret;
+	}
+
+	rx_cfg.direction = DMA_DEV_TO_MEM;
+	rx_cfg.src_addr = priv->phys_base + LOONGSON_SPI_IO_DR_REG;
+	rx_cfg.src_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
+	rx_cfg.src_maxburst = 1;
+
+	ret = dmaengine_slave_config(ctrl->dma_rx, &rx_cfg);
+	if (ret) {
+		dev_err(dev, "RX DMA config failed: %d", ret);
+		return ret;
+	}
+
+	rx_desc = dmaengine_prep_slave_sg(ctrl->dma_rx, xfer->rx_sg.sgl,
+					  xfer->rx_sg.nents, DMA_DEV_TO_MEM,
+					  DMA_CTRL_ACK | DMA_PREP_INTERRUPT);
+	if (IS_ERR_OR_NULL(rx_desc)) {
+		ret = rx_desc ? PTR_ERR(rx_desc) : -ENOMEM;
+		dev_err(priv->dev, "RX DMA prep_slave_sg failed: %d", ret);
+		return ret;
+	}
+
+	rx_desc->callback = loongson_spi_dma_rx_complete;
+	rx_desc->callback_param = priv;
+
+	ret = dma_submit_error(dmaengine_submit(rx_desc));
+	if (ret) {
+		dev_err(dev, "RX DMA submit failed");
+		return ret;
+	}
+
+	tx_desc = dmaengine_prep_slave_sg(ctrl->dma_tx, xfer->tx_sg.sgl,
+					  xfer->tx_sg.nents, DMA_MEM_TO_DEV,
+					  DMA_CTRL_ACK);
+	if (IS_ERR_OR_NULL(tx_desc)) {
+		ret = tx_desc ? PTR_ERR(tx_desc) : -ENOMEM;
+		dev_err(priv->dev, "TX DMA prep_slave_sg failed: %d", ret);
+		return ret;
+	}
+
+	ret = dma_submit_error(dmaengine_submit(tx_desc));
+	if (ret) {
+		dev_err(dev, "TX DMA submit failed");
+		return ret;
+	}
+
+	return 0;
+}
+
+/**
+ * loongson_spi_dma_wait_eot() - Wait for the current DMA chunk to finish
+ * @priv: controller private data
+ * @xfer: SPI transfer used to calculate the timeout
+ *
+ * Return: 0 after EOT, %-ETIMEDOUT if EOT does not arrive, or the error
+ * recorded by the IRQ handler.
+ */
+static int loongson_spi_dma_wait_eot(struct loongson_spi_priv *priv,
+				     struct spi_transfer *xfer)
+{
+	if (!wait_for_completion_timeout(&priv->xfer_completion,
+					 loongson_spi_io_timeout(priv, xfer))) {
+		dev_err(priv->dev, "DMA transfer timeout (no EOT)");
+		return -ETIMEDOUT;
+	}
+
+	return priv->xfer_ret;
+}
+
+/**
+ * loongson_spi_dma_transfer() - Run one DMA-driven SPI transfer
+ * @priv: controller private data
+ * @xfer: SPI transfer with TX and RX scatterlists
+ * @bus_started: set to true once CSTART has been written
+ *
+ * One pair of DMA descriptors covers the complete transfer. The SPI engine
+ * is restarted in chunks of at most %LOONGSON_SPI_IO_MAX_FRAMES because its
+ * transfer-count register is 16 bits wide. RX is issued before TX.
+ *
+ * Return: 0 on success, or a negative error code.
+ */
+static int loongson_spi_dma_transfer(struct loongson_spi_priv *priv,
+				     struct spi_transfer *xfer,
+				     bool *bus_started)
+{
+	struct spi_controller *ctrl = priv->controller;
+	u32 frames = xfer->len / priv->frame_bytes;
+	u32 done, chunk_frames;
+	int ret;
+
+	*bus_started = false;
+
+	ret = loongson_spi_dma_config_and_submit(priv, xfer);
+	if (ret)
+		goto out_stop;
+
+	priv->xfer_ret = 0;
+	priv->xfer_mode = XFER_DMA;
+
+	loongson_spi_update_bits(priv, LOONGSON_SPI_IO_CR1_REG,
+				 LOONGSON_SPI_IO_CR1_AUTOSUS,
+				 LOONGSON_SPI_IO_CR1_AUTOSUS);
+
+	/*
+	 * Program the first chunk's TSIZE and arm both completions before
+	 * issuing DMA. TX must not push frames until the transfer count is
+	 * valid, and an early EOT/error must not be lost.
+	 */
+	chunk_frames = min_t(u32, frames, LOONGSON_SPI_IO_MAX_FRAMES);
+	reinit_completion(&priv->xfer_completion);
+	reinit_completion(&priv->dma_rx_completion);
+	loongson_spi_writel(priv, LOONGSON_SPI_IO_CR3_REG, chunk_frames - 1);
+	loongson_spi_writel(priv, LOONGSON_SPI_IO_CR4_REG, 0);
+	loongson_spi_writel(priv, LOONGSON_SPI_IO_SR1_REG, LOONGSON_SPI_IO_SR1_EOT);
+
+	/* RX must be ready before TX can start filling the controller FIFO. */
+	dma_async_issue_pending(ctrl->dma_rx);
+	dma_async_issue_pending(ctrl->dma_tx);
+
+	loongson_spi_update_bits(priv, LOONGSON_SPI_IO_CR2_REG,
+				 LOONGSON_SPI_IO_CR2_DMAEN_MASK,
+				 LOONGSON_SPI_IO_CR2_DMAEN_MASK);
+
+	/* Everything the handler touches is ready; now unmask IRQs. */
+	loongson_spi_update_bits(priv, LOONGSON_SPI_IO_IER_REG,
+				 LOONGSON_SPI_IO_IER_EOTIE | LOONGSON_SPI_IO_IER_ERR_MASK,
+				 LOONGSON_SPI_IO_IER_EOTIE | LOONGSON_SPI_IO_IER_ERR_MASK);
+
+	for (done = 0; done < frames; done += chunk_frames) {
+		if (done) {
+			chunk_frames = min_t(u32, frames - done,
+					     LOONGSON_SPI_IO_MAX_FRAMES);
+			priv->xfer_ret = 0;
+			reinit_completion(&priv->xfer_completion);
+			loongson_spi_writel(priv, LOONGSON_SPI_IO_CR3_REG, chunk_frames - 1);
+			loongson_spi_writel(priv, LOONGSON_SPI_IO_CR4_REG, 0);
+			loongson_spi_writel(priv, LOONGSON_SPI_IO_SR1_REG,
+					    LOONGSON_SPI_IO_SR1_EOT);
+		}
+
+		*bus_started = true;
+		loongson_spi_update_bits(priv, LOONGSON_SPI_IO_CR1_REG,
+					 LOONGSON_SPI_IO_CR1_CSTART,
+					 LOONGSON_SPI_IO_CR1_CSTART);
+
+		ret = loongson_spi_dma_wait_eot(priv, xfer);
+		if (ret)
+			break;
+	}
+
+out_stop:
+	loongson_spi_update_bits(priv, LOONGSON_SPI_IO_IER_REG,
+				 LOONGSON_SPI_IO_IER_EOTIE |
+				 LOONGSON_SPI_IO_IER_ERR_MASK, 0);
+	synchronize_irq(priv->irq);
+
+	priv->xfer_mode = XFER_IDLE;
+
+	loongson_spi_update_bits(priv, LOONGSON_SPI_IO_CR1_REG,
+				 LOONGSON_SPI_IO_CR1_CSTART, 0);
+	loongson_spi_update_bits(priv, LOONGSON_SPI_IO_CR2_REG,
+				 LOONGSON_SPI_IO_CR2_DMAEN_MASK, 0);
+
+	/*
+	 * On success, wait for RX DMA to retire so trailing frames still in
+	 * the FIFO reach xfer->rx_buf before the channels are terminated.
+	 * On failure/timeout, terminate first and drop FIFO residue.
+	 */
+	if (!ret && *bus_started) {
+		if (!wait_for_completion_timeout(&priv->dma_rx_completion,
+						 loongson_spi_io_timeout(priv, xfer)))
+			dev_warn(priv->dev, "RX DMA drain timeout");
+	}
+
+	/* Quiesce both DMA channels before returning. */
+	dmaengine_terminate_sync(ctrl->dma_tx);
+	dmaengine_terminate_sync(ctrl->dma_rx);
+
+	if (ret)
+		loongson_spi_io_drain_rx(priv);
+
+	return ret;
+}
+
 /**
  * loongson_spi_io_irq_handler() - Handle SPI error and end-of-transfer IRQs
  * @irq: interrupt number
  * @dev_id: controller private data
  *
  * In interrupt mode, consume the current RX batch and start the next one.
- * Controller errors disable further interrupts and complete the wait with
- * an error status.
+ * In DMA mode, stop the engine and wake the chunk waiter. Controller errors
+ * disable further interrupts and complete the wait with an error status.
  *
  * Return: %IRQ_HANDLED for a recognized error or EOT, otherwise %IRQ_NONE.
  */
@@ -546,6 +862,12 @@ static irqreturn_t loongson_spi_io_irq_handler(int irq, void *dev_id)
 	loongson_spi_writel(priv, LOONGSON_SPI_IO_SR1_REG, LOONGSON_SPI_IO_SR1_EOT);
 
 	switch (priv->xfer_mode) {
+	case XFER_DMA:
+		loongson_spi_update_bits(priv, LOONGSON_SPI_IO_CR1_REG,
+					 LOONGSON_SPI_IO_CR1_CSTART, 0);
+		priv->xfer_ret = 0;
+		complete(&priv->xfer_completion);
+		break;
 	case XFER_INTERRUPT:
 		for (unsigned int i = 0; i < priv->batch_size; i += priv->frame_bytes) {
 			u32 rx_data = loongson_spi_io_read_dr(priv);
@@ -618,7 +940,7 @@ static int loongson_spi_io_transfer_one_irq(struct spi_device *spi, struct spi_t
 	struct loongson_spi_priv *priv = spi_controller_get_devdata(spi->controller);
 	int ret;
 
-	loongson_spi_io_set_thresh(priv);
+	loongson_spi_io_set_thresh(priv, false);
 
 	priv->tx_buf = xfer->tx_buf;
 	priv->rx_buf = xfer->rx_buf;
@@ -662,13 +984,58 @@ static int loongson_spi_io_transfer_one_irq(struct spi_device *spi, struct spi_t
 	return priv->xfer_ret;
 }
 
+/**
+ * loongson_spi_io_transfer_one_dma() - Execute one DMA-driven SPI transfer
+ * @spi: SPI target device
+ * @xfer: transfer to execute
+ *
+ * Run loongson_spi_dma_transfer(). If DMA setup fails before the bus has
+ * started, set %SPI_TRANS_FAIL_NO_START and return a negative error so the
+ * SPI core unmaps the scatterlists and retries this transfer via its
+ * fallback_pio path. The driver must not PIO into the buffers while they
+ * are still DMA-mapped. Runtime DMA errors after CSTART are returned to
+ * the SPI core without replay.
+ *
+ * Return: 0 on success, or a negative error code.
+ */
+static int loongson_spi_io_transfer_one_dma(struct spi_device *spi, struct spi_transfer *xfer)
+{
+	struct loongson_spi_priv *priv = spi_controller_get_devdata(spi->controller);
+	bool bus_started = false;
+	int ret;
+
+	loongson_spi_io_set_thresh(priv, true);
+
+	loongson_spi_writel(priv, LOONGSON_SPI_IO_SR1_REG,
+			    LOONGSON_SPI_IO_SR1_EOT | LOONGSON_SPI_IO_SR1_ERR_MASK);
+
+	ret = loongson_spi_dma_transfer(priv, xfer, &bus_started);
+	if (!ret)
+		return 0;
+
+	if (bus_started) {
+		dev_err(&spi->dev, "DMA transfer failed after bus start: %d", ret);
+		return ret;
+	}
+
+	/*
+	 * DMA failed before touching the bus. Ask SPI core to unmap the
+	 * scatterlists and retry this transfer via its fallback_pio path.
+	 */
+	dev_dbg(&spi->dev, "DMA setup failed with %d, requesting interrupt fallback", ret);
+	xfer->error |= SPI_TRANS_FAIL_NO_START;
+
+	return -EAGAIN;
+}
+
 /**
  * loongson_spi_io_transfer_one() - Execute one SPI transfer
  * @ctrl: SPI controller
  * @spi: SPI target device
  * @xfer: transfer to execute
  *
- * Apply clock and mode state before running interrupt-driven FIFO batches.
+ * Apply clock and mode state, then run the transfer via DMA or
+ * interrupt-driven FIFO batches.
  *
  * Return: 0 on success, or a negative error code.
  */
@@ -684,6 +1051,9 @@ static int loongson_spi_io_transfer_one(struct spi_controller *ctrl, struct spi_
 	if (ret)
 		return ret;
 
+	if (xfer->tx_sg_mapped && xfer->rx_sg_mapped)
+		return loongson_spi_io_transfer_one_dma(spi, xfer);
+
 	return loongson_spi_io_transfer_one_irq(spi, xfer);
 }
 
@@ -715,14 +1085,17 @@ static void loongson_spi_io_reginit(struct loongson_spi_priv *priv)
  * @priv: controller private data
  *
  * Only touches the controller itself: callers must have already stopped the
- * engine. Safe after spi_unmap_msg().
+ * engine and, if applicable, DMA. Safe after spi_unmap_msg().
  */
 static void loongson_spi_io_reset_state(struct loongson_spi_priv *priv)
 {
 	loongson_spi_writel(priv, LOONGSON_SPI_IO_IER_REG, 0);
 	loongson_spi_update_bits(priv, LOONGSON_SPI_IO_CR1_REG,
 				 LOONGSON_SPI_IO_CR1_START_MASK, 0);
-	loongson_spi_io_set_thresh(priv);
+	loongson_spi_update_bits(priv, LOONGSON_SPI_IO_CR2_REG,
+				 LOONGSON_SPI_IO_CR2_DMAEN_MASK, 0);
+
+	loongson_spi_io_set_thresh(priv, false);
 	loongson_spi_io_drain_rx(priv);
 	loongson_spi_writel(priv, LOONGSON_SPI_IO_SR1_REG, LOONGSON_SPI_IO_SR1_CLEAR_MASK);
 
@@ -733,17 +1106,20 @@ static void loongson_spi_io_reset_state(struct loongson_spi_priv *priv)
 	priv->xfer_ret = 0;
 	priv->xfer_mode = XFER_IDLE;
 	reinit_completion(&priv->xfer_completion);
+	reinit_completion(&priv->dma_rx_completion);
 
 	loongson_spi_io_reginit(priv);
 }
 
 /**
- * loongson_spi_io_handle_err() - Stop the engine after a failed message
+ * loongson_spi_io_handle_err() - Stop engine and DMA after a failed message
  * @ctrl: SPI controller
  * @msg: failed SPI message
  *
- * The final idle-state restore is made idempotent via
- * loongson_spi_io_reset_state().
+ * Runs before spi_unmap_msg() so any remaining DMA activity is terminated
+ * while the scatterlist buffers are still mapped (even if transfer_one() has
+ * already quiesced the channels on its exit path). The final idle-state
+ * restore is made idempotent via loongson_spi_io_reset_state().
  */
 static void loongson_spi_io_handle_err(struct spi_controller *ctrl,
 				       struct spi_message *msg)
@@ -755,6 +1131,13 @@ static void loongson_spi_io_handle_err(struct spi_controller *ctrl,
 
 	loongson_spi_update_bits(priv, LOONGSON_SPI_IO_CR1_REG,
 				 LOONGSON_SPI_IO_CR1_START_MASK, 0);
+	loongson_spi_update_bits(priv, LOONGSON_SPI_IO_CR2_REG,
+				 LOONGSON_SPI_IO_CR2_DMAEN_MASK, 0);
+
+	if (ctrl->dma_tx && ctrl->dma_rx) {
+		dmaengine_terminate_sync(ctrl->dma_tx);
+		dmaengine_terminate_sync(ctrl->dma_rx);
+	}
 
 	loongson_spi_io_reset_state(priv);
 }
@@ -764,9 +1147,10 @@ static void loongson_spi_io_handle_err(struct spi_controller *ctrl,
  * @ctrl: SPI controller
  * @msg: completed message
  *
- * Runs after spi_unmap_msg() for both successful and failed messages.
- * transfer_one() has already stopped the engine on every exit path, so only
- * the controller's idle state is restored here.
+ * Runs after spi_unmap_msg() for both successful and failed messages, so it
+ * must not touch DMA descriptors or buffers. transfer_one() has already
+ * stopped the engine and, for DMA transfers, terminated both channels on every
+ * exit path; therefore only the controller's idle state is restored here.
  *
  * Return: always 0.
  */
@@ -780,11 +1164,42 @@ static int loongson_spi_io_unprepare_message(struct spi_controller *ctrl,
 	return 0;
 }
 
+/**
+ * loongson_spi_io_request_dma_chan() - Request an optional DMA channel
+ * @dev: controller device
+ * @name: DMA channel name, either "tx" or "rx"
+ *
+ * Full-duplex DMA needs both channels. If neither channel is available the
+ * controller falls back to interrupt-only mode; if only one channel is
+ * available the hardware description is invalid and probe fails with
+ * %-EINVAL.
+ *
+ * Return: a DMA channel on success, NULL when unavailable, or an ERR_PTR
+ * containing %-EPROBE_DEFER.
+ */
+static struct dma_chan *loongson_spi_io_request_dma_chan(struct device *dev,
+							 const char *name)
+{
+	struct dma_chan *chan = devm_dma_request_chan(dev, name);
+
+	if (IS_ERR(chan)) {
+		int ret = PTR_ERR(chan);
+
+		if (ret == -EPROBE_DEFER)
+			return chan;
+		dev_info(dev, "%s DMA unavailable with %d", name, ret);
+		return NULL;
+	}
+
+	return chan;
+}
+
 static int loongson_spi_io_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct loongson_spi_priv *priv;
 	struct spi_controller *host;
+	struct resource *res;
 	struct clk *clk;
 	int ret;
 
@@ -806,16 +1221,18 @@ static int loongson_spi_io_probe(struct platform_device *pdev)
 
 	priv = spi_controller_get_devdata(host);
 
-	priv->base = devm_platform_ioremap_resource(pdev, 0);
+	priv->base = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
 	if (IS_ERR(priv->base))
 		return PTR_ERR(priv->base);
 
 	priv->controller = host;
+	priv->phys_base = res->start;
 	priv->dev = dev;
 	priv->xfer_mode = XFER_IDLE;
 	priv->batch_size = 0;
 
 	init_completion(&priv->xfer_completion);
+	init_completion(&priv->dma_rx_completion);
 
 	clk = devm_clk_get_enabled(dev, NULL);
 	if (IS_ERR(clk))
@@ -833,6 +1250,27 @@ static int loongson_spi_io_probe(struct platform_device *pdev)
 							 LOONGSON_SPI_IO_CFG2_MAX_BRINT),
 					U32_MAX);
 
+	host->dma_tx = loongson_spi_io_request_dma_chan(dev, "tx");
+	if (IS_ERR(host->dma_tx))
+		return PTR_ERR(host->dma_tx);
+
+	host->dma_rx = loongson_spi_io_request_dma_chan(dev, "rx");
+	if (IS_ERR(host->dma_rx))
+		return PTR_ERR(host->dma_rx);
+
+	if (host->dma_tx && host->dma_rx) {
+		/* Let SPI core provide and map dummy buffers for full-duplex DMA. */
+		host->flags |= SPI_CONTROLLER_MUST_RX | SPI_CONTROLLER_MUST_TX;
+		host->can_dma = loongson_spi_can_dma;
+		dev_info(dev, "DMA channels acquired");
+	} else if (host->dma_tx || host->dma_rx) {
+		/* Full-duplex DMA needs both channels; one alone is invalid. */
+		return dev_err_probe(dev, -EINVAL,
+				     "Both 'tx' and 'rx' DMA channels are required");
+	} else {
+		dev_info(dev, "no DMA channels, using interrupt mode only");
+	}
+
 	loongson_spi_io_reginit(priv);
 	loongson_spi_io_set_clk(priv, loongson_spi_io_calc_brint(priv, host->max_speed_hz));
 	loongson_spi_writel(priv, LOONGSON_SPI_IO_IER_REG, 0);
-- 
2.52.0

