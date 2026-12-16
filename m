Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797412417;
	b=oQXZQiN3Z4EwqSbDSrvMoSMxwV6pin0+O2rUl5JJbOCiJBNOTNUf8C1Bj56xI7IKWfA8
	 ck5mzyjO/6dcIPkq8pd9HG68y2F2Q1kxMKq6QBGUWL2j5h4F5gupZuoD33Hgh/5E+m04a
	 JPudqafBsOYi+V3w29xsmNeRqqImMfHfcErqWg1T82qiJxa7zfn/1IDNCLTdnGocDExGr
	 uchWYil/YoK3FGQ6JvKOQ+kZl/NOLU8Ikh94JpCOy5/hN47eJgqCJjnzPpBukCphEabKq
	 Fv4nBbGjxSYvM7I6VhbfU1N6qcBF6lHKdth79U85eG+aM0xPYxiV9USpQkiI+vGy05g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412417;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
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
	bh=vBW+UmH1yD0Cjw5CaSd3R0fhs7+GW/Eqhxb4K+zMetA=;
	b=Kta4ykj2ukJF3RKBWEEi4JIZPlOK516it0Zs4W/wgbyp/+lLfxikYJiD0FJN/XsQR8j9
	 tj47CtZn+3Z7Ja0KSn2H9oMlXugQjmhcVevRk5XLIifxgCLkJAE/TNy+vVOIhhaHYFL/F
	 WY4XuD1FK/R/Qd7MlrNjY/Gmd+GSe2zH8j2GPEq+XTFudYeHywFApiXXYjhfLZDRCCfdW
	 xxVOZLKp0Ark7xSsP2qsn5daW75HBXlwOHWNkhYu5GmGDZFcAKMfA3ee2V2g5PrK+4O1O
	 UEJmvMtptoH/C5qAv0t3UxYgxrQary7INTnevh5N98a1jxw0CfnsGASYdLrzVRG14Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="zAZof/ML";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.12
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011012.outbound.protection.outlook.com [40.107.208.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CFA606A31F
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 09:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51CFA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zAZof/ML
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YmqTjcC96D2Gw/TwFWDsb3uaISYuILyQ91/bWe2iXGUuDczET9at8zvGfZ4SbipOdEGYAq8Dssq55I8HiTW+H01k3m5K8zwLKJWCeNvP29ay3Ohm0EsT0H7no2rRP5XLsVEZlNmYHSHqLxgdGOdvRmYkB9IAQwRMasWjv5kvpjV6yiaeBTW4HlJxR8wXH8ROHtRfD/7RNZ6RLtxS9iI1lNNoMcG2BqsRZKNTLcHCTF7GU3y96RXIK4TzDKdMNInmkNOvhQKMV/UhhElUmBOCbl44vfdxzuKhfVk3y4yQf5Ipq0+q4MvM3jxgtyMmP/uiVdP1M2eObqFNANSRL8Qb3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vBW+UmH1yD0Cjw5CaSd3R0fhs7+GW/Eqhxb4K+zMetA=;
 b=ToLijjcsePi+Fu82kw2gmN75KZiLG3PrrmaPISJEWzAXpf+TJScrvtKepxH1nMuBbqRl2GeBRVKQbrtF2CPeHzjwzxiJm8d4BcOhYEX/fgw6BnLxo69rQlepQCmiMyEQTbeFbzKfv1Bk3YyQeIeS62DozgAOvIJZMgGdT+uKrJd8Ah78AvElIA0Msno1L3eYTeY6/uv61ULh0gdETH5PAm1gU0GVgOaNk1J2iOopkFxZ2rt2Hlas/nw7AVnaCyrVSPcq2iJgmtfCPo+kFzfy2O75fuZyDQPoZvimm5jdKemkoLoZHLbJ784l6b7t81StZLB1SIVt/YvuKzOmSUEG+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vBW+UmH1yD0Cjw5CaSd3R0fhs7+GW/Eqhxb4K+zMetA=;
 b=zAZof/ML7VJMC8GRqPjmi0Rx4AYtdhMCCHPArYExS59SWEwVoFl3pqFQ1+ZbkwVM0iuxIy+ozQOgvu6oJ1pB2yIjUNs8xVFzUObVIaoDmFvPY/NSbR13nvZ+0ILWS+k5F1WFltTa5nenMt+x/CHVC9g1uCAtA4KR/10puPryX98=
Received: from CH5PR05CA0005.namprd05.prod.outlook.com (2603:10b6:610:1f0::6)
 by CH2PR12MB4166.namprd12.prod.outlook.com (2603:10b6:610:78::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 09:13:34 +0000
Received: from BL2PEPF000352CE.namprd02.prod.outlook.com
 (2603:10b6:610:1f0:cafe::9f) by CH5PR05CA0005.outlook.office365.com
 (2603:10b6:610:1f0::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 09:13:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BL2PEPF000352CE.mail.protection.outlook.com (10.167.249.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 09:13:33 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 03:13:33 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 01:13:32 -0800
Received: from xhdlc220225.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 03:13:30 -0600
From: Srikanth Boyapally <srikanth.boyapally@amd.com>
Date: Wed, 16 Dec 2026 14:43:05 +0530
Subject: [PATCH v3] spi: cadence-quadspi: Stop controller on shutdown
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
Message-ID: <20261216-ospi_shutdown_v3-v3-1-20300d90c66b@amd.com>
X-B4-Tracking: v=1; b=H4sIACFWImsC/yXMwQ5EMBCA4VeROWtiiib2VURky2D20EoHKxHvr
 jh+h/8/QCgwCXySAwJtLOxdRJ4m0E1fN5LiPhp0pg1qNMrLzK1M69L7v2u3XFWFQYNE1pYIMZs
 DDbw/y7p5Lav9UbfcHzjPC3Jh/650AAAA
X-Change-ID: 20261216-ospi_shutdown_v3-946161eebb51
To: Mark Brown <broonie@kernel.org>
CC: <linux-spi@vger.kernel.org>, <michal.simek@amd.com>, <git@amd.com>,
	<srikanthboyapally2016@gmail.com>, Mohammad Zeeshan
	<zeeshan.mohammad2@amd.com>, Srikanth Boyapally <srikanth.boyapally@amd.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797412410; l=5554;
 i=srikanth.boyapally@amd.com; s=20261106; h=from:subject:message-id;
 bh=8NAk4HHuHRIzdw53iFoYn3kucGvEvaFzFSEpbNQupbY=;
 b=8hyC5Hb5bZzC1/fO2dtXvzCQJqrs+Gyr0euYhnBIh9uuS8fcH38Drh8dv1XBEsE1Xj8ICmdVr
 zJ5k1K8SZ0dBVDb+YbTuRi2xVePZ8lTpINo5DLMyIASQ9i2BsjIrMkq
X-Developer-Key: i=srikanth.boyapally@amd.com; a=ed25519;
 pk=VZiIwz5+m6FvZJ+3hzpXDQl0u531OPVeBcB2OVGeZVk=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CE:EE_|CH2PR12MB4166:EE_
X-MS-Office365-Filtering-Correlation-Id: f2ae16cf-af3e-4e22-919b-08df5b54dc11
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|56012099006|11063799006|261009221227099003|261009223027099003|18002099003|261102123227099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261021123027099003|261026121527099003|261021121427099003|10067099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	DJaKWz+5n1kp6Z7ryKWuaIiGPgu/78KCrZ93JaNk/PghwKZr6t4X/KuNjTxDdvazpKmwC9TQ3kKIAgSEw3t46G0fn93v2iLaFsfhpFZaIbvPNc54q8g2Y55gNf6i0y4pswhs/1VFsm5wCAXk8j7Sa6oLEPwD4vYT4sQYyIZUyDACCi16JCI0YZTvayLBKJkvL8ifls/hxcb3rgq037N57q6qRVZpKYkBuyCXBOuLv5Zd06xmu6u8tAvTIOR3w+ET/dNpqclH8+XJbHF1jwr5Dhfv4N5OgCHxt5fbtoGxfBB/+7uWtN7scTQUAqaxQjwCKMC/aO9+B5trB64wgMGp3WFlxE8ko3Q3cHMvOfbg8oLS0DlGek3eMFw0cMlX+oETJKzcijXiJWwzcPdL/iUWXnzH+p1VlgpNY6qE9hhWwMz5f+nC588W0xEW7cUa1LDX4sZsr/af4RVe+agYRBEUtnlhnBLYl+aT4Uq8//B42pxYlj10lSgWyBc32bZshHoVqKE17QbpR83YXa7RVg1Zb/cKJYSxxmjvnfYBxgIWPiJJTcLgA4hUaC5OhePsdwbGtECxfgQ3/Vz0ppHbw4BQmtKF69Tju0wuGFEadzKB2SxdeDqz/R7IcjvA1SrmIr9KbX17MLdZ+meqeLJweWENjw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(261009221227099003)(261009223027099003)(18002099003)(261102123227099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261026121527099003)(261021121427099003)(10067099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NarkXPIabhUXJF49EtGgW8e2dVunkaPQK1BcSrTidkYTkO3ssb1iI84s+XcT0bH5w4EcRmOfnWV8FRbONZiVT+0AZnv3B2ROrzfgm0nalCUSDPgmP8Y4+zFi18pfgpeES7vhxCSXWtu0jJeuMtzUIQ8J5w/W6Wk46NFUhun3j8S2MLkA57TVkwrmKQfFUwx88ve6t8DsOxg5TPHQ0aCcxDZHrqBHrUeq1Ft+M+fI6Bt4Gs/K60rsU807KEA8fG31IWsqjnSa8r3Qm5e0t8/aC7uV4p26bovo2QsTAVzjxCvbo90Pe1v0+RLob4UOfdTkZVUKLaGddOV33t9ujzKoWzPKPjkRK7WY0xFNvEcJisXP4IWqSFR8nXWdA597PRKJ6M6hdvR+GJf5hUNRCc/7pPfjUONNUOcVK9BfVfPldkjXvy2db4oa2dNHE9KCsBNX
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:13:33.6988
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f2ae16cf-af3e-4e22-919b-08df5b54dc11
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352CE.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4166

From: Mohammad Zeeshan <zeeshan.mohammad2@amd.com>

Stop the Cadence QSPI controller during an orderly reboot or kexec so
the next boot stage can take over the hardware.

Take the SPI bus lock so that a memory operation already in flight
completes, then mark the controller as shut down so that later
operations, including panic writes that bypass the bus lock, fail
without touching the hardware, and release the lock. If runtime PM has
already stopped the hardware, skip the register accesses.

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

Changes in v3:
 - Release the bus lock at the end of shutdown, and set the controller
   as shut down beforehand so later operations (including panic writes)
   fail with -EBUSY instead of touching stopped hardware.

Changes in v2:
  - Take the SPI bus lock instead of rejecting ops and suspending the
    controller, so an in-flight operation completes.
  - Mask the Versal DMA done interrupt in shutdown.
  - Skip gating the clocks on SoCFPGA (CQSPI_DISABLE_RUNTIME_PM).

Link to v2:
 - https://patch.msgid.link/20261209-ospi_shutdown_v2-v2-1-702659172ad7@amd.com
---
 drivers/spi/spi-cadence-quadspi.c | 60 ++++++++++++++++++++++++++++++++++++---
 1 file changed, 56 insertions(+), 4 deletions(-)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index 2b56fd3009e5..5422d7a0940d 100644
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
@@ -2058,6 +2059,56 @@ static int cqspi_runtime_suspend(struct device *dev)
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
+	 * and no new one starts while the controller is being stopped.
+	 */
+	spi_bus_lock(cqspi->host);
+
+	/*
+	 * Fail any later operation, including panic writes that do not take
+	 * the bus lock, instead of touching a stopped controller.
+	 */
+	refcount_set(&cqspi->refcount, 0);
+
+	if (pm_runtime_suspended(dev))
+		goto out_unlock;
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
+		goto out_unlock;
+
+	cqspi_runtime_suspend(dev);
+
+out_unlock:
+	spi_bus_unlock(cqspi->host);
+}
+
 static int cqspi_runtime_resume(struct device *dev)
 {
 	struct cqspi_st *cqspi = dev_get_drvdata(dev);
@@ -2221,6 +2272,7 @@ MODULE_DEVICE_TABLE(of, cqspi_dt_ids);
 static struct platform_driver cqspi_platform_driver = {
 	.probe = cqspi_probe,
 	.remove = cqspi_remove,
+	.shutdown = cqspi_shutdown,
 	.driver = {
 		.name = CQSPI_NAME,
 		.pm = pm_ptr(&cqspi_dev_pm_ops),

---
base-commit: ee56c7448f7b745bfb97eedd199f10e0db95154a
change-id: 20261216-ospi_shutdown_v3-946161eebb51

Best regards,
--  
Srikanth Boyapally <srikanth.boyapally@amd.com>

