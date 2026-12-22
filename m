Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797971578;
	b=mdHI5umS+fHpn/rS9Ag3AsPyrOn+xE8O6wRlyNmaMWEfTHG7DtZfbOvjbMCp6J24O4ki
	 kWug+qJBsyf/XJqvlIVmZjlLHCOxmoFkw1JT0olsAdsukPhOB6CuNMJyNph23pV84bH/5
	 sBAg+g/UGacghsP+9TZt1/5FJ74xj5i5jbEZ5AO1M4HNDT4hwfpoN+JgnEywX6gXROE1U
	 YN5CgVlU8APAQ6DHmUUpCFzkj2iP4PlAZz9SL5nujXErjlvk/KSMX0N7sGEEoSSSXyLMy
	 BLtdg7PfkHGT7/vGgzzrj4+0Warf7wR4JYEAqIcVbXnrZT2C+4Z3rk5/qnmVFwxsexw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971578;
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
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=I1CBGRS2H0diJZ9v4C6fzG62H6cTWG7zDTiveHocQw4=;
	b=A7p5tffh0VG3ivWoL2tRQgzzsGBw84RBBguGEfSApWDEHe02fELbq7CS2nbGDl2YypMy
	 g6BWHlg/oz0LH90MgPpFb2135Cevs6wIIoU9oauxKC9Y2JkGRwq7UhW5tHdYszR3EXxze
	 lr/jZd618UhnDDRkVkAj/HK9DC+IPCulNUaIRprmoP4Hpdx2nXGdsdXboPRfuaWoX0iPa
	 mbcNDlb7fzQbEfdTp3gd1WCO2i8qIxbhiftqTcLs2Dq98n83NGREMmv/+PrpXrrbsvf8c
	 2donBI2FZoI2DJGyP7x4RTKbX6FxnnSGoPc5GTrWCf8QZ2mbfzBY7u0wpM211NrBwgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LhOse4S8;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ouCiNZ4a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEFF2606A31A;
	Tue, 22 Dec 2026 20:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEFF2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LhOse4S8;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ouCiNZ4a
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMJk0RN4039764;
	Tue, 22 Dec 2026 14:32:27 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=I1CBGRS2H0diJZ9v4C6fzG62H6cTWG7zDTiveHocQ
	w4=; b=LhOse4S8pNj8H3tFNO1Y29EXDhXcbcLWfKFRFNKQPNZlh38uyDWGhVURI
	QX19Jf3BmnZAbEpa8XdDP/1sRORaxBVl2cVdD6icn1s+oU8gypmcH2NE4nAwCB1y
	8ZMqJIfEvg4knJr3atq8FC8Zc+8ObwcALITcVqkB7SKBDVjQTWh0smYC9aT5YEkm
	NmlG9l7eBUkHehExba8+xGmgZ6A6o+Y7p30rV+/dYEvwr17kuVZUrgCoiCBPIq2J
	DVi9CIkVPYEGhdhurCVtZ7htV8VKb2BGZZr/IXHGerFV33EzLAZRY5dpI35jrbbU
	WGa1YmFLUYsa0aD7YjNYV5UOFqt3w==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012059.outbound.protection.outlook.com [40.93.195.59])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqpmj388b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:32:26 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OyXUCenjm0gMg3jAQ48eYDJuSKxpmsWR5vRf+TipyJFppNRjXE/xZSYFLJ847FLJkVqujXlG0Fcmjwx7wktyAUFThnR3WMwFhEPHeKUp3gYrbhJyFx/zeQ+aw3pGy1ZN2qkEadyQmKnadBbrkf+Jd3M1IDQAYl3oMHPuHvpDmzHU6s/Iqvq+KXZ376QwphBdBKKBnXlT8vCkXybSq1n2Y2/OC22aCMtx3m+Rp52wBJXOtJ6n1R7GF+CY9gRiUoyngybOJ5fTIUktLp+vr0viqyRfGW1xKphlOK0sbBZ6gQKLFOq81TuirIuqDXZYrjY39TYWcia+9fKL6W5m8OISLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I1CBGRS2H0diJZ9v4C6fzG62H6cTWG7zDTiveHocQw4=;
 b=nfEOibS55Kdy3SbG5hgADbtgnNRzJGbIua7k3gvnT3coPBivgx3cbOY/R9RUHmJrI1TyMshyZLIy8RGBOjRNO1Z9fSCh4mlteKz1YU9Joa7GXQdsRUkjv2A8RuwzOhT18/fztkum2Pz6FX0y39wvpk0Eyd1omITqMYntRa3y9wFaQPLT4VAMt3QY/ORU5F/FXUu8Splh44QTNnJ0DsJlj2vhiN2ozOemwlPjUas95OWK2Ne2aR9Bh661nGB8MOETyySfBYwGORv0HHHbxqSMK/wTP8dhCvOVGfvvVPuhYym7/pQxl9mKtNdlZLEe2qtvrOQ/zV950xQmLGf63CPCjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I1CBGRS2H0diJZ9v4C6fzG62H6cTWG7zDTiveHocQw4=;
 b=ouCiNZ4a49e9fsWRv2qh/z61BCziBOm8aQTDRkW9wV3jK32q1QLbDOr1Y89hx+JBFqnpIpdzDzPcKkd259zrp3av63t/YED2Q7XDIjTkwmvK/Do1M8A0T0p7wc4AOZpeBZV5zWkspyaPGCwSnG3uYfctFmpxS/kJFkFpe+jA3qc=
Received: from CYXPR02CA0009.namprd02.prod.outlook.com (2603:10b6:930:cf::17)
 by CO1PR10MB4546.namprd10.prod.outlook.com (2603:10b6:303:6e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 20:32:23 +0000
Received: from CY5PEPF00000E78.namprd02.prod.outlook.com
 (2603:10b6:930:cf:cafe::22) by CYXPR02CA0009.outlook.office365.com
 (2603:10b6:930:cf::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 20:32:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CY5PEPF00000E78.mail.protection.outlook.com (10.167.247.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 20:32:22 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:31:59 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:31:59 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 14:31:59 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMKVXAB3774297;
	Tue, 22 Dec 2026 14:31:53 -0600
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
Subject: [PATCH v12 03/19] spi: parse spi-max-post-config-frequency-hz into post_config_max_speed_hz
Date: Wed, 23 Dec 2026 02:01:10 +0530
Message-ID: <20261222203126.648930-4-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E78:EE_|CO1PR10MB4546:EE_
X-MS-Office365-Filtering-Correlation-Id: 803b045a-13a5-4b98-f623-08df606aaf10
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|376014|23010399003|1800799024|7416014|56012099006|6133799003|3023799007|921020|22082099003|18002099003|261026140227099003|261022075727099003|261026121527099003|261022105027099003|261028144727099003|261009223027099003|10067099003|261021121427099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	bevBOiTfMu/QtL4Ie0GUg6hELssztDYdzrYhv307BXER7dZSuBp0VDQzVMNg1d5OkJj2whO+tA+1VDMLFDlc42B838urR6V0+l0O7fLQaGDs/TKAP7VBqY/tat4t0UcrwmEM0PB8uL7ayuaTFnntvp+eomOpW0GSEaTLrrnh/G75MJKACWfcz2JT+4pHwrFmLjJw6QE1I9cS0s5lSBoQatjVmqpMPtdyibJ1gYJcu8k1lRrluktHzKfMaOrfXmFVEfoF+cRLJZFUAzXECwhnjzbfXXDbCSsG7z3FS0l2FoY7+O1X7PhueHR10SQEkTq8Ww53qJtM8K6TBrBEL2/8HCnfoiIGxYnwn25Ce7aYVZbSd1OfLCEtIm78Sh6dJbM5FmTh7xJRZOGmp29dWVAxELx76STHn+EuVSc6EN17oCWf8rLibGcfc/cXY4OugwCcwdclB5apw8dfbNT5qkSP8T0n9EXMUdM5/OzikpaQ4/+jLUx39Zrn6MEo3FruxDq0OgIMRMDo79DuIwuHbpyCFFDNO9YsLK7TPeOpgnKV4Yq64u9cVVy1lH7O2umvAjoxSUmKoY9/gap5L2mnArzsSq9vWjMPymVgIUYWx9gs0ysAxHTWi2+gGsU5u6PTAEx4UFlOgdnSGu/m1cwP2ejGZzk3SajtVuCySy28dpX/NMIcfKWG5uLAkD0SGLLe91cjKZ21fa/nty5K44Y7MdzMCz2VsZU8oyzXy785ZopPV7yI3vVACzEYd0hGmlQcc403
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(376014)(23010399003)(1800799024)(7416014)(56012099006)(6133799003)(3023799007)(921020)(22082099003)(18002099003)(261026140227099003)(261022075727099003)(261026121527099003)(261022105027099003)(261028144727099003)(261009223027099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	I10O/NO29Su2jTHVLZI7lq0+IgbEKbBd0sThXLQC6hbUWhAkK2AyWZxTdVm0PlRzGAG+wHyiJZgaZtCO9y4O4cWSk3W5s5JsumbnQhJr+pePNcUrZhuLYAv6+hed/D9rRft8+9L/NF19XevMN0gQq3JS5OpXzUBKxHDiGf27jpQXlGMn5FUBLuJfi7jjLTvnbn8tI/0WTGCHmIESUDmBKeOfPcTIzjjsD+7IEK5SF2lpp7LLvtWF4O2kfFVYOkSNGyrQAcuaQVRPvc9nP5eTiVc4e4prWMSDCJCeoARHojsw4jVYpERcOed0Yw+pro6f4e7YGX37GvFx+z00OvSb6ZzKiSGuDeLN/z6sdUaVmSStu7m61mMpoNADCv/ee/j7RjOP2MVe8j/345uWKR39zga9l1Gcbm3h5QnVsXLJV3AOFTyWR5htgHyBOAxrTiUs
X-Exchange-RoutingPolicyChecked:
	kcYBOhD1neqC+TKMEIMNN0tlD9LBdQfjazajIPrGJw17oMI6AjXoyNl8iqtv5w2dZwSYPdZ5mJNum5pF6ud2huzkmbVvXiao/VSW4nGRa/+X54UD94eZy3caEaeroPK9vC99gh23d4/k2yE2U3DBHbZxQoZKPecVd6lDdmVpDU26U/XLdpFT/+667DQ4EQGcepjD88yMRO23+SjtprJVk2i7hc/HoMLNiBs6y/eJyYA1HVzRc8BFk21adCttpVx4LceyCAovNgCwtCUw2aBEkxtgnhlazZtUsOUW++yCKJ/85I1H6zgEjoF8eIf3Y1TMS+0WeGDNVYQQERy0osa70w==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:32:22.8907
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 803b045a-13a5-4b98-f623-08df606aaf10
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E78.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4546
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX+ZDkVDEa+zum
 yNKQG2gFI/UmuxkAeAllZQRna2D2JTqboMKFmhid/VoyciKKu4xKpNqyrDKNip7IOoo5G3nciqO
 PllMaFAtcPA5xJCm2P6KIICtEDLwcF0fua+M272MkzlTrHGrTI5DTFvojzJBAtTbsUY+ThO5wJs
 AfZD1U4G1A8LnkYTuI9lFgepLxbwJ3lgbpuaNj55Jn6+8c7R2R2QoWmWD5nDksIJ/s0LxVmhWSa
 mKa7pzXIbnCkUa/5zJ6CsvZKF4I9wLj5qFGKnrRN/evqwIV2B3lb1vZXdDle6cu7Pw06Uz4VlLc
 x+4LTuZCHl6g6c+P1G0Vqj6WVwPM2WDX/pBaNcCfjmVlXarCo6BS0kxstzI34UB6c/lPVr1fUJ7
 uG7UzPleWjGDzQXnzqHt1mvxYOZW6RLJV6dixEJghwssdXvWuAfUFwPWBX3hJzWS5VuJ5YuMU3Q
 p0W9Ttyb5WS2beKR3Rg==
X-Proofpoint-ORIG-GUID: eG1L8ZU-f2_d_8yv1ET8MdAOm4cAa1U4
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b2ade5b cx=c_pps
 a=kKSmHeP+WC7M7nWjYtsSRw==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=TtE9_4K5JcBH-qTnGAQA:9
 a=O8hF6Hzn-FEA:10
X-Proofpoint-GUID: eG1L8ZU-f2_d_8yv1ET8MdAOm4cAa1U4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfXz7JbibBQ/08J
 Vsf1lltKq8LtIcYv20uc461RrRuHwa7O2pS3pbb6dRFplfh/Ti26Kenj1jbllrHxYRrE3z9NzBc
 ld3p+ZwOHuBDkschcauBYlU1vwhtwYM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 spamscore=0 clxscore=1011
 phishscore=0 suspectscore=0 malwarescore=0 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220065

Add post_config_max_speed_hz to struct spi_device and read it from the
spi-max-post-config-frequency-hz property in __spi_add_device(), next to
rx-sample-delay-ns, so that device tree, ACPI and software nodes are
covered alike.

This supports SPI devices that operate at two distinct clock rates: a
conservative rate always reachable without controller configuration,
and a higher rate achievable only after controller-side configuration
such as PHY tuning. max_speed_hz remains the conservative
pre-configuration rate and post_config_max_speed_hz carries the
post-configuration target for the SPI-MEM layer.

On the initial setup, __spi_setup() caps it to the controller maximum
and ignores it if it does not exceed max_speed_hz. Later spi_setup()
calls leave it untouched, so a temporary max_speed_hz change cannot
discard it. Zero when not set, preserving existing behaviour.

Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi.c       | 16 ++++++++++++++++
 include/linux/spi/spi.h |  4 ++++
 2 files changed, 20 insertions(+)

diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
index 198cd8171523..17704bf7a8ec 100644
--- a/drivers/spi/spi.c
+++ b/drivers/spi/spi.c
@@ -939,6 +939,8 @@ static int __spi_add_device(struct spi_device *spi, struct spi_device *parent)
 	 */
 	device_property_read_u32(&spi->dev, "rx-sample-delay-ns",
 				 &spi->rx_sample_delay_ns);
+	device_property_read_u32(&spi->dev, "spi-max-post-config-frequency-hz",
+				 &spi->post_config_max_speed_hz);
 
 	/*
 	 * Drivers may modify this initial i/o setup, but will
@@ -4432,6 +4434,20 @@ static int __spi_setup(struct spi_device *spi, bool initial_setup)
 	     spi->max_speed_hz > spi->controller->max_speed_hz))
 		spi->max_speed_hz = spi->controller->max_speed_hz;
 
+	if (initial_setup && spi->post_config_max_speed_hz) {
+		spi->post_config_max_speed_hz =
+			min_not_zero(spi->post_config_max_speed_hz,
+				     spi->controller->max_speed_hz);
+
+		/* A post-config rate is only meaningful above the base rate */
+		if (spi->post_config_max_speed_hz <= spi->max_speed_hz) {
+			dev_warn(&spi->dev,
+				 "setup: post-config speed %u Hz not above max speed %u Hz, ignoring\n",
+				 spi->post_config_max_speed_hz, spi->max_speed_hz);
+			spi->post_config_max_speed_hz = 0;
+		}
+	}
+
 	mutex_lock(&spi->controller->io_mutex);
 
 	if (spi->controller->setup) {
diff --git a/include/linux/spi/spi.h b/include/linux/spi/spi.h
index f62b21af5d75..9da3ec2f2334 100644
--- a/include/linux/spi/spi.h
+++ b/include/linux/spi/spi.h
@@ -141,6 +141,9 @@ extern void spi_transfer_cs_change_delay_exec(struct spi_message *msg,
  * @max_speed_hz: Maximum clock rate to be used with this chip
  *	(on this board); may be changed by the device's driver.
  *	The spi_transfer.speed_hz can override this for each transfer.
+ * @post_config_max_speed_hz: Maximum clock rate achievable after controller
+ *	configuration (e.g. PHY tuning). Capped to the controller's maximum;
+ *	zero when not assigned or when not above @max_speed_hz.
  * @bits_per_word: Data transfers involve one or more words; word sizes
  *	like eight or 12 bits are common.  In-memory wordsizes are
  *	powers of two bytes (e.g. 20 bit samples use 32 bits).
@@ -201,6 +204,7 @@ struct spi_device {
 	struct device		dev;
 	struct spi_controller	*controller;
 	u32			max_speed_hz;
+	u32			post_config_max_speed_hz;
 	u8			bits_per_word;
 	bool			rt;
 #define SPI_NO_TX		BIT(31)		/* No transmit wire */
-- 
2.34.1

