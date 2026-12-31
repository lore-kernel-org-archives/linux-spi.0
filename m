Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691138;
	b=IGxIEEOdLScbdjhpXn5KA9Wftj4uiE1b2hFHFymvBH8fiMpZmUd8ScgBJv93WLLpN9mx
	 LK1LGk5d1F042yEViLdDXUN3aTIa001vviP01A3Oi3F4Yf6sqT7bm+/vQTSLrfcYGJF2W
	 AriW33FanHCWGVLj43fhzH4MxPCTXyk+NgoWqx8uPCxCNOITQS/y5GJ3lraUFkC65cYTB
	 V1Ki/JgPI4+luLR/XrIsWtisd6xL2Ft7EqRypBkK2wWlZNbiUSMe+y5QP6TmeLFk8hPte
	 6VQeqVbQi5nEPJvpR1ofiJLfkOGr9hPF9vBy9DG/l1hYvkGM8KrJtjhvz5IictcujSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uDm3mb0xIMcVpuFn3/8/r8hej1YK70Mm9MrMPdsPBHY=;
	b=13wsR7lH8B8VxzUP2yGYY3EPKj7PbIIYyeSrQgg6wGR1D/qtQCTd/q/dlE/9zxbOk8kJ
	 C/MvuTRC0fo5LsQDlmUaNwX+GiEZarXbqOLUnQBDMoDeNTkh/RcS0PQAeXMZLGWJ8vkdL
	 e6W5o8H4JxOudwk4xeJoO2F+v/ZZXyniWYaGvLNRdP2I6aBJbeBWKC+IU01O9exHLEEym
	 o5vhLVRRvT0+rw5S8kMq5z3XbuG1jViFU+fgaqJ4jRYGP1dEL2HzO3JQV/3A/ahTay9x1
	 4ro3Fdt57VfWTkjp1gTFJPMZ63fAY+pAkxhqkucdkEX3/qu3XAKxyd+BGFhRKdE4eJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Eh166Z06;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=JxEnbcBa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C27A606A68F;
	Thu, 31 Dec 2026 04:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C27A606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Eh166Z06;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=JxEnbcBa
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BV3Zx9A1150578;
	Wed, 30 Dec 2026 22:25:19 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=uDm3mb0xIMcVpuFn3/8/r8hej1YK70Mm9MrMPdsPB
	HY=; b=Eh166Z06IG73F5bPJBRN8f7dSnyqihuS0v2Xb7L3g33NeHyYezcTNy50B
	egLD32KGWq5aq4qL3SbhRgzVWEuCV27bsoUsYDAFJMQlyLfrq6f/FQFd9EEC+vn3
	SVki9meINmvuDnHkHthxHGGj15SgOpZvLKhRCrypDwpZPmVaAy4u4s/mOt78erz3
	Qni6caOkLh3KZojhASlnw+xwKOcwbFGP1R72LrY9Neyck3Bg0yQAA/9jBsWDQB8V
	ErbEbHEIfT80bE4WKLOWCHMFBhp/NuS+LVeYNSpD+ylQcYcZFIJP/80AtVWna+xv
	XKPcORAnDr1f7ftz/p08TJeQGnrJA==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013039.outbound.protection.outlook.com [40.93.201.39])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jwf9q05f0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:25:19 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c0cZpZCkZew0e+RIUGcXCJ0Gzz1rB0R7646GjK+WtRu+3z722QJOhve8NDUMR4PCfUUT0omtdavAxwUCSoJxFYbtSYdLlLAeNb/0McBGwZpLNPjhdBMQeQU+i4vETEIaQdrmp9V7oS3EsaVs+G82FBsL1b8UEGBPx+kj07RdbvXhmemWAwp6KwdW8YLtgzK7jU4BRbeWOCf1dv1TuY0Vrr/MlaVAdExSOWz3Q4Kp8mZMCVbnZwhv7TGZFTGXaKDFQr2fHwGls1cj9gC6bmX48OT8IWG2LDh/9vd+/635RNSZYHbtleS+s3btZPUvdadUXBO5tLh/D85cXbOH+iBO9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uDm3mb0xIMcVpuFn3/8/r8hej1YK70Mm9MrMPdsPBHY=;
 b=jm0PH/x+CoqOSExJes7M0Go6AxeoLpiVT13e0Lzmc3i6N5I5tDnq0v1klr9jWwxC5mn7YGYtAdjf1ySWYoi322UtOajXBUxL7XIfnXc3sa3QEfNl10VdG2JcIJaEbOhYxh0qPU9vmIfBI1j6MOmWy+TME0A2JPZFvb0QID5LlSxmC/dfkuLlEGm0o/7e1qX7d0XHmemqjB60mfq7Aiuu6DsDNozBiwKvgUc4pjDgoy6yYvJqQnn1KEzXBVVTBEQ0YQn52y3Y8t1HugkF8BqdQbO28DchBkSjlGIuWRTayGxkxxR17P6QQchw7p7ZYNPW7lJKM+GhofSnXv1D+5RrQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uDm3mb0xIMcVpuFn3/8/r8hej1YK70Mm9MrMPdsPBHY=;
 b=JxEnbcBail38QwhygfpuiRbdOdCjc298VyACNA6F0dTTBlKJ9DoeGEVGIsuxMv4JkFUabKi6KHQpmb6TYezJaXgi0pG4mohmV5hK2tC5FE2N++ChYj2gYB5tcJwi9eDitAQF0mlSIZkdNGoaNG5e/1nPm3a1SQFY/JZruw5vB4w=
Received: from DS7PR03CA0257.namprd03.prod.outlook.com (2603:10b6:5:3b3::22)
 by PH0PR10MB4696.namprd10.prod.outlook.com (2603:10b6:510:3d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Thu, 31 Dec
 2026 04:25:15 +0000
Received: from CY8PEPF0000005E.namprd21.prod.outlook.com
 (2603:10b6:5:3b3:cafe::73) by DS7PR03CA0257.outlook.office365.com
 (2603:10b6:5:3b3::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Thu, 31
 Dec 2026 04:25:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CY8PEPF0000005E.mail.protection.outlook.com (10.167.247.24) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Thu, 31 Dec 2026 04:25:12 +0000
Received: from DFLE201.ent.ti.com (10.64.6.59) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:24:39 -0600
Received: from DFLE208.ent.ti.com (10.64.6.66) by DFLE201.ent.ti.com
 (10.64.6.59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:24:38 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 22:24:38 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV4NnCU3872643;
	Wed, 30 Dec 2026 22:24:33 -0600
From: Santhosh Kumar K <s-k6@ti.com>
To: <broonie@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>, <miquel.raynal@bootlin.com>, <richard@nod.at>,
        <vigneshr@ti.com>, <pratyush@kernel.org>, <mwalle@kernel.org>,
        <takahiro.kuwano@infineon.com>, <marex@denx.de>,
        <computersforpeace@gmail.com>
CC: <linux-spi@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-mtd@lists.infradead.org>,
        <praneeth@ti.com>, <sebin.francis@ti.com>, <u-kumar1@ti.com>,
        <srikanth.boyapally@amd.com>, <m-shah@ti.com>, <s-k6@ti.com>
Subject: [PATCH v13 07/19] spi: cadence-quadspi: move cqspi_readdata_capture earlier
Date: Thu, 31 Dec 2026 09:53:32 +0530
Message-ID: <20261231042344.2052320-8-s-k6@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231042344.2052320-1-s-k6@ti.com>
References: <20261231042344.2052320-1-s-k6@ti.com>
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
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005E:EE_|PH0PR10MB4696:EE_
X-MS-Office365-Filtering-Correlation-Id: c7a0154e-5fde-48e0-73d8-08df66f6100a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|7416014|36860700016|261223233116899003|23010399003|1800799024|56012099006|921020|22082099003|18002099003|261028144727099003|261022105027099003|261021123027099003|261026140227099003|261102123227099003|261021121427099003|261009223027099003|261009221227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	OcTN2twITowlTZEgx+aTALsLBD/LtW3FEOkRplqsZtd3AHpTQ5OoAof1RIJpEskjukzNfJdSgkluuPbJfwZZ06nS+E05LkUIQfVIIdh4RgV7jaGcbpRYbxW0dszbBVJN+DPBTKNKgk4aS8MfvCnTnHtIus7SwgC96R50Via5YRqE9PF5hFnXzQcKPUA6mghLWyznsLMqES/m1Cf27B1YujOKIx9XVqSW8qxVaMIuuJxZluNZJX21f1N89Z1fQ3tgQfz9JBrX5MHe0gMCufnAeu78zsOvsvIB0r28cvNbqbBUL2wbhJf59ipaBzzs+pq50FM5iF2b7jRQYFrFkBnHNI/piiG+B/RiFqf8tog0+y0xVgZuxio7lHXbdNb1ymabwl6Pul/lLBhwEAVRiLeuI/BObVYHCBDynHhXtKttYezLqP/iPCxS99c3rtgm1ftelSN2BG1+xleiStbCjwjFE9b+sfFJbFQF6bleDDFoCY9w6s/TvchmHeB/ajOVtZx8kIgrNUnM/KGvKQkrBwDzPLSVFyRUfmUsW7HvhuJfAt/ykMCoxckLBfxiUjhYJOff4ljFVWx5lg9RDnfSENovh17VxJpWGPI14O1EwQgZyOgfr0+VwTqtcN4VnJSywJL1TNj88+Zi+5WhXd+05rUdSMUo1/4wWnZbBFrFftqr56B9ZJCiiAdXFsB1mPww4sBuuFnsEDZnh8aaW2Sbk2QhUpBk52kGV3H3E89uJwKnZ7HqiM48sa1zb+AnukG7qmx4
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(82310400026)(7416014)(36860700016)(261223233116899003)(23010399003)(1800799024)(56012099006)(921020)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261021123027099003)(261026140227099003)(261102123227099003)(261021121427099003)(261009223027099003)(261009221227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zUt/GzobP+/DrrqyXlsNW1WzemSWNmQ4PC+sGxR60UbOF/qot6fxG5F7PltucuTuiakkAi1e685q2rSv2WFeReFATrrcCd9QKW17PCyOqB/9vZX2h1fQXGGoxMJo2WAciWpWaJrKoqNNsIeh58TE6XvCcQ9b/BXcUmNNQTCTRsbHDqsuILQV/ZgxdoHDzHveiPb8Kxldk9Gx1HNz1wnkfeV3aLPXoY18qTvUAE3l4xM0S+nZmlg4zaeqHm0KNgc+ZgXN56N9lGXZXEmvymeMhJggDB20YhqzbmGm3LbFE06QVxJSMuEcoaUGl/ChAHgtcRkVB3CaIHJJFdpKkC620p6Ccw36iPtTkxATzocmMXEsnioSPDsvS2QPOBeHb+3EyQCnQyzgRxajrMfm5LyESR86KekqnwWacvkHNR1uUMBkV/9ev8W5ywkWcoe9p05S
X-Exchange-RoutingPolicyChecked:
	L7hg5YX6s26UuXAMGiq4syJvqhx4i1uvzkNAyf9cVbbTmrghOQJKv4b0Rkgs4hy9ECkbJ6q9FO+mBisgi1fvSK3BqOa+6lstViYyL8odfylvGXIrQUv5KPfE4+JTQpBdxd/+5UZTYnslSfkFvrO5B0+dHwUi+VsVPtQWFyBdoLyR47ZTDlO0Mi8vKb0lMPj6qeVMeQcADYjAHP+vH61g2T+Vuhh2SpuCgXwiQkFQXtlFQBKIBp+4oQmhCuv5rcilcBqBr84C2EwtiyBUjIElg3juBn3b8FC2W3Hbbosf09F+6HwbWAECeLf815s2YFtaPkfYpz4O8jVEfu/5IuUTZg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:25:12.6179
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c7a0154e-5fde-48e0-73d8-08df66f6100a
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY8PEPF0000005E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB4696
X-Authority-Analysis: v=2.4 cv=EpxHPicA c=1 sm=1 tr=0 ts=6b35d92f cx=c_pps
 a=OPuTCcLOD/60NKbq+Taa8g==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=P-IC7800AAAA:8 a=zd2uoN0lAAAA:8 a=sozttTNsAAAA:8 a=2vpyfyhlguDYHLkT4YcA:9
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: ANyfiMnus5QC5tOKlb8W1fm_sxPrRHX6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfXwYTGIGnMBlIl
 JIlOc8yJ+pW0Lu2jwVOvU9IPSdWtvCYW8+zkwaxp+hhteCOEdEWwY62PM5158tzanp37YkrK9jV
 MpsWa+1ZmQGu2x6ar2EEVCp1OO/UjWw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX0HLFYsWGExcG
 qFBZpV6OS493tCXO7bjv0c5MFNEYonrtq50j0fzOq/R97zWtlKXDytMrKz8IkyVhDMOK6JvzIVA
 6hQck+LuJ9sbjRJbV747wE3RdkQIu/JBeCcPD4sKuLyg5EU7CSMFb5DiruWjs13Oy0cxn3l67Uk
 n9IJTVrgUsz/fd7dAGiqvJWwbxJsXsBlNn+3+VWcCCBI1exmTTj7SK2F2XWV9MVoySZeQT6HIJ5
 oXQuFqjVKa/Iq2LeTS0E+6KmQHd4m2aig6ilLHa9FDzy8yc0Cni9tyipvajWdqekoPIFocuKsby
 tLuEA4RyOAidEXgGymg3PAYgFnU7N20IFjguNFoINyVJ3N6QVv8H4QFmNQgZNSnYOGkezFeW7gA
 o44GUe84uhnICMkk5PW8SBO+d2E6wGPeLV4hVcZ0B0d+9YoDdkdRm0X3TzR937Ry1hXjyNIE2pF
 v3FZbA1IuNdxYAdM3ew==
X-Proofpoint-GUID: ANyfiMnus5QC5tOKlb8W1fm_sxPrRHX6
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310017

Move cqspi_readdata_capture() function earlier in the file; only its
prototype and one continuation line are re-wrapped. This is preparatory
refactoring for upcoming PHY tuning support that needs to call it
without a forward declaration.

No functional changes.

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Tested-by: Srikanth Boyapally <srikanth.boyapally@amd.com>
Tested-by: Moteen Shah <m-shah@ti.com>
Reviewed-by: Moteen Shah <m-shah@ti.com>
Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi-cadence-quadspi.c | 45 +++++++++++++++----------------
 1 file changed, 22 insertions(+), 23 deletions(-)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index e0ea88a6be30..78a1c901a8ce 100644
--- a/drivers/spi/spi-cadence-quadspi.c
+++ b/drivers/spi/spi-cadence-quadspi.c
@@ -458,6 +458,28 @@ static int cqspi_wait_idle(struct cqspi_st *cqspi)
 	}
 }
 
+static void cqspi_readdata_capture(struct cqspi_st *cqspi, const bool bypass,
+				   const unsigned int delay)
+{
+	void __iomem *reg_base = cqspi->iobase;
+	unsigned int reg;
+
+	reg = readl(reg_base + CQSPI_REG_READCAPTURE);
+
+	if (bypass)
+		reg |= BIT(CQSPI_REG_READCAPTURE_BYPASS_LSB);
+	else
+		reg &= ~BIT(CQSPI_REG_READCAPTURE_BYPASS_LSB);
+
+	reg &= ~(CQSPI_REG_READCAPTURE_DELAY_MASK
+		 << CQSPI_REG_READCAPTURE_DELAY_LSB);
+
+	reg |= (delay & CQSPI_REG_READCAPTURE_DELAY_MASK)
+	       << CQSPI_REG_READCAPTURE_DELAY_LSB;
+
+	writel(reg, reg_base + CQSPI_REG_READCAPTURE);
+}
+
 static int cqspi_exec_flash_cmd(struct cqspi_st *cqspi, unsigned int reg)
 {
 	void __iomem *reg_base = cqspi->iobase;
@@ -1274,29 +1296,6 @@ static void cqspi_config_baudrate_div(struct cqspi_st *cqspi)
 	writel(reg, reg_base + CQSPI_REG_CONFIG);
 }
 
-static void cqspi_readdata_capture(struct cqspi_st *cqspi,
-				   const bool bypass,
-				   const unsigned int delay)
-{
-	void __iomem *reg_base = cqspi->iobase;
-	unsigned int reg;
-
-	reg = readl(reg_base + CQSPI_REG_READCAPTURE);
-
-	if (bypass)
-		reg |= BIT(CQSPI_REG_READCAPTURE_BYPASS_LSB);
-	else
-		reg &= ~BIT(CQSPI_REG_READCAPTURE_BYPASS_LSB);
-
-	reg &= ~(CQSPI_REG_READCAPTURE_DELAY_MASK
-		 << CQSPI_REG_READCAPTURE_DELAY_LSB);
-
-	reg |= (delay & CQSPI_REG_READCAPTURE_DELAY_MASK)
-		<< CQSPI_REG_READCAPTURE_DELAY_LSB;
-
-	writel(reg, reg_base + CQSPI_REG_READCAPTURE);
-}
-
 static void cqspi_configure(struct cqspi_flash_pdata *f_pdata,
 			    unsigned long sclk)
 {
-- 
2.34.1

