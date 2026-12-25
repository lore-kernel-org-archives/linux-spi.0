Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174825;
	b=Am3nYQ6Miwtg4+IfUbxNY5Z1CPd2CIzLUNGtNUsC7hniD4qJE9+7RD0M1wOJF5VSrKKC
	 PvrK3N3hy1a+I+zsGc+x/jHAWSjImuIFcew7uzu1CG8q+u3Dz/JVrK4SWOPGhCgDZ76iS
	 F7N6T5BtYHPoED3KyMLYxJhmiUPXuj/Z1BzpoIjgEqm3tyt1awnRgwmmBov9t+2ekk847
	 Y0TyNOIB7rnwmHQ6f75/dQND5lBWIRfqHqSz0BXuRyc9s0aM+62uy7DDAdGsg5lHDUwce
	 7ymL6TjcyOnpHLsVluzIUiyVFMd8GCn5RfiMZkhrLmHzJ0FLeJhV++/fazvh0GL8BOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174825;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KgeRpJsOQdzBADXxVkRvHYo/x6dlVsI9HlNfT4gEvWk=;
	b=4VXO4Kw9knmbotqJiVmWANtvubUInj6Te00GX9HTsb1XL6w7aMawl+ekEa2fWWr4IXf+
	 0gH/eBZ9vY5jrEaDcYHV/EncD050LEGGyw9IIAAZCqPppYmnu74MC9LLV0bPWwlyFI0Fo
	 xPR6FwZNr2h6SIKl1Gea4DOjlstAypmq6BEmm2Sgl8sixQ4onKZts8LH1J+0ezx+P8a1k
	 odLsSfUjxgjfe8TqPz6oxvXcMMyZRz++2+sVzrnYyybstJdsflSsTm7bMu5/dYo2zE93M
	 RB7j6Ucz6+Clyi0myvR6/wCos6D9Rq/JdOanPi3HtJhQQqiY7lxWhnuv24ibHiOCZNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=E6X2F3Yx;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=j7ge03u5;
	arc=none smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF26606A322;
	Fri, 25 Dec 2026 05:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EF26606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=E6X2F3Yx;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=j7ge03u5
Received: from pps.filterd (m0098571.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP40AAP040095;
	Thu, 24 Dec 2026 21:00:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pfptdkimsnps; bh=KgeRpJsO
	QdzBADXxVkRvHYo/x6dlVsI9HlNfT4gEvWk=; b=E6X2F3YxMnoHHVjexNY7rOCP
	Gi/TEBQ6btxbyj7HsR4h8omkUKNhcja72aAVJ+TsjUYebXx9YvYmY/+aqA5pyy+l
	y5GEsMhdz5srUlmuxBpq7mWEDGF1z8HJO3unJqImNSpTQvYN+MRP80oM+3moAo6L
	fPNNRwhmOwYKhCNdhi/dRGXPQfk2SwkDV1GfjZOkGda3/e89qSR1MglQ5IA7tKff
	yTzQgL0EQTBYp0WbkBdVnilyTHira74Ye6BBpdJSg4JuJ9rHD1KU2V+l16pQldxv
	w/yB6Lp00h56PeYiWMToKrVSTopgw2zDuE8GTiil6Slw9HvqLYaFfnKNOgYqcQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jrwpamwc6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 21:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1798174801; bh=BAZ5QRrtQtY/8fFI+cVSYyhqHFRKoJF7PEE1HMnLNII=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=j7ge03u5rSO1TRp75G7kwa+eHQBu9dAUE0hBQhbaDP9+DbuOn2IiuQf9/K0ROGG72
	 0kOPsnmZL6krxiCIosXCo+/P6fjXqi8AdeBO/hFnD0gpyWszw+TBWTLkG3kiw8xTRI
	 n/qdsUxlV3Kc1QT5uu/0WE4Aj1LXqIW/gtKnfAWIJpvTEMnGE3zUO0U4FHQ2X1MdYs
	 QWywl4TTdjxvq70JWsvJ2EcbPfwRrN/V7BiHoe8dTalRUnUTU+q0rLTKAG4WYghWio
	 O37TnppBAZav/T4SdrvvJWBZaxEc0HtXH8CR8AgL3MKel7IuAk0cEMnCZr2DGKM8wq
	 1YPcuQDKIuvdA==
Received: from mailhost.synopsys.com (eudc-mailhost2.synopsys.com [10.213.161.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 13EF040DB7;
	Fri, 25 Dec 2026 05:00:01 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.13.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id 7139AC0261;
	Fri, 25 Dec 2026 04:59:57 +0000 (UTC)
X-SNPS-Relay: synopsys.com
From: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
To: Mark Brown <broonie@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
        linux-spi@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Siddhant Kumar <Siddhant.Kumar@synopsys.com>,
        Nelson.Costa@synopsys.com, Jose.Abreu@synopsys.com,
        Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Subject: [PATCH v5 3/5] spi: dw-g2: Add support for indirect read and write for spi-mem transfers
Date: Fri, 25 Dec 2026 10:29:13 +0530
Message-ID: <20261225045916.410247-4-prakriti@synopsys.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225045916.410247-1-prakriti@synopsys.com>
References: <20261225045916.410247-1-prakriti@synopsys.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOSBTYWx0ZWRfX2IH51yXFzd7Y
 MkGuE/DR1HDMZjKXKcZzAFffyAEDMq9BkjuWtl0kJ0Dw+rdvlIipjnLWCBQEUIB6bko/pC0G3/a
 CfFYIM8Pm8ZDEdesDCacrdKko5WCl1Y=
X-Authority-Analysis: v=2.4 cv=SZBi5fRu c=1 sm=1 tr=0 ts=6b2df852 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=tU_645BZ7FZt8VqRJtHG:22 a=xKlp24NoqlmsZ8y70KjX:22 a=jIQo8A4GAAAA:8
 a=fo9hmC3XB78Wv69_VhoA:9
X-Proofpoint-GUID: Dg3zajsAUVtn8Ia4RJYuwZ91Qj0_RA7H
X-Proofpoint-ORIG-GUID: Dg3zajsAUVtn8Ia4RJYuwZ91Qj0_RA7H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOSBTYWx0ZWRfX0LyhQ1AdZV/+
 rrUibXUwoGdVBqeUvDSSjsLBkKIJfau30ExzbmntJ4BTG4P7d/cncqZXj/cqAVKvba7uZV43GgG
 UzjTKRzGrHqndVbC1yfobVk9LOcJz3Fbem1oZL0wSucp/LWhc/JA1wSODsgCrp4SyibTdKEpt58
 0P91wnEAVA18InJRdf/nIX+GeHY4PNF+cDpP7bw+qoZjklJSUWWHirtWDtop4hk8oetub30mNHK
 HwjkMpRRHYwLvKzFCeh+U9iSHFzpzXYAKJAaUQYrVMmkQMvUw+pKQ9eXc2dTB76bLc1y/mzPjLk
 el9y0SLTto3msvNRdnnGyFk5SkNmFhLw1fG5FgPGjuX3PxfMgsSkhham4SkDBNJ+1N0MTaUsr4i
 7GYxMHJkSQtd2ezTa/gjVZMyRTTwDynWNgML36TmEAxGqlkqsQLxfwxw8mZ27Yy0nOlGtQdRC/F
 ORnt5vQyYKdEvWkydBQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 adultscore=0 malwarescore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0
 bulkscore=0 clxscore=1015 priorityscore=1501 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612250019

Enable the FIFO indirect path to handle spi-mem data transfers for the
DesignWare SPI G2 controller. This allows the driver to support bulk
memory operations required by flash devices using the spi-mem interface.

Signed-off-by: Prakriti Sharma <prakriti@synopsys.com>
Signed-off-by: Siddhant Kumar <sidkumar@synopsys.com>
---
 drivers/spi/spi-dw-g2-core.c | 367 +++++++++++++++++++++++++++++++++++
 drivers/spi/spi-dw-g2.h      |   4 +
 2 files changed, 371 insertions(+)

diff --git a/drivers/spi/spi-dw-g2-core.c b/drivers/spi/spi-dw-g2-core.c
index a0adbc99f362..68b827656465 100644
--- a/drivers/spi/spi-dw-g2-core.c
+++ b/drivers/spi/spi-dw-g2-core.c
@@ -223,6 +223,21 @@ static int dw_spi_g2_setup(struct spi_device *spi)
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
 /**
  * dw_spi_g2_build_ctrlr0 - Build CTRLR0 register value
  * @dws: Driver state
@@ -273,6 +288,63 @@ static void dw_spi_g2_controller_reset(struct dw_spi_g2 *dws)
 				       dws->rx_sample_dly[dws->cs]);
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
@@ -733,6 +805,295 @@ static int dw_spi_g2_reg_op(struct dw_spi_g2 *dws, const struct spi_mem_op *op)
 	return ret;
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
+	/*
+	 * Per-op BAUDR: tuned ops use op->max_freq, others cap to safe rate.
+	 * A divider of 1 in receive-only mode needs data strobe sampling,
+	 * which is only used for DTR reads, so SDR reads keep it >= 2.
+	 */
+	dw_spi_g2_program_baudr(dws, dw_spi_g2_op_freq(dws, op),
+				DW_SPI_G2_BAUDR_STEP_STD);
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
+
+	/*
+	 * Writes always use the standard frame format, where the DDR enable
+	 * bits have no effect, so only the sampling mode is programmed.
+	 */
+	dw_spi_g2_apply_sampling_fields(&ctrlr0, &spictrlr0,
+					DW_SPI_G2_SAMPLING_RX_DELAY);
+
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR0(dws->cs), ctrlr0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR1(dws->cs), 0);
+	dw_spi_g2_writel(dws->regs, DW_SPI_G2_SPI_CTRLR0(dws->cs), spictrlr0);
+
+	/* Per-op BAUDR: tuned ops use op->max_freq, others cap to safe rate */
+	dw_spi_g2_program_baudr(dws, dw_spi_g2_op_freq(dws, op),
+				DW_SPI_G2_BAUDR_STEP_STD);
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
+ * The FIFO is filled with slave enable cleared and CS is asserted last, as in
+ * reg_op(): enabling SSI with CS asserted and an empty FIFO can clock out a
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
@@ -813,6 +1174,12 @@ static int dw_spi_g2_exec_mem_op(struct spi_mem *mem,
 	if (dw_spi_g2_is_reg_op(dws, op))
 		return dw_spi_g2_reg_op(dws, op);
 
+	if (op->data.dir == SPI_MEM_DATA_IN)
+		return dw_spi_g2_indirect_read(dws, op);
+
+	if (op->data.dir == SPI_MEM_DATA_OUT)
+		return dw_spi_g2_indirect_write(dws, op);
+
 	return -EOPNOTSUPP;
 }
 
diff --git a/drivers/spi/spi-dw-g2.h b/drivers/spi/spi-dw-g2.h
index 2cd17c4ae0da..c34a46a3d872 100644
--- a/drivers/spi/spi-dw-g2.h
+++ b/drivers/spi/spi-dw-g2.h
@@ -105,6 +105,10 @@
 #define DW_SPI_G2_CTRLR0_CLK_LOOP_EN    BIT(18)
 
 /* RX sampling modes (mutually exclusive) */
+enum dw_spi_g2_sampling_mode {
+	DW_SPI_G2_SAMPLING_RX_DELAY,    /* RX_SAMPLE_DELAY register */
+	DW_SPI_G2_SAMPLING_DATA_STROBE, /* RXDS/DQS from flash (DTR mode) */
+};
 
 /* CTRLR0 fields */
 #define DW_SPI_G2_CTRLR0_DFS_MASK     GENMASK(4, 0)
