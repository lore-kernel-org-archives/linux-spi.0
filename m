Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691095;
	b=SgWyzDJd1EZsKEAtDlQDtm0TiT+ylSxlxtB7SVpLmsofUSnJGPE3I0opywzQxZDPBWQv
	 rMPbx4CvNL94tYvUXPwlbCIb2Q7hyJjP4db59pAB0JvWwhYz7bwa3NlZ2OAOXFHqdO7CK
	 AWiGIduofgdcBxfqQE06ixilJ8dHJtPIu24FoBNnzTzIb94xPpLarzveUHRKha9DzhMqk
	 t3tB+VTBK6ee5zoAqnPSM5p+oKrEu0fzcQgbuJrCpAqH61D4xla7BkzZQYYvSKlZKJ8uC
	 K6SxseJvPQ4iaV2hMDfiCYaNdET+2Cigh23plgSz1l2u68VSmzLtzx5F/geN6uiXAbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691095;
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
	bh=O70XLdtQgvn2xusTW6I8lmJVURjuXo4wmAr4oLS/Ums=;
	b=1OLEy2TPTs9PCvnrebZvHyAORfZk8mhXugchcTYs46RBgR7W2kAXaobdiGssrw2RqJho
	 lBLG341EUFehe2dEU/M/cb+HGH21gIDkH4LXTY5EsLnIYLc8YML/MLKNDxHJxI37rAa+g
	 B9EdUZaUjMI6hv34QfNnmoH0ezr+lLrytZUeC9CGuW2tCZ+d45tzJg1YYRlD7+KsIlWAJ
	 oWVdpRft4vSqH281xHir9a+f8ljhD3YwlM1x6AV5WvUN4lj8YIpDjqOMhh+vFARu7S+bm
	 CpNbd6Z01vd74w/ZCWMSL+004QysoDAUsC+suNmwVbHoF4lYsjCRN8TeuCRD6R/0sjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=SyR6I4cz;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=YzTtYoHW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 064F7606A31F;
	Thu, 31 Dec 2026 04:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 064F7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=SyR6I4cz;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=YzTtYoHW
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUJjhYd242676;
	Wed, 30 Dec 2026 22:24:30 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=O70XLdtQgvn2xusTW6I8lmJVURjuXo4wmAr4oLS/U
	ms=; b=SyR6I4czDcRp/wQrO2VVLT1q/2gXpnWsRTXTByvA+T3FXwuFn78Es13Hy
	buRgCHDqvocKQNMOZ3o4EYA/Uhn//xA5tH+wObEJBR+xWVl8vLyohuX49hRP9SyX
	GIt1Yf/QkSAbiTZ6PBz/ILXjreJc6E6HHoRycyXE9NxrCX3RYFJdtYllDyeJJfuq
	LKFGXjn6RShrqABs/trde/YYcuBNKwgfg1t20uEaIpVfz/RPutI06AWbT+D2hcZu
	CViRkEI13UdKyaBt86PDFQ0nH2HJvOtjlW0POxm03wdX8qgqVtLGnGQ7Ec3PFYcr
	SCuOvKyG6PgrIjHB0aPBFRi4tvIZg==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010052.outbound.protection.outlook.com [52.101.85.52])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jw1je3frg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:24:30 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GKiBQmF0Fg77yqAnky0KLv5nbI0l5POs9kHIXYHyC4AUlI8w20pWEYXj4RtTEvENq/T83CyOt8EnAHB7D/QUoXxR/gFrsBFXTExutjeMhZ1OuFYt0P9WPPZ05LUaxOM3GT+HVLXerjAt0vzD0XeUFSUG72YnTYm15ebXW+gQLzE8CRA0nYA9la7orr2bIFrMd9Hw+rhf2G5zK7oo9sEGqlntskMocS1tf9YZi3FqMaNfVKFtbIpwJL3Pz/NCydoXjF3z0fuipwng7UVz9/o2mwc8cLkrPFJx89z+fQq1qKryIQzC2Z9sP6/IV40+ynPc9q+NLibEMvbp2DMDyEk3Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O70XLdtQgvn2xusTW6I8lmJVURjuXo4wmAr4oLS/Ums=;
 b=yaLPead03D1ZrGmMAadrZldpAbE51tJ4eP9ClIBtj1W6+QqRC61jmHUq9fbHEGI+7w0TNRaunfewpgQGWp2y/e78bqx+RqwYevGXIIC2som2KA8cgWZcn+nwtTkqYHs5ZjiLCKJzipoSJlSICNABE8RZMznZK1ov9fCiM8NlKQ5PVNRegBFsG13HBL9amu22UhJiHdvbqWSesotE+qqE+pYd6YDZUbs9GkqPEpiCBoAXh9kN4wYG0xTSnKqblgeQOLzGsbGLLYtgeoMnIJ3Oi2nBBtAsDN4K/4Hy9N1K0rT6tbDu3GJM9MlFf/Uw3EYnJOs8mDypeB3ikWprC+kXWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O70XLdtQgvn2xusTW6I8lmJVURjuXo4wmAr4oLS/Ums=;
 b=YzTtYoHW9FaGp1pfXYeJ+SeSk1a2ql5I7cfHAbtjl7xEZfmvMzoWu7wQAmY98qOIv0fIYL7E7cAZiSOcJUry9Bkc04CDksDXi2YxPz+VTz2c2yxpdiJlBpho3v0YrD3ubh9TBmBwRrCR1EQA19Yoseb3wXRVgW0uKPtODnszKsk=
Received: from DS7PR03CA0245.namprd03.prod.outlook.com (2603:10b6:5:3b3::10)
 by CH3PR10MB7501.namprd10.prod.outlook.com (2603:10b6:610:15d::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Thu, 31 Dec
 2026 04:24:27 +0000
Received: from DM3PEPF000265C4.namprd03.prod.outlook.com
 (2603:10b6:5:3b3:cafe::29) by DS7PR03CA0245.outlook.office365.com
 (2603:10b6:5:3b3::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 04:24:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 DM3PEPF000265C4.mail.protection.outlook.com (10.167.23.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 04:24:27 +0000
Received: from DLEE200.ent.ti.com (157.170.170.75) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:24:14 -0600
Received: from DLEE205.ent.ti.com (157.170.170.85) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:24:14 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 22:24:14 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV4NnCQ3872643;
	Wed, 30 Dec 2026 22:24:08 -0600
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
Subject: [PATCH v13 03/19] spi: parse spi-max-post-config-frequency-hz into post_config_max_speed_hz
Date: Thu, 31 Dec 2026 09:53:28 +0530
Message-ID: <20261231042344.2052320-4-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C4:EE_|CH3PR10MB7501:EE_
X-MS-Office365-Filtering-Correlation-Id: a3bb01f5-7ebb-4299-fb29-08df66f5f501
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|82310400026|376014|7416014|36860700016|1800799024|23010399003|56012099006|261009223027099003|6133799003|3023799007|921020|22082099003|18002099003|261022075727099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	UlzJGrn3cmnKWOgTyPA6YZUX/Nrb+24pBmNsZP3L61DSqh+lkKOrn9ueet14ROmDI7kWFFaU+Y2XdwW1mg6qQ6z3l9QIVJwiYec1XgjkfRTZ2AaJuss/6zURX1NWyHpp/nxKBxDXVZAWH71Ob7k5QUMmZXj0P+3mwWxM3ROg5JYM14X8l9XlTuBFW6b2+9U4/EnQ2dUi5Bz5EHucm6sAaNvzlx3ALOhmjZXGLbxonmhZ3RD6dofP0NhVSy5NPT8wWcfORy9a+Cfjt0neCFunrlUSQL/LYF6QYV7wQrtfHH81/QNQii2NR6OQwb2HN437Wh3TmbJrzrMX28yF+pyezRfFX6XLEW+WrKYV85yhzEHy1W95xxyBdVYxWwP3So5m6cAGGz+LlECne1x8vf1wU5jrnadRTWR+jl9uuRMEbADarexpAvhxIvlw4hWzl4qUOQ7H/tZyv45iF9p34IW4YPpWF0Qsy/EJlTE/ushQq7KNns1v7Irm8zm68hV+86mCYt+oL0W/LxHEqyHQt3RJujgg0uGq177iSsgjcK+cCJnMSsmbrxk1CKw62E2lZV6Q9RSO9izuPXULkuq0/t4O5kl5WaypGSULyL+MqCbZdpFb2R1Gh9p4J3RaKg0ZgaLAoI72mQXiYRhGQBoq6PeJ9QE7BgckVMcfN2lj8C5ND03rwRM25+yulZ/dql8V7/ki2gQNHtSTSehzGBxZDVwpgM56Bsplx6ISPooXXhgxKIGPATsW2AYwp1vzMTTWK38v
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(82310400026)(376014)(7416014)(36860700016)(1800799024)(23010399003)(56012099006)(261009223027099003)(6133799003)(3023799007)(921020)(22082099003)(18002099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bQRK+9mWGGmq2RoxBdVxoNw6hrJOkuIzTV4IholmEZ4xlCvuZCiH2wkVwcqm2yOAuduooAPSzEn8Wb3mkJKj0y/+csb1rMsCRrnyG4KsEYbIgRi0RU4f14RxAvhQ1PB3UcgLDhyAJRUoYSPde69dxgg63UQuaWWXo3PwfkZntOaE6ear1+1K5PV8VDagheojtjeEURYXytUs43spX+/ggJnuaJcwWiSyeKD2/l6HH2ve+uw8Ac3zBJSeBpGbbKLZFrwuwApVoPnGRztL7WADESx+NEIXJ0n2X/141aGCQkHvysB4dK4xiSfmlMqLpkEDKcyphTnFJRrVH2WtrtJWL3gak93De5OIGqJ3eG81vtIw6wbemq6g7ZjhEk7VT2Phyr6H5GaSvQEZVXZwkqnL403Bh/2xiZLTig2Lea6PGnj+qlnkZALuF0cj/XHerHze
X-Exchange-RoutingPolicyChecked:
	WAhsO5DM0cCn3W8N0F4M4LvrUIl3pDb6lEg5/zZm7lNOhDo1Xl6kvbbih0DWDgFWT18UsSP74SVrW1Qszqj9sqm7nZpKYbTPfLrSQA1N/vHvY/SLsRUzbZVVnXV1kKbzoCPKXKmzIIh2BCNJdSG2DPF9tv1XN87mKrSxwVCcdnjhE8Kd42mbeRTCkfVYYm2qDAtzro1czOiKxrNqgUSN9PA8FDRHlvAfDBuMDKbRNIXAXeu4jXXwhu8BGUg8O7zCWusyblGx6qoJiZ1cuW+RLyUy79sMa08clG1IiZsX+Sq7ff5Lq8nciyIWtotdWnLF24BR0+HObnlUBNkEilLfSA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:24:27.2452
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a3bb01f5-7ebb-4299-fb29-08df66f5f501
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265C4.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7501
X-Proofpoint-ORIG-GUID: QyFtPtbhp5H7_tkFEUdKxY1FTzzkDSu4
X-Proofpoint-GUID: QyFtPtbhp5H7_tkFEUdKxY1FTzzkDSu4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX9vR/zCJQKnnQ
 QK3BwCEEksIoq1w8e1PyypgdfKP/DEK/ZiF/3GjSMRKwpN830qTZl877anFVtq89O3uCpLBW8rw
 N/X6byM3FLV+ThwLuoXnZR2dj3nA8L4=
X-Authority-Analysis: v=2.4 cv=VeVir1p9 c=1 sm=1 tr=0 ts=6b35d8fe cx=c_pps
 a=F2A7jaVQFOduNxX/8CKReg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=TtE9_4K5JcBH-qTnGAQA:9
 a=O8hF6Hzn-FEA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX5upnvmdiceE0
 mLCln1z3GziSfEtSi5kDkpwblIbNv+YlEfDsgW/V8/3TtX+HuE5sQs5q7O0ss1yRwA2kdgBxHBy
 pD2hQC4eA4cIfdd0FtX1Op9jEz9aDJaUW8ND9JJkMTwe23uGtxBr7R42MkruTOjxsdf3kUN044e
 RlNABuXo8Bbtz9iM1VymVIvDnNoCsCC6j/4YmdYUcVV1PVORVjqG78MZnBg/dDLe9nu/j5LcHnJ
 h02Yg3l5VxPYpxoepwPCdh1LrrSf+CfJll1lux/+TV8PhcHQKJbT0uooJTd3M/HINs1o8e5jqzf
 6d+QLU7WQ9PVvPggOn/kNuIGff1sCB5rlzDh/SEmwupWCD23wXa0y6y43j3+nfHvMQDYmCjwTo8
 xS4suntWdO+FamGYLezyfj4gvu45irw3roZ+3VFkHkZKStUF50o6QZVAxz5VgtkZKvhMW4wrKOd
 RJHw6LYon5A0uu4u47w==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310017

Add post_config_max_speed_hz to struct spi_device and read it from the
spi-max-post-config-frequency-hz property in __spi_add_device(), next to
rx-sample-delay-ns, so that device tree, ACPI and software nodes are
covered alike.

This lets a device have two clock rates: max_speed_hz stays the
conservative rate usable without controller configuration, and
post_config_max_speed_hz carries the higher rate reachable only after
controller-side configuration such as PHY tuning, for the SPI-MEM layer.

On the initial setup, __spi_setup() caps it to the controller maximum
and, after the controller's ->setup() has settled max_speed_hz, ignores
it unless max_speed_hz is set and below it. Later spi_setup() calls
leave it untouched, so a temporary max_speed_hz change cannot discard
it. Zero when not set, preserving existing behaviour.

Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi.c       | 17 +++++++++++++++++
 include/linux/spi/spi.h |  6 ++++++
 2 files changed, 23 insertions(+)

diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
index 198cd8171523..179b51c80f83 100644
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
@@ -4444,6 +4446,21 @@ static int __spi_setup(struct spi_device *spi, bool initial_setup)
 		}
 	}
 
+	if (initial_setup && spi->post_config_max_speed_hz) {
+		spi->post_config_max_speed_hz =
+			min_not_zero(spi->post_config_max_speed_hz,
+				     spi->controller->max_speed_hz);
+
+		/* A post-config rate is only meaningful above the base rate */
+		if (!spi->max_speed_hz ||
+		    spi->post_config_max_speed_hz <= spi->max_speed_hz) {
+			dev_warn(&spi->dev,
+				 "setup: post-config speed %u Hz ignored, max speed %u Hz is unset or not below it\n",
+				 spi->post_config_max_speed_hz, spi->max_speed_hz);
+			spi->post_config_max_speed_hz = 0;
+		}
+	}
+
 	status = spi_set_cs_timing(spi);
 	if (status) {
 		mutex_unlock(&spi->controller->io_mutex);
diff --git a/include/linux/spi/spi.h b/include/linux/spi/spi.h
index f62b21af5d75..adf5c5e974c6 100644
--- a/include/linux/spi/spi.h
+++ b/include/linux/spi/spi.h
@@ -141,6 +141,11 @@ extern void spi_transfer_cs_change_delay_exec(struct spi_message *msg,
  * @max_speed_hz: Maximum clock rate to be used with this chip
  *	(on this board); may be changed by the device's driver.
  *	The spi_transfer.speed_hz can override this for each transfer.
+ * @post_config_max_speed_hz: Maximum clock rate achievable after controller
+ *	configuration (e.g. PHY tuning). Checked once, on the device's
+ *	initial setup: capped to the controller's maximum, and zero when
+ *	not assigned, when @max_speed_hz is zero or when not above
+ *	@max_speed_hz.
  * @bits_per_word: Data transfers involve one or more words; word sizes
  *	like eight or 12 bits are common.  In-memory wordsizes are
  *	powers of two bytes (e.g. 20 bit samples use 32 bits).
@@ -201,6 +206,7 @@ struct spi_device {
 	struct device		dev;
 	struct spi_controller	*controller;
 	u32			max_speed_hz;
+	u32			post_config_max_speed_hz;
 	u8			bits_per_word;
 	bool			rt;
 #define SPI_NO_TX		BIT(31)		/* No transmit wire */
-- 
2.34.1

