Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797923282;
	b=oqPIyFbx/F+XiPTG2MMXuuQVwXng6uXWYxAX6Be47odJWzxvYARmWjQZnZqoRrj7JZB1
	 ZJuPn9+3OW4/hXkO3f3c68pQRvLvCAHA4CvEFb1ddUKRV/7lV6URsIImhsgXQzKd428bb
	 28RbB7bJe3uJBMpHCFPaWZ6Nyqlbp3LOYHnX+fMhL86e30lyfOK37bEqRXuzKI2n2J4h9
	 tuH1yRE2Vs9wXwuqP5WOSMx9cgZh6jFDXhKjywTlqH3oKueO58kqh3190AskT+BxNwrTO
	 NjVG6pnMEg1/ZB/q+832o3QQtaP7/IDL3oKyHPOtr82H2SOFgJqggKUL4IkzDqXwIFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923282;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6XtEaK5CSX38t5UB9kBCw8mCAUgAUltlcrFF6VrQPdQ=;
	b=hNmtrbZ7ZEtmXoaYckypJF81iWL2cMg50mtEu6kOJEhDDg0mEvfHkAXh4HGnJz+nfe14
	 EDrOcXpHsG0S8GlnvcaNE20nZtDejB+vQQ92TBIZ9uLlG4yK4o65b/4SJpqY1/6I9wc8P
	 XFfbZgaxMQrh0tojIR7iXEq7aaNlzxyvdczAGJdO7Dip3rPPmE4xtNFqiLPaZ3jqO/+GV
	 jV8Q6rFn/yfxuT0NsLHckzzFWUgFPTUbKaKnD2SYpUW+WZYt9xTf7fJwRCfoQK5iEktAz
	 oOAE24SkToH/VPMo2NIMjCMJUhgc2ba7PH1pa6iv2U5SYLRnOf1oaOf0AFB5ndIZMnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=QaU2k2X2;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=hT9VLfdE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40EC606A333;
	Tue, 22 Dec 2026 07:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F40EC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=QaU2k2X2;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=hT9VLfdE
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BM5Um722768019;
	Tue, 22 Dec 2026 01:07:33 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=6XtEaK5CSX38t5UB9kBCw8mCAUgAUltlcrFF6VrQP
	dQ=; b=QaU2k2X2DGpSISjP/Md9odgBr6Q4Mssfx5OkO7pRp6x1Vpb+4JujAGxZc
	3uFgsXac0Zo5sJJo7JMuW7WRlx2njssPLYqxgkG7Zl7PFVh7DGl7hLma6A2FAGUc
	CuzKZ1xfF+W+DN31Gy7ynwWBd3Bh70eLLwkf2FN13TR4MGKotS48r2RHhz6CNKEf
	LcDo93/IfQ8Ffvize5RirR1NTg2tNdaW+HypXfTbvIT13Mceo4wMNijFyek8nOZ3
	7bYW23hUAkp68YkaAJR+j1V1jDjXezfZJkw1BdUOx759GoFA4YV/cFa6u7bT4qUR
	m1Eyq6fjxJUuWGWkqYpkIu3QO6Yeg==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011064.outbound.protection.outlook.com [40.93.194.64])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jq1bvnvn4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 01:07:33 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hn0nLPvzGie7o6JJKFeYzl2SJAU1bz0eTIpz8hW+cr8GSvIbXzuZicsQ9FRRRq28RXmnw8xW3oEfsHwEPQpYAJWQEx22jynplNAXTtPlb1hKZo6r9toYwUnnsnRA1axEU9Cf7/vvKEloQ0+2drmfawDOf5WPjybHcgIpm+VZTPkl4qVCxhOyD7y/FyvEZuW0tX/KKOoaC5anoqnyensWCMAiBhtYM68FxU1zwaGp9ivxjhzhfzNG1tOmg4n3xalYdQqh8DjFZakZqVPUHWYCrWW8xblXRZKPlNEGCQ6vwcdNKzHhQMqN1kzM6dTZDsK14oiSBIaTLeg/2pOZZn45RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6XtEaK5CSX38t5UB9kBCw8mCAUgAUltlcrFF6VrQPdQ=;
 b=oOhq694sMSGlAg9y0wqq0naW93UtTUdWTykBKbjpEqyXr3YUZY7Cg5I8r+b2EvmXOSKOftBknzZkh/rdPUh5TQr/lNDnn+BsqzCCs0a2VQL4HQxpdcMNigW37pTHIJNvMt53LCGBecxktcXzC1IZGd2Eg2bfA5Ood4m9LvQTRy1NnI2jjgkb9P6PTcO5nOZ78+OihJmmoRseVDF1GVuNjI0kzZoorJcWBfNyMEMnOcJonrC6sUx33Exnp/GyqyPu19Y97tYll969uyprFiVqNHsB7g47p1dUxqHzHQ2OW6REPsFRKano7aexdki26zFITq/u0YWc7+yMArM5w7TF9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6XtEaK5CSX38t5UB9kBCw8mCAUgAUltlcrFF6VrQPdQ=;
 b=hT9VLfdECdvqf3OcMtAx3/LUTd4gUA1EyMQq7JRHtjDVXmGKhmTV2fefMl6uzmKGvc9FKAZcgFBjC0pZpGJjpBfLWhRy3evPVBbDrXWvtISSVo548GeiCWja55AktGSkHPAsnM/+GFtiQAfgbn/XUcTfVRcCB0US2acOcmdw1ic=
Received: from BN1PR13CA0017.namprd13.prod.outlook.com (2603:10b6:408:e2::22)
 by SJ0PR10MB4464.namprd10.prod.outlook.com (2603:10b6:a03:2d0::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 07:07:29 +0000
Received: from BN3PEPF00022BD4.namprd03.prod.outlook.com
 (2603:10b6:408:e2:cafe::5c) by BN1PR13CA0017.outlook.office365.com
 (2603:10b6:408:e2::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Tue, 22
 Dec 2026 07:07:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BN3PEPF00022BD4.mail.protection.outlook.com (10.167.248.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 07:07:26 +0000
Received: from DFLE205.ent.ti.com (10.64.6.63) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 01:06:50 -0600
Received: from DFLE206.ent.ti.com (10.64.6.64) by DFLE205.ent.ti.com
 (10.64.6.63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 01:06:49 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 01:06:49 -0600
Received: from [10.24.50.21] (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BM76ieK3527556;
	Tue, 22 Dec 2026 01:06:44 -0600
Message-ID: <d74f3c4c-726d-4192-b4d8-60f42365c05b@ti.com>
Date: Tue, 22 Dec 2026 12:36:43 +0530
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 08/19] spi: cadence-quadspi: add PHY tuning support
To: Mark Brown <broonie@kernel.org>
CC: <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <miquel.raynal@bootlin.com>, <richard@nod.at>, <vigneshr@ti.com>,
        <pratyush@kernel.org>, <mwalle@kernel.org>,
        <takahiro.kuwano@infineon.com>, <linux-spi@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <linux-mtd@lists.infradead.org>, <praneeth@ti.com>,
        <sebin.francis@ti.com>, <u-kumar1@ti.com>,
        <srikanth.boyapally@amd.com>, <m-shah@ti.com>, <s-k6@ti.com>
References: <20261105105832.2134313-1-s-k6@ti.com>
 <20261105105832.2134313-9-s-k6@ti.com>
 <179476934046.140154.1891166104571142429.b4-review@b4>
Content-Language: en-US
From: Santhosh Kumar K <s-k6@ti.com>
In-Reply-To: <179476934046.140154.1891166104571142429.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD4:EE_|SJ0PR10MB4464:EE_
X-MS-Office365-Filtering-Correlation-Id: 2368849c-31a2-4634-19a7-08df5ffa3c70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261022105027099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|6133799003|56012099006|4143699003|5023799004;
X-Microsoft-Antispam-Message-Info:
	9zvsiPOd9j0SbhJZhHalKO2JHRmgTpP+FRFUMOajX6feuivIyONCkLWPUgP5CtDgidkVNZ4rlgAOBUUlRSdOE6Aoxb2iWD9B5Bp0Z7ZGEMnLn8WLOnlzLGVCSbYMbmosMwf3nJD6hsHcfkIa9XyHXNmWQBS+WCt4dDFsEll6J8mxBePLsEu8DHUp9ot2HQXiTQT5Ki743zgKcWnU+ih4SceH5QGdLRuP3O/2tlFpqfJqWLMYb/B3V3nElO/Kk6n3t32OfBof6qSGYyjrPM62HAQDZ6g22G2Xiu5lTyYta1Zw2EadnDW7w3RMdk34n8CS51bvWJiVoDt4cRYRspQ1ejETazmZpfI9GeKwHFLPPVryw0DLCftDxV5L3l9z8cOmxm4Cl96zB7VvfQUUYiFOFUib1vKjg/JWFCUuCFGNFGpe3ZIpm7vFkbTkSOnbfoBs0AHUp4Ehv9Gceo6ZKA4NB693m1AyspPjszcvnx7OkNx1GWEA6Jj9a2kz0ODKoz5siWBqni7fR20tHkxcPwABCOF3KPwjGsk6ybL5uyub9umXVmiPLjyObH5bvfAyspsYJTorkte9FPMMY/MWxI25A5Q2gUnAwnWUT5SaqVHnIut09g9dnyMfI4EBri20j7Xnnv4bzNTzoqReJO16vTbSvDVFPnaJnAgpiYn7gsOORTx/sthQeDqzDgCm3ZqVwoK9MvcVkGPTiNlW1Ua55CqIFQ==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(6133799003)(56012099006)(4143699003)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YBN2I+u5HLKLMB4WtL4UtW2twu0uy0GNxL/JWcwo+LzjZoQaJVFewmNi8MkKUNCsVMJL7+IiErqj8rocX9jjc4y/pEzguG2ysc1a5tv9/Qpb5bZhglegVeLNAPQ14P1CmeExyS4C8O9bzITetH1GwBZMr/ROGvUDCi1VcToabJ8TQiXaP+Rbd82vPJLTlxDJiqOe+nc5pCR7wxxiT6fM0v01OWT7Iz1e3+juJeCZrWAnhA3B4Rq/ckWhU/kP0jHq+x2YIWRcGidA4ur4imq0CSXeag6ja0WwTuIvdDVil4wuJq5U7LiC5xZwGaf7vPudstzE2mnvzRLmiyU+uODp5SY/aTLC6ZXkcN1Owy8Jd686RFqmdZzBB3KzDtAIpWLCB0uxdIRHB8qs1yS6hIs+bzBLyLQ02YJzgi5/O4mhyea0tfxXDQNjJ+CN61qNtnwx
X-Exchange-RoutingPolicyChecked:
	VPSnUcciYRSI2lcMoGCg54Ryhvh7VkvW2m0wF3hZkJl/1SPDU6ZnvzzhgMG/uuWhAydyhgYi9BmiaOz0z5bH0SmM23RaPnDJPVDMGg1P6mUG6wffPkUkDpbJN5a1oPWhYcX3JisG2u1krhnPiLJBT3PA2HpQ1f6xAN9Bz1AoOWy1YY5M+B5LEyIOA0urPurIesWPMbdkr02APAQ4le+BljeFIOPsHGnOR+mxLHjHDud227+z/SSWlgKX3TiPwPieFcHp8gWW4iqqNOc/aj6iihjcGOreacWLPcPJaBDxg9tazQbg+mk64iySze1NxLVfSJEI9ekIw81incIbfJXxZw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 07:07:26.9106
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2368849c-31a2-4634-19a7-08df5ffa3c70
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BD4.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB4464
X-Proofpoint-ORIG-GUID: m7yBLrZdXiaSGD8XGt2Y3-y_e5vShnlR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX1QddDKE0vcnL
 EfrpYuQgwaf63nOC/4RejoqfIEgOzKS0JqXCEDf9Hp/m35uDgcJxfm0VMFCnfpyPNOkvapTXKKg
 3Tq+1DVlg/gOTyTPVZCHiuJo0VbOSDc=
X-Proofpoint-GUID: m7yBLrZdXiaSGD8XGt2Y3-y_e5vShnlR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX7DuGiWQcoAkv
 KJjDWXSIwUwHKpt2oQckY/QyVqUlQ7jv/bX0i+uIufuBINfWEA+qJihsxPjJxhMZPvWVMeKnzwo
 dNCv0HLpiI3hq30Sl2alrM09FaWQ130DjRLwqQw7qDJ8hodsOefom5o4a92SaScTdSXXfHrEKA5
 sp6dP2tbqJ4hmQjZDlwXvHJ7k5iH2d/WT5sK3GLwuV4J1UzSTaQGrFgRaa3tiTJblNixSaLzGoE
 AybjLgU1w2vXIi5rt1QLqQab0dWB41zbQIqfZHUE7pMevNMFsH8i1S/C6hDKf26LrNI8wuFYgw9
 o+YFnIo07KXWIbas2JIxhhf5zboukgET3dujJSNcz6seethtZugr5sHts0p5INFp8owU7j5N7b1
 IvhE4omycRrN02YRoJX1KuYaI5vBHcHtEqvaldC/09AfgBzrBBCqN3Itap5cm/k18Q/G+0dTMwr
 fTHfxEEt6ln9U3UjzIw==
X-Authority-Analysis: v=2.4 cv=CuMq4X4D c=1 sm=1 tr=0 ts=6b2a21b5 cx=c_pps
 a=cAYAfY5XwGGlFG+HVYY7CQ==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=XhsTkPd36USV9i4dJOUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017

Hello Mark,

On 16/11/26 00:32, Mark Brown wrote:
>> The Cadence QSPI controller supports a delay-line PHY for high-speed
>> operation. Without calibration the PHY is unused and read capture relies
>> on a fixed delay, limiting throughput at frequencies above the base
>> operating speed.
> 
>> +static int cqspi_am654_ospi_execute_tuning(struct spi_mem *mem,
>> +					   struct spi_mem_op *read_op,
>> +					   struct spi_mem_op *write_op)
>> +{
> 
>> +	f_pdata->phy_read_op.max_freq = mem->spi->post_config_max_speed_hz;
> 
> Do we need to validate with the reference clock here?  AIUI in PHY mode
> we bypass the divider we set in cqspi_configure() so we might be
> overclocking things.  There's also an awful lot of Sashiko reports on
> this, some of which looked plausible.

Yes, correct: in PHY mode the flash runs at the ref clock regardless of
the dividerm, so a post-config rate below the ref clock would be
overshot, and nothing checks for that.

execute_tuning() should refuse with -EOPNOTSUPP when the ref clock is
above post_config_max_speed_hz, before any side effects. The opposite
case can't happen, since the SPI core clamps post-config to the
controller's max_speed_hz, which is the ref clock. I'll add this in v12.

The issues reported by Sashiko will be fixed in v12 as well.

> 
>> @@ -1587,9 +3308,15 @@ static int cqspi_of_get_flash_pdata(struct platform_device *pdev,
>>   		return -ENXIO;
>>   	}
>>   
>> -	if (of_property_read_u32(np, "spi-max-frequency", &f_pdata->clk_rate)) {
>> -		dev_err(&pdev->dev, "couldn't determine spi-max-frequency\n");
>> -		return -ENXIO;
> 
> This is a bit surprising?

It was intentional, but yeah, it doesn't belong in this series.

f_pdata->clk_rate is never read: the SPI core already parses
spi-max-frequency into spi->max_speed_hz. Removing it also drops the
driver's own requirement that the property be present, which is an
unrelated change, and you're right to call out.

I'll leave that code untouched here, and if the cleanup is wanted
I'll send it separately. v12 won't include that hunk.

> 

Thanks,
Santhosh.


