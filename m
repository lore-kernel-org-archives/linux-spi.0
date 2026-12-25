Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174822;
	b=JLccHWa/sPcVT9QPJJH3/lfa+Nnw7btbCU4qokdoBeeySL4ejhMBNCa0szNXZhMK87ri
	 yVC76qaoT2Axapg0DEJ8JKE3RQy5VAh1+3/W1FRARkfqowFYDm3a3lBjCvLuIwWS3sYUJ
	 GWnB7yl1XUeTr4KynsAqpsneBoLPlP0hj+jZ40gXd5e0S9n/6/oVSsTIb2byOVjrDr9Yx
	 XFa4BMTotL/b5oWI7cOUFkUYGajgkCpcEW6k7qrq40ndrpR5Snn8qtCb8+nBsnEwOa+lL
	 eCVq+jcHp6ufV1JZG8xm4ELiCbucsynaCuPU44bF5It+V2vmnuft5vfDqjr9bIejzfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174822;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uy4+Yxdgshb8nnxtjhc6HpYPtGQ+9GEH+zKI9pni59E=;
	b=UMMw82YiTILWAD+dmfYsq35+SpGwJqea0RyvbEX0VrxlTHKgizC4a0VuVs2X0udQRO33
	 ES5DpQh1ZA8kuHDuj9wmG//4by4LpvG7offPKrhWVjxbFVApCNgO3tPUXq0wGGp6X3ESz
	 BpXqiZUB1Xrg8yi32iT2XYno3TxSHmmHF+codM/IJ9UUSR8rqqD+gMHuV+5p9aNV1jTkp
	 AphmZKrWXUYR754KNoJ2VfjLyH8OOLx2NuewZ+C6c0zap6c12g3lkaIV5gdx/UNS7MaXU
	 i7B8lzphfMGzDWvlRfwSeBkX3x8mkRlN8oeGMWSs29zgK7eAdxPpfHekaFMoGg+eNew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=IZjCrp0J;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=Jf5nxStn;
	arc=none smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF6F606A323;
	Fri, 25 Dec 2026 05:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EF6F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=IZjCrp0J;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=Jf5nxStn
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP40CGb700651;
	Thu, 24 Dec 2026 21:00:04 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pfptdkimsnps; bh=uy4+Yxdg
	shb8nnxtjhc6HpYPtGQ+9GEH+zKI9pni59E=; b=IZjCrp0JZKr949hdmcBZvKxr
	vLqDYDKJuTRLSR1Mhv1Irtler8DDGiHXpueH9oOYjQwZ1q5V5x47IUHkUgEfthMO
	5XTT4bQ2ZirByjWWysTZkrypLKmBDpqrXnbHxgB3ioygSNIr739FaxcsfU670s2t
	PrW/gnzNnXNJQoz5bWOqhi6rIqWGx0GpJnsF0tXK5N0g8BG+28ih4QfNkXsIEpSd
	Gt7M0EhvCRZ2bOmk1A5UFAiFTHTg8T5H741XYY9iZAj5bPecqKjuEfwRAkcufQZv
	kBvJintHg53dx8p1v4zTIISPuEp+A523uGJbqwFCsLrPvK7YoVZ66+UTX+2okQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jryhjveq5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 21:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1798174804; bh=Eco7NwS0p9u7IwLim5XCEgCA3IKNWndzkOZOlwkPAE0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Jf5nxStnKJoHtfyRvn+L0U1qNd6jM2Yh2iaG0QuZxfV7Rfnf54RO/ssvIIlaAYfh+
	 ghEytqP4Yk8sqZMSTHKLeMRq3XZHIBwPyAlpr6a7Y4amakJjKgwnVeQxQnyQcNOuXi
	 N5BHu9BlsCXMf4WpRI9ZlmDqfUsnGFvRW7aM3xG//NVWqpMzmCPSRwB3o5Ot6ZQdeA
	 0W+NTm1VkRRlNbBXnNzRYdjtvC3LcOIC4fNOvna1LO5GDNAOjsl2w1eAA0POnZyDxI
	 IuFQd7BY8DmR2L1pDS0fUiCzNGNND201pA+BZwwXDKT5zgMqoCtIMuGDub8dz+8AuZ
	 8ZCSbrLVmi5AA==
Received: from mailhost.synopsys.com (eudc-mailhost2.synopsys.com [10.213.161.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id BC464401B0;
	Fri, 25 Dec 2026 05:00:03 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.13.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id 34A62C02E6;
	Fri, 25 Dec 2026 05:00:00 +0000 (UTC)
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
Subject: [PATCH v5 4/5] spi: dw-g2: Add support for SPI-NAND devices
Date: Fri, 25 Dec 2026 10:29:14 +0530
Message-ID: <20261225045916.410247-5-prakriti@synopsys.com>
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
X-Proofpoint-ORIG-GUID: t2h-TJElhgu-5145cZgYQNdb3iLQ5DA9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOSBTYWx0ZWRfXzHRLc8i4P3/M
 DcyeaZyH5YksE0kiNAATzBHo8ogE0LyXG6jLxt5u8SAXJ4uWFswqZ4HPe8npE+XMMGTAfQJIPg9
 cvCcy9hBfbA0wcax1t60ZdCdSMEPjsQ=
X-Authority-Analysis: v=2.4 cv=FKOOVOos c=1 sm=1 tr=0 ts=6b2df854 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22 a=jIQo8A4GAAAA:8
 a=yaF_xUL-lyrZJLe7PQEA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOSBTYWx0ZWRfXyfP4zO6tXYdq
 /PhRdXYxDFCP8aAkEDh8PwOthEEmYF475V3JsCO9PQGv2vlPkR7I9LjCFA59FrVsT35YyCSpsCH
 7f7v1KMZ0HJuG0ha5bXXfrUSjAAVxHX5wR2tUgvAWp05HdndI7x6et9EV1pHSSXG0YJ/bzMAlmS
 CiVDAgaaYbX0bQ9Fr71gSGGKbEWRTxsxnqVqWetC335hk9CdBggziIl+YqGIZSyTbeIWiebOD2w
 h372zrFx9SFsgA1q0TGLfNHJ/7pfmeNnA++GxEKhFVlojyhaFuXq1OwetI1RiUuYhdcBgTFiSvW
 fYzypxB4LtWizBArjWUN69xu/SPCIdtb3ctI7fQzBQviDusYVYseAcwBl3K5j3ruKvVhjw5QrdJ
 GqCM/09g0wyaYiTwMaDJylZzKGkdnYsAbnPyw3p09vkMAnOHbiDiWX0jCA71/7RYsETMQlJLc02
 HA1DdSSWrvgY5xR+rGA==
X-Proofpoint-GUID: t2h-TJElhgu-5145cZgYQNdb3iLQ5DA9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 spamscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 suspectscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612250019

Validate SPI-NAND style operations in supports_op() so that spi-mem
only hands the driver operations the hardware can frame:

- DTR is accepted for Dual/Quad/Octal reads that send the instruction
  in SDR and address, dummy and data in DDR (1S-xD-xD), with a non-zero
  dummy phase. Full-DTR protocols are rejected because writes and
  command-only ops always use the standard frame format, and a flash
  switched to e.g. 8D-8D-8D would need every op in that protocol.
- Enhanced reads need a multi-wire data phase, and any multi-wire
  command or address phase must use the same width, as CTRLR0.SPI_FRF
  selects a single width for all enhanced phases.
- Addresses are limited to 4 bytes and dummy cycles to WAIT_CYCLES.

Advertise DTR in mem_caps. DDR reads use a baud divider that is a
multiple of 4 and sample on the data strobe only when the flash
provides one. Cap enhanced reads at the RX FIFO depth so each read
completes within one chip select assertion.

DDR is only accepted in SPI modes 0 and 3, and data strobe sampling
only in mode 0. SDR reads keep a baud divider of at least 2, since a
divider of 1 in receive-only mode needs strobe sampling.

SPI-NAND register operations also need extra chip select high time
before each command; without it ID and feature reads fail on W25N01JW.
Whether a chip select hosts a SPI-NAND is cached in setup().

Signed-off-by: Prakriti Sharma <prakriti@synopsys.com>
Signed-off-by: Siddhant Kumar <sidkumar@synopsys.com>
---
 drivers/spi/spi-dw-g2-core.c | 167 ++++++++++++++++++++++++++++-------
 drivers/spi/spi-dw-g2.h      |   4 +
 2 files changed, 138 insertions(+), 33 deletions(-)

diff --git a/drivers/spi/spi-dw-g2-core.c b/drivers/spi/spi-dw-g2-core.c
index 68b827656465..f37f74159cc8 100644
--- a/drivers/spi/spi-dw-g2-core.c
+++ b/drivers/spi/spi-dw-g2-core.c
@@ -212,6 +212,8 @@ static int dw_spi_g2_setup(struct spi_device *spi)
 	 * block and only use transfer_one(), which programs it per transfer.
 	 */
 	if (native) {
+		dws->is_nand[dws->cs] = spi->dev.of_node &&
+			of_device_is_compatible(spi->dev.of_node, "spi-nand");
 		dws->rx_sample_dly[dws->cs] = dw_spi_g2_rx_sample_dly(dws, spi);
 		dw_spi_g2_update_rx_sample_dly(dws, dws->cs,
 					       dws->rx_sample_dly[dws->cs]);
@@ -392,6 +394,35 @@ static inline bool dw_spi_g2_is_reg_op(struct dw_spi_g2 *dws,
 	       op->data.nbytes > 0 && total <= limit;
 }
 
+/**
+ * dw_spi_g2_dummy_cycles - Number of SCLK cycles in the dummy phase
+ * @op: SPI memory operation
+ *
+ * Two bits per line are clocked per cycle in DTR, so the dummy phase
+ * takes half as many cycles as in SDR.
+ *
+ * Return: dummy cycles, or -EINVAL if the phase is not a whole number of
+ * cycles
+ */
+static int dw_spi_g2_dummy_cycles(const struct spi_mem_op *op)
+{
+	u32 bits;
+
+	if (!op->dummy.nbytes)
+		return 0;
+	if (!op->dummy.buswidth || op->dummy.buswidth > 8)
+		return -EINVAL;
+
+	bits = op->dummy.nbytes * 8 / op->dummy.buswidth;
+	if (op->dummy.dtr) {
+		if (bits % 2)
+			return -EINVAL;
+		bits /= 2;
+	}
+
+	return bits;
+}
+
 /**
  * dw_spi_g2_bus_time_us - Twice the time to clock a number of bytes
  * @dws: Driver state
@@ -787,6 +818,15 @@ static int dw_spi_g2_reg_op(struct dw_spi_g2 *dws, const struct spi_mem_op *op)
 	for (i = 0; i < len; i++)
 		dw_spi_g2_writel(dws->regs, DW_SPI_G2_DR0, buf[i]);
 
+	/*
+	 * The command shifts out as soon as CS is asserted, so any extra
+	 * deselect time has to come before it. Back-to-back register ops
+	 * otherwise leave too little CS high time for SPI-NAND ID and
+	 * feature commands on W25N01JW.
+	 */
+	if (dws->is_nand[dws->cs])
+		usleep_range(10, 20);
+
 	dw_spi_g2_cs_assert(dws, dws->cs);
 
 	if (op->data.dir == SPI_MEM_DATA_IN) {
@@ -848,27 +888,19 @@ static int dw_spi_g2_indirect_read_setup(struct dw_spi_g2 *dws,
 	u32 ctrlr0 = dw_spi_g2_build_ctrlr0(dws, DW_SPI_G2_CTRLR0_TMOD_RO,
 					    dw_spi_g2_get_frf(op));
 	u32 spictrlr0 = 0;
-	u32 dummy_cycles = 0;
+	bool ddr = op->addr.dtr || op->data.dtr;
+	/* Data strobe sampling is only defined for SPI mode 0 */
+	bool strobe = op->data.dtr && dws->dqs &&
+		      dw_spi_g2_mode0(dws->curr_spi);
+	int dummy_cycles;
 	int tt;
 
-	if (op->dummy.nbytes) {
-		if (!op->dummy.buswidth || op->dummy.buswidth > 8) {
-			dev_err(dws->dev, "Invalid dummy buswidth %u\n",
-				op->dummy.buswidth);
-			return -EINVAL;
-		}
-		dummy_cycles = (op->dummy.nbytes * 8) / op->dummy.buswidth;
-		/*
-		 * In DTR mode two bits are clocked per cycle, so the dummy
-		 * phase needs half as many controller cycles as in SDR mode.
-		 */
-		if (op->data.dtr && dummy_cycles)
-			dummy_cycles /= 2;
-		if (dummy_cycles > DW_SPI_G2_SPI_CTRLR0_WAIT_CYCLES_MAX) {
-			dev_err(dws->dev, "Dummy cycles %u exceed maximum %u\n",
-				dummy_cycles, DW_SPI_G2_SPI_CTRLR0_WAIT_CYCLES_MAX);
-			return -EINVAL;
-		}
+	dummy_cycles = dw_spi_g2_dummy_cycles(op);
+	if (dummy_cycles < 0 ||
+	    dummy_cycles > DW_SPI_G2_SPI_CTRLR0_WAIT_CYCLES_MAX) {
+		dev_err(dws->dev, "unsupported dummy phase: %u bytes on %u lines\n",
+			op->dummy.nbytes, op->dummy.buswidth);
+		return -EINVAL;
 	}
 
 	tt = dw_spi_g2_get_tt(op);
@@ -892,22 +924,16 @@ static int dw_spi_g2_indirect_read_setup(struct dw_spi_g2 *dws,
 
 	if (op->cmd.dtr)
 		spictrlr0 |= DW_SPI_G2_SPI_CTRLR0_INST_DDR_EN_MASK;
-	if (op->addr.dtr || op->data.dtr)
+	if (ddr)
 		spictrlr0 |= DW_SPI_G2_SPI_CTRLR0_DDR_EN_MASK;
 
 	/*
-	 * DTR mode with data strobe: set RXDS_EN and enforce mutual
-	 * exclusivity with the RX-delay sampling mode.
+	 * Sample on the flash data strobe only when the device drives one;
+	 * otherwise keep the RX sample delay, also for DTR reads.
 	 */
-	if (op->data.dtr)
-		spictrlr0 |= DW_SPI_G2_SPI_CTRLR0_INST_RXDS_EN_MASK;
-
-	if (op->data.dtr)
-		dw_spi_g2_apply_sampling_fields(&ctrlr0, &spictrlr0,
-						DW_SPI_G2_SAMPLING_DATA_STROBE);
-	else
-		dw_spi_g2_apply_sampling_fields(&ctrlr0, &spictrlr0,
-						DW_SPI_G2_SAMPLING_RX_DELAY);
+	dw_spi_g2_apply_sampling_fields(&ctrlr0, &spictrlr0,
+					strobe ? DW_SPI_G2_SAMPLING_DATA_STROBE :
+						 DW_SPI_G2_SAMPLING_RX_DELAY);
 
 	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR0(dws->cs), ctrlr0);
 	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR1(dws->cs),
@@ -920,7 +946,8 @@ static int dw_spi_g2_indirect_read_setup(struct dw_spi_g2 *dws,
 	 * which is only used for DTR reads, so SDR reads keep it >= 2.
 	 */
 	dw_spi_g2_program_baudr(dws, dw_spi_g2_op_freq(dws, op),
-				DW_SPI_G2_BAUDR_STEP_STD);
+				ddr ? DW_SPI_G2_BAUDR_STEP_DDR :
+				      DW_SPI_G2_BAUDR_STEP_STD);
 	dw_spi_g2_update_ddr_drive_edge(dws, op);
 
 	dw_spi_g2_writel(dws->regs, DW_SPI_G2_TXFTLR, 0);
@@ -1097,19 +1124,85 @@ static int dw_spi_g2_indirect_write(struct dw_spi_g2 *dws,
 static bool dw_spi_g2_supports_mem_ops(struct spi_mem *mem,
 				       const struct spi_mem_op *op)
 {
+	struct spi_device *spi = mem->spi;
+	bool op_is_dtr =
+		op->cmd.dtr || op->addr.dtr || op->dummy.dtr || op->data.dtr;
+
 	/*
 	 * With a GPIO chip select spi-mem sends the op as a regular message,
 	 * and transfer_one() only drives a single line.
 	 */
-	if (spi_get_csgpiod(mem->spi, 0))
+	if (spi_get_csgpiod(spi, 0))
 		return dw_spi_g2_op_is_std_spi(op) &&
 		       spi_mem_default_supports_op(mem, op);
 
+	/* DDR is only defined for SPI modes 0 and 3 */
+	if (op_is_dtr && !(spi->mode & SPI_CPOL) != !(spi->mode & SPI_CPHA))
+		return false;
+
+	if (op_is_dtr) {
+		/*
+		 * DDR framing only exists for Dual/Quad/Octal reads; writes and
+		 * command-only ops always use the standard frame format.
+		 *
+		 * The instruction could be sent in DDR too, but a flash put in
+		 * a full-DTR protocol (e.g. 8D-8D-8D) needs every op in that
+		 * protocol, including writes, so only accept reads that send
+		 * the instruction in SDR and address, dummy and data in DDR
+		 * (1S-xD-xD). One enable bit covers address and data, and a
+		 * DDR read needs at least one wait cycle.
+		 */
+		if (op->data.dir != SPI_MEM_DATA_IN || op->cmd.dtr ||
+		    op->cmd.buswidth != 1 || op->cmd.nbytes != 1)
+			return false;
+		if (op->data.buswidth == 1 || !op->data.dtr)
+			return false;
+		if (!op->addr.nbytes || !op->addr.dtr ||
+		    op->addr.buswidth != op->data.buswidth)
+			return false;
+		if (!op->dummy.nbytes || !op->dummy.dtr)
+			return false;
+	}
+
+	/*
+	 * cmd_only / indirect_write stay FRF_STANDARD. Reject multi-wire
+	 * or DTR data-out and command-only so spi-mem falls back to 1-1-1.
+	 * Multi-wire reads use the enhanced RO path when get_tt() works.
+	 */
+	if (op->data.dir == SPI_MEM_DATA_OUT ||
+	    op->data.dir == SPI_MEM_NO_DATA) {
+		if (!dw_spi_g2_op_is_std_spi(op))
+			return false;
+	} else if (!dw_spi_g2_op_is_std_spi(op)) {
+		int dummy_cycles;
+
+		if (dw_spi_g2_get_tt(op) < 0)
+			return false;
+
+		/* CTRLR0.SPI_FRF is one width for data and multi-wire cmd/addr */
+		if (op->data.buswidth == 1 ||
+		    (op->cmd.buswidth > 1 &&
+		     op->cmd.buswidth != op->data.buswidth) ||
+		    (op->addr.nbytes && op->addr.buswidth > 1 &&
+		     op->addr.buswidth != op->data.buswidth))
+			return false;
+
+		/* indirect_read() pushes the address as one 32-bit FIFO entry */
+		if (op->addr.nbytes > 4)
+			return false;
+
+		dummy_cycles = dw_spi_g2_dummy_cycles(op);
+		if (dummy_cycles < 0 ||
+		    dummy_cycles > DW_SPI_G2_SPI_CTRLR0_WAIT_CYCLES_MAX)
+			return false;
+	}
+
 	return spi_mem_default_supports_op(mem, op);
 }
 
 /*
  * Controller capabilities advertised to the spi-mem core:
+ *   - .dtr: 1S-xD-xD reads, see dw_spi_g2_supports_mem_ops().
  *   - .per_op_freq: BAUDR is reprogrammed at the start of every op, so
  *     op->max_freq may differ from mem->spi->max_speed_hz.
  *   - .no_cs_assertion: without clock stretching, the native chip select
@@ -1117,6 +1210,7 @@ static bool dw_spi_g2_supports_mem_ops(struct spi_mem *mem,
  *     across FIFO-sized chunks.
  */
 static const struct spi_controller_mem_caps dw_spi_g2_mem_caps = {
+	.dtr = true,
 	.per_op_freq = true,
 	.no_cs_assertion = true,
 };
@@ -1134,6 +1228,10 @@ static int dw_spi_g2_adjust_mem_op_size(struct spi_mem *mem,
 	/*
 	 * Standard-SPI ops are sent by reg_op() as one TR/TO FIFO stream:
 	 * cmd + addr + dummy + data must fit the FIFO in a single fill.
+	 *
+	 * Enhanced reads must fit one CS assertion (RX FIFO depth). Hidden
+	 * driver-side chunking would toggle CS mid-read; let spi-mem /
+	 * spinand advance the address.
 	 */
 	if (dw_spi_g2_op_is_std_spi(op)) {
 		u32 hdr = op->cmd.nbytes + op->addr.nbytes + op->dummy.nbytes;
@@ -1142,6 +1240,8 @@ static int dw_spi_g2_adjust_mem_op_size(struct spi_mem *mem,
 		if (hdr >= fifo)
 			return -EINVAL;
 		limit = fifo - hdr;
+	} else if (op->data.dir == SPI_MEM_DATA_IN && dws->fifo_len) {
+		limit = min(limit, dws->fifo_len);
 	}
 
 	if (op->data.nbytes)
@@ -1164,6 +1264,7 @@ static int dw_spi_g2_exec_mem_op(struct spi_mem *mem,
 
 	dws->cs = spi_get_chipselect(spi, 0);
 	dws->curr_spi = spi;
+	dws->dqs = spi_mem_has_dqs(mem);
 
 	if (op->data.dir == SPI_MEM_NO_DATA) {
 		if (!dw_spi_g2_op_is_std_spi(op))
diff --git a/drivers/spi/spi-dw-g2.h b/drivers/spi/spi-dw-g2.h
index c34a46a3d872..4cd6526c95b1 100644
--- a/drivers/spi/spi-dw-g2.h
+++ b/drivers/spi/spi-dw-g2.h
@@ -279,6 +279,10 @@ struct dw_spi_g2 {
 	/* Per-CS RX sample delay (in SSI clock cycles) */
 	u8			rx_sample_dly[DW_SPI_G2_MAX_CS];
 	u8			cur_rx_sample_dly[DW_SPI_G2_MAX_CS];
+	/* Device on each CS is a SPI-NAND, cached at setup() */
+	bool			is_nand[DW_SPI_G2_MAX_CS];
+	/* Current spi-mem device drives a data strobe (DQS) */
+	bool			dqs;
 
 	/*
 	 * IRQ-driven transfer_one() state (spi-mem stays on polled FIFO).
