Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691129;
	b=EmDP+zGDbBr3RaaISmwLOVhF7hgxFlccRS93fDERi1UUsDi+W13xzk36afz/q17UuKsC
	 DInye6e+h3NZ/IFJZ3XbpsSMK1+kNLj04vWHCYY1gQGaacBp/XR/jIrAFjTzmjGezP3Dw
	 YtiD4LASZozjDvGR2pZAah1QnweBaiTA4G4YhPL0zugPMfK3jZ6g3i9qbUJ1KXJmlJ6W3
	 LjBNGjQja3ly24r7eDaogA4d+NvHa5Ud/kv+8TAF5coJ5ezXIc2XaShy2u3k5yAuBsTb+
	 tKkTlh7cnhp7S5Y0LJf8gFqYFuIIVZM6D2SUWHR5cOvie3srzB7Pb6aZjfnFvH9qn4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691129;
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
	bh=E/TDLIwjJnKGpTd9eRl8xS1I6Qx7GySTK9jS4KQEjz4=;
	b=okzy22nW1Faf3+m3kKCo6M/7Toyl5kmeJ6L34WRVFb+DVIyiKaIcjnDPmUE3wx1HMKiF
	 QYx9WEhABkKpDCtoFlWIWjbq+aB5TNq1kEpo/fcUGblMd1mkJTTR5QOGgC+G02wdhGN28
	 +2EsmXtX2WEahGJhI/34HJpPABhjDGIGn9QNnacaerOfVvia1zRlVGLkpkFX1M2kCiVdg
	 VtvigEhPHcXzFMQOWgIcP15Xla/S6xW6LP4w8Cv6PFV21lY7FPHvpwopqOhl+v1AnDBf7
	 8949Kc5OVRdwsm1bz9sm94q/khqFsF/ElvZwJnBaL0fH5b1d9P2NDvGIeNJN7OyYKVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="iJCwXhk/";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=rCP83zTU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98454606A683;
	Thu, 31 Dec 2026 04:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98454606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=iJCwXhk/;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=rCP83zTU
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BV1p2VQ826713;
	Wed, 30 Dec 2026 22:25:08 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=E/TDLIwjJnKGpTd9eRl8xS1I6Qx7GySTK9jS4KQEj
	z4=; b=iJCwXhk/zGztX0j7n8WYYtPhJfiFvQz0rjg6dHC3FliAN00+9uKoRAHSn
	ieoGSiGsiJ/mva4+DMorBJThKbpqH4cbTsT/3I1VNsoURqEEOOi4mnpCNYM5QDfK
	EbAun/WxIr9yTqXflSfznPTS7babbFw1dRSRtLrlb00WlhxpH0xfS4V4pnfu6Ftc
	WxWObMjRlojMeukwcXlgY7e5IZm4wTB4XiGAnhQ+MR3FR4gfXOmw3kD5m56DEQVk
	aJzQ3D8+X9ILUAMObZPNRcpjDxBcR18O5NtzTkR1UJwAeQ87icrpalx/3PBiYwD4
	3y+cQFzwufTaXbfxjS3hFV7bspE1g==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011018.outbound.protection.outlook.com [40.107.208.18])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jwdrfgghd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:25:08 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=If894WOR7d+nwMxAmaygyIH1EGwE4djo+6PkZvlwR4VqBUCoWB6N3Eincbn2rk8tT9EAmAt+AEKu6JPlhcrvA0LxzUs1/yXijg1kDeLAQNgO9DSWCeiwGlF0qpIbm7vtQNqBQ8BQ1Bk7dpiqyRJWOt4SYBIWIbomapw5g1SdxmdTICZIQPCCcAr4pBkEJ+DDJJkBd1k/dukAHZZAD8Bo5VlDI/2xCdH3wQtdheqJfmC/pg1tBhT1BVv+EpzwlU574eK9YMzwdvQk0AkSBXDnwLjCZ6cXGGURM3m96PB+A+qqvbkbgdkmwKYW/nvSQPrz1B57NBK+vsfAADLQ3BEMXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E/TDLIwjJnKGpTd9eRl8xS1I6Qx7GySTK9jS4KQEjz4=;
 b=gWsmiLa6mXg7Ts4NqZ/u9Ve8Pe3yI6uIg4iDI4xhisTOcfQgl4Uyq4C7mf0WJwJGVOEL6QRqCeUf14Qcrr+Lzue5Uh8Q6RD9FQlYEA2ZoY5QmuzhCnkb8627IOwhnNGoirP7HgYdkwK3kx2zVzJnDBTI09Hss1qHtbhVppBYIqTJU1SPYBchFpILQf618X2b+6EXfDhtL6SKbK5HRxsZ3ThaPF+kY4bnVTHWJuufuabh0BGEi62QbLK1JnpQWEvUuBh9XoYuhxSV7JJw7U6TuNoXmvDpx9Tbb0hUIG3qqL5Rd7y+NETXoSkBfi90jYard2hS2LdK2K0aIoVayYFBPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E/TDLIwjJnKGpTd9eRl8xS1I6Qx7GySTK9jS4KQEjz4=;
 b=rCP83zTU36YUyBQi15TFf1rsJytkkMVAfqx7EnWhYHnIzofrRU8ZEoK33XkDLTlfu3MmRzzne+CQsuiFn8MCZWIgkOaCT5DkNCgADmM1SgA6EoesWZ++1UP0aZxJzpL7P5hYbqR4d6DFPc/ByksSzeFOedArz1k0ftG3gnLuJa0=
Received: from CH2PR08CA0027.namprd08.prod.outlook.com (2603:10b6:610:5a::37)
 by LV3PR10MB7722.namprd10.prod.outlook.com (2603:10b6:408:1bb::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Thu, 31 Dec
 2026 04:25:04 +0000
Received: from DS2PEPF00007105.namprd05.prod.outlook.com
 (2603:10b6:610:5a:cafe::36) by CH2PR08CA0027.outlook.office365.com
 (2603:10b6:610:5a::37) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Thu, 31
 Dec 2026 04:25:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 DS2PEPF00007105.mail.protection.outlook.com (10.167.23.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 04:25:02 +0000
Received: from DFLE205.ent.ti.com (10.64.6.63) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:24:26 -0600
Received: from DFLE202.ent.ti.com (10.64.6.60) by DFLE205.ent.ti.com
 (10.64.6.63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:24:26 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 22:24:26 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV4NnCS3872643;
	Wed, 30 Dec 2026 22:24:20 -0600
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
Subject: [PATCH v13 05/19] spi: spi-mem: add execute_tuning callback and spi_mem_execute_tuning()
Date: Thu, 31 Dec 2026 09:53:30 +0530
Message-ID: <20261231042344.2052320-6-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00007105:EE_|LV3PR10MB7722:EE_
X-MS-Office365-Filtering-Correlation-Id: 9dfebab8-014c-42d9-b66b-08df66f60a3e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|82310400026|7416014|23010399003|36860700016|1800799024|56012099006|6133799003|18002099003|22082099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261102130727099003|261009223027099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|921020|10067099003;
X-Microsoft-Antispam-Message-Info:
	HMNy6ir3YdWnzOlvd0KrUPpmxvHzIelkVeiog2dkXmN999zLXOoQ52vlE+0y25shjSoVi/mgZPqr0sFN2onogb93RS5lgKo3JZ7ZbLqH+vi5jIw+0OSac6kR5u5ztBf0ZlbyvrjFHhx6zR8W3J/s253vgcYBVn7qgkqGCjzIPGEVMSojQ4u+QVR7YoQdCsm09Y8c3WEqWnNnWNab9NrYCy4APew+3WGDUIbwoGpJ8vT3QRk3xX0tBWdzIwbMDLL5Q9IUKFF0osD0xDCRuBqbk4wmH+gbr5KqYn+hqzYbyeGqNeS8zVne/Za3+VWT7VOPnTqRb7hm+tjLv2FL1w+bzdmxE4738usuG6iHFskXHQzpfrJzeZtoU6hReqIgAFl45584sHJthIZ/OkNOLXQm3PAXGYTiUGMFJwZN7JHIsAoBrMsbMEDLdXIRJHOC4yGtlra2UZe2FiTf0smYmnPBGn9C8ZBEQIlhzf9BJXfZ9GCiRCAcXEuc/Y6SDsExUkAIwglHTIk/g/VF/n4RbKFin1OqagjuXD5PBdlXRf+DsBhuKQ+aFiff4gF1jiDsc4kiclGyWzm6XU1jJWOuSA0q76ZAQUVZe+JpHEcmJXvxsoF1FtElXEw9rPHMYp/qjK013KWScLsM3gdHvoatQCxxhsv3DZB0HDY0Az1j3JGPSJDfjrkIsGhCldJVruE9yRjpOdUHBRhJkAw2BZ0UTheRM4TN+1UDRAl5/pjGRg8VxRcuxL1EOVT5gTmVDy930/Do
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(82310400026)(7416014)(23010399003)(36860700016)(1800799024)(56012099006)(6133799003)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261102130727099003)(261009223027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(921020)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	otKQuZYBLzEfMrZg0rl86LDU75CsR+RixEORt6O3MMS73iEqBXKDj4annS2XTa3aJLBqXULC3abfLXPXUQp3pA6ZWSyTVJX+T8FhPhejhslZNhTD7pFobe6+fFiJ3nRyiIYlG3GDgwdc7Fhm06a2cdF9IZi30pHDFXKZ7JdJe2uIQTlegvqY/5MmLjFXQufkqYIeNY/tzPEmBHrGhAzVnGgNZFuvaHxKO1bJRtRkk2fVaQgRymgJ4UyF9cSyRL0ScvzdLuMReXjLlphojoVy4qe2rQB8GmGFC6j0D+5fLiCCkV/174+dtLHx/zwgFR2vy/dDb7iEzYW9PMSLlFxa1wv82Bza182XtcyMynTfePXmn+5/UulXqGVOZiFe67jhAFhx/cufFuKo4oTu0fucjxsK7h7pw8sq9ItK4/rU5GdWlwebhS50H1diZYlH7F+3
X-Exchange-RoutingPolicyChecked:
	gs5l/8OPE5HTD7OYWv83H1nzZ+eMw6C2QoLPu/j7qeGIeXstgfjQzCgISnjMqv5AppBwJBjFXho+HjBmD8k5LSVGSctOFFwvpCM7dMvNm7x4PTc2a6BCsP1Epi9CWaQEOD/yOYVHT2Se0zB5MNGxRXoiEBOTIcaAogIHw8/yMMeexckbZtJHqvq91MMKvQaQSXNfCCkg0UJecOnDDgLN5dxlCBXt1wVe1hlhv+gTN+ylyhjk1HqLZ8mAju4/49lsOxuEzPNpueXq7j/7ZMIGizfhz7H8XldlaNDxYB9ZRcGEaMJRZsUeuGT2Hc/X1uFMHIcHsooCbpFXXAdg9RXJ1w==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:25:02.8769
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9dfebab8-014c-42d9-b66b-08df66f60a3e
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00007105.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB7722
X-Authority-Analysis: v=2.4 cv=NsVE4MdJ c=1 sm=1 tr=0 ts=6b35d924 cx=c_pps
 a=6KAf8mVNDH8Ped3ZwZ6wqA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=sozttTNsAAAA:8 a=rAJy1JT-7B8rCVWgDYYA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX1GTmfyjuUnRq
 DjTFgPIcxIsswzr1kmWNrFinusuGDL7WI8N3txAScBZwLxb2R8ytzCHGeTKuYLIDOW3WCtfKfom
 jOF87q102eR0pGO9M0WqgcpiMQ6L6h4=
X-Proofpoint-GUID: 2GNspf4FNT_vVVExmlXUzbdpSOiuLdtO
X-Proofpoint-ORIG-GUID: 2GNspf4FNT_vVVExmlXUzbdpSOiuLdtO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX9cC0ZOx0KY25
 Zg0EHBfinp2Q2skm7J9QkxVggnRo+yBuMiY3qe3TnMVN2zQ/YZ6u2L/Jvs/xm+kIm5Utnq6soZi
 99xmYacsuIn2oJNJu6E1rhJzk9tlbrbup8Jb9J+R1Ku8Ag9zrBJEE+Y+ByrC2+ZcX7i/sXTU5ph
 ZzU9lLykj02oYBTKeepybD5fajdnPH7h3CJwvMsRD3iJxaxqyTRYX4Z8DECJWlDC8AbsZxQ+y0q
 Eg01DxCmH90cvMQ3PGXIo1LEmiBzROYDiDbNpRyfGiUKtji8R7HqJBhtxPwWmhJ0hSwu1CUx75l
 FP78J0bpZyNIzBhmmAMSoCZgE7PxELel+gEJ16ROLIH+ZdMDJLHjrvMaSu/Lv8QImG/nXtgo2eP
 KL4gXI6xgaLtdGBXsVI4gv6PKwQUwXcbhpZfk7zuA/FEOE97jlWOuoUeCnT1JiCfAVVCD7Cgf6V
 b7vx0GAazEeMp68YZjQ==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 priorityscore=1501 clxscore=1015
 malwarescore=0 adultscore=0 phishscore=0 spamscore=0 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310017

Add an execute_tuning callback to struct spi_controller_mem_ops. The
callback receives a mandatory read op template and an optional write op
template. On success the controller sets max_freq in each provided
template to post_config_max_speed_hz. A callback return of 0 with
max_freq left at zero signals that this specific op variant cannot be
tuned (e.g. a hardware erratum blocks it), allowing the caller to try a
different variant without treating it as a hard error. The callback runs
with the bus locked, so it issues its calibration ops through the
controller's own exec_op rather than spi_mem_exec_op().

Add the corresponding spi_mem_execute_tuning() wrapper. Like other
mem_ops paths it uses spi_mem_access_start/end for serialisation and
runtime PM, and rejects GPIO CS configurations which cannot support
hardware-level tuning. It also skips ops rated below
post_config_max_speed_hz. Only post_config_max_speed_hz counts as
tuned: on an error, or any other read rate, both templates are left at
zero. mem->tuned is set only when the read op is tuned to that rate.

Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi-mem.c       | 83 +++++++++++++++++++++++++++++++++++++
 include/linux/spi/spi-mem.h | 18 ++++++++
 2 files changed, 101 insertions(+)

diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
index ea7bce523ec3..46c9af793fd2 100644
--- a/drivers/spi/spi-mem.c
+++ b/drivers/spi/spi-mem.c
@@ -756,6 +756,89 @@ u64 spi_mem_calc_op_duration(struct spi_mem *mem, struct spi_mem_op *op)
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
+ * @mem->tuned is cleared on entry and set only when @read_op was tuned
+ * to post_config_max_speed_hz.
+ *
+ * Context: Process context. Takes the bus lock, so it must not be called
+ * with it held.
+ *
+ * Return: 0 when the tuning request completed, with @read_op->max_freq
+ *         telling whether @read_op was tuned; -EINVAL if @mem or @read_op
+ *         is NULL; -EOPNOTSUPP if no post-config frequency is set, the
+ *         controller doesn't support tuning or the chip select is a GPIO;
+ *         or a negative error code on failure.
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
index 5972919ac823..930c2c98420d 100644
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
+ *		    specific op cannot be tuned (e.g. a hardware erratum
+ *		    blocks it) but another variant may succeed, which the
+ *		    caller may try.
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

