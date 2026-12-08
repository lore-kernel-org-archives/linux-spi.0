Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750619;
	b=xHQE04/+YiUDIUCaDdPFSWEKQnk0Og83DRkZWJlbjgR6KKcQiN/1Ac/P0vTybv+sulNT
	 /WHIXaxkBNirYfHRMdn8fvltTBp8gzKCtIZHK0xp53JzCBQ5oXAaJmfgegTlWOlBGRDg1
	 ys3Rsf0T2ZxLrvOALW9KPuYnpEbKmSuAjfAs8ZtnELPbr3kMGRn09d8WLZ75XnkDLB25c
	 YzpOL3nocL7AEFK54SE/0pVQsap3Mj9/KItB7MIEEfJba6/vzY4s/644Y/42pq/v17DaV
	 p1j+e29FrHNyl4qigzM0cjeVa+pQcvDqeqzC9qJfbGNTSJ+CuJo+FzAZsKAOde3Bl1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750619;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5xKAEGLJLU5iLYzeBtnm1SZR+vr4/ZiHhb5U9mupbzM=;
	b=VYxlICKrMBCLd6zdThQMeG34UQcKAKGHN/ko7c+CRoAl66PEY1KgJlWriJ4F17bZl4e5
	 c/pv+YqCsxtlFX2i88Kcsvbg5kRlEfUdSzSRbYsn8LejUYNHpiiSfi7H3AFRI9tnLsbCO
	 U+KrufBA1Euturre/zf0wOUwFM/FhFsa5jW4/+pK3xa1ZVe5B8iHyXZn3K5P+eIqjDPu0
	 BXkSfb4ECdZmPwzSQ1oXKktX6pzbokHjSrdA3QsiBb6bdy+7McBWbCpH9oEH4/FQdqTi9
	 DqO3SBXIVh60Y7p3SwxlKiiwSOAZqdwMuLF5KxVWDeKoKBVoyZsKgoe0aJnPYlldqeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A84606A31D
	for <linux-spi@vger.kernel.org>; Tue,  8 Dec 2026 17:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A84606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1401:46fc:cdb8:d0d6:9516:1710] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xayuP-00GHtf-01;
	Tue, 08 Dec 2026 18:23:21 +0100
From: John Crispin <john@phrozen.org>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Ray Liu <ray.liu@airoha.com>,
	Mark Brown <broonie@kernel.org>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	lei.dong@airoha.com,
	Linqi.zhang@airoha.com,
	linux-arm-kernel@lists.infradead.org,
	linux-spi@vger.kernel.org,
	Rajeev.kumar@airoha.com,
	upstream@airoha.com,
	Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com
Subject: [PATCH] spi: airoha: rename the upper DMA address register
Date: Tue,  8 Dec 2026 18:23:15 +0100
Message-Id: <20261208172315.714522-1-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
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

Name the register that holds the upper bits of the DMA address
REG_SPI_NFI_STRADDR_HIGH and its field SPI_NFI_STRADDR_HIGH. Split the
combined error and address width check of airoha_snand_set_dma_addr()
into two checks. No functional change.

Suggested-by: Lorenzo Bianconi <lorenzo@kernel.org>
Signed-off-by: John Crispin <john@phrozen.org>
---
Lorenzo reviewed v2 of the AN7589 series [1] after it was applied to
for-7.5 as commit 87992caa3f3b ("spi: airoha: add support for AN7589").
This patch has the two changes he asked for.

[1] https://lore.kernel.org/r/axQVXfr1cDKrTYtx@lore-desk

 drivers/spi/spi-airoha-snfi.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/spi/spi-airoha-snfi.c b/drivers/spi/spi-airoha-snfi.c
index aa4b56d1d5cb..46b31112662f 100644
--- a/drivers/spi/spi-airoha-snfi.c
+++ b/drivers/spi/spi-airoha-snfi.c
@@ -132,8 +132,8 @@
 #define REG_SPI_NFI_STA				0x0060
 #define REG_SPI_NFI_FIFOSTA			0x0064
 #define REG_SPI_NFI_STRADDR			0x0080
-#define REG_SPI_NFI_STRADDR_2			0x0088
-#define SPI_NFI_STRADDR_2_ADDR_HI		GENMASK(3, 0)
+#define REG_SPI_NFI_STRADDR_HIGH		0x0088
+#define SPI_NFI_STRADDR_HIGH			GENMASK(3, 0)
 #define REG_SPI_NFI_FDM0L			0x00a0
 #define REG_SPI_NFI_FDM0M			0x00a4
 #define REG_SPI_NFI_FDM7L			0x00d8
@@ -239,11 +239,14 @@ static int airoha_snand_set_dma_addr(struct airoha_snand_ctrl *as_ctrl,
 
 	err = regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR,
 			   lower_32_bits(dma_addr));
-	if (err || as_ctrl->data->dma_addr_bits <= 32)
+	if (err)
 		return err;
 
-	return regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR_2,
-			    FIELD_PREP(SPI_NFI_STRADDR_2_ADDR_HI,
+	if (as_ctrl->data->dma_addr_bits <= 32)
+		return 0;
+
+	return regmap_write(as_ctrl->regmap_nfi, REG_SPI_NFI_STRADDR_HIGH,
+			    FIELD_PREP(SPI_NFI_STRADDR_HIGH,
 				       upper_32_bits(dma_addr)));
 }
 

base-commit: eb24b7bb307a3f2d63dba3d89c5758f2fe44ea1f
-- 
2.34.1

