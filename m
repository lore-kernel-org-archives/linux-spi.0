Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797971675;
	b=YsrwyTVgTUlr8iqYWK/WCXyyRzUrxoYkN8gOf4pj48565ifD6wAN3uSkAgug1vUJ7tFB
	 2XUTI/Fs+6Wb7GWlJRP/F15bk/vGIKjUroROmvfJp2FGqepmx44xvuwgRPzvuQtb602fI
	 LmDvw1W+ejRXgbS5sXzUe+u6joaWSbyumiITwP5ESMAxu6c0yrUQ9BB3YKQWl5BZ2vW6O
	 RyGeV9rG+UdB91bg8Cr7Va9X0FgHpCHmW2VFxrV0SoAsAN9S7JomEC+mhjJBUTi4RZtTt
	 URQGGCP+Lb4mysTUlbZHt9XZU6pjouVrUqmEQbV/gWAWuc+/b3U5UJlDbPmXvqElTEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971675;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CB2T6b290YDHbZNrAusLC6KhD8hcVkuSSt2A1etqmxs=;
	b=FbTrLmLRZGHCXGeX/qO4gIyCs43NEdq0cXJX5ibEn3/cx5JjQP0DWjl3qjFazqMIIpsj
	 dyghEtibCDT4/1D78PovJqXfJ+YFhZrLT31CuIoqNA/VH9zuY1338vkaGSl+686HI0kRA
	 EtKF3GZckcJ3mRRli/sMqR/LGDz0t9X6DX5QdBNUwpjcb0mv0gqW5QlxApTpw47eBfjLH
	 YYBmAShV1v5Z/BjZASwj1iNAl+pyxzq41DARBS47S76kDyK1038dIpMoaZSPsuQI9apkz
	 hPqsja1esasJTRmbGj6oP2QTIxtUKeWefuj0w65z9nx0tDlZqZVQF9X4d/tVGbA5QSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=my3ySTks;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=CaarGp+b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57CE606A681;
	Tue, 22 Dec 2026 20:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A57CE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=my3ySTks;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=CaarGp+b
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BMJjvdx2354323;
	Tue, 22 Dec 2026 14:34:08 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=CB2T6b290YDHbZNrAusLC6KhD8hcVkuSSt2A1etqm
	xs=; b=my3ySTksBoBvy0vISTd1gJDSr8lGew2rN9lIWKdSrawEXIozs45OCixQ4
	wFOrWLTvQEpmo3/vTL/KHfKs1ELIQZl0weXOlHlN4sK1pR+PNbIwXHsBWRlViDdy
	1sIJrAmkbsFcQ4gDUe2RDocFnEHCHdmMzfT/25bft+f7tGpsVomHnroEzKQiDISd
	YCm6Zrpi/+dP8d8MrF7C7HaA0za/EUbGGMKwRy5GUJ+/H/36C8nDjUFSGtx0e8V+
	RatpM1uQCbWeBF0Sb4r8Bxq4T48B8C3XR2T4cod8B4M62OaqN/+TsN7uJlrMVfRT
	m/GGwFa8A/wRbtcOxsknp9SFZcR5A==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012007.outbound.protection.outlook.com [52.101.53.7])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jq4wd8q2f-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:34:08 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tIJV1PvoSKo1byezWrFlj9+Nf58EVrUA4zTXn0Bwok8Jq7Ih9buPhRVXdfmbpc9ymjMoHJytVGrizSwABWLjynOITL7u63t+E2i2YoDELXXqTQiJQq78bEbNWE2sehq2WnOAZnyiB1gpK92hQ8jBuM+fr1o8vjUN71buOenPmvCXQg2B3ZrDUKqTwIiaKIsIb6GrocFhYPyLml52Q9ZZMvYPyPqBkQm0Dlqxc2sOAJOU06wCDFty3ImYAPM2mZhm49YsDztbdgICh+o/n8jm/4vVe3ZdPeBcoPlmxkmZQjTLP58sADvpZ8SxJCoUlPatu11tF8a486DGM++JIqJwNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CB2T6b290YDHbZNrAusLC6KhD8hcVkuSSt2A1etqmxs=;
 b=Jw6k/KDtDRop9zhyg+Maop0cloPrHvn3N1uyd45BuUn0n3+FOgN5aFdHItojdrkEcMraC4tZ03WXlbIUm2TR/NlT/BufCk1xtlfNYhiYEu7j3pWc249+3+7TEfvItKrfMqM9SrTzGJN6u5zfr8VNe+HH5U2Mp5MUxiWEABQTjKGvra/mSE7QHULrUgbBVthpycry4c3FwdG2dzxVpsRl2iI/ROkVmWjNu53PEzz8PXq8wF+H028H6D5w28l83FVebRy5hXhixx/YTgK/g/T+OLcHAeOGUbKcEXNw85MZUr3MLkelTLdYWMDSTt14Egz9K472rMCik8mdQz/lPhVu6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CB2T6b290YDHbZNrAusLC6KhD8hcVkuSSt2A1etqmxs=;
 b=CaarGp+b7gjDe54S2N5awTyxbFWcpNB3+DO0+rHX7pH6XN3SCpX4EWPBU2RR2X0gj61Pqn2FDjx6JWyFGZwiLP8w2X/7rvAd2YOc9Bp8lttA4LRwwZ1pQqNaESKAVOXUWnYt568lNskkU6iIgC2weVuzcVY+FUYP+ymHIr11+eU=
Received: from BN9PR03CA0110.namprd03.prod.outlook.com (2603:10b6:408:fd::25)
 by PH7PR10MB6354.namprd10.prod.outlook.com (2603:10b6:510:1b5::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 20:33:54 +0000
Received: from BN7PEPF000000AA.namprd05.prod.outlook.com
 (2603:10b6:408:fd:cafe::69) by BN9PR03CA0110.outlook.office365.com
 (2603:10b6:408:fd::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 20:33:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BN7PEPF000000AA.mail.protection.outlook.com (10.167.245.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 20:33:53 +0000
Received: from DFLE204.ent.ti.com (10.64.6.62) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:32:56 -0600
Received: from DFLE206.ent.ti.com (10.64.6.64) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:32:56 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 14:32:56 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMKVXAK3774297;
	Tue, 22 Dec 2026 14:32:50 -0600
From: Santhosh Kumar K <s-k6@ti.com>
To: <broonie@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>, <miquel.raynal@bootlin.com>, <richard@nod.at>,
        <vigneshr@ti.com>, <pratyush@kernel.org>, <mwalle@kernel.org>,
        <takahiro.kuwano@infineon.com>, <grmoore@opensource.altera.com>,
        <marex@denx.de>, <computersforpeace@gmail.com>
CC: <linux-spi@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-mtd@lists.infradead.org>,
        <praneeth@ti.com>, <sebin.francis@ti.com>, <u-kumar1@ti.com>,
        <srikanth.boyapally@amd.com>, <m-shah@ti.com>, <s-k6@ti.com>
Subject: [PATCH v12 12/19] spi: cadence-quadspi: enable PHY for direct reads
Date: Wed, 23 Dec 2026 02:01:19 +0530
Message-ID: <20261222203126.648930-13-s-k6@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222203126.648930-1-s-k6@ti.com>
References: <20261222203126.648930-1-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: BN7PEPF000000AA:EE_|PH7PR10MB6354:EE_
X-MS-Office365-Filtering-Correlation-Id: e8ef4a94-622b-43c1-506c-08df606ae4ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|7416014|82310400026|376014|22082099003|18002099003|921020|261102123227099003|10067099003|261021133027099003|261021121427099003|261022115727099003|261026121527099003|261009221227099003|261009223027099003|261026130827099003|261022113327099003|261021135927099003|261026135527099003|261026140227099003|261021123027099003|261028144727099003|261021130227099003|261022075727099003|261022105027099003|6133799003|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	818h0AoeOgJ5NksaMXLYBEF7SvmCeXg5RIJFqcYZzSZZfsPqxTJmjet6/B1EAg09na1DBK2ceopD25I9B5Qny+U3fGy6qRSNsueEOxSNC48N3Zdg3IkpV2iCC/9s4r1/bHEGvKKi2Al3RFXC6UQ0UBWCtVMMkA08ZW4w0PacfLGBvXypUZ8+lFWz80rB5/jsG5WY5u8RLr6iASIPDfFazvubQueMTewuxUyeJ2PHvMXWldkeRS7xGM4nCt84oDpk3DIfcwQlpZ9Dr43qO9RTd3Ixo7tBe4sLs8JveGl+NY3lhwdCZDKa0CHX1gpVgda7u7dQQDLvrdDO/vU//wkvNE7GSg85t1/U6et7C2gg9RwkcxNN9qduvgUs6Y23nvW23G3AmWY+No9VuBVltZarDee+bK0j+0dXtZBxMITQ9hZVLw2OkPfHLgwgOq+jLriEuopscAmPCCXPo92mvP2ewj+BWvP0PfNX73zWVfcJpAjdmaQD+pAMWYUCPzmbQbDSDjzhaQOzO3MD853q7RVgbr0EFNOPEvCzQhZtxCG0Q5cj7ll2xFJ2lTmWuyiFrb88xEHFFBeAltz0wne8biVFTvarS4bdZ2rAMzyyMQhhF/eJ2mn3J/VJXT2kdu4Cl7mN3MEYWuOn3eyO4pvN3i03GgqtzNQY2nOb20syghDWSCuyh8Rm6uKR9fmEB11wT9bT
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(7416014)(82310400026)(376014)(22082099003)(18002099003)(921020)(261102123227099003)(10067099003)(261021133027099003)(261021121427099003)(261022115727099003)(261026121527099003)(261009221227099003)(261009223027099003)(261026130827099003)(261022113327099003)(261021135927099003)(261026135527099003)(261026140227099003)(261021123027099003)(261028144727099003)(261021130227099003)(261022075727099003)(261022105027099003)(6133799003)(56012099006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2iCopu/3GVlRik9/YgyuhE/IELrqaOI2N5DmsZtYicFzlPjE7b8aeCjJDJVmEBbBqtCTGlEo5kwFr4IAA0ob7X7xS6ljNZ8QgEvzmxvMWcGVC4TyZV7IIQLodl9U2flYNVl6kJbC6nFv3uOYAjegmcGwny+YcVPAGWczI45Bo4u2tLWB0X5ZRyGbXypzqVnwsSmQtl48u4T8o7pHNAhn0fHpDh2n6XN9W2uwULOFs5YZmBcPg4fpSDeymnRqihg8zoagir+40c9c76fPT4yW7+tpBuKZZEsCM1LA2sGumj7UBxb21VNiSJiB8QGIH+9A/uD+x/T6+MdogNiUhG/wFq8JxYoP6GaPidTIHILCcJi/NHP6BMu3Ef3OV+h6r8bauMjU1j70f1YVC6H7PHixAggBp6BVk2nIm1XA7Ox1AETelJr+ywExwMwl4YAYBa6/
X-Exchange-RoutingPolicyChecked:
	V6Bn5FalRSR8Wovpyv16OxnfkNaD0hx38lGfUYLU10Ts+xzaCqNqJNiE0UZPxdlYBIeeU5vaPtQQmIWH/TnRQvqv4VgLCg/A8lK0JULRMtywXo9KRBRJCMgH7kN/ud9BkirF30pKIROBKYW6faYLXJvewudDgeFx4o7JPTbyhq6Fyb2vmj49lFgMd0QExcnywfCNydiKhojJRKcWRMCfNDLnzv/9C7eJJFQsRoFby4DK3ynHowhz03d8u3+BN+L0/aEaJdE0znHbsftpnabAYvgTR/nXXlt+wsjPPDQoKI/ofJZ58EUOBKj0N7lNO/9m668WIlqBa3iFeBMYw0aCRQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:33:53.2151
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e8ef4a94-622b-43c1-506c-08df606ae4ec
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF000000AA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6354
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX3iNjIouT1Sj9
 KcItBb0kCTisZfU6ajU/AR/PhuZC+o21wcSE2e6x3zK+yN/pDpVz9j+P/LbfG1mF+fQx9u1go2T
 ns9CFoiWrFSQl63qTpLDCSd9L11Zw0nHesFX6q2Inh1qSZYdGT/8BZnzIY/FE8qyQ55rnkxWut0
 rpd7bEHeusk1t39Mu15KFwezniARYpIpqGnmwc6v1udTcOgv8Z7kKUTmxATcAwXZ/ESZXGb43Wl
 2PPFxo1mWnjAiQQI4HmLmFSyEQDKj+KyzIt7xOvAcBc7GcvSawrbL5JovIuh1qry3IZ0KytkHWW
 8JK/rJsClNpkfB7t6XsvIbTLdXEyyuwSPaO3fKakx4XnTVxzm//Z4MroAfvz1H5JumVHfGP5CFo
 0J2fczCt6OIgZOXdh6VsmCdBCqcGmavhvg5xSiuz2PTamTFWoYjQzQOacIOrdvqp7hMciX1f/ft
 AYvXnbarHWwDR50D5Hw==
X-Proofpoint-ORIG-GUID: -q9QipA1eV7xKbzjKojpgApnG3H7bcwg
X-Proofpoint-GUID: -q9QipA1eV7xKbzjKojpgApnG3H7bcwg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX+SYUHteOkJJY
 WXRioLfcpNCS3ZAj1H3vJ2mOWsJIQ+BK5C4XBNOULMfQ1Yx/FaUhkIvR2lSZm/9UgUO9t02yfNs
 ohP4ysKsviwIxlPO5JFHET/wqbRo6bc=
X-Authority-Analysis: v=2.4 cv=E9FYNqdl c=1 sm=1 tr=0 ts=6b2adec0 cx=c_pps
 a=OViojaO3c1oaidwcGWKC2A==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=sozttTNsAAAA:8 a=SQoRtECW2l3UJ-A4sxQA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 adultscore=0 malwarescore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220065

Add cqspi_tune_phy_read() to toggle PHY mode around a direct-mode DMA
read. On enable: reprogram the DLL from the per-CS calibration result
when the hardware values differ (handles alternating PHY reads across
chip selects with different calibration), configure read-capture for
the tuned delay, assert PHY_EN and PHY_PIPELINE in CONFIG, and reduce
the dummy cycle count by one since the PHY data-capture pipeline
absorbs that latency. The controller is confirmed idle before CONFIG
or RD_INSTR is touched in either direction -- including on disable,
since the preceding read may still be draining.

Add cqspi_use_tuned_phy() to gate PHY use on a successful prior
calibration and on the op requesting the post-config rate.

A read that cannot use the tuned PHY -- untuned, not aligned to 16
bytes, shorter than CQSPI_PHY_MIN_DIRECT_READ_LEN, or lacking a DMA
channel -- must not run at the post-config clock rate: the controller
has no way to sample data correctly at that speed without PHY
compensation. Add cqspi_direct_read_fallback() to drop the clock to the
base rate for the duration of such a transfer; it keeps the existing
choice between DMA and memcpy_fromio(). Apply the same rule to the
indirect-mode path in cqspi_read(), and run STIG ops, which have no
PHY handling, at the base rate in cqspi_mem_process().

A DLL resync failure outside calibration disables the tuned PHY for
that CS and the read is served untuned. Tuning is refused when the
pattern read itself cannot use the PHY path, since its untuned fallback
would match at every calibration point; a calibration read reaching the
fallback anyway is rejected with a warning.

Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi-cadence-quadspi.c | 245 ++++++++++++++++++++++++++++--
 1 file changed, 229 insertions(+), 16 deletions(-)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index 0e2f8203422c..3befc0ff7576 100644
--- a/drivers/spi/spi-cadence-quadspi.c
+++ b/drivers/spi/spi-cadence-quadspi.c
@@ -6,6 +6,7 @@
 // Copyright Intel Corporation (C) 2019-2020. All rights reserved.
 // Copyright (C) 2020 Texas Instruments Incorporated - http://www.ti.com
 
+#include <linux/bitfield.h>
 #include <linux/clk.h>
 #include <linux/completion.h>
 #include <linux/delay.h>
@@ -135,6 +136,7 @@ struct cqspi_st {
 	bool			is_rzn1; /* Flag for Renesas RZ/N1 SoC */
 	bool			disable_stig_mode;
 	bool			phy_tuning_active;
+	u8			phy_saved_dummy;
 	refcount_t		refcount;
 	refcount_t		inflight_ops;
 
@@ -156,6 +158,8 @@ struct cqspi_driver_platdata {
 #define CQSPI_READ_TIMEOUT_MS			10
 #define CQSPI_BUSYWAIT_TIMEOUT_US		500
 #define CQSPI_DLL_TIMEOUT_US			300
+/* Minimum length of a direct read that may use the PHY */
+#define CQSPI_PHY_MIN_DIRECT_READ_LEN		17
 
 /* Runtime_pm autosuspend delay */
 #define CQSPI_AUTOSUSPEND_TIMEOUT		2000
@@ -1079,6 +1083,123 @@ static int cqspi_resync_dll(struct cqspi_st *cqspi)
 	return ret;
 }
 
+static int cqspi_phy_reprogram_dll(struct cqspi_flash_pdata *f_pdata)
+{
+	struct cqspi_st *cqspi = f_pdata->cqspi;
+	void __iomem *reg_base = cqspi->iobase;
+	unsigned int reg;
+	int ret;
+
+	/* CQSPI_REG_PHY_CONFIG is global; resync if it doesn't match this CS. */
+	reg = readl(reg_base + CQSPI_REG_PHY_CONFIG);
+	if (!f_pdata->dll_locked ||
+	    ((reg >> CQSPI_REG_PHY_CONFIG_RX_DEL_LSB) &
+	     CQSPI_REG_PHY_CONFIG_RX_DEL_MASK) != f_pdata->phy_setting.rx ||
+	    ((reg >> CQSPI_REG_PHY_CONFIG_TX_DEL_LSB) &
+	     CQSPI_REG_PHY_CONFIG_TX_DEL_MASK) != f_pdata->phy_setting.tx) {
+		cqspi_set_dll(reg_base, f_pdata->phy_setting.rx,
+			      f_pdata->phy_setting.tx);
+		ret = cqspi_resync_dll(cqspi);
+		if (ret) {
+			f_pdata->dll_locked = false;
+			/* Calibration fails the point instead; otherwise stop using PHY */
+			if (!cqspi->phy_tuning_active) {
+				dev_warn(&cqspi->pdev->dev,
+					 "PHY DLL resync failed: %d, disabling PHY\n",
+					 ret);
+				f_pdata->use_tuned_phy = false;
+			}
+			return ret;
+		}
+		f_pdata->dll_locked = true;
+	}
+	return 0;
+}
+
+static void cqspi_phy_restore_read_config(struct cqspi_flash_pdata *f_pdata)
+{
+	struct cqspi_st *cqspi = f_pdata->cqspi;
+	void __iomem *reg_base = cqspi->iobase;
+	unsigned int reg;
+
+	/* Shared by the disable path and the failed-enable rollback. */
+	cqspi_readdata_capture(cqspi, !cqspi->rclk_en, false,
+			       f_pdata->read_delay);
+
+	reg = readl(reg_base + CQSPI_REG_READCAPTURE);
+	reg &= ~BIT(CQSPI_REG_READCAPTURE_EDGE_LSB);
+	writel(reg, reg_base + CQSPI_REG_READCAPTURE);
+
+	reg = readl(reg_base + CQSPI_REG_CONFIG);
+	reg &= ~(CQSPI_REG_CONFIG_PHY_EN | CQSPI_REG_CONFIG_PHY_PIPELINE);
+	writel(reg, reg_base + CQSPI_REG_CONFIG);
+
+	reg = readl(reg_base + CQSPI_REG_RD_INSTR);
+	reg &= ~(CQSPI_REG_RD_INSTR_DUMMY_MASK << CQSPI_REG_RD_INSTR_DUMMY_LSB);
+	reg |= FIELD_PREP(CQSPI_REG_RD_INSTR_DUMMY_MASK
+				  << CQSPI_REG_RD_INSTR_DUMMY_LSB,
+			  cqspi->phy_saved_dummy);
+	writel(reg, reg_base + CQSPI_REG_RD_INSTR);
+}
+
+static int cqspi_tune_phy_read(struct cqspi_flash_pdata *f_pdata, bool enable)
+{
+	struct cqspi_st *cqspi = f_pdata->cqspi;
+	void __iomem *reg_base = cqspi->iobase;
+	u32 reg;
+	u8 dummy;
+	int ret;
+
+	/* Wait for idle before touching CONFIG/RD_INSTR either direction. */
+	ret = cqspi_wait_idle(cqspi);
+
+	if (!enable) {
+		/* Restore even on timeout so untuned ops don't inherit PHY state */
+		cqspi_phy_restore_read_config(f_pdata);
+		return ret;
+	}
+
+	if (ret)
+		return ret;
+
+	ret = cqspi_phy_reprogram_dll(f_pdata);
+	if (ret)
+		return ret;
+
+	cqspi_readdata_capture(cqspi, !f_pdata->use_dqs, f_pdata->use_dqs,
+			       f_pdata->phy_setting.read_delay);
+
+	/* Match the capture edge used during calibration */
+	reg = readl(reg_base + CQSPI_REG_READCAPTURE);
+	reg |= BIT(CQSPI_REG_READCAPTURE_EDGE_LSB);
+	writel(reg, reg_base + CQSPI_REG_READCAPTURE);
+
+	reg = readl(reg_base + CQSPI_REG_CONFIG);
+	reg |= CQSPI_REG_CONFIG_PHY_EN | CQSPI_REG_CONFIG_PHY_PIPELINE;
+	writel(reg, reg_base + CQSPI_REG_CONFIG);
+
+	/* PHY pipeline adds one cycle of latency; save count, then reduce it. */
+	reg = readl(reg_base + CQSPI_REG_RD_INSTR);
+	dummy = FIELD_GET(CQSPI_REG_RD_INSTR_DUMMY_MASK
+				  << CQSPI_REG_RD_INSTR_DUMMY_LSB,
+			  reg);
+	cqspi->phy_saved_dummy = dummy;
+	if (dummy)
+		dummy--;
+	reg &= ~(CQSPI_REG_RD_INSTR_DUMMY_MASK
+		 << CQSPI_REG_RD_INSTR_DUMMY_LSB);
+	reg |= FIELD_PREP(CQSPI_REG_RD_INSTR_DUMMY_MASK
+				  << CQSPI_REG_RD_INSTR_DUMMY_LSB,
+			  dummy);
+	writel(reg, reg_base + CQSPI_REG_RD_INSTR);
+
+	ret = cqspi_wait_idle(cqspi);
+	if (ret)
+		cqspi_phy_restore_read_config(f_pdata);
+
+	return ret;
+}
+
 static int cqspi_versal_indirect_read_dma(struct cqspi_flash_pdata *f_pdata,
 					  u_char *rxbuf, loff_t from_addr,
 					  size_t n_rx)
@@ -1507,6 +1628,14 @@ static void cqspi_configure(struct cqspi_flash_pdata *f_pdata,
 		cqspi_controller_enable(cqspi, 1);
 }
 
+static bool cqspi_use_tuned_phy(struct cqspi_flash_pdata *f_pdata,
+				const struct spi_mem_op *op,
+				u32 post_config_max_speed_hz)
+{
+	return f_pdata->use_tuned_phy &&
+	       op->max_freq == post_config_max_speed_hz;
+}
+
 static ssize_t cqspi_write(struct cqspi_flash_pdata *f_pdata,
 			   const struct spi_mem_op *op)
 {
@@ -1598,25 +1727,88 @@ static int cqspi_direct_read_dma(struct cqspi_flash_pdata *f_pdata, u_char *buf,
 	return ret;
 }
 
+static bool cqspi_use_direct_read(const struct cqspi_st *cqspi, loff_t from,
+				  size_t len)
+{
+	return (cqspi->use_direct_mode && ((from + len) <= cqspi->ahb_size)) ||
+	       (cqspi->ddata && cqspi->ddata->quirks & CQSPI_NO_INDIRECT_MODE);
+}
+
+/* PHY reads need a direct-mode DMA transfer with 16-byte aligned bounds */
+static bool cqspi_phy_read_possible(const struct cqspi_st *cqspi, loff_t from,
+				    size_t len)
+{
+	return cqspi_use_direct_read(cqspi, from, len) && cqspi->rx_chan &&
+	       len >= CQSPI_PHY_MIN_DIRECT_READ_LEN &&
+	       IS_ALIGNED(from, 16) && IS_ALIGNED(from + len, 16);
+}
+
+static int cqspi_direct_read_fallback(struct cqspi_flash_pdata *f_pdata,
+				      const struct spi_mem_op *op,
+				      unsigned long max_speed_hz,
+				      u32 post_config_max_speed_hz)
+{
+	struct cqspi_st *cqspi = f_pdata->cqspi;
+	loff_t from = op->addr.val;
+	size_t len = op->data.nbytes;
+	u_char *buf = op->data.buf.in;
+	unsigned long configured_sclk = cqspi->sclk;
+	bool reclock = op->max_freq == post_config_max_speed_hz &&
+		       configured_sclk != max_speed_hz;
+	int ret = 0;
+
+	/* Drop to the safe rate for this untuned transfer; PHY isn't used. */
+	if (reclock)
+		cqspi_configure(f_pdata, max_speed_hz);
+
+	if (!cqspi->rx_chan || !virt_addr_valid(buf))
+		memcpy_fromio(buf, cqspi->ahb_base + from, len);
+	else
+		ret = cqspi_direct_read_dma(f_pdata, buf, from, len);
+
+	if (reclock)
+		cqspi_configure(f_pdata, configured_sclk);
+
+	return ret;
+}
+
 static int cqspi_direct_read_execute(struct cqspi_flash_pdata *f_pdata,
 				     const struct spi_mem_op *op,
+				     unsigned long max_speed_hz,
 				     u32 post_config_max_speed_hz)
 {
 	struct cqspi_st *cqspi = f_pdata->cqspi;
 	loff_t from = op->addr.val;
 	size_t len = op->data.nbytes;
 	u_char *buf = op->data.buf.in;
+	int ret;
 
-	if (!cqspi->rx_chan || !virt_addr_valid(buf)) {
-		memcpy_fromio(buf, cqspi->ahb_base + from, len);
-		return 0;
+	if (!cqspi_use_tuned_phy(f_pdata, op, post_config_max_speed_hz) ||
+	    !virt_addr_valid(buf) || !cqspi_phy_read_possible(cqspi, from, len)) {
+		if (WARN_ON_ONCE(cqspi->phy_tuning_active))
+			return -EINVAL;
+		return cqspi_direct_read_fallback(f_pdata, op, max_speed_hz,
+						  post_config_max_speed_hz);
+	}
+
+	ret = cqspi_tune_phy_read(f_pdata, true);
+	if (ret) {
+		/* PHY disabled by a DLL lock failure; serve this read untuned */
+		if (!f_pdata->use_tuned_phy)
+			return cqspi_direct_read_fallback(f_pdata, op,
+							  max_speed_hz,
+							  post_config_max_speed_hz);
+		return ret;
 	}
+	ret = cqspi_direct_read_dma(f_pdata, buf, from, len);
+	ret = cqspi_tune_phy_read(f_pdata, false) ?: ret;
 
-	return cqspi_direct_read_dma(f_pdata, buf, from, len);
+	return ret;
 }
 
 static ssize_t cqspi_read(struct cqspi_flash_pdata *f_pdata,
 			  const struct spi_mem_op *op,
+			  unsigned long max_speed_hz,
 			  u32 post_config_max_speed_hz)
 {
 	struct cqspi_st *cqspi = f_pdata->cqspi;
@@ -1631,11 +1823,15 @@ static ssize_t cqspi_read(struct cqspi_flash_pdata *f_pdata,
 	if (ret)
 		return ret;
 
-	if ((cqspi->use_direct_mode && ((from + len) <= cqspi->ahb_size)) ||
-	    (cqspi->ddata && cqspi->ddata->quirks & CQSPI_NO_INDIRECT_MODE))
-		return cqspi_direct_read_execute(f_pdata, op,
+	if (cqspi_use_direct_read(cqspi, from, len))
+		return cqspi_direct_read_execute(f_pdata, op, max_speed_hz,
 						 post_config_max_speed_hz);
 
+	/* Indirect mode has no PHY support; never run it at the tuned rate. */
+	if (op->max_freq == post_config_max_speed_hz &&
+	    cqspi->sclk != max_speed_hz)
+		cqspi_configure(f_pdata, max_speed_hz);
+
 	if (cqspi->use_dma_read && ddata && ddata->indirect_read_dma &&
 	    virt_addr_valid(buf) && ((dma_align & CQSPI_DMA_UNALIGN) == 0))
 		return ddata->indirect_read_dma(f_pdata, buf, from, len);
@@ -1647,22 +1843,32 @@ static int cqspi_mem_process(struct spi_mem *mem, const struct spi_mem_op *op)
 {
 	struct cqspi_st *cqspi = spi_controller_get_devdata(mem->spi->controller);
 	struct cqspi_flash_pdata *f_pdata;
-
-	f_pdata = &cqspi->f_pdata[spi_get_chipselect(mem->spi, 0)];
-	cqspi_configure(f_pdata, op->max_freq);
-
-	if (op->data.dir == SPI_MEM_DATA_IN && op->data.buf.in) {
+	unsigned long sclk = op->max_freq;
+	bool is_read = op->data.dir == SPI_MEM_DATA_IN && op->data.buf.in;
 	/*
 	 * Performing reads in DAC mode forces to read minimum 4 bytes
 	 * which is unsupported on some flash devices during register
 	 * reads, prefer STIG mode for such small reads.
 	 */
-		if (!op->addr.nbytes ||
-		    (op->data.nbytes <= CQSPI_STIG_DATA_LEN_MAX &&
-		     !cqspi->disable_stig_mode))
+	bool use_stig = is_read &&
+			(!op->addr.nbytes ||
+			 (op->data.nbytes <= CQSPI_STIG_DATA_LEN_MAX &&
+			  !cqspi->disable_stig_mode));
+
+	f_pdata = &cqspi->f_pdata[spi_get_chipselect(mem->spi, 0)];
+
+	/* Tuning inactive, or STIG (no PHY handling of its own): use safe rate. */
+	if (sclk == mem->spi->post_config_max_speed_hz &&
+	    (!f_pdata->use_tuned_phy || use_stig))
+		sclk = mem->spi->max_speed_hz;
+
+	cqspi_configure(f_pdata, sclk);
+
+	if (is_read) {
+		if (use_stig)
 			return cqspi_command_read(f_pdata, op);
 
-		return cqspi_read(f_pdata, op,
+		return cqspi_read(f_pdata, op, mem->spi->max_speed_hz,
 				  mem->spi->post_config_max_speed_hz);
 	}
 
@@ -3231,6 +3437,13 @@ static int cqspi_am654_ospi_execute_tuning(struct spi_mem *mem,
 		f_pdata->phy_read_op.addr.val =
 			f_pdata->phy_pattern_partition_offset;
 
+	/* Otherwise pattern reads fall back to the base rate and always match */
+	if (!cqspi_phy_read_possible(cqspi, f_pdata->phy_read_op.addr.val,
+				     sizeof(phy_tuning_pattern))) {
+		dev_warn(dev, "pattern read cannot use PHY, skipping tuning\n");
+		return -EOPNOTSUPP;
+	}
+
 	f_pdata->phy_read_op.max_freq = mem->spi->max_speed_hz;
 
 	/* One DMA-safe buffer for every pattern read of this run */
-- 
2.34.1

