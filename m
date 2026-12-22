Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797971663;
	b=LnKqZQpDRed3xz30u+TA+TdgRKZ6mx6QKLnqmrXM++naRgXFzhq/AS17YlwWl8RZQMfZ
	 fWt46aFnW7NxUmqKPUODL6nclpmNjQf4aprWSWlIOVOUDztgD5/pvI+AxKglbd9PMKA1e
	 Vkj/pXCbq7tQ47y17dl71HWqymzcdcRdmR/+/3VC9NlyH59AWQlGZpNShH5K9KbD42sOo
	 TAEebEg+BbcVH2HVlyRRMY01Aj3pTwEcH++xumZSMEZNFotdw5GH6LbiRvX1p/iQN/QoH
	 FXxRjw9z00YJWGjwQm8daHdb06/hML+ElRRppVmwfd06vP1xO9q6bAgIlrGhM/bd6pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971663;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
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
	bh=6aougxG9hNThtzrSmZY8hd7eTFZjl9dza5lI6iL6S7o=;
	b=wwof5vj5CXoGAU8TYcBXC+t+NdO05roitMWLQ+toEbMqP3j3g4WSI4M5uGicnijET+ic
	 1RCl5tPjl5L8fEouOzF5jkfft8aLoxQJlW573SMXb48f7CNFoEF7eG1QPZkf76dJc+PZH
	 AVLWGUyAx8zHpizaMjI4wv3jGenn3sjkKIFbab2h/K6kd4b/sWglRahqo+HBVpf3ItRbw
	 6oZoapMNUmeQWNkHDvuucVIW/yUM2XAUerlzaO64FGZ8+5Ms1cDxFbgMOdgXMqDCAf3Lq
	 /g04EElHa+QzLzPDFZT1oGwIQpWzNxJuVVVGXScbwMV1anLXNHgX9UQlm6i0Me3sneQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=bGc7JCk1;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=dYdwUAw1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F8A8606A31A;
	Tue, 22 Dec 2026 20:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F8A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=bGc7JCk1;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=dYdwUAw1
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BMJk22f2354521;
	Tue, 22 Dec 2026 14:33:51 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=6aougxG9hNThtzrSmZY8hd7eTFZjl9dza5lI6iL6S
	7o=; b=bGc7JCk1igvDl9jO8B2z98OmYhRA+O9BrDdgOamiVWYc6c3YHYJI9yuK6
	eveoYIBsDDU5lAot40fCg79KekjSPFv4F4O3UYx0nAJDOg5EcML+UGQnJCTWhrvl
	+J8ECajYzlKZ+28GP5OoI6jGIBQICeea5e4XABLvg7I/AwkhfR6xpKgR0zJfIsKt
	A467zSLRaG+6tBQY+DSv51bmP9I9LZQdwvr8zN5BSR6gX90BEwfINFkuM8Z0vmAT
	XY/qZ0VVLkn6dybtxmuahiHAA1fctg6Xcrc41AoHHYpNBFX8cfKcbT0Rh79u0Nv3
	0ZjMMLrcfxWko5KwhAgNHlktqaSKw==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010038.outbound.protection.outlook.com [52.101.61.38])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jq4wd8q13-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:33:51 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KdZaHBjHQKKyHTWvW/yK3lLagrS9e4XSU+Q4DoaO7JBmBjZ77atp4wn+yaeuxvMaGtye8pkg6h+tWkriKAkTk0ttX0NDgbfPY8OMOoM0SRKbyzx7Opci2Z13Wf/8jeGkySBIFdIkDQH+vpz1ROvudU7iTgWnzmKD1b1k34u2oXDGGpA0OSzhAmBvywVfoo79XBUGvH+zdD1wblMLealv6Qr+AHwIwYo4UUIp1/mvTIhpcCWjx3WCkLEYLpG9fsutivpLHdnu6BZGjxdYboCU7hPAjzDn3ef0YHXQE0qx3RJxKlfqPj/JY61f36xZKh130/IN726BxAnOy8nbeDmQ7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6aougxG9hNThtzrSmZY8hd7eTFZjl9dza5lI6iL6S7o=;
 b=crGQ7aagZWa7uvnlijU3om/aYQ1B8VHE+rxRY6kFEs+poLb84la2Uc2BfhBEmXxzizBm9NxIDET63NtBs/S+BIYKvtRGV3nUHuTbHSOdN6UvJ6YV27lphUEcy5LfK5RoQwFortLP3nvD0w/1hbwExqkddKVhfpY9EoLyxbl4PMMoNO8W+p5sXjLFD0AeKDJodiYhqpyJTbKIo+iJsfkpPOvqEnB0h5tR65in/0v/u9UkULvi9iW/0XKaccmvnONGrZr7AFAc5boYWq2SBsUHno3DqAuaRyk7NGpdkZXSLuIgxv4BR2xZBKrz0KjQK7u/80YzgfKueCNWiLshcJVoyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6aougxG9hNThtzrSmZY8hd7eTFZjl9dza5lI6iL6S7o=;
 b=dYdwUAw1v3sfx3rGqds8FCGxqSwwsbzXtAZKTWuoNJKzu+F4IGTJfUE6Ktn3VX821aSoQqOwqlGHsFNmzuk3lQQ3N14N8v56yS5GTj3UIRZTX9GQVf+gS0HaMT+7ApfUV75hRgaCRQZNn7Jvfaejea5xo41O9FxSIQfCWu/PFVQ=
Received: from DM6PR07CA0149.namprd07.prod.outlook.com (2603:10b6:5:74::20) by
 SA1PR10MB5712.namprd10.prod.outlook.com (2603:10b6:806:23f::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 20:33:45 +0000
Received: from CY5PEPF00000E77.namprd02.prod.outlook.com
 (2603:10b6:5:74:cafe::47) by DM6PR07CA0149.outlook.office365.com
 (2603:10b6:5:74::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 20:33:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CY5PEPF00000E77.mail.protection.outlook.com (10.167.247.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 20:33:43 +0000
Received: from DLEE201.ent.ti.com (157.170.170.76) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:33:22 -0600
Received: from DLEE205.ent.ti.com (157.170.170.85) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:33:21 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 14:33:21 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMKVXAO3774297;
	Tue, 22 Dec 2026 14:33:15 -0600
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
Subject: [PATCH v12 16/19] mtd: spinand: negotiate optimal controller operating point before dirmap creation
Date: Wed, 23 Dec 2026 02:01:23 +0530
Message-ID: <20261222203126.648930-17-s-k6@ti.com>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E77:EE_|SA1PR10MB5712:EE_
X-MS-Office365-Filtering-Correlation-Id: c70fccba-6325-4f3e-e641-08df606adf43
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|7416014|376014|23010399003|1800799024|82310400026|10067099003|3023799007|6133799003|261102123227099003|261021121427099003|261021123027099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|921020|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	6UpnDjn0xVkRCxBndMzjdee4rd06UW7dS3fEVBttpskypgUrv68f3rcFSz6p7E/90SU+peagJsjXiU4EySwUx4ZG1QP+4Ch7IG+oCat8nCDvyhpvIBZqo+i5GGi70ObC/7DFmOjEsOK8W1IOsTWgwNLiYjfxKMWnnOLjSd2sliEcutF8O2bOEXJCeeagVpmKidyFRfZeAkziPwk3VFqvBNQPaF3QxzEQ9BWuGzw/Vupspjd8RDxYygyLRpDDlMQXLyYMBbG9jLNp0cP+lO3900D6HzQ/A1OwB2Xbeq9sT0MKojrWlx36iWcY47FnL+GzS4ofKNTpphma6w6KVJ8ZNLN4HjP4xT1QEC7RgRg2bMprWVzKArpXydt/Si6qOWT5dFpU5FHldGXzlrO3CUOtMOZiYGUU/eHURfzG+7kzR2+sfc04LA9uBasiF3DSClFqWCkslWcbTIIv5KFzT2/+NkjGFGeAtAL9zaDCJtKVYgDdYVcSI0qDh3S2yrfgDjqpRMMkuWAO3RppfezDTZL9e+GHnJAXCjyAl9kYyJYKxFRiva39W+wm49o0XZKqV0laXWqze9VmsLLwWAxGi39jt5AVq2KE0wVFBZE7oSZxXpRqKh9DLgIvelNvL5WlxCdYZTLBxI4CVOpf1jG75C6CVGQEDFuhLYo0+8wg2JyePeOb0vXH3dC3bqiJr4fgGUiSomyl+WB0R/d8idgA6R+qMYGV6F5Bneg9zm6FTOh1hPZdhf5fX9e2t5HHbDccu7nw
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(376014)(23010399003)(1800799024)(82310400026)(10067099003)(3023799007)(6133799003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(921020)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7Ssh6f5ahamX5Yjd9yX6mvE7mD4k5hgrvMWuTyz+geA7EmD737AOhj6zI32HOOuR8SUfeRx8fRfRpAL/9g5CA4h8DfN9W1rOIajRd4yFOpxDmDshO3BSpD5k3dWCYDw4JflNOBKrhX2v9l/I8slpx8yq3RblKcA1uDshtMsEVArx6HaYmKef2TJ8am1umJZ2OQF4a2jVPw42AiH3xJtWQ6uXed20ADlVkRNLoshUsbZLO4P5yvXocnl2HnjOMmOGwf/QLErg8sRk2u+9f50rC+KLbEIjOeSU6YjB3XsA98NNvJDePlyKxSiYK53NrlPeqLgtHeYS/UMuYjo1QKBpJXyQ8Los2scPyAgufQJLel6Px5cZ3Bnl87tU4CA24wbLTq0IsQYPU55W6uFUPYXqtY3uc365IqsrruY+d9/lvUqTvfUqmYprmgOiZlypxmsG
X-Exchange-RoutingPolicyChecked:
	RAhKiyNLEaxK2hdSLda1LUToSM+IkPEJq+hZIBQ1MVVJTeALlfaUadeju3P9GLYxQLviQPCJNzV7HkAwTU68JUu64g2bH+ejNLYwx4fCaVsbSHUbEPBX9FDkVCnb6ATvQC5isvu1YPHr5LKSk+PhWcBEy6sxiKSCIqve668y9J/tVmXQQNWbhueLbKEbGmbjVJnLso3c5SWIMDVQxsfLwTsKx8QDOX5CCv0BQKGDPKLd0NGEZEClHhdex39jnQZniLcIXgdzLhLNq+E5ZI+ooP4YFa5BD4RqHmDfnYOkwXQqXSv3QVwl+i/DeXRlF94yyGVHD18k+IBxu7+3hPb0ww==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:33:43.7531
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c70fccba-6325-4f3e-e641-08df606adf43
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E77.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB5712
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX3ZIeCLuHtEaG
 r9t5BkgZmcCRir1x2EQy6yiTwP3KgzvAn44xSSBFT/wSWtweFr5jnJ4QHn8Es+YZ0WFQmELh5By
 m0DOERjrf/O6exByz8OmhJFx2N1P1KeyW/uFEkFZtgh5GHadkIvNcNdHbqGeq9/3CvE0EHflIej
 UKCXrIp/nqy7/YY9Bfb/bE1bWWCV4w5NKNLpkZDCnkzozZuSZkaPcNXBM4glzzuIBJQyb8LtxAg
 Xg9XKbDLtAzFUtgqTMd/3ZFh6g4zh99zUCwMy0vBPvVC/2pmEM/m2wqF3340uouHE1YJ01rOIf9
 nEYFZDhvv8gNvxZhxk8DnPLZV9cXabh0VjATWFPoMS8gGN+0sVUNHXa+RE6GnD/51qrLvSYU+mu
 pUovkwTGhTUKSD+sA/bgC7vwGOOjkDffOMfIQqJNelNs/av+pPldKmksLSIH8jvSYlgFby3HWpC
 tPh/Na/J1mxet51EHhA==
X-Proofpoint-ORIG-GUID: X9WNL1VYBnK3E_No3VeKKHhUl6LzTSED
X-Proofpoint-GUID: X9WNL1VYBnK3E_No3VeKKHhUl6LzTSED
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX+ndDKm9hE+hX
 wTQ8YCpNmurFmM2hki3gZv7EZh9WocsTtDKEKKGyO90k2IRLmnkqlP6e4kjamfsIbA6SpznEadv
 21rBOp0n3Evbx9MDft4hyKzQOqFJg9w=
X-Authority-Analysis: v=2.4 cv=E9FYNqdl c=1 sm=1 tr=0 ts=6b2adeaf cx=c_pps
 a=uwUl5xS/OuIXHPkYzYKLCw==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8
 a=IbhiYlX2eBZt9fxtKmIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 adultscore=0 malwarescore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220065

PHY calibration must complete before dirmap creation so the validated
max_freq is embedded into the dirmap op templates from the start; a
dirmap built at the base rate cannot be updated later.

Add spinand_optimize_controller() which calls spi_mem_execute_tuning()
on the pre-selected op variant. If the controller returns a per-op skip
signal (ret == 0, max_freq still 0), spinand_try_ranked_variant()
iterates all remaining variants of the current interface in descending
performance order, falling back from ODTR to SSDR if all ODTR attempts
fail. Optimisation failure is never fatal: a tuning error on the
pre-selected variant leaves the device at the base rate, while an error
on a ranked candidate only skips that candidate.

When SSDR is permanently selected, clear odtr_op_templates to prevent
spinand_configure_chip() on resume from re-entering ODTR mode with
dirmaps built for SSDR, which would corrupt data.

For devices with a distinct cont_read op table, re-pair cont_read_cache
with the selected read_cache variant by datasheet read mode (opcode,
buswidth, DTR-ness and rated max_freq) rather than disabling continuous
reads outright, including when the device is left in SSDR after a
failed revert to ODTR. Mode-toggle devices are unaffected.

The chip is reconfigured for each candidate before tuning, as vendor
setup such as dummy cycles follows the read_cache template, and
restored if none tunes. Datasheet ratings are passed in so variants
rated below the post-config rate are skipped.

Move spinand_create_dirmaps() from spinand_init() to spinand_probe() so
spinand_optimize_controller() can run first.

Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/mtd/nand/spi/core.c | 445 +++++++++++++++++++++++++++++++++---
 include/linux/mtd/spinand.h |  14 ++
 2 files changed, 423 insertions(+), 36 deletions(-)

diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index ebd34903f7f8..ec40b656564b 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -1278,6 +1278,13 @@ static struct spi_mem_dirmap_desc *spinand_create_rdesc(
 	return desc;
 }
 
+/* Apply a tuned rate only to ops rated for it; others keep their own limit */
+static void spinand_apply_tuned_freq(struct spi_mem_op *op, unsigned int freq)
+{
+	if (freq && (!op->max_freq || op->max_freq >= freq))
+		op->max_freq = freq;
+}
+
 static int spinand_create_dirmap(struct spinand_device *spinand,
 				 unsigned int plane)
 {
@@ -1309,6 +1316,8 @@ static int spinand_create_dirmap(struct spinand_device *spinand,
 	info.length = nanddev_page_size(nand) + nanddev_per_page_oobsize(nand);
 	info.primary_op_tmpl = *spinand->op_templates->update_cache;
 	info.primary_op_tmpl.data.ecc = enable_ecc;
+	spinand_apply_tuned_freq(&info.primary_op_tmpl,
+				 spinand->max_write_op.max_freq);
 	desc = devm_spi_mem_dirmap_create(&spinand->spimem->spi->dev,
 					  spinand->spimem, &info);
 	if (IS_ERR(desc))
@@ -1319,9 +1328,13 @@ static int spinand_create_dirmap(struct spinand_device *spinand,
 	/* Read descriptor */
 	info.primary_op_tmpl = *spinand->op_templates->read_cache;
 	info.primary_op_tmpl.data.ecc = enable_ecc;
+	spinand_apply_tuned_freq(&info.primary_op_tmpl,
+				 spinand->max_read_op.max_freq);
 	if (secondary_op) {
 		info.secondary_op_tmpl = *spinand->op_templates->cont_read_cache;
 		info.secondary_op_tmpl.data.ecc = enable_ecc;
+		spinand_apply_tuned_freq(&info.secondary_op_tmpl,
+					 spinand->max_read_op.max_freq);
 	}
 	desc = spinand_create_rdesc(spinand, &info);
 	if (IS_ERR(desc))
@@ -1569,23 +1582,59 @@ static int spinand_init_odtr_instruction_set(struct spinand_device *spinand)
 	return 0;
 }
 
+/**
+ * spinand_op_shape_matches() - Check whether two ops describe the same
+ *				 datasheet read mode.
+ * @a: first op
+ * @b: second op
+ *
+ * Compares the opcode, cmd/addr/data buswidth and DTR-ness, and the rated
+ * max_freq, ignoring address length, dummy cycle count and address value.
+ * A continuous-read op and its corresponding read_cache op are expected to
+ * differ only in those ignored fields: continuous read ignores the column
+ * address, so devices may trade address bytes for dummy cycles. The rating
+ * is set by the opcode and dummy cycle setting, so it tells apart the
+ * dummy-cycle sub-variants of one opcode, which share the chip-side
+ * configuration (e.g. dummy cycle or high-speed setting) with their
+ * read_cache counterpart.
+ *
+ * Return: true if @a and @b describe the same read mode, false otherwise.
+ */
+static bool spinand_op_shape_matches(const struct spi_mem_op *a,
+				     const struct spi_mem_op *b)
+{
+	return a->cmd.opcode == b->cmd.opcode &&
+	       a->cmd.buswidth == b->cmd.buswidth &&
+	       a->cmd.dtr == b->cmd.dtr &&
+	       a->addr.buswidth == b->addr.buswidth &&
+	       a->addr.dtr == b->addr.dtr &&
+	       a->data.buswidth == b->data.buswidth &&
+	       a->data.dtr == b->data.dtr &&
+	       a->max_freq == b->max_freq;
+}
+
 /**
  * spinand_op_find_best_variant() - Find the fastest eligible op variant.
- * @spinand:    SPI NAND device
- * @variants:   full variant list to search
- * @iface:      bus interface to consider (ODTR or SSDR)
- * @skip_mask:  bitmask of variant indices to skip (already tried)
+ * @spinand:     SPI NAND device
+ * @variants:    full variant list to search
+ * @iface:       bus interface to consider (ODTR or SSDR)
+ * @skip_mask:   bitmask of variant indices to skip (already tried)
+ * @match_shape: if non-NULL, only consider variants whose read mode
+ *		 (see spinand_op_shape_matches()) matches this op
  *
  * Iterates @variants, evaluates transfer duration for each eligible op, and
- * picks the fastest one not in @skip_mask.  Used by both variant selection at
- * init time (skip_mask == 0) and ranked PHY tuning iteration.
+ * picks the fastest one not in @skip_mask.  Used by variant selection at init
+ * time (skip_mask == 0, match_shape == NULL), ranked PHY tuning iteration
+ * (match_shape == NULL), and continuous-read counterpart lookup
+ * (match_shape == the read_cache op just selected).
  *
  * Return: the fastest eligible variant, or NULL when none remains.
  */
 static const struct spi_mem_op *
 spinand_op_find_best_variant(struct spinand_device *spinand,
 			     const struct spinand_op_variants *variants,
-			     enum spinand_bus_interface iface, u32 skip_mask)
+			     enum spinand_bus_interface iface, u32 skip_mask,
+			     const struct spi_mem_op *match_shape)
 {
 	struct nand_device *nand = spinand_to_nand(spinand);
 	const struct spi_mem_op *best_variant = NULL;
@@ -1602,6 +1651,10 @@ spinand_op_find_best_variant(struct spinand_device *spinand,
 		    spinand_op_is_odtr(&variants->ops[i]) != (iface == ODTR))
 			continue;
 
+		if (match_shape &&
+		    !spinand_op_shape_matches(&variants->ops[i], match_shape))
+			continue;
+
 		op = variants->ops[i];
 		nbytes = nanddev_per_page_oobsize(nand) +
 			 nanddev_page_size(nand);
@@ -1636,7 +1689,40 @@ spinand_select_op_variant(struct spinand_device *spinand,
 			  enum spinand_bus_interface iface,
 			  const struct spinand_op_variants *variants)
 {
-	return spinand_op_find_best_variant(spinand, variants, iface, 0);
+	return spinand_op_find_best_variant(spinand, variants, iface, 0, NULL);
+}
+
+/**
+ * spinand_find_cont_read_variant() - Find the continuous-read counterpart of
+ *				       a chosen read_cache variant.
+ * @spinand: SPI NAND device
+ * @read_op: the read_cache op that was just selected
+ * @iface:   bus interface @read_op belongs to (ODTR or SSDR)
+ *
+ * Devices that implement continuous read via a distinct op template (rather
+ * than a mode toggle around the existing read_cache op) need that template
+ * re-paired whenever a different read_cache variant is selected, since the
+ * two are not guaranteed to sit at the same index in their respective
+ * variant tables (some devices omit continuous-read counterparts for some
+ * read modes, shifting every later index out of alignment). Matching by
+ * read mode (see spinand_op_shape_matches()) instead of index is unaffected
+ * by such gaps.
+ *
+ * Return: the matching continuous-read op, or NULL if this device has no
+ *	   continuous-read variant table or no matching variant is eligible
+ *	   on this controller.
+ */
+static const struct spi_mem_op *
+spinand_find_cont_read_variant(struct spinand_device *spinand,
+			       const struct spi_mem_op *read_op,
+			       enum spinand_bus_interface iface)
+{
+	if (!spinand->all_cont_read_variants)
+		return NULL;
+
+	return spinand_op_find_best_variant(spinand,
+					    spinand->all_cont_read_variants,
+					    iface, 0, read_op);
 }
 
 /**
@@ -1741,6 +1827,11 @@ int spinand_match_and_init(struct spinand_device *spinand,
 			spinand->ssdr_op_templates.cont_read_cache = op;
 		}
 
+		/* Full variant lists, for ranked controller optimization */
+		spinand->all_read_variants = info->op_variants.read_cache;
+		spinand->all_cont_read_variants =
+			info->op_variants.cont_read_cache;
+
 		/* I/O variants selection with octo-spi DDR commands (optional) */
 
 		ret = spinand_init_odtr_instruction_set(spinand);
@@ -1808,9 +1899,32 @@ static int spinand_detect(struct spinand_device *spinand)
 	return 0;
 }
 
+/* Align the chip with the SSDR templates (QE bit, vendor configuration) */
+static int spinand_configure_ssdr(struct spinand_device *spinand)
+{
+	bool quad_enable = false;
+	int ret;
+
+	if (spinand->flags & SPINAND_HAS_QE_BIT) {
+		if (spinand->ssdr_op_templates.read_cache->data.buswidth == 4 ||
+		    spinand->ssdr_op_templates.write_cache->data.buswidth == 4 ||
+		    spinand->ssdr_op_templates.update_cache->data.buswidth == 4)
+			quad_enable = true;
+
+		ret = spinand_init_quad_enable(spinand, quad_enable);
+		if (ret)
+			return ret;
+	}
+
+	if (spinand->configure_chip)
+		return spinand->configure_chip(spinand, SSDR);
+
+	return 0;
+}
+
 static int spinand_configure_chip(struct spinand_device *spinand)
 {
-	bool odtr = false, quad_enable = false;
+	bool odtr = false;
 	int ret;
 
 	if (spinand->odtr_op_templates.read_cache &&
@@ -1838,24 +1952,7 @@ static int spinand_configure_chip(struct spinand_device *spinand)
 	}
 
 try_ssdr:
-	if (spinand->flags & SPINAND_HAS_QE_BIT) {
-		if (spinand->ssdr_op_templates.read_cache->data.buswidth == 4 ||
-		    spinand->ssdr_op_templates.write_cache->data.buswidth == 4 ||
-		    spinand->ssdr_op_templates.update_cache->data.buswidth == 4)
-			quad_enable = true;
-
-		ret = spinand_init_quad_enable(spinand, quad_enable);
-		if (ret)
-			return ret;
-	}
-
-	if (spinand->configure_chip) {
-		ret = spinand->configure_chip(spinand, SSDR);
-		if (ret)
-			return ret;
-	}
-
-	return 0;
+	return spinand_configure_ssdr(spinand);
 }
 
 static int spinand_init_flash(struct spinand_device *spinand)
@@ -1947,7 +2044,6 @@ static int spinand_mtd_suspend(struct mtd_info *mtd)
 
 static int spinand_init(struct spinand_device *spinand)
 {
-	struct device *dev = &spinand->spimem->spi->dev;
 	struct mtd_info *mtd = spinand_to_mtd(spinand);
 	struct nand_device *nand = mtd_to_nanddev(mtd);
 	int ret;
@@ -2044,14 +2140,6 @@ static int spinand_init(struct spinand_device *spinand)
 	mtd->ecc_step_size = nanddev_get_ecc_conf(nand)->step_size;
 	mtd->bitflip_threshold = DIV_ROUND_UP(mtd->ecc_strength * 3, 4);
 
-	ret = spinand_create_dirmaps(spinand);
-	if (ret) {
-		dev_err(dev,
-			"Failed to create direct mappings for read/write operations (err = %d)\n",
-			ret);
-		goto err_cleanup_ecc_engine;
-	}
-
 	return 0;
 
 err_cleanup_ecc_engine:
@@ -2080,6 +2168,277 @@ static void spinand_cleanup(struct spinand_device *spinand)
 	kfree(spinand->scratchbuf);
 }
 
+/* Align the chip with the @iface templates; ODTR requires configure_chip */
+static int spinand_configure_iface(struct spinand_device *spinand,
+				   enum spinand_bus_interface iface)
+{
+	if (iface == SSDR)
+		return spinand_configure_ssdr(spinand);
+
+	if (!spinand->configure_chip)
+		return -EOPNOTSUPP;
+
+	return spinand->configure_chip(spinand, ODTR);
+}
+
+/**
+ * spinand_pair_cont_read() - Pair cont_read_cache with a tuned read_cache op.
+ * @spinand:   SPI NAND device
+ * @templates: op template set holding @read_op
+ * @read_op:   the tuned read_cache op
+ * @iface:     bus interface of @templates
+ *
+ * Selects the continuous-read op of the same read mode as @read_op so both
+ * share the chip-side read setup and the tuned rate. Only applies to devices
+ * with a distinct cont_read_cache variant table; clears cont_read_possible
+ * when no counterpart exists, and never re-enables it.
+ */
+static void spinand_pair_cont_read(struct spinand_device *spinand,
+				   struct spinand_mem_ops *templates,
+				   const struct spi_mem_op *read_op,
+				   enum spinand_bus_interface iface)
+{
+	if (!spinand->all_cont_read_variants)
+		return;
+
+	templates->cont_read_cache =
+		spinand_find_cont_read_variant(spinand, read_op, iface);
+	if (!templates->cont_read_cache)
+		spinand->cont_read_possible = false;
+}
+
+/**
+ * spinand_try_ranked_variant() - Try controller optimization on variants in
+ *				  performance order.
+ * @spinand:    SPI NAND device
+ * @mem:        SPI memory device
+ * @iface:      bus interface to iterate (ODTR or SSDR)
+ * @tried_mask: bitmask of already-tried variant indices; updated on each try
+ *
+ * Iterates the full read variant list in descending performance order,
+ * skipping variants in @tried_mask, and calls execute_tuning on each until
+ * one succeeds. Ranked iteration finds the best available variant without
+ * re-trying already-attempted ones. Each candidate becomes the @iface
+ * read_cache template and the chip is configured for it before tuning, as
+ * the chip-side read setup (e.g. dummy cycles) follows that template. The
+ * datasheet rating is passed in, so variants rated below the post-config
+ * rate are skipped by spi_mem_execute_tuning(). A tuning error only skips
+ * that candidate, as the chip was reconfigured for it and the failure may
+ * be specific to it; -EOPNOTSUPP stops the search.
+ *
+ * On success, sets spinand->max_read_op and keeps the matching
+ * odtr_op_templates.read_cache or ssdr_op_templates.read_cache. For devices
+ * with a distinct cont_read_cache variant table (non-NULL
+ * all_cont_read_variants), re-pairs cont_read_cache by read mode and
+ * updates cont_read_possible. Mode-toggle devices
+ * (all_cont_read_variants == NULL) are unaffected. On failure, restores the
+ * original read_cache template and chip configuration.
+ *
+ * Return: 0 on success, -EOPNOTSUPP if the controller cannot tune at all,
+ *	   -ENOENT if no variant could be tuned.
+ */
+static int spinand_try_ranked_variant(struct spinand_device *spinand,
+				      struct spi_mem *mem,
+				      enum spinand_bus_interface iface,
+				      u32 *tried_mask)
+{
+	const struct spinand_op_variants *variants = spinand->all_read_variants;
+	struct spinand_mem_ops *templates = iface == ODTR ?
+		&spinand->odtr_op_templates : &spinand->ssdr_op_templates;
+	const struct spi_mem_op *orig = templates->read_cache;
+	const struct spi_mem_op *best;
+	int ret = -ENOENT;
+
+	while ((best = spinand_op_find_best_variant(spinand, variants, iface,
+						    *tried_mask, NULL))) {
+		*tried_mask |= BIT(best - variants->ops);
+
+		templates->read_cache = best;
+		if (spinand_configure_iface(spinand, iface))
+			continue;
+
+		spinand->max_read_op = *best;
+		spinand->max_write_op = *templates->write_cache;
+		ret = spi_mem_execute_tuning(mem, &spinand->max_read_op,
+					     &spinand->max_write_op);
+		if (ret == -EOPNOTSUPP)
+			break;
+		if (ret)
+			dev_dbg(&mem->spi->dev, "%s optimization failed: %d\n",
+				iface == ODTR ? "ODTR" : "SSDR", ret);
+		if (!ret && spinand->max_read_op.max_freq) {
+			spinand_pair_cont_read(spinand, templates, best, iface);
+			return 0;
+		}
+	}
+
+	templates->read_cache = orig;
+	if (spinand_configure_iface(spinand, iface))
+		dev_warn(&mem->spi->dev,
+			 "Failed to restore %s chip configuration\n",
+			 iface == ODTR ? "ODTR" : "SSDR");
+
+	return ret == -EOPNOTSUPP ? ret : -ENOENT;
+}
+
+/**
+ * spinand_reset_max_freq_ops() - Copy op templates and zero max_freq on both.
+ * @spinand:    SPI NAND device
+ * @templates:  op template set to copy from
+ *
+ * Restores the not-tuned state: a non-zero max_freq means
+ * controller-optimized; zero means each dirmap op keeps its own rated limit.
+ */
+static void spinand_reset_max_freq_ops(struct spinand_device *spinand,
+				       struct spinand_mem_ops *templates)
+{
+	spinand->max_read_op = *templates->read_cache;
+	spinand->max_read_op.max_freq = 0;
+	spinand->max_write_op = *templates->write_cache;
+	spinand->max_write_op.max_freq = 0;
+}
+
+/**
+ * spinand_optimize_controller() - Negotiate the optimal controller operating
+ *				   point for the SPI NAND device.
+ * @spinand:    SPI NAND device
+ * @mem:        SPI memory device
+ *
+ * Tries the pre-selected variant first.  If the controller signals that
+ * optimization is not applicable for that specific op, or the op is rated
+ * below the post-config rate, iterates all remaining variants of the current
+ * interface in performance order.  A tuning error on the pre-selected
+ * variant, which the chip is already configured for, leaves the device at
+ * its base rate without trying other variants.  For devices running in DTR
+ * mode, if all DTR variants fail the device is switched to SDR mode and SDR
+ * variants are tried.  On full failure the device falls back to the best
+ * available non-optimized mode.  Devices running in SDR mode only try SDR
+ * variants.
+ *
+ * Optimization failure is never fatal.
+ *
+ * Note: tried_mask is u32, supporting up to 32 variants total across both
+ * ODTR and SSDR. Flash devices with more than 32 read variants are not
+ * supported.
+ */
+static void spinand_optimize_controller(struct spinand_device *spinand,
+					struct spi_mem *mem)
+{
+	enum spinand_bus_interface iface = spinand->bus_iface;
+	u32 tried_mask;
+	int ret;
+
+	/* Skip entirely when no post-config target is configured. */
+	if (!mem->spi->post_config_max_speed_hz)
+		return;
+
+	/* Pass the datasheet ratings in; tuning returns the tuned rate or 0 */
+	spinand->max_read_op = *spinand->op_templates->read_cache;
+	spinand->max_write_op = *spinand->op_templates->write_cache;
+
+	ret = spi_mem_execute_tuning(mem, &spinand->max_read_op,
+				     &spinand->max_write_op);
+	if (ret && ret != -EOPNOTSUPP)
+		dev_dbg(&mem->spi->dev, "Controller optimization failed: %d\n",
+			ret);
+
+	/*
+	 * Any non-zero return or a set max_freq means we are done (error,
+	 * unsupported, or success). Fallback only for the op-specific "skip"
+	 * signal: ret == 0 with max_freq still 0.
+	 */
+	if (ret)
+		return;
+
+	if (spinand->max_read_op.max_freq) {
+		spinand_pair_cont_read(spinand, spinand->op_templates,
+				       spinand->op_templates->read_cache, iface);
+		return;
+	}
+
+	if (!spinand->all_read_variants)
+		return;
+
+	if (WARN_ON(spinand->all_read_variants->nops > 32))
+		return;
+
+	/* Mark the pre-selected variant as already tried. */
+	tried_mask = BIT(spinand->op_templates->read_cache -
+			 spinand->all_read_variants->ops);
+
+	dev_dbg(&mem->spi->dev,
+		"Optimization skipped for current op; searching for best variant\n");
+
+	/* Pass 1: try all remaining variants of the current interface. */
+	ret = spinand_try_ranked_variant(spinand, mem, iface, &tried_mask);
+	if (!ret)
+		return;
+
+	if (ret == -EOPNOTSUPP || iface == SSDR) {
+		spinand_reset_max_freq_ops(spinand, spinand->op_templates);
+		return;
+	}
+
+	/*
+	 * Pass 2: switch to SSDR and try all SSDR variants in performance
+	 * order. configure_chip is guaranteed non-NULL here: reaching ODTR
+	 * mode requires it.
+	 */
+	if (WARN_ON(!spinand->configure_chip))
+		goto use_odtr_fallback;
+
+	if (spinand_configure_ssdr(spinand)) {
+		/* Still in ODTR; re-sync the chip with the ODTR templates */
+		if (spinand->configure_chip(spinand, ODTR))
+			dev_warn(&mem->spi->dev,
+				 "Failed to re-sync ODTR chip configuration\n");
+		goto use_odtr_fallback;
+	}
+
+	spinand->op_templates = &spinand->ssdr_op_templates;
+	spinand->bus_iface = SSDR;
+
+	/*
+	 * Only ODTR variants were candidates in Pass 1; SSDR bits are clear.
+	 * Clear ODTR templates on success so spinand_configure_chip() on
+	 * resume does not re-enter ODTR with mismatched SSDR dirmaps.
+	 */
+	if (!spinand_try_ranked_variant(spinand, mem, SSDR, &tried_mask)) {
+		spinand->odtr_op_templates.read_cache = NULL;
+		spinand->odtr_op_templates.write_cache = NULL;
+		spinand->odtr_op_templates.update_cache = NULL;
+		return;
+	}
+
+	/*
+	 * All attempts exhausted.  Revert to ODTR for non-optimized DTR
+	 * operation.  If revert fails, stay in SSDR — a mode mismatch
+	 * (ODTR op templates on SSDR-mode device) would corrupt data — and
+	 * re-sync the chip with the SSDR templates.  Clear ODTR templates in
+	 * that case to prevent resume from re-entering ODTR with mismatched
+	 * SSDR dirmaps.
+	 */
+	if (spinand->configure_chip(spinand, ODTR)) {
+		dev_warn(&mem->spi->dev,
+			 "Failed to revert to ODTR, staying in SSDR\n");
+		spinand->odtr_op_templates.read_cache = NULL;
+		spinand->odtr_op_templates.write_cache = NULL;
+		spinand->odtr_op_templates.update_cache = NULL;
+		if (spinand_configure_ssdr(spinand))
+			dev_warn(&mem->spi->dev,
+				 "Failed to re-sync SSDR chip configuration\n");
+		spinand_reset_max_freq_ops(spinand, &spinand->ssdr_op_templates);
+		spinand_pair_cont_read(spinand, &spinand->ssdr_op_templates,
+				       spinand->ssdr_op_templates.read_cache, SSDR);
+		return;
+	}
+
+use_odtr_fallback:
+	spinand->op_templates = &spinand->odtr_op_templates;
+	spinand->bus_iface = ODTR;
+	spinand_reset_max_freq_ops(spinand, &spinand->odtr_op_templates);
+}
+
 static int spinand_probe(struct spi_mem *mem)
 {
 	struct spinand_device *spinand;
@@ -2101,6 +2460,20 @@ static int spinand_probe(struct spi_mem *mem)
 	if (ret)
 		return ret;
 
+	/*
+	 * Negotiate the best controller operating point before creating dirmaps
+	 * so the validated frequency is available at dirmap construction time.
+	 */
+	spinand_optimize_controller(spinand, mem);
+
+	ret = spinand_create_dirmaps(spinand);
+	if (ret) {
+		dev_err(&mem->spi->dev,
+			"Failed to create direct mappings for read/write operations (err = %d)\n",
+			ret);
+		goto err_spinand_cleanup;
+	}
+
 	ret = mtd_device_register(mtd, NULL, 0);
 	if (ret)
 		goto err_spinand_cleanup;
diff --git a/include/linux/mtd/spinand.h b/include/linux/mtd/spinand.h
index 654a331f79b0..5f72c05b6684 100644
--- a/include/linux/mtd/spinand.h
+++ b/include/linux/mtd/spinand.h
@@ -861,6 +861,14 @@ struct spinand_mem_ops {
  * @odtr_op_templates: Templates for all octal DTR SPI mem operations
  * @op_templates: Templates for all SPI mem operations
  * @bus_iface: Current bus interface
+ * @all_read_variants: Full read variant list (ODTR and SSDR ops together).
+ *		       Used for ranked controller-optimization fallback
+ * @all_cont_read_variants: Continuous-read counterpart of
+ *			    @all_read_variants, if any
+ * @max_read_op: Persistent read op template updated by execute_tuning with
+ *		 the validated operating speed (zero when not tuned)
+ * @max_write_op: Persistent write op template updated by execute_tuning with
+ *		  the validated operating speed (zero when not tuned)
  * @select_target: select a specific target/die. Usually called before sending
  *		   a command addressing a page or an eraseblock embedded in
  *		   this die. Only required if your chip exposes several dies
@@ -903,8 +911,14 @@ struct spinand_device {
 	struct spinand_mem_ops *op_templates;
 	enum spinand_bus_interface bus_iface;
 
+	const struct spinand_op_variants *all_read_variants;
+	const struct spinand_op_variants *all_cont_read_variants;
+
 	struct spinand_dirmap *dirmaps;
 
+	struct spi_mem_op max_read_op;
+	struct spi_mem_op max_write_op;
+
 	int (*select_target)(struct spinand_device *spinand,
 			     unsigned int target);
 	unsigned int cur_target;
-- 
2.34.1

