Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797971579;
	b=HTJ9Bx9W75ICfk/jrw8z6dBo+LWjX2z1pt9I6Vp2XGxUTi5p7Y1s5rWELO5XTCoYIcaw
	 X5f2vRDKQ85I3da7e25eBUVrggMjqA4Ie/GemBgKX95sFvinao9n2bPiQv7yecpo+M0Uh
	 qocP/fpD3/hZOwdxcciawiUf8x3chYoygDklGlo5Lg52JCvHkFDw/qoNQXKSDQ46t2W2K
	 zqTIWia2h1WJfA7GL5kmReJiDPsWamvmgV68JhN0OT9sWFJPj2lh+xnOIoYheG6LiFLRI
	 SBXJFtyrgK6QxcBGl3up+NamTEr1D6DhQD8Zu4DM8RO+C6KSOcpDPx71uZkt29QNTDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971579;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=zvZsOOueNhZGb4PEtCLFbxLpkrInlKJHsI+DTo879zI=;
	b=amp5k5tmC3Q3fCBSq1sqt5cD9xf/Ud980W7pZO0oirz/2y6Fy9Eb7BSkmLio2I/411ar
	 Wpo22QwFjsKfJGCf7++yhetzuhseCj14klwqGkEt3zECuJMioYKV/tc2dQq45Ak0Lj4PG
	 27z1cRv1/QW4EjAytyAEc4Oc5nvsYOhTbwY/BFa1f17yAHVwW4LMFAY2Ej75F+Wz7Vhv/
	 YqaA/XE7yQSTYPfr/ISZbE2zeqVKewbqJqTBr20Uh/s6ncQkfuRKt688ES+Sbk9ry4HcF
	 JwTPKLn/a7hvyYDaB92GNPBFzsXfTNxxuIXdRgnNdtPz4F/wwTnvVsgeA2jcdiXcpSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=iZ7nCw46;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=MBl11KY4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0C8606A33A;
	Tue, 22 Dec 2026 20:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C0C8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=iZ7nCw46;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=MBl11KY4
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMJk4sk642715;
	Tue, 22 Dec 2026 14:32:31 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=zvZsOOueNhZGb
	4PEtCLFbxLpkrInlKJHsI+DTo879zI=; b=iZ7nCw46nk1o6Tb2AeraqaVE3UykQ
	rGzww9Zr8tRE39oNMPMCK4TUVhXZTL55owsDfE+E57ORZrEx8kPHJ01CIw/zr+sd
	ZYqOo2OOviiTTovzN0DzZo11UYhKS3roHdJ/CTGvyqT35XyXQNKUB+OMM0dX5YbF
	NoHUtvwRri1ewwKwzkcakWAPT3VhPCXVQzqKodNe5PGsJDrNen7tabF960eOUxeB
	bax/yZF8h56IOtwbdsxAU7suOJNA+XUqHTh6TTPMFvpXnACUgjBKueHEegtE5fVh
	Ih/IaXSJqVROrtXGjyxt/PFnpRMb2Qof2+ik2RAvjrZeSWvERdaF/TMYQ==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012021.outbound.protection.outlook.com [40.107.200.21])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqmv7uq6a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:32:31 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mLbQcJrtJnmtt20KXagsH3Cy5xXauqsZZnTz3V/6XSxARRDIMqc///x5ennW5/FQ2qKZmdcM+9GTrlGTP9pG6m0ca1SybobCu5i2p20IWGrEIcgSRbHJ6tD/3/jVGDLiB5ZWoH3VSUpC5BSgZs8ucJA9dkVjsn3TAzx+70omJks+O/oYF+E6QwiGgYAYF+apwllBCC/aeaEg38y8ABE8fmlWRpvATvwqcLEufvhgdPm4Rl4jvDIxGmOZbGZ3NCb0CFmJGl0n7N9Ce1jUUyynroVnckxtBPEuhifSZzDF6dphpc7DCRMGJO/vC2NsrKQgfrLjtuXlauW5msOESk48MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zvZsOOueNhZGb4PEtCLFbxLpkrInlKJHsI+DTo879zI=;
 b=xOju2QWZZf1rgDll7pAqA6r7B1xviqvJomAtpJQ3gadfAk1nDqyQ6o+O4M+hYZI7e+hHSgw3KRrMAxzIDtpK8RLGH40hxGwnBHJ6tr/M3AoFiAXYWrnvsESnMR0yUxXq4i3QtEF6iXmU/wCQTlCWtxX+vDTryOB0gK1+j8qkj7Y59/JfzURQVHzauerWtoV0iD4S7FwcdM6xNxEKLXgMMic5n09BOQPLsk6828TxZBekATJtYiqFIW/CUNHDI5x2uRLTyxAbqpfQKE7SaFAvWviQhTReAOIZN1ofGhwqC7PVQKVx4OEsocSIMS5fLidoxgfw2ug64tKk0MA0/gil5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zvZsOOueNhZGb4PEtCLFbxLpkrInlKJHsI+DTo879zI=;
 b=MBl11KY4SH8vot0TuUJdiRQBdQBOacWLxa5zM9wvxg45owYNUJtEfJdnLFObhnc8YQRACkJjtptkKd6GTUAAXnYeHhjKGAXT3LiiJQML6K8gNS/QjtE4UsSzwu+utGlGrOXPV/Avs66ma5gWhQvPwF9h0stk+A2vuhq+rPVLlVE=
Received: from CH01EPF000C6C0E.namprd02.prod.outlook.com
 (2603:10b6:61f:fc00::bb1) by LV8PR10MB7725.namprd10.prod.outlook.com
 (2603:10b6:408:1e6::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 20:32:08 +0000
Received: from BL6PEPF0006C3DD.namprd02.prod.outlook.com
 (2603:10b6:20f:fc04::a08) by CH01EPF000C6C0E.outlook.office365.com
 (2603:10b6:61f:fc00::bb1) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 20:32:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BL6PEPF0006C3DD.mail.protection.outlook.com (10.167.249.232) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 20:32:07 +0000
Received: from DLEE201.ent.ti.com (157.170.170.76) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:31:40 -0600
Received: from DLEE210.ent.ti.com (157.170.170.112) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:31:40 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 14:31:40 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMKVXA83774297;
	Tue, 22 Dec 2026 14:31:34 -0600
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
Subject: [PATCH v12 00/19] spi: cadence-quadspi: add PHY tuning support
Date: Wed, 23 Dec 2026 02:01:07 +0530
Message-ID: <20261222203126.648930-1-s-k6@ti.com>
X-Mailer: git-send-email 2.34.1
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
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DD:EE_|LV8PR10MB7725:EE_
X-MS-Office365-Filtering-Correlation-Id: 10c9702a-9ad5-4739-56f9-08df606aa60d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|1800799024|23010399003|7416014|82310400026|56012099006|6133799003|3023799007|921020|18002099003|260925022911599003|260925021911599003|260925021311599003|261021135927099003|261022115727099003|261028144727099003|261026135527099003|261026130827099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|261022113327099003|261021133027099003|261009221227099003|261026121527099003|261022075727099003|261026140227099003|261021130227099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	DKcv+wEyz5y7MSUtuf1t/wtPQPxk8/qjozMlnBGp1X5aMdXo0FHG/yjNumdj+Toy/ieJFckzlNp9SVjxw0xg/eN0T3+ARW83OaLVSk5xXMsVqWF8gfijL8Gax6mQZab8y168X+P0cOEsOVRDla0Yq9JaROMhON+s4PbECGDGsteKFr89PvcPr6R7z5U4bkduya9HmEYxHcBg7wu65l4FWswKrkmVwCIaGb1djeDZ2qGPPxXIq/Ng2QCG6rKKhq44yu2/LgoI0qdzS74DJsqjPen7E7scVoHtniUtzCicNy074qfylA0DQ2Z8ZCntQ21KyG0Ue0FYnsxqBBYq4Y1ct0tU9QhvYvDD5se+eg6wK6wrIVG7hgagPhMxzzgbWlqsjz+5aaYhls0RU5HGUoaWX1NHna/zQYJa6s8GZgudbEkhIB85FbKTih13CHBGhHcgmYfgE1dYV7r3jgBxXVknxw+eb3HHCn2aXmSbPHuTCD/kgXH02CO+guxlYptd4yXWnwydpQxRE43bWQe+beaVnDHtJLg+sDwOz4DKdkcKaJ0Q+fMmWbn2I6DDb3PL8qXdNEFmnP45wxL/mJPZKZ89PX2k5PuZPtniZ1m0rKNO/ddY3pz1JveHLQ744LCZ/uyMHwH+hjJ/4P5Kgm1g8IC3baPASKcG9hemq10iT6KTeWCsu63GP7a4ZxIMIYzEfshXQ7LPuznib97KePKlhZbWow==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(1800799024)(23010399003)(7416014)(82310400026)(56012099006)(6133799003)(3023799007)(921020)(18002099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021135927099003)(261022115727099003)(261028144727099003)(261026135527099003)(261026130827099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(261022113327099003)(261021133027099003)(261009221227099003)(261026121527099003)(261022075727099003)(261026140227099003)(261021130227099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tmcoFuM1Z+FRtM70G7IGDSX0DixU12n+nQfx7uGQfbTKhhSm+ffFXWMDnzc0uHaFg3NoCIrqoXcCdXnCUfs5FurcsDW55ZHgthKZW+WaMAlPK1dW30ACuy1xXsrj0mrv6sgES7bcB8z4+XEm2CUxnJ7578eRwx6FQexZUGmX724b+WX8nG9RnJGzYfziYa0IXXMjdREapWDxUvvIFaS2MPFCNIWS4gNkit/0g6b5bTJ6amaCv60V8FzDb41gPVGMY83X3GYEjSEsXqViNFrKTa6yujVUJZXA2q0syHFK6LzwG29ImnIQ5xk5dkPLddBbbcvfvNEzDuuyJDS+X5sCAZqAxiXlQh79tV1l+nu0Qk74/8+JiEFU5foYScDgEMT+30eWfCIpu8h23dWnndve45h8dUHbc1uA3tzmkOT2yuSzYWfd74W0cPssQYwVw3if
X-Exchange-RoutingPolicyChecked:
	huQ5j6IPTXfiiIn1F2NQcgcJFU4XC/gR34MKmVjB8/Mn8PxV6h9f1rGiImSm/OVjJn5yiMjWcvas/MbjPJx1uS6dqDxw0KN4XDXXSGQKIvS2EsNeBgZ83q3V28aHHpXyQeeVAvv+u3A2g9JAofrFfRxtvma91/N80OYtnAqOCvMsd4/YCnwu2Tz2WhAJEudfH2adSdxeR+6vyHVhUfs3/vKpv3u+QnVqpRwfdt4xxdpYxufiEvuGS6gYP61e4sxaBd488gcbztWGv7ipdNIJPSpbkvnBwCCxzJZtbS736JAg9v77RGtWAPC0FDw+24V65WwubcL8Fan/bxJjFWEWtg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:32:07.6890
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 10c9702a-9ad5-4739-56f9-08df606aa60d
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL6PEPF0006C3DD.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR10MB7725
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX3GZ7J9icrYx1
 Yxq2sfcB8h5G52O7+NG9KKQDqOl+XBd24Sn2dvH8b3f0fnDYxLBSQvKYEFgQrZ81Mdtmf+Lyw0K
 Hq199k61OZRYq/HRK8pi8pnoUmoV6u/QYnqC9IntQoIKcF2C2bJIQqiymbgnUfLtgpVpXPAt60T
 atI0gxkKEY4mp9+N/t/2odQaKhBGTTtfqo3rOo8NcpkDMNBECaWRmNdyKCUq8S6E7DZCUna9fzi
 nZYDosFdpcO2gmuThwpae8YqzCu5zRe00t06LRhCZFMBUVUUbxbHf9thgRmwOWcoVfyKm3Y2M3V
 YiXm97rJ+0Ij/qxP7oqq61sERJiLeqf5n2E5zLBQr64nxYRzNLAe1W/lPYn+GcGMTgVVPUUuh+O
 6ftCbsmMlO/vexlW2Fa5EoSaFU03VPOEBuKp9jxvzj78lNTlC/0ZLCmYbHah6Oa8TpzPYMFVkpA
 yqleFupN6H/IZ1/WFnA==
X-Proofpoint-ORIG-GUID: gLgE6De3qwZ3hoTIOiFlCfIs-_Lzub5z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfXzOKqW336K85p
 sKMbTAUUrIpuwds7ZaeMNt2UP0Up7fo2yAvef2726gRdNP+7yDlNyESN4KWMnLwmFOqlwoNci0h
 iut943jNQHwXliuel7/0fApGbxJ84Uo=
X-Authority-Analysis: v=2.4 cv=HrjjiETS c=1 sm=1 tr=0 ts=6b2ade5f cx=c_pps
 a=qCFiEXCgs887QpJba4awmw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8
 a=jMQOl8K0s5bfNsLunykA:9
X-Proofpoint-GUID: gLgE6De3qwZ3hoTIOiFlCfIs-_Lzub5z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220065

This series implements PHY tuning support for the Cadence QSPI controller
to enable reliable high-speed operations. Without PHY tuning, controllers
use conservative timing that limits performance. PHY tuning calibrates
RX/TX delay lines to find optimal data capture timing windows, enabling
operation up to the controller's maximum frequency.

Background:
High-speed SPI memory controllers require precise timing calibration for
reliable operation. At higher frequencies, board-to-board variations make
fixed timing parameters inadequate. The Cadence QSPI controller includes
a PHY interface with programmable delay lines (0-127 taps) for RX and TX
paths, but these require runtime calibration to find the valid timing
window.

Approach:
Add SDR/DDR PHY tuning algorithms for the Cadence controller:

SDR Mode Tuning (1D search):
 - Searches for two consecutive valid RX delay windows
 - Selects the larger window and uses its midpoint for maximum margin
 - TX delay fixed at maximum (127) as it's less critical in SDR

DDR Mode Tuning (2D search):
 - Finds RX boundaries (rxlow/rxhigh) using TX window sweeps
 - Finds TX boundaries (txlow/txhigh) at fixed RX positions
 - Defines valid region corners and detects gaps via binary search
 - Applies a fixed room-temperature offset for optimal point selection
 - Handles single or dual passing regions with different strategies

Patch description:
Infrastructure (1-5):
 - Patch 1:   Add spi-max-post-config-frequency-hz to describe maximum
              frequency achievable post controller configuration; it
              must be greater than, and requires, spi-max-frequency
 - Patch 2:   Add spi-phy-pattern-partition phandle for
              NOR flash PHY tuning pattern location
 - Patch 3:   Parse spi-max-post-config-frequency-hz in spi.c; adds
              spi_device.post_config_max_speed_hz (0 when not set
              keeping all existing DT fully compatible), capped to the
              controller maximum and ignored if not above max_speed_hz
 - Patch 4:   Extend spi_mem_adjust_op_freq() with a bypass: once tuning
              has succeeded (mem->tuned), if op->max_freq equals
              post_config_max_speed_hz, return immediately leaving
              op->max_freq unchanged. All other ops are capped to
              max_speed_hz. Also require per_op_freq controller
              capability for post-config ops in
              spi_mem_default_supports_op()
 - Patch 5:   Add execute_tuning callback to spi_controller_mem_ops and
              spi_mem_execute_tuning() wrapper in SPI-MEM core;
              serialises access via spi_mem_access_start/end, rejects
              GPIO chip selects, skips ops rated below the post-config
              rate and sets mem->tuned on success

Cadence QSPI Implementation (6-14):
 - Patch 6:   Reprogram per-device CS timing on any chip-select switch
 - Patch 7:   Move cqspi_readdata_capture() earlier (preparatory)
 - Patch 8:   Add DQS bit to cqspi_readdata_capture() (preparatory)
 - Patch 9:   Add complete PHY tuning support: DLL management, pattern
              verification (NOR via spi-phy-pattern-partition phandle,
              NAND via write-to-cache), SDR 1D and DDR 2D search
              algorithms with a room-temperature offset, AM654-specific
              execute_tuning entry point; tuning is skipped when the
              ref clock exceeds the post-config rate
 - Patch 10:  Skip DDR PHY tuning for 2-byte-address operations via a
              new CQSPI_NO_PHY_TUNING_WITH_ODDR_2B_ADDR quirk flag to
              work around AM654 OSPI erratum i2383
 - Patch 11:  Refactor direct read path for PHY support (preparatory)
 - Patch 12:  Enable PHY for direct reads at the calibrated frequency
              when both transfer boundaries are 16-byte aligned,
              falling back to the base rate otherwise; STIG ops also
              run at the base rate. Also reprograms DLL on chip-select
              switch when two devices have different calibrated
              settings, and disables PHY for a CS whose DLL fails to
              resync
 - Patch 13:  Enable PHY for indirect writes of at least
              CQSPI_PHY_MIN_INDIRECT_WRITE_LEN bytes; other writes run
              at the base rate
 - Patch 14:  Reprogram the PHY DLL (master config and RX/TX taps) on
              runtime resume, since the DLL loses its lock when the
              OSPI controller is power-gated

MTD core (15-19):
 - Patch 15:  Extract spinand_select_op_variant() into a shared helper
              spinand_op_find_best_variant() with a skip_mask
 - Patch 16:  Negotiate optimal controller operating point before dirmap
              creation; iterate all read variants in performance order
              across ODTR and SSDR interfaces, reconfiguring the chip
              for each candidate; re-pair cont_read_cache after PHY
              tuning via read-mode matching
 - Patch 17:  Extract spi_nor_spimem_get_read_op() helper (preparatory)
 - Patch 18:  Execute controller optimization in spi_nor_probe() before
              creating dirmaps
 - Patch 19:  Reset max_read_op frequency for security register reads

Testing:
This series was tested on TI's
AM62Ax SK with OSPI NAND flash and
AM62Px SK with OSPI NOR flash:

Read throughput:
|----------------------------------------|
|                | non-PHY   | PHY       |
|----------------------------------------|
| OSPI NOR (8D)  | 37.5 MB/s | 218 MB/s  |
|----------------------------------------|
| OSPI NAND (8S) | 9.2 MB/s  | 35.6 MB/s |
|----------------------------------------|

Write throughput:
|----------------------------------------|
|                | non-PHY   | PHY       |
|----------------------------------------|
| OSPI NAND (8S) | 6 MB/s    | 9.2 MB/s  |
|----------------------------------------|

Test log: https://gist.github.com/santhosh21/b73a266a8999e3d83501112f5012e2bc
Repo: https://github.com/santhosh21/linux/commits/phy_tuning_v12

Changes in v12:
 - Require spi-max-frequency alongside spi-max-post-config-frequency-hz,
   which must be greater than it
 - Apply the post-config rate only once tuning has succeeded
   (mem->tuned), and skip ops rated below it
 - Move the CS timing patch ahead of the PHY patches, add Fixes and
   Cc: stable
 - Skip tuning when the ref clock exceeds the post-config rate or the
   pattern read cannot use PHY
 - Set the capture edge bit for PHY reads, disable PHY on a DLL resync
   failure and run non-PHY transfers at the base rate
 - SPI NAND: reconfigure the chip for each candidate variant and pair
   cont_read_cache by read mode
 - Drop cqspi_memcpy_fromio() and the spi-max-frequency parsing removal
 - Fix other, smaller correctness issues raised by sashiko-bot
 - Drop tags from patches that changed significantly
 - Rebase on v7.4
 - Link to v11: https://lore.kernel.org/linux-spi/20261105105832.2134313-1-s-k6@ti.com/

Changes in v11:
 - Rebase on v7.4-rc1
 - Collect tags from Srikanth and Moteen
 - Link to v10: https://lore.kernel.org/linux-spi/20260929063529.1235417-1-s-k6@ti.com/

Changes in v10:
 - Gate the frequency spi_nor_spimem_get_read_op() propagates on matching
   protocol shape, and add a patch resetting max_read_op.max_freq around
   the security-register read override
 - Split cqspi_tune_phy() into cqspi_tune_phy_read()/cqspi_tune_phy_write()
   so PHY_PIPELINE is never set on writes, per AM65x erratum i2189
 - Fix spinand_try_ranked_variant() to only clear, never set
   cont_read_possible on ranked-variant fallback
 - Fix other, smaller correctness issues raised by sashiko-bot
 - Collect tag from Miquel
 - Link to v9: https://lore.kernel.org/linux-spi/20260825171737.776052-1-s-k6@ti.com/

Changes in v9:
 - Fix off-by-one in DDR PHY TX search loops
 - Fix cqspi_tune_phy() to unconditionally execute the disable path
   and restore CQSPI_REG_READCAPTURE on enable error rollback
 - Fix other, smaller correctness issues raised by sashiko-bot
 - Link to v8: https://lore.kernel.org/linux-spi/20260821114822.4040338-1-s-k6@ti.com/

Changes in v8:
 - Re-pair cont_read_cache with the selected read_cache variant via
   protocol-shape matching after PHY tuning instead of unconditionally
   diabling continuous read
 - Rebase on v7.2
 - Collect tag from Miquel
 - Link to v7: https://lore.kernel.org/linux-spi/20260811183313.1550425-1-s-k6@ti.com/

Changes in v7:
 - Serialise spi_mem_execute_tuning() with spi_mem_access_start/end and
   reject GPIO chip-select configurations
 - Fix cqspi_phy_apply_setting() to also write the calibrated
   read_delay to CQSPI_REG_READCAPTURE, previously software-only
 - Use local op copies for pattern write/verify instead of mutating
   the caller's op templates in place
 - Fix the READCAPTURE bypass bit in cqspi_tune_phy() to match the
   value validated during calibration instead of being hardcoded
 - Enable PHY before starting the indirect-write state machine instead
   of after; the old order was a guaranteed deadlock
 - Add a new patch to reprogram the PHY DLL on runtime resume
 - Fix continuous-read and ODTR/SSDR template handling on ranked
   fallback in spinand_try_ranked_variant(), preventing data
   corruption after a fallback
 - Fix other, smaller correctness issues raised by sashiko-bot
 - Rebase on v7.2-rc7
 - Link to v6: https://lore.kernel.org/linux-spi/20260723110219.3180747-1-s-k6@ti.com/

Changes in v6:
 - Add maxItems to spi-max-post-config-frequency-hz property
 - Rebase on v7.2-rc4
 - Collect tag from Krzysztof
 - Link to v5: https://lore.kernel.org/linux-spi/20260717185116.2065505-1-s-k6@ti.com/

Changes in v5:
 - Rename spi-max-post-config-frequency to spi-max-post-config-frequency-hz
   per DT schema unit suffix convention
 - Rename CQSPI_NO_2BYTE_ADDR_PHY_DDR quirk to
   CQSPI_NO_PHY_TUNING_WITH_ODDR_2B_ADDR for clarity
 - Rename SPI NAND identifiers to remove PHY-specific terminology:
     spinand_configure_phy()     -> spinand_optimize_controller()
     spinand_try_phy_ranked()    -> spinand_try_ranked_variant()
     spinand_reset_max_ops()     -> spinand_reset_max_freq_ops()
     spinand_op_find_best()      -> spinand_op_find_best_variant()
     phy_read_variants (field)   -> all_read_variants
 - Replace bool odtr parameter with enum spinand_bus_interface iface in
   spinand_op_find_best_variant() to preserve the existing enumeration
 - Replace cqspi_get_phy_pattern_offset() with per-flash probe-time
   phandle lookup in cqspi_of_get_flash_pdata(); fixes incorrect pattern
   offset selection when multiple flash devices share a controller
 - In cqspi_tune_phy(), reprogramme and resync the DLL when the active
   device's calibrated settings differ from hardware
 - Edit cqspi_phy_apply_setting() to update phy_setting.rx and
   phy_setting.tx alongside phy_setting.read_delay
 - Reprogram per-device CS timing (CQSPI_REG_DELAY and read-capture register)
   on any chip-select switch, not only on clock changes
 - Move post_config_max_speed_hz early-return to the top of
   spinand_optimize_controller(), before any state is modified
 - Remove dead NULL guards on SSDR op templates in Pass 2
 - Downgrade tuning-failure log messages from dev_warn to dev_dbg
 - Rebase on v7.2-rc3
 - Collect tags
 - Link to v4: https://lore.kernel.org/linux-spi/20260618073725.84733-1-s-k6@ti.com/

Changes in v4:
 - Add spi-max-post-config-frequency instead of extending spi-max-frequency
   to accept an optional second value
 - Replace spi_mem_apply_base_freq_cap() with spi_mem_adjust_op_freq() extension
 - For SPI NOR/NAND, execute PHY tuning before the dirmap creation
 - For SPI NAND, execute PHY tuning across all operation variants available,
   perform duration comparison, and select the best resulting variant
   by taking controller-specific restrictions into account
 - Move i2383 check from cqspi_supports_mem_op() to cqspi_am654_ospi_execute_tuning()
 - Rename cdns,phy-pattern-partition to spi-phy-pattern-partition,
   cqspi_phy_enable to cqspi_tune_phy and f_pdata->use_phy to use_tuned_phy
 - Remove redundant spi-max-frequency parsing in driver cqspi_of_get_flash_pdata()
 - Extract DMA refactoring into a preparatory patch
 - Rebase on v7.1
 - Collect tags from Miquel
 - Link to v3: https://lore.kernel.org/linux-spi/20260527175527.2247679-1-s-k6@ti.com/

Changes in v3:
 - Drop spi-has-dqs DT property; DQS is now enabled automatically when
   the selected read operation uses DDR signalling (dtr flags in the op)
 - Extend spi-max-frequency to accept an optional second value forming a
   [base-freq, max-freq] pair; the presence of two values signals PHY
   tuning intent and encodes both the conservative base speed and the
   calibration target in one property
 - Add base_speed_hz to struct spi_device (spi.c/spi.h) and parse the
   two-element array there; single-value DT is fully backward-compatible
 - Move frequency enforcement from the cadence driver to core: new
   spi_mem_apply_base_freq_cap() called from spi_mem_exec_op() replaces
   the per-driver cqspi_op_matches_tuned() and non_phy_clk_rate field
 - Propagate the tuned max_freq to dirmap op templates after
   execute_tuning() succeeds; store persistent op templates in
   spi_nor.max_read_op and spinand.{max_read,max_write}_op so the
   frequency writeback survives across the probe call
 - Replace NOR pattern partition lookup by name with a
   cdns,phy-pattern-partition DT phandle pointing directly to the
   partition node
 - Add CQSPI_NO_2BYTE_ADDR_PHY_DDR quirk and reject 2-byte-address DDR
   ops in cqspi_supports_mem_op() to work around AM654 erratum i2383
 - Remove RFC tag
 - Rebase on v7.1-rc5
 - Collect tags from Miquel
 - Link to v2: https://lore.kernel.org/linux-spi/20260113141617.1905039-1-s-k6@ti.com/

Changes in v2:
 - Restructure the .execute_tuning() call from spi-mem clients instead
   of mtdcore with best read_op and write_op (optional) passed
 - Add compatible-specific .execute_tuning() call which can be called by
   spi_mem_execute_tuning() if exists
 - Handle tuning requirement check by controller instead of spi-mem
   clients
 - Add support to write the phy_pattern to cache if relevant write_op
   is passed or get the partition offset which contains the phy_pattern
 - Add tuning algorithm for DDR mode
 - Add support for DQS
 - Restrict PHY frequency to tuned operations
 - Link to v1: https://lore.kernel.org/linux-spi/20250811193219.731851-1-s-k6@ti.com/

Signed-off-by: Santhosh Kumar K <s-k6@ti.com>

Pratyush Yadav (1):
  mtd: spi-nor: extract read op template construction into helper

Santhosh Kumar K (18):
  spi: dt-bindings: add spi-max-post-config-frequency-hz property
  spi: dt-bindings: add spi-phy-pattern-partition property
  spi: parse spi-max-post-config-frequency-hz into
    post_config_max_speed_hz
  spi: spi-mem: teach spi_mem_adjust_op_freq() about post-config ops
  spi: spi-mem: add execute_tuning callback and spi_mem_execute_tuning()
  spi: cadence-quadspi: reprogram CS timing on every chip-select switch
  spi: cadence-quadspi: move cqspi_readdata_capture earlier
  spi: cadence-quadspi: add DQS support to read data capture
  spi: cadence-quadspi: add PHY tuning support
  spi: cadence-quadspi: skip DDR PHY tuning for 2-byte-address ops
    (i2383)
  spi: cadence-quadspi: refactor direct read path for PHY support
  spi: cadence-quadspi: enable PHY for direct reads
  spi: cadence-quadspi: enable PHY for indirect writes
  spi: cadence-quadspi: reprogram PHY DLL on runtime resume
  mtd: spinand: extract variant ranking logic into
    spinand_op_find_best_variant()
  mtd: spinand: negotiate optimal controller operating point before
    dirmap creation
  mtd: spi-nor: run controller optimization before dirmap creation
  mtd: spi-nor: reset max_read_op frequency for security register reads

 .../bindings/spi/cdns,qspi-nor.yaml           |   17 +
 .../bindings/spi/spi-peripheral-props.yaml    |   18 +
 drivers/mtd/nand/spi/core.c                   |  462 +++-
 drivers/mtd/spi-nor/core.c                    |   97 +-
 drivers/mtd/spi-nor/otp.c                     |    5 +
 drivers/spi/spi-cadence-quadspi.c             | 2234 ++++++++++++++++-
 drivers/spi/spi-mem.c                         |   99 +-
 drivers/spi/spi.c                             |   16 +
 include/linux/mtd/spi-nor.h                   |    4 +
 include/linux/mtd/spinand.h                   |   14 +
 include/linux/spi/spi-mem.h                   |   21 +
 include/linux/spi/spi.h                       |    4 +
 12 files changed, 2847 insertions(+), 144 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.34.1
