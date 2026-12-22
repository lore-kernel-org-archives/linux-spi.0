Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797971672;
	b=G+CTmSFYiz/FF09rLWJ5sRfLBfeYi4TiM8SRfTRHCE/OVGYq5fscmI6RGuiIY2cgpQoa
	 rBUJTQXpe1Vg/Yjo2SJZf9KuwBsO4SMmQly5aFKUF8FRX5KzohEiqWhu4RA0y3+VNrwCd
	 0j8ZQ+DOjB+qwEyhiVsJNbevdTaLXqM2dL2gwKJCra1CayUOL/w4x7SWxjTqvy41n2oC3
	 TcSKpNi595uBPKZvfikPZALI6meR66LKB1cUvtloy11xjXg/8ADSuzjH7AGSywqQVBHD3
	 siu2HyXdA0ptn2db8IypKcHDLOd96JAX1/zMxceNd2Ul0Uj9LLE4Ow/MH+0ziDGvJyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971672;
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
	bh=/70rbGflYh9yYJtdECmkmzt2ZkMIA2UBW+bGeihYy+Q=;
	b=XHG0ElfuFx103/dEykojTMXzlsryhWC/Oh7Xy/j1dk+MvGYOzIaSI20/zlHcaB30T+w8
	 e3j7ms+OLc7/Y3782eKZW39XQOU/9bROUynSCwcJTJ/XykL9f1aFOeJrsZtVhMvWpxPs7
	 RITK06m8Kgpt/1YV3AQmkqTm47gBB2Z0YB541UZa2Fb+tXj9WZv5bgZ5jgpzxyX48M/xL
	 509KUEDDyb+pkYos8q47xErSBoC2poAqE/80BaphJuJABRQRd2xISLxyD9IZx/7R1gjr4
	 UVt6slkIL4azybB/2amrZyCo2FFf7xeSQVJSeQKJeiL6807qgCK2LnZOLyo5SFbgrhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=m+XemIt+;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=fPnreZLJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7152E606A33F;
	Tue, 22 Dec 2026 20:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7152E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=m+XemIt+;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=fPnreZLJ
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BMJkG522354724;
	Tue, 22 Dec 2026 14:34:02 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=/70rbGflYh9yYJtdECmkmzt2ZkMIA2UBW+bGeihYy
	+Q=; b=m+XemIt+YkZXWyNgCq8Ox0ZnlG8ZHDVlAnHmKGcoWFl9gxA1PqTgaiXC8
	7+jPCnvsfw9q+ncsJxkIe0mlO8IV+pfC9Q0yYzrkbhqqzH6jAwc3tkpgontKmFtP
	OWG2x0eFvdHhA9vUqv7SSyfhAdLGgi19NFUDOUM/gxANQk9MJlFioEioEber+hVi
	qWeq5/U3Nkj0w5amEsf2UdhV0DDqKV6k2T94c/rlLrEntEYsWLUSw0pdkE0hJ+ae
	GRY2rsBnynRP9A4AFWy1NnawsfBb0PQ0ltKsAISPwlzCj8Oy9DojSkHIiYTQi4FE
	tRMlLWE/0LATq9sSXoIH4kUCD6Uig==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012030.outbound.protection.outlook.com [52.101.53.30])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jq4wd8q1x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:34:01 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RbpOCKIfMtCdz1j9z95K935Ik5b4Rr1VImq9On6KX+BBF2P5d6w5ZmTRXzFPOOdQJs88Sal0AeC3Eru9Hw14gOetOHXAwUZ25Gox1GcZ6MnIE4KWCpF/7pbt4p7bYa0w27l/cj22gFV8XGOrNg7QBY8s4CeT9WONRtl4p0SsO+6Jh86xiskwpgyzgOte4+MpzbT+QzKGpbVqU8SFfnC8yiuopoP0EsY0MVNp5q1Jk89I0j2D3vlXwrkp88no3JftJtDPnLP+ftAVsD9QnDasJ7cgsMe7B5xY2lImohDxW0LQD21f43fQQWyUnrG9Ue3HfqIFMpvnhCHjAS8VQntdRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/70rbGflYh9yYJtdECmkmzt2ZkMIA2UBW+bGeihYy+Q=;
 b=AzGcQkSC6uZCQVqKttWNOvOa2kPk3BMt+B67RReINmzZnSkx+1HM/Bac8ZH+Gs8H1Pp49D3SN0zdPR/roMO1uh+6g1Tw9H/Uo0M1F9EzU6PBRmGq1fociW5/agoNTAWVZRyaBVhYMxyUyjDygbrk8xQr85Uzg7IP5aYWdG//v78O7c9UMtOej+VkuvRItWqvcl6mBNsS3N4WWCI5HSkrPsXJjc5WH0E2C7JRYLWrs/dohUbI0Sirvpql3iyZzFB5yx84rm+oJ/EUuLP0mE3lhxL4fiGUYN/looW4SUqLARdd9wb+E8Sl1b8gGjtDj4jVgFeoAPvlWvUD1RzLOEh+4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/70rbGflYh9yYJtdECmkmzt2ZkMIA2UBW+bGeihYy+Q=;
 b=fPnreZLJgQmeanTLfjJQG2/pyFUycGJj1T04YxQi2xFicwtuI8e0TJfwQb7/cWP038eHcPlw6zFCTQw5Zwo7mIWOGjFzVI3lHq2aAXV5VjmwtFFI8FvyBN4gBJv9lieuPzsdgj81+VF9JUC9VKO3RrhGLwatF16zsUnhv0ESeDs=
Received: from CH5PR04CA0012.namprd04.prod.outlook.com (2603:10b6:610:1f4::28)
 by MN2PR10MB4352.namprd10.prod.outlook.com (2603:10b6:208:1de::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 20:33:58 +0000
Received: from BL6PEPF0006C3DE.namprd02.prod.outlook.com
 (2603:10b6:610:1f4:cafe::2b) by CH5PR04CA0012.outlook.office365.com
 (2603:10b6:610:1f4::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 20:33:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BL6PEPF0006C3DE.mail.protection.outlook.com (10.167.249.233) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 20:33:58 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:33:28 -0600
Received: from DLEE209.ent.ti.com (157.170.170.98) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:33:28 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 14:33:28 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMKVXAP3774297;
	Tue, 22 Dec 2026 14:33:22 -0600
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
Subject: [PATCH v12 17/19] mtd: spi-nor: extract read op template construction into helper
Date: Wed, 23 Dec 2026 02:01:24 +0530
Message-ID: <20261222203126.648930-18-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DE:EE_|MN2PR10MB4352:EE_
X-MS-Office365-Filtering-Correlation-Id: b515f703-4ab3-438b-c347-08df606ae7d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|1800799024|23010399003|7416014|376014|56012099006|3023799007|921020|18002099003|22082099003|261021123027099003|261102123227099003|261009223027099003|261021121427099003|261026121527099003|10067099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	i7y+kuw1w1DBfVHdRdxdxO//M8D1Aa/addRTcFmtWtNL2eAG8eJR+v6MJjz1XT09kH/29AXjr95dusDb07xHdcmI91UK0Q1he1gxSnfUy13c7Tw7VI6zIuBVbEC6H2iEfsreJbPO5jbtp/PYhkDBI9F48uSXJqbxlr4VqCX8yeX6TUcdfXHFGVnO/dlbNJvQXkAaeDv8oLtU2QZ00b8Zf3PAwhUhFXR/nkd3qxAWyH8XwtWnZHfwZwN12dOcxZWiY+Wl/lysYuDgClcZKm4RN0mFkTcwFXIzxUr3HEFV75AzDZ4+hFTYDAV0oHGhHRCTYLr7miLYyHP5y6s5QwZghQxKcVax00zyZeOPbBr+wbhAA1Avki4uwvjXjHLzaReKZVeGntNLQACfK9irelLgM2gR/4qAsS32Pccz9StobedYonheNvQZI7xZPiTbqmMm1KvWn3Bxhw3ti+eFRAbgfKxBipd86yB/ypZD/9XIbQzVD6kKV2Tw8R3yUienJp99bNlLYPGeBWJEAstEWv+MCW+jvCU0ru8dYc99Vqxd84sTlH4yTH3VR/R8Y6b4pgotaQrmGnip+G3KQpm/p9Vx6Zm7+1793kHRiBDS91kpf031//+Rb+kTTQdg9R6TjVmkTQrHF72+O/ldVKn+ebqR0bOBzYl+P/09v1+eZ9DYhMhPIrYNDW2OX8unJkXWG9IzF35YGjNwap1GyM/+6UPaMLvOMdoMaaMCnCebgFd7VXpYIzL5XCfuJ/eCei2Z36az
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(1800799024)(23010399003)(7416014)(376014)(56012099006)(3023799007)(921020)(18002099003)(22082099003)(261021123027099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026121527099003)(10067099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	MxObV0JHPUn8qT7viiSHT3hjpN90mrwXkZ6hzlVmFupMSK/YG6Oj8r6iAN9LElX/d5lEK18MzKtermnv86PP72JifpW7MSmYcWvwRBmIC/XeKgA9yW9+saVe0ApJ8Q3Yl23OLdG7yrWRfAaDwUCPuuOxLQUrHdjnd6xwQFuK+GCffA+7GaoC5k4UZnn8IITeeaUOEED+Ufi3qJoBBEafGrHyKO63cwysxUMWE115Xeh9QOaufM0MiFO4+Q6sUufC31owosPUd5pD023MiTuVyd8B74fyiqgND/LH9X78ZXHoP31M4krT41KfzUIVj0+yXNnlrM31aNrcMQzBMC2R88TgXM3hxXGa4yd1/Nkru5DVkEvg3agQ+wNdy3sLzNBBZFpuVPhqDrLsOVIx7aX+dLsuW9eIEkAtrT5yOavbT+xPGGN3W8/d0axXMoed7zP0
X-Exchange-RoutingPolicyChecked:
	jvgl2wUsln2+AyBUCRUsbLzVuratpu8htJqwEUANRUQMVuLxfjXOHrUCZ7X2bWdyOI9s2XS2Kp3SCaXE12GbXXkDRjvy4TQgiD8bODiZoxdofdEfEf6b9ErRdnEnRfgHf4nbHAN1ta/9SD9M/e+c7awOiY375OQEAYXgGYFafXUPCIRKEnT+hjoUhKPD0g1w9Gqivx1Wn/OaNAWQ0lAamLUNxjbfIfYKMuFN2fxYDkD4KEjdUEgCFrfvpJlIha54hPcYcStQztfiogtH5GdILTpWAix4NSFmw2N4Ja2Zy9a/zCD3KbFNDXLu0O1UJA6Jjn7idQY0jxUDyeSQYudPaA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:33:58.0758
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b515f703-4ab3-438b-c347-08df606ae7d1
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL6PEPF0006C3DE.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR10MB4352
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX2uD7buiSB0SK
 iUhnL9zSll5MMBNIUzrW6uRjr4i8/+cponEw57Me7kFXbWDj1Rp0lrppyJRr9Qdjep1EWQcDL97
 gG4qz+OZBfXZeEpsDObxE/zkLWwYVRxGhufTUO/ogpaeGB/Rqsdp1Fvu3Hss/4OTcmK6pE63DWN
 637MZb6QK5bckgTgm4e22wySdnDxGTRUnpxaokESclsJS1RuYYeoUwTFIt/aKvVYgogJgWSNN9j
 o8KLgfOK8o0x8ov5Ir/9xZrGNXI/4HdzCiAsU1MhgM6DiCjHSmwgLYkd1ImN79TQNKlJdMz4kba
 dciHhgvxXdEQWlgO4+dNnRxCnqyL9NLYDJNuOk9MBT6LbzNnrAiIN8fBmiz/0ZaaTLvBxgOc5h8
 mlMJzR4gDKLegeNiyFUZTNCuYkIJlcZiQrZa1OJN5eFfF8/O1DZ7oLXhBEDG/34u8GpAAUeAmbh
 u2RXLXufxX4xAkKnGAw==
X-Proofpoint-ORIG-GUID: E6EAUr7eYcaTSI8Gdu_7VhP5CzV08ZAJ
X-Proofpoint-GUID: E6EAUr7eYcaTSI8Gdu_7VhP5CzV08ZAJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX2/2gb1xki5JC
 YHjrTI3uBAvjzOqmBob6dCw36qE3WOjsAw27ZA/PcGs/hYySg2SIlxUWNuUozP3Yzcam+c5UagW
 mEyZwPzNHSViOkpfb6wc+hpwuG3zj+k=
X-Authority-Analysis: v=2.4 cv=E9FYNqdl c=1 sm=1 tr=0 ts=6b2adeba cx=c_pps
 a=bYEXqv4PBJnnT5HxTb2zpg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8
 a=0qgMecHjyUPTgwYvfmYA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 adultscore=0 malwarescore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220065

From: Pratyush Yadav <pratyush@kernel.org>

Extract spi_nor_spimem_get_read_op() from the duplicated op-template
construction in spi_nor_spimem_read_data() and
spi_nor_create_read_dirmap().

Using data.nbytes = 2 as a non-zero placeholder lets
spi_nor_spimem_setup_op() configure the data buswidth without a separate
override. spi_nor_spimem_read_data() replaces it with the transfer
length. The read dirmap template now reaches the controller's
dirmap_create() and supports_op() with data.nbytes = 2 instead of 0;
this is harmless, as the same op already passed
spi_nor_spimem_check_readop(), which uses SPI_MEM_OP_DATA_IN(2, ...).

Signed-off-by: Pratyush Yadav <pratyush@kernel.org>
Reviewed-by: Moteen Shah <m-shah@ti.com>
Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/mtd/spi-nor/core.c | 68 +++++++++++++++++++++-----------------
 1 file changed, 38 insertions(+), 30 deletions(-)

diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
index 58bd98923abe..401cc3af07b6 100644
--- a/drivers/mtd/spi-nor/core.c
+++ b/drivers/mtd/spi-nor/core.c
@@ -186,6 +186,39 @@ static int spi_nor_controller_ops_erase(struct spi_nor *nor, loff_t offs)
 	return nor->controller_ops->erase(nor, offs);
 }
 
+/**
+ * spi_nor_spimem_get_read_op() - build a configured read op template
+ * @nor:	the spi-nor device
+ *
+ * spi_nor_spimem_read_data() fills in addr.val, data.nbytes and
+ * data.buf.in before use; dirmap templates keep the placeholder
+ * data.nbytes.
+ *
+ * Return: a spi_mem_op with the command, address format, dummy cycles,
+ * and data buswidth configured for @nor.
+ */
+static struct spi_mem_op spi_nor_spimem_get_read_op(struct spi_nor *nor)
+{
+	/*
+	 * data.nbytes must be non-zero so spi_nor_spimem_setup_op()
+	 * configures the data buswidth.
+	 */
+	struct spi_mem_op op =
+		SPI_MEM_OP(SPI_MEM_OP_CMD(nor->read_opcode, 0),
+			   SPI_MEM_OP_ADDR(nor->addr_nbytes, 0, 0),
+			   SPI_MEM_OP_DUMMY(nor->read_dummy, 0),
+			   SPI_MEM_OP_DATA_IN(2, NULL, 0));
+
+	spi_nor_spimem_setup_op(nor, &op, nor->read_proto);
+
+	/* convert the dummy cycles to the number of bytes */
+	op.dummy.nbytes = (nor->read_dummy * op.dummy.buswidth) / 8;
+	if (spi_nor_protocol_is_dtr(nor->read_proto))
+		op.dummy.nbytes *= 2;
+
+	return op;
+}
+
 /**
  * spi_nor_spimem_read_data() - read data from flash's memory region via
  *                              spi-mem
@@ -199,21 +232,14 @@ static int spi_nor_controller_ops_erase(struct spi_nor *nor, loff_t offs)
 static ssize_t spi_nor_spimem_read_data(struct spi_nor *nor, loff_t from,
 					size_t len, u8 *buf)
 {
-	struct spi_mem_op op =
-		SPI_MEM_OP(SPI_MEM_OP_CMD(nor->read_opcode, 0),
-			   SPI_MEM_OP_ADDR(nor->addr_nbytes, from, 0),
-			   SPI_MEM_OP_DUMMY(nor->read_dummy, 0),
-			   SPI_MEM_OP_DATA_IN(len, buf, 0));
+	struct spi_mem_op op = spi_nor_spimem_get_read_op(nor);
 	bool usebouncebuf;
 	ssize_t nbytes;
 	int error;
 
-	spi_nor_spimem_setup_op(nor, &op, nor->read_proto);
-
-	/* convert the dummy cycles to the number of bytes */
-	op.dummy.nbytes = (nor->read_dummy * op.dummy.buswidth) / 8;
-	if (spi_nor_protocol_is_dtr(nor->read_proto))
-		op.dummy.nbytes *= 2;
+	op.addr.val = from;
+	op.data.nbytes = len;
+	op.data.buf.in = buf;
 
 	usebouncebuf = spi_nor_spimem_bounce(nor, &op);
 
@@ -3559,28 +3585,10 @@ static int spi_nor_create_read_dirmap(struct spi_nor *nor)
 {
 	struct spi_mem_dirmap_info info = {
 		.op_tmpl = &info.primary_op_tmpl,
-		.primary_op_tmpl = SPI_MEM_OP(SPI_MEM_OP_CMD(nor->read_opcode, 0),
-					      SPI_MEM_OP_ADDR(nor->addr_nbytes, 0, 0),
-					      SPI_MEM_OP_DUMMY(nor->read_dummy, 0),
-					      SPI_MEM_OP_DATA_IN(0, NULL, 0)),
+		.primary_op_tmpl = spi_nor_spimem_get_read_op(nor),
 		.offset = 0,
 		.length = nor->params->size,
 	};
-	struct spi_mem_op *op = info.op_tmpl;
-
-	spi_nor_spimem_setup_op(nor, op, nor->read_proto);
-
-	/* convert the dummy cycles to the number of bytes */
-	op->dummy.nbytes = (nor->read_dummy * op->dummy.buswidth) / 8;
-	if (spi_nor_protocol_is_dtr(nor->read_proto))
-		op->dummy.nbytes *= 2;
-
-	/*
-	 * Since spi_nor_spimem_setup_op() only sets buswidth when the number
-	 * of data bytes is non-zero, the data buswidth won't be set here. So,
-	 * do it explicitly.
-	 */
-	op->data.buswidth = spi_nor_get_protocol_data_nbits(nor->read_proto);
 
 	nor->dirmap.rdesc = devm_spi_mem_dirmap_create(nor->dev, nor->spimem,
 						       &info);
-- 
2.34.1

