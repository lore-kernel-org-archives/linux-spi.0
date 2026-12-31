Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691187;
	b=gmJhozTJW3YZ80WoC+ZGC0WzxzdeBMq81nxsyH9rqQZWXOKU7kKCi0XNCw3Y/5r3ujH3
	 CD40t7IgYESVzHhY88hyiGgeUK745ff/bR7xJJk9RoEgeRTvz75lmrgwmywylvBOfNDVB
	 5aEjEYig+wXfgvWMorZxEMXrfQ2ZOh34slO/lORs9dwl/tdZOA7K0lMO+QRfadnO/I/JO
	 elvYpKBDtKy0gmIShAUYBjrXAk+ZO0C45Pj6THA/LNH+Q/eMVgjEn+WjtMc0USCoO9UCM
	 kjuZg9NqRn1/ZLq3aBFLAhCkzbs2QBlo9OxoVJVu8Jmg8QZ2Nvmeh4GNN/KOLo4Lgmg==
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PB2BaBNaR2CA+hVwtvKsrloCsJohWBSTOZNB7fA/W3I=;
	b=to+7ocDV+4/XGy09luNOtcQsP1CGMj47CbJii09TBe4EsFC3oGLzOhtyWTuJCYNZKyHz
	 iXDK65hZNniuvQoQ007Iz2/ZNZX8N/UvxptWU89JjaYv41BJkDzrmlBAYvL0NvXWd6mtn
	 d/Mk1zIh4SQjHIb068pLZBCzeVI9n2VLfT5dlCyc8XLbw/G/QQT0nmK0DL8n86+3PRXB7
	 OdQqwk9bOSUJfIFU+7d0dy5VyHH8aDjrhu9mKCM0rvqo/5cIoj14i3LzCHffNudUBvU6Q
	 SXMsz6HkLRKRsuCY2cJod2+Ml0VwIaLovznckbnXsPRxY30ZqskhVBJt5+p0wfr6fSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=byPUtoh9;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="K9R/RfzE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0455606A688;
	Thu, 31 Dec 2026 04:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0455606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=byPUtoh9;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=K9R/RfzE
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUJjaJ9242195;
	Wed, 30 Dec 2026 22:26:09 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=PB2BaBNaR2CA+hVwtvKsrloCsJohWBSTOZNB7fA/W
	3I=; b=byPUtoh9lozT7w6ZSeFz+AS1ztsXG3X2ag209UsbZw7VXxJ86NdHYorQG
	zmQUX0T4DkZDGu2yE5RvvvIjoj+/RVutXDH4vYXG6hUKG5ZrTBnXXOiZz7qW5oLg
	8fBLWJCZcQpiExauLZ+e8pPFtnOS+l8bBw2jTPM4SzmGyE5ulDj3ZKMK3H2aBIVk
	3r4i7NJ1PodX7lWQLC17TfZ005gKFoHeQed6GTkZ9yznkQuJBffxmtM+vobywE13
	1MG88M4Wa0sfJEtBiV8JKcEjI5t3n+SuFxRMOpRuhQjLPd7W4vmth5dvbp1Yn441
	JNuFxYNbCNcBTcdwd5WQN9eJww4xg==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011014.outbound.protection.outlook.com [52.101.57.14])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jw1je3g0j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:26:09 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tlhWOuYhQtGNNo8c0IaHu+Bbuzl8bWNik033/OzCqz8iPVOv9bWVteLKsH6fw6jdjdCMM3lzwE68WXMDZfCACdS+tK4RK2qYwVeAQlEGbfEKymvqVYAMCBGqtAAouzYUGX5rnDOTs2IUYTIAbnUZjzc/5pR4BtPYgNGefZTiUIEkhX1viM0JsEzkdp6Kp1mq3o5bTQD34q9rpaOQ0jcuEio5r4qnoySBiZEduocZ6+DMXLWL+nl0ixizGFvUyw5jsoMmTrIVnoSyiA1513a8+9YO4rOFoBv/mnjbEcHn54UbHQMInKxI1GqWEQ4Qo7pZsF8ha8dX1Kqq/CUInhsXYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PB2BaBNaR2CA+hVwtvKsrloCsJohWBSTOZNB7fA/W3I=;
 b=jycTweqn+Ks75Xj4cV8L2+0IpBrK7w/6dzrG47QsZu5bUxd77ID7v9WaW033YbW1smjDFH6LQ6Y6+gry9oQW6Mn13zvCQ7C/Sv0RubWLcARyizFkps12zgTfxGUiZkF26LG8utXMABD5Ecfqdm3w/+cnkJ31mFGjvQUUz5NBB2xc/VBogOMvSKfzBZsJFSDucyVquJoZwbzjSgdXOJt+WdGylTh4r0TdkQqVBYZo+BtN7BLGGeg4x5Cbv18M/sXYPIVo2bxF6FcJw2PNoPs5y+sEpu6YY+71Z8RpNQD1eItF7HTGq9RADHLjhRMu5orBWOF7Jhy1cQi/H8iE9VD4iQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PB2BaBNaR2CA+hVwtvKsrloCsJohWBSTOZNB7fA/W3I=;
 b=K9R/RfzE57L7X3s9AuX14A7qK+Db+mutzxygNXazcPThfryO0xE6X1NGcAkrxSkDIWnMSxzXo5mp+I7fi6TjteotVDVBsCL9OoZGxGi8Rlugwj4SDrHkXDItWYbnXxBkWGdj+zq8US6CIOfHRRge3yvXNgZc6wckwO+esf4wx80=
Received: from CH0PR03CA0102.namprd03.prod.outlook.com (2603:10b6:610:cd::17)
 by CH2PR10MB4117.namprd10.prod.outlook.com (2603:10b6:610:ac::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 04:26:04 +0000
Received: from CH2PEPF000166BC.namprd04.prod.outlook.com
 (2603:10b6:610:cd:cafe::6b) by CH0PR03CA0102.outlook.office365.com
 (2603:10b6:610:cd::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 04:26:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CH2PEPF000166BC.mail.protection.outlook.com (10.167.252.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Thu, 31 Dec 2026 04:26:04 +0000
Received: from DLEE202.ent.ti.com (157.170.170.77) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:25:52 -0600
Received: from DLEE201.ent.ti.com (157.170.170.76) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:25:51 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 22:25:51 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV4NnCg3872643;
	Wed, 30 Dec 2026 22:25:46 -0600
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
Subject: [PATCH v13 19/19] mtd: spi-nor: reset max_read_op frequency for security register reads
Date: Thu, 31 Dec 2026 09:53:44 +0530
Message-ID: <20261231042344.2052320-20-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BC:EE_|CH2PR10MB4117:EE_
X-MS-Office365-Filtering-Correlation-Id: 86099b72-9bae-4bd4-86d7-08df66f62eb5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|261223233116899003|23010399003|1800799024|376014|7416014|82310400026|22082099003|921020|18002099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261022075727099003|6133799003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	duj1h6/oPkb6GDoeW64CdDHa0jNFlOlsph919Lz62ps5iGsI501ahgEvqZLYaZ2voCs55ljxZqVo1PhPZeuirSSfjNLjzoogc0QWn3y459XUlVv5IGEcKogdD23auJv4p/V0xmKK4zzglIlFiQCRjyF1xbHdNFxDKCIFM10LqGQoX470GhEQONJTsE6IDBhu70WWUKNM6udSDX7c8cf4wc+LoF6O/P/RAtoe5VR6LpTYgaRZGK5EuDhDntVRBAu0Saf9MH7v0x2FuL7dw8oHAcL13/f+30+gNYL3Lo6hTBfzVCgOhiqq+r0P47uqJ23qtrs7JeUKsQyu201pgvg0T1E9A20zW5ZU56IlQjEDWlj7KKTOLWnTYqaTeSopeaErYDM4hP3/BFc0WvqcfThEdhUE0LBe6XYnQgduE2+ORZgFMS8+0SV4SX86BguRZOYX2MReX77Aa+Su+e7eRAeXTZiNONCdAUeGTi2vt9jIIYceNahJbiYGCy6j5TETJ7LJtPuXn2CbPNxxyRcygdxoOoJfOrMUIUndqTkqe0XDeTMMwE2Ru1rGJsX8q/uf1GudQqNdi6QZ6kERjK5KocT2S09wgRbbXhZsvP+wsyXN0o3NKreWDakdjs5Ms29ORYs/7XQvb3XCmhKGPn13BJcZlDYpmxaD5eM1cF2f/5/Am8w0ITA3vli4/8ggFp1eSIPlVjyTaOp7fDYnpPa3DBAPZhU1g/pywmZxWcYBtJqyAnRoaKP3t+lHNkq/sKZ1u2Ub
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(261223233116899003)(23010399003)(1800799024)(376014)(7416014)(82310400026)(22082099003)(921020)(18002099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022075727099003)(6133799003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rVe3DkLOp7IKbqHybirh90EJABeRTNRgzxcILH6b7jmnrGtuYA+dYX5Gle8QlEjtvLZP3uM3gXvXTfqmiet/BtFhCCJOe6WmrXJQ/yjE6bqDiszAYbKrSdzrAkYyMeShqWQRp19ow5v85MuDuij0Aq1li5uQ08l+ASiwfYs0JeJsZDaB2Kn0Uj7CIE93Tgz7qZpCjloX63EKGtlPCz82lhuB4Iu76WqZSXcSgx//rZ9xarRjERwJbegZdPdmZpxcBcGONfEl5PF2M1sRtgjwlmZEc6Xra+ZnNhKhXMXmmgkiC319RiE1vvEpEwBR2ecLKcGg4C0xmgsQsBBZs6HWl/JKMmJecqYrvHAk1ySFekhb0glTHHOgw/CR3PKeMrJq1M+c40rMWWXYrY65kB4NwQD6UG6VD8LFrK+8hnW9vic2FRxORaW8j6zbj3TZ1y6V
X-Exchange-RoutingPolicyChecked:
	UCXKsywga0uNXCrQfQV9Yr0hOC/zeRzrOxdEpC57a07ugG8Gc3LukkimhUItbLTnALm10P4nwbxFsbpyHSj+B5J9QVwZzcI/hXkVT3hzYv5dNUd4LVp7Tpru/o3JpjA5KyU0Qe+dVfLnU7bM03txYqh7u6+MBTqG7e0p1GU4S5WGB1aEw3LD0iYwNT2LIfeYuSKkiKIK2XB6XWiY7n5q+352QOM2yAG52wes8XMP9FhZpyzKOX49pN5p7ZEUMtDx6O/o7Oxk8S9nkRku2HChdcvlz4MG/zfAG/SByKvP0H4tND/iXqf4Q6h2I/FhmOmFFuYj0T1RkO+WZ0Bnmv3Mfg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:26:04.0464
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 86099b72-9bae-4bd4-86d7-08df66f62eb5
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166BC.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR10MB4117
X-Proofpoint-ORIG-GUID: XsWhCv--PaztJPFrZARB4C6u320jcSuA
X-Proofpoint-GUID: XsWhCv--PaztJPFrZARB4C6u320jcSuA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX2bK2wLH5PWpm
 wJJMumIO0FG9Y+FFaS1yveEgCXwubGMOwzJCI/gonEIOQIPnXfSoP0Gg/FnQCYAsA0jPF97vsQS
 Z4rlyJWa60qmohhtKvsNVISaMZf4Tvo=
X-Authority-Analysis: v=2.4 cv=VeVir1p9 c=1 sm=1 tr=0 ts=6b35d961 cx=c_pps
 a=jknTlamspUmmG4HRyne6iw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=zd2uoN0lAAAA:8 a=sozttTNsAAAA:8
 a=BIiFKio-hXV2S2AMFLEA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfXy60nCsTbDimM
 6RxzO2p4ZXRLQBqXSvr35a9iisEeD7IYAtXgcjIM4yElt/Ti2rNTR9YyoZjg1M+K6hoQMPUDEH8
 I4JP37C88Q8Z5LioDTiOjMYpZCXjSFYYQWqaUqoaW0dxp9pCAROFlu8rZ2/BpBw39Hbwo8YYF03
 zkoIisUz/T+r0Zj98CHTmdxj6lr3t24ENPqLNxeMasvQ+CtFH596qBgU7r2Ue2ufzuY1e318kLt
 Z6HoKmn7L13rm7H6SXOlelS2aWL6Y6KCm6aEeSi7xZPYs9kdQPjsuTw0JUWlKxBsbibGCTYx+hW
 BHInFweeZmDCRlBa/JIQdSTQCtfyhX396kOhj4DNf9gaVjxwM5PUoIBFnP4Daa/sBwEKIXR3J5l
 n59A+SKNRH6Q3u0vE77OOL+GjvelHa7ubsAEAXLeGaMdIoktaTctJHlSAqT6rZpJvUkXohro46X
 LkKQ0o8DWCA3/wPFsfw==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310017

spi_nor_otp_read_secr() temporarily overrides read_opcode, read_dummy,
and read_proto to issue the RSECR command in 1-1-1 mode, then restores
them afterwards. spi_nor_spimem_get_read_op() already refuses to
propagate the tuned frequency onto an op whose opcode, dummy count or
protocol shape differs from the tuned one, which covers this case: the
RSECR opcode never matches the tuned read opcode.

Reset max_read_op.max_freq around this call anyway, following the same
save/override/restore pattern already used for the other overridden
fields in this function. This keeps the security-register path's
safety self-evident at the call site, independent of the shape check
in spi_nor_spimem_get_read_op(), and keeps it correct even if that
check is later changed.

Tested-by: Srikanth Boyapally <srikanth.boyapally@amd.com>
Tested-by: Moteen Shah <m-shah@ti.com>
Reviewed-by: Moteen Shah <m-shah@ti.com>
Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/mtd/spi-nor/otp.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/mtd/spi-nor/otp.c b/drivers/mtd/spi-nor/otp.c
index bb9a801b3ceb..9a25953f5ea0 100644
--- a/drivers/mtd/spi-nor/otp.c
+++ b/drivers/mtd/spi-nor/otp.c
@@ -39,6 +39,7 @@ int spi_nor_otp_read_secr(struct spi_nor *nor, loff_t addr, size_t len, u8 *buf)
 	u8 addr_nbytes, read_opcode, read_dummy;
 	struct spi_mem_dirmap_desc *rdesc;
 	enum spi_nor_protocol read_proto;
+	unsigned int max_read_op_freq;
 	int ret;
 
 	read_opcode = nor->read_opcode;
@@ -46,11 +47,14 @@ int spi_nor_otp_read_secr(struct spi_nor *nor, loff_t addr, size_t len, u8 *buf)
 	read_dummy = nor->read_dummy;
 	read_proto = nor->read_proto;
 	rdesc = nor->dirmap.rdesc;
+	max_read_op_freq = nor->max_read_op.max_freq;
 
 	nor->read_opcode = SPINOR_OP_RSECR;
 	nor->read_dummy = 8;
 	nor->read_proto = SNOR_PROTO_1_1_1;
 	nor->dirmap.rdesc = NULL;
+	/* Security register uses an untuned 1-1-1 protocol; force base rate. */
+	nor->max_read_op.max_freq = 0;
 
 	ret = spi_nor_read_data(nor, addr, len, buf);
 
@@ -59,6 +63,7 @@ int spi_nor_otp_read_secr(struct spi_nor *nor, loff_t addr, size_t len, u8 *buf)
 	nor->read_dummy = read_dummy;
 	nor->read_proto = read_proto;
 	nor->dirmap.rdesc = rdesc;
+	nor->max_read_op.max_freq = max_read_op_freq;
 
 	return ret;
 }
-- 
2.34.1

