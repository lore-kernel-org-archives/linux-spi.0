Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797971589;
	b=FFF+aMP+eSG3Wt+T+ZT65biBQH8vU35s1PQRiGglYSm6wr9lKlaEM319uAxWUdMIUxfe
	 a0HvBz/PdF7CBv7VM6vhK4Iq06Kn52IvOMuexRmWWtUwd5B44pKPHijFwxsHtroVENcmy
	 sz2kKdKraU7VM+C+1kZ+eQjEKEfHf012owEt152s88LAXndSmBpIs8pOvAt1DQ4OtXtdQ
	 Osv5B6l+6qPFdkrBLhOH6Rg3CFUGdbDPZSpsQPZ2GKl6Q8n5akvR9NsSmgVDqNjpKLutr
	 ajHwW4Zb5e02vTcvbyivlmXVpF2q8Zw7zE6xvCAJ8mw51oKoKAgWaPV4gPUiwjJxsJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971589;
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
	bh=TK48oOP/LUkRQm8usFHBLZ8y9IDxbQrTQ1GBssK6S2Y=;
	b=E3p19JB3Pvwx/jfUDP87/4A+TWte+GCrBwhritqZS9lKq59pbQQHBIjWpo9aX7kL5gPs
	 Ld4LD8/+El4CIUos+q1s3XGm+hB/ouMD3fJBAuD7pYdwpfRoO6P3S14uV4BNN+vR4hF02
	 KIyH56ezbwpfLCC9rdVs1NkSbeS95C+FvQS9s8PPDPjGsVOq6ldbL6L0l4+j1IOgxLzLW
	 NwLGotNWTsWpzQgJIlF31mcEthAlY3TEDIKh6mgxKRXdj7eRRTo26Wx6YwG79TKlt+/me
	 WG430Yn1/Vf8hto7ztXFeV2kq0GCiWt2nLxJ24g0beOs1R63nU52Y/frP53fVAIQHMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=I6mOKRwU;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=TRCBWcRV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21336606A68A;
	Tue, 22 Dec 2026 20:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21336606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=I6mOKRwU;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=TRCBWcRV
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMJk3Us642707;
	Tue, 22 Dec 2026 14:32:49 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=TK48oOP/LUkRQm8usFHBLZ8y9IDxbQrTQ1GBssK6S
	2Y=; b=I6mOKRwUJ6/zTZSKEwwL5e46mFpnIiYKOFJGp5bOQKI7jW1MJzvXFIP0v
	ZvaFLbKxUljNoMmqfldoZQpYHB/6q2by3oAT5m2eK/kRxxEjMxFtYyUyzEY2IIOD
	Q3+RJvVF/o1nIqleKKklDCbjK9reULM/vUrPh+yVK9kHcXo3H8VV2mHgNWrNqIb8
	wwA0l7o+sIbepfbcW1/GZRTEnyC11KGbtxq2hXar6WgTrT0BI1QT8cjSUFPd6hTh
	HfQQVOEMtCCGMhV3wRWJihE1rg1HuKfwa0CUFWLBwz9a5WorteMM7SNmdN1G7oTX
	Fg6kDALy4llKH/a8TfIjD7dQ1OcjA==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010033.outbound.protection.outlook.com [52.101.56.33])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqmv7uq7n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:32:49 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XTTllqJMj+YLJsyNRMNwJm7cCXSkCYaJzw3Jn8MZcjJ4+UPlVoPuHbnpeBVQ/cY+U6+lFPGye2INzIYztPcY6iYrO1o4WdUUk5MbUV7GPvH0VQV0PW9xRbG7FYEpjh/8bm7qsaYgH9Qpkn8fMC7SryD7k7TA1gKDjcvpagsYVE4dUMPcX2nYmuT5ba/9CMdhyVGF7VqcXjx89IX+42zvmZQVUzoNzEEr9dj4X7weBPYMYvXbUufQ7+vHY5cbr2aStI5Y7hhJOGf2CMmMiL8tBA5TwtTiwg4FpCMW/CmixiIlE0dc1GNbzIbmxYHOND9q076veJJmK6MmdWGNVP3a+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TK48oOP/LUkRQm8usFHBLZ8y9IDxbQrTQ1GBssK6S2Y=;
 b=QmkUCWfgmRc3vqfcU/OB5piVbaxKNw3+09qJtFswmw/ZLeAQdCRdsxJFt2Q9ygDDZn/GuHJwXHFE7us81oXf1QXw9GJroSHrSs0ycSt0XtHMOHPkWWRnEWNm4NYocZ/dOoAywq+dME7Y8EWEO1c10rxpVR+XKX+mmfaAD7XrruQ2jRxKW3sQy6sEkJOh14Q+w/kWzB9DP2+2prHPgO1vfvf5JLRzgaB3sNTjjqRotlFhU20vMlG72GxvaDF0kqm8GhU9Jtvz0uU702Zzou6qooTExTPzgivE7AJhO8DhgUQ974MMaJ+5jQ3Yl1+yMTVRGwaEa2DupBLGPRlvOlACxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TK48oOP/LUkRQm8usFHBLZ8y9IDxbQrTQ1GBssK6S2Y=;
 b=TRCBWcRViHF+6Bv5RVic41jjBAS2zCvE7ibNW5PlgHH6WYUkqvh5YLY1zR+BlrO5EmUbdEYM9kjB/N4UmS1//VDAzA817Bni4eSQ7mChuUt/iAp0MVqD2p8wIr1vWE74Pl9K+KiJSgs+TuDJ4QaZP6dJuNZVat+YtlfkYZfWVgs=
Received: from CH0PR03CA0348.namprd03.prod.outlook.com (2603:10b6:610:11a::23)
 by BN0PR10MB4854.namprd10.prod.outlook.com (2603:10b6:408:123::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 20:32:45 +0000
Received: from CH2PEPF000166C1.namprd04.prod.outlook.com
 (2603:10b6:610:11a:cafe::13) by CH0PR03CA0348.outlook.office365.com
 (2603:10b6:610:11a::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 20:32:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CH2PEPF000166C1.mail.protection.outlook.com (10.167.252.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 20:32:43 +0000
Received: from DFLE206.ent.ti.com (10.64.6.64) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:31:46 -0600
Received: from DFLE205.ent.ti.com (10.64.6.63) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:31:46 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE205.ent.ti.com
 (10.64.6.63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 14:31:46 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMKVXA93774297;
	Tue, 22 Dec 2026 14:31:40 -0600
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
Subject: [PATCH v12 01/19] spi: dt-bindings: add spi-max-post-config-frequency-hz property
Date: Wed, 23 Dec 2026 02:01:08 +0530
Message-ID: <20261222203126.648930-2-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C1:EE_|BN0PR10MB4854:EE_
X-MS-Office365-Filtering-Correlation-Id: 19dc30ab-ccb5-4786-3e31-08df606abb98
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|82310400026|1800799024|36860700016|6133799003|921020|18002099003|22082099003|10067099003|261026121527099003|261102123227099003|261009223027099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|261021123027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	U0zFMkVMio3m4G7fauBiGzo2n8TGolsEsz1GCZ0IPn2CFdAGsOW86RJdVB9y2aj/DhB3Eauu3eKYxDGE407c7GjSwwu+eO/HN8gB+Ys2gg8Vxb/CaIcIMQNRnsPbjHAukukn437tp001lroDy/2tAMaN7nkQaEdtKwAUo0g+nltukfGwyE9R2sNqjns/PZ/zPMOfN4cvGJ7Ff2osPL03vIh8jg3rUHUbMJ6vTDMzRnDiKPAsVOySTMpJiKbqe6KbgdA2oT44sJnUnys0gxE473PHC6d07hT6mlr7qVMG3bwdSUCyrV56Z1FMM116F6n/UXMhbBAlBFTFFqHlL4rH6N1pi3C25cZpMdrDcI5vbkDVSJ8Bmnn/1gioJaM3Fde9CF5DEeHtInw6Xbwon0Evi8/x4wq8oXAaX32esO05po9IJjCNKYM4Kpce+PnV7H7VEMxqbShZg4IjakTQ7rgH5XAasdjmFoTeCunc46noCqOpCpIsSmRK+LqLsykin7pisRmDkwbx0p5YDwCYSwjay9umwBT2Y+V3UANLcVTWKP7EMeeDLmAh+B3IEPPrnle15GdpvLi2ajTK/hD573hpTxsWJR37PObf+zJp4uayD7DwKWUzfqW7iXbDUn+j2chqUs4hRrV1FQwIlRcrwMS85vpft04/osBo2vlEdxGYuNJ5mLBAgypHlSm9VNKhCgN7bENXYqFTdr2sAMjJLlqTbVCV2wUzRKmrRqK38nFJ1IbnbizX+ny01YmSjB6NY7mP
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(82310400026)(1800799024)(36860700016)(6133799003)(921020)(18002099003)(22082099003)(10067099003)(261026121527099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021123027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	iLIosKwDNqByU+v/s5vUuHfVnBLtTJex8Vd4amoJZP5OmFA3kLdHUOznH3Soyin2pFFYqBjRMDyabpRCCUneJWpcBTJ0TzLjffMX/8SZotu7iBluhNDKkqwYImN4ddZ80tYm4d/4krUS44wTub8IWbNn8yBO0Az1mRx1wpWut/SDULGSw2hCSSGJWBTeZkmybn6D80MNmLhRtokbFrbU/Mo3Rb3f3mK5RMyeXyesOef42nS7uWuLtLAwxjv+394PWimPSqbG0+cDy6RHttstXu3XljQRKSnGtbXDSI1CY2+P1tluS65uyi3eqqFPh7a/0K0dngev5xTcUWGoRbYPZdsA0wYbnoh3WFrbfZp8i7FXrg00ViTUnWESZtePELVvyf2XPQf5VlBRpmkQB2j6Y+ejt6u7mOTUh7ot6hS+gVDwela9/m0pzJJqQZ5Q83/k
X-Exchange-RoutingPolicyChecked:
	JmJMTStiJy+yeHADnw4kjccyzruZLbBYZIAHk6kPkghgJBnRxXfRyOMiaoQg/W0EqVGcjuWUIcqqAmU+YCRhdvJ/I1aiDte6DNxhOuktPnwhR5CxVN6hquRhe0dEa2Au5FcQP2fO8hgzHcpaD4VgFC2cZQ6nqi1npvlqopmyzPGGrOB55WOMae/RbAmgjAgTK52E3s0N6d07U9IesxQybycb+0XHO/MY3raLBMOjrKq3N/koidODrZk1WR0OTHvOLGNs/A8khYdXO7GOM4ZM/pMct9omEeGliyLShXLR88WoTd7+C3HyJghqhm1WDNwcOIHdcO5taL6Njp6RQt++cQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:32:43.9093
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 19dc30ab-ccb5-4786-3e31-08df606abb98
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166C1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB4854
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX6oJqzBT3tvnL
 YeM8evX/3RSsNYNY/Os0jiPShwSK9Efv8uhlQAuKB0uB9HhaB+9qURzQTFnreSmed5Y37XTSrVZ
 P38xSfT05Z54PqUIZVsriWtWLu0/E/tWLqvhvDyWi8PuoHlArev8rQgteNN8jBuLdxPF6gVuECQ
 hpTlvsf6RjOqHpzSZa0+WoQTxDPzAH2yWfrhwg9TyWRGHjU52RqSrpxVxUaLSQmeVsxJ0NvAu0Z
 rTeQgqhDdnO9AF4eQkLbGdgg5TpUNSaWtgl2tBTCfQLRWcks4tsymwCglkZZIFu9bB437Rt+xf/
 XmFnHv6NntOjxsACmHdywsVCzee2QUESGg2euvg82OTH5HVn+UDTqzXjLLU0ZD441HbRCGeStRq
 GCyfP1avxQgqK/TWw6fWDkNhy8XVQnMw6WmtenjkqdkVSwCXDB+SRrRvcGvfaFpPdvZp7vEIJEq
 /X0aVRdwTzhPyS53oJA==
X-Proofpoint-ORIG-GUID: hMmYHeczmHKIX8-Fh5zzkL2oG9_3cSI_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX30Q8T4uXmb7I
 qaI56Cr+nInwIVb2RpsCptsLxF3EqWaLIcBnk7R3DSYXnVeHiuseyjt3XvRDtFzT81h87Ik8Qhf
 fRa2xEbMVsHBKmiJW1BCPN9Z2735ZpA=
X-Authority-Analysis: v=2.4 cv=HrjjiETS c=1 sm=1 tr=0 ts=6b2ade71 cx=c_pps
 a=3IxC/HLiWPPRhiYFHlIRMw==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=sozttTNsAAAA:8 a=yq2DIpI3RgEP_g99gr0A:9
X-Proofpoint-GUID: hMmYHeczmHKIX8-Fh5zzkL2oG9_3cSI_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220065

Add spi-max-post-config-frequency-hz, a generic property for SPI
peripherals that operate at two distinct clock rates: a conservative
rate always reachable without controller configuration, and a higher
rate achievable only after controller-side configuration.

spi-max-frequency remains the conservative pre-configuration rate and
spi-max-post-config-frequency-hz gives the higher post-configuration
target, which must be greater than it. The property therefore requires
spi-max-frequency.

Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 .../devicetree/bindings/spi/spi-peripheral-props.yaml | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/spi/spi-peripheral-props.yaml b/Documentation/devicetree/bindings/spi/spi-peripheral-props.yaml
index 8a6288e6b20b..036a953254ab 100644
--- a/Documentation/devicetree/bindings/spi/spi-peripheral-props.yaml
+++ b/Documentation/devicetree/bindings/spi/spi-peripheral-props.yaml
@@ -45,6 +45,14 @@ properties:
     description:
       Maximum SPI clocking speed of the device in Hz.
 
+  spi-max-post-config-frequency-hz:
+    maxItems: 1
+    description:
+      Maximum SPI clock frequency in Hz achievable after controller-side
+      configuration, such as PHY calibration. Must be greater than
+      spi-max-frequency, which remains the rate used before that
+      configuration.
+
   spi-cs-setup-delay-ns:
     description:
       Delay in nanoseconds to be introduced by the controller after CS is
@@ -173,6 +181,9 @@ properties:
       Only for STM32H7, (Master Inter-Data Idleness) minimum time
       delay in nanoseconds inserted between two consecutive data frames.
 
+dependencies:
+  spi-max-post-config-frequency-hz: [ spi-max-frequency ]
+
 # The controller specific properties go here.
 allOf:
   - $ref: arm,pl022-peripheral-props.yaml#
-- 
2.34.1

