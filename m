Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410719;
	b=jDcZZXMvwxbU3BZQXv/fcDZK5YuFbrU+FbTQYDEKXR9oHvM3xUI4+rtTSmf5QTZQ5Keo
	 6nNTJ0uHXC7xp2djQb8CmIi3YMC/suGQ/grYy+8PjjbnUi2oa/Y5//KQwNK/cnYsxMVwP
	 0P4BGqUd1W3ZadklRA+99ZP5StqIy4HR6enXQmp4x9GXvP7ofMU90C0XNScD1f4wWqcas
	 /y0hKVPbNyQmNnaWZEYkrfdnwqsy71zAfTgtXuQtGK7XOarC2EKNmVyBU4hmnKdFBrEyD
	 qKRUKz+eAkDdKC9/Y6QKFeZM2phj8FizT2E8MGMK3z5Wc7K+SNIo2PemRkeEVy2A1UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410719;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EPgbVTohpl9/1edCrAWU/Zt36pXgabrG3aZJCVdqhkc=;
	b=Tj/QG/Tt5Uof4SJuOZ6RNXzStUYI5UsvOpDX/KrSJPM0zYR0tAJnolgyZg9TfK8fZaxw
	 D78LHJk9WHLpmWiT8lhyok6wgG33BHjv12usDldEeRxEWUcMPGDuPBVhtVvO1E22j3vg9
	 5tB8S+p+PS3VJt4a+St8ortpbArgd0DVT11lCyKuvDWehSFAxPTyf47ftNV2JDt1ollDW
	 ytyduZMmTOYyimHqyBSJsilNWhJrUAKwHC/OyAwGcnR7GQn95WFHUvPPQIEEQnfbA3SXo
	 FStWq4kurQq7fwAKoXevLI61x3Px9udLtDhyZN/D211xwzdJN5fCFXfqisO+YS1d5Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC26606A32D;
	Fri,  4 Dec 2026 18:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DC26606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1400:b6fc:7b90:6b35:724f:c910] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xZYUI-00Cits-27;
	Fri, 04 Dec 2026 19:58:30 +0100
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
Subject: [PATCH v2 2/2] spi: airoha: add support for AN7589
Date: Fri,  4 Dec 2026 19:58:23 +0100
Message-Id: <20261204185823.3797250-3-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204185823.3797250-1-john@phrozen.org>
References: <20261204185823.3797250-1-john@phrozen.org>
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
Changes in v2:
- Fail the probe when there is no match data (Mark).

 drivers/spi/spi-airoha-snfi.c | 53+++++++++++++++++++++++++++++------
 1 file changed, 45 insertions(+), 8 deletions(-)

diff --git a/drivers/spi/spi-airoha-snfi.c b/drivers/spi/spi-airoha-snfi.c
index 95bfde7c8e7f..aa4b56d1d5cb 100644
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
@@ -1073,6 +1106,9 @@ static int airoha_snand_probe(struct platform_device *pdev)
 
 	as_ctrl = spi_controller_get_devdata(ctrl);
 	as_ctrl->dev = dev;
+	as_ctrl->data = device_get_match_data(dev);
+	if (!as_ctrl->data)
+		return -ENODEV;
 
 	base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(base))
@@ -1114,7 +1150,8 @@ static int airoha_snand_probe(struct platform_device *pdev)
 		}
 	}
 
-	err = dma_set_mask(as_ctrl->dev, DMA_BIT_MASK(32));
+	err = dma_set_mask(as_ctrl->dev,
+			   DMA_BIT_MASK(as_ctrl->data->dma_addr_bits));
 	if (err)
 		return err;
 
-- 
2.34.1

