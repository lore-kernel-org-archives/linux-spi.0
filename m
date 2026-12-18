Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577918;
	b=RZ0Qcy0rSh0Gk7sus9tVdRKms1nwtUOivMhIMpnoPUCtKb7vIkp6C9Wj3SneYzCbw4m9
	 EmiGqeeW2Vx+7DBljWSSan33KAnXebHd8FAh3ARA1FB5k0R5+4cnBIvPk6HNxZZN1qZnR
	 UyMoLTeD3RvAhZKFYWdGlHTyWrytjpQGVQxv/OyH9HKEpqKTFhkSrcV7/XuS0AkrLfux+
	 2wnKDPw0+yhnj3vgLhplUmYBJpFJ+0Zp70KkYoYVOMgfItFAqNUYujzwpmEjqUE9BzApl
	 VLo1g0FMqum0DwpCJM8ewdrNsFRPqFUD6w7aME8sp0oLxNJ7Inojx3+mzPcO5ol6rEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+tMdHFVlJfT92VYxoZaepuFFopduk5JCcFMzrrHDH6Q=;
	b=rQJbxQeahIDqLDR3bpNLbdNrA8sDHc/MAhazmCVf9RfED1dgU96XEZqgbZupNQSBBPJt
	 n/G+4OrzHFMiHTDs2VV0XBJ6IDyrLaMFVRjCIRcqk+SqIHZYIrgXjylwTNSgUYUdNW5Sn
	 6X29qWCg9l3w0n8Re0XODWEJYS3zFPTLW393iURVfXLTEpeKa9Kxy3tmO5Y/NZdrj61fb
	 c9qLTCyP1laQ46FHET6g6+1XgolwHGOzFtcJ9jzBTPoIAS3GzeoaxRJUFXptT4IZSBzn6
	 Fpy1P0uWfsRhGJGnWU2V4iSPwHa1zbsCIBzqoinbmCWjyszEzwAjkKJvXV2QGZ+HRQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=GbdFuvXN;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=ZSyvGk7V;
	arc=none smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC317606A33E;
	Fri, 18 Dec 2026 07:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC317606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=GbdFuvXN;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=ZSyvGk7V
Received: from pps.filterd (m0098571.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3dB0b2025106;
	Thu, 17 Dec 2026 23:11:44 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfptdkimsnps;
	 bh=+tMdHFVlJfT92VYxoZaepuFFopduk5JCcFMzrrHDH6Q=; b=GbdFuvXNbmPP
	YsVX7EQKZyHWSQm1lKIbtWLLlXmkZ71sZ/3Urmwr+y96LymvRe/ajNJ5ueOtd+Hr
	3RIPIcd6wYs+ISMKF7wKzsD71vMZ/RPTjDz7RLsR9lr6xUPkp91glnaL+dycleRo
	3wNsCsYe77BJAhudXBzgGQOBRkYhfUl2SUKMzgMeHB6xfZoqR7S9EcxLioLsyMUP
	4xyjGFqTu3/HNA9095F6oFMAy3O/Wbd1ZWcON6JLDEI8CkeRPTY6tIyy1qR/vZMn
	NxpHJAYsUL5Zs0Qyj3x/nBt9w015I8d+TkUxgWicLQrQ9gYfshuF9kRipuVGeeWj
	QLK8RLJHyQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jmsbbsusn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 23:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797577904; bh=4Rj8ILhuhr96bj52gN+skbXR0tWWZBkQxltt62zy+Rs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ZSyvGk7VKHbYl8HePKgMrGLDv0m5tmfbkuzDqNR4aPnc33uK7brVrkOIfLaZla4iG
	 UMrpdLIzz5dOtSRS1hKuHR5XefbkThVw6AyL+jd1YDwTzVQ0asdiREi+wmIk8mDNPy
	 6eTVF0oZJnqHZXkFuazjXGir/yfe8eaQFlL5RKk05e3HnarMXKL8RrsB29rS4Ws09D
	 VM0chUiX2G9gixGCih1+C6dPy/wHKhaImzmhgl4aWPhmMhIsOEdFmpxk9L6UBkg5gw
	 dQaTmml04WTCVa8RzL6XgpvaZd6xnncJghUZBIOa+UqZbMOTLN1VjWzcbAAZMjv+Mg
	 HkJwofHkcRyYw==
Received: from mailhost.synopsys.com (eudc-mailhost1.synopsys.com [10.213.161.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id BC00440117;
	Fri, 18 Dec 2026 07:11:43 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.13.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id 9FBFCC1755;
	Fri, 18 Dec 2026 07:11:39 +0000 (UTC)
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
Subject: [PATCH v4 5/5] spi: dw-g2: Add support for memory-mapped XIP
Date: Fri, 18 Dec 2026 12:40:47 +0530
Message-ID: <20261218071053.127477-6-prakriti@synopsys.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfXwfihmgU7bNKr
 vvjqj2775gWLMk+RirxPJXPoIdypapdZYkPlZaAo41MO1tLOiEV6lV06VWjW3P4FaKpFpVF+LYJ
 FiQPAKrW7HxtkFHSgebHTYG1jEyo8/Y=
X-Proofpoint-ORIG-GUID: mcXUj7trT6SML1b6b_4vJeEllRShbr3D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX3B1nleDGCeh5
 rXdsK+H9kZW9/H/VDr2cUIYNCKvgFfsdFLsL53riTCgUN2KjUrJ0zNwcno28ZKKpCI9pPPE80nB
 //c2y3UdzQNaarHV2Cd63Jx+hRWXb4fmmLiwGZ1ZBgmJYA4e39ZunoEoROywOZOBuYM0NkdiDSY
 OyF4o9PQBkss6pwprqtx0yq0u1RyIji7eaUeC0xfWOlAMxoxN7CJ4bzKU9YPON15c64nuR0/Gha
 dGvSVTVGYd9F7KeaAQtHJtnsz3llGtUkPBVkuRRtPMIHJboSsEd0J7cfg9EMf7EbDQoumsGu02s
 L5Xf5NNkzgNZnu0Nx1WCx7WeuuopUlxoQqmIXnkfZ2vB8EdLo2c0E4XPtpVdA/e8tFM5VgoY0r1
 5vefsXXlbAO2PvfKYued09ee0QrRmi6Mx3Un9rE/gSdiQQO7fFlI3hvKA+yDvqg9IT2nAt11NAf
 1GuQERDeYGWiqebL0Pg==
X-Authority-Analysis: v=2.4 cv=JoVkP84C c=1 sm=1 tr=0 ts=6b24dcb0 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=xKlp24NoqlmsZ8y70KjX:22
 a=jIQo8A4GAAAA:8 a=6ruHpfVuLgZVnuFR7jMA:9 a=-P_6C6zgGxG6jOxO:21
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: mcXUj7trT6SML1b6b_4vJeEllRShbr3D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 priorityscore=1501 impostorscore=0
 bulkscore=0 adultscore=0 spamscore=0 clxscore=1015 lowpriorityscore=0
 suspectscore=0 malwarescore=0 phishscore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612180028

Add spi-mem direct mapping so flash reads can use the controller XIP
engine through the optional second register window (xip_mem). XIP is
used whenever that window is described; without it, or with XIP
turned off, dirmap reads and writes go through the FIFO paths.
Accesses beyond the XIP window, and reads, are split so that each
access stays inside the window.

Expose xip_mode, xip_continuous_mode and xip_prefetch_mode in sysfs.
Continuous and prefetch modes depend on the attached flash and the
workload, so they default to off. The per-CS XIP state is protected
by a driver lock, and the XIP engine is cleared before any FIFO
transfer so a stale continuous-mode setup cannot leak into it.

Only SPI-NAND program-load writes use the XIP write engine. NOR page
programs always use the FIFO path, as the XIP write engine cannot
issue the Write Enable that each program needs.

Signed-off-by: Prakriti Sharma <prakriti@synopsys.com>
Signed-off-by: Siddhant Kumar <sidkumar@synopsys.com>
---
 .../ABI/testing/sysfs-driver-spi-dw-g2        |  31 +
 MAINTAINERS                                   |   1 +
 drivers/spi/spi-dw-g2-core.c                  | 695 +++++++++++++++++-
 drivers/spi/spi-dw-g2-mmio.c                  | 201 +++++
 drivers/spi/spi-dw-g2.h                       |  75 ++
 5 files changed, 1000 insertions(+), 3 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-spi-dw-g2

diff --git a/Documentation/ABI/testing/sysfs-driver-spi-dw-g2 b/Documentation/ABI/testing/sysfs-driver-spi-dw-g2
new file mode 100644
index 000000000000..198ef2992c8e
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-driver-spi-dw-g2
@@ -0,0 +1,31 @@
+What:		/sys/bus/platform/devices/<dev>/xip_mode
+Date:		December 2026
+KernelVersion:	7.5
+Contact:	Prakriti Sharma <prakriti@synopsys.com>
+Description:	(RW) Selects how spi-mem direct mappings access the flash
+		on a Synopsys DWC SSI v2.02a controller. Only present when
+		the controller has an XIP memory window in Device Tree.
+
+		- 0: indirect FIFO transfers
+		- 1: memory-mapped XIP transfers
+
+		Defaults to 1 when the XIP window is described. Writing 0
+		also clears xip_continuous_mode and xip_prefetch_mode.
+
+What:		/sys/bus/platform/devices/<dev>/xip_continuous_mode
+Date:		December 2026
+KernelVersion:	7.5
+Contact:	Prakriti Sharma <prakriti@synopsys.com>
+Description:	(RW) Enables XIP continuous-transfer mode, where the
+		controller omits the command on sequential reads while chip
+		select stays asserted. The attached flash must support
+		continuous read. Writing 1 fails with -EINVAL unless
+		xip_mode is 1. Defaults to 0.
+
+What:		/sys/bus/platform/devices/<dev>/xip_prefetch_mode
+Date:		December 2026
+KernelVersion:	7.5
+Contact:	Prakriti Sharma <prakriti@synopsys.com>
+Description:	(RW) Enables XIP hardware prefetch of the next line after a
+		completed XIP access. Writing 1 fails with -EINVAL unless
+		xip_mode is 1. Defaults to 0.
diff --git a/MAINTAINERS b/MAINTAINERS
index 1b041ea7279f..213c1a3e9686 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27308,6 +27308,7 @@ SYNOPSYS DESIGNWARE SSI GEN2 SPI DRIVER
 M:	Prakriti Sharma <prakriti@synopsys.com>
 M:	Siddhant Kumar <sidkumar@synopsys.com>
 S:	Maintained
+F:	Documentation/ABI/testing/sysfs-driver-spi-dw-g2
 F:	Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
 F:	drivers/spi/spi-dw-g2*
 
diff --git a/drivers/spi/spi-dw-g2-core.c b/drivers/spi/spi-dw-g2-core.c
index fec19eac22e6..db4ea5c81201 100644
--- a/drivers/spi/spi-dw-g2-core.c
+++ b/drivers/spi/spi-dw-g2-core.c
@@ -240,6 +240,41 @@ static void dw_spi_g2_apply_sampling_fields(u32 *ctrlr0, u32 *spictrlr0,
 	}
 }
 
+/**
+ * dw_spi_g2_set_sampling_mode - Configure RX sampling mode
+ * @dws: Driver state
+ * @cs: Chip select
+ * @mode: Sampling mode to enable
+ *
+ * RX_DELAY uses RX_SAMPLE_DELAY. DATA_STROBE uses the flash DQS/RXDS
+ * input for DTR transfers. Must be called with SSI disabled.
+ */
+static void dw_spi_g2_set_sampling_mode(struct dw_spi_g2 *dws, u8 cs,
+					enum dw_spi_g2_sampling_mode mode)
+{
+	u32 ctrlr0, spictrlr0;
+
+	ctrlr0 = dw_spi_g2_readl(dws->regs, DW_SPI_G2_CTRLR0(cs));
+	spictrlr0 = dw_spi_g2_readl(dws->regs, DW_SPI_G2_SPI_CTRLR0(cs));
+	dw_spi_g2_apply_sampling_fields(&ctrlr0, &spictrlr0, mode);
+
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR0(cs), ctrlr0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_SPI_CTRLR0(cs), spictrlr0);
+}
+
+static void dw_spi_g2_clear_xip_engine(struct dw_spi_g2 *dws, u32 cs)
+{
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_XIP_SER, 0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_XIP_WR_SER, 0);
+	if (cs >= DW_SPI_G2_MAX_CS)
+		return;
+
+	/* Per-CS registers only take writes while the CS block is disabled */
+	dw_spi_g2_target_disable(dws, cs);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_XIP_CTRL(cs), 0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_XIP_WRITE_CTRL(cs), 0);
+}
+
 /**
  * dw_spi_g2_build_ctrlr0 - Build CTRLR0 register value
  * @dws: Driver state
@@ -278,6 +313,7 @@ static void dw_spi_g2_controller_reset(struct dw_spi_g2 *dws)
 	dw_spi_g2_writel(dws->regs, DW_SPI_G2_IMR, 0);
 	dw_spi_g2_writel(dws->regs, DW_SPI_G2_ICR, DW_SPI_G2_ICR_ALL);
 	dws->irq_xfer = false;
+	dw_spi_g2_clear_xip_engine(dws, dws->cs);
 
 	/* Drain any stale RX data left from previous transfers */
 	while (dw_spi_g2_readl(dws->regs, DW_SPI_G2_RXFLR) > 0 &&
@@ -290,6 +326,26 @@ static void dw_spi_g2_controller_reset(struct dw_spi_g2 *dws)
 				       dws->rx_sample_dly[dws->cs]);
 }
 
+/* True if the access fits the XIP window and XIP is enabled */
+static bool dw_spi_g2_dirmap_use_xip(struct dw_spi_g2 *dws,
+				     struct spi_mem_dirmap_desc *desc,
+				     u64 offs, size_t len)
+{
+	u64 start = desc->info.offset + offs;
+
+	return dws->use_xip && dws->xip_mem && start < dws->xip_len &&
+	       len <= dws->xip_len - start;
+}
+
+static int dw_spi_g2_dirmap_check_bounds(struct spi_mem_dirmap_desc *desc,
+					 u64 offs, size_t len)
+{
+	if (offs >= desc->info.length || len > desc->info.length - offs)
+		return -EINVAL;
+
+	return 0;
+}
+
 /**
  * dw_spi_g2_get_frf - Determine frame format from operation bus widths
  * @op: SPI memory operation
@@ -644,6 +700,19 @@ static u32 dw_spi_g2_fill_tx_buf(u8 *buf, const struct spi_mem_op *op,
 	return pos;
 }
 
+/*
+ * spi-mem operations are issued as a single FIFO stream: the native chip
+ * select is de-asserted by the controller as soon as the TX FIFO drains,
+ * so the opcode, address, dummy and data bytes cannot be sent as separate
+ * spi_transfers. Each path below queues the whole stream (or as much as
+ * the FIFO holds) with slave enable cleared, then asserts CS to start the transfer.
+ */
+
+/*
+ * Command-only operations (WREN, WRDI, Chip Erase, Sector Erase, etc.)
+ * TMOD=1 (TX-Only) — Send opcode + optional address, no data phase
+ */
+
 /**
  * dw_spi_g2_cmd_only_setup - Configure controller for command-only operation
  * @dws: Driver state
@@ -843,6 +912,10 @@ static void dw_spi_g2_update_ddr_drive_edge(struct dw_spi_g2 *dws,
 			 (baud <= 2) ? 1 : 0);
 }
 
+/*
+ * Indirect read operations
+ */
+
 /**
  * dw_spi_g2_indirect_read_setup - Configure controller for indirect read
  * @dws: Driver state
@@ -988,6 +1061,11 @@ static int dw_spi_g2_indirect_read(struct dw_spi_g2 *dws,
 	return ret;
 }
 
+/*
+ * Indirect write operations (Page Program)
+ * Uses TMOD=TO (Transmit-Only) mode
+ */
+
 /**
  * dw_spi_g2_indirect_write_setup - Configure controller for indirect write
  * @dws: Driver state
@@ -1091,6 +1169,565 @@ static int dw_spi_g2_indirect_write(struct dw_spi_g2 *dws,
 	return ret;
 }
 
+/*
+ * XIP (direct mapping) support
+ */
+
+static bool dw_spi_g2_supports_mem_ops(struct spi_mem *mem,
+				       const struct spi_mem_op *op);
+
+/**
+ * dw_spi_g2_xip_setup - Configure XIP mode for direct memory access
+ * @dws: Driver state
+ * @op: SPI memory operation template
+ * @is_write: true for write operations, false for read operations
+ *
+ * Configures the XIP registers to enable direct memory-mapped access.
+ * This allows CPU to read/write flash directly via memory bus without
+ * going through the SPI controller's data registers.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+static int dw_spi_g2_xip_setup(struct dw_spi_g2 *dws,
+			       const struct spi_mem_op *op,
+			       bool is_write)
+{
+	bool std = dw_spi_g2_get_frf(op) == DW_SPI_G2_FRF_STANDARD;
+	u32 xip_ctrl = 0;
+	int dummy_cycles;
+	int tt;
+
+	if (!dws->xip_mem) {
+		dev_err(dws->dev, "XIP memory region not mapped\n");
+		return -EINVAL;
+	}
+
+	tt = dw_spi_g2_get_tt(op);
+	if (tt < 0) {
+		dev_err(dws->dev, "Unsupported XIP transfer type\n");
+		return tt;
+	}
+
+	dummy_cycles = dw_spi_g2_dummy_cycles(op);
+	if (dummy_cycles < 0 ||
+	    dummy_cycles > DW_SPI_G2_SPI_CTRLR0_WAIT_CYCLES_MAX)
+		return -EINVAL;
+
+	dw_spi_g2_enable(dws, false);
+	dw_spi_g2_target_disable(dws, dws->cs);
+
+	if (!is_write) {
+		/* Configure XIP read control */
+		xip_ctrl |= FIELD_PREP(DW_SPI_G2_XIP_CTRL_FRF_MASK,
+				       dw_spi_g2_get_frf(op));
+		xip_ctrl |= FIELD_PREP(DW_SPI_G2_XIP_CTRL_TRANS_TYPE_MASK, tt);
+		xip_ctrl |= FIELD_PREP(DW_SPI_G2_XIP_CTRL_ADDR_L_MASK,
+				       dw_spi_g2_addr_len(op->addr.nbytes));
+		xip_ctrl |= FIELD_PREP(DW_SPI_G2_XIP_CTRL_INST_L_MASK,
+				       dw_spi_g2_inst_len(op->cmd.nbytes));
+		xip_ctrl |= FIELD_PREP(DW_SPI_G2_XIP_CTRL_WAIT_CYCLES_MASK,
+				       dummy_cycles);
+		/*
+		 * DFS_HC (Data Frame Size - Hardware Controlled): let the
+		 * XIP engine derive the frame size from the AHB transaction
+		 * width instead of CTRLR0.DFS. With DFS_HC cleared the
+		 * engine uses CTRLR0.DFS (which is 8, since
+		 * ctlr->bits_per_word_mask = SPI_BPW_MASK(8)) and packs
+		 * each AHB beat MSB-byte-first on the wire, which the
+		 * little-endian AXI wrapper stores byte-reversed in memory
+		 * (per-32-bit-word byte-swap on dirmap reads). Mirrors the
+		 * XIP_WR_CTRL_DFS_HC bit already set on the write path.
+		 */
+		xip_ctrl |= DW_SPI_G2_XIP_CTRL_DFS_HC;
+
+		if (op->data.dtr)
+			xip_ctrl |= DW_SPI_G2_XIP_CTRL_DDR_EN;
+		if (op->data.dtr && dws->dqs &&
+		    dw_spi_g2_mode0(dws->curr_spi)) {
+			xip_ctrl |= DW_SPI_G2_XIP_CTRL_RXDS_EN;
+			dw_spi_g2_set_sampling_mode(dws, dws->cs,
+						    DW_SPI_G2_SAMPLING_DATA_STROBE);
+		} else {
+			dw_spi_g2_set_sampling_mode(dws, dws->cs,
+						    DW_SPI_G2_SAMPLING_RX_DELAY);
+		}
+		if (op->cmd.opcode != 0)
+			xip_ctrl |= DW_SPI_G2_XIP_CTRL_INST_EN;
+
+		/*
+		 * Per-op BAUDR: matched ops at op->max_freq, else safe rate.
+		 * XIP reads are receive-only, see indirect_read_setup().
+		 */
+		dw_spi_g2_program_baudr(dws, dw_spi_g2_op_freq(dws, op),
+					op->data.dtr ? DW_SPI_G2_BAUDR_STEP_DDR :
+						       DW_SPI_G2_BAUDR_STEP_STD);
+		dw_spi_g2_update_ddr_drive_edge(dws, op);
+
+		/*
+		 * XIP Performance Optimizations
+		 *
+		 * Continuous Transfer Mode (CONT_XFER_EN):
+		 *   When enabled, the controller omits the command byte on
+		 *   subsequent sequential reads from the same CS.
+		 *
+		 *   Requirements:
+		 *   - Flash must support continuous read mode (e.g., 0xEB Fast
+		 *     Read Quad I/O with mode bits)
+		 *   - Must use consistent command across all accesses
+		 *   - CS must remain asserted between transfers
+		 *
+		 *   The controller automatically re-sends the command when:
+		 *   - CS is de-asserted (chip select change)
+		 *   - Transfer type changes (e.g., switching from quad to single)
+		 *
+		 * Prefetch Mode (PREFETCH_EN):
+		 *   The controller speculatively fetches the next cache line
+		 *   when the current access completes, anticipating sequential
+		 *   reads. This reduces latency for instruction fetches during
+		 *   XIP code execution.
+		 *
+		 *   Best for: Sequential code execution, linear data reads
+		 *
+		 * Both features are disabled by default for maximum flash
+		 * compatibility and are enabled through sysfs when supported.
+		 */
+		if (dws->xip_continuous_mode && op->cmd.opcode != 0) {
+			xip_ctrl |= DW_SPI_G2_XIP_CTRL_CONT_XFER_EN;
+
+			/*
+			 * Program XIP_CNT_TIME_OUT
+			 * In continuous mode, this hclk-cycle timeout deselects
+			 * the target if no AHB request arrives within the
+			 * window. Must be written while SSI is disabled.
+			 */
+			dw_spi_g2_writel(dws->regs, DW_SPI_G2_XIP_CNT_TIME_OUT,
+					 FIELD_PREP(DW_SPI_G2_XIP_XTOC_MASK,
+						    DW_SPI_G2_XIP_XTOC_DEFAULT));
+		}
+
+		if (dws->xip_prefetch_mode)
+			xip_ctrl |= DW_SPI_G2_XIP_CTRL_PREFETCH_EN;
+
+		dw_spi_g2_writel(dws->regs, DW_SPI_G2_XIP_CTRL(dws->cs),
+				 xip_ctrl);
+
+		if (op->cmd.opcode != 0) {
+			dw_spi_g2_writel(dws->regs,
+					 DW_SPI_G2_XIP_INCR_INST(dws->cs),
+					 op->cmd.opcode);
+			dw_spi_g2_writel(dws->regs,
+					 DW_SPI_G2_XIP_WRAP_INST(dws->cs),
+					 op->cmd.opcode);
+		}
+	} else {
+		/* Configure XIP write control */
+		xip_ctrl |= FIELD_PREP(DW_SPI_G2_XIP_WR_CTRL_FRF_MASK,
+				       dw_spi_g2_get_frf(op));
+		xip_ctrl |= FIELD_PREP(DW_SPI_G2_XIP_WR_CTRL_TRANS_TYPE_MASK, tt);
+		xip_ctrl |= FIELD_PREP(DW_SPI_G2_XIP_WR_CTRL_ADDR_L_MASK,
+				       dw_spi_g2_addr_len(op->addr.nbytes));
+		xip_ctrl |= FIELD_PREP(DW_SPI_G2_XIP_WR_CTRL_INST_L_MASK,
+				       dw_spi_g2_inst_len(op->cmd.nbytes));
+		xip_ctrl |= FIELD_PREP(DW_SPI_G2_XIP_WR_CTRL_WAIT_CYCLES_MASK,
+				       dummy_cycles);
+		xip_ctrl |= DW_SPI_G2_XIP_WR_CTRL_DFS_HC;
+
+		/* Writes are never DTR, see dw_spi_g2_supports_mem_ops() */
+		dw_spi_g2_set_sampling_mode(dws, dws->cs,
+					    DW_SPI_G2_SAMPLING_RX_DELAY);
+
+		/* Per-op BAUDR: matched ops at op->max_freq, else safe rate */
+		dw_spi_g2_program_baudr(dws, dw_spi_g2_op_freq(dws, op),
+					std ? DW_SPI_G2_BAUDR_STEP_STD :
+					      DW_SPI_G2_BAUDR_STEP_ANY);
+
+		dw_spi_g2_writel(dws->regs,
+				 DW_SPI_G2_XIP_WRITE_CTRL(dws->cs),
+				 xip_ctrl);
+
+		if (op->cmd.opcode != 0) {
+			dw_spi_g2_writel(dws->regs,
+					 DW_SPI_G2_XIP_WRITE_INCR_INST(dws->cs),
+					 op->cmd.opcode);
+			dw_spi_g2_writel(dws->regs,
+					 DW_SPI_G2_XIP_WRITE_WRAP_INST(dws->cs),
+					 op->cmd.opcode);
+		}
+	}
+
+	dw_spi_g2_target_enable(dws, dws->cs);
+
+	dev_dbg(dws->dev, "xip_setup: %s cmd=0x%02x addr_bytes=%u dummy=%u cs=%u\n",
+		is_write ? "WRITE" : "READ",
+		op->cmd.opcode, op->addr.nbytes, dummy_cycles, dws->cs);
+
+	return 0;
+}
+
+/**
+ * dw_spi_g2_dirmap_create - Create a direct mapping for XIP access
+ * @desc: Direct mapping descriptor
+ *
+ * Sets up XIP mode configuration for the specified operation template.
+ * The actual memory mapping is expected to be set up by the platform driver.
+ *
+ * This configures both CTRLR0 (for data frame size and SPI mode) and the
+ * XIP-specific registers (for command, address, and transfer type).
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+static int dw_spi_g2_dirmap_create(struct spi_mem_dirmap_desc *desc)
+{
+	struct spi_device *spi = desc->mem->spi;
+	struct dw_spi_g2 *dws = spi_controller_get_devdata(spi->controller);
+	const struct spi_mem_op *op = desc->info.op_tmpl;
+	u32 ctrlr0;
+	int ret;
+
+	if (!dws->xip_mem) {
+		dev_dbg(dws->dev, "XIP memory region not available\n");
+		return -EOPNOTSUPP;
+	}
+
+	/* exec_op() is bypassed for GPIO chip selects, so is dirmap */
+	if (spi_get_csgpiod(spi, 0))
+		return -EOPNOTSUPP;
+
+	dws->cs = spi_get_chipselect(spi, 0);
+	dws->curr_spi = spi;
+	dws->dqs = spi_mem_has_dqs(desc->mem);
+
+	if (dws->cs >= DW_SPI_G2_MAX_CS)
+		return -EINVAL;
+
+	if (!dw_spi_g2_supports_mem_ops(desc->mem, op))
+		return -EOPNOTSUPP;
+
+	/*
+	 * A flash larger than the XIP window keeps its direct mapping;
+	 * accesses beyond the window use the FIFO path.
+	 */
+
+	dev_dbg(dws->dev, "dirmap_create: cmd=0x%02x addr_width=%u dir=%s dummy=%u\n",
+		op->cmd.opcode, op->addr.nbytes,
+		op->data.dir == SPI_MEM_DATA_IN ? "READ" : "WRITE",
+		op->dummy.nbytes);
+
+	/*
+	 * Configure CTRLR0 with data frame size and SPI mode settings.
+	 * XIP mode uses these settings for all memory-mapped accesses.
+	 */
+	dw_spi_g2_enable(dws, false);
+	dw_spi_g2_target_disable(dws, dws->cs);
+
+	ctrlr0 = dw_spi_g2_build_ctrlr0(dws, DW_SPI_G2_CTRLR0_TMOD_TR,
+					DW_SPI_G2_FRF_STANDARD);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR0(dws->cs), ctrlr0);
+
+	/* Configure XIP registers for read/write operations */
+	mutex_lock(&dws->xip_lock);
+	ret = dw_spi_g2_xip_setup(dws, op,
+				  op->data.dir == SPI_MEM_DATA_OUT);
+	/*
+	 * xip_setup enables the target (sets BIT(cs) in
+	 * DEDICATED_CS_EN) to program per-CS registers.
+	 * Clean it up so stale bits don't leak into
+	 * cmd_only / reg_op operations on other CS lines.
+	 * dirmap_read/write will re-enable when needed.
+	 */
+	dw_spi_g2_target_disable(dws, dws->cs);
+	mutex_unlock(&dws->xip_lock);
+	return ret;
+}
+
+/**
+ * dw_spi_g2_dirmap_read_fifo - Read one FIFO-sized chunk without XIP
+ * @dws: Driver state
+ * @desc: Direct mapping descriptor
+ * @offs: Offset within the mapped region
+ * @len: Number of bytes requested
+ * @buf: Destination buffer
+ *
+ * spi-mem callers loop on short reads, so only one chunk is transferred
+ * per call to keep the controller locks and the CPU free between chunks.
+ *
+ * Return: Number of bytes read on success, negative error code on failure
+ */
+static ssize_t dw_spi_g2_dirmap_read_fifo(struct dw_spi_g2 *dws,
+					  struct spi_mem_dirmap_desc *desc,
+					  u64 offs, size_t len, void *buf)
+{
+	struct spi_mem_op op = *desc->info.op_tmpl;
+	unsigned int dummy_shift = 0;
+	int ret;
+
+	op.data.buf.in = buf;
+
+	/*
+	 * Standard SPI has no enhanced RO framing: send the chunk as one TR
+	 * FIFO stream through reg_op().
+	 */
+	if (dw_spi_g2_op_is_std_spi(&op)) {
+		u32 hdr = op.cmd.nbytes + op.addr.nbytes + op.dummy.nbytes;
+		u32 fifo = min_t(u32, dws->fifo_len, DW_SPI_G2_REG_OP_BUF_SIZE);
+
+		if (hdr >= fifo)
+			return -EOPNOTSUPP;
+
+		len = min_t(size_t, len, fifo - hdr);
+		op.addr.val = desc->info.offset + offs;
+		op.data.nbytes = len;
+
+		ret = dw_spi_g2_reg_op(dws, &op);
+		return ret ? ret : (ssize_t)len;
+	}
+
+	/*
+	 * Fold dummy bytes into the address field when RO mode is used
+	 * without the XIP engine. Plain RO with WAIT_CYCLES > 0 can
+	 * leave the RX FIFO empty; XIP uses WAIT_CYCLES normally.
+	 * Only fold when the result still fits the 32-bit address
+	 * entry and uses the address width; otherwise keep the dummy
+	 * phase as WAIT_CYCLES, as exec_op() does. The folded bytes go
+	 * out as zeros during cycles where the flash is still receiving
+	 * (it only drives the bus after the last dummy cycle), and zero
+	 * mode bits do not enter continuous read mode.
+	 */
+	if (op.dummy.nbytes &&
+	    op.addr.nbytes + op.dummy.nbytes <= 4 &&
+	    op.dummy.buswidth == op.addr.buswidth &&
+	    op.dummy.dtr == op.addr.dtr) {
+		dummy_shift = op.dummy.nbytes * 8;
+		op.addr.nbytes += op.dummy.nbytes;
+		op.dummy.nbytes = 0;
+	}
+
+	len = min_t(size_t, len, dws->fifo_len);
+	op.addr.val = (u64)(desc->info.offset + offs) << dummy_shift;
+	op.data.nbytes = len;
+
+	ret = dw_spi_g2_indirect_read(dws, &op);
+	return ret ? ret : (ssize_t)len;
+}
+
+/**
+ * dw_spi_g2_dirmap_read_xip - Read through the XIP window
+ * @dws: Driver state
+ * @desc: Direct mapping descriptor
+ * @offs: Offset within the mapped region
+ * @len: Number of bytes requested
+ * @buf: Destination buffer
+ *
+ * The XIP engine turns each AHB read into a (cmd + addr + dummy + data)
+ * SPI transaction. At most DW_G2_MAX_CHUNK bytes are copied per call.
+ *
+ * Return: Number of bytes read on success, negative error code on failure
+ */
+static ssize_t dw_spi_g2_dirmap_read_xip(struct dw_spi_g2 *dws,
+					 struct spi_mem_dirmap_desc *desc,
+					 u64 offs, size_t len, void *buf)
+{
+	u8 __iomem *src;
+	u32 ctrlr0;
+	int ret;
+
+	len = min_t(size_t, len, DW_G2_MAX_CHUNK);
+
+	/*
+	 * Restore full XIP register state. An indirect transfer (from a
+	 * prior mode switch) may have left CTRLR0 in TMOD_RO/TO and
+	 * SPI_CTRLR0 with non-XIP framing, which corrupts XIP accesses.
+	 */
+	dw_spi_g2_enable(dws, false);
+	dw_spi_g2_target_disable(dws, dws->cs);
+	ctrlr0 = dw_spi_g2_build_ctrlr0(dws, DW_SPI_G2_CTRLR0_TMOD_TR,
+					DW_SPI_G2_FRF_STANDARD);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR0(dws->cs), ctrlr0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_SPI_CTRLR0(dws->cs), 0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR1(dws->cs), 0);
+	ret = dw_spi_g2_xip_setup(dws, desc->info.op_tmpl, false);
+	if (ret)
+		return ret;
+
+	src = (u8 __iomem *)dws->xip_mem + desc->info.offset + offs;
+
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_XIP_SER, BIT(dws->cs));
+	dw_spi_g2_enable(dws, true);
+
+	memcpy_fromio(buf, src, len);
+
+	/*
+	 * Let a prefetch or continuous-mode cycle finish, then disable the
+	 * controller before deselecting XIP.
+	 */
+	ret = dw_spi_g2_wait_idle(dws);
+	dw_spi_g2_enable(dws, false);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_XIP_SER, 0);
+	dw_spi_g2_target_disable(dws, dws->cs);
+
+	return ret ? ret : (ssize_t)len;
+}
+
+/**
+ * dw_spi_g2_dirmap_read - Direct mapping read from flash
+ * @desc: Direct mapping descriptor
+ * @offs: Offset within the mapped region
+ * @len: Number of bytes to read
+ * @buf: Destination buffer
+ *
+ * Uses the XIP window when XIP is enabled and the access fits it,
+ * otherwise the FIFO path.
+ *
+ * Return: Number of bytes read on success, negative error code on failure
+ */
+static ssize_t dw_spi_g2_dirmap_read(struct spi_mem_dirmap_desc *desc,
+				     u64 offs, size_t len, void *buf)
+{
+	struct spi_device *spi = desc->mem->spi;
+	struct dw_spi_g2 *dws = spi_controller_get_devdata(spi->controller);
+	ssize_t ret;
+
+	if (dw_spi_g2_dirmap_check_bounds(desc, offs, len))
+		return -EINVAL;
+
+	dws->cs = spi_get_chipselect(spi, 0);
+	dws->curr_spi = spi;
+	dws->dqs = spi_mem_has_dqs(desc->mem);
+
+	mutex_lock(&dws->xip_lock);
+	if (dw_spi_g2_dirmap_use_xip(dws, desc, offs, len))
+		ret = dw_spi_g2_dirmap_read_xip(dws, desc, offs, len, buf);
+	else
+		ret = dw_spi_g2_dirmap_read_fifo(dws, desc, offs, len, buf);
+	mutex_unlock(&dws->xip_lock);
+
+	return ret;
+}
+
+/**
+ * dw_spi_g2_dirmap_write - Direct memory-mapped write to flash
+ * @desc: Direct mapping descriptor
+ * @offs: Offset within the mapped region
+ * @len: Number of bytes to write
+ * @buf: Source buffer
+ *
+ * Performs direct memory-mapped write using XIP mode. The controller
+ * automatically sends the configured command and address for each access.
+ * Supports 8/16/32-bit data frame sizes for optimal performance.
+ *
+ * Routing rules:
+ *   - SPI-NAND Program Load with XIP enabled: XIP path, pushed as a
+ *     writeb() loop. The on-die page buffer auto-increments the column
+ *     counter on each transaction; the per-byte writeb() pace is required
+ *     because this controller's XIP-write engine only emits the first
+ *     byte of each multi-beat AHB store.
+ *   - Everything else (SPI-NOR page program, XIP disabled, or outside
+ *     the XIP window): indirect FIFO path, one FIFO fill per call
+ *     (spi-nor issues WREN and polls WIP itself). XIP writes have no
+ *     auto-WREN, so SPI-NOR never uses them.
+ *
+ * Return: Number of bytes written on success, negative error code on failure
+ */
+static ssize_t dw_spi_g2_dirmap_write(struct spi_mem_dirmap_desc *desc,
+				      u64 offs, size_t len, const void *buf)
+{
+	struct spi_device *spi = desc->mem->spi;
+	struct dw_spi_g2 *dws = spi_controller_get_devdata(spi->controller);
+	u8 __iomem *dst;
+	u32 ctrlr0;
+	int ret;
+
+	if (dw_spi_g2_dirmap_check_bounds(desc, offs, len))
+		return -EINVAL;
+
+	dws->cs = spi_get_chipselect(spi, 0);
+	dws->curr_spi = spi;
+	dws->dqs = spi_mem_has_dqs(desc->mem);
+
+	guard(mutex)(&dws->xip_lock);
+
+	if (!dws->is_nand[dws->cs] ||
+	    !dw_spi_g2_dirmap_use_xip(dws, desc, offs, len)) {
+		struct spi_mem_op op = *desc->info.op_tmpl;
+		u32 hdr = op.cmd.nbytes + op.addr.nbytes + op.dummy.nbytes;
+
+		if (hdr >= dws->fifo_len)
+			return -EOPNOTSUPP;
+
+		/*
+		 * CS de-asserts when the TX FIFO drains: write at most one
+		 * FIFO fill and let spi-nor / spinand issue the remainder.
+		 */
+		len = min_t(size_t, len, dws->fifo_len - hdr);
+
+		dev_dbg(dws->dev,
+			"dirmap_write: ROUTE=INDIRECT-FIFO cmd=0x%02x offs=0x%llx len=%zu\n",
+			op.cmd.opcode, (unsigned long long)offs, len);
+
+		op.addr.val = desc->info.offset + offs;
+		op.data.nbytes = len;
+		op.data.buf.out = buf;
+
+		ret = dw_spi_g2_indirect_write(dws, &op);
+		return ret ? ret : (ssize_t)len;
+	}
+
+	/* XIP write path - only reached for SPI-NAND Program Load */
+	dev_dbg(dws->dev,
+		"dirmap_write: ROUTE=NAND-XIP cmd=0x%02x offs=0x%llx len=%zu\n",
+		desc->info.op_tmpl->cmd.opcode,
+		(unsigned long long)offs, len);
+
+	dw_spi_g2_enable(dws, false);
+	dw_spi_g2_target_disable(dws, dws->cs);
+	ctrlr0 = dw_spi_g2_build_ctrlr0(dws, DW_SPI_G2_CTRLR0_TMOD_TR,
+					DW_SPI_G2_FRF_STANDARD);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR0(dws->cs), ctrlr0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_SPI_CTRLR0(dws->cs), 0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR1(dws->cs), 0);
+	ret = dw_spi_g2_xip_setup(dws, desc->info.op_tmpl, true);
+	if (ret)
+		return ret;
+
+	dst = (u8 __iomem *)dws->xip_mem + desc->info.offset + offs;
+
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_XIP_WR_SER, BIT(dws->cs));
+	dw_spi_g2_enable(dws, true);
+
+	/*
+	 * PIO write into the XIP window. The XIP engine turns every AHB
+	 * write into one (cmd + addr + data) SPI transaction, but on
+	 * this controller only the first byte of each AHB beat is shifted
+	 * out to the flash -- a multi-byte AHB store (writel/writeq, as
+	 * memcpy_toio() emits on arm64 with the MMU on) drops every byte
+	 * past the first. The corruption pattern in flash is unmistakable:
+	 *   buf[0..7]   = 00 01 02 03 04 05 06 07
+	 *   flash[0..7] = 00 04 ff ff ff ff ff ff   <- only +0 and +4 land
+	 * confirming two 32-bit AHB beats per writeq, each beat emitting
+	 * only its low byte. We must therefore push the payload as a
+	 * writeb() loop so every byte is its own AHB beat -> its own SPI
+	 * Program-Load transaction. The on-die NAND page buffer
+	 * auto-increments its column counter on each transaction, so the
+	 * full page lands correctly.
+	 */
+	{
+		const u8 *src = buf;
+		size_t i;
+
+		for (i = 0; i < len; i++)
+			writeb(src[i], dst + i);
+	}
+
+	ret = dw_spi_g2_wait_idle(dws);
+
+	/* Disable the controller before deselecting XIP write */
+	dw_spi_g2_enable(dws, false);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_XIP_WR_SER, 0);
+	dw_spi_g2_target_disable(dws, dws->cs);
+
+	return ret ? ret : (ssize_t)len;
+}
+
 static bool dw_spi_g2_supports_mem_ops(struct spi_mem *mem,
 				       const struct spi_mem_op *op)
 {
@@ -1221,16 +1858,21 @@ static int dw_spi_g2_exec_mem_op(struct spi_mem *mem,
 	struct spi_device *spi = mem->spi;
 	struct dw_spi_g2 *dws = spi_controller_get_devdata(spi->controller);
 
+	/* Validate data length against controller limits */
 	if (op->data.nbytes > DW_G2_MAX_CHUNK) {
 		dev_err(dws->dev, "data length %u exceeds maximum %u\n",
 			op->data.nbytes, DW_G2_MAX_CHUNK);
 		return -EINVAL;
 	}
 
+	/* Get primary chip select (index 0 = first CS of this device) */
 	dws->cs = spi_get_chipselect(spi, 0);
 	dws->curr_spi = spi;
 	dws->dqs = spi_mem_has_dqs(mem);
 
+	dev_dbg(dws->dev, "exec_op: cmd=0x%02x addr=0x%llx len=%u dir=%d\n",
+		op->cmd.opcode, op->addr.val, op->data.nbytes, op->data.dir);
+
 	if (op->data.dir == SPI_MEM_NO_DATA) {
 		if (!dw_spi_g2_op_is_std_spi(op))
 			return -EOPNOTSUPP;
@@ -1253,8 +1895,18 @@ static const struct spi_controller_mem_ops dw_spi_g2_mem_ops = {
 	.supports_op = dw_spi_g2_supports_mem_ops,
 	.adjust_op_size = dw_spi_g2_adjust_mem_op_size,
 	.exec_op = dw_spi_g2_exec_mem_op,
+	.dirmap_create = dw_spi_g2_dirmap_create,
+	.dirmap_read = dw_spi_g2_dirmap_read,
+	.dirmap_write = dw_spi_g2_dirmap_write,
 };
 
+/*
+ * FIFO depth is a synthesis-time parameter not exposed by any
+ * discoverable register and varies per instantiation. TXFTLR's field is
+ * only log2(fifo_depth) bits wide, so writing increasing values and
+ * reading back finds where the hardware clamps it - same probe
+ * spi-dw-core.c uses for this IP. Caller must have SSIENR=0.
+ */
 static u32 dw_spi_g2_detect_fifo_len(struct dw_spi_g2 *dws)
 {
 	u32 fifo;
@@ -1345,7 +1997,7 @@ static int dw_spi_g2_transfer_one(struct spi_controller *ctlr,
 					DW_SPI_G2_FRF_STANDARD);
 
 	dw_spi_g2_enable(dws, false);
-	dw_spi_g2_target_disable(dws, dws->cs);
+	dw_spi_g2_clear_xip_engine(dws, dws->cs);
 	dw_spi_g2_mask_intr(dws, DW_SPI_G2_IMR_XFER_ERR);
 	/* Drop error status latched by an earlier aborted transfer */
 	dw_spi_g2_writel(dws->regs, DW_SPI_G2_ICR, DW_SPI_G2_ICR_ALL);
@@ -1483,9 +2135,16 @@ irqreturn_t dw_spi_g2_irq(int irq, void *dev_id)
 }
 EXPORT_SYMBOL_NS_GPL(dw_spi_g2_irq, "SPI_DW_G2_CORE");
 
-int dw_spi_g2_init(struct dw_spi_g2 *dws)
+/**
+ * dw_spi_g2_hw_init - Put the controller hardware in a known state
+ * @dws: Driver state
+ *
+ * Disables the SSI, clears chip selects and dedicated CS enables, masks
+ * and clears interrupts, and sets the DDR drive edge for every CS. Per-CS
+ * transfer registers are programmed by each operation.
+ */
+static void dw_spi_g2_hw_init(struct dw_spi_g2 *dws)
 {
-	struct spi_controller *ctlr = dws->ctlr;
 	u8 cs;
 
 	dw_spi_g2_enable(dws, false);
@@ -1494,14 +2153,44 @@ int dw_spi_g2_init(struct dw_spi_g2 *dws)
 	dw_spi_g2_writel(dws->regs, DW_SPI_G2_IMR, 0);
 	dw_spi_g2_writel(dws->regs, DW_SPI_G2_ICR, DW_SPI_G2_ICR_ALL);
 
+	/*
+	 * Set DDR_DRIVE_EDGE for all CS. Value of 1 means data is driven
+	 * on the falling edge of ssi_clk in DDR mode, which aligns the
+	 * output with the sampling window on the flash side.
+	 */
 	for (cs = 0; cs < DW_SPI_G2_MAX_CS; cs++) {
 		dw_spi_g2_writel(dws->regs, DW_SPI_G2_DDR_DRIVE_EDGE(cs), 1);
 		dw_spi_g2_writel(dws->regs, DW_SPI_G2_RX_SAMPLE_DELAY(cs), 0);
 		dws->cur_rx_sample_dly[cs] = 0;
+		/* Drop XIP state left by firmware; the reset is never pulsed */
+		dw_spi_g2_clear_xip_engine(dws, cs);
 	}
+}
+
+/**
+ * dw_spi_g2_init - Initialize the SPI controller
+ * @dws: Driver state
+ *
+ * Performs one-time controller initialization:
+ *   - Disables SSI and clears chip selects
+ *   - Masks all interrupts (enabled per transfer_one; mem ops poll)
+ *   - Sets FIFO depth and mode bits
+ *   - Registers the transfer_one and spi-mem operations
+ *
+ * Called once during probe. The controller is left in a disabled state;
+ * individual transfers will enable it as needed.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int dw_spi_g2_init(struct dw_spi_g2 *dws)
+{
+	struct spi_controller *ctlr = dws->ctlr;
+
+	dw_spi_g2_hw_init(dws);
 
 	dws->fifo_len = dw_spi_g2_detect_fifo_len(dws);
 	spin_lock_init(&dws->irq_lock);
+	mutex_init(&dws->xip_lock);
 
 	if (!dws->max_freq)
 		dws->max_freq = DW_SPI_G2_DEF_MAX_FREQ;
diff --git a/drivers/spi/spi-dw-g2-mmio.c b/drivers/spi/spi-dw-g2-mmio.c
index a851088fc3c5..b5853c14c58f 100644
--- a/drivers/spi/spi-dw-g2-mmio.c
+++ b/drivers/spi/spi-dw-g2-mmio.c
@@ -21,12 +21,189 @@ struct dw_spi_g2_mmio {
 	struct reset_control	*rstc;
 };
 
+static int dw_spi_g2_xip_mode_set(struct dw_spi_g2 *dws, int val)
+{
+	if (val != 0 && val != 1)
+		return -EINVAL;
+
+	if (val && !dws->xip_mem) {
+		dev_err(dws->dev,
+			"Cannot enable XIP: no memory-mapped region available\n");
+		return -EINVAL;
+	}
+
+	dws->use_xip = !!val;
+	if (!dws->use_xip) {
+		dws->xip_continuous_mode = false;
+		dws->xip_prefetch_mode = false;
+	}
+	return 0;
+}
+
+static int dw_spi_g2_xip_continuous_mode_set(struct dw_spi_g2 *dws, int val)
+{
+	if (val != 0 && val != 1)
+		return -EINVAL;
+
+	if (val && !dws->xip_mem) {
+		dev_err(dws->dev, "Cannot enable continuous mode: no XIP region\n");
+		return -EINVAL;
+	}
+
+	if (val && !dws->use_xip) {
+		dev_err(dws->dev, "Cannot enable continuous mode: XIP not active\n");
+		return -EINVAL;
+	}
+
+	dws->xip_continuous_mode = !!val;
+	return 0;
+}
+
+static int dw_spi_g2_xip_prefetch_mode_set(struct dw_spi_g2 *dws, int val)
+{
+	if (val != 0 && val != 1)
+		return -EINVAL;
+
+	if (val && !dws->xip_mem) {
+		dev_err(dws->dev, "Cannot enable prefetch: no XIP region\n");
+		return -EINVAL;
+	}
+
+	if (val && !dws->use_xip) {
+		dev_err(dws->dev, "Cannot enable prefetch: XIP not active\n");
+		return -EINVAL;
+	}
+
+	dws->xip_prefetch_mode = !!val;
+	return 0;
+}
+
+/*
+ * The controller has one XIP window shared by all chip selects, and the
+ * mode bits are applied to whichever device owns it for an access, so
+ * these controls are per controller rather than per chip select.
+ */
+static ssize_t xip_mode_show(struct device *dev,
+			     struct device_attribute *attr, char *buf)
+{
+	struct spi_controller *ctlr = dev_get_drvdata(dev);
+	struct dw_spi_g2 *dws = spi_controller_get_devdata(ctlr);
+
+	guard(mutex)(&dws->xip_lock);
+	return sysfs_emit(buf, "%d\n", dws->use_xip);
+}
+
+static ssize_t xip_mode_store(struct device *dev,
+			      struct device_attribute *attr,
+			      const char *buf, size_t count)
+{
+	struct spi_controller *ctlr = dev_get_drvdata(dev);
+	struct dw_spi_g2 *dws = spi_controller_get_devdata(ctlr);
+	int val, ret;
+
+	if (kstrtoint(buf, 0, &val))
+		return -EINVAL;
+
+	mutex_lock(&dws->xip_lock);
+	ret = dw_spi_g2_xip_mode_set(dws, val);
+	mutex_unlock(&dws->xip_lock);
+
+	return ret ? ret : count;
+}
+
+static DEVICE_ATTR_RW(xip_mode);
+
+static ssize_t xip_continuous_mode_show(struct device *dev,
+					struct device_attribute *attr,
+					char *buf)
+{
+	struct spi_controller *ctlr = dev_get_drvdata(dev);
+	struct dw_spi_g2 *dws = spi_controller_get_devdata(ctlr);
+
+	guard(mutex)(&dws->xip_lock);
+	return sysfs_emit(buf, "%d\n", dws->xip_continuous_mode);
+}
+
+static ssize_t xip_continuous_mode_store(struct device *dev,
+					 struct device_attribute *attr,
+					 const char *buf, size_t count)
+{
+	struct spi_controller *ctlr = dev_get_drvdata(dev);
+	struct dw_spi_g2 *dws = spi_controller_get_devdata(ctlr);
+	int val, ret;
+
+	if (kstrtoint(buf, 0, &val))
+		return -EINVAL;
+
+	mutex_lock(&dws->xip_lock);
+	ret = dw_spi_g2_xip_continuous_mode_set(dws, val);
+	mutex_unlock(&dws->xip_lock);
+
+	return ret ? ret : count;
+}
+
+static DEVICE_ATTR_RW(xip_continuous_mode);
+
+static ssize_t xip_prefetch_mode_show(struct device *dev,
+				      struct device_attribute *attr,
+				      char *buf)
+{
+	struct spi_controller *ctlr = dev_get_drvdata(dev);
+	struct dw_spi_g2 *dws = spi_controller_get_devdata(ctlr);
+
+	guard(mutex)(&dws->xip_lock);
+	return sysfs_emit(buf, "%d\n", dws->xip_prefetch_mode);
+}
+
+static ssize_t xip_prefetch_mode_store(struct device *dev,
+				       struct device_attribute *attr,
+				       const char *buf, size_t count)
+{
+	struct spi_controller *ctlr = dev_get_drvdata(dev);
+	struct dw_spi_g2 *dws = spi_controller_get_devdata(ctlr);
+	int val, ret;
+
+	if (kstrtoint(buf, 0, &val))
+		return -EINVAL;
+
+	mutex_lock(&dws->xip_lock);
+	ret = dw_spi_g2_xip_prefetch_mode_set(dws, val);
+	mutex_unlock(&dws->xip_lock);
+
+	return ret ? ret : count;
+}
+
+static DEVICE_ATTR_RW(xip_prefetch_mode);
+
+static umode_t dw_spi_g2_attr_is_visible(struct kobject *kobj,
+					 struct attribute *attr, int n)
+{
+	struct spi_controller *ctlr = dev_get_drvdata(kobj_to_dev(kobj));
+	struct dw_spi_g2 *dws = spi_controller_get_devdata(ctlr);
+
+	return dws->xip_mem ? attr->mode : 0;
+}
+
+static struct attribute *dw_spi_g2_attrs[] = {
+	&dev_attr_xip_mode.attr,
+	&dev_attr_xip_continuous_mode.attr,
+	&dev_attr_xip_prefetch_mode.attr,
+	NULL
+};
+
+static const struct attribute_group dw_spi_g2_group = {
+	.attrs = dw_spi_g2_attrs,
+	.is_visible = dw_spi_g2_attr_is_visible,
+};
+__ATTRIBUTE_GROUPS(dw_spi_g2);
+
 static int dw_spi_g2_mmio_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct dw_spi_g2_mmio *dwsmmio;
 	struct dw_spi_g2 *dws;
 	struct spi_controller *ctlr;
+	struct resource *mem;
 	u32 num_cs = DW_SPI_G2_MAX_CS;
 	int irq, i;
 	int ret;
@@ -48,6 +225,17 @@ static int dw_spi_g2_mmio_probe(struct platform_device *pdev)
 	if (IS_ERR(dws->regs))
 		return PTR_ERR(dws->regs);
 
+	/* XIP memory region for direct mapping */
+	mem = platform_get_resource_byname(pdev, IORESOURCE_MEM, "xip_mem");
+	if (mem) {
+		dws->xip_mem = devm_ioremap_resource(dev, mem);
+		if (IS_ERR(dws->xip_mem))
+			return dev_err_probe(dev, PTR_ERR(dws->xip_mem),
+					     "failed to map xip_mem\n");
+		dws->xip_phys = mem->start;
+		dws->xip_len = resource_size(mem);
+	}
+
 	/* clocks */
 	dwsmmio->clk = devm_clk_get_enabled(dev, "ssi");
 	if (IS_ERR(dwsmmio->clk))
@@ -89,6 +277,18 @@ static int dw_spi_g2_mmio_probe(struct platform_device *pdev)
 
 	dws->max_freq = dws->clk_rate;
 
+	/*
+	 * XIP (direct mapping) is enabled when a second memory region is
+	 * present. Continuous and prefetch modes default off and can be
+	 * toggled at runtime via sysfs together with xip_mode.
+	 */
+	dws->use_xip = !!dws->xip_mem;
+	dws->xip_continuous_mode = false;
+	dws->xip_prefetch_mode = false;
+
+	dev_dbg(&pdev->dev, "transfer mode: %s\n",
+		dws->use_xip ? "XIP" : "indirect");
+
 	/* SPI Controller Setup */
 	ctlr->dev.of_node = pdev->dev.of_node;
 
@@ -149,6 +349,7 @@ static struct platform_driver dw_spi_g2_mmio_driver = {
 	.driver = {
 		.name = "dw-spi-g2-mmio",
 		.of_match_table = dw_spi_g2_of_match,
+		.dev_groups = dw_spi_g2_groups,
 	},
 };
 
diff --git a/drivers/spi/spi-dw-g2.h b/drivers/spi/spi-dw-g2.h
index fe3b6f01fd2a..4573e7479da9 100644
--- a/drivers/spi/spi-dw-g2.h
+++ b/drivers/spi/spi-dw-g2.h
@@ -32,6 +32,71 @@
 #define DW_SPI_G2_CTRLR1(cs)            (DW_SPI_G2_CS_OFFSET(cs) + 0x10)
 #define DW_SPI_G2_SPI_CTRLR1(cs)        (DW_SPI_G2_CS_OFFSET(cs) + 0x14)
 
+/*
+ * XIP (eXecute In Place) registers for direct memory-mapped access
+ */
+#define DW_SPI_G2_XIP_HEADER                    0x124
+#define DW_SPI_G2_XIP_SER                       0x128
+#define DW_SPI_G2_XIP_CNT_TIME_OUT              0x12C
+#define DW_SPI_G2_XIP_WR_SER                    0x134
+
+/*
+ * XIP_CNT_TIME_OUT fields
+ * XTOC[7:0]: timeout in hclk cycles to deselect target in continuous mode
+ *            if no AHB request arrives within this time. Max value 0xFF.
+ */
+#define DW_SPI_G2_XIP_XTOC_MASK                 GENMASK(7, 0)
+#define DW_SPI_G2_XIP_XTOC_DEFAULT              0xFFU
+
+/* Dedicated CS XIP register base offsets (per-CS stride = 0x10) */
+#define DW_SPI_G2_XIP_CTRL_BASE                 0x22C
+#define DW_SPI_G2_XIP_CTRL_STRIDE               0x10
+#define DW_SPI_G2_XIP_CTRL(cs) \
+	(DW_SPI_G2_XIP_CTRL_BASE + (cs) * DW_SPI_G2_XIP_CTRL_STRIDE)
+#define DW_SPI_G2_XIP_MODE_BITS(cs)             (DW_SPI_G2_XIP_CTRL(cs) + 0x04)
+#define DW_SPI_G2_XIP_INCR_INST(cs)             (DW_SPI_G2_XIP_CTRL(cs) + 0x08)
+#define DW_SPI_G2_XIP_WRAP_INST(cs)             (DW_SPI_G2_XIP_CTRL(cs) + 0x0C)
+
+/* XIP Write registers (per-CS stride = 0x0C: 3 regs × 4 bytes) */
+#define DW_SPI_G2_XIP_WR_CTRL_BASE              0x270
+#define DW_SPI_G2_XIP_WR_CTRL_STRIDE            0x0C
+#define DW_SPI_G2_XIP_WRITE_CTRL(cs) \
+	(DW_SPI_G2_XIP_WR_CTRL_BASE + (cs) * DW_SPI_G2_XIP_WR_CTRL_STRIDE)
+#define DW_SPI_G2_XIP_WRITE_INCR_INST(cs)       (DW_SPI_G2_XIP_WRITE_CTRL(cs) + 0x04)
+#define DW_SPI_G2_XIP_WRITE_WRAP_INST(cs)       (DW_SPI_G2_XIP_WRITE_CTRL(cs) + 0x08)
+
+/* XIP_CTRL fields (SSI_CSx_XIP_CTRL register) */
+#define DW_SPI_G2_XIP_CTRL_FRF_MASK             GENMASK(1, 0)
+#define DW_SPI_G2_XIP_CTRL_TRANS_TYPE_MASK      GENMASK(3, 2)
+#define DW_SPI_G2_XIP_CTRL_ADDR_L_MASK          GENMASK(7, 4)
+#define DW_SPI_G2_XIP_CTRL_INST_L_MASK          GENMASK(10, 9)
+#define DW_SPI_G2_XIP_CTRL_MD_BITS_EN           BIT(12)
+#define DW_SPI_G2_XIP_CTRL_WAIT_CYCLES_MASK     GENMASK(17, 13)
+#define DW_SPI_G2_XIP_CTRL_DFS_HC               BIT(18)
+#define DW_SPI_G2_XIP_CTRL_DDR_EN               BIT(19)
+#define DW_SPI_G2_XIP_CTRL_INST_DDR_EN          BIT(20)
+#define DW_SPI_G2_XIP_CTRL_RXDS_EN              BIT(21)
+#define DW_SPI_G2_XIP_CTRL_INST_EN              BIT(22)
+#define DW_SPI_G2_XIP_CTRL_CONT_XFER_EN         BIT(23)
+#define DW_SPI_G2_XIP_CTRL_HYPERBUS_EN          BIT(24)
+#define DW_SPI_G2_XIP_CTRL_RXDS_SIG_EN          BIT(25)
+#define DW_SPI_G2_XIP_CTRL_XIP_MBL_MASK         GENMASK(27, 26)
+#define DW_SPI_G2_XIP_CTRL_PREFETCH_EN          BIT(29)
+#define DW_SPI_G2_XIP_CTRL_RXDS_VL_EN           BIT(30)
+
+/* XIP_WRITE_CTRL fields (SSI_CSx_XIP_WRITE_CTRL register) */
+#define DW_SPI_G2_XIP_WR_CTRL_FRF_MASK          GENMASK(1, 0)
+#define DW_SPI_G2_XIP_WR_CTRL_TRANS_TYPE_MASK   GENMASK(3, 2)
+#define DW_SPI_G2_XIP_WR_CTRL_ADDR_L_MASK       GENMASK(7, 4)
+#define DW_SPI_G2_XIP_WR_CTRL_INST_L_MASK       GENMASK(9, 8)
+#define DW_SPI_G2_XIP_WR_CTRL_DDR_EN            BIT(10)
+#define DW_SPI_G2_XIP_WR_CTRL_INST_DDR_EN       BIT(11)
+#define DW_SPI_G2_XIP_WR_CTRL_HYPERBUS_EN       BIT(12)
+#define DW_SPI_G2_XIP_WR_CTRL_RXDS_SIG_EN       BIT(13)
+#define DW_SPI_G2_XIP_WR_CTRL_DM_EN             BIT(14)
+#define DW_SPI_G2_XIP_WR_CTRL_WAIT_CYCLES_MASK  GENMASK(20, 16)
+#define DW_SPI_G2_XIP_WR_CTRL_DFS_HC            BIT(21)
+
 #define DW_SPI_G2_SSIENR                0x4C
 #define DW_SPI_G2_SER                   0x54
 #define DW_SPI_G2_TXFTLR                0x58
@@ -272,6 +337,16 @@ struct dw_spi_g2 {
 
 	struct spi_device       *curr_spi;
 
+	/* XIP (Direct Mapping) support */
+	void __iomem		*xip_mem;
+	resource_size_t		xip_phys;
+	size_t			xip_len;
+	bool			use_xip;
+	/* Serialises XIP mode changes from sysfs against dirmap accesses */
+	struct mutex		xip_lock;
+	bool			xip_continuous_mode;
+	bool			xip_prefetch_mode;
+
 	/* Per-CS RX sample delay (in SSI clock cycles) */
 	u8			rx_sample_dly[DW_SPI_G2_MAX_CS];
 	u8			cur_rx_sample_dly[DW_SPI_G2_MAX_CS];
