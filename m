Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234868;
	b=oqXiDMy8XIGRvpv/Q8DLjZNIddRquk2StuCdFaEamI0FdF4kJTi5XxV/+I5EWlf16gkt
	 hVRtE1pz58VxxgvpJqwLwnXYA6E7nkiu9Sf7cfro6eHBCCp57rP5G4JYg1Q0TxUDBSj4j
	 vjiGFalGo/54hL0tntMAq67TPvMenqTmH/pcm1kPa5/WDEk3Q9nhPEB31lNTE+KdalYI6
	 m93gdi83tJIx9GM4iCnGj2Cpa9/SxhwtFaajbSlvGWKWCYITnNSmwe0nSUZH5VBRB0/AI
	 oTbGoxdEhC4knYpVwpL/XO3d2GWvzC/TLIg4WmM4B5kICuu4vGCPyhUiC5oR17wfysw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234868;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Lx2Nz7o1K00XflQc3vovXsCnhMfConqpu1PoUWYYTAE=;
	b=wynpeNmAtXeodwWjNWeM5uZdAy8w9OAL4cQsaDkLvcCHkmwWa845jdod8aoyMbLC1I3Q
	 b2KDSHQyQt+tcBHxtsxCFhLLnFgEy76w/A78O3RRwISoswx5OWCCT2z/gprHoXwZngGoL
	 bRckDTbjwgj1pTPgvHy8JAVpN1j5po5XAa7WUOxDlIEri2aQxfLnLZAHiga5TeT9zpNMB
	 H90t6UVcBgzEQmlYZeE5+ihZyBq5kBaE3lQYpj+RhXWoPX4jKFwq4jGelwcsDJR3S8/ZX
	 bYbfYh0EwpaFOfV0wvosKGTFdiDhp6p3HYidPZflm6iUOhCgFmEZPcIfB0uupP+JgoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4F9606A68B;
	Wed,  2 Dec 2026 18:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED4F9606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1404:c8fc:172c:e560:a116:623] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xYok1-00BMcl-0M;
	Wed, 02 Dec 2026 19:07:41 +0100
From: John Crispin <john@phrozen.org>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Ray Liu <ray.liu@airoha.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	devicetree@vger.kernel.org,
	lei.dong@airoha.com,
	Linqi.zhang@airoha.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-spi@vger.kernel.org,
	Rajeev.kumar@airoha.com,
	upstream@airoha.com,
	Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com
Subject: [PATCH 2/2] spi: airoha: add support for AN7589
Date: Wed,  2 Dec 2026 19:07:35 +0100
Message-Id: <20261202180735.3591430-3-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202180735.3591430-1-john@phrozen.org>
References: <20261202180735.3591430-1-john@phrozen.org>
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

The AN7589 NFI takes a 36 bit DMA address: the upper 4 bits go into a
second register at 0x88. Add match data with the width of the DMA
address, use it for the DMA mask and write the upper register only on
the AN7589, so the EN7581 and EN7523 never touch an offset they do not
document.

Signed-off-by: John Crispin <john@phrozen.org>
---
 drivers/spi/spi-airoha-snfi.c | 51 +++++++++++++++++++++++++++++------
 1 file changed, 43 insertions(+), 8 deletions(-)

diff --git a/drivers/spi/spi-airoha-snfi.c b/drivers/spi/spi-airoha-snfi.c
index 95bfde7c8e7f..ba2bf11e7f03 100644
--- a/drivers/spi/spi-airoha-snfi.c
+++ b/drivers/spi/spi-airoha-snfi.c
@@ -132,6 +132,8 @@
 #define REG_SPI_NFI_STA				0x0060
 #define REG_SPI_NFI_FIFOSTA			0x0064
 #define REG_SPI_NFI_STRADDR			0x0080
+#define REG_SPI_NFI_STRADDR_2			0x0088
+#define SPI_NFI_STRADDR_2_ADDR_HI		GENMASK(3, 0)
 #define REG_SPI_NFI_FDM0L			0x00a0
 #define REG_SPI_NFI_FDM0M			0x00a4
 #define REG_SPI_NFI_FDM7L			0x00d8
@@ -218,13 +220,33 @@ enum airoha_snand_cs {
 	SPI_CHIP_SEL_LOW,
 };
 
+struct airoha_snand_data {
+	u8 dma_addr_bits;
+};
+
 struct airoha_snand_ctrl {
 	struct device *dev;
 	struct regmap *regmap_ctrl;
 	struct regmap *regmap_nfi;
 	struct clk *spi_clk;
+	const struct airoha_snand_data *data;
 };
 
+static int airoha_snand_set_dma_addr(struct airoha_snand_ctrl *as_ctrl,
+				     dma_addr_t dma_addr)
+{
+	int err;
+
+	err = regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR,
+			   lower_32_bits(dma_addr));
+	if (err || as_ctrl->data->dma_addr_bits <= 32)
+		return err;
+
+	return regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR_2,
+			    FIELD_PREP(SPI_NFI_STRADDR_2_ADDR_HI,
+				       upper_32_bits(dma_addr)));
+}
+
 static int airoha_snand_set_fifo_op(struct airoha_snand_ctrl *as_ctrl,
 				    u8 op_cmd, int op_len)
 {
@@ -647,9 +669,7 @@ static ssize_t airoha_snand_dirmap_read(struct spi_mem_dirmap_desc *desc,
 	if (err)
 		goto error_dma_mode_off;
 
-	/* set dma addr */
-	err = regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR,
-			   dma_addr);
+	err = airoha_snand_set_dma_addr(as_ctrl, dma_addr);
 	if (err)
 		goto error_dma_unmap;
 
@@ -836,9 +856,7 @@ static ssize_t airoha_snand_dirmap_write(struct spi_mem_dirmap_desc *desc,
 	if (err)
 		goto error_dma_mode_off;
 
-	/* set dma addr */
-	err = regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR,
-			   dma_addr);
+	err = airoha_snand_set_dma_addr(as_ctrl, dma_addr);
 	if (err)
 		goto error_dma_unmap;
 
@@ -1051,8 +1069,23 @@ static const struct regmap_config spi_nfi_regmap_config = {
 	.max_register	= REG_SPI_NFI_SNF_NFI_CNFG,
 };
 
+static const struct airoha_snand_data airoha_en7581_snand_data = {
+	.dma_addr_bits = 32,
+};
+
+static const struct airoha_snand_data airoha_an7589_snand_data = {
+	.dma_addr_bits = 36,
+};
+
 static const struct of_device_id airoha_snand_ids[] = {
-	{ .compatible	= "airoha,en7581-snand" },
+	{
+		.compatible	= "airoha,an7589-snand",
+		.data		= &airoha_an7589_snand_data,
+	},
+	{
+		.compatible	= "airoha,en7581-snand",
+		.data		= &airoha_en7581_snand_data,
+	},
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, airoha_snand_ids);
@@ -1073,6 +1106,7 @@ static int airoha_snand_probe(struct platform_device *pdev)
 
 	as_ctrl = spi_controller_get_devdata(ctrl);
 	as_ctrl->dev = dev;
+	as_ctrl->data = device_get_match_data(dev);
 
 	base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(base))
@@ -1114,7 +1148,8 @@ static int airoha_snand_probe(struct platform_device *pdev)
 		}
 	}
 
-	err = dma_set_mask(as_ctrl->dev, DMA_BIT_MASK(32));
+	err = dma_set_mask(as_ctrl->dev,
+			   DMA_BIT_MASK(as_ctrl->data->dma_addr_bits));
 	if (err)
 		return err;
 
-- 
2.34.1

