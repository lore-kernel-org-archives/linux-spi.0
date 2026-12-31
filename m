Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691170;
	b=naDv79YzcJR/EVcYbUjJ+sJ5uhBJS/Uxkx3YrxFZk5/Cy5x8adUt5e9vfenqJ8aunG0m
	 fZnNne5AY6uYvXQXrY3Gr0CrMVn6fbpv4SY5DCEEVB57iIL+3DCgghkI+G6gmvrlj3cDN
	 w4nxH0f2+6tXU41SMQvhd0NeDwSPiEwtXfJvYXP6aqu6964ioGpNiDHglTsoW5uiXBYv3
	 EOGlS2sHyWQFfAtTGiyopx76tPRXQEDatFVgrQe4PALPf4yywYtHxvhCfVvpa3gCOIIej
	 DpdVLbbMZPlyO5UgUgNb43jDn2khWGYPM4DBrADrr6C0RjWst71tUBXV9rSxP2teUZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691170;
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
	bh=XdNdhzb3Xq9A4U0ESXK6AJbZYpGUXbarl8sj7pUP6Vc=;
	b=zf07TMVWHFDKXULJxb8p5Wl8eB4Xn0JJCplPh8MLlCs/oIQNgJE9F4rNoIgrEezeGTdf
	 IdXInpRM6VUWaR0BJ7PpMYRx1fhaiBM8J4BNnUn/qF9BAEO6ggKW+JR8z9uTpSt9BCeLK
	 EhGRNokL+sNbvi1S7WHD2q8ERw19ITIO7951vqPOnkS797VgiPvZA2/DLeh6RGhAK8Jog
	 mwY3Aas+8iCUziAp5RsLbzbq4hZh5wgJZhcf/Ic2ZD73k1KPj4kq9cN6ae8zBJ4BgY0gz
	 4QNLnHZHo/7mou7Q8K9KG4zHytPoChm6DN4KVdFZ4hpnv6N9AJlosU/2aKbZKGQ0m3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="aB/Ft0IN";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Kf5gJoiw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 551C3606A68D;
	Thu, 31 Dec 2026 04:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 551C3606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=aB/Ft0IN;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Kf5gJoiw
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUJjgha242671;
	Wed, 30 Dec 2026 22:25:49 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=XdNdhzb3Xq9A4U0ESXK6AJbZYpGUXbarl8sj7pUP6
	Vc=; b=aB/Ft0INhzpWV/ixmrfDZTweNO4qQe/ZqFIaYrx7l8MF/vq3zBT+24SDm
	AFSLGx2T9nvNRDDTFPY/tCfGz5xgXXvsKV6fnninLpG0U9508SkVR81PiFVB9LXV
	f5+HDm+O9VGC2RyEH1JLy8I6VDz8jBnxTFPKFK0RNTXnQicr/VXqKKN/4vX/iV1l
	rg8SXM2Q8AvaVJHAofN8ntEFITvJdkHuJ8BZ4Rn1vNRpDIUNiIGQv0CYyxYUgPHF
	3o1GcIhJ4CDKjXm+xR39PBw9jQAr4RuoGa7nwQHzChQe/cH9t5b09LQTVc1Tu3xZ
	4W+0ObGJeqMIg358+3W4dPjK0zKcA==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012010.outbound.protection.outlook.com [52.101.48.10])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jw1je3fxp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:25:48 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O8TYEdKa87CZsQ+Qq2Fs9F+SbRq8T9ce3u4JEQNhHauPpAQLdF1+3ZuoyEGMKshsXLAdV4IkdD4oxbgAWdxHzQvbO1IrpAy+mHwe2/Hq3m/Es5eDcFMwk9+ekQJ0lXJZk4BuCLVGjuV4TLNb9L1JGFv/uCBpr3eAnKW49Q0vwRPGuDFo6aVuCTCH1jQiRfhq0X3NMsCPDqVTsjvPzh9myGgTTaiaB6iuqbaRIL58NXeGwYXOZwHA9wS2yZvCuE9g+ACXnwvL3E+BJEMl/SXkxswGS2rEC0Lr15LPqZzICrg0u1zMvHKEeX6/6njuWxzSSdni4MFwzr6Fz3PGcNIeJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XdNdhzb3Xq9A4U0ESXK6AJbZYpGUXbarl8sj7pUP6Vc=;
 b=lY6QvmzcjLcgCAq3XQHd045OHuNPtCTjjAt11IUfq22Ro22gvjrukK4hiDqRBIRwZIvcJ82XAJEsEMkWalybTO5X+WQX8RTe9Z4F7rvnGIFKf/OYWm51d8032fQ52GaC3z/oWKBYtQju7GJQiUWfVrBjQjR73TyRtUYHeIjV+LF/Q6aFVPTQ1EGZz04sVzj2/8+DLpnChictrqBts8WGTR+z8YxdF0fRrEUp9zpgmzltQBb3HHiTSnmwj96kMFlYWkt32iymVg+CiqX4RhPYC9kq6iCU1BNHqAd2/U0qBdiuWQLq6jingysqGS4cb4FThxpA/PxOzFIRq9vnxCtXCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XdNdhzb3Xq9A4U0ESXK6AJbZYpGUXbarl8sj7pUP6Vc=;
 b=Kf5gJoiwaHKH88QFq0jKfyPNm4M5Vv9ajSzuMTmAmN3mDR8bKQIQDZPlca18yvAwyNX/g1RTdLt4Ux7tP7yC7sbP/8gsJOnXMNIredhfDiP6b+k/SWYu+QTVCEU6o7pv6MRtITxY/sE7M30uER0wFaPF2HnuSVlTUAcaPGlJ3Ww=
Received: from CH0PR03CA0008.namprd03.prod.outlook.com (2603:10b6:610:b0::13)
 by SA2PR10MB4665.namprd10.prod.outlook.com (2603:10b6:806:fb::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 04:25:43 +0000
Received: from CH2PEPF000166C1.namprd04.prod.outlook.com
 (2603:10b6:610:b0:cafe::9) by CH0PR03CA0008.outlook.office365.com
 (2603:10b6:610:b0::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 04:25:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CH2PEPF000166C1.mail.protection.outlook.com (10.167.252.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Thu, 31 Dec 2026 04:25:43 +0000
Received: from DLEE205.ent.ti.com (157.170.170.85) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:25:33 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:25:33 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 22:25:33 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV4NnCd3872643;
	Wed, 30 Dec 2026 22:25:28 -0600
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
Subject: [PATCH v13 16/19] mtd: spinand: negotiate optimal controller operating point before dirmap creation
Date: Thu, 31 Dec 2026 09:53:41 +0530
Message-ID: <20261231042344.2052320-17-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C1:EE_|SA2PR10MB4665:EE_
X-MS-Office365-Filtering-Correlation-Id: b5f8f20a-503e-4f8c-7c5c-08df66f6229b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|82310400026|36860700016|376014|7416014|23010399003|1800799024|5023799004|56012099006|6133799003|3023799007|921020|22082099003|18002099003|261026140227099003|261028144727099003|261009223027099003|261021121427099003|261022105027099003|261022075727099003|261021123027099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	FO/OWZ7zPplxSabHNQ3YYPoHpt4n/7wJmrF6JPbwLNumw3cFI+ohKk+IWjK7Lant3GPe9VZEhmsjmFGLB0KRgpVFmujUDok/ecCEJwsFoNrjypPga94zzLsOjmuEe9SHKpOBeT+PN2K3lESrb4+dCukIZxPZLcjYpuzonPFu4lnpXGkj7Aj0UC7XofQmS53AW8P6JCI8LMfDaKBC3hRiwtE9KUV6U8pjYZwofaGvg7LRlf1qHtZnoI7mxBvl+KFs4oSRCVZ+lqlUC1mwK+kbTfduJNTbkOfISIzMZr5Hy+7IOGBMGTM4+sSr6ZgEijMIfvJolCdJ73Y5yh7jqi4LOHKDnJyOf4EU0qx5MK6izP1bVq/U1G0OSRYqd9XRjoJJEhaIUX/Ur1F1qXljDg9f9KKj9xzvcZ18c/IuKLBRHs1zUs3/fV5UjqAjZgKQIxzrEqkQtoMUNR2bxZLI+7S+UajY9Hmcy0CnOnHTNiCndxduKf/0u5cRND8iclL3306TQ7BM6VklZTmlhAgOFD+nhq4LIEyJxV9PL29V0BGy+BxDHk5oX0PZBmTQEoL7ADixleQ3TZtoYR8Ln+3dI3yx460rmzfpulVfKPdqVy2iuG4EGRqdEns28xzLAEZ9z2UDRwzv8l71f58ZBWRFCxnIaqJW8ScFCPxvhYDtlTR984Z3AO3eIrorI1oUBRQY/DXcV3FymvGLwiq+DGAh3VyBAynFl5DrdqI4CCsyAhK6xoDmFSSUWl6N6tAJjvLyowgh
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(82310400026)(36860700016)(376014)(7416014)(23010399003)(1800799024)(5023799004)(56012099006)(6133799003)(3023799007)(921020)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021123027099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Fg2dMnbE8Teh8AdgbFJ5e19MSGHs/Sqe0IXVPdAuF+ffm9wJTXTb+db87JiluQ0k0g3hTGsjj2RoUp/+7hX9QfEmcI41lwiQ64ufRx4RGS0suTYeLN4Y2xV7XdP2SYHBOnLWMuC5JgnV4/HH/Cxc1z1m3ICqV+EHXm5tOGHcLR25ooCeqaR4bTMHDGa1dCBkCkC1X3fmNmHOfLT/aWgQ8BlBGrsFXztWm07B4t+DXZDeF+RGSo9gPUE7xxDkH/OyKsWGedrqnNouGFm4262K7X1WtW9mCDq6TfzE/naTfxoSxs1V3tHVr85IaDpMQaWxjQ6jb1HLXN2osN5lx1v1sfNg6pTA8NN3xV4rwqUVrsmiwDFXWh5P4F+MJPlv55wn613IQ05pR5kfklZZieZ0bYnUbcVB2lbe2LFoivIw7KN+JQsgBpjwM77K7RB72GvW
X-Exchange-RoutingPolicyChecked:
	geqo0yLqDRQ7o7eXMnf2dlXx8j9AT2nE2j/BVyirGq3sofF1Y4QBtkcuEM/A2ZdhH9uerVQe1OQE/ajku2fkmZC/4NgZLtQG6F+hkfIsuTwByHZzumxD7c4wESKjuI3/EBTVVbxH9ZNIRHSLmfaH6+NS6o+RmKBEenHO8yWR6ns3Sx+M9JUafPM/LdQv2zxGdE/Naq9kLYwVylQvlMcfIWekzRW9uOzDnZzz/2E1BIDXs7Qo+HQFQEtmuapJe5PdY19BYtj6Nq3S8ulFad5bSUu3uPsFrOOl6EsZabwiOkipYlQXXZD7Wg3vuX3O4ckdOfm2nsNxkClX4GtczIuf0g==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:25:43.7634
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b5f8f20a-503e-4f8c-7c5c-08df66f6229b
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166C1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4665
X-Proofpoint-ORIG-GUID: w-3CpfNfmkXJ4-fMW5uzJK5aR_8AYk2-
X-Proofpoint-GUID: w-3CpfNfmkXJ4-fMW5uzJK5aR_8AYk2-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX6sjrLyfDm/p+
 FHrI9dxnjkbUJ04BEy1xBPwZMiNRqHdszEUjr5yBYVu2Q/dNy0daOsVMkdAOo5TMO7iY5jDIsnG
 8LCLtxWPkd+ytUtx+XKMqavgbikMBLc=
X-Authority-Analysis: v=2.4 cv=VeVir1p9 c=1 sm=1 tr=0 ts=6b35d94d cx=c_pps
 a=vtur6dA+JiXx+GD1nKNobw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=SqcLG5m0-8qNVNhxdL0A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfXyBye+w6ykkzt
 5O661rqmpsmLiB/U6Thzk2PsgOY76DB20fjQC3HiHOfzlOj3I49VN8cG+TW2z+QLhITv0P43xYX
 4ZLK5xnaHviu60Q08OcInNRPM6IJuGcrc3Y2UIzLD8sEertfG+S21yNn7m7kQDdF2OrD/z9AmEV
 oBnf/OKyUqV0C1cP085K4uEuWKpN86+Ue/MglEuD9dTGQ/bgWsF+Og/6P8/xCpT6VzDKChRmhRt
 +ib9cwyhamIafOupVJelBT/02fPEbH1OvyYoFFkNey6s6qWjJeT/VqRhD9H1cG13Iv3SyvoAnPn
 hcFuoDdM2kjhocwspsOMXdgotJmKDH+Z6/Uhu4aWpbxjKwLUb9XbjyL4JvYOLIoJpCEczC73ZZa
 Cp+99rtxeMCnTM+aV+Dn51c5+RltLcbVz8fzYM2v6ZVq0LQQCiXZ+F+H6UPzywvyEmsaBbEiCMH
 UKwuCr2bhEfj9nBMIKA==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310017

Controller tuning must complete before dirmap creation so the validated
max_freq is embedded into the dirmap op templates from the start; a
dirmap built at the base rate cannot be updated later.

Add spinand_optimize_controller() which calls spi_mem_execute_tuning()
on the pre-selected op variant. If the controller returns a per-op skip
signal (ret == 0, max_freq still 0), spinand_try_ranked_variant()
iterates all remaining variants of the current interface in descending
performance order, falling back from ODTR to SSDR if all ODTR attempts
fail. Tuning failure is never fatal: a tuning error on the pre-selected
variant leaves the device at the base rate, while an error on a ranked
candidate only skips that candidate. A failure to bring the chip back
in line with the op templates in use does fail the probe, as a chip
configuration failure in spinand_init_flash() does, since the dirmaps
would otherwise use a read setup, such as dummy cycles, that the chip
is not configured for. This covers restoring the pre-selected variant
after the candidates of its interface fail, and re-syncing the chip
after a failed switch to SSDR or a failed revert to ODTR.

When SSDR is permanently selected, clear odtr_op_templates to prevent
spinand_configure_chip() on resume from re-entering ODTR mode with
dirmaps built for SSDR, which would corrupt data.

For devices with a distinct cont_read op table, re-pair cont_read_cache
with the selected read_cache variant by datasheet read mode (opcode,
buswidth, DTR-ness and rated max_freq), including when the device is
left in SSDR after a failed revert to ODTR, and re-evaluate
cont_read_possible for the new pair with the rules
spinand_cont_read_init() applies, now shared through
spinand_cont_read_supported(). Mode-toggle devices are unaffected.

The chip is reconfigured for each candidate before tuning, as vendor
setup such as dummy cycles follows the read_cache template, and restored
if none tunes. The SSDR part of spinand_configure_chip() is factored out
into spinand_configure_ssdr() for this and for the switch to SSDR. A
candidate is only tried, and the chip only reconfigured for it, if it is
rated for the post-config rate and, tuned, reads a page faster than the
pre-selected variant does untuned; the switch to SSDR is skipped when no
SSDR variant can. Datasheet ratings are still passed in to
spi_mem_execute_tuning(). Each tuning attempt is preceded by WRITE
ENABLE, as the controller may load its pattern with a program load.

Move spinand_create_dirmaps() from spinand_init() to spinand_probe() so
spinand_optimize_controller() can run first.

Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/mtd/nand/spi/core.c | 602 +++++++++++++++++++++++++++++++++---
 include/linux/mtd/spinand.h |  14 +
 2 files changed, 567 insertions(+), 49 deletions(-)

diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index ebd34903f7f8..8cedb87dfdac 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -977,13 +977,28 @@ static int spinand_mtd_continuous_page_read(struct mtd_info *mtd, loff_t from,
 	return ret;
 }
 
-static void spinand_cont_read_init(struct spinand_device *spinand)
+static bool spinand_cont_read_supported(struct spinand_device *spinand)
 {
 	struct nand_device *nand = spinand_to_nand(spinand);
 	enum nand_ecc_engine_type engine_type = nand->ecc.ctx.conf.engine_type;
 	struct spi_controller *ctlr = spinand->spimem->spi->controller;
 
-	/* OOBs cannot be retrieved so external/on-host ECC engine won't work */
+	/*
+	 * OOBs cannot be retrieved so external/on-host ECC engine won't work.
+	 * Chips needing dedicated continuous read operations can only use
+	 * continuous reads if such an operation was selected for the bus
+	 * interface in use.
+	 */
+	return spinand->set_cont_read &&
+	       (engine_type == NAND_ECC_ENGINE_TYPE_ON_DIE ||
+		engine_type == NAND_ECC_ENGINE_TYPE_NONE) &&
+	       !spi_mem_controller_is_capable(ctlr, no_cs_assertion) &&
+	       (!spinand->needs_cont_read_op ||
+		spinand->op_templates->cont_read_cache);
+}
+
+static void spinand_cont_read_init(struct spinand_device *spinand)
+{
 	if (spinand->set_cont_read) {
 		/*
 		 * Ensure continuous read is disabled on probe.
@@ -993,17 +1008,8 @@ static void spinand_cont_read_init(struct spinand_device *spinand)
 		 */
 		spinand_cont_read_enable(spinand, false);
 
-		/*
-		 * Chips needing dedicated continuous read operations can only
-		 * use continuous reads if such an operation was selected for
-		 * the bus interface in use.
-		 */
-		if ((engine_type == NAND_ECC_ENGINE_TYPE_ON_DIE ||
-		     engine_type == NAND_ECC_ENGINE_TYPE_NONE) &&
-		    !spi_mem_controller_is_capable(ctlr, no_cs_assertion) &&
-		    (!spinand->needs_cont_read_op ||
-		     spinand->op_templates->cont_read_cache))
-			spinand->cont_read_possible = true;
+		spinand->cont_read_possible =
+			spinand_cont_read_supported(spinand);
 	}
 }
 
@@ -1278,6 +1284,13 @@ static struct spi_mem_dirmap_desc *spinand_create_rdesc(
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
@@ -1309,6 +1322,8 @@ static int spinand_create_dirmap(struct spinand_device *spinand,
 	info.length = nanddev_page_size(nand) + nanddev_per_page_oobsize(nand);
 	info.primary_op_tmpl = *spinand->op_templates->update_cache;
 	info.primary_op_tmpl.data.ecc = enable_ecc;
+	spinand_apply_tuned_freq(&info.primary_op_tmpl,
+				 spinand->max_write_op.max_freq);
 	desc = devm_spi_mem_dirmap_create(&spinand->spimem->spi->dev,
 					  spinand->spimem, &info);
 	if (IS_ERR(desc))
@@ -1319,9 +1334,13 @@ static int spinand_create_dirmap(struct spinand_device *spinand,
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
@@ -1569,23 +1588,59 @@ static int spinand_init_odtr_instruction_set(struct spinand_device *spinand)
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
+ * time (skip_mask == 0, match_shape == NULL), ranked tuning iteration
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
@@ -1602,6 +1657,10 @@ spinand_op_find_best_variant(struct spinand_device *spinand,
 		    spinand_op_is_odtr(&variants->ops[i]) != (iface == ODTR))
 			continue;
 
+		if (match_shape &&
+		    !spinand_op_shape_matches(&variants->ops[i], match_shape))
+			continue;
+
 		op = variants->ops[i];
 		nbytes = nanddev_per_page_oobsize(nand) +
 			 nanddev_page_size(nand);
@@ -1636,7 +1695,40 @@ spinand_select_op_variant(struct spinand_device *spinand,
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
@@ -1741,6 +1833,11 @@ int spinand_match_and_init(struct spinand_device *spinand,
 			spinand->ssdr_op_templates.cont_read_cache = op;
 		}
 
+		/* Full variant lists, for ranked controller optimization */
+		spinand->all_read_variants = info->op_variants.read_cache;
+		spinand->all_cont_read_variants =
+			info->op_variants.cont_read_cache;
+
 		/* I/O variants selection with octo-spi DDR commands (optional) */
 
 		ret = spinand_init_odtr_instruction_set(spinand);
@@ -1808,9 +1905,32 @@ static int spinand_detect(struct spinand_device *spinand)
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
@@ -1838,24 +1958,7 @@ static int spinand_configure_chip(struct spinand_device *spinand)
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
@@ -1947,7 +2050,6 @@ static int spinand_mtd_suspend(struct mtd_info *mtd)
 
 static int spinand_init(struct spinand_device *spinand)
 {
-	struct device *dev = &spinand->spimem->spi->dev;
 	struct mtd_info *mtd = spinand_to_mtd(spinand);
 	struct nand_device *nand = mtd_to_nanddev(mtd);
 	int ret;
@@ -2044,14 +2146,6 @@ static int spinand_init(struct spinand_device *spinand)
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
@@ -2080,6 +2174,400 @@ static void spinand_cleanup(struct spinand_device *spinand)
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
+ * with a distinct cont_read_cache variant table; cont_read_possible is then
+ * re-evaluated for the new pair, as spinand_cont_read_init() did for the
+ * initial one.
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
+	spinand->cont_read_possible = spinand_cont_read_supported(spinand);
+}
+
+/**
+ * spinand_execute_tuning() - Run controller tuning on the max_read_op and
+ *			      max_write_op templates.
+ * @spinand:    SPI NAND device
+ * @mem:        SPI memory device
+ *
+ * The controller may load its calibration pattern with @max_write_op, a
+ * program load, which some chips only accept with the write enable latch
+ * set, so it is set first, as in spinand_write_page().
+ *
+ * Return: the spi_mem_execute_tuning() result, or the write enable error
+ *	   with both templates marked not tuned.
+ */
+static int spinand_execute_tuning(struct spinand_device *spinand,
+				  struct spi_mem *mem)
+{
+	int ret;
+
+	ret = spinand_write_enable_op(spinand);
+	if (ret) {
+		spinand->max_read_op.max_freq = 0;
+		spinand->max_write_op.max_freq = 0;
+		return ret;
+	}
+
+	return spi_mem_execute_tuning(mem, &spinand->max_read_op,
+				      &spinand->max_write_op);
+}
+
+/**
+ * spinand_tuning_gains() - Check that tuning @op beats the untuned @base op.
+ * @spinand:    SPI NAND device
+ * @op:         candidate read_cache op, to be run at the post-config rate
+ * @base:       read_cache op the device falls back to untuned
+ *
+ * Compares the time to read a page with @op at the post-config rate
+ * against @base at its untuned rate (its rating, capped to max_speed_hz).
+ * spi_mem_calc_op_duration() rates an untuned op at max_speed_hz, so the
+ * @op duration is scaled from max_speed_hz to the post-config rate. An @op
+ * rated below the post-config rate cannot be tuned, as
+ * spi_mem_execute_tuning() skips it, so it never gains.
+ *
+ * Return: true if @op can be tuned and, tuned, reads a page faster than
+ *	   @base untuned.
+ */
+static bool spinand_tuning_gains(struct spinand_device *spinand,
+				 const struct spi_mem_op *op,
+				 const struct spi_mem_op *base)
+{
+	struct nand_device *nand = spinand_to_nand(spinand);
+	struct spi_mem *mem = spinand->spimem;
+	struct spi_mem_op tuned = *op, untuned = *base;
+	u64 tuned_ns, untuned_ns;
+
+	if (op->max_freq && op->max_freq < mem->spi->post_config_max_speed_hz)
+		return false;
+
+	tuned.data.nbytes = nanddev_page_size(nand) +
+			    nanddev_per_page_oobsize(nand);
+	tuned.max_freq = 0;
+	untuned.data.nbytes = tuned.data.nbytes;
+
+	tuned_ns = spi_mem_calc_op_duration(mem, &tuned);
+	untuned_ns = spi_mem_calc_op_duration(mem, &untuned);
+
+	return tuned_ns * mem->spi->max_speed_hz <
+	       untuned_ns * mem->spi->post_config_max_speed_hz;
+}
+
+/**
+ * spinand_any_tuning_gains() - Check whether an untried variant would gain.
+ * @spinand:    SPI NAND device
+ * @iface:      bus interface of the variants to check
+ * @tried_mask: bitmask of variant indices to leave out
+ * @base:       read_cache op the device falls back to untuned
+ *
+ * Return: true if spinand_tuning_gains() holds for at least one supported
+ *	   @iface variant not in @tried_mask.
+ */
+static bool spinand_any_tuning_gains(struct spinand_device *spinand,
+				     enum spinand_bus_interface iface,
+				     u32 tried_mask,
+				     const struct spi_mem_op *base)
+{
+	const struct spinand_op_variants *variants = spinand->all_read_variants;
+	const struct spi_mem_op *op;
+
+	while ((op = spinand_op_find_best_variant(spinand, variants, iface,
+						  tried_mask, NULL))) {
+		if (spinand_tuning_gains(spinand, op, base))
+			return true;
+		tried_mask |= BIT(op - variants->ops);
+	}
+
+	return false;
+}
+
+/**
+ * spinand_try_ranked_variant() - Try controller optimization on variants in
+ *				  performance order.
+ * @spinand:    SPI NAND device
+ * @mem:        SPI memory device
+ * @iface:      bus interface to iterate (ODTR or SSDR)
+ * @base:       read_cache op the device falls back to untuned
+ * @tried_mask: bitmask of already-tried variant indices; updated on each try
+ *
+ * Iterates the full read variant list in descending performance order,
+ * skipping variants in @tried_mask, and calls execute_tuning on each until
+ * one succeeds. Each candidate becomes the @iface read_cache template and
+ * the chip is configured for it before tuning, as the chip-side read setup
+ * (e.g. dummy cycles) follows that template. Variants for which
+ * spinand_tuning_gains() is false are not tried and the chip is not
+ * reconfigured for them. A tuning error only skips that candidate, as the
+ * chip was reconfigured for it and the failure may be specific to it;
+ * -EOPNOTSUPP stops the search.
+ *
+ * On success, sets spinand->max_read_op, keeps the candidate as the @iface
+ * read_cache template and re-pairs cont_read_cache through
+ * spinand_pair_cont_read(). On failure, restores the original read_cache
+ * template and chip configuration.
+ *
+ * Return: 0 on success, -EOPNOTSUPP if the controller cannot tune at all,
+ *	   -ENOENT if no variant could be tuned, or the error from restoring the
+ *	   chip configuration.
+ */
+static int spinand_try_ranked_variant(struct spinand_device *spinand,
+				      struct spi_mem *mem,
+				      enum spinand_bus_interface iface,
+				      const struct spi_mem_op *base,
+				      u32 *tried_mask)
+{
+	const struct spinand_op_variants *variants = spinand->all_read_variants;
+	struct spinand_mem_ops *templates = iface == ODTR ?
+		&spinand->odtr_op_templates : &spinand->ssdr_op_templates;
+	const struct spi_mem_op *orig = templates->read_cache;
+	const struct spi_mem_op *best;
+	bool reconfigured = false;
+	int ret = -ENOENT, err;
+
+	while ((best = spinand_op_find_best_variant(spinand, variants, iface,
+						    *tried_mask, NULL))) {
+		*tried_mask |= BIT(best - variants->ops);
+
+		if (!spinand_tuning_gains(spinand, best, base))
+			continue;
+
+		templates->read_cache = best;
+		reconfigured = true;
+		if (spinand_configure_iface(spinand, iface))
+			continue;
+
+		spinand->max_read_op = *best;
+		spinand->max_write_op = *templates->write_cache;
+		ret = spinand_execute_tuning(spinand, mem);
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
+	if (reconfigured) {
+		err = spinand_configure_iface(spinand, iface);
+		if (err) {
+			dev_err(&mem->spi->dev,
+				"Failed to restore %s chip configuration\n",
+				iface == ODTR ? "ODTR" : "SSDR");
+			return err;
+		}
+	}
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
+ * variants are tried.  Other variants are only tried if, tuned, they read a
+ * page faster than the pre-selected variant does untuned.  On full failure
+ * the device falls back to the best available non-optimized mode.  Devices
+ * running in SDR mode only try SDR variants.
+ *
+ * Tuning failure is never fatal. Failing to restore or re-sync the chip
+ * configuration is, as the chip may no longer match the op templates.
+ *
+ * Note: tried_mask is u32, supporting up to 32 variants total across both
+ * ODTR and SSDR. Flash devices with more than 32 read variants are not
+ * supported.
+ *
+ * Return: 0 on success or tuning failure, or the error from restoring or
+ *	   re-syncing the chip configuration.
+ */
+static int spinand_optimize_controller(struct spinand_device *spinand,
+				       struct spi_mem *mem)
+{
+	enum spinand_bus_interface iface = spinand->bus_iface;
+	const struct spi_mem_op *base = spinand->op_templates->read_cache;
+	u32 tried_mask;
+	int ret;
+
+	/* Skip entirely when no post-config target is configured. */
+	if (!mem->spi->post_config_max_speed_hz)
+		return 0;
+
+	/* Pass the datasheet ratings in; tuning returns the tuned rate or 0 */
+	spinand->max_read_op = *base;
+	spinand->max_write_op = *spinand->op_templates->write_cache;
+
+	ret = spinand_execute_tuning(spinand, mem);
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
+		return 0;
+
+	if (spinand->max_read_op.max_freq) {
+		spinand_pair_cont_read(spinand, spinand->op_templates,
+				       spinand->op_templates->read_cache, iface);
+		return 0;
+	}
+
+	if (!spinand->all_read_variants)
+		return 0;
+
+	if (WARN_ON(spinand->all_read_variants->nops > 32))
+		return 0;
+
+	/* Mark the pre-selected variant as already tried. */
+	tried_mask = BIT(spinand->op_templates->read_cache -
+			 spinand->all_read_variants->ops);
+
+	dev_dbg(&mem->spi->dev,
+		"Optimization skipped for current op; searching for best variant\n");
+
+	/* Pass 1: try all remaining variants of the current interface. */
+	ret = spinand_try_ranked_variant(spinand, mem, iface, base, &tried_mask);
+	if (!ret)
+		return 0;
+
+	if (ret != -ENOENT && ret != -EOPNOTSUPP)
+		return ret;
+
+	if (ret == -EOPNOTSUPP || iface == SSDR) {
+		spinand_reset_max_freq_ops(spinand, spinand->op_templates);
+		return 0;
+	}
+
+	/*
+	 * Pass 2: unless no SSDR variant could beat the untuned ODTR one,
+	 * switch to SSDR and try all SSDR variants in performance order.
+	 * configure_chip is guaranteed non-NULL here: reaching ODTR mode
+	 * requires it.
+	 */
+	if (!spinand_any_tuning_gains(spinand, SSDR, tried_mask, base) ||
+	    WARN_ON(!spinand->configure_chip))
+		goto use_odtr_fallback;
+
+	if (spinand_configure_ssdr(spinand)) {
+		/* Still in ODTR; re-sync the chip with the ODTR templates */
+		ret = spinand->configure_chip(spinand, ODTR);
+		if (ret) {
+			dev_err(&mem->spi->dev,
+				"Failed to re-sync ODTR chip configuration\n");
+			return ret;
+		}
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
+	if (!spinand_try_ranked_variant(spinand, mem, SSDR, base, &tried_mask)) {
+		spinand->odtr_op_templates.read_cache = NULL;
+		spinand->odtr_op_templates.write_cache = NULL;
+		spinand->odtr_op_templates.update_cache = NULL;
+		return 0;
+	}
+
+	/*
+	 * All attempts exhausted.  Revert to ODTR for non-optimized DTR
+	 * operation.  If revert fails, stay in SSDR -- a mode mismatch
+	 * (ODTR op templates on SSDR-mode device) would corrupt data -- and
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
+		ret = spinand_configure_ssdr(spinand);
+		if (ret) {
+			dev_err(&mem->spi->dev,
+				"Failed to re-sync SSDR chip configuration\n");
+			return ret;
+		}
+		spinand_reset_max_freq_ops(spinand, &spinand->ssdr_op_templates);
+		spinand_pair_cont_read(spinand, &spinand->ssdr_op_templates,
+				       spinand->ssdr_op_templates.read_cache, SSDR);
+		return 0;
+	}
+
+use_odtr_fallback:
+	spinand->op_templates = &spinand->odtr_op_templates;
+	spinand->bus_iface = ODTR;
+	spinand_reset_max_freq_ops(spinand, &spinand->odtr_op_templates);
+
+	return 0;
+}
+
 static int spinand_probe(struct spi_mem *mem)
 {
 	struct spinand_device *spinand;
@@ -2101,6 +2589,22 @@ static int spinand_probe(struct spi_mem *mem)
 	if (ret)
 		return ret;
 
+	/*
+	 * Negotiate the best controller operating point before creating dirmaps
+	 * so the validated frequency is available at dirmap construction time.
+	 */
+	ret = spinand_optimize_controller(spinand, mem);
+	if (ret)
+		goto err_spinand_cleanup;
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

