Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633932;
	b=PnVxDTtp5LWvQqEhzJk2wsNDUUBESCNclnMIxitaUD0emgahrt5UGT+48rQOXY7ABctt
	 egn/r3UlW7yvTDAWs9GcE46NLBLCaBJAPvTFsWD1NMcEOhwAiaKXuCrpedTs7sY3NmeRQ
	 x29NDN9nJ7+R+0JIgeihO6rTRpPMy/PAWa+7Vz4PuL+kT1ckN9InKAhS6Syqi0oXUlNeK
	 EGNfO/mEN75Ut3u9jntBZyHRU2etMMutlgqdljh8I1BmmFJlR1UAhSSQLR3z2lT8dtK6q
	 9D+QDwu+bl0N4Z0tuy144U+zUXc3O6+1mZ3fSvUlWak4vjeBmsnUIg2npLGqSFcGWAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mGPfZKnA+MeKJGAvPDXHirPvzcH/K/rktnWEvKLAiNI=;
	b=pwAhIa7SD+lwL6kRZVjBo5K0VvHw9nRSmc/cLKCCrhrTGZ6FksP3fqxepQEdzoPBQBb7
	 53Ic17xWGwyZsPH9uTFt3n16w1oVTfuegtna5j1mk5d1TKMfnLLjIT5kADwifpXdiSS3u
	 Wyl0E8WVoQeA+AAmercje3nSfiHHw2WXACYGTENHmLJNPB5FZbH9DYoP2Dy6zwXNQzpn2
	 fbDYwRPwIDAauhWvd0LouuA+Grnd1JOq5gmV4sKObbzdNryTT/0Qn9Wg1d9RBhxI7RTA4
	 YJ0R7Tq9HlD1aacpbCivX/sDT+LYcOqRe9e/q+gQzSr5zqPpA7KAn5XKIYto8hk9DLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=D17WNiW4;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=PWXX3NH+;
	arc=none smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6154606A685;
	Mon,  7 Dec 2026 08:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6154606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=D17WNiW4;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=PWXX3NH+
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76it8T2540495;
	Mon, 7 Dec 2026 00:58:47 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfptdkimsnps;
	 bh=mGPfZKnA+MeKJGAvPDXHirPvzcH/K/rktnWEvKLAiNI=; b=D17WNiW4IlQA
	hsl+IZhC/0amHSklnbJqqyH/SC5slZ1ccQyGzfX0L8+F+0pb8LJ9HcwCXtmpSyTV
	o73/wuZHtgygB9/UH2KqnVZMGPriwzckP9Z5MO5XFnMsXuaeWODVNh7LVNsbkORW
	0nlAwVCBFf+7niiasiz70TWL/aRzjCZWEmDrKZMAA/ZQB9kIZz2dMsnfEgjGpn/c
	QZ1Ds/uWtoL0aNm03Y6QknFAowBz6e34FyYhu4c7ogX7mwKJAjMfJV4TPXtM+WKN
	9ylXNBi0PWLF0RdJWX/URZiQwUSnU9rj/OQg+mpxTIKFQCSBgBL+60J+FFKaeTa5
	r5N+JjtNAA==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4jcj4jr0hc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 00:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796633926; bh=p1O8K7lW0iEapavRMFrej/KpmHbhwPw1mldRRJGqUWE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PWXX3NH+IccRcfGCpX0Q/IbuSMRxrUeWK64xvLsw2jVJtWamG0QO2Q7RX2Q2Rg7AG
	 +pBMWEqOsHFo0VOdMlP3gLKyJOK3KOT2Gqvx1K+MRnu23laYIiimQ8OYzxh3UlR36K
	 Hqz6MfzbFJZDkDTLStcHoZ6Tz3kz38J52MwkYO3iSCj6Eh4fSzW2vwYBe2otJ8HEo5
	 C1fdeVvkIcuVSoktC5JQlRd1VM5IpPIKvLN7QjIMlij6Fankat/p2irF8kirRFaFPc
	 hLlTK0ovOlrHuoP8mND1214AFzlvSNoZHfygkwpbRucYRBu07Li26pDjBrSNHHR1Z0
	 BOCPuTSEcoxRg==
Received: from mailhost.synopsys.com (eudc-mailhost1.synopsys.com [10.213.161.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 411AF4083F;
	Mon,  7 Dec 2026 08:58:46 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.13.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id 6B8FBC16E3;
	Mon,  7 Dec 2026 08:58:41 +0000 (UTC)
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
Subject: [PATCH v3 4/5] spi: dw-g2: Add support for SPI-NAND devices
Date: Mon,  7 Dec 2026 14:27:27 +0530
Message-Id: <20261207085728.190151-5-prakriti@synopsys.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: FugtrHJBnPRZWW2Jp82IW2mXiIDbmBrW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNSBTYWx0ZWRfX/6IRlo1wgyWZ
 b9G3PhW8xmhUU1Ptrybac1Wc16xRJxveQjA313ImnsK6GOWdnJHY3NsieS/fP/nMdAbAJdRWW2v
 7C6CzOaXRHk1ZM23XMaTvMou7LmtVQQ=
X-Authority-Analysis: v=2.4 cv=ZZOIpcVA c=1 sm=1 tr=0 ts=6b167547 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22
 a=jIQo8A4GAAAA:8 a=8aGhXBhOOW6ABzqiwIsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: FugtrHJBnPRZWW2Jp82IW2mXiIDbmBrW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNSBTYWx0ZWRfXw40EEY7dBKVG
 daJSq+NpmdFGpA3QFpNUxwmSTb0E7cCXIBIyGQ8CFZgzY3vJWoB1fIiIn8q6UjtdY9BgDYaghgL
 MUtOBDeajhGc5jApfu3JdvlvDTdraxmv/2IdCdjj/WM/DFBsq47dSS1GT6WqVF0y+3AnVG1jn5e
 Cv4CjlnEQzg+4xicuQZK6TChZ7PqTwe7uWF+md9h+lwfBEweHOb1+oyPK9agrV6F6/2A5trR7Ly
 gx5up67O//e5vNYGYDE5iRXzpLLWn7TafycElSHB6Kphrt5gZIRLzJqkRdl6vFGB+v5LZ0NQTVb
 KJgtIZJrp0fD5IJyL+BQ+xdoyzMe+ac580H2X9J/Rxq2SlOeD4Y+W9pncEtbu+NmRMyqG1r3e3C
 6ZOqbR0nT7a/pf6P5ZXEgS3qBSDBsiphWQlPw2Bx0hsvvjil5AdyHOLat6u4F8AeWHxzfkEedSu
 go+8fxYlXx7030uv4GA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 bulkscore=0 priorityscore=1501
 spamscore=0 phishscore=0 impostorscore=0 malwarescore=0 adultscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612070025

Validate SPI-NAND style operations in supports_op() so that spi-mem
only hands the driver operations the hardware can frame:

- DTR is accepted only in enhanced modes, with every phase in DTR.
- Enhanced reads need a multi-wire data phase, and any multi-wire
  command or address phase must use the same width, as CTRLR0.SPI_FRF
  selects a single width for all enhanced phases.
- Addresses are limited to 4 bytes and dummy cycles to WAIT_CYCLES.

Advertise DTR in mem_caps, and cap enhanced reads at the RX FIFO depth
so each read completes within one chip select assertion.

SPI-NAND register operations also need a short delay after chip select
is asserted; without it ID and feature reads fail on W25N01JW.

Signed-off-by: Prakriti Sharma <prakriti@synopsys.com>
Signed-off-by: Siddhant Kumar <sidkumar@synopsys.com>
---
 drivers/spi/spi-dw-g2-core.c | 84 ++++++++++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/drivers/spi/spi-dw-g2-core.c b/drivers/spi/spi-dw-g2-core.c
index 12fefdfa2929..8468c0b3d475 100644
--- a/drivers/spi/spi-dw-g2-core.c
+++ b/drivers/spi/spi-dw-g2-core.c
@@ -338,6 +338,12 @@ static inline bool dw_spi_g2_is_reg_op(struct dw_spi_g2 *dws,
 	       op->data.nbytes > 0 && total <= limit;
 }
 
+static bool dw_spi_g2_spi_is_nand(struct spi_device *spi)
+{
+	return spi && spi->dev.of_node &&
+	       of_device_is_compatible(spi->dev.of_node, "spi-nand");
+}
+
 /**
  * dw_spi_g2_xfer_timeout_us - Timeout for clocking a number of bytes
  * @dws: Driver state
@@ -674,6 +680,15 @@ static int dw_spi_g2_reg_op(struct dw_spi_g2 *dws, const struct spi_mem_op *op)
 
 	dw_spi_g2_cs_assert(dws, dws->cs);
 
+	/*
+	 * SPI-NAND: short settle after CS before ID/feature reads.
+	 * Check the current device (not a sticky controller flag).
+	 */
+	if (dw_spi_g2_spi_is_nand(dws->curr_spi)) {
+		(void)dw_spi_g2_readl(dws->regs, DW_SPI_G2_SR);
+		usleep_range(10, 20);
+	}
+
 	if (op->data.dir == SPI_MEM_DATA_IN) {
 		/* TMOD=TR returns one byte per byte sent */
 		ret = dw_spi_g2_xfer_fifo(dws, NULL, 0, buf, len);
@@ -1045,11 +1060,73 @@ static int dw_spi_g2_indirect_write(struct dw_spi_g2 *dws,
 static bool dw_spi_g2_supports_mem_ops(struct spi_mem *mem,
 				       const struct spi_mem_op *op)
 {
+	bool op_is_dtr =
+		op->cmd.dtr || op->addr.dtr || op->dummy.dtr || op->data.dtr;
+
+	if (op_is_dtr) {
+		/*
+		 * DTR requires enhanced SPI modes (Dual/Quad/Octal).
+		 * Reject standard-width DTR since it has no practical use
+		 * and the hardware doesn't support it meaningfully.
+		 */
+		if (op->data.dir != SPI_MEM_NO_DATA && op->data.buswidth == 1)
+			return false;
+
+		/*
+		 * In DTR mode all phases must agree on DTR — reject
+		 * mixed STR/DTR within a single operation.
+		 */
+		if (op->addr.nbytes && op->addr.dtr != op->cmd.dtr)
+			return false;
+		if (op->data.dir != SPI_MEM_NO_DATA &&
+		    op->data.dtr != op->cmd.dtr)
+			return false;
+		if (op->dummy.nbytes && op->dummy.dtr != op->cmd.dtr)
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
+		u32 dummy_cycles = 0;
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
+		if (op->dummy.nbytes && op->dummy.buswidth) {
+			dummy_cycles = op->dummy.nbytes * 8 / op->dummy.buswidth;
+			if (op->dummy.dtr)
+				dummy_cycles /= 2;
+		}
+		if (dummy_cycles > DW_SPI_G2_SPI_CTRLR0_WAIT_CYCLES_MAX)
+			return false;
+	}
+
 	return spi_mem_default_supports_op(mem, op);
 }
 
 /*
  * Controller capabilities advertised to the spi-mem core:
+ *   - .dtr: the indirect paths program INST_DDR_EN / DDR_EN.
  *   - .per_op_freq: BAUDR is reprogrammed at the start of every op, so
  *     op->max_freq may differ from mem->spi->max_speed_hz.
  *   - .no_cs_assertion: without clock stretching, the native chip select
@@ -1057,6 +1134,7 @@ static bool dw_spi_g2_supports_mem_ops(struct spi_mem *mem,
  *     across FIFO-sized chunks.
  */
 static const struct spi_controller_mem_caps dw_spi_g2_mem_caps = {
+	.dtr = true,
 	.per_op_freq = true,
 	.no_cs_assertion = true,
 };
@@ -1069,6 +1147,10 @@ int dw_spi_g2_adjust_mem_op_size(struct spi_mem *mem, struct spi_mem_op *op)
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
@@ -1077,6 +1159,8 @@ int dw_spi_g2_adjust_mem_op_size(struct spi_mem *mem, struct spi_mem_op *op)
 		if (hdr >= fifo)
 			return -EINVAL;
 		limit = fifo - hdr;
+	} else if (op->data.dir == SPI_MEM_DATA_IN && dws->fifo_len) {
+		limit = min(limit, dws->fifo_len);
 	}
 
 	if (op->data.nbytes)
