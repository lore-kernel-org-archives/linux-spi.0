Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439927;
	b=3WqpjM2p+3HDDKHjWJPERYKeXXO/l49L4pA5+Pq1T38cm9IyXtLd6O9/7jgLpC5MyY1e
	 t6Ooe1LNlCfnB4JsyiCmY/IPFxTN60u4rWvlpQvC7KfEhctgHV3E1DQ+a8yC42prKgUk4
	 7kvhP+cFySxoyDS3C72WC9JvYDLloTXAfDTNTsz51Jw8oNYX2xWJv6PFhyn4Jc9Ewxpgi
	 q1rF8TR19aA1Q3UFjEgiGnLyGU8M1L9t5EwRlJUqfRezSiuf7bdKUEM7EjJ94wBwDLLQ2
	 +wyGR3dbMRj/FxxAD5uMUfwrOMeyTHjFhShWfep9TlURF9twho3uOWE/0oSLYwmJZgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439927;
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
	bh=wRo9U1hdpTqTLdP7OOm+lAdLdxECOl/FFHawb/6dp0s=;
	b=lPoEpN2JQi1yeU1mweRUmp79/Tuy5UxD3byWmPK6lgIr2H+cWr1xnzvlqKowx3tV26F4
	 Brb0HfR7dzfNlFSc013B2WKS1OP14iilWEYbMo1j6LLJriLz+2F4vKLT0l1+GOi1zyvH+
	 j5DfO6UzvThIPEy+FEEUhrceL/xxjCQREbJSTq+6W136dzCz1cW4RrLNDQutl/wGEPwE6
	 w02SUcZSP4+iFxK0EXWVBEs6VGpatSq7kQ6/vQiepJKu57fppZVXYkvZ/W5GzHUdx/jYs
	 L20BcUFhXNbeITKa3UEsmV4yaAY6fiisn3fXcTwu0sTpLCgF2Z007H6gUsFEmqFdWZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CKkJSIsZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.53
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012053.outbound.protection.outlook.com [40.107.200.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501A6606A31D
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 16:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 501A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CKkJSIsZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xv237YIg87hAzrLMi5jgIPYqpMB9Nsu5Zw3Oc3K6BtwiLD4ITpwv4wO4TrfcwqB4XaQTMj9fYZMyAVkSRMvAEeWKTZu29QDnsje6SVADOZ7fvDg7v4XruQmNXSYfcaUvMHf7FBF7mMH3WVLNae4n77y8fvqTFGPO8qy2VJZTQTscYp66Zff1cVWrrcAq9xuypcgZVr6WwWRQr3pveOQQyynyihiOV9A63X5iX9kIZFuecx3ms4UfF57MPhroOb0M99hP+puv9Ii/Q0uBr2ie24SFYyWRUtrKaRYnUt1NSmCBenM0TJyKrJR61Wtc4KZyzMgqW3jWpifYnJs/EQAJAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wRo9U1hdpTqTLdP7OOm+lAdLdxECOl/FFHawb/6dp0s=;
 b=UXt2N+5K9GufOdNX/XruLi//EDJMiCc4tK8eB5hEloytSLSzIUVYFAOitbGPEouuv8yum88f75s1MvGUmb1HBu7v+YBlymiBDzfFWGOCLmr0fr1HwKVhojzmb1SK4X8V9M2vlqaNkX/+IV1OZHwFKrRx69iZkGTUii34L4VAZkKVP/rJcwr5yKgZCMhZEyHkWAw9WPLBcaP0J8Jq47hppc0CMSYgAMvDi+lYuiwheP4ZUUzA9nuJHradH2LHkOlg+OTuwjYW78iDUF6j6/CB9J5vGwILESSrrYafU1L34XliQQ6d/a5P+W2XXQzCEyqV/hBzYzKSr5xn3PJbnVlnog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wRo9U1hdpTqTLdP7OOm+lAdLdxECOl/FFHawb/6dp0s=;
 b=CKkJSIsZp1JZ+SUO+n709SeNTw2yb451zewAylmcFDx0fs3Y01LMt0PIDVQ1gmvIEzyfK9DRTEt17vE8OpfNRoBG5wLzuB8Y9vIjdNNFqGPInizMT0yzFX9bHFxVGPqx0AeWSc69SRSNJdBU74UbWeCEjcYK0eWSn+cWdKk8OQA=
Received: from DM6PR02CA0133.namprd02.prod.outlook.com (2603:10b6:5:1b4::35)
 by SA1PR12MB6970.namprd12.prod.outlook.com (2603:10b6:806:24d::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 16:51:38 +0000
Received: from DM3PEPF000265C0.namprd03.prod.outlook.com
 (2603:10b6:5:1b4:cafe::5d) by DM6PR02CA0133.outlook.office365.com
 (2603:10b6:5:1b4::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 16:51:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265C0.mail.protection.outlook.com (10.167.23.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 16:51:38 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 10:51:37 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 08:51:37 -0800
Received: from xhdvnc306.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 10:51:35 -0600
From: Thippesh Bhadrappa <thippesh.bhadrappa@amd.com>
Date: Wed, 16 Dec 2026 22:21:25 +0530
Subject: [PATCH 2/2] spi: spi-cadence: Fix TX threshold handling in target
 mode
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
Message-ID: <20261216-cadence-spi-target-fixes-v1-2-dc384c4f641f@amd.com>
References: <20261216-cadence-spi-target-fixes-v1-0-dc384c4f641f@amd.com>
In-Reply-To: <20261216-cadence-spi-target-fixes-v1-0-dc384c4f641f@amd.com>
To: Mark Brown <broonie@kernel.org>
CC: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, Srikanth Boyapally
	<srikanth.boyapally@amd.com>, Michal Simek <michal.simek@amd.com>,
	<git@amd.com>, <linux-spi@vger.kernel.org>
X-Mailer: b4 0.16.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C0:EE_|SA1PR12MB6970:EE_
X-MS-Office365-Filtering-Correlation-Id: d1618399-2875-410f-0198-08df5b94da2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|376014|1800799024|11063799006|56012099006|18002099003|22082099003|260925021911599003|260925021311599003|261026121527099003|260925022911599003|261026140227099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003|261021123027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	LSJBlQbc2kmX9D72w4iBpJQM3fBV4Y13hxpJpeGKARPud+IwBAp3DeuUy4a5u3s2Ig+C3qGY/HgNzf467+fUlNBbnqPM2z6GOQuQupF4pngBny6gghBtedBCi8+cdN4gwzDz28OlEkDEX58eJWswvw+mo7nOeaao4wtrBVVb0INzdFyehekqB5oLDZBsG7swjnQraP+b4+8EZdl/pukeNLHP1aa719PM5bIb+Ge4SnSdo9+Az4VBbiomzJ2TebxV6rwAC3kMNLIIC227MWVvlh9cVEYgj+MyZ32T8qv9fBCRebKJV6Ih7No4oNsgltrmEC9ULp1JMD7KAgwzZl4ZUyryqsB5oqcM3EEuAz8GLkJ4qNOsZDsI2ZP+X/vQ2qO6gID9Uq/bpg+0ROhwQv2uonk/KlbGipt+nJfTO5P8I/8qXNyXcnVM9mIo0cWT8+KJCbxDMm8QHqlFO2Tox+ZpN0EaOGpDYwvFXkfQllfw1jh5QtcNX2Evps3iOWPeeBnATmqeKlst3dupq8ivkESChnKMRW+R4L5E/rNbme4Nc5b3kQSkTboDIbkfpSxDpP9TyQ16Vxq6eATvACUB+nxWiD8YME8sKnf1G4KJ9ex5SEa7iReeIKSz9LOCMZGSyJJmNHjIsjGlI52LRx67lcukX6gXzljl8BEucNQd5dBc2m2p/x+C3DcYDPJQmifx+Rv2tWvTXXFh9GA14Z4aA2R2HA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(376014)(1800799024)(11063799006)(56012099006)(18002099003)(22082099003)(260925021911599003)(260925021311599003)(261026121527099003)(260925022911599003)(261026140227099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(261021123027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KpGM33FC1vE9M+bll3noue00Yo079IW7K9CdojvFuZTTCu5UZi2DfVlKuVwcc1Lz7vwpbCTqumq7P55x95JuEgun7Q1GJtCvVHAtMGVWGh776E79iErgm8TNN9lEYsukZY5UO8/GWiCueCyrR2biDbO7Vk22Fr8rHB+2U87u0FVNxsyCosYD7od7bpH98P8FY7ZfqbXj9k8lWIT3ckB2sEImU/7XxqLNioWvllbZkOPb7wHvy6x31OD/KNpP1/S+6KsyGLRvlKYd7Y0pZAPhK/WtZHU94GalZqyR0DFeSDKbaxd+PiESBxx00uzOw9/hQ1w1YRiIFypyAcilBJ3/8E204gExXWpDBGFzO9l/0gX2YWSEtnc2fNVkom9ZpqnY1UEtGOePkwsAOK6ie9tnCkGH6m9u9O+6vjjRBmyyinxlNTU44ouagG9whQ2H9nfq
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:51:38.2723
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d1618399-2875-410f-0198-08df5b94da2d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265C0.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6970

For target transfers longer than the FIFO, the driver lowers the TX
threshold to one near the end and takes the next TXOW as TX FIFO empty.
The controller does not clear TXOW when the threshold is lowered, so
that interrupt fires straight away. With exactly half a FIFO left, the
threshold also stays at half for the next transfer.

Drop the threshold change, switch to RX not empty once the last TX
bytes are queued, and set the threshold for every target transfer.

Fixes: b1b90514eaa3 ("spi: spi-cadence: Add support for Slave mode")
Signed-off-by: Thippesh Bhadrappa <thippesh.bhadrappa@amd.com>
---
 drivers/spi/spi-cadence.c | 42 +++++++++++++++++++++++++++++++-----------
 1 file changed, 31 insertions(+), 11 deletions(-)

diff --git a/drivers/spi/spi-cadence.c b/drivers/spi/spi-cadence.c
index 88764155e51a..fc5392229756 100644
--- a/drivers/spi/spi-cadence.c
+++ b/drivers/spi/spi-cadence.c
@@ -444,6 +444,21 @@ static void cdns_spi_process_fifo(struct spi_controller *ctlr,
 	}
 }
 
+/**
+ * cdns_spi_start_rx_drain - Complete the transfer on RX not empty
+ * @xspi:	Pointer to the cdns_spi structure
+ *
+ * Called once all TX data is queued: disables the TX FIFO below threshold
+ * interrupt and enables the RX not empty interrupt, which reads the
+ * remaining RX data and completes the transfer.
+ */
+static void cdns_spi_start_rx_drain(struct cdns_spi *xspi)
+{
+	cdns_spi_write(xspi, CDNS_SPI_IDR, CDNS_SPI_IXR_TXOW);
+	xspi->rx_drain = true;
+	cdns_spi_write(xspi, CDNS_SPI_IER, CDNS_SPI_IXR_RXNEMTY);
+}
+
 /**
  * cdns_spi_irq - Interrupt service routine of the SPI controller
  * @irq:	IRQ number
@@ -499,22 +514,23 @@ static irqreturn_t cdns_spi_irq(int irq, void *dev_id)
 		if (threshold > 1)
 			trans_cnt -= threshold;
 
-		/* Set threshold to one if number of pending are
-		 * less than half fifo
-		 */
-		if (xspi->tx_bytes < xspi->tx_fifo_depth >> 1)
-			cdns_spi_write(xspi, CDNS_SPI_THLD, 1);
-
 		if (xspi->tx_bytes) {
 			cdns_spi_process_fifo(ctlr, xspi, trans_cnt, trans_cnt);
+
+			/*
+			 * In target mode the threshold stays at half the FIFO,
+			 * so a later TXOW does not mean the TX FIFO is empty.
+			 * Switch to RX not empty once the last TX bytes are
+			 * queued.
+			 */
+			if (!xspi->tx_bytes && spi_controller_is_target(ctlr))
+				cdns_spi_start_rx_drain(xspi);
 		} else {
 			/*
 			 * TXOW only reports the TX FIFO level, not the end of
 			 * the transfer. Complete the transfer on RX not empty.
 			 */
-			cdns_spi_write(xspi, CDNS_SPI_IDR, CDNS_SPI_IXR_TXOW);
-			xspi->rx_drain = true;
-			cdns_spi_write(xspi, CDNS_SPI_IER, CDNS_SPI_IXR_RXNEMTY);
+			cdns_spi_start_rx_drain(xspi);
 		}
 		status = IRQ_HANDLED;
 	}
@@ -562,11 +578,15 @@ static int cdns_transfer_one(struct spi_controller *ctlr,
 	if (!spi_controller_is_target(ctlr)) {
 		cdns_spi_setup_transfer(spi, transfer);
 	} else {
-		/* Set TX empty threshold to half of FIFO depth
-		 * only if TX bytes are more than FIFO depth.
+		/*
+		 * Use half the FIFO as TX threshold only for transfers larger
+		 * than the FIFO; an earlier transfer in the same message may
+		 * have left it set.
 		 */
 		if (xspi->tx_bytes > xspi->tx_fifo_depth)
 			cdns_spi_write(xspi, CDNS_SPI_THLD, xspi->tx_fifo_depth >> 1);
+		else
+			cdns_spi_write(xspi, CDNS_SPI_THLD, 1);
 	}
 
 	xspi->n_bytes = cdns_spi_n_bytes(transfer);

-- 
2.45.1

