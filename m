Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691142;
	b=RTnm+tL9oSA8ePdQ3RZFyDUWI0lilxSz4Q3RFFZ8nqoTQCTjoSWRCmjjPYe50LLwyZNk
	 W+VFbLBooWzrjmo7Mvdmy2GyMx3F1O+uyjn3BEuXGOs4m66lYqPjE2MDhfT4NySZxVumN
	 gARs0LiFOa23riUUGvfHDJAx3LUYKP9qsihOVFquJltupxUsVTC7Dx/ocMV0GywG+H4z9
	 hv2HEp2XBM4kDXNrJ0qwp4YIAgVKV397a1fR4JNAbJjM5p/Gdb6Rm/rSJEE9UpRbHy346
	 CaMPNzViFF+uP0M7dcIVhRDONwMSC2K65Yw5YnN6dEJnQvtGBu/KlrVK5UZZJZGXr0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691142;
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
	bh=1gte0tR/lwasHCsZhzfY+GKoIP/cHQjkNQ036uCcFNU=;
	b=ZIE5dMv20iSJTdedFVJHUMBLop+mGmTbNCK4V8DaIY5GH9IevoyaAe3Tvyk5Lx7WQz/F
	 VacUM+2qlwiqMnfECxsQcxI9XVBZdBorHDikEMw2nOmHzEprOCt+bW6YW18DQi0Z9zytA
	 Vx7fg7Zg0ac/uKIqv6TUrDeeMcR5rkRNXQIRbdxnyGOxjDuBsUyWEtnrKAuKSik+B6EZB
	 QX33IL9waNyDJ1Jkv3qayCN1voW/VbjiWA1z/fG/O4pFgtm1qGMT905WY98bs2g4PrbaE
	 tasGbpv8oG/JqXIYVsVsNf4d4T8dzDS0FYEa4ACvg7ECZ8JS3aT1olaewaoYsr73FpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=QpWtEF9G;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=DAHtBwxo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00749606A68B;
	Thu, 31 Dec 2026 04:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00749606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=QpWtEF9G;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=DAHtBwxo
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BV3aIQd1150838;
	Wed, 30 Dec 2026 22:25:24 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=1gte0tR/lwasHCsZhzfY+GKoIP/cHQjkNQ036uCcF
	NU=; b=QpWtEF9G2/6x8tefkKtLIKna+M2qIi2eyBnjjCpW02XTEwbvuM/DtaCYD
	VKJgJik+LJiMMB7S2j2ptZouV9Izj938QAmSXonP9aUiHqEKpHAllofW9+8V1KWh
	HO1E00xgvC4ZSdWQw5ZqrAn50TRLfoBi/bBcfJ8tQFJfnRTApr3IuVYSeOp0nrjP
	Sa5gwGozlM1QYnn60muNKIxMpGvs5tBPEjaOkm1XD8pJZrMeQwG9o5ONRh0ogVBH
	gBw2cOHRHjkzV5iKXK2D3Z+BSM8ln26S4GPL/0Fibs3nqC5UpOBSln+t9FM3MQ6l
	qJEjS+lf6OMIjNaqWHNmppvszeS6w==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012055.outbound.protection.outlook.com [52.101.53.55])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jwf9q05f8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:25:23 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eOjJQv3GGvuyyDfikAxfhiWHECaDLdKu7hdcEL+yiAk5rgmGu73yJEahRkCi+xcNulA7yBHkJpsZw9TIldbyHMrG6E3NnMfJHReGJdQHaZMo9Q9TLot7XDj+yKhNsmWW5Qt5QKP5PK7lRoW3dY9i5VpagvX7woK2BnM1pt86BQN7cjRW70OvrBFUjPaqMGi9qUvAzylVfgIM2KmohwhowiigygjeD090s1VeODylIUyPHK16yVkbLGW7kgf+P+HcIm2V4YFQylAJ5c6z1XuiMxmma9Swqyj+lmfgmDDolaHx1ayZjbVzt9/FxQXhHvwRDnDvq6FWkcOxNRkLp9Sj+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1gte0tR/lwasHCsZhzfY+GKoIP/cHQjkNQ036uCcFNU=;
 b=gCMp1GBcLFVrbf/uKBFk9MasS8b0DYACdASn5s8avULOn6vpfxycUzU/ZniiMTdt5aHRTQJ9c7AoX6ul7Kw8tSECYgHvZKzvu8qF5FcovzXxvR79MN79vdKYO7kFCd44wsl6oZnQpYh9Xq7mZt8iRHG/LFptSaXUrAaiRTGysjBMqqK3/zNGs6PDqud7DUg3qXazAJNihY9I4xVT/jROCGfWYUjhwGEsvlLR9c4d0zpJapGLkEOHw9uzBRFq2vlAi2I+foUasQYGtNQuqF7+3V+B0yDRRB0/6SQDt973+g4oQpy7M8xzi4ShX4loRQD6xjytvNtplCYzQ9wNbOIJWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1gte0tR/lwasHCsZhzfY+GKoIP/cHQjkNQ036uCcFNU=;
 b=DAHtBwxoC/RRIod0wVKtmMzL5GpXK5TZ/7iWsr3rQgKfNAEldO3qKyIQ0/yVfh7eoQ3oKeqX6PtcftAfUZAi0de/5/ZK/j1ky/QuvAsvulx+MHuNL0lMiY7byz1PaXd+02aiooVYC812tcz5c5UabdEkRXxdEkaF1QnIy44+gCs=
Received: from CH2PR08CA0027.namprd08.prod.outlook.com (2603:10b6:610:5a::37)
 by SA2PR10MB4732.namprd10.prod.outlook.com (2603:10b6:806:fa::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 04:25:18 +0000
Received: from DS2PEPF00007105.namprd05.prod.outlook.com
 (2603:10b6:610:5a:cafe::36) by CH2PR08CA0027.outlook.office365.com
 (2603:10b6:610:5a::37) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Thu, 31
 Dec 2026 04:25:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 DS2PEPF00007105.mail.protection.outlook.com (10.167.23.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 04:25:16 +0000
Received: from DFLE203.ent.ti.com (10.64.6.61) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:24:45 -0600
Received: from DFLE214.ent.ti.com (10.64.6.72) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:24:45 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE214.ent.ti.com
 (10.64.6.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 22:24:45 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV4NnCV3872643;
	Wed, 30 Dec 2026 22:24:39 -0600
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
Subject: [PATCH v13 08/19] spi: cadence-quadspi: add DQS support to read data capture
Date: Thu, 31 Dec 2026 09:53:33 +0530
Message-ID: <20261231042344.2052320-9-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00007105:EE_|SA2PR10MB4732:EE_
X-MS-Office365-Filtering-Correlation-Id: cf6d148e-cfc1-4471-bbdd-08df66f6128a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|82310400026|36860700016|376014|7416014|23010399003|1800799024|56012099006|921020|22082099003|18002099003|261028144727099003|261009221227099003|261009223027099003|261021121427099003|261022105027099003|261022075727099003|261021123027099003|261102123227099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	z4xazskPySiAN1DJ1DSR3oNRElZOJLDLbMg6MZDqA4Vv5GLwGYE27ONTrRBkOKsci2uM3zzLfJFSghMkQGBorLokxELzpLt/RVXzl8zGmclqEzrwaFlKVixxc7RWETbiNMY3z6tmzHZDbVG40iWGVWxg8nnHJM/69I4/PZz5jAVi7xjSwiJWts5DOWQKbyzuiooGH2SQiEWFP2h7UQgVsQlBDboHy9QQ/qpoM7UyE9mZSE/ySs6p57lWDkwCz3QXpECLfTHq21z3cVcQEtWq4rb/QgFdSZmd6V4NDom+GG7nkD0/Wz4iat5cgjI/o5HgbRk4VrKcxaxOuuKsejktU/JSDOKePPiDLXTNMI+nVxyYvJGnHqvQycuIzzd/mwNJP9zL1zV7QJuNaoMo8iHgBuSaFknojo/KLqO+g9PXsZ7RyqeNFYQCQ+diN4pBI89cEJU6WrSsRZiSD1mf2q9yk7JawkEDzmY3TbzSt9w/O44+Pdo631i0jhxpKHvzw831k1m29+TG88z8PZjBrD1Bwd4e7bMH3Gr+Q2jARQ5bOUjn8795yc8D4RyeA7ABeaNRK/yvHX6yvr0LwG1/7YgViCKW0dkAvvw9mpxg59lzabBecg8SYLYgaixumO1MDHBX6hOD2rkoS3wsB+LaXu1y+twQCS8oyv+l+jG4SLqYktxwx3HHEGcw8VhRU+AvZtubMCZCd7gwFW45p+P2NVInUFSQed3IoJcPYOifQet+1F2tisymlCOOfY8D6f3Dw7yH
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(261223233116899003)(82310400026)(36860700016)(376014)(7416014)(23010399003)(1800799024)(56012099006)(921020)(22082099003)(18002099003)(261028144727099003)(261009221227099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021123027099003)(261102123227099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	gejZYtEhmC/tJqa+UZ2wwdlAkZcA9iyUDyt2EtOPK2CBOgePtgzxO7hsoUKRGT5xAEy3mm7xysGqmmgy+gYXondGbS3UUfK8AlCnzl7ZRcZDRRGkfAnygwpa96SsxdkNe7PWR6ArTuqgEzrEaCXtt9nG1ZSDaQtY+lYnhPtrtWBh+LdX5GnwuxG3M4NSCxVBCsnXk9eN4aYpmhFlr24q/SqtrhcHVp06vKD2tdLOCn0FvGf3eB4wkGtv1VwRc8oQ1ro3h/tn/wyFv1Y/ix1HIW39ufj/GFLx+z3Ni0iyCU3bkz9Evos/Xp6TjHrin+KRUhjWiAx5FExoluF7IvlRyM5cBZ8pkrqcpAeYOCUMP1MAyeH+VQU6VXoQkET8zDngfo7tpHVHIa1SiSpk/uHr/YQncGMlpum8VXPD03sNQj5xuURcQCdadSzZtKNK6hEW
X-Exchange-RoutingPolicyChecked:
	WmpIKa896hEUOKWct6ACu3Ileg7hXClDxaLqHdrcO122+6vlVRu7OEpoaMs9kuyF6lGQKi/9DZ6o4SmMubItFz+Jm8rE1OBJ5MpVvmwLwopZYCBxmIn84cXidj7ro48uePuov9zKPcNJsr+/NjLJDGutv9dVvQh1jeKDEcRcL+n9hBUbGLuv3TlQDnv7ZTlXnWhTbofFgTFQ8UIgvZySeTU0x1zbHPWlmm3S4y1ffPZnp+1RcbtBw71MoyMcIm896AmD8ehNlNZ/grv1P5PYmFXVyEn/7cP8+Pf5W/U/p1WfgfJOHyFsW4Va53qvc8TqYIGmgZ30aKiVLmlnqfOv1g==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:25:16.8048
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cf6d148e-cfc1-4471-bbdd-08df66f6128a
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00007105.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4732
X-Authority-Analysis: v=2.4 cv=EpxHPicA c=1 sm=1 tr=0 ts=6b35d933 cx=c_pps
 a=ffjDj9JMBHEDizK9ymob3w==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=P-IC7800AAAA:8 a=sozttTNsAAAA:8 a=noHgTMMr3PO8yRf7mIUA:9
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: w4ZeIIQS6dNc5B-qB5Cq4qc_K__CItjV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfXyuVEjdgwCTHY
 wRZiduS2PkNhgIdCMBIkbCQhv4yX+mR9JyhxKVICiSjW3hWxCtKuVbLe1hvUNZ9oLtlhgNqmIn9
 pj1kISAaCDPZgRg+OqpVwxw0wN2ldDk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX9xqVm477HlLz
 H6ZL0BAMkgMa3YTEy/dG7WhQ1jHvUh10dbw44GliWSarn2aD6LQhwphMnCTu14r2SRxTCLx7Gea
 hw+PJG89M6Q/J5o7pLZ1K5OshmGUIesqellzHvOOxUdMBLRtVu2q592MLPl4qtRH8oqm2Z3nOVB
 zCnUhRP0AUcSZmJ2egAkMf7EfK47axi9fnUuW+K8PTbpF1t8E70HrQz3i5LB/TeylMnFlZv/MfU
 P2jfRUrxV7sG7RZzvYKg7QuDEwyoS3yxq1RkaBYEonMqxUUtCewgCe+Zrsalv8qSLZgao7MVLE2
 qDb6nOmMN/6gixMjV8So0rs13QksObUCD7V402HV6+pj8557wZNr73DL7lHJuT+6Y2+DEfFRDHf
 AE0vfQIkERsn7TgHx/v/GSFZ3A4NMsEBlwCLsn0I7kngNN9W6+ihLr0m2N1A7372PdFL0XWRasy
 +CWEES4KGwX1FL1Sipw==
X-Proofpoint-GUID: w4ZeIIQS6dNc5B-qB5Cq4qc_K__CItjV
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310017

Add DQS (Data Strobe) parameter to cqspi_readdata_capture() to control
data capture timing. DQS mode uses a dedicated strobe signal for
improved timing margins in high-speed SPI modes.

The existing caller, cqspi_configure(), passes false, so the non-PHY
read path now clears the DQS bit in CQSPI_REG_READCAPTURE, which it
previously left untouched. The driver never set this bit itself, so a
value left there by firmware was kept only by chance, and it is lost
whenever the controller is reset or power-gated, as on K3 SoCs during
runtime suspend. Clearing it keeps the non-PHY read path from inheriting
the DQS setting once PHY reads start setting it in later patches.

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Reviewed-by: Moteen Shah <m-shah@ti.com>
Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi-cadence-quadspi.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index 78a1c901a8ce..ad9fb6f40b67 100644
--- a/drivers/spi/spi-cadence-quadspi.c
+++ b/drivers/spi/spi-cadence-quadspi.c
@@ -193,6 +193,7 @@ struct cqspi_driver_platdata {
 #define CQSPI_REG_READCAPTURE_BYPASS_LSB	0
 #define CQSPI_REG_READCAPTURE_DELAY_LSB		1
 #define CQSPI_REG_READCAPTURE_DELAY_MASK	0xF
+#define CQSPI_REG_READCAPTURE_DQS_LSB		8
 
 #define CQSPI_REG_SIZE				0x14
 #define CQSPI_REG_SIZE_ADDRESS_LSB		0
@@ -459,7 +460,7 @@ static int cqspi_wait_idle(struct cqspi_st *cqspi)
 }
 
 static void cqspi_readdata_capture(struct cqspi_st *cqspi, const bool bypass,
-				   const unsigned int delay)
+				   const bool dqs, const unsigned int delay)
 {
 	void __iomem *reg_base = cqspi->iobase;
 	unsigned int reg;
@@ -477,6 +478,11 @@ static void cqspi_readdata_capture(struct cqspi_st *cqspi, const bool bypass,
 	reg |= (delay & CQSPI_REG_READCAPTURE_DELAY_MASK)
 	       << CQSPI_REG_READCAPTURE_DELAY_LSB;
 
+	if (dqs)
+		reg |= BIT(CQSPI_REG_READCAPTURE_DQS_LSB);
+	else
+		reg &= ~BIT(CQSPI_REG_READCAPTURE_DQS_LSB);
+
 	writel(reg, reg_base + CQSPI_REG_READCAPTURE);
 }
 
@@ -1325,7 +1331,7 @@ static void cqspi_configure(struct cqspi_flash_pdata *f_pdata,
 	 */
 	if (reconfigure) {
 		cqspi_delay(f_pdata);
-		cqspi_readdata_capture(cqspi, !cqspi->rclk_en,
+		cqspi_readdata_capture(cqspi, !cqspi->rclk_en, false,
 				       f_pdata->read_delay);
 	}
 
-- 
2.34.1

