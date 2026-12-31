Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691163;
	b=OlhhA7emeGbwRHeaMY6OQsOS/KlLqlaRyWXKcIzM9p8ra0sImZQUwWCNsc1aAPy4Ng3D
	 uPcUtkh1jNym2lgsSI2N56YJ0/cPYvj6v3j+vhEBhASR0SyxZ58ElhXSJXYOfmNHVHkay
	 AtmARsjft2YeoOyypxLvf8kPJ2VhKbut4UVhhOXfk+fOHoByTn7yKrY0s56Cc3/9Tc/TM
	 6C+tuW4HLS8vpMT41n3lv78wGYvo6BMZS4aW65GJPYh1rdy/t2mRra0/SRZFciEPO8M8W
	 R6jWKgtATctEXzzGs8dfS/7+T8GMT7GdNWtob+bwmpZd1WS8eED0+Ze4b+1n4QsfrSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691163;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3AaukobLCjeSlm2+Qw43SsdvX9JyznSG6XJpenQoEhs=;
	b=y95QFav2XbyS0AEPEZJHug67sxyvtOJVnFCNy2/Z5BuReTeAVXWev/uN5yfmb/+5P/5n
	 aYJhUfZSqFxZ9D/aVmTLH6rL4zDplMjlUSk3jCqc1UN/7HHeUOQdWqildw6KV1QUFrJeE
	 el1QmStTJ3AzBnQn73G1W+B5q6vlnaM67/OJJeR137BiVIN+nfBl2AVjtq9KMDG9szM7E
	 mWzkjO4bMnpts2pIWnSL+Ngh5zRA1p/9IFHvWB/p5l8XWg99kJWxSncFkGYgnG2uf3YSi
	 WSI4k+CB5HjQi/N0XPUoER4SXICxFYkL3K1vMBGb3yKTsIOstbCIw/YfU+52VwPWPCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ijqJCnAt;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=NJLMW5+n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB25606A683;
	Thu, 31 Dec 2026 04:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB25606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ijqJCnAt;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=NJLMW5+n
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUJjZSP242180;
	Wed, 30 Dec 2026 22:25:44 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=3AaukobLCjeSlm2+Qw43SsdvX9JyznSG6XJpenQoE
	hs=; b=ijqJCnAtYVoVAEY2ysTfJFC1Tq3ia3PJfTiqXAQB8Q9yXYxbuwrkOV1OL
	TIzMUAITOiyScQyA7kHeNZKGnB2XmOOVOLdKo4O3rBLFHWuxyCR6W903IfgSSA3r
	fY4TH1f7SZLx1z0xdu999pMW+AyQ7WhhJUKFn3UWSC2TAggxmiyyA7vVUna4vd9J
	7pRPXCIXC9+71lEOxYBhcFqDeOGT2iwmoFPHk8GN/HbzWenlQNNTG9I7YF3wa5n8
	8v+XxFUy27yoKL5n7OPZDll6Si5A0Futdn8fMzkwPkdBgKxClSgGRWTvuYqFKv1z
	6XB0E0HN2FwAVjnI9zNGs0EQ11MZg==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012003.outbound.protection.outlook.com [52.101.43.3])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jw1je3fxa-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:25:43 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wKIcruZNmSUgml3maBpRvcjnDXVpNn8fwWr58m1mgncnLyNyFkwA2UdPYp56pST2O5OI2WyG0B/fSaNiWPX1+I7+JoMlAB/ceVYN7G96Z7V/pVr2vjD4UKw5XTSQQRtrApJhB4F0eenYnbyfmL2lq6zSGD9OxuPQ4N4Y03CROth/L1bkpK0AXIzl2i5FVaEsgeXY//OdeA3xNlpTqTijLilSMbWEDadSDEonNBVoVX9cC0fDYTuHjCyRaHamXK/e3tGmINCenQbwVu32zeVFTCVaYD6BLuV815pGhecbm8g9OW7l9H2y2CNGyuF6Soo4Gj6Sa4oOJ7CzJqaHQxOpAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3AaukobLCjeSlm2+Qw43SsdvX9JyznSG6XJpenQoEhs=;
 b=mz+rQJVld3dEeCqk43Nc0cIohDURmoxMS4siXowLqJa9xALOIwiuuUgwS6YBAYDfNz//ApwsCDziZ14p0iQkNZgMLOvk/6v1ZjeXJSt1onRpummyw9jiev6ZaAIR9otlCgbL9NpeP/VVMxgKPYmRg0Dw1HcjAiGEI3EMEZQBoEpk1/B+fVAIVmygz/ByYseX9BXKd5lW3Sd4B08fMgJ5cebUjk3SqWsx4AaiOXa/f317YuiegIVhwO6fdht/kzH+ZPNHSptoMsGmI4NUTy9DrVIVhyk8O70oZR4+HVmzvsiDVbfb/dcuR8ETazl9m9bhKc8i9tk8XHR0l+AMcco4eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3AaukobLCjeSlm2+Qw43SsdvX9JyznSG6XJpenQoEhs=;
 b=NJLMW5+nty608MLHwEPTMTTztIrRKvK91zX+8e8R2T2x+rTST3DRNf2C6lAwJRmePIO2qbJwSJGBZBfnsjAYgld/J6zPAmvEf/asSPI9aR4Yjt9UNXhFM8DUld5BUmHLPmuo012tR549H79WdtNvpTVEPlTEmXtmoDf1GYJqc0M=
Received: from CH0PR03CA0361.namprd03.prod.outlook.com (2603:10b6:610:119::27)
 by SA1PR10MB6662.namprd10.prod.outlook.com (2603:10b6:806:2b6::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 04:25:32 +0000
Received: from CH2PEPF000166BE.namprd04.prod.outlook.com
 (2603:10b6:610:119:cafe::99) by CH0PR03CA0361.outlook.office365.com
 (2603:10b6:610:119::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 04:25:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CH2PEPF000166BE.mail.protection.outlook.com (10.167.252.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Thu, 31 Dec 2026 04:25:32 +0000
Received: from DLEE204.ent.ti.com (157.170.170.84) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:25:15 -0600
Received: from DLEE206.ent.ti.com (157.170.170.90) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:25:15 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 22:25:15 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV4NnCa3872643;
	Wed, 30 Dec 2026 22:25:09 -0600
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
Subject: [PATCH v13 13/19] spi: cadence-quadspi: enable PHY for indirect writes
Date: Thu, 31 Dec 2026 09:53:38 +0530
Message-ID: <20261231042344.2052320-14-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BE:EE_|SA1PR10MB6662:EE_
X-MS-Office365-Filtering-Correlation-Id: 7c8147dc-c1c6-4aef-a119-08df66f61b9a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|261223233116899003|36860700016|23010399003|7416014|376014|1800799024|56012099006|261009223027099003|261009221227099003|6133799003|921020|18002099003|22082099003|261026140227099003|261021133027099003|261026135527099003|261026130827099003|261026121527099003|261022113327099003|261028144727099003|261022075727099003|261022115727099003|261022105027099003|261021123027099003|261102123227099003|261021121427099003|261021135927099003|261021130227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	AGtd5TQKaubiFfHPm2VPgmS8VOCdzrW4to8rOlcRRRGxHOdbz+nRqev1AChLdUPTC5dCpYAWTOe2Tl0I3zyNg8wy7L+De6z4f/7lOfvfMoNWlSVXqw+0DFvx8MAYkP7HHjMWao1n6GhP9WkPqHNjAxutQws7ei8lKTaNtd3SGtsZK61jJ6PmH7e0ZhPEI6QIJ5C3ExAS8HcwW4e1OlngJHoHfScpPQHdPa7KFVqschTer7a/9oW2hzQZlfhFxSSYVzzXV7cwgdeSZ7OpzXigRDhi0/BiwqrW22l0V7TFRS4LjNp7X1pzaZefM8SlKSnNibafZEc+VxLNkkP4ZQj37u+2Ben7kNBlvIL2HaRHm8w71JJxbN7bxzgShPhQxYCVctpJ1UwE9lD1p7XANEDSyy3ht6qtx+pHx78a6uzF3qbIPhR0ellRMJpOvoIeODJhU2khm8wa9zPjNrsKz298F+R5gW6RbdBfISLsYEy0rjhwo7CbYkbmkengounTgD+CODt749oFr13i1Qc8ygkkCmrbe1NY+DpG9s3GBd6U9zhSROJ+38lYGvwmY/Uqj7iOv0hO9YZ4MPZy5riRh+icgy9a4p91zFDUnwUxAEJVRHw466QuEmJ8nSYdBaslbyjcOI8pElOAYpaUzQbMnP+K5k5y88KO8povL5vHMn3bgDS05xO4TrLWMhu+ZVrqMHEQdGJgqaapOfjzTRH6m4yU3BCdTVoYOJs5IkQd7N9M8PKmpHG/y/Doir6cvZRuZqM8
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(261223233116899003)(36860700016)(23010399003)(7416014)(376014)(1800799024)(56012099006)(261009223027099003)(261009221227099003)(6133799003)(921020)(18002099003)(22082099003)(261026140227099003)(261021133027099003)(261026135527099003)(261026130827099003)(261026121527099003)(261022113327099003)(261028144727099003)(261022075727099003)(261022115727099003)(261022105027099003)(261021123027099003)(261102123227099003)(261021121427099003)(261021135927099003)(261021130227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FpLRKVK3Dv1r5zjYjBBZVzxODr7gqvhIA47eAtOV4TvZo9Ed2I9U70j/9uxva1gymo/T1+zN6S+BR9Ezb9wd2+BjB+AHqV2Oj6kmJ0vpXrtF7m3pvQrBWX7OzGTeG1ccothzhD3H7g2Mbaurycuytz3UlJLArP0NJFwiCglp+tIonQ5cki87ZGZpGH9VsW5WytrTNaJTAmY2U1rDGcMSJF6s3ocEq/YiAK3iDWEdN2ZdJSlj6x4tURS+kQo4RkZrVlEClOvaJVLs3xY9nlZgitQ49EFJpUkY/+NO72mhlqoA3FIQNp6egO46MLKYVb1v9Mw0qkTMx3zmdSHPr09hnZhVzizFQh1DZWpFa5j7MTCsP6b4YA9thhRkcNToOzdEyRrJbUaCPWCOJTHY6s2FWNi6qBesOqpC/EhydzZjPjk+TYOrRhW5BMfYbIcDxJFg
X-Exchange-RoutingPolicyChecked:
	laTaNuYhF/fNlm7IPyX7sq/H+1hMKnR2PdV9kx+5DE4rBz2KMjgl510QR4mdIeBU6A94FpTvnkX+OVIQUL0Cj7rXmwfq7O0uNdrtmMnZIaIYavClSH8nd8z6RXY212dquNcqWOqGgIkFgIl7zo2fCSI+5v8T9TFD9codwBN8znyc4nI/pzI1S+Mo39tToRD8RUMmudIjUcy2x3K2RvR5o/iZTpAlILEkv6CwxHdbKxsfOuj30OHT5xOqVlK/cPdKmEbuiyoH/318knRALtLgd5MriLgeIFi/jaLvr5CrMgFksiBoR6Sss6V4CfmVaRHvATIxfwq6DkseYF7K2def2w==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:25:32.0003
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c8147dc-c1c6-4aef-a119-08df66f61b9a
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166BE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB6662
X-Proofpoint-ORIG-GUID: 0Dan4XNBzmrQeFng0uArATqcz5Bx9KEm
X-Proofpoint-GUID: 0Dan4XNBzmrQeFng0uArATqcz5Bx9KEm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX+jWP1Xrs6RcV
 YuupelvnTRET+ETR0zL0C1M2MSIvKH+1w6YC1F8UN0vw/ubsgwKjk8P5QZQrb4Sb+vLSmsxovY5
 HzsIEgWxO8VaDLqDlukOHXk7gaOuEhY=
X-Authority-Analysis: v=2.4 cv=VeVir1p9 c=1 sm=1 tr=0 ts=6b35d947 cx=c_pps
 a=ayBBURk7jZ4GzqZFlR2IhQ==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=JFHQM6-pAdka_icHMqMA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX1XjfdjnIL6GC
 EVHQIRYV/CcpAK/CaECU9ZV1hxoH3DGdyPXRsaC7SmDgwJKgjOKVDbwxfq6kS+y1H8lKI930pUX
 Wo5m4It5TRSEqIzdGkYSlz7H7PXS78lBByzWSaf0/l80SpUp7hzHjoCGs8E9CL70ExrIgzvKt/w
 3nDhArjkuLR6x965WU5E1+2+Qbd91JTlmuHNy3OBRB7Y7eAqyMupDoPPL3x9nxX8CdLPG9mTAGq
 l6NL36gjx+816UNycZMH0N3KCKm3113s2ZIAy57sTO5BBBWAq53fmdxkfe7bbtCiRuIZcHCfujt
 P8V8XnbPaLAvfRz4vqF6O1EzWG3SaxpRjo+rqZf83Gu5jwjo4Owwj6Xbh7IxZkhIh12ZM1NVDpq
 808EoBW1K9/ixruEKfyPS66ysqqe6BizkDtYgimf/Eg0xix2HKiOG0+dcItk+RD1onc1yYzRSez
 /LQJTgwL6lHdd+0Zkpw==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310017

Enable PHY for indirect writes of at least
CQSPI_PHY_MIN_INDIRECT_WRITE_LEN bytes. Add cqspi_tune_phy_write() to
toggle PHY mode around the write, mirroring cqspi_tune_phy_read() but
leaving PHY_PIPELINE clear -- that bit is only for direct reads and must
not be set during writes.

Shorter writes run at the base rate. Every SPI NAND program load follows
a WRITE ENABLE, which runs at the base rate, so a PHY write first costs
a clock switch and the PHY enable/disable, which a short transfer does
not win back. 1 KiB keeps page-sized loads on the PHY while short
partial or OOB-only loads stay at the base rate.

In practice only SPI NAND passes a write op to execute_tuning, and its
write dirmaps get the tuned rate from that op; NOR flash writes are
unaffected.

On disable, cqspi_tune_phy_write() waits for the controller to go idle
before clearing PHY_EN, as on the read side, and clears it even when
the wait times out. In the error path the indirect write is cancelled
first, so that this wait does not time out while the controller is
still waiting for AHB data.

cqspi_mem_process() extends the PHY decision to writes: an indirect
write of at least CQSPI_PHY_MIN_INDIRECT_WRITE_LEN bytes at the
post-config rate uses the PHY; any other write at that rate runs at
the base rate, as on the read side. The direct-write condition moves
into cqspi_use_direct_write() so both places share it. Writes without
an address or data buffer are classed as STIG so they also run at the
base rate.

Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi-cadence-quadspi.c | 112 +++++++++++++++++++++++-------
 1 file changed, 87 insertions(+), 25 deletions(-)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index 787224d1ee88..4e5f192a2337 100644
--- a/drivers/spi/spi-cadence-quadspi.c
+++ b/drivers/spi/spi-cadence-quadspi.c
@@ -28,6 +28,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
 #include <linux/sched.h>
+#include <linux/sizes.h>
 #include <linux/spi/spi.h>
 #include <linux/spi/spi-mem.h>
 #include <linux/timer.h>
@@ -160,6 +161,8 @@ struct cqspi_driver_platdata {
 #define CQSPI_DLL_TIMEOUT_US			300
 /* Minimum length of a direct read that may use the PHY */
 #define CQSPI_PHY_MIN_DIRECT_READ_LEN		32
+/* Minimum indirect write length worth the clock switch and PHY toggle */
+#define CQSPI_PHY_MIN_INDIRECT_WRITE_LEN	SZ_1K
 
 /* Runtime_pm autosuspend delay */
 #define CQSPI_AUTOSUSPEND_TIMEOUT		2000
@@ -1195,6 +1198,34 @@ static int cqspi_tune_phy_read(struct cqspi_flash_pdata *f_pdata, bool enable)
 	return ret;
 }
 
+static int cqspi_tune_phy_write(struct cqspi_flash_pdata *f_pdata, bool enable)
+{
+	struct cqspi_st *cqspi = f_pdata->cqspi;
+	void __iomem *reg_base = cqspi->iobase;
+	unsigned int reg;
+	int ret;
+
+	if (!enable) {
+		ret = cqspi_wait_idle(cqspi);
+		reg = readl(reg_base + CQSPI_REG_CONFIG);
+		reg &= ~(CQSPI_REG_CONFIG_PHY_EN | CQSPI_REG_CONFIG_PHY_PIPELINE);
+		writel(reg, reg_base + CQSPI_REG_CONFIG);
+		return ret;
+	}
+
+	ret = cqspi_wait_idle(cqspi);
+	if (ret)
+		return ret;
+
+	/* PHY_PIPELINE is for direct reads; must not be set during writes. */
+	reg = readl(reg_base + CQSPI_REG_CONFIG);
+	reg |= CQSPI_REG_CONFIG_PHY_EN;
+	reg &= ~CQSPI_REG_CONFIG_PHY_PIPELINE;
+	writel(reg, reg_base + CQSPI_REG_CONFIG);
+
+	return 0;
+}
+
 static int cqspi_versal_indirect_read_dma(struct cqspi_flash_pdata *f_pdata,
 					  u_char *rxbuf, loff_t from_addr,
 					  size_t n_rx)
@@ -1386,7 +1417,7 @@ static int cqspi_write_setup(struct cqspi_flash_pdata *f_pdata,
 
 static int cqspi_indirect_write_execute(struct cqspi_flash_pdata *f_pdata,
 					loff_t to_addr, const u8 *txbuf,
-					const size_t n_tx)
+					const size_t n_tx, bool use_phy)
 {
 	struct cqspi_st *cqspi = f_pdata->cqspi;
 	struct device *dev = &cqspi->pdev->dev;
@@ -1398,6 +1429,12 @@ static int cqspi_indirect_write_execute(struct cqspi_flash_pdata *f_pdata,
 	if (!refcount_read(&cqspi->refcount))
 		return -ENODEV;
 
+	if (use_phy) {
+		ret = cqspi_tune_phy_write(f_pdata, true);
+		if (ret)
+			return ret;
+	}
+
 	writel(to_addr, reg_base + CQSPI_REG_INDIRECTWRSTARTADDR);
 	writel(remaining, reg_base + CQSPI_REG_INDIRECTWRBYTES);
 
@@ -1474,6 +1511,9 @@ static int cqspi_indirect_write_execute(struct cqspi_flash_pdata *f_pdata,
 	/* Clear indirect completion status */
 	writel(CQSPI_REG_INDIRECTWR_DONE_MASK, reg_base + CQSPI_REG_INDIRECTWR);
 
+	if (use_phy)
+		return cqspi_tune_phy_write(f_pdata, false);
+
 	cqspi_wait_idle(cqspi);
 
 	return 0;
@@ -1482,9 +1522,17 @@ static int cqspi_indirect_write_execute(struct cqspi_flash_pdata *f_pdata,
 	/* Disable interrupt. */
 	writel(0, reg_base + CQSPI_REG_IRQMASK);
 
-	/* Cancel the indirect write */
+	/*
+	 * Cancel the indirect write before disabling PHY so that
+	 * cqspi_wait_idle() inside cqspi_tune_phy_write() does not time out
+	 * while the controller is still waiting for AHB data.
+	 */
 	writel(CQSPI_REG_INDIRECTWR_CANCEL_MASK,
 	       reg_base + CQSPI_REG_INDIRECTWR);
+
+	if (use_phy)
+		cqspi_tune_phy_write(f_pdata, false);
+
 	return ret;
 }
 
@@ -1629,8 +1677,25 @@ static bool cqspi_use_tuned_phy(struct cqspi_flash_pdata *f_pdata,
 	       op->max_freq == post_config_max_speed_hz;
 }
 
+static bool cqspi_use_direct_write(const struct cqspi_st *cqspi,
+				   const struct spi_mem_op *op)
+{
+	/*
+	 * Some flashes like the Cypress Semper flash expect a dummy 4-byte
+	 * address (all 0s) with the read status register command in DTR mode.
+	 * But this controller does not support sending dummy address bytes to
+	 * the flash when it is polling the write completion register in DTR
+	 * mode. So, we can not use direct mode when in DTR mode for writing
+	 * data.
+	 */
+	return (!op->cmd.dtr && cqspi->use_direct_mode &&
+		cqspi->use_direct_mode_wr &&
+		((op->addr.val + op->data.nbytes) <= cqspi->ahb_size)) ||
+	       (cqspi->ddata && cqspi->ddata->quirks & CQSPI_NO_INDIRECT_MODE);
+}
+
 static ssize_t cqspi_write(struct cqspi_flash_pdata *f_pdata,
-			   const struct spi_mem_op *op)
+			   const struct spi_mem_op *op, bool use_phy)
 {
 	struct cqspi_st *cqspi = f_pdata->cqspi;
 	loff_t to = op->addr.val;
@@ -1642,22 +1707,12 @@ static ssize_t cqspi_write(struct cqspi_flash_pdata *f_pdata,
 	if (ret)
 		return ret;
 
-	/*
-	 * Some flashes like the Cypress Semper flash expect a dummy 4-byte
-	 * address (all 0s) with the read status register command in DTR mode.
-	 * But this controller does not support sending dummy address bytes to
-	 * the flash when it is polling the write completion register in DTR
-	 * mode. So, we can not use direct mode when in DTR mode for writing
-	 * data.
-	 */
-	if ((!op->cmd.dtr && cqspi->use_direct_mode &&
-	     cqspi->use_direct_mode_wr && ((to + len) <= cqspi->ahb_size)) ||
-	    (cqspi->ddata && cqspi->ddata->quirks & CQSPI_NO_INDIRECT_MODE)) {
+	if (cqspi_use_direct_write(cqspi, op)) {
 		memcpy_toio(cqspi->ahb_base + to, buf, len);
 		return cqspi_wait_idle(cqspi);
 	}
 
-	return cqspi_indirect_write_execute(f_pdata, to, buf, len);
+	return cqspi_indirect_write_execute(f_pdata, to, buf, len, use_phy);
 }
 
 static void cqspi_rx_dma_callback(void *param)
@@ -1803,22 +1858,29 @@ static int cqspi_mem_process(struct spi_mem *mem, const struct spi_mem_op *op)
 	/*
 	 * Performing reads in DAC mode forces to read minimum 4 bytes
 	 * which is unsupported on some flash devices during register
-	 * reads, prefer STIG mode for such small reads.
+	 * reads, prefer STIG mode for such small reads. Writes without an
+	 * address or data buffer always use STIG.
 	 */
-	bool use_stig = is_read &&
+	bool use_stig = is_read ?
 			(!op->addr.nbytes ||
 			 (op->data.nbytes <= CQSPI_STIG_DATA_LEN_MAX &&
-			  !cqspi->disable_stig_mode));
+			  !cqspi->disable_stig_mode)) :
+			(!op->addr.nbytes || !op->data.buf.out);
 	bool use_phy = false;
 	int ret;
 
 	f_pdata = &cqspi->f_pdata[spi_get_chipselect(mem->spi, 0)];
 
-	if (is_read && !use_stig &&
-	    cqspi_use_tuned_phy(f_pdata, op, mem->spi->post_config_max_speed_hz))
-		use_phy = virt_addr_valid(op->data.buf.in) &&
-			  cqspi_phy_read_possible(cqspi, op->addr.val,
-						  op->data.nbytes);
+	if (!use_stig &&
+	    cqspi_use_tuned_phy(f_pdata, op, mem->spi->post_config_max_speed_hz)) {
+		if (is_read)
+			use_phy = virt_addr_valid(op->data.buf.in) &&
+				  cqspi_phy_read_possible(cqspi, op->addr.val,
+							  op->data.nbytes);
+		else
+			use_phy = !cqspi_use_direct_write(cqspi, op) &&
+				  op->data.nbytes >= CQSPI_PHY_MIN_INDIRECT_WRITE_LEN;
+	}
 
 	if (WARN_ON_ONCE(cqspi->phy_tuning_active && !use_phy))
 		return -EINVAL;
@@ -1844,10 +1906,10 @@ static int cqspi_mem_process(struct spi_mem *mem, const struct spi_mem_op *op)
 		return cqspi_read(f_pdata, op, use_phy);
 	}
 
-	if (!op->addr.nbytes || !op->data.buf.out)
+	if (use_stig)
 		return cqspi_command_write(f_pdata, op);
 
-	return cqspi_write(f_pdata, op);
+	return cqspi_write(f_pdata, op, use_phy);
 }
 
 static int cqspi_exec_mem_op(struct spi_mem *mem, const struct spi_mem_op *op)
-- 
2.34.1

