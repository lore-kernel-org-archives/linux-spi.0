Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797971602;
	b=VJq0TYZPPK+fBR51nljINg9Hq983IQpzluS6lOL6Iiyex79MHbFYuLkrn8eJXef2GzAv
	 upseq4jfwoxGYSMHYtt0hNP6CfWhJlbkqiK4cRyh5P0pPqljiQnNSxpLT7/xhJ9AjszMW
	 mxVnhP2QVpX2tpkrd+6HosF3nooQ2gpVvMiGhT/Q7g5PdIM7K5/RuPMgB8wdydFG2ikdk
	 77dD3NKYzNy13mlwnaIVxFtKPFfR1/KB1TU0sCTRJQu54tpYY+yK5QaRCRdreJ9feuDPd
	 bSlSAe9S6agDxSfxB6rkFzOhOn1QUrqigwyDCQV2WLTQEMKcOEw0FD7BgUHHEI5wUsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971602;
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
	bh=GKFa10/A74cTTuGbHhkDCVEJmG76SgpOewSf/qP9gvU=;
	b=G4dfm7m8Dpaq/+7J0lVL7uuTlUnXcCB0g/HQTr5zJvgieJobXvzqvztSnLmr+2xzfxF4
	 mKLIsCsg/ZMzCNDgW6ECoaBIAnCvJT1rK3VRFJgn3j7XHdP+jmVdXWEDxQe0y0DmIG2Nu
	 I/t5JxgHRD/TbY1Q8fX3Ekq0iI2NYrDP+J2BAbC8D618bwNmaTyHHK+4mTFx0K6wJA1Je
	 UuTM2GqXKNVBRv3o7TsHdAZ9E79tQCqx/xR++nlxPilgtehVRLqcVzBEvCuTojo1aeyOJ
	 A+J9r5vaJRLYKUtILRAS51WCj0WTmAD4W8M0QcKPv3gYN1dX5fYxS15SOvkYLsRasig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Zx3WFmIj;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Y4g1pOmY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D775606A31A;
	Tue, 22 Dec 2026 20:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D775606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Zx3WFmIj;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Y4g1pOmY
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BMJkNbU2355146;
	Tue, 22 Dec 2026 14:32:47 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=GKFa10/A74cTTuGbHhkDCVEJmG76SgpOewSf/qP9g
	vU=; b=Zx3WFmIj0/RiGWjEJn3aZ8L2GKDlBdnh+OctbCuIbcMNI8qZDWqOoeG5h
	TyNXwqTPJd2l5jhMwB2kMJ/6OGludq8rIj9ZDrSyyt9+qfGygIqWCjAzwewlhTpE
	WuTSaY78TxTsKjymogL6HMwWFfP3qiLG4l2UqbDt8+nv/uCNT1fyD0ElsvDZnwes
	cTO6zCRFZpZItN+mggbXGFluxnJYCoOP9XhDBPBhI8HWu5gRNueF+sjxSXScPe3h
	GrubfDyWByr7Apym0r9zA5cIdbxbQin1Av+4bUbQk0aECq8QYiQVKqUBN5g6kAE/
	qutJuKkNHz0ZWa0NQOIKBKNA6LNPQ==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013020.outbound.protection.outlook.com [40.107.201.20])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jq4wd8pt2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:32:47 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dIZcKPVtSE6WgieOWZBF3NZYkJwBSQCe5Dvt+WmCA3h9T2FaKub3c7mHZkd7mhWpv3iFkeYS0nR2xKXy7kjp+9QSjiNW/Y+M0p4CplWTQ8Jv2pyHUv4yR1UlfmBsaDjowXbXnSZvyrmalkL4fueERrSKqzXavMAn7CBhX4lam6UHJlXf3J+4+BiB+PDouhMeINGOAXFzyWEehS1I9Ph4DPBkjMtUYi+qOOK9eZpm7yWzAXO0MLL3F8DFEdZk600z2HDXEFP3kAArK7VQSq/mOlBRsqtoQGMjmbMlKeshZe28Coh7+Jgmtt0aaP+tgSDMkwVuRZ6garNJ5rbFF3FMHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GKFa10/A74cTTuGbHhkDCVEJmG76SgpOewSf/qP9gvU=;
 b=BBBEOKcYwxSx9ZNm5foHVY/M+g3sjDbBaplstVpKABZnEY8P13mOmHhCZmx9zX9K28zc/BpI4C1ihy/aPtHcgkKMTNDxRskCstwr6IcVOXDHZxLDwD4VRYe2j1ZrfBQ29hN8E7MmEMrhCgGLszGAJo4pmEpeTJMucQGiUZXgQqCvUl3viFl0j9H/0aInT1nknetJRu8i4D8ke5Xo/DLhDw6PkEuVEuWIEjW7P33EVm7Bq6yWP3OtwBeFt3jfy3vEQdNBuCB+EBovpcMYYCMfJGqnZgX9xFl+Zkz7+f7lUsQMovl61xvFwewfrZ6wKCpF6ws9jB+fI8gq8ky3eNmM9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GKFa10/A74cTTuGbHhkDCVEJmG76SgpOewSf/qP9gvU=;
 b=Y4g1pOmY19ApqpvVB+UgwyiLEASl/MLOMml2AFZCQUMwyLxrRA0ItREtoofQDTn2hYexolI7NDVbLP68DQF2duqugTRAgALHzcxaao6OYaAjRnTFQB/Xac47YvKPOzoD8HmiTnMMTirKDFsNIoTFjvQzCorawmt6l4mQSDrTwfc=
Received: from CH01EPF000C6C10.namprd02.prod.outlook.com
 (2603:10b6:61f:fc00::ba5) by MW4PR10MB5861.namprd10.prod.outlook.com
 (2603:10b6:303:180::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 20:32:39 +0000
Received: from BL6PEPF0006C3DD.namprd02.prod.outlook.com
 (2603:10b6:20f:fc04::a08) by CH01EPF000C6C10.outlook.office365.com
 (2603:10b6:61f:fc00::ba5) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 20:32:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BL6PEPF0006C3DD.mail.protection.outlook.com (10.167.249.232) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 20:32:38 +0000
Received: from DLEE205.ent.ti.com (157.170.170.85) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:32:12 -0600
Received: from DLEE207.ent.ti.com (157.170.170.95) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:32:11 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 14:32:11 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMKVXAD3774297;
	Tue, 22 Dec 2026 14:32:05 -0600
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
Subject: [PATCH v12 05/19] spi: spi-mem: add execute_tuning callback and spi_mem_execute_tuning()
Date: Wed, 23 Dec 2026 02:01:12 +0530
Message-ID: <20261222203126.648930-6-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DD:EE_|MW4PR10MB5861:EE_
X-MS-Office365-Filtering-Correlation-Id: 43ec172c-e8c6-41df-b7cf-08df606ab881
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|82310400026|23010399003|36860700016|22082099003|18002099003|921020|261026121527099003|261102123227099003|10067099003|261102130727099003|261022105027099003|261021121427099003|261022075727099003|261028144727099003|261009223027099003|261026140227099003|261021123027099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info:
	Rz38bnx4tV8Le/TYiCBU/WI5IUAE9nOmbiN3PDGOw1yXWpJBHoAembjlbS+F3A9YyB0K7Tqwu3QVzO+f9l46vD54tHuxCuwQUwHTd5MJh0HrVTFCuYTd/B2R9c/B0DrtNfyQWTeAFQYreNLCQ566CJnnCGwSvCI1abLvDh827ZqONWUyfEvcyYMqHXYEtb3rY1uxiWAE7L8n7FmQVWE3QtPvRzxVEdLFwZSBtRM9z/SrspBEv/x4AMS0K3FJaSgkfttf36wUVErMaFgW5RMGGo/ltMvQKlLtnvWtzXIiTTD7g93Qy4csvC4Kvx0o81Wwhm844HdpkvQJZ6+mZIfJKACUq+jbOHlV8YPj9rUPfOx9BRAm5DHDlPd5xHepeTDUD0Zs8yKZT788tZY7uWDbaT0TZaSTUet6ClDWzdLWZIF8nieVAmeBgQngaVODJqtvnNhHYQ3PWP/vXRlRzmbQVprc5aE7hb5Rg1HD3q6UyJZ5WqVmjJ1CcjlGSLlbOCQRD1EqbmFyqLpJCS7nP4paGhdwGhDTDK+laMOqHxnJHeoVgkJcR9IDNMup6IF3LcIpaYOSYqNbRxjwTfLODBQJtmUxU4z5QcwUjdkM+4+ArnSAKEqQ0m/zTOuaOrTUpdeC62yy/mYAw8luJ6BZdUYMF5rq4Ft/a+mh4TDMcwuBTJtkxN5UPG2cW0gMRyC8NQtMshzCUUCq814YwXkyr6F/FB53h2cHtzMVR7x966DHHT960rGSW7nntf7MCgNlEVi5
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(82310400026)(23010399003)(36860700016)(22082099003)(18002099003)(921020)(261026121527099003)(261102123227099003)(10067099003)(261102130727099003)(261022105027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261009223027099003)(261026140227099003)(261021123027099003)(6133799003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	u1TVdv04fmM1yAA67YhJKTsuZbiagQxuXAsvWZWuYOty5QECB6qHXRmPgm0XahnMBwy6/rhTIbEysSNsRH5cptp85EZDFHxWQOew6qagNok4tzABXmHcOPP8VsOYErESKVp/434Teqhz3ust6sxSWSw96VIxcNtP+SvSpxB3SncK0714RSepuUyJMvWb0HMbkFkkXybBiUk3DYS5MYekjvclhvRyLMkmgnJsUP/whWynKrt3So2/ywRVkcmjC02zST+y9uga73UmJVyUsugL6U/18A7QAXKaUJIXHdOTqbmgJDK7Cgry2FOBk5w4mtvnXdd1Vt+lx2llfs5hj8vpTEszkSzQA0KkHCFPZCrgudgqmL3pzSrjvatM+GgmXC8P//rm2YZMaesOxg+1FXksUKpX9EodJEC/6Z5eN9AKvArKjVVtRvffR0fsZl+yTk4O
X-Exchange-RoutingPolicyChecked:
	HxNPTGizwKlMb1AVWRmM2TbjtNPKaeaT1HudOIicAGHNBqv04aE4OUJhuSZmmkueaDvXAFo3GZ+C4+ruyX7GVYHHZTT2QugwE7InGs16wPa9YnkDbhTdZ1LGJzB9kM0otH4S3QFbGmymAzzyvesYE3DtRf3gRAnkTa428ac7ydTus4sZ7dBWlSnekrT/oPGCwbEBC9TfTsPuFQF+1LSvEfQulgukrOmXADfhm7ynjKHwQcN4iMrsPWYXfaSQBRKqIX5P9fYjiNPNpyIeaMHvVpQefFC7U9UJ1SchWWQf6+cDcSqd/O0CJe81LiIFoN7rbXFuTtxqOTlbEFgPnmyVmw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:32:38.7047
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 43ec172c-e8c6-41df-b7cf-08df606ab881
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL6PEPF0006C3DD.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR10MB5861
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfXx093wxZvMM3e
 obm/Z9B6BgnPy4p+G4f2uLIEjZnOx1owTC2AUv1pkZjukKnzBk4cDBEwiugqhIEkCIUBkF9Q1Fw
 UCI9XOnKz020CsNy5qdTg47jLqP3GN/L7VFzRQcoAvmgZtR89/RVI+Dex5u8vk8pnaFx1tFpLBR
 58GNX+YCz8msDw6crLP1f+Vj0Vaqa1cSHVhsvr1tvRb0tPiLzqu2y/88uBWNFAI4BoVGrXbeqJu
 fs6nrWdwdcmdZKzBQeUVUp+1YOLoYldgWgt1jNfbmtMcKQxXk5yzxL9kYm1P7/FXvRtvCYmBCwJ
 WQR50LrV0oAOf+3pW73ENDMu+0gthzVpCd0mFZr/o32BdIId1v6RSRfgT9u9gBnYkjUhWy01+F7
 ycrp6JKbfWzJD5tStJOsJunmPo21pfAs839ABkl1QEJTydFSh6ASUJ+yLb7aILhltYBIUb3bQb/
 jmQ0ffVhVr/UTI654Zw==
X-Proofpoint-ORIG-GUID: _XKenVnDU52b5WgJHXkSHOSmebTsX2nv
X-Proofpoint-GUID: _XKenVnDU52b5WgJHXkSHOSmebTsX2nv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX+LAjatXHlB4s
 hEuFurvhRm9MCO38iGW/VSOzR3FvoOCRUfDkjoajJ0BYDRmLkt7KWes/gqdBnqj6iRkvLWemlaN
 QQuAUSgV20Rm0+hDDBSSuki5gp6o3lA=
X-Authority-Analysis: v=2.4 cv=E9FYNqdl c=1 sm=1 tr=0 ts=6b2ade6f cx=c_pps
 a=YVy+1Oos88+FgPqksjWX8g==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=rAJy1JT-7B8rCVWgDYYA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 adultscore=0 malwarescore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220065

Add an execute_tuning callback to struct spi_controller_mem_ops. The
callback receives a mandatory read op template and an optional write op
template. On success the controller sets max_freq in each provided
template to post_config_max_speed_hz. A callback return of 0 with
max_freq left at zero signals that this specific op variant cannot be
PHY-tuned (e.g. a hardware erratum blocks it), allowing the caller to
try a different variant without treating it as a hard error. The
callback runs with the bus locked, so it issues its calibration ops
through the controller's own exec_op rather than spi_mem_exec_op().

Add the corresponding spi_mem_execute_tuning() wrapper. Like other
mem_ops paths it serialises access with spi_mem_access_start/end for
serialisation and runtime PM, and rejects GPIO CS configurations which
cannot support hardware-level tuning. It also skips ops rated below
post_config_max_speed_hz. Only post_config_max_speed_hz counts as
tuned: on an error, or any other read rate, both templates are left at
zero. mem->tuned is set only when the read op is tuned to that rate.

Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi-mem.c       | 81 +++++++++++++++++++++++++++++++++++++
 include/linux/spi/spi-mem.h | 18 +++++++++
 2 files changed, 99 insertions(+)

diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
index a93214823c28..f0db32c1b75c 100644
--- a/drivers/spi/spi-mem.c
+++ b/drivers/spi/spi-mem.c
@@ -742,6 +742,87 @@ u64 spi_mem_calc_op_duration(struct spi_mem *mem, struct spi_mem_op *op)
 }
 EXPORT_SYMBOL_GPL(spi_mem_calc_op_duration);
 
+/**
+ * spi_mem_execute_tuning() - Execute controller tuning procedure
+ * @mem: the SPI memory device
+ * @read_op: read operation template (mandatory)
+ * @write_op: write operation template (optional, may be NULL)
+ *
+ * Requests the controller to perform tuning for high-speed operation
+ * using the provided op templates. On entry, a non-zero max_freq is the
+ * op's rated limit. On return, max_freq is post_config_max_speed_hz for
+ * each template that was tuned, or zero.
+ *
+ * A @read_op rated below post_config_max_speed_hz is not tuned: 0 is
+ * returned with @read_op->max_freq left at zero, so the caller may try
+ * another variant. A @write_op rated below it is not marked as tuned.
+ * @mem->tuned is set only when @read_op was tuned to
+ * post_config_max_speed_hz, and is cleared on every other outcome.
+ *
+ * Context: Process context. Takes the bus lock, so it must not be called
+ * with it held.
+ *
+ * Return: 0 on success, -EINVAL if @mem or @read_op is NULL,
+ *         -EOPNOTSUPP if no post-config frequency is set or the controller
+ *         doesn't support tuning, or a negative error code on failure.
+ */
+int spi_mem_execute_tuning(struct spi_mem *mem, struct spi_mem_op *read_op,
+			   struct spi_mem_op *write_op)
+{
+	struct spi_controller *ctlr;
+	u32 target, rd_rated, wr_rated = 0;
+	int ret;
+
+	if (!mem || !read_op)
+		return -EINVAL;
+
+	mem->tuned = false;
+	rd_rated = read_op->max_freq;
+	read_op->max_freq = 0;
+	if (write_op) {
+		wr_rated = write_op->max_freq;
+		write_op->max_freq = 0;
+	}
+
+	target = mem->spi->post_config_max_speed_hz;
+	if (!target)
+		return -EOPNOTSUPP;
+
+	ctlr = mem->spi->controller;
+	if (!ctlr->mem_ops || !ctlr->mem_ops->execute_tuning)
+		return -EOPNOTSUPP;
+
+	if (spi_get_csgpiod(mem->spi, 0))
+		return -EOPNOTSUPP;
+
+	/* Never tune an op beyond its rated frequency */
+	if (rd_rated && rd_rated < target)
+		return 0;
+
+	ret = spi_mem_access_start(mem);
+	if (ret)
+		return ret;
+
+	ret = ctlr->mem_ops->execute_tuning(mem, read_op, write_op);
+
+	spi_mem_access_end(mem);
+
+	if (ret || read_op->max_freq != target) {
+		read_op->max_freq = 0;
+		if (write_op)
+			write_op->max_freq = 0;
+		return ret;
+	}
+
+	mem->tuned = true;
+	if (write_op && (write_op->max_freq != target ||
+			 (wr_rated && wr_rated < target)))
+		write_op->max_freq = 0;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(spi_mem_execute_tuning);
+
 static ssize_t spi_mem_no_dirmap_read(struct spi_mem_dirmap_desc *desc,
 				      u64 offs, size_t len, void *buf)
 {
diff --git a/include/linux/spi/spi-mem.h b/include/linux/spi/spi-mem.h
index 5972919ac823..f4cdbd9a7732 100644
--- a/include/linux/spi/spi-mem.h
+++ b/include/linux/spi/spi-mem.h
@@ -355,6 +355,19 @@ static inline void *spi_mem_get_drvdata(struct spi_mem *mem)
  * @poll_status: poll memory device status until (status & mask) == match or
  *               when the timeout has expired. It fills the data buffer with
  *               the last status value.
+ * @execute_tuning: run the controller tuning procedure using the provided
+ *		    read and optional write op templates, whose max_freq is
+ *		    zero on entry. Called with the bus locked: issue
+ *		    calibration ops through the controller's own @exec_op,
+ *		    not spi_mem_exec_op(). On success, set @read_op->max_freq
+ *		    (and @write_op->max_freq when non-NULL) to
+ *		    post_config_max_speed_hz; any other rate is treated as not
+ *		    tuned. Return a negative errno on error, or -EOPNOTSUPP if
+ *		    the controller has no tuning capability at all. Return 0
+ *		    with @read_op->max_freq left at zero to signal that this
+ *		    specific op cannot be PHY-tuned (e.g. a hardware erratum
+ *		    blocks it) but another variant may succeed; the caller will
+ *		    iterate remaining op variants.
  *
  * This interface should be implemented by SPI controllers providing an
  * high-level interface to execute SPI memory operation, which is usually the
@@ -385,6 +398,8 @@ struct spi_controller_mem_ops {
 			   unsigned long initial_delay_us,
 			   unsigned long polling_rate_us,
 			   unsigned long timeout_ms);
+	int (*execute_tuning)(struct spi_mem *mem, struct spi_mem_op *read_op,
+			      struct spi_mem_op *write_op);
 };
 
 /**
@@ -481,6 +496,9 @@ int spi_mem_adjust_op_size(struct spi_mem *mem, struct spi_mem_op *op);
 void spi_mem_adjust_op_freq(struct spi_mem *mem, struct spi_mem_op *op);
 u64 spi_mem_calc_op_duration(struct spi_mem *mem, struct spi_mem_op *op);
 
+int spi_mem_execute_tuning(struct spi_mem *mem, struct spi_mem_op *read_op,
+			   struct spi_mem_op *write_op);
+
 bool spi_mem_supports_op(struct spi_mem *mem,
 			 const struct spi_mem_op *op);
 
-- 
2.34.1

