Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439898;
	b=tPXYrJ/Zv5eb6EuENVvfm8hfuuhfETPvAAQYuRsqHMSCAPqjY0bAQSDDWtW2e+rtLiqp
	 0RHnywXwB7+GZ83p70c5ErIOqF+FloWj+/hF56fnmLj3KeX6L4FArIAswV5ICSPdYXOPC
	 zbTrS67si22tPOpqqpfHemXAJ86aMwUwW/TmajOe5wdtVYnYHDL9Hs70/V+DU/PQydzoX
	 23qdi8REuEDDAzfAf5NmLagWf5BU/QMD10DOIKqQnrV1iscGG/AdvaOULbsTAPva7mwUT
	 PvhSy4RYbF9eSssekTPkSUrvyd2QYpt6RcQVYmCNCw5iyRBNDuZRzK2ZpAOaOPlqkAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439898;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=w4mmc4uST0a0uPNbu4IR+uNXCO34Oj2d8NsNllF0Q88=;
	b=u7nnkCkioqxxG1Xd8GxhzumDJEXXuZ1o6RBnfKIyGyZGkbNpBl3mZ7K2biiM1WyCc9jR
	 jlqMmSR/JNuKUhYBSMe8X+dEitIvaYfG/IhN/zmTktOyStkK6+SPLVSXCm36P4Ejc3B7A
	 X4dkD4eaPKfOQyW9PgxXTUxTAQy6H6kvKMC8GXQsihOwlv/yCOTha/enhDhEJT8H/ofNW
	 FUDghQqJkiFBFetYNZUKAl4qN7n7yw2AXsIZaKbgC6AHR91a8L2+qZN9yAC8sBwFiwzeC
	 bCgWMH7YTf+/1QSX8UjslqYCQDMk5QTg0cwKIh0NOE+iZ350dK64SPcpm+M10TfdVeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fAYofl0m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.59
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012059.outbound.protection.outlook.com [52.101.48.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E79606A31D
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 16:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34E79606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fAYofl0m
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Au23AgDGkCZ7UhLYZlt1MjgtWbm4ec2orLlUR+8mZmSRdwXS6uFQeRs115cKYb5JpgNMoXC2B1iZuzuPy8iEU+Tz+puaNxNFc9sGLwPvVZPExzr/zRyQPJKrZmYARsX1y4ygGtW8RJ7EbFtu88yktKn0pbtwPU+kvxVVhRaAA/8PCkWP56LONqfco/azAoi9es3ipWN5dsmVZk+Y/hREZ9w+Id1zFzCxWWxbZ6TBLhDYiJtMAt3gZKWAZ8ztX4b8KPBKul+5B63SctkAtvps3iAxzTgst3Kr7OnXY/pa/zI+hsXaeJBoPYF74k5c9awK2kCm5ZLINszN1+4nCiQ5AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w4mmc4uST0a0uPNbu4IR+uNXCO34Oj2d8NsNllF0Q88=;
 b=WjGlu0pyTqoUuL7NgYt+B3eFyBjw6gjC7AeZAt87qANKJve+jxsDYa8iAvof1yIxTrfV0Q1E7VhLyxGBfbqTqF4nl8PayMO1Wbr2fBNjKhEN824odp+ZEKyXTpq1vc66WOSZ5AvGwV2cJciPKdEeiOx8aomnCXaD+Z3Ogla5sKdERClOqb3HNppWJzmzI+UHlkCUKEZPaA3pYeqtFFziiTk4Ay8krwluin5zFSk7M74uSngqV/duHYsKbB6A8CqjbBsp/c3UAAbHt+VK3IfZPWyk/bW6zHBwskdEBs5YhQhzZmtJhMsuc7cisLDJ3AzaEb9havyDIj4bp2jn8CoGFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w4mmc4uST0a0uPNbu4IR+uNXCO34Oj2d8NsNllF0Q88=;
 b=fAYofl0mmTnn1oo2MfzN5Pn9XUIJRRvgjeoVToxi4UkQIoDz1FhEr9nzq/L4+vk0X52yThWDJKOW6wIZGGwHAXhE5ztJxDNkAJt+2SmlgE5MK+uqNT+Foh4YzknpaA1ZU7PwMH/rKC7ydKzC5hacVH0Ss+Drauuavd5E3eUQpK8=
Received: from CH0PR04CA0016.namprd04.prod.outlook.com (2603:10b6:610:76::21)
 by MW3PR12MB4444.namprd12.prod.outlook.com (2603:10b6:303:5c::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 16:51:34 +0000
Received: from CH1PEPF0005BD5B.namprd02.prod.outlook.com
 (2603:10b6:610:76:cafe::66) by CH0PR04CA0016.outlook.office365.com
 (2603:10b6:610:76::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 16:51:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH1PEPF0005BD5B.mail.protection.outlook.com (10.167.244.244) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 16:51:33 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 10:51:32 -0600
Received: from xhdvnc306.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 10:51:31 -0600
From: Thippesh Bhadrappa <thippesh.bhadrappa@amd.com>
Subject: [PATCH 0/2] spi: spi-cadence: Fix target transfer completion
Date: Wed, 16 Dec 2026 22:21:23 +0530
Message-ID: <20261216-cadence-spi-target-fixes-v1-0-dc384c4f641f@amd.com>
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
X-B4-Tracking: v=1; b=H4sIAIzBImsC/yXMwQrCMBCE4Vcpe3YhiRLQVxEP6WZa10Ms2ViE0
 nc36vFj+GcjQ1UYXYaNKlY1fZYOfxhI7qnMYM3dFFyIPvjIkjKKgG1RbqnOaDzpG8bhPLmjxJj
 Hk6OeLxW/odfX29/2Gh+Q9v2jff8AlsIIsnwAAAA=
X-Change-ID: 20261216-cadence-spi-target-fixes-29f03c66db40
To: Mark Brown <broonie@kernel.org>
CC: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, Srikanth Boyapally
	<srikanth.boyapally@amd.com>, Michal Simek <michal.simek@amd.com>,
	<git@amd.com>, <linux-spi@vger.kernel.org>
X-Mailer: b4 0.16.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5B:EE_|MW3PR12MB4444:EE_
X-MS-Office365-Filtering-Correlation-Id: e912046d-a205-4a5a-5752-08df5b94d774
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|10067099003|261102123227099003|56012099006|261021121427099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	yiY1a2BDdLoa+NxlfXQ1mMkNEeyWczJ01kNfsIZqpNIHziCERKnsNgeJ8UDP+sndAK4GsO1dOwj5UFLSiSxhlqoHdck5t5i7mazIfNI1OHu9s/L/AiB2OLje9lNCQbk353C9ZvbD7wsloXLJRcVTxJRCeCcJArW7+SYegUGsjnWppsfSCdgdN74RkLTi6lbUp+1KvGORD/AKPnFIF8sf/KtYz6UDg3jelMTjkK1Do8iRF06TIfyEfg8F/4XKSsY7uqD8sh3W2TfxbXaLNvwHkZhz/5yIFBjCNydVHqq2POFhCCJdqP7z57hnWsd5iNGMsq9nrj4WIyuIsmHtq5C8+YQobziliiRE+dXY+3UusdmaUhVzpGfVA0583pPCp05E7nsemFlquoakPNT7pM/Xsz5lp+xbAm8sjs4kutwLlCaBTEFLkQdFKqLTvULzVWsyJIwTPWLUvQLtguaAf50EPh9qa3xpj3U2FvQxV2q85cBo4kSNJ1MP4BTQRoVkFn0SU/H7dWQHNXNp6rocqZavoQ3xECczIGCQrlSur8qhklQp51ilwBecnrTpnCA4OejPVQBy0Z2oJXcJW3J8iI585b6ITl0YS2O9hVxSoRYxfDmOVqA48T/2l3nbnpZwBezXSmCyIJUZfnTpgxuMA42Vo7zdJrxJP6RNXtjWth/7fFGELlpDgWvfQBMG2yqkOqTMwzF3fKMiOzeZVa74xWc9Vw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	haTqnET2a0ZR/RAj0Tkb42PciHL4yKgfvHeJXaJk2M1+e4Jndbu8ADHP2N6yZHQwXm/erzIesmq+C63A57XDRy9GrfymV8mV+iozzE1QaeXImYE6SM8TLkMaYHJsSKrxb7q6LhCsAfQSioUGFuwCEjEKDn7NfaYLCWWmQ/HeCCj+xdAOsuLJFyJiCqQxs9tHnRlRa/88Cf2mHdCMesiNvLygwLhDnG70A+jxNqEf5ZicFP/gWl8VB/x0H3illK6qL/Sd3BXcF5r6LTy1QGIv1LbYji6OhW2gbt0xEIXTaQgOQDfvvLFz0ZuwB7lQoynRwV8GN7YrJgolx8Mv53SwZJZvygyxKuXwhH55TXnSdlhRa2CX+zIT+bYx1zPSuQwe4Onv3eBA+R9PZsIM1d3SSoFTU1uvhcgfPIAvAvwWLeNmXtpAhnx2ENQvyzatXZu2
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:51:33.7342
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e912046d-a205-4a5a-5752-08df5b94d774
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4444

Target transfers longer than the FIFO complete early and lose the end
of the received data. Patch 1 completes host and target transfers on
RX not empty instead of after a fixed delay. Patch 2 drops the late TX
threshold change in target mode.

Tested on ZynqMP with a host and a target SPI controller in loopback,
and on Versal NET with a SPI NOR flash.

Signed-off-by: Thippesh Bhadrappa <thippesh.bhadrappa@amd.com>
---
Thippesh Bhadrappa (2):
      spi: spi-cadence: Complete transfers on RX not empty
      spi: spi-cadence: Fix TX threshold handling in target mode

 drivers/spi/spi-cadence.c | 103 +++++++++++++++++++++++++++++++++++++---------
 1 file changed, 83 insertions(+), 20 deletions(-)
---
base-commit: 3513acf32d3c2cd9f21d99e811527196b247da57
change-id: 20261216-cadence-spi-target-fixes-29f03c66db40

Best regards,
--  
Thippesh Bhadrappa <thippesh.bhadrappa@amd.com>

