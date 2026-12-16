Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439908;
	b=34meD6MhM2j4urae/LC/4EjtVfWmbZJla8VaaETLADyhSnrADs58m2qMtoB21OeTKoTu
	 TH18aaSPcnwS52x95+dRJ6bJx8jGqMA15clTzUgjPEsVYSZNyAndgPYLhjNpJZmim1a2F
	 leDPno7cKA2HKLWOx9Uwn/6pau6iap9qovBIz+giPz7ibl7RVq3EAt19IWofI2k8EGNSx
	 B+YiF4JWxd3yctoXVlgpUecbNbbw1QMLiG8XRxlXNtdzpQrS+TVt+fVKgZfE4S0ZSpJts
	 1Ta7YAks1knJhf6s84+pF7IGYckmEA0s56Ii5ejwYrN4z1EiCOtCK3J6OBtSVhyS9HA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439908;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Wgvr+jWxVgaPCyD2AK13f2l28YaRgkBwKwiV6nJWgfw=;
	b=HJWeGo0bSGVa5VNAPPFaHDA7uFcegQUd2Q0MwUpnD0aRMTEGEfCOvHCnuMDhyufoqJUS
	 AM989k71VIMBxLxekFgOwbuInI8DvfIdQ5KQohmpp1VbR+BbA5QccC+OILO4ptJwPet/5
	 p3JeWMStX+lXcTfCYQjETv+5jD0T7g3pwGiyVK0+UjdnGxtVAI5aUc9ATYjblVO/erK64
	 RzELCpwiqNzjfDqvYbtu/TYNN29Z6kJUy0ZlR/0+jS6HoXViVloL7XPQh/5rKwmFRXVoV
	 qXbijRCTbkl1CE29iz/r9EjZK8SzySu0O115yDF77CLGQVZTV61JvSI9qJ8p9Q1dJtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NJ7dwgf0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.16
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011016.outbound.protection.outlook.com [52.101.57.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23FE4606A31D
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 16:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23FE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NJ7dwgf0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S657PNn7nSS+G8Lq84eJTeTHTwm0W4Ar6zcebRj4lSAIa3Adz3EMJjuN4HY+h6mmSg7UAskg9iQMviwEWiZSCdRagHLzQcNH7KIUqfh0/ByJ92NjsqHXaTZ6yEcuh6Frp3Ws60G9zmvcQ+anCsTp6Rq/Y2teHOD3xMdGMtkwZggbXmExZ1gM542GVG7a8Bo2pvVTcaXzcWrNY2aRLsXr6oa91HdDjwLty1ZTu5+eAxztQcgtGZALMpb4hlY9s8O+GyteJZ7DiPjEtIDxWvAD4tncjcvZ/L41/3cX3nH5voNKhSXlRPUfVAfY7FjUHeoXGF7RpSveuJo5gEpaHQ/71g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wgvr+jWxVgaPCyD2AK13f2l28YaRgkBwKwiV6nJWgfw=;
 b=CZsc6vIRrzKkQ/iBzBb0zjFfzjSOBJ1Ge4Niekx31VOKLzPCMoeG6xSd7h/X1kblobeLIrctEV1V9+z/STqYt9PzhrrM7L+cMhBdZR5IC9c0dxMIiPQ1pde+5XwvpyuBGuGjYGkmipVX/QDv0iEUrDAaJHSdnWDNWa4YuCMQiQn88rb5ool2zhgMd9F4J6mMPS7v9dlHITiGl4k7cOjLCIcGYdq6sSCfzSh+Fwkm2Ynj6SpsqftsoGHaaaRGv7rKsJbuJUveZxyIw7f1DkU7jkH625gam8HhO+7f1IfbncvOMx0B7NOYLOd2jH4umgz7GLvog5ZHI1tVNvJSzeAKtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wgvr+jWxVgaPCyD2AK13f2l28YaRgkBwKwiV6nJWgfw=;
 b=NJ7dwgf0kArLRkH1egZn5n3y6rZSnytKUfZyFj85ehGmEDdYMToimZwCOTDgbBJa8CGvnTqX1MehtV1xyehuBm/uNm1ilzOl8lrITNuz//I4oDhQNZgJjIX7mN60FT2UirB/busP5fD8yDJyvI8dBs+j7t0JNHBQk0SVqKgiPK4=
Received: from DS1P220CA0009.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:455::15) by
 CYXPR12MB9428.namprd12.prod.outlook.com (2603:10b6:930:d5::13) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.18; Wed, 16 Dec 2026 16:51:36 +0000
Received: from DM3PEPF000265C6.namprd03.prod.outlook.com
 (2603:10b6:8:455:cafe::35) by DS1P220CA0009.outlook.office365.com
 (2603:10b6:8:455::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 16:51:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265C6.mail.protection.outlook.com (10.167.23.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 16:51:36 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 10:51:35 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 08:51:34 -0800
Received: from xhdvnc306.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 10:51:33 -0600
From: Thippesh Bhadrappa <thippesh.bhadrappa@amd.com>
Date: Wed, 16 Dec 2026 22:21:24 +0530
Subject: [PATCH 1/2] spi: spi-cadence: Complete transfers on RX not empty
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261216-cadence-spi-target-fixes-v1-1-dc384c4f641f@amd.com>
References: <20261216-cadence-spi-target-fixes-v1-0-dc384c4f641f@amd.com>
In-Reply-To: <20261216-cadence-spi-target-fixes-v1-0-dc384c4f641f@amd.com>
To: Mark Brown <broonie@kernel.org>
CC: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, Srikanth Boyapally
	<srikanth.boyapally@amd.com>, Michal Simek <michal.simek@amd.com>,
	<git@amd.com>, <linux-spi@vger.kernel.org>
X-Mailer: b4 0.16.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C6:EE_|CYXPR12MB9428:EE_
X-MS-Office365-Filtering-Correlation-Id: 25bdeb3c-adf2-4df1-c9bb-08df5b94d8ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|23010399003|36860700016|1800799024|11063799006|261022075727099003|261022105027099003|261021123027099003|261026121527099003|261026140227099003|261021121427099003|18002099003|22082099003|56012099006|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vhMRcF+Ekd/TYmoqQJXDllRWVjD6ZRmtbVjgXVWDZt9NEMu72EmxmAoEABfnEQ/wUGiUkXk7ibPr9HQvFiHKZ5eZY5XFtMvVh+k2r93KXSAzwMlnyqBlT/0rGKXaACBfOowImp1zRrrqsv37DKIvw9Q6DP/WZU0nHDjDvn7inMlLTLG9c+NkBE3Xf7nJDLyk+/vghid64Qzto5RuJYoCBIQwa+voUT+XkN0FArMaUWPHOGwEtvX0HIVP8KjBRww9sPYhFlC6owhki4YX9VXKyH9C6mIfMVkxHuM/s+vTvVjDD0ZhFh0baZ1XlkR2WJmc/3cEoM3ZX9m8DAPXgRK52lb3snh128uoyKqgvtkuMSTGj0v38FVYzgXn3jJhT73jBw/v8gJ4JoDQeqTEkXstNbjGuErUGgbVNYKmeu7TY5aQjRZ7Rs8K/wu0s6h4hI6zP2MtP/XNqMHWP+MlACM2H7jtHdcIlTaIDOPM5cHrzS72jKoMvmdcIPrxtf5bcyhnW1vL/OdWbd8H4wQXAhzJHQkOvlHynE88O/yo3Kr3vubOSYAq7z7CrCi3l3Dvj2JCjew6qhKiPsRDQl/gZ8Q1urYxFx4meBSIdUoNYrNrQyj7HehMTFA5HsnB2vypuadO5ukxzf5+dNsN7gc8QwWIKLnDCZkOGOnV+5hISBuhg3ZKUpKtu/bANwF0D5ZfCkF3cEfOCcarawUErESpTsk8nw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(23010399003)(36860700016)(1800799024)(11063799006)(261022075727099003)(261022105027099003)(261021123027099003)(261026121527099003)(261026140227099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+ZM8nep+EtVx1SGQJHyN2BiGmudROYyhX4kz785+N7JYgCRsJ2n9/1XqR1mFFfYBbbaWA9mbmFOh/1TOee/l5mt7RCBLGhJbBSV26GOOqrG1bRioWuYaA780dCcLpKUkM+9xZ9YJTlBqclBEw4jBhOYC16fx7IpR2z/26iItSQlAVE/orQRIy0juk7H9wlr8116O/HoxCa6OZrngMwNxeJp4lfTKP1l7GmBiavDn6RJ/DI1xXIy3GCAuPbgO/KiOxiDoag1L0vNja/YUvcgErRigNBWkkaMNR9vn6heNgjKXEyh8WGen8LR59KXy8SCw5AKCqRu5HpqXvc9E7DUjjK0GhLsCVAKKxilCvJl62JV5DmalFDpgo9LgH6zBIlYoUuo1K5yF/2hIngh/CPStwv06YIcE+P6lpZpVWa2FEU+sRmP8SmkBV3/nwtEth0Dl
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:51:36.1855
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 25bdeb3c-adf2-4df1-c9bb-08df5b94d8ed
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265C6.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9428

The controller has a known limitation, described in Xilinx AR 65885:
its RX not empty status bit is not updated on every change of the RX
FIFO level. So at the end of a transfer the driver does not use it; it
waits a fixed 10 us after the last TX bytes and then reads the rest of
the RX data by count. With a slow clock, or in target mode where the
host drives the clock, the data may not be there yet and the end of the
transfer is lost.

Complete the transfer on RX not empty instead. As the AR recommends,
read the status register twice and use the second value, and do the
same in the RX FIFO flush at init. Mask the transfer interrupts,
including RX not empty, whenever a transfer starts, ends or is aborted.

Fixes: b1b90514eaa3 ("spi: spi-cadence: Add support for Slave mode")
Signed-off-by: Thippesh Bhadrappa <thippesh.bhadrappa@amd.com>
---
 drivers/spi/spi-cadence.c | 67 ++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 55 insertions(+), 12 deletions(-)

diff --git a/drivers/spi/spi-cadence.c b/drivers/spi/spi-cadence.c
index 6ea944ce2f29..88764155e51a 100644
--- a/drivers/spi/spi-cadence.c
+++ b/drivers/spi/spi-cadence.c
@@ -114,6 +114,8 @@
  * @is_decoded_cs:	Flag for decoder property set or not
  * @tx_fifo_depth:	Depth of the TX FIFO
  * @rstc:		Optional reset control for SPI controller
+ * @rx_drain:		RX not empty interrupts read the remaining RX data and
+ *			complete the transfer
  */
 struct cdns_spi {
 	void __iomem *regs;
@@ -130,6 +132,7 @@ struct cdns_spi {
 	u32 is_decoded_cs;
 	unsigned int tx_fifo_depth;
 	struct reset_control *rstc;
+	bool rx_drain;
 };
 
 enum cdns_spi_frame_n_bytes {
@@ -150,6 +153,22 @@ static inline void cdns_spi_write(struct cdns_spi *xspi, u32 offset, u32 val)
 	writel_relaxed(val, xspi->regs + offset);
 }
 
+/**
+ * cdns_spi_rx_not_empty - Check whether the RX FIFO holds data
+ * @xspi:	Pointer to the cdns_spi structure
+ *
+ * The RX not empty flag might not reflect the RX FIFO state on a single
+ * read, so read the status register twice and use the second value.
+ *
+ * Return:	true if the RX FIFO holds data, false otherwise
+ */
+static bool cdns_spi_rx_not_empty(struct cdns_spi *xspi)
+{
+	cdns_spi_read(xspi, CDNS_SPI_ISR);
+
+	return cdns_spi_read(xspi, CDNS_SPI_ISR) & CDNS_SPI_IXR_RXNEMTY;
+}
+
 /**
  * cdns_spi_init_hw - Initialize the hardware and configure the SPI controller
  * @xspi:	Pointer to the cdns_spi structure
@@ -176,7 +195,7 @@ static void cdns_spi_init_hw(struct cdns_spi *xspi, bool is_target)
 	cdns_spi_write(xspi, CDNS_SPI_IDR, CDNS_SPI_IXR_ALL);
 
 	/* Clear the RX FIFO */
-	while (cdns_spi_read(xspi, CDNS_SPI_ISR) & CDNS_SPI_IXR_RXNEMTY)
+	while (cdns_spi_rx_not_empty(xspi))
 		cdns_spi_read(xspi, CDNS_SPI_RXD);
 
 	cdns_spi_write(xspi, CDNS_SPI_ISR, CDNS_SPI_IXR_ALL);
@@ -430,9 +449,11 @@ static void cdns_spi_process_fifo(struct spi_controller *ctlr,
  * @irq:	IRQ number
  * @dev_id:	Pointer to the xspi structure
  *
- * This function handles TX empty and Mode Fault interrupts only.
+ * This function handles TX empty, RX not empty and Mode Fault interrupts.
  * On TX empty interrupt this function reads the received data from RX FIFO and
  * fills the TX FIFO if there is any data remaining to be transferred.
+ * Once the last TX byte is queued, the RX not empty interrupt reads the
+ * remaining data and completes the transfer.
  * On Mode Fault interrupt this function indicates that transfer is completed,
  * the SPI subsystem will identify the error as the remaining bytes to be
  * transferred is non-zero.
@@ -455,9 +476,22 @@ static irqreturn_t cdns_spi_irq(int irq, void *dev_id)
 		 * identify the error as the remaining bytes to be
 		 * transferred is non-zero
 		 */
-		cdns_spi_write(xspi, CDNS_SPI_IDR, CDNS_SPI_IXR_DEFAULT);
+		cdns_spi_write(xspi, CDNS_SPI_IDR, CDNS_SPI_IXR_DEFAULT |
+			       CDNS_SPI_IXR_RXNEMTY);
+		xspi->rx_drain = false;
 		spi_finalize_current_transfer(ctlr);
 		status = IRQ_HANDLED;
+	} else if (xspi->rx_drain) {
+		while (xspi->rx_bytes && cdns_spi_rx_not_empty(xspi))
+			cdns_spi_process_fifo(ctlr, xspi, 0, 1);
+
+		if (!xspi->rx_bytes) {
+			cdns_spi_write(xspi, CDNS_SPI_IDR, CDNS_SPI_IXR_DEFAULT |
+				       CDNS_SPI_IXR_RXNEMTY);
+			xspi->rx_drain = false;
+			spi_finalize_current_transfer(ctlr);
+		}
+		status = IRQ_HANDLED;
 	} else if (intr_status & CDNS_SPI_IXR_TXOW) {
 		int threshold = cdns_spi_read(xspi, CDNS_SPI_THLD);
 		int trans_cnt = xspi->rx_bytes - xspi->tx_bytes;
@@ -474,15 +508,13 @@ static irqreturn_t cdns_spi_irq(int irq, void *dev_id)
 		if (xspi->tx_bytes) {
 			cdns_spi_process_fifo(ctlr, xspi, trans_cnt, trans_cnt);
 		} else {
-			/* Fixed delay due to controller limitation with
-			 * RX_NEMPTY incorrect status
-			 * Xilinx AR:65885 contains more details
+			/*
+			 * TXOW only reports the TX FIFO level, not the end of
+			 * the transfer. Complete the transfer on RX not empty.
 			 */
-			udelay(10);
-			cdns_spi_process_fifo(ctlr, xspi, 0, trans_cnt);
-			cdns_spi_write(xspi, CDNS_SPI_IDR,
-				       CDNS_SPI_IXR_DEFAULT);
-			spi_finalize_current_transfer(ctlr);
+			cdns_spi_write(xspi, CDNS_SPI_IDR, CDNS_SPI_IXR_TXOW);
+			xspi->rx_drain = true;
+			cdns_spi_write(xspi, CDNS_SPI_IER, CDNS_SPI_IXR_RXNEMTY);
 		}
 		status = IRQ_HANDLED;
 	}
@@ -517,6 +549,11 @@ static int cdns_transfer_one(struct spi_controller *ctlr,
 {
 	struct cdns_spi *xspi = spi_controller_get_devdata(ctlr);
 
+	/* An interrupted transfer can leave its interrupts enabled */
+	cdns_spi_write(xspi, CDNS_SPI_IDR, CDNS_SPI_IXR_DEFAULT |
+		       CDNS_SPI_IXR_RXNEMTY);
+	xspi->rx_drain = false;
+
 	xspi->txbuf = transfer->tx_buf;
 	xspi->rxbuf = transfer->rx_buf;
 	xspi->tx_bytes = transfer->len;
@@ -576,6 +613,10 @@ static int cdns_unprepare_transfer_hardware(struct spi_controller *ctlr)
 	u32 ctrl_reg;
 	unsigned int cnt = xspi->tx_fifo_depth;
 
+	cdns_spi_write(xspi, CDNS_SPI_IDR, CDNS_SPI_IXR_DEFAULT |
+		       CDNS_SPI_IXR_RXNEMTY);
+	xspi->rx_drain = false;
+
 	if (spi_controller_is_target(ctlr)) {
 		while (cnt--)
 			cdns_spi_read(xspi, CDNS_SPI_RXD);
@@ -625,7 +666,9 @@ static int cdns_target_abort(struct spi_controller *ctlr)
 
 	intr_status = cdns_spi_read(xspi, CDNS_SPI_ISR);
 	cdns_spi_write(xspi, CDNS_SPI_ISR, intr_status);
-	cdns_spi_write(xspi, CDNS_SPI_IDR, (CDNS_SPI_IXR_MODF | CDNS_SPI_IXR_RXNEMTY));
+	cdns_spi_write(xspi, CDNS_SPI_IDR, CDNS_SPI_IXR_DEFAULT |
+		       CDNS_SPI_IXR_RXNEMTY);
+	xspi->rx_drain = false;
 	spi_finalize_current_transfer(ctlr);
 
 	return 0;

-- 
2.45.1

