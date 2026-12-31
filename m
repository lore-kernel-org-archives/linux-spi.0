Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691201;
	b=T6kp8a24SVcs3N4zJm3PvZ4vUgdjXQbVcnTHnp/52ZRiuB5oZ6o9g9iyayqfw0Lv7sKV
	 1b0JguG6V3X7aGlxHbotYUf3cQxQ4ZpfIq+BJwecow7Oupv1D3hvOSct3/iceAgK1CA4U
	 yH9KsSaNIHAYAE7gdE/0+wp5ZWP1a/GeZyBtE6WLwap7NF3mAIS6PrZR9iEE7mYqRQgqh
	 Ec8JbklY9PpY8YNmLAjx8aa9XKxZT1g2d39+zYrTGIFxVSo815VmFiuZR3RSTlWlmB6oe
	 f2BF3BV5JtMAVDDbb5wubefhhvQsSqNQUcJdHLzGO4BeVOsGZbFJOrBK7M1i6BL7biw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691201;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J1ol1JNV1hkLGNSHy7Vg/QsHTKzkjulawCVCam3qFJg=;
	b=Q1rtkwmqh8DDGsIO828XhhVKI0Q3hcZ1LsJ2w2JBr//fYB21xgFBy8b2fw+3cVffxBdN
	 +s1cghYXC66W3xY5y0AMnPrD8bvKwtTlvQiKDH4Jyz+Rk2WDSk6cPxINyqBccEaMN1rIW
	 rQCDYhFSgzFsRCGRnZ0xkCgPWf+d0Z5q5PS16tkox8HekfoLxTvM+BcPhX3gWYR9UGwY8
	 Ea3VXAkRyrM4ujcy3FiG6JPVKmirNUvzlLdLkij/GEUUEmfyp6U/hS1CVq/BkAoSl2JxN
	 aseTwwLXv1V/vn2ZnrG/NNdV2M1e049xr2MRwrw0lZ0EWhzjpptkX95FUyOIaf+vHwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=gYaWDEag;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=mXmKkvgu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB498606A31F;
	Thu, 31 Dec 2026 04:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB498606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=gYaWDEag;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=mXmKkvgu
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUNpZAL686741;
	Wed, 30 Dec 2026 22:26:23 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=J1ol1JNV1hkLGNSHy7Vg/QsHTKzkjulawCVCam3qF
	Jg=; b=gYaWDEagsGQVL3nQnnuHR+pjni5lczs/WDCXrbwLOL5A8tfT4vRamUtN7
	Vl46Hn7kMge8QKuM1Br5KzdlecYhUSBQCEwnAof5cRphPebh76S+VyoDT2BPeJxy
	UseCYv4WIvl13XL0Bppqi4fEqYu3S/YRMLOrdpwXT1N+qMmK2n250CJlBSjaBDEq
	i8pteDBWZ/tEZdoIfl5snU6NLp0Oy1DIVse1ii/nDrRHFYtc+/e4Yy+uEIpfuUnZ
	XvWU278mJyd9dvBk7UPNzMo6Uk/Qt8W+LlVruZbiQr1CA9+CYQy/C0zO9Pj1un2s
	X6Gw/SCnFhXKe9uJZLPcbV5BXSQzQ==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011016.outbound.protection.outlook.com [40.107.208.16])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jwc0bgw5g-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:26:23 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h5E38KxYsvxoNCKeu0/4SSaOGVsY5WFIibhY0Llxgis6ToN3ibWC2x0pA36szu9mwutbyTAjcWbnnplUEjyMfepuYRKwG8WE0NljKBQTRhCo6AobWG88HhaEe19V+Bj4E3HjjaY+xWqRtcBa3MMJXbw9ZSVnfPAmSTx3KJAhhbPR40I1g69bm+fQUZ+SRfIAvFHtMmnjEXnSii+zGefFNrKKXy+czA2quLJ1PMcfwZ8ffznhycIhzEXC/QMnAv3Cvz4r4JYVH/lbcJXTGMQZU/lc9YuqXc22Klcxb6YmGrphmVRngupMkUsouKZBlkZX1cfvYcKOHo1sQAb89T5R1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J1ol1JNV1hkLGNSHy7Vg/QsHTKzkjulawCVCam3qFJg=;
 b=uI2ZpM4s2RTcL8Ko6baoKfNHimQrNqAk2lPN4W5VEDFe+uiWjaCh2r0lNHRgBD1aqezL4/asMijIGc/1laHXuHz3YJ3JdWQHRNKHP9/xe2sjfyT3Tq952cEYSWO4yODj7fbZApHrsVd4ebeK9iFANLr396HyDbGBtaJGUUriV7ZoLhgvB2lVVJUlh2qQ/OEqFSBd3nbPGd4iLuFUoxUJy0TX7lT8Wnpym32tQrlMNxYtxu5P/5iVVFyH9aDbC9E9IEIwYsizIadnCA6UsGrKP9ZoDK+nUo7PBJET0qpSG2QvMc1Zkieh7txMCw1SHxxjQ15hipekGaIWA4fl5zQg0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J1ol1JNV1hkLGNSHy7Vg/QsHTKzkjulawCVCam3qFJg=;
 b=mXmKkvgum6x7N9UYreR9cZDRMxZ1aG7/nJ+vu8+UdPtdcNY/J6AbDMuiJdVNihsI3YwYSvwKLMtVrOjVx+W70fKBlOhEepeNdTrmHNoB1DPei2nb2tHD7pqzK7ZJ7CNSyxiXXdBbC8cqPNcmyFJKKWBaEUYA4ImOTJH/DvvcbZ8=
Received: from PH0P220CA0002.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:d3::14)
 by DM3PPFDEB3189E6.namprd10.prod.outlook.com (2603:10b6:f:fc00::c4f) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 04:26:19 +0000
Received: from CY8PEPF00000059.namprd21.prod.outlook.com
 (2603:10b6:510:d3:cafe::28) by PH0P220CA0002.outlook.office365.com
 (2603:10b6:510:d3::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 04:26:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CY8PEPF00000059.mail.protection.outlook.com (10.167.247.22) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Thu, 31 Dec 2026 04:26:17 +0000
Received: from DFLE202.ent.ti.com (10.64.6.60) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:25:40 -0600
Received: from DFLE215.ent.ti.com (10.64.6.73) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:25:39 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE215.ent.ti.com
 (10.64.6.73) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 22:25:39 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV4NnCe3872643;
	Wed, 30 Dec 2026 22:25:34 -0600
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
Subject: [PATCH v13 17/19] mtd: spi-nor: extract read op template construction into helper
Date: Thu, 31 Dec 2026 09:53:42 +0530
Message-ID: <20261231042344.2052320-18-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: CY8PEPF00000059:EE_|DM3PPFDEB3189E6:EE_
X-MS-Office365-Filtering-Correlation-Id: d069da96-a66c-41cd-7881-08df66f636fc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|82310400026|36860700016|23010399003|7416014|376014|1800799024|56012099006|3023799007|921020|22082099003|18002099003|261026121527099003|261009223027099003|261021121427099003|261021123027099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	N+wLbzGjP888hJHSVmSqXt3S+V/kw0IIQukijI6SG49UGk2flHv6PKLHxVjIL5J/FTb2w6JYwGTqiMUy4bpzdiVXTT01Mr5bwjtOyeTBv2Ifjl9l+3q6Pwt7FbaQHJTOto4wkDqFzxcloRaTAsBGpo3V1YCJMBBhpw/jihatdL2CpAywiwWAYhTshDu34/J6ki76xJhXt4jvxAobGbVLiwyT/VJQr+c7uW9wqXYFVuEp3p6PVb3MOYOGkjxG7f4TNVqO6Eau+QWjXXQqFl7eB+Nwd6uPMCb27cMfbReb4vv73kTqhrPgEPxBsSDSdxG1qHEYy+N2P09I6CLEA3gQnDhHYFevRKqXLJ4eogaWo2tducqpip4S8MK44GKvdoXZJ82pAKJZa/lMK/R8gvIBC8wvWc9J09DGMndNBHFumWTRR0KQbRCSYzKccakkz2HWf51c+Lwe++0D8T6fC4EyBkBPcea+t10GRDtSd7pNOoDEm7NSNOd6LeC0+kIQoYlUjL+SalbUjT2zG7++i47EwzimJ5C4xG691JjzSCao9ZvHbsrfTsXSgjXlyGMGEa4yKYoiVFvTxez0lmKHy3X3g5jnnLxeEvj2SsSMPOEy9uzoNW64XjhlQnFr+frkcrihc3ZrAfLYloOfGB0XSLegNTOdX1aXrY8P8xkCjgoI1LHwV8upDi7Ze1t0D+E+lnhri7jTpDsWfaz6+3iPyUoXlaT3LrHQmJsJBKVM8B5YJJkKKPOG1DKdoubWe5HxMnTr
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(261223233116899003)(82310400026)(36860700016)(23010399003)(7416014)(376014)(1800799024)(56012099006)(3023799007)(921020)(22082099003)(18002099003)(261026121527099003)(261009223027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	RUYyBr4LajdOYW1DEwoyHdV/YLuRT8qG03be22En/MBqqVvbuJe1skE98ZKZbebp/66Nw/+HGWe4I41Mb8+Om30jUskh0UHJjqQ/shlrnI+9zmfnWP3Rwfbx5jpphaiqM9TKiYHQqUZ+3OizRe5p75OOz9Eo2TlDFqbIaK5pQokVR8HH7eUaBJU2XwfFk39Sfjf9qw1yvWC9KGziGT40a23Tj2vqNh+n2y76pig8DjRcQZgOxeEQP71n0L2BvqJU/kRAuDeiFNw7rjGbOa61BAwQ6m03t12kai+nQ6/+OF+KpGsWbM8nAYsltxz8HYPYNjmfZf4wRkTqBQ8SF2MW9s4TC15YfHWfugjb07SYvqUpjnsME7IeE6kfLchi0zH09Mr7dNNL1mNhpYwgjhwzdKhdmtkTnnnMDjAcaxnRXM9KGX+d1i5Tw1egzTPmEXPA
X-Exchange-RoutingPolicyChecked:
	DA0AdD4BzWcDIB2oppU4OQCGKuCkWUzkFdpscXQ8EudS1qwyvVqy2SUsCEXL3fUKAiyEjO3Mqq154+K1KlWoIPuxeK2AG3hANcMMojeL5Rwse2Pk5d3pgUJrEbFamEOhBztsxcNajYV1c7B3ezjPRY5etArhMzVO3tQyXP1VMB0+8LkvBGuNGJdQI1afGOgRy1pY1lFZGWf1VQSD4jmlN9r2NlelmcSyjX7h+mlNIio5YoCP2C7FV7tE/Ub+KAYXxm3WIFKQFV8SM6TZXh49zd8x4dkhfKwRXZ8+ZJ+0e5gl15WNog+AUVTBegjGQAI9wL69gI7SbMfh4nELWEAXsg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:26:17.9475
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d069da96-a66c-41cd-7881-08df66f636fc
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY8PEPF00000059.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFDEB3189E6
X-Proofpoint-GUID: JA95zkLRdoyMXYozb_pjccf3TaTLV_6w
X-Proofpoint-ORIG-GUID: JA95zkLRdoyMXYozb_pjccf3TaTLV_6w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX5BiJx/+vHPG9
 6DWUqJXAYfz7BuX5goSo/ZfFieUHRHO0uEI4GOa2fep8aiTbTPcsq+12JnRAU+9WVzReEHxNpkw
 qDjOvepYuWNIrV1DZCN+Qqg2Cz5sdmU=
X-Authority-Analysis: v=2.4 cv=ELKTQFZC c=1 sm=1 tr=0 ts=6b35d96f cx=c_pps
 a=CJt2AWVwLbfAHulDA2arTw==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=XAftrYwPDLqUVEEHSKEA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX8Uv7kPENUE6t
 FQbUmm1rvO9W1BG2FFYwj4uv5UyQe4209nDWa7D7tZfEBh4I2U1+voCq8m+lcqUpZMWTkGM+Doi
 HlHQXjE70tb0PC/OVk6sM8kcgmf0sIpXzBgFfcHToDBOhoDIqR02b+EkqedpGS32LyFJnSdzaw+
 6p0nPp6QTs3h+Fxi+0dzQivnDzL2nBo2TJVvhJNfgatqYeaaUdaBeSE9ZJBRZsjL/bClM3u6NJP
 ciJPlgJzasug3PmF6fugdBzHrLqHzoVRwv7OekYiRnNB5l+qbutXWkoHy3ObNHZejD/L3pvyhkV
 juy1IapLC1tI/9mPKqlSz7mXnXb9l5Fse2N+eMyjEmntnsy/VSM5CvesLIF8Mb1npeDETPYvMqa
 OYxmxqXe0uumWaovqEuJr/y5fMRvcPsSUQvQQjFPArdjrkxNc2MuXi9drW7LExQLTJuq3I2nLBy
 nWtLHa4L5v4Yff2M0wA==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 suspectscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310017

From: Pratyush Yadav <pratyush@kernel.org>

Extract spi_nor_spimem_get_read_op() from the duplicated op-template
construction in spi_nor_spimem_read_data() and
spi_nor_create_read_dirmap().

Using data.nbytes = 2 as a non-zero placeholder lets
spi_nor_spimem_setup_op() configure the data buswidth without a separate
override. spi_nor_spimem_read_data() replaces it with the transfer
length. The read dirmap template now reaches the controller's
dirmap_create() and supports_op() with data.nbytes = 2 instead of 0;
this is harmless: an op with the same protocol and data.nbytes = 2
already passed spi_nor_spimem_check_readop(), and no controller's
dirmap_create() reads the template's data.nbytes.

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

