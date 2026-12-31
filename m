Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691211;
	b=lBobMVMpKraa2fVtnpGQ5gvCJgPKfjwauLz9gnRJz6/TK3nNxngp2abObMw+ms1zJ2CF
	 MJacA1eX41ZpErDW6BxIgrqiOHFHP0FbI0hME3C37Whhl2onWwQc051iUOPaBVl6dtc50
	 lDQn8jWgUroBzx0GddRb3ZOEqxt8Gfgh/ScpukfQNCHI5G1hvDPtO/83Ske9lmqSPvf++
	 +79KBzTCQVuxHFgD+tuBPn9VPNtaXq9GvszHSXZzRsrOoM+f693kXppbCr5xrSDZKMBN2
	 umtoQ9I/zG4+5L1TTSUh0Jto4iDVFdO7rcI+DAvqRLWZN7R/sRXXN5hKQnBOMjlEljQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691211;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EMsJX71xHlP6A29Bsv7pr+yDrp+8tp5M4FAWvxDvaXY=;
	b=tbQSLea/BOUqU9D77cHbAKpu9o6uy1CaomvWB4TwZ9zNY02QO8Dpm5c/OY/QIV99eunO
	 LaLfn+12Z2uFrnbuJ9TKyX1s5i175c7YFzsfm8SghFa8x7XNdAIb3KmLv4tw0eumDaue6
	 TUnhIxhoJDeZDik2i8poSsfizoyHsI1q2dEsRiuxBl+hOKAfN3+nuFyF7k2i+p7GrJUKI
	 ILQvWdbPkDeu9tWY114DrQq11nBpFgU511guomz6BQ4Z9xSHCqS+8kv/BaZ9qBo++VtHX
	 VE+FnuWDG/VTR7oTXRbw0BopMgVA0XpJKFExAkpBAbRpWAbSxpzwt0f258G+ku8lLgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LzqZMZwJ;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=IY8ambpw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65499606A684;
	Thu, 31 Dec 2026 04:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65499606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LzqZMZwJ;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=IY8ambpw
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BV1pAdw826918;
	Wed, 30 Dec 2026 22:26:29 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=EMsJX71xHlP6A29Bsv7pr+yDrp+8tp5M4FAWvxDva
	XY=; b=LzqZMZwJpkrmUpBt9SnXbYDRfrK6zZqlZmh8bzGeJdjcFcOVFJ7Rsg1hs
	nBw4vC4bn4DR8gF3TgCqiHyJMtr8m3kaF/sTCqMiGHNQUheJm3XUP/BVlvivfDq6
	CCFrrytHc4HbwqY67ka1+LDmbR88JCcW0lNEfAFj6ICDynbZT98dCxk9h+HeX3LO
	cyofTY0bzk/Zgi5v7keXPE1wEh8QJSNXXzhophsWB25cMGuruODqC/tka9gZMYw8
	UNC8F0xagbeidDVk0361f+k1UP5CX6CcgtzQFHkGfz20L+gtK3G7wTsbyyRihLEg
	f1TeYqgxpOTMxTRcQeZmWP80NBQXA==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013031.outbound.protection.outlook.com [40.93.201.31])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jwdrfggq9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:26:29 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UCThKK/jBCfsRKeCDbzaU81fCaRNuwszRUeFD/KY3q2tMG8KAmlrrHPGvOTP0FTjttKSfePJUwhxFdxHkk0zq/4Fke+q2qFsFMW65btyp9xTpLD87tPap86Nfj4azPnYbwzkg60S7TIM2/Dj/GKOYTfl9iUnUaf+v52wYmfMsGKVukQtH97eu7pZBInPwOE2ndL9qApvkMzzYfG0vkp2Wi2ZucoUckUqtRnoob6yddSpCTalIRmlSshBq8s33cQstS06SqGJe2mIZ5A5f7eY+ac0N3eeNtniMorbeFgYvhewxUjkNDqPy7cB0eQXebxf8V4HmYV7OCkZONRRXDVziA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EMsJX71xHlP6A29Bsv7pr+yDrp+8tp5M4FAWvxDvaXY=;
 b=mb+DtTC+dVFM7orMWenMxgZg2v92YS/TDznDo9iCKkXrOcX9EaNR0B0FgTMuaXt0WssIiy+fvHbQKoN4/7VH10TOCXiQqmki4ivd68jOLjqgxYOhKuSt+7Y/6f2WsK+qwSPRVEdVDPqUilE/E4jzA9CI07qJPZD4BIMnrfYMo5g6YrIKR3L4k8O8VyfLFF4ONXp0SbEy778aiedCnYRYcCjEVEdFvSq/cK0RFPLAnXmeCnm2EPccw54/1tcbVIVwlXysSwjcXjPvq/49xXy5z8PAXMejibJ+WABq/fGLB4zpmAwDZNmrjekoRoTcPNKW2HyfSELRlDJMXLa/jVQKow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EMsJX71xHlP6A29Bsv7pr+yDrp+8tp5M4FAWvxDvaXY=;
 b=IY8ambpwsB53VDXDsKLUhNwntHOvEVvydvSmeZVoUme00+ug2EqWp65lwJpwNabaT3PrbE9CV/ow7ZR8jmr2HCHp++AWmiCYGf/Fw7tJcQ5tDAM1/KoUKVPUTDRJFnClqJC0ii5D0147l5s6BaHJpEU5Lf5u9Hl5Y5I+XsYN0/Y=
Received: from CY5PR15CA0130.namprd15.prod.outlook.com (2603:10b6:930:68::21)
 by CY5PR10MB6237.namprd10.prod.outlook.com (2603:10b6:930:43::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 04:26:25 +0000
Received: from CY8PEPF00000057.namprd21.prod.outlook.com
 (2603:10b6:930:68:cafe::40) by CY5PR15CA0130.outlook.office365.com
 (2603:10b6:930:68::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 04:26:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CY8PEPF00000057.mail.protection.outlook.com (10.167.247.20) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Thu, 31 Dec 2026 04:26:22 +0000
Received: from DFLE201.ent.ti.com (10.64.6.59) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:25:46 -0600
Received: from DFLE212.ent.ti.com (10.64.6.70) by DFLE201.ent.ti.com
 (10.64.6.59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:25:45 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE212.ent.ti.com
 (10.64.6.70) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 22:25:45 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV4NnCf3872643;
	Wed, 30 Dec 2026 22:25:40 -0600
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
Subject: [PATCH v13 18/19] mtd: spi-nor: run controller optimization before dirmap creation
Date: Thu, 31 Dec 2026 09:53:43 +0530
Message-ID: <20261231042344.2052320-19-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: CY8PEPF00000057:EE_|CY5PR10MB6237:EE_
X-MS-Office365-Filtering-Correlation-Id: 57a25655-236b-4d27-2fc1-08df66f639e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|261223233116899003|1800799024|23010399003|82310400026|7416014|22082099003|18002099003|261022105027099003|10067099003|261021123027099003|261028144727099003|261102123227099003|261021121427099003|261009223027099003|921020|261026140227099003|261022075727099003|6133799003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	vjMAC8txGqcPC3K3PxA6JYgoTKVkcJk3CSHDVsKrCQFaAg4QnnotXLB0o7IiLmKVIdEpcEQK3k/NbOy+tSE01ayr7RKSPdUDo2eBY/WON3D0C+Fa7oS84J/Bj6Qo94p5aIATaWm8kpVwjP7ZD1Tr93mmJ1uAt2Bepk/QVzOCJ1Z5RxfKZrusNhS4U3JEIVvPQ2Ky8m5ziSHwU0VjKGMNGG5rS2u1sADNTIjfEv08NhvVB5QOxcH+U5pbh1rSJK9hJUWzLMM7+Ds82p8BjTZZ6yV3IvhYrmLESjMn43G6YLUeKWX4mjEU0rkMs2t6kGL4+VYQ+T+CONoDKincPKf6K9knvojy6o1wZx6o50jS8pR8FWf3K7L5Os2tb4TQpLD25RDBQ5beE7obUY5CTNiuuWJF+1CV103N9ciRRj0UVrgtptJi01gbe/4nb8dz3bdyfY54D5jfmkUwrulj8BcXDS29Nw95CXiBYyegBXBx7oNitatKh2c40ViU82yoRTSAwwLhK/gBNjf+xtS9IKmNJo5JSNYDCM5d/9YgYkfnrvM6VH3h4AqZEMP/4l3yVRCXO8YrspQq/RchBWh+tzQYcmdFkXS1sE0GXG83vh1guZFPt0v/kUHbd7hk7GTGtLIagwhdK1MT0jGXJeE5c0lN4/fKYK1O4fHZKp2fAQo7L8Yc6jsCDpZTjRjRaFZ2YjRHRXmL02BbjVA0Vw3PQuBujGjvza+yw8AHgolocLFEIArraWvxgLEvW2gI/Loo5dFc
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(376014)(261223233116899003)(1800799024)(23010399003)(82310400026)(7416014)(22082099003)(18002099003)(261022105027099003)(10067099003)(261021123027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261009223027099003)(921020)(261026140227099003)(261022075727099003)(6133799003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	EiiQoQIG7Iiam45PoJNvb3p0t3E/PM2NsO2yg8ss83/T/Eu0fu8d96SspTIAn4mzcMeAsD0PmV38K1sj/uyMb/umfo/xxoqo/lMymWzkl+Cvleic+6xE9Rq+1DNsPq+IS0LM9vNy84oxAByUQw70KmnIea89grqCfI3AkEE2hDbJ3nnbTHu94GPd+JiwB6ocS2y/EmMFazdA6OQVeQ79ECC0emQlvNcZxtOI2aiYuy77QhbhEnZ/sJQ5tYLYsdHaI4uwaAV0zGHR3fXiFK9h5cdFCumJx90OzrTs/UoKca8g4obMapGcHY7tI+xImDdp6zDaUXbnmwvKH8shqwMzhNg0U5dLzjr2pWKMo0P5kuR/6p2FPFJjjDcBMD/O0BgY8290CSUptmF/phPRnNuhV+kdsUDXbYZA2vGkF8Uzh6uv1gvZY86CDvYLisP3np6l
X-Exchange-RoutingPolicyChecked:
	LFiRc2tsF4G1fnRqnlLtLHWFvVBM9UGrAa5ew4NmYSUo9dmhOaXJMzIZyCPX0wACua1h7GvDS1MVZ/FscpwazjudVwqO3ugCTM+MO2Y1E3LfM89gPAm2Vc/41KrbRq5dmtgswtaZknteNa1/mCf5PlK+55Ym6VRJ00xEmJx3FauddZaQr0LoI4Nip+hMWx3NG5JmqQ9HfKAlfN/2dttHSaHtLXsKxvYBCh/fny4siQjLor4HyKLi7UYAEWWQQ7AWlhVrUgcdyZzxarSCsQB+PooJmNBl9Dy6qtdQFPs9ePLoEX82D/KtZkhubg5oBFFKwZJj9sdT7UL3UUeErBsvjw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:26:22.8549
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 57a25655-236b-4d27-2fc1-08df66f639e9
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY8PEPF00000057.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6237
X-Authority-Analysis: v=2.4 cv=NsVE4MdJ c=1 sm=1 tr=0 ts=6b35d975 cx=c_pps
 a=7NCjPUurWbS4kF9YcBnZ4Q==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=sozttTNsAAAA:8 a=u42OjskYGR_h9ggRQA8A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX1fn8N2KRwdW6
 9TokrBds6UxeXXqppZ/Z2dlNm2QFJRGTcTdOfdwQKfzdj6RCYRKlSbmXeXYLIUZOy7MLlcEzUWF
 jBg1I3R6fPsHC5fu4n2GWJTCDUJPO1k=
X-Proofpoint-GUID: ZBScujb1h97qQCvLP_lAPpI12llsRetd
X-Proofpoint-ORIG-GUID: ZBScujb1h97qQCvLP_lAPpI12llsRetd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX28SACw7syQ1C
 DTUSoi2qZozioUX4lPfEiElL31S9kV/iJs3/fJdI5tRN3RnJSuUswG1XL10ldq3qD3U/kOOf+ar
 s5IcN5OykOHKXjro3nMex4OcHTGF6TeBunWfjd2u8dt9IUAOb/d+wp1wEkzMcnECCa0A2kPI9a6
 1MpQVZAv3iqjOHq1kLNeh/vWpvpr5HKblFGlPXsNfXCVBv3aoLzpjId97LLRexvUFkiNyfWjKuo
 SdT3l/H33hSp2QHxfVRE2rKQtvw91+MzGhCjJkpi7LuuMj0HvMK6hONZ04BAnfjLh3Qq7MZG4Q0
 jWKCyxaQvnssOX7G90yw18yKelb4egkfdRVZuVgH5lh53UL+4xhfYvp7I3jIs0PHDNsg8DtUGeI
 AgQg6aqKzK7oSpZ0VjsWS0EFq9CwzxNSZgRwiq8fKMcmaRoKuSJyma64+jVF3BQaqvUqFUPwlAx
 EooRBJJtkEylA7yBMeQ==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 priorityscore=1501 clxscore=1015
 malwarescore=0 adultscore=0 phishscore=0 spamscore=0 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310017

Run controller optimization in spi_nor_probe() before creating dirmaps
so the validated frequency is available at dirmap construction time.

Store the configured read op template in nor->max_read_op and pass it
to spi_mem_execute_tuning(). On success the controller sets
max_read_op.max_freq to the calibrated rate.

spi_nor_spimem_get_read_op() propagates nor->max_read_op.max_freq into
an op only when that op is still the one that was tuned: same opcode,
cmd/addr/data buswidth, addr.nbytes, dummy count and DTR-ness. Code such
as spi_nor_otp_read_secr() temporarily overrides
nor->read_opcode/read_proto/read_dummy before spi_nor_read_data() to
read a security register; without this check, the calibrated frequency
would be applied to that unrelated, uncalibrated op and could corrupt
the read. The read dirmap template, through which all regular reads go,
matches and gets the validated frequency.

Optimization failure is non-fatal; the device operates at the
conservative base rate. Controllers without tuning support, and devices
without spi-max-post-config-frequency-hz, are unaffected:
spi_mem_execute_tuning() returns -EOPNOTSUPP before any bus access and
max_freq stays 0. No write op is passed, so page programs stay at the
base rate. Tuning runs once spi_nor_scan() has put the flash in its
final address and protocol mode, which spi_nor_resume() restores.

Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/mtd/spi-nor/core.c  | 32 +++++++++++++++++++++++++++++++-
 include/linux/mtd/spi-nor.h |  4 ++++
 2 files changed, 35 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
index 401cc3af07b6..ddc5eefedb53 100644
--- a/drivers/mtd/spi-nor/core.c
+++ b/drivers/mtd/spi-nor/core.c
@@ -195,7 +195,8 @@ static int spi_nor_controller_ops_erase(struct spi_nor *nor, loff_t offs)
  * data.nbytes.
  *
  * Return: a spi_mem_op with the command, address format, dummy cycles,
- * and data buswidth configured for @nor.
+ * and data buswidth configured for @nor, and the tuned max_freq if it
+ * matches nor->max_read_op.
  */
 static struct spi_mem_op spi_nor_spimem_get_read_op(struct spi_nor *nor)
 {
@@ -216,6 +217,24 @@ static struct spi_mem_op spi_nor_spimem_get_read_op(struct spi_nor *nor)
 	if (spi_nor_protocol_is_dtr(nor->read_proto))
 		op.dummy.nbytes *= 2;
 
+	/*
+	 * Propagate the validated frequency only if this op is still the one
+	 * that was actually tuned. Code such as spi_nor_otp_read_secr()
+	 * temporarily overrides read_opcode/read_proto/read_dummy;
+	 * applying the calibrated frequency to that op would run it too fast
+	 * for its own (uncalibrated) timing.
+	 */
+	if (op.cmd.opcode == nor->max_read_op.cmd.opcode &&
+	    op.cmd.buswidth == nor->max_read_op.cmd.buswidth &&
+	    op.cmd.dtr == nor->max_read_op.cmd.dtr &&
+	    op.addr.nbytes == nor->max_read_op.addr.nbytes &&
+	    op.addr.buswidth == nor->max_read_op.addr.buswidth &&
+	    op.addr.dtr == nor->max_read_op.addr.dtr &&
+	    op.dummy.nbytes == nor->max_read_op.dummy.nbytes &&
+	    op.data.buswidth == nor->max_read_op.data.buswidth &&
+	    op.data.dtr == nor->max_read_op.data.dtr)
+		op.max_freq = nor->max_read_op.max_freq;
+
 	return op;
 }
 
@@ -3692,6 +3711,17 @@ static int spi_nor_probe(struct spi_mem *spimem)
 			return -ENOMEM;
 	}
 
+	/*
+	 * Populate the persistent template and run controller tuning before
+	 * dirmap creation so the validated frequency feeds into the dirmap op.
+	 * Tuning failure is non-fatal; the device operates at base speed.
+	 */
+	nor->max_read_op = spi_nor_spimem_get_read_op(nor);
+
+	ret = spi_mem_execute_tuning(spimem, &nor->max_read_op, NULL);
+	if (ret && ret != -EOPNOTSUPP)
+		dev_dbg(dev, "Controller optimization failed: %d\n", ret);
+
 	ret = spi_nor_create_read_dirmap(nor);
 	if (ret)
 		return ret;
diff --git a/include/linux/mtd/spi-nor.h b/include/linux/mtd/spi-nor.h
index b3e3c6b10186..1f8aff53a2a8 100644
--- a/include/linux/mtd/spi-nor.h
+++ b/include/linux/mtd/spi-nor.h
@@ -374,6 +374,8 @@ struct spi_nor_flash_parameter;
  *                      settings that can be overwritten by the spi_nor_fixups
  *                      hooks, or dynamically when parsing the SFDP tables.
  * @dirmap:		pointers to struct spi_mem_dirmap_desc for reads/writes.
+ * @max_read_op:	persistent read op template updated by execute_tuning
+ *			with the validated operating speed.
  * @priv:		pointer to the private data
  */
 struct spi_nor {
@@ -416,6 +418,8 @@ struct spi_nor {
 		struct spi_mem_dirmap_desc *wdesc;
 	} dirmap;
 
+	struct spi_mem_op max_read_op;
+
 	void *priv;
 };
 
-- 
2.34.1

