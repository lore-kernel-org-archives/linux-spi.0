Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797971637;
	b=VZN1/ZeYWbbBZRP/0blWqEmOf82qWWenTlVtxohD0TNt7gLkFxHSNt/pZBDV0tg8n4rv
	 6r71EqS8OsaMnuUnkRO6NymgK7H/pVwxNYO/23N4DqpNKHJoqh92qhem4xQ755BbMsgCD
	 DB+e4rijLSCmk/BgBcqyx4wAiRTLK+PtjKhWN5iY9CmXVCR7Whm+zAbBFwjbqxi5j8uAh
	 lF7RXANz+xstX0MBRUaMlCxNolcDtdS9w8ZUeoAwIonL4e5LfaRJWgW468jILUG0NSJL8
	 J7EA0km+fdG6MO+Ytvk8qOwWERAW0YhkuUi7zNQIQwhb1qzMjzl5k9o3oSvSJlVx/ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971637;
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
	bh=DzzGtNDFF2lvf9apDcNDErZk2r9h94c+3jqD9zy5Nw4=;
	b=Naics3dlUz862DZWNFbggruUqe72S1ZQL3XuEtFc21M2ioIP+Mbm1PAQ8ZMjDot3TDVl
	 3lC8rm3i263M5XpBdEK/QF3Svw3EtbayNE/xdjyNI5mCo3V9XUipAH5I1gPIMlQP3aUCw
	 ig6MWCpeumyog4I8Wf0sFy2qwjTgnQ85H4k8PbNyBKqbu0TlqW/BtfstQeTve656U+omV
	 waCCKec7IFEl9adESBabwyal1s6dPOAFnbfTXQFjDE57WS7oaIpzBn8PEVbGDUmyOQWBW
	 Jw1JcCpCEN6GiULD539/EQQ7X5e6hoS7zRtHAfNdHxlpU60BTrzocLHxV1IKo0xUBog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=eUBSQxGw;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="jO/C6/JJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB595606A337;
	Tue, 22 Dec 2026 20:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB595606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=eUBSQxGw;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=jO/C6/JJ
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BMJkNbf2355146;
	Tue, 22 Dec 2026 14:33:33 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=DzzGtNDFF2lvf9apDcNDErZk2r9h94c+3jqD9zy5N
	w4=; b=eUBSQxGwG+9ViGvHNJ4Ns3nbdfh9+HX6Sk4AUJnKirPQawgmBabAEFOdc
	vL0eg94JpudcVfSUF/Uk3LfmP7FOFZrQZxCYVZQs4iYMxIZTj1B7ytAj7S8ly3Nm
	j9x4jaruvaK/o+kYYU7TlczBalnWtdhaseCHXn4bwF0TvIbibKjQqbPHAX2O4Jo8
	9hgrDyhJFg0TLkFOdnAzW7zaNxPYYS/M05qQ7Qifhqkrij4R75fStPJ+tKlKr4Tr
	JYA71SWi9Qp9A5E66gDJLKvIFEoQOdVYQYYXy7oV+OovDyEtuGdOZTcyDb92P3VM
	AAijbQ+U0wRCZWPuVDH9TGOwqGtpw==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013031.outbound.protection.outlook.com [40.107.201.31])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jq4wd8pyt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:33:33 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Waex8ZsKnnfp1AxfT+WLGxxSQ1tB1bjyLNSmdPITq/zhD9SvHzLPQHuzaLT4/U/6PcKesd8NGlMhO+1wd+0FlQefRisHnGEX5saDLNDjBB48+svnoRQLFczq2XeM+40pBDdATWSFos4C0eKLk4TutDXfNfamIwpeF0NcUmtA9MPg5cnGZVB1XKNzFzxMQpeCEEgmo+ftSICfAT8RkXKgAnbKE+i0Srkg6Dei2xBjEHzCxsmzX8kRsrh2jR04dherFGfr2NgiVCFhDUgzPtpen5d9MCVoPNFmaLjqzVFtxVG7vrE8NXOgz77N9G6uQ8A6SJN44Wzo4maXXglYhN00sA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DzzGtNDFF2lvf9apDcNDErZk2r9h94c+3jqD9zy5Nw4=;
 b=H1iVGXH0/jzdKzgqO7dgVbcQfw3ezbTtbw/QhqJh0HaxL5gQ+z/yv2FiEKz9KFn+x1vv34R1xa8UvqBZkR/huoFR/KCRx5dMsYO/pjmrUitTvTduuKWQ8VCOaLDsG0dwJaJhZWAetJEV811yobceu8UdHZFW++jHOhneDmFJKchY30myf+uKBIbd3zHJEbdgMO0EJcE3bo97n5wThIfVVI68iabS2k+dYGoTGAZjnOMmY3Yd8TGVDIKEqEi9k70LV1U+cWe4Z1Rk1UOUs4R/Wppgb/xV18JsJUrS2TeSMT9fghOEYeCjHixI9H0Zhu85qItTjSo5abajo9axA6R2vw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DzzGtNDFF2lvf9apDcNDErZk2r9h94c+3jqD9zy5Nw4=;
 b=jO/C6/JJ/d3E06ycufjLCo/VAh/yKRwLv/yBd5faBrRIpwiRcDLogBC0dn41gaEPRCHeLRCN1Wie1vMBMpQSIXBfmZhNHXaOPbGLMSs8vU5Bj/PGrkzLEh+V839tc5CmwUVZtF5fC9L3T1AOl6Yg4uvNsSZ0JoMQ6nwH4F+voLE=
Received: from DM6PR07CA0144.namprd07.prod.outlook.com (2603:10b6:5:74::22) by
 PH7PR10MB6336.namprd10.prod.outlook.com (2603:10b6:510:1b3::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 20:33:29 +0000
Received: from CY5PEPF00000E77.namprd02.prod.outlook.com
 (2603:10b6:5:74:cafe::36) by DM6PR07CA0144.outlook.office365.com
 (2603:10b6:5:74::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 20:33:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CY5PEPF00000E77.mail.protection.outlook.com (10.167.247.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 20:33:28 +0000
Received: from DLEE202.ent.ti.com (157.170.170.77) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:33:09 -0600
Received: from DLEE215.ent.ti.com (157.170.170.118) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:33:09 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 14:33:09 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMKVXAM3774297;
	Tue, 22 Dec 2026 14:33:03 -0600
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
Subject: [PATCH v12 14/19] spi: cadence-quadspi: reprogram PHY DLL on runtime resume
Date: Wed, 23 Dec 2026 02:01:21 +0530
Message-ID: <20261222203126.648930-15-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E77:EE_|PH7PR10MB6336:EE_
X-MS-Office365-Filtering-Correlation-Id: 26e75302-0b48-4c11-7ce1-08df606ad636
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|82310400026|36860700016|23010399003|22082099003|18002099003|921020|10067099003|261009223027099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261022075727099003|261009221227099003|261026140227099003|261028144727099003|261026121527099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	00uJYxAtjSQiNwZnf8hoPMJm70rVJXjbo3ag65D4U47nqW2khu5SL7hICCoiw5hhmInc3ph/9wGDTWp1HyNvb4Hmq01wVNfknojHjnziDFLpJ2kKKoQIPcew7yOKFS0+Smgjy8X+/2v68T7U6E0cidlEnUMz8DAhRlzF8kL1hqSmIbVR+PrmKU18RpGr3lzW3h2+HlJaBLlU9ylnhXV95jxstz9P+jDVj4+uNGN3cwvuHccjhO/M9BZFfGWxMq73jL1ZSMgFbDSbzKjXYgvOD+DJ5J9kUZlOn2AKYwPIrc6LMLpioBdRHNeQI1i8BQuTPnYZcL0vd7mXgYx7srXx3200Dkc/6bpDmtedZOJHOamkbagp4OfEc+atEHTdV0ehv047rUaTgRP8iy+Qbsf8X1+9WOSc3bpAovD/QSeo2tHSMdnXHv7atnjTBRptx+s2t01+ESCAilz2Evai9C4O6Q24JXAjIoKg41CQrYaR7nCT0xpD7UobbaV2YCs8PKz4wgGFxBkP7KZlRkIFlKmOSclnvkUq6mxaDxjhSlhQGcZorUWBy40VTrcXM/wIJDLpBAIcfjaZNkfKLzH1qzUT57TxooR1V63bDswC75LgJstAticf1m0n3kfO34eDCiQKaEmH7GN3U3S859PJlM0mqhvdhPIjDz9sWvE5Y+OhQmSKqjFLgrQEdxWM3CZPQfsJQfj7EJ+P+RRx+Z/yDMCdguhhwLHH6VWkzCOeKZz2f3TvfXQS9tFeTk4K7RR4alxC
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(82310400026)(36860700016)(23010399003)(22082099003)(18002099003)(921020)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261022075727099003)(261009221227099003)(261026140227099003)(261028144727099003)(261026121527099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7TI7BoDxCX4GzAR1J4n9E77rHwHExMkG5dqQrzcXTaui0oHiAcHaZSUjrczSiau5eTcd5gQ7YTxP/1IgaMCOlDheCgiwnPZdTQKOpxU6sBdyiBmrxodPYTuThGY1QHtcvjsQIzMKcrBCrF7628bbHGVR1W2Pa0/V8UtthbG5NyxVNPifxDiEcvi65yCtJsKHfvjbKBqlUMhSwNOk6f+iFXF5EWEq+/vvkdAawmQxucHaY9loUz3FbiXVyOaoxn+e7Yqw3VmXxn9NfDyT4lCkVRshCbtLEY5rR24ouoea+B1fcgrWp7dGLdAMc8jke7FGfLIzfrSpvjhzDNChCihzI9RDWQ4JYfbUVC5Vv5jVbfqIAdQ1tUMzh+20Tdu6n6KwMtTUA/uQnpMsISwIysI3TqfI0FMB+L4AnSiTu1eK6iNkEIf8xLtuXwT5rdME8qT7
X-Exchange-RoutingPolicyChecked:
	ane6WlCD0Q3XmzeiXVp6wumHjAul+D8ryRMlE1xcSiE2x2TfHobYqel+C0iltGgcUsMLjTU//wCRMD+XbB0rQZLQ9X7L3qAt2BU1FbaHj6Ri5Y6PzT/XwOiTyD45Hhi5Yh4sFKIY1RoBuP6uqHMl0gtOdGotOC+UljG8OyXzSkIGn9oIg0kZveh00OZfgcvmiOIdjhEAnesGvFnIxZxeZmxJdaVs5v0karHTVPZM7IMHq9NYy7LCPuUPG2hT3f0gNrVlAOKerkcNcG3fycz5s930Nl6dU+4xht9crMwFTDyFRhjk92klnKCS1H6vCfyCzf4f9JXk14U3gmW79mxvnw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:33:28.5675
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 26e75302-0b48-4c11-7ce1-08df606ad636
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E77.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6336
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX0GcrSqLGCHsc
 k1RtQzol/TDbHCTWO3PqJkyypnUPvmRolOYXpU03Ij7Kkjd/u4Q18OgAXtb86A4Ye5dFCJKaI+l
 hs/r2jP6Hv2PVkPEQTlKj6lEBJKgpWr+7eeOKSFA/tbDhCR+qWnsA1OsH2nfGubP+2WwVK2CzkI
 iHOjaSmcBCzfpzJsHH0Es7Llmq6QTzQjcD57fEMFx/6hPe770SgGtDqUq32wfYXoSltIvCSDBzb
 467myog6/4kJLB+me4gyxL3lV8+EH/ixGLodHUdhYqWERSFCfMsv4PESlN5C6im/+rLHFIRt+G0
 rfC03uaGFU2mQiSRUmNxHEPkl+qY1SuXCcgXmqK3Lsh/4qx2EuDlXQ9pLVu/SR52x3aCOo04r9j
 vFZThvUNhAlfpDMzmGLEAN3Z7+1AkarZOPSEUtNOGheWHZjudHYoYs3W+5jKHWSVeyNk4d/sT1X
 Q6EO29E7GTzoQix4+Kg==
X-Proofpoint-ORIG-GUID: 6W1Dy2Ybm2xXPM8oNVBasoYuz6-RIA26
X-Proofpoint-GUID: 6W1Dy2Ybm2xXPM8oNVBasoYuz6-RIA26
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX3ezYQz4RGxyJ
 8hPYypip6L9c0TwmRYl0w8nn36hYoiH+zjPJbgau0Tuvyb4Wdubc9RXtByMoQVWDdw/TD7cANM9
 mEkZWKsmCnIqyN47fle4ExdwRlUpETM=
X-Authority-Analysis: v=2.4 cv=E9FYNqdl c=1 sm=1 tr=0 ts=6b2ade9d cx=c_pps
 a=nW9vh20j/mJxMPy+qbWKBA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=zd2uoN0lAAAA:8 a=sozttTNsAAAA:8
 a=00RIKaukA23DCyUQAnoA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 adultscore=0 malwarescore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220065

The PHY DLL loses its programmed delay values and lock when the OSPI
controller is power-gated during runtime suspend. On resume,
cqspi_controller_init() reinitialises the controller but does not
touch the PHY DLL registers, leaving the DLL unlocked. Any subsequent
PHY read or write would then fail at the cqspi_resync_dll() call
inside cqspi_tune_phy_read()/cqspi_tune_phy_write(), because
CQSPI_REG_PHY_DLL_MASTER -- a prerequisite for cqspi_resync_dll() to
succeed -- is never reprogrammed after the power cycle.

Restore CQSPI_REG_PHY_DLL_MASTER and confirm the DLL can still lock
once per resume, not once per chip-select: CQSPI_REG_PHY_DLL_MASTER
and CQSPI_REG_PHY_CONFIG are both global, not per-CS, so iterating
over every tuned chip-select to resync its own RX/TX delay taps would
just have each iteration overwrite the last. Instead, mark every
tuned chip-select's DLL as unlocked so cqspi_phy_reprogram_dll()
reprograms its specific taps lazily the next time it is actually used.
If the one-time resync fails, disable PHY tuning for every tuned
chip-select, since the failure reflects the shared DLL mechanism
rather than any one flash's calibration.

Tested-by: Srikanth Boyapally <srikanth.boyapally@amd.com>
Tested-by: Moteen Shah <m-shah@ti.com>
Reviewed-by: Moteen Shah <m-shah@ti.com>
Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi-cadence-quadspi.c | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index 7c4309554e93..9771592c6152 100644
--- a/drivers/spi/spi-cadence-quadspi.c
+++ b/drivers/spi/spi-cadence-quadspi.c
@@ -4160,7 +4160,7 @@ static void cqspi_shutdown(struct platform_device *pdev)
 static int cqspi_runtime_resume(struct device *dev)
 {
 	struct cqspi_st *cqspi = dev_get_drvdata(dev);
-	int ret;
+	int cs, ret;
 
 	ret = clk_bulk_prepare_enable(CLK_QSPI_NUM, cqspi->clks);
 	if (ret)
@@ -4173,6 +4173,31 @@ static int cqspi_runtime_resume(struct device *dev)
 
 	cqspi->current_cs = -1;
 	cqspi->sclk = 0;
+
+	for (cs = 0; cs < CQSPI_MAX_CHIPSELECT; cs++) {
+		if (cqspi->f_pdata[cs].use_tuned_phy)
+			break;
+	}
+	if (cs == CQSPI_MAX_CHIPSELECT)
+		return 0;
+
+	/* PHY_DLL_MASTER and PHY_CONFIG are global; resync once, not per-CS. */
+	cqspi_phy_set_dll_master(cqspi);
+	ret = cqspi_resync_dll(cqspi);
+	if (ret)
+		dev_warn(dev, "PHY DLL resync failed on resume: %d, disabling PHY\n", ret);
+
+	for (; cs < CQSPI_MAX_CHIPSELECT; cs++) {
+		struct cqspi_flash_pdata *f_pdata = &cqspi->f_pdata[cs];
+
+		if (!f_pdata->use_tuned_phy)
+			continue;
+
+		f_pdata->dll_locked = false;
+		if (ret)
+			f_pdata->use_tuned_phy = false;
+	}
+
 	return 0;
 }
 
-- 
2.34.1

