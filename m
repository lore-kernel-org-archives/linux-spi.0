Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633930;
	b=SFlRzCCZwaGfbnTdXP9g0awI2fowjM/73Owk8wSY2x7K/OJDrkowMosYV+m4NXKgYG6f
	 1KG/72wAIfs2XABcfQpiJ37DGO5xNV142ws7uZk4xR977eZ4WykEvIxrJXuoorA1v8JbZ
	 3Pyypvdusf3I8NY99E/clhpLvRAFRE0gcKORIDFs7AklVnr2kHpFeKFPnc6OK4g+eoFA0
	 dW3Fs3+CwaHQvsPCP3FNK8iLRbpDHyOBryw3AvklY/UKIIE7Yv5yFN8kVM+LAF2RioBMr
	 pFY3g6OccYho9HP5WnK4E7MrKvrOA+1G5EYRK+xssyGPfLe0OG4e0h0RyvoVbnFfcNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633930;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ctf+1dO6ghm1ZzqllbfDg1qEbXNTANEtpk3Ttn8L3Y0=;
	b=nfo9fwJx639Qf1FV4Ts/S641qMUHcu85qulwj2blI6bB/bcJGCcFHqnSUBLN4sCdOEvg
	 X/Y62Qd39U0b93+NOn7fcqfiyAGA5hUNS7qggAe0Ugv/1mEhChB/Tzz9plHFWYzgJG/GO
	 4zoPUUyDk1vVMUB43B9hDiH7P9+Zkcka6iLSUqSYHkgddW5vLjzHW18JXLd/4HP+9Nhmn
	 RHhBuNs8uqc/+m9syG7mld4z3+NUEJbq7IkCChXUDovl/kO9yf7Zm9IOiFoakcf+Z3gtp
	 fgBaZCEcghOYTyoMP1crgjGeNpTg7tZv4NfTSsE8IF9050N88MB0fuqY1eX6uAUMziQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=vsBhJQbl;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=FX4N6uLM;
	arc=none smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00F0606A321;
	Mon,  7 Dec 2026 08:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C00F0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=vsBhJQbl;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=FX4N6uLM
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76it8S2540495;
	Mon, 7 Dec 2026 00:58:43 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pfptdkimsnps; bh=Ctf+1dO6
	ghm1ZzqllbfDg1qEbXNTANEtpk3Ttn8L3Y0=; b=vsBhJQbljEssBa49fgRlS/MG
	oC2RwVAXPpObVfZlRfcGl5UK367nZPlrF0IBFNqCptYq5ZooESl91c06dXwMn0KI
	ldx11XVvqCkFj15zK9ksVzch0yzBqHAljaiOf6Bw8m/YRELkhRJvdDH7o0z1bwk9
	ko4a9+3QpCgmMQcguvXgPIXD6pCFR2MPP5V2VsrrQtvh2QRZ1c2/kJCSuCN8ii8q
	q4aolrIQ2JzrnwU/QvVpdPMHg4lCxXBFmEdasOJkeILcZcqbkV7IrWrrj8m2pcVL
	EdQUIsezk887quI9ellgg14WQ39tgZnCh8RG1uKwmcSJIBB55lknrwLaVh37ZQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4jcj4jr0h5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 00:58:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796633922; bh=9iHTlDVAiSlpFCfUDWP0vjiOlEBu84rgveg/N0xaKlE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=FX4N6uLMEz7eQQan0p4k1S8UeFg2Y2+mN3GQwNsmtA/vu+o/YIWFf2eelGe+gyvUy
	 fQrOegsxRXHjcA+tQyVaWmlYuGB57KJ6p9Amv3mUfuYVq8UlYql9IqCEXpelOwf8Ng
	 W5KDaHS1MLlAtwMtXtJghteNEYw2vmJyzfI8bDR4Up3VvOdCwOzc3ru34qmK+4gRWe
	 LiYYmDQZZPoQTe3PRwVyJnOP5Yx9eBsnCu+HxoqENiGGsNMDfBXQoGv5qa+lqwSX+8
	 MzjxX5QbBU2LQtt/xDxm7Cu4SUY4Pej6greCJ9gTJIoF3k9zmjCz5ZVCSUFVXUE9Jg
	 HyVgLE2pDhK+g==
Received: from mailhost.synopsys.com (eudc-mailhost1.synopsys.com [10.213.161.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 2C5BE401AF;
	Mon,  7 Dec 2026 08:58:42 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.13.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id 3BE85C16DD;
	Mon,  7 Dec 2026 08:58:37 +0000 (UTC)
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
Subject: [PATCH v3 3/5] spi: dw-g2: Add support for indirect read and write for spi-mem transfers
Date: Mon,  7 Dec 2026 14:27:26 +0530
Message-Id: <20261207085728.190151-4-prakriti@synopsys.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207085728.190151-1-prakriti@synopsys.com>
References: <20261207085728.190151-1-prakriti@synopsys.com>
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
X-Proofpoint-GUID: fxst4YVji6Ef6xWHUOOfrT4NsFjwNgMT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNSBTYWx0ZWRfX7rLjmu7x/nPI
 W1EJivkWIqov/fxveYfK1CAn4ta24MBV0yvBHuFGoz99IKCy0U9VlLxjiMk//mzFgQ2+NWMTM2u
 7jYI3Z9HhzfbKXSGtzyNsDh8OzIFkYI=
X-Authority-Analysis: v=2.4 cv=ZZOIpcVA c=1 sm=1 tr=0 ts=6b167543 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22 a=jIQo8A4GAAAA:8
 a=M26AXtIDm9GuElmj-FYA:9
X-Proofpoint-ORIG-GUID: fxst4YVji6Ef6xWHUOOfrT4NsFjwNgMT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNSBTYWx0ZWRfX7omu/z4CFlZV
 mSE7JpxEa9ypJIHLkbfHj0YAW6iVL+yI3WZ2x2JOeXg7tyZcvttalgQspnb4oypBGT3L4K/w40/
 r+ekX/EZxh6GZN7W0AUd8sSpCBSwS/6V8F7IkCsFY1K5cCKVYSkY/xFQpKeh2RtiEKVE9+xfR8b
 5yRYIqE3wMik+/rDM2vFbeDO3IWOXt97KzrXwWiOWa63rLbG4ZML0wRAIv4yCunE27WN6TygL89
 XCwRGH6Ye1IjqUVkbXUnbgpemkTizWyFRLVv0j5zOfsIdV0t27GWeW4PfyBxNTw4xJwpmV+1YUw
 fb48bHtQgN6Xmio9IlTf1FX7h1ppnmaa5+lU8b9sSjPY3DdkRevD1v/r9bCZQw5OH/OhBZg8n+0
 0Ozm/UGC95X4Ujiv4AZU13GCP5Ke490eWrM3ZoMVpAyKxCeGp6vtWKE6gERKLGE3PPkAmj+SfYd
 y24HWs2RX6BjYMsrGVQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 bulkscore=0 priorityscore=1501
 spamscore=0 phishscore=0 impostorscore=0 malwarescore=0 adultscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612070025

Enable the FIFO indirect path to handle spi-mem data transfers for the
DesignWare SPI G2 controller. This allows the driver to support bulk
memory operations required by flash devices using the spi-mem interface.

Previously, only register-based operations were supported, which limited
compatibility with spi-mem users that require direct data reads or writes.
With this change, read and write operations using the controller's FIFO
indirect path are properly handled, improving compatibility and performance
for memory operations.

Signed-off-by: Prakriti Sharma <prakriti@synopsys.com>
Signed-off-by: Siddhant Kumar <sidkumar@synopsys.com>
---
 drivers/spi/spi-dw-g2-core.c | 396 ++++++++++++++++++++++++++++++++++-
 drivers/spi/spi-dw-g2.h      |   8 +
 2 files changed, 403 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-dw-g2-core.c b/drivers/spi/spi-dw-g2-core.c
index bda13e9c5e59..12fefdfa2929 100644
--- a/drivers/spi/spi-dw-g2-core.c
+++ b/drivers/spi/spi-dw-g2-core.c
@@ -117,6 +117,43 @@ int dw_spi_g2_setup(struct spi_device *spi)
 	return 0;
 }
 
+static void dw_spi_g2_apply_sampling_fields(u32 *ctrlr0, u32 *spictrlr0,
+					    enum dw_spi_g2_sampling_mode mode)
+{
+	switch (mode) {
+	case DW_SPI_G2_SAMPLING_RX_DELAY:
+		*ctrlr0 &= ~DW_SPI_G2_CTRLR0_CLK_LOOP_EN;
+		*spictrlr0 &= ~DW_SPI_G2_SPI_CTRLR0_INST_RXDS_EN_MASK;
+		break;
+	case DW_SPI_G2_SAMPLING_DATA_STROBE:
+		*ctrlr0 &= ~DW_SPI_G2_CTRLR0_CLK_LOOP_EN;
+		*spictrlr0 |= DW_SPI_G2_SPI_CTRLR0_INST_RXDS_EN_MASK;
+		break;
+	}
+}
+
+/**
+ * dw_spi_g2_set_sampling_mode - Configure RX sampling mode
+ * @dws: Driver state
+ * @cs: Chip select
+ * @mode: Sampling mode to enable
+ *
+ * RX_DELAY uses RX_SAMPLE_DELAY. DATA_STROBE uses the flash DQS/RXDS
+ * input for DTR transfers. Must be called with SSI disabled.
+ */
+void dw_spi_g2_set_sampling_mode(struct dw_spi_g2 *dws, u8 cs,
+				 enum dw_spi_g2_sampling_mode mode)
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
 /**
  * dw_spi_g2_build_ctrlr0 - Build CTRLR0 register value
  * @dws: Driver state
@@ -197,6 +234,63 @@ static void dw_spi_g2_controller_reset(struct dw_spi_g2 *dws)
 	}
 }
 
+/**
+ * dw_spi_g2_get_frf - Determine frame format from operation bus widths
+ * @op: SPI memory operation
+ *
+ * Examines the command, address, and data bus widths to determine the
+ * widest mode in use, which defines the frame format.
+ *
+ * Return: Frame format
+ */
+static u32 dw_spi_g2_get_frf(const struct spi_mem_op *op)
+{
+	/* Use the widest bus mode across cmd/addr/data phases */
+	u32 width = max3(op->cmd.buswidth,
+			 op->addr.buswidth ? op->addr.buswidth : 1,
+			 op->data.buswidth ? op->data.buswidth : 1);
+
+	switch (width) {
+	case 2:
+		return DW_SPI_G2_FRF_DUAL;
+	case 4:
+		return DW_SPI_G2_FRF_QUAD;
+	case 8:
+		return DW_SPI_G2_FRF_OCTAL;
+	default:
+		return DW_SPI_G2_FRF_STANDARD;
+	}
+}
+
+/**
+ * dw_spi_g2_get_tt - Determine transfer type from operation bus widths
+ * @op: SPI memory operation
+ *
+ * TRANS_TYPE in SPI_CTRLR0 / XIP_CTRL controls only the instruction and
+ * address phases.  Data always uses the enhanced mode set by SPI_FRF in
+ * CTRLR0 (or FRF in XIP_CTRL).
+ *
+ *   TT0 (0x0): instruction standard, address standard  (1-1-x)
+ *   TT1 (0x1): instruction standard, address enhanced  (1-x-x)
+ *   TT2 (0x2): instruction enhanced, address enhanced  (x-x-x, x-0-x)
+ *
+ * Return: Transfer type value (0-2), or -EOPNOTSUPP for unsupported patterns
+ */
+static int dw_spi_g2_get_tt(const struct spi_mem_op *op)
+{
+	bool cmd_m = (op->cmd.buswidth > 1);
+	bool addr_m = (op->addr.nbytes && op->addr.buswidth > 1);
+
+	if (!cmd_m && !addr_m)
+		return DW_SPI_G2_TRANS_TYPE_TT0;	/* 1-1-x */
+	if (!cmd_m && addr_m)
+		return DW_SPI_G2_TRANS_TYPE_TT1;	/* 1-x-x */
+	if (cmd_m && (addr_m || !op->addr.nbytes))
+		return DW_SPI_G2_TRANS_TYPE_TT2;	/* x-x-x, x-0-x */
+
+	return -EOPNOTSUPP;
+}
+
 /**
  * dw_spi_g2_op_is_std_spi - True if @op is single-line SDR SPI
  * @op: SPI memory operation
@@ -653,6 +747,301 @@ void dw_spi_g2_program_baudr(struct dw_spi_g2 *dws, u32 freq)
 			 dw_spi_g2_baudr(dws, freq));
 }
 
+/**
+ * dw_spi_g2_update_ddr_drive_edge - Program per-CS DDR transmit drive edge
+ * @dws: Driver state
+ * @op: SPI memory operation (must have a DDR/DTR phase)
+ *
+ * At BAUDR 1 or 2 the drive edge is set for edge-aligned data so the TX
+ * delay line can centre the clock; at higher divisors the register returns
+ * to 0 (edge-aligned with sclk_out, default DDR behaviour).
+ */
+static void dw_spi_g2_update_ddr_drive_edge(struct dw_spi_g2 *dws,
+					    const struct spi_mem_op *op)
+{
+	u32 baud;
+
+	if (!op->cmd.dtr && !op->addr.dtr && !op->data.dtr)
+		return;
+
+	if (dws->cs >= DW_SPI_G2_MAX_CS)
+		return;
+
+	baud = dw_spi_g2_readl(dws->regs, DW_SPI_G2_BAUDR(dws->cs)) & 0xFFFF;
+	if (!baud)
+		baud = 1;
+
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_DDR_DRIVE_EDGE(dws->cs),
+			 (baud <= 2) ? 1 : 0);
+}
+
+/**
+ * dw_spi_g2_indirect_read_setup - Configure controller for indirect read
+ * @dws: Driver state
+ * @op: SPI memory operation
+ *
+ * Sets up TMOD=RO with enhanced SPI framing.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+static int dw_spi_g2_indirect_read_setup(struct dw_spi_g2 *dws,
+					 const struct spi_mem_op *op)
+{
+	u32 ctrlr0 = dw_spi_g2_build_ctrlr0(dws, DW_SPI_G2_CTRLR0_TMOD_RO,
+					    dw_spi_g2_get_frf(op));
+	u32 spictrlr0 = 0;
+	u32 dummy_cycles = 0;
+	int tt;
+
+	if (op->dummy.nbytes) {
+		if (!op->dummy.buswidth || op->dummy.buswidth > 8) {
+			dev_err(dws->dev, "Invalid dummy buswidth %u\n",
+				op->dummy.buswidth);
+			return -EINVAL;
+		}
+		dummy_cycles = (op->dummy.nbytes * 8) / op->dummy.buswidth;
+		/*
+		 * In DTR mode two bits are clocked per cycle, so the dummy
+		 * phase needs half as many controller cycles as in SDR mode.
+		 */
+		if (op->data.dtr && dummy_cycles)
+			dummy_cycles /= 2;
+		if (dummy_cycles > DW_SPI_G2_SPI_CTRLR0_WAIT_CYCLES_MAX) {
+			dev_err(dws->dev, "Dummy cycles %u exceed maximum %u\n",
+				dummy_cycles, DW_SPI_G2_SPI_CTRLR0_WAIT_CYCLES_MAX);
+			return -EINVAL;
+		}
+	}
+
+	tt = dw_spi_g2_get_tt(op);
+	if (tt < 0) {
+		dev_err(dws->dev, "Unsupported transfer type: cmd=%u addr=%u data=%u\n",
+			op->cmd.buswidth,
+			op->addr.nbytes ? op->addr.buswidth : 0,
+			op->data.nbytes ? op->data.buswidth : 0);
+		return tt;
+	}
+
+	dw_spi_g2_controller_reset(dws);
+	dw_spi_g2_target_disable(dws, dws->cs);
+
+	spictrlr0 |= FIELD_PREP(DW_SPI_G2_SPI_CTRLR0_TRANS_TYPE_MASK, tt);
+	spictrlr0 |= FIELD_PREP(DW_SPI_G2_SPI_CTRLR0_INST_L_MASK,
+				dw_spi_g2_inst_len(op->cmd.nbytes));
+	spictrlr0 |= FIELD_PREP(DW_SPI_G2_SPI_CTRLR0_ADDR_L_MASK,
+				dw_spi_g2_addr_len(op->addr.nbytes));
+	spictrlr0 |= FIELD_PREP(DW_SPI_G2_SPI_CTRLR0_WAIT_CYCLE_MASK,
+				dummy_cycles);
+
+	if (op->cmd.dtr)
+		spictrlr0 |= DW_SPI_G2_SPI_CTRLR0_INST_DDR_EN_MASK;
+	if (op->addr.dtr || op->data.dtr)
+		spictrlr0 |= DW_SPI_G2_SPI_CTRLR0_DDR_EN_MASK;
+
+	/*
+	 * DTR mode with data strobe: set RXDS_EN and enforce mutual
+	 * exclusivity with the RX-delay sampling mode.
+	 */
+	if (op->data.dtr)
+		spictrlr0 |= DW_SPI_G2_SPI_CTRLR0_INST_RXDS_EN_MASK;
+
+	if (op->data.dtr)
+		dw_spi_g2_apply_sampling_fields(&ctrlr0, &spictrlr0,
+						DW_SPI_G2_SAMPLING_DATA_STROBE);
+	else
+		dw_spi_g2_apply_sampling_fields(&ctrlr0, &spictrlr0,
+						DW_SPI_G2_SAMPLING_RX_DELAY);
+
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR0(dws->cs), ctrlr0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR1(dws->cs),
+			 op->data.nbytes - 1);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_SPI_CTRLR0(dws->cs), spictrlr0);
+
+	/* Per-op BAUDR: tuned ops use op->max_freq, others cap to safe rate */
+	dw_spi_g2_program_baudr(dws, dw_spi_g2_op_freq(dws, op));
+	dw_spi_g2_update_ddr_drive_edge(dws, op);
+
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_TXFTLR, 0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_RXFTLR,
+			 min_t(u32, (dws->fifo_len / 2) - 1,
+			       op->data.nbytes ? op->data.nbytes : 1));
+	return 0;
+}
+
+/**
+ * dw_spi_g2_indirect_read - Execute indirect read operation
+ * @dws: Driver state
+ * @op: SPI memory operation
+ *
+ * Reads data from flash using RO (receive-only) mode with enhanced SPI
+ * framing via SPI_CTRLR0.
+ * Return: 0 on success, negative error code on failure
+ */
+static int dw_spi_g2_indirect_read(struct dw_spi_g2 *dws,
+				   const struct spi_mem_op *op)
+{
+	u8 dummy_buf = 0;
+	int ret;
+
+	if (!op->data.nbytes) {
+		dev_err(dws->dev, "Zero-length read not allowed\n");
+		return -EINVAL;
+	}
+
+	if (!op->data.buf.in) {
+		dev_err(dws->dev, "RX buffer is NULL\n");
+		return -EINVAL;
+	}
+
+	/*
+	 * One CS assertion per op. Larger reads are clamped in
+	 * adjust_mem_op_size() to fifo_len so spi-mem / spinand advance
+	 * the address themselves (required for SPI-NAND continuous read).
+	 */
+	if (op->data.nbytes > dws->fifo_len) {
+		dev_err(dws->dev,
+			"indirect_read: len %u exceeds FIFO %u (adjust_op_size bug?)\n",
+			op->data.nbytes, dws->fifo_len);
+		return -EINVAL;
+	}
+
+	dev_dbg(dws->dev, "indirect_read: cmd=0x%02x addr=0x%llx len=%u\n",
+		op->cmd.opcode, op->addr.val, op->data.nbytes);
+
+	ret = dw_spi_g2_indirect_read_setup(dws, op);
+	if (ret)
+		return ret;
+
+	dw_spi_g2_target_enable(dws, dws->cs);
+	dw_spi_g2_enable(dws, true);
+
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_DR0, op->cmd.opcode);
+	if (op->addr.nbytes)
+		dw_spi_g2_writel(dws->regs, DW_SPI_G2_DR0, (u32)op->addr.val);
+
+	dw_spi_g2_cs_assert(dws, dws->cs);
+
+	ret = dw_spi_g2_xfer_fifo(dws, &dummy_buf, 0,
+				  op->data.buf.in, op->data.nbytes);
+	dw_spi_g2_transfer_end(dws);
+	dw_spi_g2_controller_reset(dws);
+
+	return ret;
+}
+
+/**
+ * dw_spi_g2_indirect_write_setup - Configure controller for indirect write
+ * @dws: Driver state
+ * @op: SPI memory operation
+ *
+ * Sets up TMOD=TO (transmit-only)
+ */
+static void dw_spi_g2_indirect_write_setup(struct dw_spi_g2 *dws,
+					   const struct spi_mem_op *op)
+{
+	u32 ctrlr0 = dw_spi_g2_build_ctrlr0(dws, DW_SPI_G2_CTRLR0_TMOD_TO,
+					    DW_SPI_G2_FRF_STANDARD);
+	u32 spictrlr0 = 0;
+
+	dw_spi_g2_controller_reset(dws);
+	dw_spi_g2_target_disable(dws, dws->cs);
+
+	if (op->cmd.dtr)
+		spictrlr0 |= DW_SPI_G2_SPI_CTRLR0_INST_DDR_EN_MASK;
+	if (op->addr.dtr || op->data.dtr)
+		spictrlr0 |= DW_SPI_G2_SPI_CTRLR0_DDR_EN_MASK;
+
+	/*
+	 * For writes, sampling mode is less critical but enforce
+	 * mutual exclusivity for consistency with read path.
+	 */
+	if (op->data.dtr)
+		dw_spi_g2_apply_sampling_fields(&ctrlr0, &spictrlr0,
+						DW_SPI_G2_SAMPLING_DATA_STROBE);
+	else
+		dw_spi_g2_apply_sampling_fields(&ctrlr0, &spictrlr0,
+						DW_SPI_G2_SAMPLING_RX_DELAY);
+
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR0(dws->cs), ctrlr0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR1(dws->cs), 0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_SPI_CTRLR0(dws->cs), spictrlr0);
+
+	/* Per-op BAUDR: tuned ops use op->max_freq, others cap to safe rate */
+	dw_spi_g2_program_baudr(dws, dw_spi_g2_op_freq(dws, op));
+	dw_spi_g2_update_ddr_drive_edge(dws, op);
+
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_TXFTLR, 0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_RXFTLR, 0);
+}
+
+/**
+ * dw_spi_g2_indirect_write - Execute indirect write operation
+ * @dws: Driver state
+ * @op: SPI memory operation
+ *
+ * Writes data to flash using TMOD=TO (transmit-only).
+ * The FIFO is filled with SER cleared and CS is asserted last, as in
+ * reg_op(): enabling SSI with SER set and an empty FIFO can clock out a
+ * spurious 0x00, and CS de-asserts as soon as the TX FIFO drains.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+static int dw_spi_g2_indirect_write(struct dw_spi_g2 *dws,
+				    const struct spi_mem_op *op)
+{
+	u32 tx_total = op->cmd.nbytes + op->addr.nbytes + op->data.nbytes;
+	u32 prefill, i;
+	u8 *tx_buf;
+	int ret = 0;
+
+	if (!op->data.nbytes) {
+		dev_err(dws->dev, "Zero-length write not allowed\n");
+		return -EINVAL;
+	}
+
+	if (!op->data.buf.out) {
+		dev_err(dws->dev, "TX buffer is NULL\n");
+		return -EINVAL;
+	}
+
+	dev_dbg(dws->dev, "indirect_write: cmd=0x%02x addr=0x%llx len=%u\n",
+		op->cmd.opcode, op->addr.val, op->data.nbytes);
+
+	dw_spi_g2_indirect_write_setup(dws, op);
+
+	tx_buf = kzalloc(tx_total, GFP_KERNEL);
+	if (!tx_buf)
+		return -ENOMEM;
+
+	dw_spi_g2_fill_tx_buf(tx_buf, op, true);
+
+	dw_spi_g2_target_enable(dws, dws->cs);
+	dw_spi_g2_enable(dws, true);
+
+	prefill = min(tx_total, dws->fifo_len);
+	for (i = 0; i < prefill; i++)
+		dw_spi_g2_writel(dws->regs, DW_SPI_G2_DR0, tx_buf[i]);
+
+	dw_spi_g2_cs_assert(dws, dws->cs);
+
+	ret = dw_spi_g2_xfer_fifo(dws, tx_buf + prefill, tx_total - prefill,
+				  NULL, 0);
+	if (ret) {
+		dev_err(dws->dev,
+			"indirect_write: xfer_fifo failed: %d\n", ret);
+		dw_spi_g2_transfer_end(dws);
+		dw_spi_g2_controller_reset(dws);
+		kfree(tx_buf);
+		return ret;
+	}
+
+	dw_spi_g2_transfer_end(dws);
+	dw_spi_g2_controller_reset(dws);
+
+	kfree(tx_buf);
+	return ret;
+}
+
 static bool dw_spi_g2_supports_mem_ops(struct spi_mem *mem,
 				       const struct spi_mem_op *op)
 {
@@ -738,7 +1127,12 @@ static int dw_spi_g2_exec_mem_op(struct spi_mem *mem,
 	if (dw_spi_g2_is_reg_op(dws, op))
 		return dw_spi_g2_reg_op(dws, op);
 
-	/* Bulk transfers arrive in the indirect-read/write patch. */
+	if (op->data.dir == SPI_MEM_DATA_IN)
+		return dw_spi_g2_indirect_read(dws, op);
+
+	if (op->data.dir == SPI_MEM_DATA_OUT)
+		return dw_spi_g2_indirect_write(dws, op);
+
 	return -EOPNOTSUPP;
 }
 
diff --git a/drivers/spi/spi-dw-g2.h b/drivers/spi/spi-dw-g2.h
index 97ca19a42600..980fe7e4117e 100644
--- a/drivers/spi/spi-dw-g2.h
+++ b/drivers/spi/spi-dw-g2.h
@@ -98,6 +98,10 @@
 #define DW_SPI_G2_CTRLR0_CLK_LOOP_EN    BIT(18)
 
 /* RX sampling modes (mutually exclusive) */
+enum dw_spi_g2_sampling_mode {
+	DW_SPI_G2_SAMPLING_RX_DELAY,    /* RX_SAMPLE_DELAY register */
+	DW_SPI_G2_SAMPLING_DATA_STROBE, /* RXDS/DQS from flash (DTR mode) */
+};
 
 /* CTRLR0 fields */
 #define DW_SPI_G2_CTRLR0_DFS_MASK     GENMASK(4, 0)
@@ -397,4 +401,8 @@ static inline void dw_spi_g2_transfer_end(struct dw_spi_g2 *dws)
 	dw_spi_g2_target_disable(dws, dws->cs);
 }
 
+/* Sampling mode configuration */
+void dw_spi_g2_set_sampling_mode(struct dw_spi_g2 *dws, u8 cs,
+				 enum dw_spi_g2_sampling_mode mode);
+
 #endif /* __SPI_DW_G2_H__ */
