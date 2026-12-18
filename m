Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577905;
	b=Ke5Qf2Wj4B8s0KQSMHZt04njIJOxO8E0f0A1vetq6CB360/1YYTopZWwjomBk1xOv9h2
	 I9q4aZac2PxSZL+z0iPm7s9JQBWwzPtg+64y3ve9qm9mFVlg7ArSlk8xdkVspZlQuXdE0
	 utu3Sep1g2XmaOPVwlZdBHdhysXPvhxU98XAXIrx/lKzV2yxLbo+pAQhAos3DW0QwJuat
	 wCWrtk2znnYUzZM1B/YuKA7VJIjFK9rUhbElTaKdYw8LB6ycBtPLWo2O8wLx2hj7rt9d7
	 potgjrP/Vpfl0+yfrqkhCJeQ0Z7/Oe1X81wO6V76E2oTcP891/f/Kn/aDAD8FJYkGSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p4xsqn8BSOkDILtQWGxxErUZH/rhG4b822sLd8BabA0=;
	b=oPrsqNptDzsPji3DNlm82NkyQ8ZXLKOQhWnMmrZQkZwRNX0IaS7ceizGGyb8VyTXplA8
	 dw3sEbQsjXycYWJ2hWl02XBKmtnEyzj64G2VRc4PzRkW9kTBFsHDR+snvt1Kmp54Mea2z
	 Lb7QvvduyRiZBdRsWwv2tefzUsSSCTptdgys9sBRpd6tf7nGlJ4gUmtpkUlxzCxd12lM/
	 2TPy9rubMMQMLcXHTuZHhpsCu73YV/TXJpu3sqh8aR3J3JXhL6SadugOUfPYG6t1EnkSK
	 Y5tJcK8HRx10d7X3aYcCULRroO9K2zjKoWlyi1rMrc3vKdtd6K/ON63iMaaAmkLmiKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=SsEMO7dm;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=KpGAVUJa;
	arc=none smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C41606A32E;
	Fri, 18 Dec 2026 07:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C41606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=SsEMO7dm;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=KpGAVUJa
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3dNiV3404431;
	Thu, 17 Dec 2026 23:11:36 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfptdkimsnps;
	 bh=p4xsqn8BSOkDILtQWGxxErUZH/rhG4b822sLd8BabA0=; b=SsEMO7dmOm20
	hBvJ0pkUuno++QAwS24ASWnT/eW7Oif0PadXN6o9FPNywDoiiqJ8ZkpXUFG/HE8V
	T6JyFJFUcsCqkDZI5jPzgrT4aEXmcVQaSbeGUqpW+iAyD5q+aPspJItFjopduBt4
	loaWdUZDdFTb5mUmas9t6m2cx/ryrHWNtANmg6LOpQ4O4C5YtGYHFcLIX3WhYAWy
	kL4NXPVGIJEhxk93fq4CVzB4/rgT28RJRPMFMPvk78DDNw94wOrZHL1NR6cHXzPv
	YG2YaimvNnuEtZICUUQ3Jt8udxrtEncF2LU3aWiTvKHHuHMVIj1GKBPF2lTZYOLo
	HAM3T200vA==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jmsjqssq8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 23:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797577895; bh=x8RMXE3IQ3FFlfWDLVFMPyOtFSeJIZPj3+HJNvockw8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=KpGAVUJaE8jmRKDLmt56/yCyYeZiAsIHf1mu0yf3OGwim6C1QIU/oVO/D2fjZsWpD
	 TcRe2YifoKv/m8eOHQTCFK/z2i8lKmyNDDCk4Sli1TZoAHSoE5KoBrOLq7+XCsVXz1
	 EfXj+ug+eDU8yFCG2eYzsehWNziqgGF21wGmz/7gqSQyjFsCBKtpLd4+rJ2i0CuXKf
	 MD4Ju7T0ibl80dFQtwoFNPUrZiKEClouXgcVc00uLBUjQo7zX8H6rZJBItriwRwnFS
	 E/9G6Ubrzf0yDYhzEE5X0EyGxA+5KoHGqiYbtXlsP3IZGh8B1Bhnm6bibXy1CSRQOB
	 NkAAgT1NrfItA==
Received: from mailhost.synopsys.com (eudc-mailhost1.synopsys.com [10.213.161.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 7DD9F401AC;
	Fri, 18 Dec 2026 07:11:34 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.13.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id 0F0DFC172E;
	Fri, 18 Dec 2026 07:11:29 +0000 (UTC)
X-SNPS-Relay: synopsys.com
From: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
To: Mark Brown <broonie@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>, linux-spi@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Siddhant Kumar <Siddhant.Kumar@synopsys.com>,
        Nelson.Costa@synopsys.com, Jose.Abreu@synopsys.com,
        Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Subject: [PATCH v4 2/5] spi: dw-g2: Add support for Synopsys DWC SSI v2.02a controller
Date: Fri, 18 Dec 2026 12:40:44 +0530
Message-ID: <20261218071053.127477-3-prakriti@synopsys.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218071053.127477-1-prakriti@synopsys.com>
References: <20261218071053.127477-1-prakriti@synopsys.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: no4-oCgc_EfSOvXJPMk2TqrOK2PlJciB
X-Proofpoint-GUID: no4-oCgc_EfSOvXJPMk2TqrOK2PlJciB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX1oRRb1mu0ubC
 fJX9SqXhldMTgv6akU2G27DnbhemOnrQB+ocIyaPlmLLT/Ze9sp/k2RVHQt25/iXmJRvdvcIWtz
 lV/Oe6ZAeMl+XA4Ucfll7Kq/VAqY9JM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX3Xh5ETfGfBsm
 eRaIp4VK8Ol8D9VQWFOHyWn10QkYIjpZdhVo7SZr5I288i1wB6QU9E81Kz+WSqIocts/wjZvTr+
 2JUvrf+9RHKDYEcIyxQuqWlOdyvAsLArCfTIKBUsKvCSv/OnOfHBPiFQ4bh1CVBz/8snV8qWGf8
 beVQZacLZosftT31uou+6y9Z2FXAOzUTbmbQGO67pqECIBdn9qm+klz+TI/gd1cCkjTDzh0Om1K
 cZJhxquOuQn6PkodxfHmz1BBs/ER5Bm2sDVUSCVmCRAyxdWFOutAdU8mfVpDHxgdoCqTRr2fWFb
 Vc2gv6WI0AfcsMSNPJacGYfByNmxl/c16YWl6dHyK4flGHgAS+sy49uLy6X2MSpL6+XjjxI0Ah0
 K6S6ErI6KaPpEy/xn4s1fvgg+89Ip80FA8+ACZpMLa5C1zD7YJrcuUiFCK3mCmym6+vmGfM4xD7
 ypJ2iDzW5WUqg0dpd8A==
X-Authority-Analysis: v=2.4 cv=XIOl2ghE c=1 sm=1 tr=0 ts=6b24dca8 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=-4-sGo8i1FcW4KD7_GeR:22
 a=jIQo8A4GAAAA:8 a=vI_ruqk2KOse5T-hoQAA:9 a=gfkNQcWexCNBcFfg:21
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 suspectscore=0 adultscore=0
 clxscore=1015 impostorscore=0 spamscore=0 bulkscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 malwarescore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612180028

Introduce a platform driver for the Synopsys DesignWare (DWC) SSI Gen2
(v2.02a) MMIO SPI controller. This driver provides register access helpers,
interrupt-driven transfer_one() support for standard SPI devices, and
implements spi-mem command-only and short register (TR) operations.

It enables standard and extended SPI and spi-mem functionality on modern
platforms, allowing connection to SPI flash and other devices.

A native chip select is asserted by the controller for one transfer and
released when it ends, so messages that need chip select held from one
transfer to the next are rejected. Such devices can use cs-gpios; the
transfer is then started on a spare native line. spi-mem ops on a GPIO
chip select go through transfer_one() and are limited to 1-1-1 SDR.

CPOL and CPHA are honoured on all paths. A baud divider of 1 is only
used in SPI mode 0.

Signed-off-by: Prakriti Sharma <prakriti@synopsys.com>
Signed-off-by: Siddhant Kumar <sidkumar@synopsys.com>
---
 MAINTAINERS                  |    1 +
 drivers/spi/Kconfig          |   22 +
 drivers/spi/Makefile         |    3 +
 drivers/spi/spi-dw-g2-core.c | 1068 ++++++++++++++++++++++++++++++++++
 drivers/spi/spi-dw-g2-mmio.c |  159 +++++
 drivers/spi/spi-dw-g2.h      |  372 ++++++++++++
 6 files changed, 1625 insertions(+)
 create mode 100644 drivers/spi/spi-dw-g2-core.c
 create mode 100644 drivers/spi/spi-dw-g2-mmio.c
 create mode 100644 drivers/spi/spi-dw-g2.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 661b5e63c742..1b041ea7279f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27309,6 +27309,7 @@ M:	Prakriti Sharma <prakriti@synopsys.com>
 M:	Siddhant Kumar <sidkumar@synopsys.com>
 S:	Maintained
 F:	Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
+F:	drivers/spi/spi-dw-g2*
 
 SYNOPSYS HSDK RESET CONTROLLER DRIVER
 M:	Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>
diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
index a7b343d124a9..194b052790fd 100644
--- a/drivers/spi/Kconfig
+++ b/drivers/spi/Kconfig
@@ -394,6 +394,28 @@ config SPI_DW_MMIO
 
 endif
 
+config SPI_DW_SSI_G2
+	tristate "Synopsys Designware SSI Gen2 controller"
+	depends on HAS_IOMEM
+	depends on SPI_MEM
+	help
+	  Synopsys DesignWare SSI Gen2 is a SPI controller that supports
+	  standard, dual, quad, and octal SPI modes. It provides high
+	  performance SPI communication using the spi-mem interface.
+	  Enable this option if you have a device with a DW SSI Gen2
+	  controller and want to access SPI flash memories.
+
+config SPI_DW_SSI_G2_MMIO
+	tristate "Memory-mapped io interface driver for DW SSI Gen2 core"
+	depends on HAS_IOMEM
+	depends on SPI_DW_SSI_G2
+	help
+	  Memory-mapped I/O interface driver for the Synopsys DesignWare
+	  SSI Gen2 SPI controller. Enable this for platforms that access
+	  the controller registers via memory-mapped I/O. This is the
+	  most common access method for SoC-integrated instances of the
+	  DW SSI Gen2 controller.
+
 config SPI_DLN2
 	tristate "Diolan DLN-2 USB SPI adapter"
 	depends on MFD_DLN2
diff --git a/drivers/spi/Makefile b/drivers/spi/Makefile
index b6ab37271555..f9c86827ebc2 100644
--- a/drivers/spi/Makefile
+++ b/drivers/spi/Makefile
@@ -57,6 +57,9 @@ spi-dw-y				:= spi-dw-core.o
 spi-dw-$(CONFIG_SPI_DW_DMA)		+= spi-dw-dma.o
 obj-$(CONFIG_SPI_DW_MMIO)		+= spi-dw-mmio.o
 obj-$(CONFIG_SPI_DW_PCI)		+= spi-dw-pci.o
+obj-$(CONFIG_SPI_DW_SSI_G2)		+= spi-dw-g2.o
+spi-dw-g2-y				:= spi-dw-g2-core.o
+obj-$(CONFIG_SPI_DW_SSI_G2_MMIO)     	+= spi-dw-g2-mmio.o
 obj-$(CONFIG_SPI_EP93XX)		+= spi-ep93xx.o
 obj-$(CONFIG_SPI_FALCON)		+= spi-falcon.o
 obj-$(CONFIG_SPI_FSI)			+= spi-fsi.o
diff --git a/drivers/spi/spi-dw-g2-core.c b/drivers/spi/spi-dw-g2-core.c
new file mode 100644
index 000000000000..9e195d92ad9d
--- /dev/null
+++ b/drivers/spi/spi-dw-g2-core.c
@@ -0,0 +1,1068 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+
+#include <linux/ktime.h>
+#include <linux/module.h>
+#include <linux/kernel.h>
+#include <linux/platform_device.h>
+#include <linux/of.h>
+#include <linux/delay.h>
+#include <linux/iopoll.h>
+#include <linux/bitfield.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+
+#include "spi-dw-g2.h"
+
+/* Register block and native line used for @spi */
+static u8 dw_spi_g2_hw_cs(struct spi_device *spi)
+{
+	if (spi_get_csgpiod(spi, 0))
+		return spi->controller->unused_native_cs;
+	return spi_get_chipselect(spi, 0);
+}
+
+static bool dw_spi_g2_mode0(struct spi_device *spi)
+{
+	return !(spi->mode & (SPI_CPOL | SPI_CPHA));
+}
+
+/**
+ * dw_spi_g2_baudr - Compute the BAUDR value for a target SCLK rate
+ * @dws: Driver state
+ * @speed: Target SPI clock frequency in Hz
+ *
+ * BAUDR is an even divisor of ssi_clk, except for 1 (passthrough).
+ *
+ * Return: BAUDR value, clamped to the hardware maximum
+ */
+static u32 dw_spi_g2_baudr(struct dw_spi_g2 *dws, u32 speed)
+{
+	u32 div;
+
+	if (!speed)
+		return DW_SPI_G2_MAX_BAUDR;
+
+	div = DIV_ROUND_UP(dws->clk_rate, speed);
+	if (div <= 1)
+		return 1;
+
+	return min(round_up(div, 2), DW_SPI_G2_MAX_BAUDR);
+}
+
+/**
+ * dw_spi_g2_op_freq - Choose the SPI clock frequency for a given op
+ * @dws: Driver state
+ * @op: SPI memory operation
+ *
+ * Prefer op->max_freq. If unset, fall back to the target device's
+ * spi-max-frequency and clamp to that cap.
+ *
+ * Return: Frequency in Hz to program into BAUDR.
+ */
+static u32 dw_spi_g2_op_freq(struct dw_spi_g2 *dws,
+			     const struct spi_mem_op *op)
+{
+	u32 f = op->max_freq;
+	u32 cap = dws->curr_spi ? dws->curr_spi->max_speed_hz : 0;
+
+	if (!f) {
+		if (cap)
+			f = cap;
+		else if (dws->max_freq)
+			f = dws->max_freq;
+	}
+
+	if (cap && f > cap)
+		f = cap;
+
+	return f;
+}
+
+/**
+ * dw_spi_g2_program_baudr - Program per-CS BAUDR for a given target freq
+ * @dws: Driver state
+ * @freq: Target SPI clock frequency in Hz
+ * @step: Smallest legal divider for the frame format, which every
+ *	programmed divider must also be a multiple of:
+ *	DW_SPI_G2_BAUDR_STEP_ANY for Dual/Quad/Octal SDR transfers,
+ *	DW_SPI_G2_BAUDR_STEP_STD for standard SPI with INST_L = ADDR_L = 0
+ *	(a divider of 1 is not allowed there), and
+ *	DW_SPI_G2_BAUDR_STEP_DDR for DDR transfers. A divider of 1 is
+ *	also only allowed in SPI mode 0, so STEP_ANY falls back to STEP_STD
+ *	for other modes.
+ *
+ * Must be called with SSI disabled. If @freq is 0, fall back to the
+ * device or controller maximum. No-op if no valid frequency is available
+ * or the active CS is out of range.
+ */
+static void dw_spi_g2_program_baudr(struct dw_spi_g2 *dws, u32 freq, u32 step)
+{
+	u32 baud;
+
+	if (dws->cs >= DW_SPI_G2_MAX_CS)
+		return;
+
+	if (!freq) {
+		if (dws->curr_spi && dws->curr_spi->max_speed_hz)
+			freq = dws->curr_spi->max_speed_hz;
+		else
+			freq = dws->max_freq;
+	}
+	if (!freq)
+		return;
+
+	/* A divider of 1 requires SPI mode 0 */
+	if (step == DW_SPI_G2_BAUDR_STEP_ANY && !dw_spi_g2_mode0(dws->curr_spi))
+		step = DW_SPI_G2_BAUDR_STEP_STD;
+
+	baud = dw_spi_g2_baudr(dws, freq);
+	if (step > 1) {
+		baud = max(round_up(baud, step), step);
+		if (baud > DW_SPI_G2_MAX_BAUDR)
+			baud = round_down(DW_SPI_G2_MAX_BAUDR, step);
+	}
+
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_BAUDR(dws->cs), baud);
+}
+
+/* rx-sample-delay-ns in ssi_clk cycles, clamped to the RSD field */
+static u8 dw_spi_g2_rx_sample_dly(struct dw_spi_g2 *dws,
+				  struct spi_device *spi)
+{
+	u64 cycles = DIV_ROUND_CLOSEST_ULL((u64)spi->rx_sample_delay_ns *
+					   dws->clk_rate, NSEC_PER_SEC);
+
+	return min_t(u64, cycles, U8_MAX);
+}
+
+static void dw_spi_g2_update_rx_sample_dly(struct dw_spi_g2 *dws, u8 cs,
+					   u8 dly)
+{
+	if (dws->cur_rx_sample_dly[cs] == dly)
+		return;
+
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_RX_SAMPLE_DELAY(cs), dly);
+	dws->cur_rx_sample_dly[cs] = dly;
+}
+
+/**
+ * dw_spi_g2_setup - Configure baud rate for a specific SPI device
+ * @spi: SPI device being configured
+ *
+ * Called when a SPI device is added or its parameters change. Calculates
+ * and programs the baud rate divider for the device's requested speed.
+ *
+ * The baud rate register (BAUDR) uses an even divisor:
+ *   actual_speed = ssi_clk / BAUDR
+ *   BAUDR = 1 is a special case (passthrough, no division)
+ *   BAUDR must be even for values > 1
+ *
+ * Per-CS registers are written with the CS register block disabled
+ * (DEDICATED_CS_EN bit cleared) to ensure the write takes effect.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+static int dw_spi_g2_setup(struct spi_device *spi)
+{
+	struct dw_spi_g2 *dws = spi_controller_get_devdata(spi->controller);
+	bool native = !spi_get_csgpiod(spi, 0);
+	u32 baud, speed, min_speed;
+
+	/* The native chip select lines are active low */
+	if (native && (spi->mode & SPI_CS_HIGH)) {
+		dev_err(&spi->dev, "native chip select cannot be active high\n");
+		return -EINVAL;
+	}
+
+	dws->cs = dw_spi_g2_hw_cs(spi);
+	if (dws->cs >= DW_SPI_G2_MAX_CS)
+		return -EINVAL;
+
+	/*
+	 * Calculate minimum achievable speed: slowest speed occurs at
+	 * maximum baud divisor (clk_rate / MAX_BAUDR).
+	 */
+	min_speed = DIV_ROUND_UP(dws->clk_rate, DW_SPI_G2_MAX_BAUDR);
+
+	/* Determine target speed (capped at controller maximum) */
+	speed = spi->max_speed_hz;
+	if (!speed || speed > dws->max_freq)
+		speed = dws->max_freq;
+
+	/*
+	 * Clamp speed to achievable range. If requested speed is below
+	 * hardware minimum, clamp to min_speed
+	 */
+	if (speed < min_speed) {
+		dev_warn_once(&spi->dev,
+			      "speed %u Hz below minimum %u Hz, clamping\n",
+			      speed, min_speed);
+		speed = min_speed;
+	}
+
+	baud = max(dw_spi_g2_baudr(dws, speed), DW_SPI_G2_BAUDR_STEP_STD);
+
+	/* Write baud rate to per-CS register (with CS block disabled) */
+	dw_spi_g2_enable(dws, false);
+	dw_spi_g2_target_disable(dws, dws->cs);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_BAUDR(dws->cs), baud);
+
+	/*
+	 * Devices on a GPIO chip select share the spare native register
+	 * block and only use transfer_one(), which programs it per transfer.
+	 */
+	if (native) {
+		dws->rx_sample_dly[dws->cs] = dw_spi_g2_rx_sample_dly(dws, spi);
+		dw_spi_g2_update_rx_sample_dly(dws, dws->cs,
+					       dws->rx_sample_dly[dws->cs]);
+	}
+
+	dev_dbg(&spi->dev, "setup: CS=%u mode=%u speed=%u baud=%u\n",
+		dws->cs, spi->mode, speed, baud);
+
+	return 0;
+}
+
+/**
+ * dw_spi_g2_build_ctrlr0 - Build CTRLR0 register value
+ * @dws: Driver state
+ * @tmod: Transfer mode (TR=0, TO=1, RO=2, EEPROM=3)
+ * @frf: Frame format (Standard=0, Dual=1, Quad=2, Octal=3)
+ *
+ * Frames are always 8 bits (ctlr->bits_per_word_mask). The clock mode
+ * comes from the current device.
+ *
+ * Return: Constructed CTRLR0 register value
+ */
+static u32 dw_spi_g2_build_ctrlr0(struct dw_spi_g2 *dws, u8 tmod, u8 frf)
+{
+	u32 ctrlr0;
+
+	ctrlr0 = FIELD_PREP(DW_SPI_G2_CTRLR0_DFS_MASK,
+			    DW_SPI_G2_DFS_ENCODE(DW_SPI_G2_DFS_8BIT + 1));
+	ctrlr0 |= FIELD_PREP(DW_SPI_G2_CTRLR0_TMOD_MASK, tmod);
+	ctrlr0 |= FIELD_PREP(DW_SPI_G2_CTRLR0_FRF_MASK, frf);
+	if (dws->curr_spi->mode & SPI_CPOL)
+		ctrlr0 |= DW_SPI_G2_CTRLR0_SCPOL;
+	if (dws->curr_spi->mode & SPI_CPHA)
+		ctrlr0 |= DW_SPI_G2_CTRLR0_SCPHA;
+
+	return ctrlr0;
+}
+
+static void dw_spi_g2_controller_reset(struct dw_spi_g2 *dws)
+{
+	int drain = 0;
+
+	dw_spi_g2_enable(dws, false);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_SER, 0);
+	/* Per-CS registers only accept writes with the target disabled */
+	dw_spi_g2_target_disable(dws, dws->cs);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_IMR, 0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_ICR, DW_SPI_G2_ICR_ALL);
+	dws->irq_xfer = false;
+
+	/* Drain any stale RX data left from previous transfers */
+	while (dw_spi_g2_readl(dws->regs, DW_SPI_G2_RXFLR) > 0 &&
+	       drain < dws->fifo_len) {
+		(void)dw_spi_g2_readl(dws->regs, DW_SPI_G2_DR0);
+		drain++;
+	}
+
+	dw_spi_g2_update_rx_sample_dly(dws, dws->cs,
+				       dws->rx_sample_dly[dws->cs]);
+}
+
+/**
+ * dw_spi_g2_op_is_std_spi - True if @op is single-line SDR SPI
+ * @op: SPI memory operation
+ *
+ * reg_op() / cmd_only() program FRF_STANDARD and SPI_CTRLR0=0, so they
+ * must not claim Dual/Quad/Octal or DTR operations.
+ */
+static bool dw_spi_g2_op_is_std_spi(const struct spi_mem_op *op)
+{
+	if (op->cmd.dtr || op->addr.dtr || op->dummy.dtr || op->data.dtr)
+		return false;
+	if (op->cmd.buswidth > 1)
+		return false;
+	if (op->addr.nbytes && op->addr.buswidth > 1)
+		return false;
+	if (op->dummy.nbytes && op->dummy.buswidth > 1)
+		return false;
+	/* dirmap templates carry data.nbytes == 0, so key off the direction */
+	if (op->data.dir != SPI_MEM_NO_DATA && op->data.buswidth > 1)
+		return false;
+
+	return true;
+}
+
+/**
+ * dw_spi_g2_is_reg_op - Check if operation fits in TR (transmit-receive) mode
+ * @dws: Driver state (provides runtime fifo_len)
+ * @op: SPI memory operation
+ *
+ * Routes short standard-SPI ops through TR/TO FIFO mode when the total
+ * size fits the FIFO. Multi-wire / DTR ops must use the enhanced RO/TO
+ * paths so they are not mis-executed as 1-1-1.
+ *
+ * Limit is min(fifo_len, compile-time buffer size) to stay within both
+ * the hardware FIFO and the stack-allocated buffers in reg_op().
+ */
+static inline bool dw_spi_g2_is_reg_op(struct dw_spi_g2 *dws,
+				       const struct spi_mem_op *op)
+{
+	u32 total = op->cmd.nbytes + op->addr.nbytes +
+		    op->dummy.nbytes + op->data.nbytes;
+	u32 limit = min_t(u32, dws->fifo_len, DW_SPI_G2_REG_OP_BUF_SIZE);
+
+	return dw_spi_g2_op_is_std_spi(op) &&
+	       op->data.nbytes > 0 && total <= limit;
+}
+
+/**
+ * dw_spi_g2_xfer_timeout_us - Timeout for clocking a number of bytes
+ * @dws: Driver state
+ * @len: Number of bytes on the bus
+ *
+ * Twice the single-line bus time at the BAUDR programmed for the active
+ * chip select, plus a fixed slack for FIFO and scheduling latency.
+ *
+ * Return: Timeout in microseconds
+ */
+static u64 dw_spi_g2_xfer_timeout_us(struct dw_spi_g2 *dws, u32 len)
+{
+	u32 baud = dw_spi_g2_readl(dws->regs, DW_SPI_G2_BAUDR(dws->cs)) & 0xFFFF;
+	u32 hz = dws->clk_rate / max(baud, 1U);
+	u64 us;
+
+	if (!hz)
+		return DW_SPI_G2_TIMEOUT_US;
+
+	us = DIV_ROUND_UP_ULL((u64)len * BITS_PER_BYTE * USEC_PER_SEC, hz);
+
+	return 2 * us + DW_SPI_G2_XFER_SLACK_US;
+}
+
+/**
+ * dw_spi_g2_wait_idle - Wait until the TX FIFO has drained and the bus is idle
+ * @dws: Driver state
+ *
+ * Polling only !BUSY can return before the slave-enable write reaches ssi_clk
+ * domain and the queued frames start shifting out, so also wait for TFE.
+ * At most one FIFO fill is ever queued, so the timeout covers clocking
+ * fifo_len bytes at the programmed bus speed.
+ * A FIFO fill drains in microseconds, so poll every 1 us; a coarser
+ * interval would dominate the latency of short register ops.
+ *
+ * Return: 0 on success, -ETIMEDOUT on timeout
+ */
+static int dw_spi_g2_wait_idle(struct dw_spi_g2 *dws)
+{
+	u32 sr;
+
+	return readl_poll_timeout(dws->regs + DW_SPI_G2_SR, sr,
+				  (sr & DW_SPI_G2_SR_TFE) &&
+				  !(sr & DW_SPI_G2_SR_BUSY),
+				  1, dw_spi_g2_xfer_timeout_us(dws, dws->fifo_len));
+}
+
+/**
+ * dw_spi_g2_xfer_fifo - Polled FIFO transfer
+ * @dws: Driver state
+ * @tx_buf: TX buffer, or NULL to send zeros
+ * @tx_len: Number of bytes to transmit
+ * @rx_buf: RX buffer, or NULL to discard received bytes
+ * @rx_len: Number of bytes to receive
+ *
+ * Services the TX and RX FIFOs together so a full-duplex (TMOD=TR)
+ * transfer of any length works. When both directions are active, the
+ * number of frames in flight is bounded by the FIFO depth so the RX FIFO
+ * cannot overflow. The whole transfer has a single deadline derived from
+ * its length and the programmed bus speed.
+ *
+ * Return: 0 on success, -ETIMEDOUT on timeout
+ */
+static int dw_spi_g2_xfer_fifo(struct dw_spi_g2 *dws,
+			       const u8 *tx_buf, u32 tx_len,
+			       u8 *rx_buf, u32 rx_len)
+{
+	u32 tx_sent = 0;
+	u32 rx_got = 0;
+	ktime_t deadline;
+	u32 sr;
+
+	deadline = ktime_add_us(ktime_get(),
+				dw_spi_g2_xfer_timeout_us(dws,
+							  max(tx_len, rx_len)));
+
+	while (tx_sent < tx_len || rx_got < rx_len) {
+		sr = dw_spi_g2_readl(dws->regs, DW_SPI_G2_SR);
+
+		if (rx_got < rx_len && (sr & DW_SPI_G2_SR_RFNE)) {
+			u8 val = dw_spi_g2_readl(dws->regs, DW_SPI_G2_DR0);
+
+			if (rx_buf)
+				rx_buf[rx_got] = val;
+			rx_got++;
+			continue;
+		}
+
+		if (tx_sent < tx_len && (sr & DW_SPI_G2_SR_TFNF) &&
+		    (rx_got == rx_len || tx_sent - rx_got < dws->fifo_len)) {
+			dw_spi_g2_writel(dws->regs, DW_SPI_G2_DR0,
+					 tx_buf ? tx_buf[tx_sent] : 0);
+			tx_sent++;
+			continue;
+		}
+
+		if (ktime_after(ktime_get(), deadline)) {
+			dev_err(dws->dev,
+				"FIFO timeout: tx %u/%u rx %u/%u SR=0x%08x\n",
+				tx_sent, tx_len, rx_got, rx_len, sr);
+			return -ETIMEDOUT;
+		}
+		/*
+		 * Once all TX bytes are queued, preemption can no longer
+		 * underflow the TX FIFO, and at most fifo_len frames are in
+		 * flight, so the RX FIFO cannot overflow either.
+		 */
+		if (tx_sent == tx_len)
+			cond_resched();
+		else
+			cpu_relax();
+	}
+
+	return dw_spi_g2_wait_idle(dws);
+}
+
+static u32 dw_spi_g2_irq_rx_max(struct dw_spi_g2 *dws)
+{
+	u32 rxflr = dw_spi_g2_readl(dws->regs, DW_SPI_G2_RXFLR);
+
+	return min(rxflr, dws->irq_rx_rem);
+}
+
+static u32 dw_spi_g2_irq_tx_max(struct dw_spi_g2 *dws)
+{
+	u32 txflr = dws->fifo_len - dw_spi_g2_readl(dws->regs, DW_SPI_G2_TXFLR);
+
+	return min(txflr, dws->irq_tx_rem);
+}
+
+static void dw_spi_g2_irq_reader(struct dw_spi_g2 *dws)
+{
+	u32 max = dw_spi_g2_irq_rx_max(dws);
+
+	while (max--) {
+		u32 idx = dws->irq_len - dws->irq_rx_rem;
+		u8 val = dw_spi_g2_readl(dws->regs, DW_SPI_G2_DR0);
+
+		if (dws->irq_rx)
+			dws->irq_rx[idx] = val;
+		dws->irq_rx_rem--;
+	}
+}
+
+static void dw_spi_g2_irq_writer(struct dw_spi_g2 *dws)
+{
+	u32 max = dw_spi_g2_irq_tx_max(dws);
+
+	while (max--) {
+		u32 tx_sent = dws->irq_len - dws->irq_tx_rem;
+		u32 rx_got = dws->irq_len - dws->irq_rx_rem;
+
+		if (dws->irq_rx_rem &&
+		    tx_sent - rx_got >= dws->fifo_len)
+			break;
+
+		dw_spi_g2_writel(dws->regs, DW_SPI_G2_DR0,
+				 dws->irq_tx ?
+				 dws->irq_tx[dws->irq_len - dws->irq_tx_rem] : 0);
+		dws->irq_tx_rem--;
+	}
+}
+
+static void dw_spi_g2_irq_finalize(struct dw_spi_g2 *dws, int status)
+{
+	struct spi_controller *ctlr = dws->ctlr;
+
+	dws->irq_xfer = false;
+	dw_spi_g2_mask_intr(dws, DW_SPI_G2_IMR_XFER_ERR);
+	dw_spi_g2_transfer_end(dws);
+
+	if (status && ctlr->cur_msg)
+		ctlr->cur_msg->status = status;
+
+	spi_finalize_current_transfer(ctlr);
+}
+
+static void dw_spi_g2_irq_xfer_setup(struct dw_spi_g2 *dws)
+{
+	u32 level;
+
+	level = min_t(u32, dws->fifo_len / 2, dws->irq_len);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_TXFTLR, level);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_RXFTLR, level ? level - 1 : 0);
+}
+
+/**
+ * dw_spi_g2_fill_tx_buf - Serialize command/address/data into TX buffer
+ * @buf: Destination buffer
+ * @op: SPI memory operation
+ * @include_data: true to include data bytes, false for command+address only
+ *
+ * Builds a byte stream from a spi_mem_op structure:
+ *   [opcode bytes MSB..LSB] [address bytes MSB..LSB] [data bytes (optional)].
+ *
+ * Return: Total number of bytes written to buf
+ */
+static u32 dw_spi_g2_fill_tx_buf(u8 *buf, const struct spi_mem_op *op,
+				 bool include_data)
+{
+	u32 pos = 0;
+
+	/* Serialize multi-byte opcode (MSB first) */
+	for (u32 i = 0; i < op->cmd.nbytes; i++)
+		buf[pos++] =
+		    (op->cmd.opcode >> (8 * (op->cmd.nbytes - 1 - i))) & 0xff;
+
+	/* Serialize address (MSB first) */
+	for (u32 i = 0; i < op->addr.nbytes; i++)
+		buf[pos++] =
+		    (op->addr.val >> (8 * (op->addr.nbytes - 1 - i))) & 0xff;
+
+	/* Optionally append data bytes for write operations */
+	if (include_data && op->data.nbytes && op->data.dir == SPI_MEM_DATA_OUT) {
+		memcpy(&buf[pos], op->data.buf.out, op->data.nbytes);
+		pos += op->data.nbytes;
+	}
+
+	return pos;
+}
+
+/**
+ * dw_spi_g2_cmd_only_setup - Configure controller for command-only operation
+ * @dws: Driver state
+ * @op: SPI memory operation
+ *
+ * Configures TMOD=TO (transmit-only), standard SPI mode.
+ */
+static void dw_spi_g2_cmd_only_setup(struct dw_spi_g2 *dws,
+				     const struct spi_mem_op *op)
+{
+	u32 ctrlr0 = dw_spi_g2_build_ctrlr0(dws, DW_SPI_G2_CTRLR0_TMOD_TO,
+					    DW_SPI_G2_FRF_STANDARD);
+
+	dw_spi_g2_controller_reset(dws);
+
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR0(dws->cs), ctrlr0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR1(dws->cs), 0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_SPI_CTRLR0(dws->cs), 0);
+	dw_spi_g2_program_baudr(dws, dw_spi_g2_op_freq(dws, op),
+				DW_SPI_G2_BAUDR_STEP_STD);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_TXFTLR, 0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_RXFTLR, 0);
+}
+
+/**
+ * dw_spi_g2_cmd_only - Execute command-only operation
+ * @dws: Driver state
+ * @op: SPI memory operation
+ *
+ * Sends a command with optional address but no data payload.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+static int dw_spi_g2_cmd_only(struct dw_spi_g2 *dws,
+			      const struct spi_mem_op *op)
+{
+	u8 buf[16];
+	u32 len;
+	u32 i;
+	int ret;
+
+	dev_dbg(dws->dev, "cmd_only: cmd=0x%02x addr=0x%llx\n",
+		op->cmd.opcode, op->addr.val);
+
+	dw_spi_g2_cmd_only_setup(dws, op);
+
+	len = dw_spi_g2_fill_tx_buf(buf, op, false);
+
+	dw_spi_g2_target_enable(dws, dws->cs);
+	dw_spi_g2_enable(dws, true);
+
+	for (i = 0; i < len; i++)
+		dw_spi_g2_writel(dws->regs, DW_SPI_G2_DR0, buf[i]);
+
+	dw_spi_g2_cs_assert(dws, dws->cs);
+	ret = dw_spi_g2_wait_idle(dws);
+
+	dw_spi_g2_transfer_end(dws);
+	dw_spi_g2_controller_reset(dws);
+
+	return ret;
+}
+
+static void dw_spi_g2_reg_op_setup(struct dw_spi_g2 *dws,
+				   const struct spi_mem_op *op)
+{
+	u8 tmod;
+	u32 ctrlr0;
+
+	dw_spi_g2_controller_reset(dws);
+
+	if (op->data.dir == SPI_MEM_DATA_IN) {
+		tmod = DW_SPI_G2_CTRLR0_TMOD_TR;
+		dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR1(dws->cs), 0);
+	} else {
+		tmod = DW_SPI_G2_CTRLR0_TMOD_TO;
+		dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR1(dws->cs), 0);
+	}
+
+	ctrlr0 = dw_spi_g2_build_ctrlr0(dws, tmod, DW_SPI_G2_FRF_STANDARD);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR0(dws->cs), ctrlr0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_SPI_CTRLR0(dws->cs), 0);
+	dw_spi_g2_program_baudr(dws, dw_spi_g2_op_freq(dws, op),
+				DW_SPI_G2_BAUDR_STEP_STD);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_TXFTLR, 0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_RXFTLR, 0);
+}
+
+static int dw_spi_g2_reg_op(struct dw_spi_g2 *dws, const struct spi_mem_op *op)
+{
+	u8 buf[DW_SPI_G2_REG_OP_BUF_SIZE];
+	u32 len = 0;
+	u32 echo_bytes;
+	u32 i;
+	int ret;
+
+	if (op->cmd.nbytes + op->addr.nbytes + op->dummy.nbytes +
+	    op->data.nbytes > sizeof(buf)) {
+		dev_err(dws->dev, "reg_op transfer too large: cmd=%u addr=%u dummy=%u data=%u\n",
+			op->cmd.nbytes, op->addr.nbytes, op->dummy.nbytes,
+			op->data.nbytes);
+		return -EINVAL;
+	}
+
+	dev_dbg(dws->dev, "reg_op: cmd=0x%02x dir=%d data_len=%u\n",
+		op->cmd.opcode, op->data.dir, op->data.nbytes);
+
+	/*
+	 * Standard-SPI byte stream only (gated by is_reg_op). Use
+	 * fill_tx_buf() so multi-byte opcodes are not truncated.
+	 */
+	if (op->data.dir == SPI_MEM_DATA_OUT) {
+		if (!op->data.buf.out) {
+			dev_err(dws->dev, "TX buffer is NULL\n");
+			return -EINVAL;
+		}
+		len = dw_spi_g2_fill_tx_buf(buf, op, false);
+		if (op->dummy.nbytes) {
+			memset(&buf[len], 0x00, op->dummy.nbytes);
+			len += op->dummy.nbytes;
+		}
+		memcpy(&buf[len], op->data.buf.out, op->data.nbytes);
+		len += op->data.nbytes;
+	} else {
+		if (!op->data.buf.in) {
+			dev_err(dws->dev, "RX buffer is NULL\n");
+			return -EINVAL;
+		}
+		len = dw_spi_g2_fill_tx_buf(buf, op, false);
+		memset(&buf[len], 0x00, op->dummy.nbytes + op->data.nbytes);
+		len += op->dummy.nbytes + op->data.nbytes;
+	}
+
+	echo_bytes = op->cmd.nbytes + op->addr.nbytes + op->dummy.nbytes;
+
+	dw_spi_g2_reg_op_setup(dws, op);
+
+	dw_spi_g2_target_enable(dws, dws->cs);
+	dw_spi_g2_enable(dws, true);
+
+	/* dw_spi_g2_is_reg_op() guarantees the whole stream fits the FIFO */
+	for (i = 0; i < len; i++)
+		dw_spi_g2_writel(dws->regs, DW_SPI_G2_DR0, buf[i]);
+
+	dw_spi_g2_cs_assert(dws, dws->cs);
+
+	if (op->data.dir == SPI_MEM_DATA_IN) {
+		/* TMOD=TR returns one byte per byte sent */
+		ret = dw_spi_g2_xfer_fifo(dws, NULL, 0, buf, len);
+		if (!ret)
+			memcpy(op->data.buf.in, &buf[echo_bytes],
+			       op->data.nbytes);
+	} else {
+		ret = dw_spi_g2_wait_idle(dws);
+	}
+
+	dw_spi_g2_transfer_end(dws);
+	dw_spi_g2_controller_reset(dws);
+
+	return ret;
+}
+
+static bool dw_spi_g2_supports_mem_ops(struct spi_mem *mem,
+				       const struct spi_mem_op *op)
+{
+	/*
+	 * With a GPIO chip select spi-mem sends the op as a regular message,
+	 * and transfer_one() only drives a single line.
+	 */
+	if (spi_get_csgpiod(mem->spi, 0))
+		return dw_spi_g2_op_is_std_spi(op) &&
+		       spi_mem_default_supports_op(mem, op);
+
+	return spi_mem_default_supports_op(mem, op);
+}
+
+/*
+ * Controller capabilities advertised to the spi-mem core:
+ *   - .per_op_freq: BAUDR is reprogrammed at the start of every op, so
+ *     op->max_freq may differ from mem->spi->max_speed_hz.
+ *   - .no_cs_assertion: without clock stretching, the native chip select
+ *     de-asserts as soon as the TX FIFO drains, so CS cannot be held
+ *     across FIFO-sized chunks.
+ */
+static const struct spi_controller_mem_caps dw_spi_g2_mem_caps = {
+	.per_op_freq = true,
+	.no_cs_assertion = true,
+};
+
+static int dw_spi_g2_adjust_mem_op_size(struct spi_mem *mem,
+					struct spi_mem_op *op)
+{
+	struct dw_spi_g2 *dws = spi_controller_get_devdata(mem->spi->controller);
+	u32 limit = DW_G2_MAX_CHUNK;
+
+	/*
+	 * Standard-SPI ops are sent by reg_op() as one TR/TO FIFO stream:
+	 * cmd + addr + dummy + data must fit the FIFO in a single fill.
+	 */
+	if (dw_spi_g2_op_is_std_spi(op)) {
+		u32 hdr = op->cmd.nbytes + op->addr.nbytes + op->dummy.nbytes;
+		u32 fifo = min_t(u32, dws->fifo_len, DW_SPI_G2_REG_OP_BUF_SIZE);
+
+		if (hdr >= fifo)
+			return -EINVAL;
+		limit = fifo - hdr;
+	}
+
+	if (op->data.nbytes)
+		op->data.nbytes = min_t(u32, op->data.nbytes, limit);
+
+	return 0;
+}
+
+static int dw_spi_g2_exec_mem_op(struct spi_mem *mem,
+				 const struct spi_mem_op *op)
+{
+	struct spi_device *spi = mem->spi;
+	struct dw_spi_g2 *dws = spi_controller_get_devdata(spi->controller);
+
+	if (op->data.nbytes > DW_G2_MAX_CHUNK) {
+		dev_err(dws->dev, "data length %u exceeds maximum %u\n",
+			op->data.nbytes, DW_G2_MAX_CHUNK);
+		return -EINVAL;
+	}
+
+	dws->cs = spi_get_chipselect(spi, 0);
+	dws->curr_spi = spi;
+
+	if (op->data.dir == SPI_MEM_NO_DATA) {
+		if (!dw_spi_g2_op_is_std_spi(op))
+			return -EOPNOTSUPP;
+		return dw_spi_g2_cmd_only(dws, op);
+	}
+
+	if (dw_spi_g2_is_reg_op(dws, op))
+		return dw_spi_g2_reg_op(dws, op);
+
+	return -EOPNOTSUPP;
+}
+
+static const struct spi_controller_mem_ops dw_spi_g2_mem_ops = {
+	.supports_op = dw_spi_g2_supports_mem_ops,
+	.adjust_op_size = dw_spi_g2_adjust_mem_op_size,
+	.exec_op = dw_spi_g2_exec_mem_op,
+};
+
+static u32 dw_spi_g2_detect_fifo_len(struct dw_spi_g2 *dws)
+{
+	u32 fifo;
+
+	for (fifo = 1; fifo < DW_SPI_G2_FIFO_LEN; fifo++) {
+		dw_spi_g2_writel(dws->regs, DW_SPI_G2_TXFTLR, fifo);
+		if (dw_spi_g2_readl(dws->regs, DW_SPI_G2_TXFTLR) != fifo)
+			break;
+	}
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_TXFTLR, 0);
+
+	return (fifo == 1) ? DW_SPI_G2_FIFO_LEN : fifo;
+}
+
+/**
+ * dw_spi_g2_prepare_message - Reject messages the native CS cannot frame
+ * @ctlr: SPI controller
+ * @msg: Message about to be transferred
+ *
+ * A native chip select is asserted by the controller for one transfer and
+ * released when the transfer ends, so it cannot stay asserted from one
+ * transfer to the next or after the message. GPIO chip selects are driven
+ * by the SPI core and have no such limit.
+ *
+ * Return: 0 if the message can be sent, -EOPNOTSUPP otherwise
+ */
+static int dw_spi_g2_prepare_message(struct spi_controller *ctlr,
+				     struct spi_message *msg)
+{
+	struct spi_transfer *xfer;
+
+	if (spi_get_csgpiod(msg->spi, 0))
+		return 0;
+
+	list_for_each_entry(xfer, &msg->transfers, transfer_list) {
+		bool last = list_is_last(&xfer->transfer_list, &msg->transfers);
+
+		/* cs_change inverts "keep CS asserted" on the last transfer */
+		if (last == xfer->cs_change) {
+			dev_err_ratelimited(&msg->spi->dev,
+					    "native chip select cannot stay asserted between transfers, use cs-gpios\n");
+			return -EOPNOTSUPP;
+		}
+	}
+
+	return 0;
+}
+
+/**
+ * dw_spi_g2_transfer_one - Execute one transfer for a regular SPI device
+ * @ctlr: SPI controller
+ * @spi: SPI device
+ * @xfer: Transfer to execute
+ *
+ * IRQ-driven full-duplex (TMOD=TR) transfer in standard SPI mode, following
+ * the DesignWare Gen1 pattern (TXEI/RXFI, return 1, finalize from IRQ).
+ * spi-mem and indirect/XIP paths continue to use polled FIFO I/O.
+ *
+ * Return: 1 if the transfer is in progress, 0 if @xfer->len is zero,
+ * or a negative error code on setup failure
+ */
+static int dw_spi_g2_transfer_one(struct spi_controller *ctlr,
+				  struct spi_device *spi,
+				  struct spi_transfer *xfer)
+{
+	struct dw_spi_g2 *dws = spi_controller_get_devdata(ctlr);
+	unsigned long flags;
+	u32 ctrlr0;
+
+	if (!xfer->len)
+		return 0;
+
+	/* Regular transfers always use the standard (single-line) format */
+	if ((xfer->tx_buf && xfer->tx_nbits > SPI_NBITS_SINGLE) ||
+	    (xfer->rx_buf && xfer->rx_nbits > SPI_NBITS_SINGLE))
+		return -EOPNOTSUPP;
+
+	dws->cs = dw_spi_g2_hw_cs(spi);
+	dws->curr_spi = spi;
+
+	dws->irq_tx = xfer->tx_buf;
+	dws->irq_rx = xfer->rx_buf;
+	dws->irq_len = xfer->len;
+	dws->irq_tx_rem = xfer->len;
+	dws->irq_rx_rem = xfer->len;
+
+	ctrlr0 = dw_spi_g2_build_ctrlr0(dws, DW_SPI_G2_CTRLR0_TMOD_TR,
+					DW_SPI_G2_FRF_STANDARD);
+
+	dw_spi_g2_enable(dws, false);
+	dw_spi_g2_target_disable(dws, dws->cs);
+	dw_spi_g2_mask_intr(dws, DW_SPI_G2_IMR_XFER_ERR);
+	/* Drop error status latched by an earlier aborted transfer */
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_ICR, DW_SPI_G2_ICR_ALL);
+
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR0(dws->cs), ctrlr0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR1(dws->cs), 0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_SPI_CTRLR0(dws->cs), 0);
+	/* BAUDR=1 is not allowed for standard SPI without INST_L/ADDR_L */
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_BAUDR(dws->cs),
+			 max(dw_spi_g2_baudr(dws, xfer->speed_hz),
+			     DW_SPI_G2_BAUDR_STEP_STD));
+	dw_spi_g2_update_rx_sample_dly(dws, dws->cs,
+				       dw_spi_g2_rx_sample_dly(dws, spi));
+	dw_spi_g2_target_enable(dws, dws->cs);
+
+	/*
+	 * Shifting starts once the slave enable register selects the
+	 * target. Prime the FIFO and unmask the IRQs without being
+	 * interrupted or preempted, otherwise the FIFO can drain early and
+	 * end the transfer. The target is selected last, after its register
+	 * block is enabled, so the first frame is not clocked out of an
+	 * empty FIFO.
+	 */
+	spin_lock_irqsave(&dws->irq_lock, flags);
+	dw_spi_g2_enable(dws, true);
+
+	dws->irq_xfer = true;
+
+	dw_spi_g2_irq_xfer_setup(dws);
+	dw_spi_g2_irq_writer(dws);
+	dw_spi_g2_cs_assert(dws, dws->cs);
+	if (dws->irq_tx_rem)
+		dw_spi_g2_umask_intr(dws, DW_SPI_G2_IMR_XFER_ERR);
+	else
+		dw_spi_g2_umask_intr(dws, DW_SPI_G2_IMR_XFER_ERR &
+				     ~DW_SPI_G2_ISR_TXEI);
+	spin_unlock_irqrestore(&dws->irq_lock, flags);
+
+	return 1;
+}
+
+/**
+ * dw_spi_g2_handle_err - Abort an in-flight transfer_one() transfer
+ * @ctlr: SPI controller
+ * @msg: Message that failed or timed out
+ *
+ * Masks the transfer interrupts and disables the controller so the IRQ
+ * handler no longer touches the caller's buffers.
+ */
+static void dw_spi_g2_handle_err(struct spi_controller *ctlr,
+				 struct spi_message *msg)
+{
+	struct dw_spi_g2 *dws = spi_controller_get_devdata(ctlr);
+	unsigned long flags;
+
+	spin_lock_irqsave(&dws->irq_lock, flags);
+	dws->irq_xfer = false;
+	dw_spi_g2_mask_intr(dws, DW_SPI_G2_IMR_XFER_ERR);
+	dw_spi_g2_transfer_end(dws);
+	spin_unlock_irqrestore(&dws->irq_lock, flags);
+}
+
+static irqreturn_t dw_spi_g2_irq_handle(struct dw_spi_g2 *dws)
+{
+	u32 isr, icr = 0;
+
+	isr = dw_spi_g2_readl(dws->regs, DW_SPI_G2_ISR);
+	/*
+	 * With per-source lines, rxf and txe fire together and the CPU that
+	 * wins irq_lock services both, so the other one finds ISR clear.
+	 */
+	if (!isr)
+		return dws->multi_irq ? IRQ_HANDLED : IRQ_NONE;
+
+	if (isr & DW_SPI_G2_ISR_FIFO_ERR) {
+		if (dws->irq_xfer) {
+			icr = isr & DW_SPI_G2_ISR_FIFO_ERR;
+			dev_err_ratelimited(dws->dev,
+					    "FIFO error during transfer: ISR=0x%x\n",
+					    isr);
+			dw_spi_g2_writel(dws->regs, DW_SPI_G2_ICR, icr);
+			dw_spi_g2_irq_finalize(dws, -EIO);
+			return IRQ_HANDLED;
+		}
+
+		icr = isr & DW_SPI_G2_ISR_FIFO_ERR;
+		dev_warn_ratelimited(dws->dev,
+				     "FIFO error interrupt: ISR=0x%x\n", isr);
+		dw_spi_g2_writel(dws->regs, DW_SPI_G2_ICR, icr);
+		return IRQ_HANDLED;
+	}
+
+	if (!dws->irq_xfer)
+		return IRQ_NONE;
+
+	dw_spi_g2_irq_reader(dws);
+	if (!dws->irq_rx_rem) {
+		dw_spi_g2_irq_finalize(dws, 0);
+		return IRQ_HANDLED;
+	}
+
+	if (dws->irq_rx_rem <= dw_spi_g2_readl(dws->regs, DW_SPI_G2_RXFTLR))
+		dw_spi_g2_writel(dws->regs, DW_SPI_G2_RXFTLR, dws->irq_rx_rem - 1);
+
+	if (isr & DW_SPI_G2_ISR_TXEI) {
+		dw_spi_g2_irq_writer(dws);
+		if (!dws->irq_tx_rem)
+			dw_spi_g2_mask_intr(dws, DW_SPI_G2_ISR_TXEI);
+	}
+
+	return IRQ_HANDLED;
+}
+
+/**
+ * dw_spi_g2_irq - SPI controller interrupt handler
+ * @irq: IRQ number
+ * @dev_id: Driver state
+ *
+ * Services TXEI/RXFI while transfer_one() has a message in flight. When
+ * idle, only FIFO overflow/underflow sources are handled. Threshold events
+ * are cleared by FIFO service; error sources are acknowledged via ICR.
+ *
+ * Return: IRQ_HANDLED if an event was serviced, IRQ_NONE otherwise
+ */
+irqreturn_t dw_spi_g2_irq(int irq, void *dev_id)
+{
+	struct dw_spi_g2 *dws = dev_id;
+	irqreturn_t ret;
+
+	spin_lock(&dws->irq_lock);
+	ret = dw_spi_g2_irq_handle(dws);
+	spin_unlock(&dws->irq_lock);
+
+	return ret;
+}
+EXPORT_SYMBOL_NS_GPL(dw_spi_g2_irq, "SPI_DW_G2_CORE");
+
+int dw_spi_g2_init(struct dw_spi_g2 *dws)
+{
+	struct spi_controller *ctlr = dws->ctlr;
+	u8 cs;
+
+	dw_spi_g2_enable(dws, false);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_SER, 0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_DEDICATED_CS_EN, 0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_IMR, 0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_ICR, DW_SPI_G2_ICR_ALL);
+
+	for (cs = 0; cs < DW_SPI_G2_MAX_CS; cs++) {
+		dw_spi_g2_writel(dws->regs, DW_SPI_G2_DDR_DRIVE_EDGE(cs), 1);
+		dw_spi_g2_writel(dws->regs, DW_SPI_G2_RX_SAMPLE_DELAY(cs), 0);
+		dws->cur_rx_sample_dly[cs] = 0;
+	}
+
+	dws->fifo_len = dw_spi_g2_detect_fifo_len(dws);
+	spin_lock_init(&dws->irq_lock);
+
+	if (!dws->max_freq)
+		dws->max_freq = DW_SPI_G2_DEF_MAX_FREQ;
+
+	ctlr->max_speed_hz = dws->max_freq;
+	ctlr->min_speed_hz = DIV_ROUND_UP(dws->clk_rate, DW_SPI_G2_MAX_BAUDR);
+
+	ctlr->mode_bits = SPI_CPOL | SPI_CPHA |
+	    SPI_TX_DUAL | SPI_RX_DUAL |
+	    SPI_TX_QUAD | SPI_RX_QUAD | SPI_TX_OCTAL | SPI_RX_OCTAL;
+
+	ctlr->bits_per_word_mask = SPI_BPW_MASK(8);
+	/* Transfers only start once a native slave select is enabled */
+	ctlr->flags = SPI_CONTROLLER_GPIO_SS;
+	ctlr->use_gpio_descriptors = true;
+
+	ctlr->setup = dw_spi_g2_setup;
+	ctlr->prepare_message = dw_spi_g2_prepare_message;
+	ctlr->transfer_one = dw_spi_g2_transfer_one;
+	ctlr->handle_err = dw_spi_g2_handle_err;
+	ctlr->mem_ops = &dw_spi_g2_mem_ops;
+	ctlr->mem_caps = &dw_spi_g2_mem_caps;
+
+	dev_dbg(dws->dev, "fifo=%u max_freq=%u\n", dws->fifo_len, dws->max_freq);
+
+	return 0;
+}
+EXPORT_SYMBOL_NS_GPL(dw_spi_g2_init, "SPI_DW_G2_CORE");
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("DesignWare SPI Gen2 SSI Controller");
diff --git a/drivers/spi/spi-dw-g2-mmio.c b/drivers/spi/spi-dw-g2-mmio.c
new file mode 100644
index 000000000000..a851088fc3c5
--- /dev/null
+++ b/drivers/spi/spi-dw-g2-mmio.c
@@ -0,0 +1,159 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+
+#include <linux/clk.h>
+#include <linux/interrupt.h>
+#include <linux/kstrtox.h>
+#include <linux/module.h>
+#include <linux/mod_devicetable.h>
+#include <linux/mutex.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/reset.h>
+#include <linux/sysfs.h>
+
+#include "spi-dw-g2.h"
+
+struct dw_spi_g2_mmio {
+	struct dw_spi_g2	dws;
+	struct clk		*clk;
+	struct clk		*bus_clk;
+	struct reset_control	*rstc;
+};
+
+static int dw_spi_g2_mmio_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct dw_spi_g2_mmio *dwsmmio;
+	struct dw_spi_g2 *dws;
+	struct spi_controller *ctlr;
+	u32 num_cs = DW_SPI_G2_MAX_CS;
+	int irq, i;
+	int ret;
+
+	ctlr = devm_spi_alloc_host(dev, sizeof(*dwsmmio));
+	if (!ctlr)
+		return -ENOMEM;
+
+	platform_set_drvdata(pdev, ctlr);
+
+	dwsmmio = spi_controller_get_devdata(ctlr);
+	dws = &dwsmmio->dws;
+
+	dws->dev = dev;
+	dws->ctlr = ctlr;
+
+	/* MMIO */
+	dws->regs = devm_platform_ioremap_resource_byname(pdev, "ssi_base");
+	if (IS_ERR(dws->regs))
+		return PTR_ERR(dws->regs);
+
+	/* clocks */
+	dwsmmio->clk = devm_clk_get_enabled(dev, "ssi");
+	if (IS_ERR(dwsmmio->clk))
+		return dev_err_probe(dev, PTR_ERR(dwsmmio->clk),
+				     "failed to get ssi clock\n");
+
+	dwsmmio->bus_clk = devm_clk_get_enabled(dev, "bus");
+	if (IS_ERR(dwsmmio->bus_clk))
+		return dev_err_probe(dev, PTR_ERR(dwsmmio->bus_clk),
+				     "failed to get bus clock\n");
+
+	dws->clk_rate = clk_get_rate(dwsmmio->clk);
+	if (!dws->clk_rate)
+		return dev_err_probe(dev, -EINVAL, "ssi clock rate is 0\n");
+	dev_dbg(dev, "SSI clock rate = %u Hz\n", dws->clk_rate);
+
+	/* Reset control (shared: multiple IPs may use same reset line) */
+	dwsmmio->rstc = devm_reset_control_get_optional_shared_deasserted(dev, NULL);
+	if (IS_ERR(dwsmmio->rstc))
+		return PTR_ERR(dwsmmio->rstc);
+
+	device_property_read_u32(dev, "num-cs", &num_cs);
+	if (num_cs < 1 || num_cs > DW_SPI_G2_MAX_CS)
+		return dev_err_probe(dev, -EINVAL, "invalid num-cs %u (1..%u)\n",
+				     num_cs, DW_SPI_G2_MAX_CS);
+	/* num-cs counts native lines; the core adds any cs-gpios */
+	ctlr->num_chipselect = num_cs;
+	ctlr->max_native_cs = num_cs;
+
+	/*
+	 * Latch the static controller identity once. VERSION_ID and
+	 * HW_CAPABILITIES are read-only and never change at runtime.
+	 */
+	dws->version_id = dw_spi_g2_readl(dws->regs, DW_SPI_G2_VERSION_ID);
+	dws->hw_caps = dw_spi_g2_readl(dws->regs, DW_SPI_G2_HW_CAPABILITIES);
+
+	dev_dbg(dws->dev, "VERSION_ID = 0x%08x\n", dws->version_id);
+	dev_dbg(dws->dev, "HW_CAPS = 0x%08x\n", dws->hw_caps);
+
+	dws->max_freq = dws->clk_rate;
+
+	/* SPI Controller Setup */
+	ctlr->dev.of_node = pdev->dev.of_node;
+
+	spi_controller_set_devdata(ctlr, dws);
+
+	/* core init */
+	ret = dw_spi_g2_init(dws);
+	if (ret)
+		return ret;
+
+	/*
+	 * Either the combined interrupt, or the four per-source lines
+	 * (rxf, txe, txaf, wsf). The handler always decodes ISR centrally.
+	 */
+	irq = platform_get_irq_byname_optional(pdev, "combined");
+	if (irq < 0 && irq != -ENXIO)
+		return dev_err_probe(dev, irq, "failed to get IRQ combined\n");
+
+	if (irq >= 0) {
+		ret = devm_request_irq(dev, irq, dw_spi_g2_irq, 0,
+				       dev_name(dev), dws);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to request IRQ combined\n");
+	} else {
+		static const char * const irq_names[] = {
+			"rxf", "txe", "txaf", "wsf",
+		};
+
+		dws->multi_irq = true;
+		for (i = 0; i < ARRAY_SIZE(irq_names); i++) {
+			irq = platform_get_irq_byname(pdev, irq_names[i]);
+			if (irq < 0)
+				return dev_err_probe(dev, irq,
+						     "failed to get IRQ %s\n",
+						     irq_names[i]);
+
+			ret = devm_request_irq(dev, irq, dw_spi_g2_irq, 0,
+					       dev_name(dev), dws);
+			if (ret)
+				return dev_err_probe(dev, ret,
+						     "failed to request IRQ %s\n",
+						     irq_names[i]);
+		}
+	}
+
+	return devm_spi_register_controller(dev, ctlr);
+}
+
+static const struct of_device_id dw_spi_g2_of_match[] = {
+	{ .compatible = "snps,dwc-ssi-2.02a" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, dw_spi_g2_of_match);
+
+static struct platform_driver dw_spi_g2_mmio_driver = {
+	.probe  = dw_spi_g2_mmio_probe,
+	.driver = {
+		.name = "dw-spi-g2-mmio",
+		.of_match_table = dw_spi_g2_of_match,
+	},
+};
+
+module_platform_driver(dw_spi_g2_mmio_driver);
+
+MODULE_IMPORT_NS("SPI_DW_G2_CORE");
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("DesignWare SSI G2 MMIO driver");
diff --git a/drivers/spi/spi-dw-g2.h b/drivers/spi/spi-dw-g2.h
new file mode 100644
index 000000000000..1b8cc9ad5a0e
--- /dev/null
+++ b/drivers/spi/spi-dw-g2.h
@@ -0,0 +1,372 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
+
+#ifndef _SPI_DW_G2_H
+#define _SPI_DW_G2_H
+
+#include <linux/spi/spi.h>
+#include <linux/bits.h>
+#include <linux/types.h>
+#include <linux/io.h>
+#include <linux/device.h>
+#include <linux/irqreturn.h>
+#include <linux/mutex.h>
+#include <linux/spinlock.h>
+#include <linux/spi/spi-mem.h>
+
+/* Identification */
+#define DW_SPI_G2_REG_MAP_VERSION       0x00
+#define DW_SPI_G2_HW_CAPABILITIES       0x04
+#define DW_SPI_G2_VERSION_ID            0x8C
+
+/* Dedicated CS Offset */
+#define DW_SPI_G2_DEDICATED_CS_BASE             0x1AC
+#define DW_SPI_G2_DEDICATED_CS_STRIDE           0x14
+#define DW_SPI_G2_DEDICATED_CS_EN               0x50
+#define DW_SPI_G2_CS_OFFSET(cs) \
+	(DW_SPI_G2_DEDICATED_CS_BASE + (cs) * DW_SPI_G2_DEDICATED_CS_STRIDE)
+
+/* Dedicated CS Blocks */
+#define DW_SPI_G2_CTRLR0(cs)            (DW_SPI_G2_CS_OFFSET(cs) + 0x04)
+#define DW_SPI_G2_SPI_CTRLR0(cs)        (DW_SPI_G2_CS_OFFSET(cs) + 0x08)
+#define DW_SPI_G2_BAUDR(cs)             (DW_SPI_G2_CS_OFFSET(cs) + 0x0C)
+#define DW_SPI_G2_CTRLR1(cs)            (DW_SPI_G2_CS_OFFSET(cs) + 0x10)
+#define DW_SPI_G2_SPI_CTRLR1(cs)        (DW_SPI_G2_CS_OFFSET(cs) + 0x14)
+
+#define DW_SPI_G2_SSIENR                0x4C
+#define DW_SPI_G2_SER                   0x54
+#define DW_SPI_G2_TXFTLR                0x58
+#define DW_SPI_G2_RXFTLR                0x5c
+#define DW_SPI_G2_TXFLR                 0x60
+#define DW_SPI_G2_RXFLR                 0x64
+#define DW_SPI_G2_SR                    0x6C
+#define DW_SPI_G2_DR0                   0x90
+#define DW_SPI_G2_DR1                   0x94
+#define DW_SPI_G2_DR(i)                 (DW_SPI_G2_DR0 + ((i) * 4))
+#define DW_SPI_G2_IMR                   0x70
+#define DW_SPI_G2_ISR                   0x74
+#define DW_SPI_G2_RISR                  0x78
+#define DW_SPI_G2_ICR                   0x7C
+#define DW_SPI_G2_IDR                   0x88
+
+/* ISR bit masks (interrupt status) */
+#define DW_SPI_G2_ISR_TXEI              BIT(0)  /* TX FIFO Empty */
+#define DW_SPI_G2_ISR_TXOI              BIT(1)  /* TX FIFO Overflow */
+#define DW_SPI_G2_ISR_RXUI              BIT(2)  /* RX FIFO Underflow */
+#define DW_SPI_G2_ISR_RXOI              BIT(3)  /* RX FIFO Overflow */
+#define DW_SPI_G2_ISR_RXFI              BIT(4)  /* RX FIFO Full */
+#define DW_SPI_G2_ISR_MSTI              BIT(5)  /* Multi-Master Error */
+#define DW_SPI_G2_ISR_XRXOI             BIT(6)  /* Extended RX Overflow */
+#define DW_SPI_G2_ISR_TXUI              BIT(7)  /* TX FIFO Underflow */
+#define DW_SPI_G2_ISR_FIFO_ERR		(DW_SPI_G2_ISR_TXOI | DW_SPI_G2_ISR_RXUI | \
+					 DW_SPI_G2_ISR_RXOI | DW_SPI_G2_ISR_TXUI)
+#define DW_SPI_G2_IMR_XFER		(DW_SPI_G2_ISR_TXEI | DW_SPI_G2_ISR_RXFI)
+#define DW_SPI_G2_IMR_XFER_ERR		(DW_SPI_G2_IMR_XFER | DW_SPI_G2_ISR_FIFO_ERR)
+
+/* ICR bit masks (write 1 to clear corresponding interrupt) */
+#define DW_SPI_G2_ICR_TXOICR            BIT(1)  /* TX FIFO Overflow Clear */
+#define DW_SPI_G2_ICR_RXUICR            BIT(2)  /* RX FIFO Underflow Clear */
+#define DW_SPI_G2_ICR_RXOICR            BIT(3)  /* RX FIFO Overflow Clear */
+#define DW_SPI_G2_ICR_MSTICR            BIT(5)  /* Multi-Master Clear */
+#define DW_SPI_G2_ICR_XRXOICR           BIT(6)  /* Extended RX Overflow Clear */
+#define DW_SPI_G2_ICR_TXUICR            BIT(7)  /* TX FIFO Underflow Clear */
+#define DW_SPI_G2_ICR_AXIEICR           BIT(8)  /* AXI Error Clear */
+#define DW_SPI_G2_ICR_SPITEICR          BIT(10) /* SPI Transmit Error Clear */
+#define DW_SPI_G2_ICR_DONEICR           BIT(11) /* SSI Done Clear */
+#define DW_SPI_G2_ICR_SPIWSFICR         BIT(13) /* SPI Write Status Fail Clear */
+#define DW_SPI_G2_ICR_ECCCEICR          BIT(15) /* ECC Correctable Error Clear */
+#define DW_SPI_G2_ICR_ECCUCEICR         BIT(16) /* ECC Uncorrectable Error Clear */
+#define DW_SPI_G2_ICR_PVTTICR           BIT(17) /* PVT Tracking Interrupt Clear */
+#define DW_SPI_G2_ICR_ALL		(DW_SPI_G2_ICR_TXOICR | DW_SPI_G2_ICR_RXUICR | \
+					 DW_SPI_G2_ICR_RXOICR | DW_SPI_G2_ICR_MSTICR | \
+					 DW_SPI_G2_ICR_XRXOICR | DW_SPI_G2_ICR_TXUICR | \
+					 DW_SPI_G2_ICR_AXIEICR | DW_SPI_G2_ICR_SPITEICR | \
+					 DW_SPI_G2_ICR_DONEICR | DW_SPI_G2_ICR_SPIWSFICR | \
+					 DW_SPI_G2_ICR_ECCCEICR | DW_SPI_G2_ICR_ECCUCEICR | \
+					 DW_SPI_G2_ICR_PVTTICR)
+
+/*
+ * Per-CS DDR drive edge registers.
+ * Controls which clock edge drives output data in DDR/DTR mode.
+ * CSL offsets: CS0=0x218, CS1=0x21C, CS2=0x220, CS3=0x224 (stride=4).
+ */
+#define DW_SPI_G2_DDR_DRIVE_EDGE_BASE   0x218
+#define DW_SPI_G2_DDR_DRIVE_EDGE(cs)   (DW_SPI_G2_DDR_DRIVE_EDGE_BASE + (cs) * 0x04)
+
+/*
+ * Per-CS RX sample delay registers.
+ * The register at 0x24 is DEDICATED_CS_RX_SAMPLE_DELAY_OFFSET (a pointer
+ * register, resetval = 0x200). The actual per-CS data registers start at
+ * 0x204 with a 4-byte stride.
+ */
+#define DW_SPI_G2_RX_SAMPLE_DLY_BASE    0x204
+#define DW_SPI_G2_RX_SAMPLE_DELAY(cs)  (DW_SPI_G2_RX_SAMPLE_DLY_BASE + (cs) * 0x04)
+
+/* CTRLR0 CLK_LOOP_EN (cleared for RX_SAMPLE_DELAY / RXDS modes) */
+#define DW_SPI_G2_CTRLR0_CLK_LOOP_EN    BIT(18)
+
+/* RX sampling modes (mutually exclusive) */
+
+/* CTRLR0 fields */
+#define DW_SPI_G2_CTRLR0_DFS_MASK     GENMASK(4, 0)
+#define DW_SPI_G2_CTRLR0_FRF_MASK     GENMASK(15, 14)
+#define DW_SPI_G2_CTRLR0_TMOD_MASK    GENMASK(11, 10)
+#define DW_SPI_G2_CTRLR0_SCPHA        BIT(8)
+#define DW_SPI_G2_CTRLR0_SCPOL        BIT(9)
+#define DW_SPI_G2_CTRLR0_SRL          BIT(12)
+
+/* SPI_CTRLR0 fields */
+#define DW_SPI_G2_SPI_CTRLR0_TRANS_TYPE_SHIFT        0
+#define DW_SPI_G2_SPI_CTRLR0_TRANS_TYPE_MASK         GENMASK(1, 0)
+#define DW_SPI_G2_SPI_CTRLR0_ADDR_L_SHIFT            2
+#define DW_SPI_G2_SPI_CTRLR0_ADDR_L_MASK             GENMASK(5, 2)
+#define DW_SPI_G2_SPI_CTRLR0_INST_L_SHIFT            8
+#define DW_SPI_G2_SPI_CTRLR0_INST_L_MASK             GENMASK(9, 8)
+#define DW_SPI_G2_SPI_CTRLR0_WAIT_CYCLE_SHIFT        11
+#define DW_SPI_G2_SPI_CTRLR0_WAIT_CYCLE_MASK         GENMASK(15, 11)
+#define DW_SPI_G2_SPI_CTRLR0_WAIT_CYCLES_MAX         0x1FU
+#define DW_SPI_G2_SPI_CTRLR0_DDR_EN_MASK             BIT(16)
+#define DW_SPI_G2_SPI_CTRLR0_INST_DDR_EN_MASK        BIT(17)
+#define DW_SPI_G2_SPI_CTRLR0_INST_RXDS_EN_MASK       BIT(18)
+
+#define DW_SPI_G2_SPI_CTRLR0_ADDR_L_MAX			0xFU
+#define DW_SPI_G2_SPI_CTRLR0_ADDR_L_BITS_PER_STEP	4U
+#define DW_SPI_G2_ADDR_L_MAX_BITS \
+	((unsigned int)(DW_SPI_G2_SPI_CTRLR0_ADDR_L_MAX * \
+			DW_SPI_G2_SPI_CTRLR0_ADDR_L_BITS_PER_STEP))
+
+/* TMOD values */
+#define DW_SPI_G2_CTRLR0_TMOD_TR		0x0     /* xmit & recv */
+#define DW_SPI_G2_CTRLR0_TMOD_TO		0x1	/* xmit only */
+#define DW_SPI_G2_CTRLR0_TMOD_RO		0x2	/* recv only */
+#define DW_SPI_G2_CTRLR0_TMOD_EEPROMREAD	0x3	/* eeprom read mode */
+
+/* FRF */
+#define DW_SPI_G2_FRF_STANDARD              0x0
+#define DW_SPI_G2_FRF_DUAL                  0x1
+#define DW_SPI_G2_FRF_QUAD                  0x2
+#define DW_SPI_G2_FRF_OCTAL                 0x3
+
+/* Transfer Type */
+#define DW_SPI_G2_TRANS_TYPE_TT0                0x0
+#define DW_SPI_G2_TRANS_TYPE_TT1                0x1
+#define DW_SPI_G2_TRANS_TYPE_TT2                0x2
+#define DW_SPI_G2_TRANS_TYPE_TT3                0x3
+
+/* SR bits */
+#define DW_SPI_G2_SR_BUSY               BIT(0)
+#define DW_SPI_G2_SR_TFNF               BIT(1)
+#define DW_SPI_G2_SR_TFE                BIT(2)
+#define DW_SPI_G2_SR_RFNE               BIT(3)
+#define DW_SPI_G2_SR_RFF                BIT(4)
+#define DW_SPI_G2_SR_WIP                BIT(7)
+
+/* DFS encoding */
+#define DW_SPI_G2_DFS_8BIT              7U
+#define DW_SPI_G2_DFS_16BIT             15U
+#define DW_SPI_G2_DFS_32BIT             31U
+#define DW_SPI_G2_DFS_ENCODE(bits)      ((bits) - 1)
+
+/* INST_L encoding */
+#define DW_SPI_G2_INST_L_0              0x0
+#define DW_SPI_G2_INST_L_4              0x1
+#define DW_SPI_G2_INST_L_8              0x2
+#define DW_SPI_G2_INST_L_16             0x3
+
+static inline u32 dw_spi_g2_inst_len(unsigned int n)
+{
+	switch (n) {
+	case 0:
+		return DW_SPI_G2_INST_L_0;
+	case 1:
+		return DW_SPI_G2_INST_L_8;
+	case 2:
+		return DW_SPI_G2_INST_L_16;
+	default:
+		return DW_SPI_G2_INST_L_8;
+	}
+}
+
+/* ADDR_L encoding */
+#define DW_SPI_G2_ADDR_L_0              0x0
+#define DW_SPI_G2_ADDR_L_4              0x1
+#define DW_SPI_G2_ADDR_L_8              0x2
+#define DW_SPI_G2_ADDR_L_16             0x4
+#define DW_SPI_G2_ADDR_L_24             0x6
+#define DW_SPI_G2_ADDR_L_32             0x8
+
+/*
+ * Map @addr_nbytes to ADDR_L register encoding.
+ *
+ * ADDR_L encoding: Each increment = 4 bits. ADDR_L=n means n×4 bits.
+ *   ADDR_L=0 == 0 bits,  ADDR_L=2 == 8 bits (1 byte),  ADDR_L=4 == 16 bits (2 bytes), etc.
+ *
+ * Formula: ADDR_L = (addr_bits / 4) = (addr_nbytes × 8) / 4 = addr_nbytes × 2
+ *
+ * Note: This function assumes byte-aligned addresses (multiple of 8 bits), which
+ * matches the Linux spi-mem framework's addr.nbytes field. The hardware supports
+ * non-byte-aligned lengths (4, 12, 20 bits, etc.) via other ADDR_L values (1, 3, 5),
+ * but the spi-mem framework does not expose bit-level addressing.
+ *
+ * Caller must ensure addr_nbytes * 8 <= DW_SPI_G2_ADDR_L_MAX_BITS (60 bits).
+ */
+static inline u32 dw_spi_g2_addr_len(unsigned int addr_nbytes)
+{
+	return addr_nbytes ? addr_nbytes * 2U : 0U;
+}
+
+/* Maximum data chunk per spi_mem_op. */
+#define DW_G2_MAX_CHUNK		(64 * 1024U)
+
+/* Timeout in microseconds for polling operations */
+#define DW_SPI_G2_TIMEOUT_US	200000U
+
+/* Slack added to the bus-time based FIFO transfer timeout */
+#define DW_SPI_G2_XFER_SLACK_US	10000U
+
+/* Default max frequency in Hz (100 MHz) */
+#define DW_SPI_G2_DEF_MAX_FREQ	100000000U
+
+/* Default FIFO depth */
+#define DW_SPI_G2_FIFO_LEN	256U
+
+/* Maximum chip selects supported */
+#define DW_SPI_G2_MAX_CS	4U
+
+/*
+ * Maximum baud rate divisor value for BAUDR register.
+ * BAUDR encoding: bit[0]=passthrough_en, bits[15:1]=SCKDV (divisor).
+ * Max SCKDV = 0x7FFF (32767), encoded as BAUDR = 0xFFFE (65534).
+ * Note: divisor must be even (BAUDR >= 2), except BAUDR=1 (passthrough).
+ */
+#define DW_SPI_G2_MAX_BAUDR	65534U
+/* Smallest legal BAUDR per frame format; dividers must be multiples of it */
+#define DW_SPI_G2_BAUDR_STEP_ANY	1U
+#define DW_SPI_G2_BAUDR_STEP_STD	2U
+#define DW_SPI_G2_BAUDR_STEP_DDR	4U
+
+/*
+ * Maximum total transfer size (cmd + addr + dummy + data) for reg_op
+ * (TR mode). Must fit within both the TX and RX FIFOs. Each FIFO has
+ * fifo_len entries (typically 256); we use a compile-time cap here and
+ * check against the runtime fifo_len in is_reg_op().
+ */
+#define DW_SPI_G2_REG_OP_BUF_SIZE	256U
+
+struct dw_spi_g2 {
+	struct device          *dev;
+	struct spi_controller  *ctlr;
+
+	void __iomem           *regs;
+
+	u32                     cs;
+	u32                     fifo_len;
+	/* Static controller identity, read once at probe */
+	u32                     version_id;
+	u32                     hw_caps;
+	u32                     max_freq;
+	u32                     clk_rate;
+
+	struct spi_device       *curr_spi;
+
+	/* Per-CS RX sample delay (in SSI clock cycles) */
+	u8			rx_sample_dly[DW_SPI_G2_MAX_CS];
+	u8			cur_rx_sample_dly[DW_SPI_G2_MAX_CS];
+
+	/*
+	 * IRQ-driven transfer_one() state (spi-mem stays on polled FIFO).
+	 * irq_lock serialises the handler when the SoC wires several
+	 * per-source interrupt lines.
+	 */
+	spinlock_t		irq_lock;
+	const u8		*irq_tx;
+	u8			*irq_rx;
+	u32			irq_len;
+	u32			irq_tx_rem;
+	u32			irq_rx_rem;
+	bool			irq_xfer;
+	bool			multi_irq;
+};
+
+/* Low-level register access */
+/*
+ * Use the barrier-embedding readl()/writel() accessors (not the *_relaxed
+ * variants) so every register access is ordered with respect to normal
+ * memory: writel()'s wmb drains prior stores before the MMIO write and
+ * readl()'s rmb completes the read before subsequent accesses. This
+ * guarantees, for example, that DR0 TX-FIFO fills reach the controller
+ * before the CS-asserting slave-enable write triggers the transfer, without
+ * needing explicit wmb() barriers on the transfer paths.
+ */
+static inline u32 dw_spi_g2_readl(void __iomem *base, u32 off)
+{
+	return readl(base + off);
+}
+
+static inline void dw_spi_g2_writel(void __iomem *base, u32 off, u32 val)
+{
+	writel(val, base + off);
+}
+
+static inline void dw_spi_g2_mask_intr(struct dw_spi_g2 *dws, u32 mask)
+{
+	u32 new_mask = dw_spi_g2_readl(dws->regs, DW_SPI_G2_IMR) & ~mask;
+
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_IMR, new_mask);
+}
+
+static inline void dw_spi_g2_umask_intr(struct dw_spi_g2 *dws, u32 mask)
+{
+	u32 new_mask = dw_spi_g2_readl(dws->regs, DW_SPI_G2_IMR) | mask;
+
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_IMR, new_mask);
+}
+
+/* APIs */
+int dw_spi_g2_init(struct dw_spi_g2 *dws);
+
+irqreturn_t dw_spi_g2_irq(int irq, void *dev_id);
+
+/* Helpers */
+static inline void dw_spi_g2_enable(struct dw_spi_g2 *dws, bool en)
+{
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_SSIENR, en ? 1 : 0);
+}
+
+static inline void dw_spi_g2_target_disable(struct dw_spi_g2 *dws, u32 cs)
+{
+	u32 reg_val = dw_spi_g2_readl(dws->regs, DW_SPI_G2_DEDICATED_CS_EN);
+
+	reg_val &= ~BIT(cs);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_DEDICATED_CS_EN, reg_val);
+}
+
+static inline void dw_spi_g2_target_enable(struct dw_spi_g2 *dws, u32 cs)
+{
+	u32 reg_val = dw_spi_g2_readl(dws->regs, DW_SPI_G2_DEDICATED_CS_EN);
+
+	reg_val |= BIT(cs);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_DEDICATED_CS_EN, reg_val);
+}
+
+static inline void dw_spi_g2_cs_assert(struct dw_spi_g2 *dws, u32 cs)
+{
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_SER, BIT(cs));
+}
+
+static inline void dw_spi_g2_cs_deassert(struct dw_spi_g2 *dws, u32 cs)
+{
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_SER, 0);
+}
+
+/*
+ * Transfer control: disable SSI, deassert CS line, disable CS register block.
+ * Ends the SPI transfer and cleanly releases the bus.
+ */
+static inline void dw_spi_g2_transfer_end(struct dw_spi_g2 *dws)
+{
+	dw_spi_g2_enable(dws, false);
+	dw_spi_g2_cs_deassert(dws, dws->cs);
+	dw_spi_g2_target_disable(dws, dws->cs);
+}
+
+#endif /* __SPI_DW_G2_H__ */
