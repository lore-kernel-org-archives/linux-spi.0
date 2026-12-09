Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820739;
	b=uEMlX5aMD1VPTfMSRTErC0c9+kkgQ3YpU4C94mAKjtgUNSTDDhWDMGWPocsufM3akW57
	 umXo9tPQRGz4Zr4NGTlPRKgGS9pmQBgiUTPBFPriaUY7GqRGCMCt/TlS24+AZObTZrsHi
	 6W7AV7spD/f8V006jf3aqeLOr2KSk5rx/j/Dr3020ipaGZK9lzBUNVIcWO+WiuA0Se5se
	 6d5rQxBNHJ0kIEbZEqKvsKs7trkJ+3WzQeA5LbO0qQ6EK9+db8LUSCjq0DCVXGyBKlXBS
	 sdozLT3tkB3KTXzxBr0PFwZKBnse0U8hJQ9zG2aJHzsVh9Zb/KdIu4A8lRFC4s0zFtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820739;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:X-B4-Tracking:X-Change-ID:To:CC:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=TF0lCBAVh3I/APEzg0TyK7sIZ789UKugsPRZZtYWWrY=;
	b=q2U9L6aVDU/CfFbSXwHHSsxCrsskktCk+Tcnkuu1ZQYZgSSoV8UZPOsYv0EROWeX1RJU
	 HHXjmF26x34NjYWRv7m1GrdBsVtJsmfJ6k0UP2Uwc7PesTOJa1g3gFAOYGhhr0LJLXESq
	 ksSb7HzHXtaKjqG44608NpFC/1af1ERDndZkun7gOZfn7HQAm6b/kHeVqSXvGtrENW+6r
	 3rm6EM9LNE2wrqNmexcz2Df8onVNoU5mVBLN6xg1dYrCvGH/0tut+kW+WOHMyFxmNVLk8
	 EUhastuS4TgrYy9WAv1+o8OOC/a9dwfbef6xy3A9JbU2kEiRgpESHtBR379yWi7aDJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kdp3170j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.64
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013064.outbound.protection.outlook.com [40.93.196.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC822606A687
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 12:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC822606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kdp3170j
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pa4XCiUDseu4N8krUxMvjSvwydutOT+ijglCtCfd42U+NH59DvLeTEBX9P4GEbBCfjTjRBy+F7A5/Ah1g8h8pXDCZw/NUTfk/xIJZ+7QSoIP0Gu/N0irlF/XObgtMk0p6QiTmt4YOSfrKsP+A11x9wP+jlW7LtkHOkPL5W4tJMUqOLSuD91naSQTx4VCdP9kMCItfbU8/8lzIA8FWLhYmx/P3OO90ADMrYPXXfj9IEgk7DYJDK1hkqGHIVEinevkGHQuJYGoLwsugZ/giGEN6EHI5HXk5TV82COwpwU7FoQGM67uYDT+XfP1ArjXjxe7u1hYVIMjGLihHKo4NG+Jog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TF0lCBAVh3I/APEzg0TyK7sIZ789UKugsPRZZtYWWrY=;
 b=VU4EEZrdGxTVvL8ftsJG9FhOJ4DTX6wOmto/JCRqGjbKXN5JDz/DxXCuHFbJ/+SPJm9ZpNiOJHHbylNxm5rLstLT1NRN7iRZY3VmHTlVOhSlP5T6d1yCN9eUVoUTmep2N+mLl9XNU7nyNEPAXpyhnDUropzV5Zso9AOvHk2cI26gaGoxyDPQa8rawP0LQmVwSa4pPrIfT6xU+KuNShPBxxuA1r3ioH40jbwmSsAvW451Wheu49q1XoZRQ8EIsV08EPZjk8iKYgEM97So5Z3SJTc+nYnWW9C8af+6eO6fM3YKFlia7ArrvpC2eOJTISzSZUnCo0t8Y3I6wc0zNJuB2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TF0lCBAVh3I/APEzg0TyK7sIZ789UKugsPRZZtYWWrY=;
 b=kdp3170jgwARKAVne8W/oH4lkIikSzwTkFdCYgetUPxWSqlvnAzQL2URUCV/ILtj82rZAC828isz9E1DZ4TRhvG7qUfcDvcCAKua7EUpUwBXsa5zQ9uLqQTK8I3Vac6RXGSHcmPbbBjF0L+2YV/SZgzZgB9Z1SQD/k+/yaPLoc4=
Received: from LV3P220CA0033.NAMP220.PROD.OUTLOOK.COM (2603:10b6:408:2c7::8)
 by SJ1PR12MB6361.namprd12.prod.outlook.com (2603:10b6:a03:455::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:52:09 +0000
Received: from BN1PEPF00018070.namprd04.prod.outlook.com
 (2603:10b6:408:2c7:cafe::2) by LV3P220CA0033.outlook.office365.com
 (2603:10b6:408:2c7::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 12:52:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN1PEPF00018070.mail.protection.outlook.com (10.167.245.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 12:52:09 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 06:52:07 -0600
Received: from xhdlc220225.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 06:52:05 -0600
From: Srikanth Boyapally <srikanth.boyapally@amd.com>
Date: Wed, 9 Dec 2026 18:21:55 +0530
Subject: [PATCH v2] spi: cadence-quadspi: Stop controller on shutdown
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
Message-ID: <20261209-ospi_shutdown_v2-v2-1-702659172ad7@amd.com>
X-B4-Tracking: v=1; b=H4sIAOpOGWsC/yXMyw5AMBBA0V+RWWvCSLx+RUTQwVi00vFKxL8rl
 mdx7wVCjkmgDC5wtLOwNR4YBtBPrRlJsfYGjDCNMSqUlYUbmbZV28M0O6quyCjXSdLmlIHPFkc
 Dn9+yqn/L1s3Ur+8H7vsBqbZj7XQAAAA=
X-Change-ID: 20261209-ospi_shutdown_v2-b97e8d33a8e7
To: Mark Brown <broonie@kernel.org>
CC: <linux-spi@vger.kernel.org>, <michal.simek@amd.com>, <git@amd.com>,
	<srikanthboyapally2016@gmail.com>, Mohammad Zeeshan
	<zeeshan.mohammad2@amd.com>, Srikanth Boyapally <srikanth.boyapally@amd.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796820725; l=4952;
 i=srikanth.boyapally@amd.com; s=20261106; h=from:subject:message-id;
 bh=gMQefg7q0vGZls4d9rqKecJIY3ap0hCsfz3kzcapi7w=;
 b=MW0WIDV9Po5RMjUA5IGrunB3i6g0qsJaClliipXVG/SGFXHaPAbrevLtblgi8kslXUATeCSAS
 JuA8tgNXOWbAnmedrBlH8cyTis7z30TBS9pxYzuM/bn3A21IYyBJI1n
X-Developer-Key: i=srikanth.boyapally@amd.com; a=ed25519;
 pk=VZiIwz5+m6FvZJ+3hzpXDQl0u531OPVeBcB2OVGeZVk=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF00018070:EE_|SJ1PR12MB6361:EE_
X-MS-Office365-Filtering-Correlation-Id: 003a834c-b865-4a07-7205-08df55f33c8a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|18002099003|10067099003|56012099006|261021123027099003|261028144727099003|261021121427099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261102123227099003|261009221227099003|261009223027099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	j8TwOPDVI71FCjwQW1xzN15ciZi5P4G7KzijbFz5F18NQi3l9nFSmJha0Iu8BuX3rRrKCRzgetiCr1E+y/OKcClQ1oVK0esuFrn62j7sbp4iCY1bkD7VD518mWwr4F5s3fJ87KMZfb7P69JrYB049+Gv7u3EbiYRw508fMJZO4U1gUocq/UV+UrN+VF7iYUx0x+wAp0H5tTt5HTV2xh9lC7FkV0phM5pyk8QMb7ai4yq2ZGLLkQaG3t071rK8Iy32Y+rlPzZ+s2bKJF0wETqzYVKki3dDL/gzw9Mx5WDS++u4ZqaxzJQhU3wGZgrhIjEt7wfAB32YySt0DFLdYBUAG5Zy3IPgYdP0Y4wPQsHPNmRMnBAj5/QKZQSAaZxQJkEKHnyWG7yhDfKY52gtocgKnlOemgn99Y5W+3cGug/QZU33N45xckpgIZgwmV2eyAUoXP4hKsYCrr9Yx1dqFNCTiRq3JxVi2LJZESxyvCYOSWY9vY+69Iwx+739xMPlgYzKEYqNdtAWw5hB1qecY2PcrE4vqLQr6NH+5ERS8AVGMG35DOxeAEuqBuZlHmeIZNehKkm4WiuBZ3z2oTxzNDyhdyWmssK9eB/AXAlJQfIn/nli2ZjopVJgHYG1j1dkUSWMhDBMVb8qNuN7WqsDz1+4w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(18002099003)(10067099003)(56012099006)(261021123027099003)(261028144727099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009221227099003)(261009223027099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nQ4x2XQUru0MjDJ8xQtKLznnQREDol+/PE+Y/w09TYONZN+swd1YIztdwRBdTCv2HtaUy7oEws/oKTwktsDkJrxX3SkR3e08upI8Uy44+LnTz5IVaFUL6ZKTR24KEDTl/SbIxDRtCc5nO3l2+wewS/bPlpi36WQkdj1TUX/twyBEf4XymahgNMujE87IycZjz2Uf3uX3dh/W+bqGQfY1RH8LeDLwqgMsdmqIJfeg1Gjnc0OQyRUV9m8vMwcxeUIos2BUv1PXbaQ1yMeHckMcWXl4EF2OfMCHbS/gIpINtgGoEeQmWYf/e4HDqii1oh4jCHd7l38mp430j+fehJyzaxNaGhNhlpQYoY5iqJ3HeJotkIJzsYk9HENiuiIseuGkVbPRkHPS1tXLyTmaxQZeG08wj8YEc0BHOmRgjoNVoFNHxo+lfH9cAqCfQ2AQF7ln
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:52:09.0639
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 003a834c-b865-4a07-7205-08df55f33c8a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN1PEPF00018070.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6361

From: Mohammad Zeeshan <zeeshan.mohammad2@amd.com>

Stop the Cadence QSPI controller during an orderly reboot or kexec so
the next boot stage can take over the hardware.

Take the SPI bus lock so that a memory operation already in flight
completes and no new one starts. If runtime PM has already stopped the
hardware, skip the register accesses.

Wait for the controller to go idle, mask the controller interrupts,
including the Versal DMA done interrupt, and disable the IRQ line
before clearing pending status. Disabling the IRQ line waits for any
running handler, which accesses controller registers. Then turn off
the clocks, except on platforms that disable runtime PM
(CQSPI_DISABLE_RUNTIME_PM, i.e. SoCFPGA), where the controller must
stay powered across a warm reset.

Signed-off-by: Mohammad Zeeshan <zeeshan.mohammad2@amd.com>
Signed-off-by: Srikanth Boyapally <srikanth.boyapally@amd.com>
---
Stop the Cadence QSPI controller cleanly during reboot or kexec to
allow safe hardware handoff.

Changes in v2:
  - Take the SPI bus lock instead of rejecting ops and suspending the
    controller, so an in-flight operation completes.
  - Mask the Versal DMA done interrupt in shutdown.
  - Skip gating the clocks on SoCFPGA (CQSPI_DISABLE_RUNTIME_PM).

Link to v1:
 - https://lore.kernel.org/all/20261126-ospi_shutdown_v1-v1-1-5aa6e65d76d7@amd.com/
---
 drivers/spi/spi-cadence-quadspi.c | 52 ++++++++++++++++++++++++++++++++++++---
 1 file changed, 48 insertions(+), 4 deletions(-)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index 2b56fd3009e5..6e7d882025a1 100644
--- a/drivers/spi/spi-cadence-quadspi.c
+++ b/drivers/spi/spi-cadence-quadspi.c
@@ -91,6 +91,7 @@ struct cqspi_st {
 	void __iomem		*ahb_base;
 	resource_size_t		ahb_size;
 	struct completion	transfer_complete;
+	int			irq;
 
 	struct dma_chan		*rx_chan;
 	struct completion	rx_dma_complete;
@@ -1802,7 +1803,7 @@ static int cqspi_probe(struct platform_device *pdev)
 	struct spi_controller *host;
 	struct resource *res_ahb;
 	struct cqspi_st *cqspi;
-	int ret, irq;
+	int ret;
 
 	host = devm_spi_alloc_host(&pdev->dev, sizeof(*cqspi));
 	if (!host)
@@ -1870,8 +1871,8 @@ static int cqspi_probe(struct platform_device *pdev)
 	init_completion(&cqspi->transfer_complete);
 
 	/* Obtain IRQ line. */
-	irq = platform_get_irq(pdev, 0);
-	if (irq < 0)
+	cqspi->irq = platform_get_irq(pdev, 0);
+	if (cqspi->irq < 0)
 		return -ENXIO;
 
 	ret = clk_bulk_prepare_enable(CLK_QSPI_NUM, cqspi->clks);
@@ -1960,7 +1961,7 @@ static int cqspi_probe(struct platform_device *pdev)
 	refcount_set(&cqspi->refcount, 1);
 	refcount_set(&cqspi->inflight_ops, 1);
 
-	ret = devm_request_irq(dev, irq, cqspi_irq_handler, 0,
+	ret = devm_request_irq(dev, cqspi->irq, cqspi_irq_handler, 0,
 			       pdev->name, cqspi);
 	if (ret) {
 		dev_err(dev, "Cannot request IRQ.\n");
@@ -2058,6 +2059,48 @@ static int cqspi_runtime_suspend(struct device *dev)
 	return 0;
 }
 
+static void cqspi_shutdown(struct platform_device *pdev)
+{
+	struct cqspi_st *cqspi = platform_get_drvdata(pdev);
+	const struct cqspi_driver_platdata *ddata = cqspi->ddata;
+	struct device *dev = &pdev->dev;
+	int ret;
+
+	/*
+	 * Take the bus lock so that a memory operation in flight completes
+	 * and no new one starts. The lock is never released: the system is
+	 * going down.
+	 */
+	spi_bus_lock(cqspi->host);
+
+	if (pm_runtime_suspended(dev))
+		return;
+
+	ret = cqspi_wait_idle(cqspi);
+	if (ret)
+		dev_warn(dev, "controller did not go idle: %d\n", ret);
+
+	writel(0, cqspi->iobase + CQSPI_REG_IRQMASK);
+	/* Versal has a separate DMA done interrupt. */
+	if (cqspi->use_dma_read && ddata && ddata->get_dma_status)
+		writel(CQSPI_REG_VERSAL_DMA_DST_DONE_MASK,
+		       cqspi->iobase + CQSPI_REG_VERSAL_DMA_DST_I_DIS);
+	/* The interrupt handler accesses controller registers. */
+	disable_irq(cqspi->irq);
+	writel(CQSPI_IRQ_STATUS_MASK, cqspi->iobase + CQSPI_REG_IRQSTATUS);
+	if (cqspi->use_dma_read && ddata && ddata->get_dma_status)
+		ddata->get_dma_status(cqspi);
+
+	/*
+	 * Runtime PM is disabled on these platforms so that a warm reset
+	 * finds the controller powered. Leave it that way for the next stage.
+	 */
+	if (ddata && (ddata->quirks & CQSPI_DISABLE_RUNTIME_PM))
+		return;
+
+	cqspi_runtime_suspend(dev);
+}
+
 static int cqspi_runtime_resume(struct device *dev)
 {
 	struct cqspi_st *cqspi = dev_get_drvdata(dev);
@@ -2221,6 +2264,7 @@ MODULE_DEVICE_TABLE(of, cqspi_dt_ids);
 static struct platform_driver cqspi_platform_driver = {
 	.probe = cqspi_probe,
 	.remove = cqspi_remove,
+	.shutdown = cqspi_shutdown,
 	.driver = {
 		.name = CQSPI_NAME,
 		.pm = pm_ptr(&cqspi_dev_pm_ops),

---
base-commit: db6be2a90c4d3f52e87d75236ba493d087ce1ebf
change-id: 20261209-ospi_shutdown_v2-b97e8d33a8e7

Best regards,
--  
Srikanth Boyapally <srikanth.boyapally@amd.com>

