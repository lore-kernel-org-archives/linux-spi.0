Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797971591;
	b=MhneBLkAGD6eS4U9Gt0VQ3SS81hYhnw06vdcMtPmf8+6L3vh9J0p0iGN5C/bKIg3b9tJ
	 334bzNBi3UECVtcbY225zz3hfsObZlq3rkCGKhzHKvONSUwIWs15N/T7+hKr/p3K8MkZD
	 OyTefpRAI1YCMBNiR/zZDZ42DE+k+wRPosKeV6LtGnuTHqxo2/8r/mTehz3u8sVWDQgOQ
	 lcjYEmF7zqn9MvACxQicfC59BWlCENLMHglf/u47axb9uhSIiKqPmMShXexVr38HyioSv
	 YMXS+WAr1f5nDeR12iZbc8PDkRcTsfV9wbzkKd8VsKVQVFl7c1wHTZ9J8hFlrLyOBbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971591;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=v3b4caZKNehMzDiO5e3jfsEeKUxrSkLhzxjfyY9osts=;
	b=uRB1xq0QlE98OeAbQlCortq5/00L6jQiyjUx0+QqDR2VUOByGTvRSbEHLUzErA3rpLNM
	 UQNm+vho7jefTgQ10JkIjo+scutUqPfPXTT9xK7WTYh1ItTHZkJ5n8baig7qTQmb1AgZz
	 m8rPyycq928PfikEF0b2p11ShJH7vSn+UOhEY/dcj8YJriOinvAk61Cq2jEPnSC1lt/ro
	 4Mj2lo5Beh+4eISoymZh37Tmp75AxJJhEyO4S1Vzos27xSXbJ6SEGRxmgqO4emsIIm6qZ
	 1TezTOfGeMw3+Hj8qfuQcZhtCutgq4mIjPPrnORYZFHO5RiJqatLo2ZePDaU7Pu0iaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=EdM15AAg;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=d9N1lzoj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51DB6606A682;
	Tue, 22 Dec 2026 20:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51DB6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=EdM15AAg;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=d9N1lzoj
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMJjvpo642481;
	Tue, 22 Dec 2026 14:32:51 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=v3b4caZKNehMzDiO5e3jfsEeKUxrSkLhzxjfyY9os
	ts=; b=EdM15AAg5bk4ztRg0zFqueAXNKGA74s7u9B5pWPlsogUAgEodIrxJKw+h
	JA1+0pblqmhxqUSFux9WJali2foC8Ld3EyWW4CO7hVBhOJqfR+ysfgjcjphgziU0
	V+MM2xDwxqcanicMb7rCbNlDAbsIRTTNUxVlMXIlaA9ZSiCTCfTzsmVz/wzl3X6U
	JePa2hVEkE3z232HUGmFVuxZbKJrLYC/Z01tNytRBabKwdc3jG1uQr6V6IiE44tG
	O6KGxobK7k9ca76GkYvZe7I2ac7aaAUkUQ2i0W+zObZeCagaam3iNIpX9W7PVU/n
	uakiUQimARIvG85Vh+ra7Icy7WYJQ==
Received: from dm5pr21cu001.outbound.protection.outlook.com (mail-centralusazon11011053.outbound.protection.outlook.com [52.101.62.53])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqmv7uq7s-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:32:51 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ru3mBCG5LfI7F30jvGm2NnpMisJMo0yeDq+b7Vc8UD8FyrVnWjy7KhnMfi84MnVS895WLr34Rk4ctHK3+l6muWlvW8x+tYUOhWS9TXsbyYUGbGJr7TZCNBdaTHFZay1iAN5O0uqRPeVv0oSKhOmeqRNel765++zhpKhEcApeaqBTBKtZqn/H97DZdJz22OrMHcFG5tJZB/ritAY2ypHCnicz/dA0T+03mA5fqmVP9wdS2O/bbCLgl6L6eUCk+AygUGynjglBo6/r014unF5bCJcbmOn6TfUY4C6w8h9O7BWoDtuLsTLjDde6BEIv3kVZffgZCrbgngAYyH0LrfGkFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v3b4caZKNehMzDiO5e3jfsEeKUxrSkLhzxjfyY9osts=;
 b=Wij4733/jOKWaNF66znd0Q3o0rfFlKeRegFWQ47nJAZ2gLLYKw4vxj49uq5+RZvZ/gejVv0JzzWZqf3uM+rirF2BGPh2RcoALJI8eLN8A4ZkrwvXbfmF3yswX1PAp3ueXErbJtJSJnwzT58FHA6/FGRk00Jd8IXPL77VyMgBYNfEl0cKO7qv+uOFWeWSernENlvMCrFIX+XLVSPDvbWiOi9zyjs5FwwG7OIsxfsbZNvxs0fNiVv7GUN685+q1rCR/NTxa9FdJye/CodSncQpltTka/ngNdihh6YnbQA7Y7JzVhZpG0hnjdZgTvgw0WMO45A940rZ3XE+/UPicHQh+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v3b4caZKNehMzDiO5e3jfsEeKUxrSkLhzxjfyY9osts=;
 b=d9N1lzojEBZZYSLHIgjY5rGtofAUoD8LSoC4UtR72egVMWYWkRU5NcqzPJc9S9xSfg/NSRizx5gdnWwLF4NGYdR5xoRqQP9WPOzIIBvtto4loOeNQ7ScufH9WxcBvmyc8dR6YQljaed52BCSG6PGfcqmxls6GnhnqM+qSpDYYPk=
Received: from CY5PR22CA0039.namprd22.prod.outlook.com (2603:10b6:930:1d::13)
 by IA1PR10MB6026.namprd10.prod.outlook.com (2603:10b6:208:38a::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 20:32:46 +0000
Received: from CY5PEPF00000E7A.namprd02.prod.outlook.com
 (2603:10b6:930:1d:cafe::3d) by CY5PR22CA0039.outlook.office365.com
 (2603:10b6:930:1d::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 22 Dec 2026 20:32:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CY5PEPF00000E7A.mail.protection.outlook.com (10.167.247.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 20:32:44 +0000
Received: from DLEE202.ent.ti.com (157.170.170.77) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:32:25 -0600
Received: from DLEE215.ent.ti.com (157.170.170.118) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:32:24 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 14:32:24 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMKVXAF3774297;
	Tue, 22 Dec 2026 14:32:18 -0600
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
Subject: [PATCH v12 07/19] spi: cadence-quadspi: move cqspi_readdata_capture earlier
Date: Wed, 23 Dec 2026 02:01:14 +0530
Message-ID: <20261222203126.648930-8-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E7A:EE_|IA1PR10MB6026:EE_
X-MS-Office365-Filtering-Correlation-Id: 35a170a9-8d60-4362-fae4-08df606abbe1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|82310400026|7416014|36860700016|10067099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261009221227099003|261009223027099003|261028144727099003|261026140227099003|921020|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	kGmKspeTmhEmqP+oUDWGmRXc6nwFrOX/+8Jhfxmv+MzqH2zJsbju5FlNsq1yh8E1xB0GjE37K7bjXlpC8c2xKPi3ye4JSJLUxP8VMvF1Dkb95xqOxrhNulJHXpczYMngjDaa3SMtpGueWO/8Gmp5R6GG3e7TrPCnqYKU25jhmfWHfzqX0j2Ewj5PwEmnFtBmIXite3DwSr8TkPoJPG4oRHTnbIXetDnfbl4DC7qm0y9XNsyWdNOBKQxSQAScEBs70llBk4+f3qXFDePa000v38pdih5iJ5NIgmjmZ9Qw7uBiyvaARTussZSefTZq1pvdFLJ+TsO0B6CzUK/B3VzW6UHD4iO7aHpEUBDZ5tJvUfYIJUeL5ExV/IRLcdu4QrMqDL3l2BnF5ZOh124Sg8y5qZIDpteU/Cj3Ljt3iz5nFUwDvEUhqTXBl41TigRJy5py1g+s+kGo1igPKD1e26QQogCI2BI2JgRIPxC8RGM18Jno07UFPar9BbelauBrkA9qNiDpcSHX1TgB8NVzVNiNDqZcBlgUAUokKT5NFHTTwVOURON+SzlZZ4b5PjK+/jB3q/vqoL/JqcLCG32c9R+gbG/JU02IREnYegNo3Kz74HowrwWW+G+9gwmhMASQHAX7sVpAqSKnfQDdm8LLmABoCF49qDa43UnPEThUo6veJbR29rn5kbwVV47d3eUjYkWsC3KNS9YUgx0OGRXMfZo23eBJX3i/SnARJkveS3f/wY/V5GID74UoE1nedHttosLN
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(82310400026)(7416014)(36860700016)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009221227099003)(261009223027099003)(261028144727099003)(261026140227099003)(921020)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1QK7Pa+MhDipP78T3mxLGBq/WRFTWtOmInvdqNKB2rqNK/B6Lek9BwzmrFJIPuYjhnKexryDqLK6VOgxc6HW3bYZ9ApFXoY29bh6DShb0TRBz/dIAQ896OSGlS9Xiw5v+3JVAr659yQpnpJV6BgO3bWO0xvh4WjYQja49LKf/PVjbBOy0HQ1ZgQuM0/09L5gVpVHmhQ9t7GmbGlUulrwE849AXixmL3POomAWrlflivWFRJjxM9kIELZ6gYF+5krxnz7s8iu1suC85YYb5p5ln1KnHqMeaZiEF8/7WSqzLph2ksMRNnzC1gJgH4V9l6ZGRGpjZOR2vsH5O9X+Qkuj7XsgWYJ+wsgc2wFWEWq53Kahj+CrKnI+bdKpOKEJY9DO8FaQNa/e10pFj0eRZH7wLSx5aqaTitl8ZhTVJCUavBI01Hh5xpbgWJuYCOIzFDi
X-Exchange-RoutingPolicyChecked:
	g4itG2ewE/QsF1BPYgVZfQrxzu/80Z02wM2wMGZ/aOMmOHUoqM9x3f5+aQrsuAu0PSEGMHbjcXL8n/ydEjC2yrV+xkjcHqWi67dpbGMsjnS5pcjpTOkb7ogd8zd/FU2c2GK8B48gXfcGk22gwh7ppHrscUZ0uWLhmFE4kpbcCrrfDnovVbGW6jF/YOVQgsGjIsZArr0wWbK+RfUSG4eawD6CwB3PgPXQ4RM8BrkdiRSHUsnyEBymZftOdXY/vZBG1oJEZORl6Db28g6UhfWSVBeJ3E7SOrbHV8yRDLbJes3KCcYHYyvNBC1jNZ+1CJKPjzgQCgriNCVM54v41J4hvA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:32:44.4016
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 35a170a9-8d60-4362-fae4-08df606abbe1
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E7A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6026
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX2p9P4FwEjxR+
 YgOTf4u+Q/5p5wajd/JU2t6tVQ2MX54WR43FCJP/WfZU4/6GomFraECIaXorKKcJHcwbk8ooi33
 2e9326IJOrlspdiCCE1ujhh4x/W5bSz5DYQJRFHP6M/FaQlvD7DSA2g9LUh9tYWVXhRb5W3S/9P
 H4itxUE4tGPgD2rbx4lP8u1SVd2UmgYi9SHwP1yu5HkQr/YCfaBhQC+AoRKhStSAJXgYuzjX8qd
 iMRwmP6RyHL7SRe29spA+0R90InjXs8AakXjcqcjiBy+jHn4WhXO+9Cp/QQbGQkaYl3V33IqsJu
 XkY1fAUrt/sHare0LMO6E3F7uz6wnJtjbYQj8NNKVe9kuf1VTqQUWRtVViKpgsJNJHqSEXoy1rU
 36G8IavjoQ75GLYSLYFYxqxYj44VTDV327B/z/r80FsGnfS+ek3Ug6fqiOQj3Gv6M/qj35ig5c2
 CA2JKqdJCzZngLRzgFg==
X-Proofpoint-ORIG-GUID: w0F5tsbcMrJOM_Nd3P_DByogvtREBd7I
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX8Zscq0kWE3qz
 Gxbl0faVLYdpJVFSZ6yDxYpS4lhjpCrklzRVonscMKpGObL+Yt7wNWF22vQhglHAwvZ2yiI9045
 CAN9hRbf/TR58UxCkGdFNW0a4b90eA4=
X-Authority-Analysis: v=2.4 cv=HrjjiETS c=1 sm=1 tr=0 ts=6b2ade73 cx=c_pps
 a=9V9/KAGQR/RGwytZTnC4xw==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=P-IC7800AAAA:8 a=zd2uoN0lAAAA:8 a=sozttTNsAAAA:8
 a=2vpyfyhlguDYHLkT4YcA:9 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-GUID: w0F5tsbcMrJOM_Nd3P_DByogvtREBd7I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220065

Move cqspi_readdata_capture() function earlier in the file. This is
preparatory refactoring for upcoming PHY tuning support that needs to
call it without a forward declaration.

No functional changes.

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Tested-by: Srikanth Boyapally <srikanth.boyapally@amd.com>
Tested-by: Moteen Shah <m-shah@ti.com>
Reviewed-by: Moteen Shah <m-shah@ti.com>
Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi-cadence-quadspi.c | 45 +++++++++++++++----------------
 1 file changed, 22 insertions(+), 23 deletions(-)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index 670fed73f0bb..b0e165f925e3 100644
--- a/drivers/spi/spi-cadence-quadspi.c
+++ b/drivers/spi/spi-cadence-quadspi.c
@@ -458,6 +458,28 @@ static int cqspi_wait_idle(struct cqspi_st *cqspi)
 	}
 }
 
+static void cqspi_readdata_capture(struct cqspi_st *cqspi, const bool bypass,
+				   const unsigned int delay)
+{
+	void __iomem *reg_base = cqspi->iobase;
+	unsigned int reg;
+
+	reg = readl(reg_base + CQSPI_REG_READCAPTURE);
+
+	if (bypass)
+		reg |= BIT(CQSPI_REG_READCAPTURE_BYPASS_LSB);
+	else
+		reg &= ~BIT(CQSPI_REG_READCAPTURE_BYPASS_LSB);
+
+	reg &= ~(CQSPI_REG_READCAPTURE_DELAY_MASK
+		 << CQSPI_REG_READCAPTURE_DELAY_LSB);
+
+	reg |= (delay & CQSPI_REG_READCAPTURE_DELAY_MASK)
+	       << CQSPI_REG_READCAPTURE_DELAY_LSB;
+
+	writel(reg, reg_base + CQSPI_REG_READCAPTURE);
+}
+
 static int cqspi_exec_flash_cmd(struct cqspi_st *cqspi, unsigned int reg)
 {
 	void __iomem *reg_base = cqspi->iobase;
@@ -1274,29 +1296,6 @@ static void cqspi_config_baudrate_div(struct cqspi_st *cqspi)
 	writel(reg, reg_base + CQSPI_REG_CONFIG);
 }
 
-static void cqspi_readdata_capture(struct cqspi_st *cqspi,
-				   const bool bypass,
-				   const unsigned int delay)
-{
-	void __iomem *reg_base = cqspi->iobase;
-	unsigned int reg;
-
-	reg = readl(reg_base + CQSPI_REG_READCAPTURE);
-
-	if (bypass)
-		reg |= BIT(CQSPI_REG_READCAPTURE_BYPASS_LSB);
-	else
-		reg &= ~BIT(CQSPI_REG_READCAPTURE_BYPASS_LSB);
-
-	reg &= ~(CQSPI_REG_READCAPTURE_DELAY_MASK
-		 << CQSPI_REG_READCAPTURE_DELAY_LSB);
-
-	reg |= (delay & CQSPI_REG_READCAPTURE_DELAY_MASK)
-		<< CQSPI_REG_READCAPTURE_DELAY_LSB;
-
-	writel(reg, reg_base + CQSPI_REG_READCAPTURE);
-}
-
 static void cqspi_configure(struct cqspi_flash_pdata *f_pdata,
 			    unsigned long sclk)
 {
-- 
2.34.1

