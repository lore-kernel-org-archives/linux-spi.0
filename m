Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797971586;
	b=LY9i4nz+Ln+ATzMC1vLDBxA0WdkXoL4Ok8GnEybyLXwANE+GkZPSSMel017P1EbWBF98
	 mA7qC5ne/u0A2LemRuwE9gIzFq3/Cy1fXLm1jCDuaWCfOXueR3/wNmv+aXJCD9GyVAQFS
	 dfp6+iQMZiUMUq1v3bx/1MlmvBC8NUJ9QOY3QtxpSkVihAoyoFwEO3AqpV2Ez859881tQ
	 C4+R9WpPS08mJPtNxMRbYIrXI7keOocaOOlPfiZIZeQ3ehNP82hEcxp11nOvr1ckQdrcQ
	 5dR3MKQ85gZXk4/vIERkOv+hdHwz2mwRcxyUDw3jm7mhVqByuy1EcoEco9x9jvq8qhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971586;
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
	bh=zA4XXl7bi0Mcl4xvP8iRY3a16QZ875KySeGY2tRKATE=;
	b=pkpkRnfHiBvrirg0NiPdX726lCn9+i0WLPh8i+AQO1tsP3sEOKFDf0IGVNlhu3Ha8PAR
	 Ipzd0S99+iwjxY+8/CSfNaQdko++XR58HmfPEfAeEfS11Jx6p7ckxLlzXICy73jhwn6ih
	 3WUNnqGJUqeU3k7VSCLsaU+SYHNY4xdmBdEIqYvRCTW7++zwG7ELejDYA0d3Fdfji1x/L
	 l4DoafWVEVifYm3geVw6V9d0Jagdb/vKuw+uHxzUOj54A107b00Eyc9SXtXmXiN0JaSRW
	 2FCOlyaLCCc4YRndyoMhFRcYU8EFu6eEidagO0vl2i5dpTl32sHo7aEg2+2tJK8lhpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=kH9Uo1MC;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=lzP4oK95;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2256C606A33A;
	Tue, 22 Dec 2026 20:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2256C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=kH9Uo1MC;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=lzP4oK95
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMJjvpn642481;
	Tue, 22 Dec 2026 14:32:46 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=zA4XXl7bi0Mcl4xvP8iRY3a16QZ875KySeGY2tRKA
	TE=; b=kH9Uo1MCebjmOo+MV+EGUmHP641YETnCDCRaUd9u2Pgw6F7Vj8zISuuPR
	1LdvvA3gIzjep1ssLyij946J5dJ1fCJQQfq4mZWIv7WkMBX+NNOdLBYC2NeNpbbT
	zKvmlb5+iEJWDhCsVncrxYdX0+RjIJgnA23QhzChU4KGu47wY/Uz1wWsE9HyUopE
	dexi9bkpM9D4qHfjLHGKJNhCjPulbM35WAkH5Yb6pnNaw20MQmAKai805llp+aiz
	fDUSMPuFq2gV8FCLQ9+FggXAQCxJH7ljCh3L6lcJA1HBJz2yH7/r/AyIwrFHNs9K
	wQFLthdNArppYWXTvZosqssSU3xGg==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011062.outbound.protection.outlook.com [52.101.52.62])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqmv7uq7a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:32:45 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kxMVlIozpP3sa1QWoKmItsZBvSL6BFqcYPycaGRGG8eF1byLNv/c53YVqhqYe3ktrbRU6QppWD6hD4Jc3mvPiNvSqkppPAwuSl8Ys/T2DvwxewX58spmjSC4YwsjptamKuS1u2B4cxadAnoe/ZL0odcr2Yy79fWxsZ8lT9GsITjq0XqHl3sPL0PzfeU5jw4o1xY3g8S3MTjHaJK70x6HUQ20fDoK1WAN6PdWGFcE11fiSqSJSXKlkgQ5lpE1d3Z5wjir/1ryqePJ+Vd3sMY5inQgdR27ROQvEsDvI1IzRE+mkNEnfcH9kvgVHXrTqQcsE7tKfsCjnVSurEuT6kjW3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zA4XXl7bi0Mcl4xvP8iRY3a16QZ875KySeGY2tRKATE=;
 b=dWBdB24uUQqU5vOxiCfG09oaXTfqvYxOXEGZl0Ov3aY3UplW2195l1RnT7PDbaYfw1IVYirvGZ8X8pqWCvjA6V80yhFAphmax5DfPBkSyFIG3Wf+zbIGH6eYfnq0VfIbD0bA9fPRQuevtJcpJAmGvOyjPuemZW3PIdJgxmKXUanpXr6jY0S5/TW0JYwsClYM7GiiGI8TnkPWKAXhIJVwp73JNrvafs8h/T1/w2RETE97ULTYUtBe90afBrL32zGnKMe/f5HPn1uPpSVrhbhEUneFbRM6kkZ/jLwOfo1Z9WLlJeJc1fAudTtpbiww+eSqHLlTHisNnF8/s6/T22q8uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zA4XXl7bi0Mcl4xvP8iRY3a16QZ875KySeGY2tRKATE=;
 b=lzP4oK958kfH0Rrku6NB/fX7WgI0P7k0/gFs8GBVqGH1asZmAVj6EX0ovP15Hj0hUbLZ15q2WX3wCq32j0wqp0bAtNSNkjM2cDMQ95vHu/Lzw4soiHjiQ3IPAw12YBIRZvbW83LUqXrcmCln5RM/BHnCVY5Ym1+juN20j2zztWQ=
Received: from CY8PR11CA0007.namprd11.prod.outlook.com (2603:10b6:930:48::15)
 by DS4PR10MB997671.namprd10.prod.outlook.com (2603:10b6:8:317::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 20:32:40 +0000
Received: from CY5PEPF00000E79.namprd02.prod.outlook.com
 (2603:10b6:930:48:cafe::1a) by CY8PR11CA0007.outlook.office365.com
 (2603:10b6:930:48::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 20:32:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CY5PEPF00000E79.mail.protection.outlook.com (10.167.247.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 20:32:40 +0000
Received: from DLEE204.ent.ti.com (157.170.170.84) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:32:18 -0600
Received: from DLEE200.ent.ti.com (157.170.170.75) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:32:18 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 14:32:18 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMKVXAE3774297;
	Tue, 22 Dec 2026 14:32:12 -0600
From: Santhosh Kumar K <s-k6@ti.com>
To: <broonie@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>, <miquel.raynal@bootlin.com>, <richard@nod.at>,
        <vigneshr@ti.com>, <pratyush@kernel.org>, <mwalle@kernel.org>,
        <takahiro.kuwano@infineon.com>, <grmoore@opensource.altera.com>,
        <marex@denx.de>, <computersforpeace@gmail.com>
CC: <linux-spi@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-mtd@lists.infradead.org>,
        <praneeth@ti.com>, <sebin.francis@ti.com>, <u-kumar1@ti.com>,
        <srikanth.boyapally@amd.com>, <m-shah@ti.com>, <s-k6@ti.com>,
        <stable@vger.kernel.org>
Subject: [PATCH v12 06/19] spi: cadence-quadspi: reprogram CS timing on every chip-select switch
Date: Wed, 23 Dec 2026 02:01:13 +0530
Message-ID: <20261222203126.648930-7-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E79:EE_|DS4PR10MB997671:EE_
X-MS-Office365-Filtering-Correlation-Id: a618d0a4-6bf5-4a96-1247-08df606ab989
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|82310400026|7416014|376014|36860700016|261102123227099003|261009221227099003|261009223027099003|10067099003|3023799007|56012099006|261021123027099003|261021121427099003|6133799003|921020|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	jkRuCFAsdyHYuIu1fHyysyerX4SPaBFompJckouWO9u90X1I2IHjzaegSHsfRz+1G/3nd07qFjP7xvHns8/f8LPRKjglSjDTRyhDskLOB8WlsEuN4qn6zQJt95hMSCRfqAlPT7qugGzFLnb5/w/9JdiArT9BBt6SwRFhGlvILCgPwmTMYs0NGIKxVJAOpyz0/EFa9DQIF4jKz0AAaoP3K+Mv4K8HfQPzJ8MfGu9+ncARb3XZZiyQTarqhaXEnON3aqQsxFx8iPKaythPlYkU3ckPKSAsem5GhS39OL+VdCSNGB8bfcwBEd5cr3jvP/Yh71DLhT5zaPs46Wfh1UyV/+/qt94E/65eqRrbM/XqBfHCnPGWCbvrh9EVbrKuI5QFN7p9iIJNLI/j6h2f7oL6FAcb56wCOA/ab+CsAS+Qey2+8O4V51NEub5uEKHJQNgwvl+KfZ9Oh/AbIkjethIFtzVVZQ0Igt+mihnWPlWZadxGRAKNj5E3sBtS6XNE5NbzqaJsGvy5F6jD07rzlGkTUxeAD0TVZmR+Vl1+U/T+xKXnFQ2iiNJknkPa8RAZLBmVRUh2gWiICvjmTGviH40Qwutxz63woiSbFMP+AbkF22oFGrZCwe27+EkF/vIHwMlMf2y2X7J2hAKeQzexUuNuzhZUq0QiyW5Zl2sgt5+6lUPH0uWRlztQwQl2+oPDPlRNOPsFC/nKrn8V6kdAW9dAxZtUOcXZd58+9W+8nKTkU9IJTl4Y8tYhY5ge/M4YVlv1
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(82310400026)(7416014)(376014)(36860700016)(261102123227099003)(261009221227099003)(261009223027099003)(10067099003)(3023799007)(56012099006)(261021123027099003)(261021121427099003)(6133799003)(921020)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3Ahk1Y/s20FtBTmbIG8uBbZBNrHqAemWpsoFieRMaDY2wpG1YF1CoJYbEi+JFkWepg1DdKlQkdnOKBhk3Phc/zNGNBqybzp1+ud+zTWfk2Tlqog28gX8h9Qx4soXBv3OOiK9Z49TMD9d7/HLVFqy1j8OzwgWTZVB0nlqe9vRXxHBdb76SYJSQZDKr/d4CexWa0wuOusSbnNsuK14Fw4Fp6Gxl66ayWAuPd5bTgzS4hjc1NupKw4f4VzBnMRkx6aHWXulnaZod1IkdosJ/pY/eY6OJ+e/epjuAyfRUQugxirBS5k7aK6InLPbggGydKo/e0HPAob3Nb1wnuKkOb+u96p8JLzxKecPs5xXj05CZHJKDfIrnURAUivJYp3zod0NGiiWsHN4vMhKcOis1wcdqskpzGhVUGODq2aykkR3iOmUrL4GFbNFqVJi4QFB492d
X-Exchange-RoutingPolicyChecked:
	A32u0Ww9ofttiMd2SitAC7ZVMV2k/UvU0c+MAIJI8mifzYCz/1y0p0g6wjP/ZYG9Mh91Jjdbs3Lvu2FDSr6S/h3P57VQh6yIUADCtTGztmw88NkbMkYLaIh57aUky9LgTxn99L/KZ4/7Y4kDhzs3OGvK3gxFnuZuyF410AXLDxMODtkjor/t97141kDNGQ7EYzquGFaZ4ecvFjXeQne+bIbjidMxMdCp6CS3RjXjXm6lypyzqTR+Wh6Vi8L+gYgDce6oOpt69upQ9hsQ5cVp+7IcEI5vEjgiW8la3Z0Xz92hRuHzu7elaGwHm1zlXeaXn/tadVxJnOJP2hxLP1atXw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:32:40.4635
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a618d0a4-6bf5-4a96-1247-08df606ab989
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E79.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR10MB997671
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX8/2empL87meZ
 SMK3XFmtdvfPloXXio+mQTL6Uk7SNxn0jr5a9JE+GIvWt+W2eQ4lYyZWdkfj2AEpc2dI5fiovlQ
 +dg+m2iWeFNHjxzDM/d/MdKOY9fBaRrF/+q7m0dCnlpzSRvf3btebibV8V6cQH+BdbvtdZD+Qky
 soEuuyTjBYoHr4XYWtvMjUFoGAwUHkCK7xXroP/b3XRgwZyY/Ao8R/y8l8p52ETHDPd3TfVhrw6
 eWoHFK+5AQ7xKupmnL3cnPc/BLp9jiL5qjX6cLlR+SKdIIBHNY3NP2sDCW269h5G9uBb6QYx/BX
 IwGZn8+szBNo61jvxqwwG8CSPU/STR+0yp9BBqRaRbmMrS52xYLGx9CO+B3FA0sGZT1npAE/kF1
 5pHavW3o7uMOLt5e4D9gFq5SKj2hGN4EVsBRrTh/3zboO84AlcXt6zbZ9NsdpsUhKVxDGyx5T9d
 D9WYEambS5xTie6xyxg==
X-Proofpoint-ORIG-GUID: BwAwssRRdOuMWh2Z7k6t_FhFX8rrAZVn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX8Av8QAHy1Xk+
 OMyQ/niPDKo9weI8MzGjTTkZEaUDnap9r1c/jRTtRnk4Lla+yIbPZGK1AJoRnOtQzhaVuxrT7Jc
 3hQTQw8QKMsU4UEEzu2EmvGrsgs4UWs=
X-Authority-Analysis: v=2.4 cv=HrjjiETS c=1 sm=1 tr=0 ts=6b2ade6d cx=c_pps
 a=hroH2nosuffgF65CSEropA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8
 a=WTYQsE2WKpIfVZGmuXwA:9
X-Proofpoint-GUID: BwAwssRRdOuMWh2Z7k6t_FhFX8rrAZVn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 clxscore=1011 priorityscore=1501 suspectscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220065

cqspi_configure() only reprogrammed per-device CS timing (CQSPI_REG_DELAY)
and the read-capture register when the clock frequency changed, not when
the chip-select changed. In a multi-device setup where both devices
operate at the same frequency, a CS switch leaves the previous device's
timing parameters in hardware.

Split the update condition: baud rate divisor is updated on clock change
only (it is frequency-derived), but the per-device delay and read-capture
registers are now updated on any CS or clock switch.

Fixes: 140623410536 ("mtd: spi-nor: Add driver for Cadence Quad SPI Flash Controller")
Cc: stable@vger.kernel.org
Reviewed-by: Moteen Shah <m-shah@ti.com>
Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi-cadence-quadspi.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index 5422d7a0940d..670fed73f0bb 100644
--- a/drivers/spi/spi-cadence-quadspi.c
+++ b/drivers/spi/spi-cadence-quadspi.c
@@ -1303,8 +1303,9 @@ static void cqspi_configure(struct cqspi_flash_pdata *f_pdata,
 	struct cqspi_st *cqspi = f_pdata->cqspi;
 	int switch_cs = (cqspi->current_cs != f_pdata->cs);
 	int switch_ck = (cqspi->sclk != sclk);
+	bool reconfigure = switch_cs || switch_ck;
 
-	if (switch_cs || switch_ck)
+	if (reconfigure)
 		cqspi_controller_enable(cqspi, 0);
 
 	/* Switch chip select. */
@@ -1313,16 +1314,25 @@ static void cqspi_configure(struct cqspi_flash_pdata *f_pdata,
 		cqspi_chipselect(f_pdata);
 	}
 
-	/* Setup baudrate divisor and delays */
+	/* Update baudrate only on clock change. */
 	if (switch_ck) {
 		cqspi->sclk = sclk;
 		cqspi_config_baudrate_div(cqspi);
+	}
+
+	/*
+	 * Reprogram per-device CS timing and read capture on any
+	 * chip-select or clock switch. Without this, two devices at the same
+	 * frequency would each see the other's timing parameters after a CS
+	 * switch, since the lazy clock-only check would never trigger.
+	 */
+	if (reconfigure) {
 		cqspi_delay(f_pdata);
 		cqspi_readdata_capture(cqspi, !cqspi->rclk_en,
 				       f_pdata->read_delay);
 	}
 
-	if (switch_cs || switch_ck)
+	if (reconfigure)
 		cqspi_controller_enable(cqspi, 1);
 }
 
-- 
2.34.1

