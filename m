Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006440;
	b=zRU4OxVbg8w5SelslaAYox7eswNAc2dlyvAlqSaMuG9eIP4JTLL8Fkr6YmjrmiC3HwLY
	 J82t4mqj/Qp6nktGibOSy2cyYh6f727m7P2ieSz4G6TWncvpwjkSRf0p6x26RLSsJCMHW
	 CYQP4ikcFkP/qeU4W2qkptlK1k+xo+og5ge8eczQ1EGFzXoNTzGgHZU0EM/Ois0iBkyPE
	 x+P8w9643HpDqRzkBunV6ShV0UoDuk3tWn8ka56YIzrmRT1+WR+lc4gWvsAqKRMwAg5q5
	 3nx2zNFzVGqFlvRWQIJu6AnHyQn/djowaAX4YUrCDjaltsHvOJ1Mehcn7ZWOz4MWbsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t+H8QtH9ZJNOAjgwkBzielCT8rWqWssR+nugFLgeNU0=;
	b=mfYVwap/tIL4kfrxjJvtGS29IGCzxRGl4cmIkGZU3qAUAWk9L1EtXnZtmDda4bU/CmV2
	 if/fpTjenVZPQxFLaBUN9Ybd/nookBkpEa9JcL5+9vblu05w+w55XcVe+8/zAgsROjklB
	 i6k4z9CCUx4hOQezPtO9fNw2QdbeX4bjpNAfi7nyvTNwi+WxgeDdMRY6yWV5fVP8BRadj
	 hJtgq5qdqDbycCdBUZpxvUw4qIirvCKkaA+qkzln3Po4GfxrtsospLfStVkm7Jxt13esN
	 WZBdYEyXtl21jlAc0nxO9Zc2k7jGAthJ5JV6ikq3LUztCcbLQrnr4jmMj5malzElCiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=JMcNEamY;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=ifYG9UJs;
	arc=none smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E376F606A33C;
	Mon, 30 Nov 2026 02:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E376F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=JMcNEamY;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=ifYG9UJs
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0iQMd2461065;
	Sun, 29 Nov 2026 18:40:15 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfptdkimsnps;
	 bh=t+H8QtH9ZJNOAjgwkBzielCT8rWqWssR+nugFLgeNU0=; b=JMcNEamYaJCS
	U4Fd5mq9woM9ucbhx7SNcGPrLTj+z8/xl/X/l/+mE6Ft4fco6fdFdfK9fqSiTHOd
	qyfJxNJHlknMQQbYZ9im+aGtHty7ehSCeXoY1J+WU3NoE1hH0UFXJ1wjbZAUrEMI
	PjO7O5XfdKBQ7Te1gow/OSF0axkfp9VgntLQMV/0oz4iMRdffPvLr4HpQlVpdUkq
	UVzqWSYqi+lnkowEpP6+J0O9jnEWfcd6fTUneatE4NXxpI0AsLIbr+4docSXbT5D
	zwRhhRVhSxzwpZFLG2I/A/WY2tPoPhe9uVd+F/Mjz+sVA2kNSpnHhxGAb0oTUutK
	9JV0RBky5g==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4j7xfkukct-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 18:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796006414; bh=velCAHU/3LiISTlhCGg4cpDaL5Y0uXsoD2iNG3CCkkc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ifYG9UJs2zqXIx59vrvQCo5ucjs0yYfeWLK/1QVYUxbJ0YRRkkBiamfk0OxImwThF
	 Jpvh9BMbZZPpqfs0qUolTakuNrLHCWKueKHs1F8Mj4FTajpAvfP7HtMQCLCCDSDjLZ
	 2YSd8+SEbqrHcFoOzuxMJTjY4qowbAp8xkJTIS4YJaBykE2zwhdgHkCYrd1Oeut3Wv
	 Qd894gGjjFG1DCkIJPCcnDNAItKeZEX+Llh2SM9R+9adqwwdcCXdv9aX9cE5bVyYON
	 Qep1CTpsH8oY/jsCA3fRmYsFmaDPmLK8AU8/7EahiUTzDMmNAjUIX8x09pd6sQNCVn
	 G3N6FumX0djUg==
Received: from mailhost.synopsys.com (eudc-mailhost2.synopsys.com [10.213.161.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id EBF244024D;
	Mon, 30 Nov 2026 02:40:13 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.11.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id 7CBA2C1474;
	Mon, 30 Nov 2026 02:40:08 +0000 (UTC)
X-SNPS-Relay: synopsys.com
From: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
To: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org,
        Siddhant Kumar <Siddhant.Kumar@synopsys.com>,
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Nelson Costa <Nelson.Costa@synopsys.com>,
        Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Subject: [PATCH v2 4/5] spi: dw-g2: Add support for SPI-NAND devices
Date: Mon, 30 Nov 2026 08:09:38 +0530
Message-Id: <5f3488118892b90457aeb5696b7a003e4cef274a.1795683279.git.prakriti@synopsys.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1795683279.git.prakriti@synopsys.com>
References: <cover.1795683279.git.prakriti@synopsys.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAxMCBTYWx0ZWRfX2nCyUeokTAES
 ZeJNXHjDYuLIrtllWTigsm5E/5xCSr6bkkfWrxGbK6pldG57mBBNGA0PJeLVXop7Q0Sdthhjkuw
 wmLzqViwhwEJzSwmK2iqyYTYD8IxwhOd9cS9pTChV8H2lH+7NIBqa8A/29fcA0FnzGrCN4Ynbmg
 OKQOLapvrdTvbEdR115bRABSoPyBn/TWMJUT0RQ95ZNTp8ZVU0wGV6/P7GmdSu8f/O9GKN8DZJw
 sov83Qd3rIAc9LczQ/6S/Frpvx1RD6OYE5bEQLTes4K9oaB3HBeyRBsCR4zG1yCyAjpdpVi/4Yv
 A4BO7Y459P2k3UrRFDT42bK7fW5qHzrSdngB8yTkS4BvKHpCXo8+FfLBV15wk0avpoHhvRqzDJ3
 RJyR9XcRDKtspEMG+LGWNhoIfxb9urdRrmEy8bLeKfxJELTvqVkffz29v8H5vwlXSNoKLD3cptX
 TE6e6ToNg4yuep8KUaQ==
X-Proofpoint-GUID: XpNPak5qmyv8o1YCXadlYnIBrHMJBZcB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAxMCBTYWx0ZWRfX5jO9o4FBdmMc
 cmaAkYXFKVUPpRvkXtrFiU5meQP/3vM5d5vS1JKA1+gQXAQCAsivm1zQPWxd97NnSp4ISPVu3hb
 CPC/e3j/sizeVRoUaYEYuP4tkl22zTo=
X-Proofpoint-ORIG-GUID: XpNPak5qmyv8o1YCXadlYnIBrHMJBZcB
X-Authority-Analysis: v=2.4 cv=GtvXaU1C c=1 sm=1 tr=0 ts=6b0ce20e cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22
 a=jIQo8A4GAAAA:8 a=vBOX6Ck3QPabtMX4QAQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 adultscore=0 priorityscore=1501
 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2611300010

Enable SPI-NAND aware sizing and operation routing in the DW-G2 SPI driver.
SPI-NAND devices require precise chunk sizing for continuous reads without
hidden chunking, and operation routing to handle device-specific timing.
These changes allow proper operation with SPI-NAND while preserving
compatibility with other SPI memory devices.

Signed-off-by: Prakriti Sharma <prakriti@synopsys.com>
Signed-off-by: Siddhant Kumar <sidkumar@synopsys.com>
---
 drivers/spi/spi-dw-g2-core.c | 66 +++++++++++++++++++++++++++++++++++-
 1 file changed, 65 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-dw-g2-core.c b/drivers/spi/spi-dw-g2-core.c
index 88766706ef52..f50dcfe2d854 100644
--- a/drivers/spi/spi-dw-g2-core.c
+++ b/drivers/spi/spi-dw-g2-core.c
@@ -339,6 +339,12 @@ static inline bool dw_spi_g2_is_reg_op(struct dw_spi_g2 *dws,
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
@@ -675,6 +681,15 @@ static int dw_spi_g2_reg_op(struct dw_spi_g2 *dws, const struct spi_mem_op *op)
 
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
@@ -1049,13 +1064,62 @@ static int dw_spi_g2_indirect_write(struct dw_spi_g2 *dws,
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
+		if (op->data.nbytes && op->data.buswidth == 1)
+			return false;
+
+		/*
+		 * In DTR mode all phases must agree on DTR — reject
+		 * mixed STR/DTR within a single operation.
+		 */
+		if (op->addr.nbytes && op->addr.dtr != op->cmd.dtr)
+			return false;
+		if (op->data.nbytes && op->data.dtr != op->cmd.dtr)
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
+	} else if (!dw_spi_g2_op_is_std_spi(op) &&
+		   dw_spi_g2_get_tt(op) < 0) {
+		return false;
+	}
+
 	return spi_mem_default_supports_op(mem, op);
 }
 
 int dw_spi_g2_adjust_mem_op_size(struct spi_mem *mem, struct spi_mem_op *op)
 {
+	struct dw_spi_g2 *dws = spi_controller_get_devdata(mem->spi->controller);
+	u32 limit = DW_G2_MAX_CHUNK;
+
+	/*
+	 * Reads must fit one CS assertion (RX FIFO depth). Hidden
+	 * driver-side chunking would toggle CS and break SPI-NAND
+	 * continuous reads; let spi-mem / spinand advance the address.
+	 */
+	if (op->data.dir == SPI_MEM_DATA_IN && dws->fifo_len)
+		limit = min(limit, dws->fifo_len);
+
 	if (op->data.nbytes)
-		op->data.nbytes = min_t(u32, op->data.nbytes, DW_G2_MAX_CHUNK);
+		op->data.nbytes = min_t(u32, op->data.nbytes, limit);
 
 	return 0;
 }
-- 
2.34.1

