Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691187;
	b=yL8fvhN/wgiXeMPwnJ8HQzrNKpyCKENbqKA4tXvynkprFvzj+lxyS/UV5eE9Z+dlcCZQ
	 Cpx3gXGQX7rD6T732ucYETIXliZEIXWU8H1hW+yTKeCigH+SDE/apblms45gMAmnCGnOZ
	 MbOUvhC+CelQGYLtcNKEoFspF1eFN28kjOk6SPeNgL6G897qkp86Ykkd3zzdNtK9ZLZ/b
	 IJvj43+F5j64ZBkqp9u+KIaLj/mLmWxM3BGKGu7Rey9J0pABGXG4ngrOxHhzgpWVXBCf+
	 bGqsSY4HRuCGYGXtIWZp1iUjVeaOt4MN3D5XCrpKwBih+oKK2dDQDX6kTIgF5ikpsZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691187;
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
	bh=zkUbJBtfuHjBMFv+VF0njvHuCTqIeycQZ1An4yo/31A=;
	b=wMKPPhIKuOnbeB1gulN+xYdV+svihYE7/u762VYh/x84VkmpnAxBA+6YDLZ0mDfAmLCt
	 ZJVtIcEbOQG7dNouspuKhtX/NRiHTRcxi4J5Y5uLf6JIjaO95NbQFNyDEHyVIbooZvGO6
	 sDb4pyGwYtlhK18GbvKMuJZv/Qj7SMa7NF5ZfEC6M0lTFwchPEFtxeBTrTtG3u+Eu86TT
	 tgX3r16DX8hia7LoWNze2TArI9Tv2sNd6TY9ybHARmELh3gUZZaGuwF/21SCOwgIC9WVO
	 C0QVAwVRw8Q3zWAW0udhABpIJOT/Vrc+aVJZU9Pp6uYZR+Rm8BAeXQ+wgIyTJY41ohw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Lj+TA9Bh;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=BIm2Z0lQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B01606A31F;
	Thu, 31 Dec 2026 04:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B01606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Lj+TA9Bh;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=BIm2Z0lQ
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BV3aGv11150816;
	Wed, 30 Dec 2026 22:26:06 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=zkUbJBtfuHjBMFv+VF0njvHuCTqIeycQZ1An4yo/3
	1A=; b=Lj+TA9BhE0gaLk2e9K6qRJi2zuKtwd1vdL1S57nTcZfT4ap/WUeGqJTdm
	AZx6Wig6Ya3PWthFJ8BUlGM21sZGWOoV95RRQqCDr5O0IvFAZ9ULkGW+xyTL7EIN
	zY8tGObXWR72rAVYrGKscXNjSXM/z+g+T89VQx1lRCwiPRqy0nJRBz2QQeswK4wJ
	2WmDpu0kYr9LSfdaPK8WxwxkpwCnL4ST0vyf3zCp+ZNlKvuVp7/P62kaeiTXDEdU
	lSWsGWPg7wHEO5ibo8A4EQG5+RWqtI/WtZg+AjV4LM3I6yG6/Qh7nVzs+rCaZhmq
	3TbzlwkHFAnuX8wqIabGKmow2jYmw==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013025.outbound.protection.outlook.com [40.93.201.25])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jwf9q05hp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:26:06 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mrZqRMhcNpoxSFUNZiJ44U0oiNQOboeq3UXv2hIdVSooANnGaYiUbTwCUA9jmdvpGDfEqR0OX4l6FXH6/Re55tK3mGEWSR/zUTRipWV5epKZbFmzAH53IhNsr9886Kx2uMYEF9DyJa4U4i4XrxPToD44bxWU4e2wMK18pTDiIQ2csSknk1s55wAmaNNvZKXwQO6TOc0Yzmv/dntLKpaKBezz764DbPOCqtOikNGasQvInvb3Y6mLgyUvYYNh0PFDbwOUF1cN5OgwEY0HMLFNdng5Ihnh+IxuqU4j4aQVr0o/kCqyYBZU1hDSRumrZGt4/ZrC074T303SpZsx0jrMDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zkUbJBtfuHjBMFv+VF0njvHuCTqIeycQZ1An4yo/31A=;
 b=QvEN7/NfPXfFFnvBM8HPyNjablhl9os7DQ5FQi5o2g4ROsAI1Q0L9zOuBP7BlG5jVUiIDjtJuBsa0dgLpyxuMgMVtIrfgS2YhiWCPwyrFubZMPkiP9rs1VkzzVr/22shhw0LQK5xtw8G6DCcRPFjysRkZwcXQYmEP+x8o8MNfzQOR2oG82NgsDLAEvzCd+Rv5gEZuXOCkiDJuVBRrapAQWBfu5mmJeyVPJkrg+9EzhAxPEOB4N7qNWEMbbB7LUqjamxFXogNpi2mwhcXlFCNoXWAG6Qdu1fh7TgOXuTBzUOV2E148h6F45Hw2MVxvN5EWqefNdBHgGgBt05iUQy/Gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zkUbJBtfuHjBMFv+VF0njvHuCTqIeycQZ1An4yo/31A=;
 b=BIm2Z0lQUFskHW0gO7TdXkmZnQC1dyAgaZdzeTn1MmjGWOFXvC3gF0NThN7L/tqDFWLcrPwHFpgr6sx1qYhLLmLXtY8eA709iRAFqkGdgksSWykIYPX9Io6+CDXRgHF/Uf0w9xX4R490vq70m7gIPrNjgMrinPouYgmNzVxCkYg=
Received: from PH8PR22CA0022.namprd22.prod.outlook.com (2603:10b6:510:2d1::17)
 by IA1PR10MB7141.namprd10.prod.outlook.com (2603:10b6:208:3fd::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 04:26:02 +0000
Received: from CY8PEPF0000005D.namprd21.prod.outlook.com
 (2603:10b6:510:2d1:cafe::45) by PH8PR22CA0022.outlook.office365.com
 (2603:10b6:510:2d1::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 04:26:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CY8PEPF0000005D.mail.protection.outlook.com (10.167.247.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Thu, 31 Dec 2026 04:25:59 +0000
Received: from DFLE201.ent.ti.com (10.64.6.59) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:25:21 -0600
Received: from DFLE208.ent.ti.com (10.64.6.66) by DFLE201.ent.ti.com
 (10.64.6.59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:25:21 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 22:25:21 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV4NnCb3872643;
	Wed, 30 Dec 2026 22:25:15 -0600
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
Subject: [PATCH v13 14/19] spi: cadence-quadspi: reprogram PHY DLL on runtime resume
Date: Thu, 31 Dec 2026 09:53:39 +0530
Message-ID: <20261231042344.2052320-15-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005D:EE_|IA1PR10MB7141:EE_
X-MS-Office365-Filtering-Correlation-Id: dc3a4148-5ec7-4802-92c8-08df66f62c27
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|261223233116899003|36860700016|23010399003|1800799024|56012099006|921020|22082099003|18002099003|261028144727099003|261021123027099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261009221227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	U1cTmnWjfRtijq0TiwnRIoOq1F/6TpYhoMfSLa+OCDduHLDY4Thaqm9k2cBBsyDTxTjSExsI7WVCQ67CXnb0M8R/+3SvkkcIZfro0nvjia4/qbdDXzQWopvX3FX24sQRK5SbCVbDKX6Yz3jwGF+SyI0r+tg0Cs3Ox2/Fi7hUk3+6YIU0pfq2ds8uw2CHtjLE7/bMRLpWi5RivejTy4nuuRD6/r7LuvOHFj7phCgYzJK7mIyLwEr9sLtYm9o4ojCbGUkr2oChnpwBlQRN9nsD36scVNlQmPsXErlENNpedNrQrTOS9FepUupMQLiDNXOzexRUJ5fFDo+iWoejRfKHl0t8UkeGr3bOZbHfhkN2il4Sc/imc13v5m6BM8sD3oNhx6lUdjtzXBPLpq/vShc/a5isiOt1uD9ZQBDRqHBn2CADVCZpDQSJ8HY0/apsdhkCY0lqJQxC34SiPr9zvFotC0HzlEngbkDJAJjTdS7A+qXg6ti9qPvFW4O7KxBveS4v+eb9cpMGiNXDFVL3H1sm6HTnHK0gYAjNV2fnTTufTfKkQ6wudLZdMnTRDj0krFQimTrzAQ7uyE6R/G2M0a5CGUcy1SswyKCYePSEeg1g5WUikQ/3oUzkh2l0AtWdqVog8x6IBahxhA4qJTw9fbr3GB5IGHE1hT+crt6mhYtg1eOYui3byFuQDEzNVrak4DkZyrOF0ZTWHb0PxE75ft8MUuSzK/Gpb4xOVjUFtPosMKOd4L/aUgh3uOGFDqbWz5Fh
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(261223233116899003)(36860700016)(23010399003)(1800799024)(56012099006)(921020)(22082099003)(18002099003)(261028144727099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261009221227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	A7/jQ7SEaoTrmoKZcnO9lyNoypnBlhzRBqRb6TJPNEOUttosxinzOYOi6nSzM122ZVy4V6kLWSRrzv+t5OKQMOxKfKyAj8OttiuO2W2WmWTtbXaM3S9xBnw2fdiA3W9P4WCjQATAwjGf1s60RoI/I38Uaph383BT5Um1ehcdOKHEIC5p/c3sAhMEj7Yx5NMzWofd1JlxKfUXwaHW7Atw/KV+nKsmKXPdYaEd0uT50ewWsXcMo2YdVwRHhOODtgpjTaEtyVnhFNrmCXzuJ83Ign3et74iy3N2PNdO8My7sVTKBjIoQbCjuJDOy2Bc0uNYbL4KfRpObLduuWUSOygvqe5zGvvk1LBAV4GWIobcdbbbN+vj5uOl17LrE351um6esOC2c9ivcHpFXpGCR+hUbREbfZhcq3A280Fa0dzAQkO24j441EW/e+Yx2hLxRq9+
X-Exchange-RoutingPolicyChecked:
	P0fGV1xIlLbxQAsmBHZXLnnDq+cSP3Miro4DjFUIC2/vsd6N5aOiPNuFgIexWzpUfKwS8+Wdzh2u1Xw+s/1HqHz5g4RRa+vkuoaB6xLo7bF/rzOVgWe2NPn87CL2wRcHXWTgijWmwl2NtDOFgDSaYIx1IjV7EEC7PjECF+0GLKZw74cLrBQ1Dyio9B6pstXyfL1j0XdU3V5zda3FudHyk3HMV1ODkEv+fuDhY/r8Qe4Rmrj5czyzCqpASryIJh58G0AmAJm6B4tIsn76NoUu4kr2epgFaJI4xHynDZr004WKvkRskoSb2GLP3znNQOZapvend86MIGIQ5eP/Bf/ImQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:25:59.7833
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dc3a4148-5ec7-4802-92c8-08df66f62c27
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY8PEPF0000005D.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB7141
X-Authority-Analysis: v=2.4 cv=EpxHPicA c=1 sm=1 tr=0 ts=6b35d95e cx=c_pps
 a=7LdyZ4/2TJtu80KvlWUjDA==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=sozttTNsAAAA:8 a=Ve31CnJ2xa6VVq7DQCAA:9
X-Proofpoint-ORIG-GUID: OZjHhCCxyV0tGe5PqMkpAmIoXieW0oOj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX8gr+cvYVqKrG
 IuHsbDt/GoKm5nz//RJRvR3vK3+0F8I2qhU/wiUL/fiozpAmVIT0Cm10YSf+ol5Xwt9bkWNKZ5w
 Z2FOyLhYtpWarFcHdJ7H+fPeS5+Iu5k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX3CCozrytTqC4
 7MytsPlI2NDRwgV7Sn+eSIXG69yMR1AKGXxuBUp68AUzP6ls0jHAdGCTsqk05Abk8dJhPFYLxbW
 r+C1Ivlo4bV5z44xoQGuWT7cBSLk7MgJ1AcT5XYlZphMt2HbGBq7t0ATfu0fHatu9dBLigipBUr
 qyIYZPihdH1dzIq3MDpxChGtjY2Zh8DUsA27dEowg0FVXF2yiiH+pt/c5tP6lmbMrOe59BMQ6iN
 mWOdtoaW1u1XFBs9DO6orc/kPLGtb1n3R6of9peJL4x3Usup8II5nTJruAwGjsttjLh1lMYVFTC
 gJaupXM4qSO1Sm4h++7ssR8JcpMyJy8+08wE3Mtdy1D4qEibf2I1hydgCfyxg7s85irhdc8/oMd
 QWZEBPewyKA4O9POOMeyl6888aOhE7wodKFxvoay68X/oLOKjZHF7yk0aP015y/MgY3o2r0/Bv5
 dvUNApb2qpoFgFLRNYw==
X-Proofpoint-GUID: OZjHhCCxyV0tGe5PqMkpAmIoXieW0oOj
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310017

The PHY DLL loses its programmed delay values and lock when the OSPI
controller is power-gated during runtime suspend. On resume,
cqspi_controller_init() reinitialises the controller but does not touch
the PHY DLL registers, leaving the DLL unlocked. Any subsequent PHY read
or write would then resync the DLL in cqspi_phy_reprogram_dll() with
CQSPI_REG_PHY_DLL_MASTER -- a prerequisite for cqspi_resync_dll() to
succeed -- still at its reset value, as it is never reprogrammed after
the power cycle.

CQSPI_REG_PHY_DLL_MASTER and CQSPI_REG_PHY_CONFIG are global, not
per-CS, so restore the DLL master and resync once per resume, using the
delay taps of the first tuned chip-select. The resync records the
controller-wide DLL lock state, which cqspi_phy_reprogram_dll() checks
together with each chip-select's own taps, so other chip-selects' taps
are reprogrammed the next time they use the PHY. If the resync fails,
disable PHY tuning for every tuned chip-select, since the failure is in
the shared DLL rather than in any one flash's calibration.

Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi-cadence-quadspi.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index 4e5f192a2337..eedf47a4c7ba 100644
--- a/drivers/spi/spi-cadence-quadspi.c
+++ b/drivers/spi/spi-cadence-quadspi.c
@@ -4131,7 +4131,7 @@ static void cqspi_shutdown(struct platform_device *pdev)
 static int cqspi_runtime_resume(struct device *dev)
 {
 	struct cqspi_st *cqspi = dev_get_drvdata(dev);
-	int ret;
+	int cs, ret;
 
 	ret = clk_bulk_prepare_enable(CLK_QSPI_NUM, cqspi->clks);
 	if (ret)
@@ -4144,6 +4144,26 @@ static int cqspi_runtime_resume(struct device *dev)
 
 	cqspi->current_cs = -1;
 	cqspi->sclk = 0;
+	cqspi->dll_locked = false;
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
+	ret = cqspi_resync_dll(cqspi, cqspi->f_pdata[cs].phy_setting.rx,
+			       cqspi->f_pdata[cs].phy_setting.tx);
+	if (!ret)
+		return 0;
+
+	dev_warn(dev, "PHY DLL resync failed on resume: %d, disabling PHY\n", ret);
+	for (; cs < CQSPI_MAX_CHIPSELECT; cs++)
+		cqspi->f_pdata[cs].use_tuned_phy = false;
+
 	return 0;
 }
 
-- 
2.34.1

