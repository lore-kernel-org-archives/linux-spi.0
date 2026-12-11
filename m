Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962775;
	b=U8EykPzXJCAhp+d92AdQwixH6mjcOPTpa5qnv1ZoIyr2gcFhQY/HiI0bMoojOlSKd+yg
	 ypX69NLJo9+BJXDh/9BRdDhT8flYAc6FWO/uQ1iaSvUNz9AZZ32UKy6WFRYyD9BY6ouCm
	 FWeEzY/Q2T/k8Dh7BtUKasxvHXHt7vGCELpj3zK52rqaA2mkAsW1on0FFEhbV2ruh65/z
	 zfPt1+1SLGDwjPzJI1U1nuICH53IfbWeGAIkalbEE7Aa/qa2Zv8e/MtJdvS6RkDIhPZ/1
	 z1cKIRog2bhUd1PcLvBgQzke+r8rkCaBGWZk5JMaNGlTteu0877rXZWLPAo2ScUsS0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=2Qbfw7HRLTlCYaXrqwyM5qB0Yrw9eQHJElJo8GscdXM=;
	b=yqbd1I2gh5UMEVGLBTTXJmGkLuH69ROi/HNpCPAxBdtHRJSfTyNw8TMkUgtFaAPMeCGA
	 M/hkNscmt4e8nsoRZAL+eavkLg0C+Syg+zBU+7HoqHIyt2gd9goFpZGrDODLPITSBdkl7
	 JOubDV6MGwJ4tElx691HYyCdwAduApfWWGV+mNN81gH1XAGI0nk+qljqqiH96kXXPaAUk
	 U4cj1+MO45UYzXyFzgTFSnz0+ogd9dfWFAiei7Zf+KfeDM3yhC7Q1E1M4sy7aIlmJwVhg
	 /nEaGucCcvaQskL9Pf8nVSh+ENByw0YWHdg1pXPlhJfB9D5ovg4rg0Lu2fJzvwsCPRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=InmAtOBj;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7102606A31A
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 04:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7102606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=InmAtOBj
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1991bec28so47010a12.1
        for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 20:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796962774; x=1797567574; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2Qbfw7HRLTlCYaXrqwyM5qB0Yrw9eQHJElJo8GscdXM=;
        b=InmAtOBjVEDGfRBq4P3MQFk24F4EAIni1To0soKPKIhPlH2YHU3esLiIM2OxDrwgcr
         BNOW9mCaVmy4SMCiSROcIDiqi4Yl3/ljX1qZMC4cwl3/9lThmAz8IFOSx9SH4LOGbW9N
         O2eA9ckI7uoXQLF+QAFiwl26pU/WAuYSvbEJM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962774; x=1797567574;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2Qbfw7HRLTlCYaXrqwyM5qB0Yrw9eQHJElJo8GscdXM=;
        b=MkY4rRzCpZSZnJ73nlUGCgxRL88p6U9g0AiBk50tH1tlDeJU0LC2lDsPbvPjs3JtH9
         cugQhMll9uFwotKkMpWi6Bbg2v54+suPgAHaO0jxpXKUBR2QIGvmgjuQBrOWYnfHw5SJ
         u6BflycifilZYkR/+T3kBXQy20BjxSV0aqFWPs1279lqDcUAwJx5y+P1Mc0aoiF30QJT
         TVc7lRSZ3TTOmLQd3R2iyLM2lzBD0+47w22pZ887GJBK6fEF/ZAsWQ6kaxOxFmZiI95h
         vzUQIkNdjnNcHtj5DEol1h01FxeQIsq+TdWYou8JPS/O0UWNncsE37DeF7rRC8ma3qeQ
         YGGA==
X-Forwarded-Encrypted: i=1; AL+hErHaNk7liCVeSWPUlSFZAEqhUcjck4DAXIn2J+b1OvGFvEZcB+YDtrmd9qbtwhSHsQOLXTd1eT1kCHA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+shwrEr8pVmZdlWLZOCE+UZTta9Q2Ln4uBXdEmkQv8lSGgrL+W
	wk1arjuOh1JakYkCIkiiMocQ57l7Nqz2bSxtbrXcu8Kl2xYHNg8rd2Dm/6jNYfdBRsgR03lDSka
	B7H0=
X-Gm-Gg: AZFdTZdNuB2FjEc309SCKt2LbIiuxKjT6Wammf8MKERvYP/HuxZad/PgZA1VXP7awgU
	GmEg9NDA9oMAGmcrEo64Zp0FKElUohs/uoIeq3j+WDDii+6OiTQercNU3lMFZu2umBUA7C6RoCi
	M0jIWkfqbFlHN+cIFTgWV4b4gpLy33yUXBTlROHRxPCrJ6XPaGMhY/+3Wukk2842EQ7SGRwJxqb
	TeHlMopzINwhcMWEV4BOCu2I/OonfT+1Er5F+SCNDv0piG4zfui/rGziisJA52L3l1o9xSdxXMl
	hOWnfIXzFC1SC4W+lES0PlFGFBGr9xhpmeNkpVjtH4P5kHSZNm1fqf4TtxjgeTFqwlh11cEbdGg
	kmGm5z5nVcfajj3AO21PIO9vNEqax2bIkl4uBT/ck6evvJrSfFQo5sbm3wMAoUb/sevk+vwHoOI
	BNYOb1qq187DFqtoa3TCGqwwVwbzlXVtabVhJcz1IjrLOibGOCHpLdoGG2c8VRiXz7Davdc9xto
	+Exv4H0SkrjBLoQ1SI8luILlpdzC8lFF1f+OBmvgj9KwcEFB/6imv/uckAjYv1hqBLeA46RKlDn
	AN8ai7NPbiZzm7BuF+0dgOBAw2FgllphyfdrMredST2NgMasA0KzL1VnGpdnTKlSpBmvmcBKq4L
	mgcv3yd2zZ+ATKOULeXeFcw==
X-Received: by 2002:a05:6a20:4306:b0:3fa:63d2:4aa6 with SMTP id adf61e73a8af0-41f3218a021mr1450463637.36.1796962774130;
        Thu, 10 Dec 2026 20:19:34 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (123.142.199.104.bc.googleusercontent.com. [104.199.142.123])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c871d3sm579141a12.19.2026.12.10.20.19.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:19:33 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Fri, 11 Dec 2026 12:19:17 +0800
Subject: [PATCH] spi: mt65xx: Use per-CPU dev_pm_qos instead of global
 cpu_latency_qos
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-spi-mt65xx-per-cpu-qos-v1-1-5f075d6ff1ae@chromium.org>
X-B4-Tracking: v=1; b=H4sIAMR5G2sC/yXMQQqDMBBA0avIrB0wwWrxKsVFEsc6BTXNRAmId
 2+0y7f4/wChwCTQFQcE2ll4XTJUWYCbzPIm5CEbdKUbpasn2hrFM86xeaSEngI6v+F3FXS6Vsa
 asR0sQe59oJHT/X71f8tmP+TiNYTz/AFkXjMgfQAAAA==
X-Change-ID: 20261208-b4-spi-mt65xx-per-cpu-qos-c241abaf7dbe
To: Mark Brown <broonie@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Leilk Liu <leilk.liu@mediatek.com>, linux-spi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0

Commit 632556d5799a ("spi: mt65xx: add PM QoS support") toggles a global
cpu_latency_qos request around every SPI message. Each limit change
triggers wake_up_all_idle_cpus(), sending reschedule IPIs to every idle
CPU twice per message. Under periodic SPI traffic, this keeps other CPUs
out of deeper idle states and wastes power.

Switch to per-CPU DEV_PM_QOS_RESUME_LATENCY requests and update only the
CPU(s) handling the SPI controller IRQ. Updating a per-CPU request
constrains idle-state selection without waking other idle CPUs. Save the
constrained cpumask per transfer so the same CPUs are cleared even if
IRQ affinity changes mid-transfer.

Also clear the constraint on exit from mtk_spi_mem_exec_op(), which
calls mtk_spi_hw_init() without running mtk_spi_unprepare_message().

Fixes: 632556d5799a ("spi: mt65xx: add PM QoS support")
Signed-off-by: Fei Shao <fshao@chromium.org>
---
 drivers/spi/spi-mt65xx.c | 118 +++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 109 insertions(+), 9 deletions(-)

diff --git a/drivers/spi/spi-mt65xx.c b/drivers/spi/spi-mt65xx.c
index 850b3f8a9a0b..9a80363f8194 100644
--- a/drivers/spi/spi-mt65xx.c
+++ b/drivers/spi/spi-mt65xx.c
@@ -5,11 +5,14 @@
  */
 
 #include <linux/clk.h>
+#include <linux/cpu.h>
+#include <linux/cpumask.h>
 #include <linux/device.h>
 #include <linux/err.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/ioport.h>
+#include <linux/irq.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/gpio/consumer.h>
@@ -112,6 +115,8 @@
 #define DMA_ADDR_EXT_BITS		(36)
 #define DMA_ADDR_DEF_BITS		(32)
 
+#define MTK_SPI_CPU_LATENCY_US		500
+
 /**
  * struct mtk_spi_compatible - device data structure
  * @need_pad_sel:	Enable pad (pins) selection in SPI controller
@@ -148,7 +153,9 @@ struct mtk_spi_compatible {
  * @tx_sgl_len:		Size of TX DMA transfer
  * @rx_sgl_len:		Size of RX DMA transfer
  * @dev_comp:		Device data structure
- * @qos_request:	QoS request
+ * @irq:		SPI controller IRQ number
+ * @cpu_qos_req:	Resume latency requests, one per possible CPU
+ * @qos_cpumask:	CPUs with an active resume latency constraint
  * @spi_clk_hz:		Current SPI clock in Hz
  * @spimem_done:	SPI-MEM operation completion
  * @use_spimem:		Enables SPI-MEM
@@ -168,7 +175,9 @@ struct mtk_spi {
 	struct scatterlist *tx_sgl, *rx_sgl;
 	u32 tx_sgl_len, rx_sgl_len;
 	const struct mtk_spi_compatible *dev_comp;
-	struct pm_qos_request qos_request;
+	int irq;
+	struct dev_pm_qos_request *cpu_qos_req;
+	cpumask_var_t qos_cpumask;
 	u32 spi_clk_hz;
 	struct completion spimem_done;
 	bool use_spimem;
@@ -362,6 +371,93 @@ static int mtk_spi_set_hw_cs_timing(struct spi_device *spi)
 	return 0;
 }
 
+/*
+ * Constrain only the SPI IRQ target CPU(s) via per-CPU dev_pm_qos; global
+ * cpu_latency_qos wakes all idle CPUs on every update.
+ */
+static void mtk_spi_update_cpu_latency(struct mtk_spi *mdata, s32 latency_us)
+{
+	int cpu;
+
+	for_each_cpu(cpu, mdata->qos_cpumask) {
+		struct dev_pm_qos_request *req = &mdata->cpu_qos_req[cpu];
+
+		if (dev_pm_qos_request_active(req))
+			dev_pm_qos_update_request(req, latency_us);
+	}
+}
+
+static void mtk_spi_set_cpu_latency(struct mtk_spi *mdata)
+{
+	const struct cpumask *mask;
+
+	mask = irq_get_effective_affinity_mask(mdata->irq);
+	if (!mask || cpumask_empty(mask))
+		mask = irq_get_affinity_mask(mdata->irq);
+	if (!mask || cpumask_empty(mask))
+		mask = cpu_possible_mask;
+
+	/*
+	 * Snapshot the target CPUs so clearing releases the same set even if
+	 * IRQ affinity changes mid-transfer.
+	 */
+	cpumask_and(mdata->qos_cpumask, mask, cpu_possible_mask);
+	mtk_spi_update_cpu_latency(mdata, MTK_SPI_CPU_LATENCY_US);
+}
+
+static void mtk_spi_clear_cpu_latency(struct mtk_spi *mdata)
+{
+	mtk_spi_update_cpu_latency(mdata, PM_QOS_RESUME_LATENCY_NO_CONSTRAINT);
+	cpumask_clear(mdata->qos_cpumask);
+}
+
+static void mtk_spi_remove_cpu_latency(void *data)
+{
+	struct mtk_spi *mdata = data;
+	int cpu;
+
+	for_each_possible_cpu(cpu) {
+		struct dev_pm_qos_request *req = &mdata->cpu_qos_req[cpu];
+
+		if (dev_pm_qos_request_active(req))
+			dev_pm_qos_remove_request(req);
+	}
+
+	free_cpumask_var(mdata->qos_cpumask);
+}
+
+static int mtk_spi_add_cpu_latency(struct device *dev, struct mtk_spi *mdata)
+{
+	int cpu, ret;
+
+	mdata->cpu_qos_req = devm_kzalloc_objs(dev, *mdata->cpu_qos_req,
+					       nr_cpu_ids);
+	if (!mdata->cpu_qos_req)
+		return -ENOMEM;
+
+	if (!zalloc_cpumask_var(&mdata->qos_cpumask, GFP_KERNEL))
+		return -ENOMEM;
+
+	ret = devm_add_action_or_reset(dev, mtk_spi_remove_cpu_latency, mdata);
+	if (ret)
+		return ret;
+
+	for_each_possible_cpu(cpu) {
+		struct device *cpu_dev = get_cpu_device(cpu);
+
+		if (!cpu_dev)
+			continue;
+
+		ret = dev_pm_qos_add_request(cpu_dev, &mdata->cpu_qos_req[cpu],
+					     DEV_PM_QOS_RESUME_LATENCY,
+					     PM_QOS_RESUME_LATENCY_NO_CONSTRAINT);
+		if (ret < 0)
+			return ret;
+	}
+
+	return 0;
+}
+
 static int mtk_spi_hw_init(struct spi_controller *host,
 			   struct spi_device *spi)
 {
@@ -370,7 +466,6 @@ static int mtk_spi_hw_init(struct spi_controller *host,
 	struct mtk_chip_config *chip_config = spi->controller_data;
 	struct mtk_spi *mdata = spi_controller_get_devdata(host);
 
-	cpu_latency_qos_update_request(&mdata->qos_request, 500);
 	cpha = spi->mode & SPI_CPHA ? 1 : 0;
 	cpol = spi->mode & SPI_CPOL ? 1 : 0;
 
@@ -465,6 +560,7 @@ static int mtk_spi_hw_init(struct spi_controller *host,
 
 	/* set hw cs timing */
 	mtk_spi_set_hw_cs_timing(spi);
+	mtk_spi_set_cpu_latency(mdata);
 	return 0;
 }
 
@@ -479,7 +575,7 @@ static int mtk_spi_unprepare_message(struct spi_controller *host,
 {
 	struct mtk_spi *mdata = spi_controller_get_devdata(host);
 
-	cpu_latency_qos_update_request(&mdata->qos_request, PM_QOS_DEFAULT_VALUE);
+	mtk_spi_clear_cpu_latency(mdata);
 	return 0;
 }
 
@@ -1066,8 +1162,8 @@ static int mtk_spi_mem_exec_op(struct spi_mem *mem,
 
 	tx_tmp_buf = kzalloc(tx_size, GFP_KERNEL | GFP_DMA);
 	if (!tx_tmp_buf) {
-		mdata->use_spimem = false;
-		return -ENOMEM;
+		ret = -ENOMEM;
+		goto err_exit;
 	}
 
 	tx_tmp_buf[0] = op->cmd.opcode;
@@ -1157,6 +1253,7 @@ static int mtk_spi_mem_exec_op(struct spi_mem *mem,
 			 tx_size, DMA_TO_DEVICE);
 err_exit:
 	kfree(tx_tmp_buf);
+	mtk_spi_clear_cpu_latency(mdata);
 	mdata->use_spimem = false;
 
 	return ret;
@@ -1244,6 +1341,7 @@ static int mtk_spi_probe(struct platform_device *pdev)
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
+	mdata->irq = irq;
 
 	if (!dev->dma_mask)
 		dev->dma_mask = &dev->coherent_dma_mask;
@@ -1320,13 +1418,16 @@ static int mtk_spi_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to register irq\n");
 
-	cpu_latency_qos_add_request(&mdata->qos_request, PM_QOS_DEFAULT_VALUE);
+	ret = mtk_spi_add_cpu_latency(dev, mdata);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to add CPU latency requests\n");
+
 	pm_runtime_enable(dev);
 
 	ret = spi_register_controller(host);
 	if (ret) {
 		pm_runtime_disable(dev);
-		cpu_latency_qos_remove_request(&mdata->qos_request);
 		return dev_err_probe(dev, ret, "failed to register host\n");
 	}
 
@@ -1341,7 +1442,6 @@ static void mtk_spi_remove(struct platform_device *pdev)
 
 	spi_unregister_controller(host);
 
-	cpu_latency_qos_remove_request(&mdata->qos_request);
 	if (mdata->use_spimem && !completion_done(&mdata->spimem_done))
 		complete(&mdata->spimem_done);
 

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261208-b4-spi-mt65xx-per-cpu-qos-c241abaf7dbe

