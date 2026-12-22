Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797971580;
	b=kE9UMUrVHPf5xVxlrUt63obX/bISOePqjUiwfPAAZn+aQvhK2ybby2DF971Z/UrY5aM2
	 k9MwebrCtUff+dZaSpAWZ32Uk76xMFkmutub+IsL/LjndDHy55AKgjlasy6Ix8mHd84Sg
	 uJ3vhGPRblQBj65bfjoMU0dfsecKtjJr/EtIcQQlyPSxLe+JR9Frz6ttkurg9YvdMW2yx
	 tU5pelG7jx+xdcLRiyRTPdad+6JUS7X4A+apq8tYjI7QPaiHgOnnjc08rfmfWZlaTZUAQ
	 rX5dAWoCRk2EFiYiyVnRXWLv+etlamvDAgcQbvrpcjPLDm1Cc8NrPkOs6UIlRQtn2Qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971580;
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
	bh=tB6gGl+GHnVCUFDvJlaeQok2ln4BCD+udS7SRE8nQ7k=;
	b=wcPRq12Vx7mE9HvCili0Q28ZRtAxXHgl5zNl2fSedXahAppO/bgAYJHrxNhcVsQyWpPn
	 HtenUGah7hnuK1m4BJj6PTaLadktUa9QQjxjCQpI/FUKalsLHqaNJxOk/5loRHXr8lr+4
	 SEfN+mfSyqyNnsQosaYzQZxX8oodID0OE8E7puqn2OGLXdyCUqFtbWXZ8ACfhpcv5WU2U
	 lJAMdTjLddKXNummJ6NDgUVvKEa0q458KYrm3EukzCySUdbxVP8Wr7wx+d0D6oWj8ynU0
	 8hPa8gbEKhQrVYH9k8Lng02U4ABk6YMiB1UEMg8xUrmQqfre91aXVd4jW4P1FHBvnQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=mgHumAIO;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=r5tIDvFG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920AA606A33D;
	Tue, 22 Dec 2026 20:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 920AA606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=mgHumAIO;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=r5tIDvFG
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMJk3Dg642696;
	Tue, 22 Dec 2026 14:32:21 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=tB6gGl+GHnVCUFDvJlaeQok2ln4BCD+udS7SRE8nQ
	7k=; b=mgHumAIOjMQJAuyT4b7dUzBYJW8nT+Zd8ufk9ub72ZRLw6+MCw1+TORmu
	I3z+LIU7hclFK9d8Bl5Po5xng34tU/wH34TC8CHpHE4nAV2EREJ0oNxyauWvgOgD
	TXYBNkYwAzoQrVGVZavneIhzfaw4jcDEgA1jv+JCdd3KgJNfCQN2iI/PRew6KbmO
	rNqkqzzjpDrDAqV3ubNAcf/gHiLy2WruyxKacvOI1gnDOMytGU76AvxdzHHjnHKj
	M36LS23IcoJwlwE3OY7t2Q0F4n1HJmtbv6+m2s9G7EfQc3wcdkAho/qnpAIV+bSP
	k7sCnm/IJX9bQs7aKQ/fTSah1P7ug==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012048.outbound.protection.outlook.com [52.101.48.48])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqmv7uq5r-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:32:21 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kr7BZPjWLdgahWYLqS90Ohg0Hdc7M+6q+f1DPNFiXiSwjskvps4Ly0FpzaGVBy0IfRl6p9J1UfzSr+Mkz09tIo1wL7l1mtqXevbXCremhN4dJMmK3Ilq/ewXvdqHr1LxuUxrqfrBjGRGReLqq38m21rbSdT10I0AHcRRyT1LZ39Shg8EnhdHiGOJeKV+E67tQcHu9zZUte+rVUkHP8s9LggixhJ+PaJ/P0Ud+63a+WGIUGT3or8rCbYb49CqNqgQ8iMbXbNRjAHoK884nFdMQO6XVEvPTpKY499TJP2mdAb8IbCcvj5VWYXhF/inPX6S/MO+c15whFSNNNtJt9RpHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tB6gGl+GHnVCUFDvJlaeQok2ln4BCD+udS7SRE8nQ7k=;
 b=aPeZRuOA/E42c5ktIxpkxL7YwBowqmdbgOIre7cmNQJUpnw88xLJp3NdMeNmofXGwiRFebv1JWqEKmTgbkIir4rjeC2/4Uux5dY0XruDgc3WxLAQ38I3qHRK6ldzI2AUwBaQffrfmI6rWtGlD0/dSUUy57Mg/QRJ6W5hDBcCAtyLfjqB5eWi/uJIrmWZLr4/Rz3Yl2FrFx917ygN3yCuSVI9lBzGj8sYLETVXmXYS3cTy2X6EK4/uQ694A9zZiwSxOlwYAFtwMiprmWb9hmEG0yrxwflJQT7QzOy5rjrEMZ2QvBK6wznGBO9+mEuVx4qrlR7OMKAEUy844Jh6em+Ig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=oss.qualcomm.com smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tB6gGl+GHnVCUFDvJlaeQok2ln4BCD+udS7SRE8nQ7k=;
 b=r5tIDvFGGCfC87GRY+hn6bupRQFWPfCYUhVGevQYct8uSR4YE0dYIF/cZp3CKQGBnNoazsf2iKfphTeoqhE4bpJKUJ8LfeqsZldpqkOXYu0UNIcHOMKl3UmcEdjx8mUOQEzLeThUf3yZSV1h6EKgpvRIk7P+N1o75tNUfcBt9j0=
Received: from CH01EPF000C6C1A.namprd02.prod.outlook.com
 (2603:10b6:61f:fc00::bae) by IA4PR10MB912210.namprd10.prod.outlook.com
 (2603:10b6:207:128::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 20:32:18 +0000
Received: from BL6PEPF0006C3DD.namprd02.prod.outlook.com
 (2603:10b6:20f:fc04::a08) by CH01EPF000C6C1A.outlook.office365.com
 (2603:10b6:61f:fc00::bae) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 20:32:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BL6PEPF0006C3DD.mail.protection.outlook.com (10.167.249.232) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 20:32:18 +0000
Received: from DLEE200.ent.ti.com (157.170.170.75) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:31:53 -0600
Received: from DLEE210.ent.ti.com (157.170.170.112) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:31:53 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 14:31:53 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMKVXAA3774297;
	Tue, 22 Dec 2026 14:31:46 -0600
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
        "Krzysztof
 Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v12 02/19] spi: dt-bindings: add spi-phy-pattern-partition property
Date: Wed, 23 Dec 2026 02:01:09 +0530
Message-ID: <20261222203126.648930-3-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DD:EE_|IA4PR10MB912210:EE_
X-MS-Office365-Filtering-Correlation-Id: 48fa0750-2aa3-47e3-c0a7-08df606aac55
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|7416014|376014|56012099006|3023799007|921020|22082099003|18002099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|261026121527099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	cs2ZOXQHtZAonh1nR30va2qwd2yfOTLhYikArRgOaPE0PG5HlU/ejush54NIhSPq4s6beOpWBlT90QwEQVtKqlK371BEv8utI+Dfypt9GZ3vKI+eahTpv9NhY5DzbkI4vb8YIw09daURXFFl2pgIyVXrn8Q9nfN7E5yue8oCmb+japu9u6M+5aEkHhwGrXvVhxBUHpm6y3pas6sLG44A7B3YrQ8KKip2z+2wRVJNaWDZN2NPnht2sPHtJmMcTy+Pqjy/NdMKw5I1MMgciQ2HshdrscTSuUwq4DucmDFGo3HyxQ2znj4emK1pPD2o3LLRcqexAPzGPB3cZdFf83JppEi/OOgQyihc+bnLsa1vNbA9hV1qRqQu5wovkiZGLcj7RpWx1eHLC9Dr4PHeqIEA2lMGluycsTZrQM3NFd3t/HP5Dp9pPmd7sT374TcyzNuVmEHCeivm26Bu+DKAW2f0YEGbV545/6LunV9rdpOsPU5PwCvrzsT7gJH1iOR5smyKKcj4UIU4opOC2jvgoKyLsm6TGyv9Bb1bE7Hkd/QJ3723qBOiaL7dP7zgb7iMvYreiszumE19O/JgQdPfAdxPr9rbKd9NYTc7a3ISXATe+sXZsAgaDAvUQ2DyTcqufeRnrGX1l4RCUTYQeS3NSKISZf7R86FcrM8IrlHOvtujm3/MXQAx7L/MWV42SJasIGbvq9+mD9Zgs6QaBVh1UXa0fp0s0mm7SJYy+zYDw5gYEyI7hF3RbF1xaHpBESMfbn+m
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(7416014)(376014)(56012099006)(3023799007)(921020)(22082099003)(18002099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(261026121527099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ddTsfi4FEcQOKkU9jZPv+qMZz+dlwMUAg7oUpPk2AvLjRVRwBnFeNP+qR56z7MEWIt0cx+k1BkDxIF3IS7eAj4wWtj8PaN4sX9Lakn4Y4h5BftKr/8Tl0LnIK9TMMKuyD2GPO2RDIo6eGZ+633UqGdKCDGZFYjV6TWUrLUfRtr9fQeptOf1dQIoKMzLevnMog3BpzN0xiWGsLjCOVI1aSEq9hnMYU8sJE3bw838LQhd5Mp0SqNQzrl9DnDgBSzN7QygDMCBO/NP+Na5VNQSJmpHjSQUwkZMFkdE0T4Q+LnTnir1jpTx5xQRHbPFmvLzuNGV3x6Sxi+MOR+q/5NKTRmUyfwZpdbBPU3+QAl2o34kHJbpobf6M0DOw3Bk8HMrUNRHUowi8PBgFVjh0+vQRonae6EuC2GHZjXAUQr7SlS2v5jwcIYYR3huLFjTg3La6
X-Exchange-RoutingPolicyChecked:
	Cj5sLVaIccRSOv3scz+b6PoVZFB2Jrv/hvQpARAO3aIHv7lEpLvke2e1RS27eR4bOFe4QL7fh8T8NbdQNW0xGBt2Qo/MU86F8Pbv3sdSiUTkKSDtdTO5nNEevsY8aKNI3knKF6+j2/fkkY+kueAxJy+P87FsqvoH39dFvYqEqj3BlWNnPjgAc9nhu+Gm0dRFN+MsBybGRj5w62xqQi+fvFc01dhPBlk0m8oeVQzEsIwJ8hiWWUhq2jAKJDCyDMiH32huI4PehUwmZaM2rbvsbmxHTo9ylFyRgTlGkPZq99JVZExU8bd5WBNYTV6ZwdwJ54SA08c173p0jN9K+e6lPQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:32:18.2805
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 48fa0750-2aa3-47e3-c0a7-08df606aac55
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL6PEPF0006C3DD.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR10MB912210
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX4z5kuiHA4M9x
 38v8HMJW5GGn2J5Vg46b2XKnLDK0We7LQim5PCSGTeRJfyylTFKQCIIsHrasZI1QrTfy7EvxmwQ
 rEb5e1QvQjemjRWhwVtRuJEa2Y/QS2Dp+CdwkpUCmD3dikHQKxdj3hs+hOc4b7MZz9BgIcBGN8w
 K92EPUKyJoJH6aPtGXFS8SyuTjWhzoG9x4UmpQN2TlNAU8GR2lUO/pYT4Kt3gJgaB1307uw05zP
 +JQKrF27MVkswTL4Nz3MgRVuWN8DasQxnKPgprL83DZ7wPhjC6Ua0Zga2SOfEZ47LaTSKoOgREv
 Q9B+GsmROeWB6/uNbFlpgPyNii7b5se9S6kaWAfhcipaZ+s1SW4YcKO9vcUPkHZGWvc2K5nvPBJ
 LF4GAHSbR/BRReLsM7q4vk6HU53FsPpuFBfw6bVEXDGVrKY3sha4hnF947Mgr5wEyTD4GJtNVKX
 GSFmh+q44ozEGU4XtFg==
X-Proofpoint-ORIG-GUID: xXsmyfvPwfxeCgkxzjkOkMz86Im1V_TU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX0GlfsOBlLke8
 L4vCnxOa4MRYmrHlGUG09tfhogZf4Q3Jt3hfN2E5bpTpzF9OKkfk3VeoEEq6UkXC6boV3fW2nfw
 CoVG6v0DAn2M40Ykb5x6q7Z+QrWK9Hk=
X-Authority-Analysis: v=2.4 cv=HrjjiETS c=1 sm=1 tr=0 ts=6b2ade55 cx=c_pps
 a=51LUNg6eRAGyxmNGkw1ZTQ==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=EUspDBNiAAAA:8 a=sozttTNsAAAA:8
 a=S03zC1y9aomtN7BeUG8A:9
X-Proofpoint-GUID: xXsmyfvPwfxeCgkxzjkOkMz86Im1V_TU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 clxscore=1011 priorityscore=1501 suspectscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220065

Add spi-phy-pattern-partition, a per-device phandle property on the
flash sub-node that allows the DT author to directly reference the
partition holding the SPI PHY tuning pattern. Used to locate the
pattern data during PHY tuning when the device cannot load the
pattern dynamically.

PHY tuning works by reading a known data pattern from the device
repeatedly while sweeping controller delay parameters until the
capture window is stable. For SPI NAND, the driver loads the pattern
into the page cache once using write-to-cache opcodes, then reads it
during the sweep. SPI NOR devices have no equivalent opcode, so the
pattern must be pre-programmed in a dedicated flash partition. One
partition per device is required to keep the procedure unambiguous
when multiple devices share a bus.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Moteen Shah <m-shah@ti.com>
Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 .../devicetree/bindings/spi/cdns,qspi-nor.yaml  | 17 +++++++++++++++++
 .../bindings/spi/spi-peripheral-props.yaml      |  7 +++++++
 2 files changed, 24 insertions(+)

diff --git a/Documentation/devicetree/bindings/spi/cdns,qspi-nor.yaml b/Documentation/devicetree/bindings/spi/cdns,qspi-nor.yaml
index e30840c9a321..5ba76e518005 100644
--- a/Documentation/devicetree/bindings/spi/cdns,qspi-nor.yaml
+++ b/Documentation/devicetree/bindings/spi/cdns,qspi-nor.yaml
@@ -226,5 +226,22 @@ examples:
             cdns,tsd2d-ns = <60>;
             cdns,tchsh-ns = <60>;
             cdns,tslch-ns = <60>;
+            spi-phy-pattern-partition = <&phy_pattern>;
+
+            partitions {
+                compatible = "fixed-partitions";
+                #address-cells = <1>;
+                #size-cells = <1>;
+
+                partition@0 {
+                    label = "data";
+                    reg = <0x0 0x3fc0000>;
+                };
+
+                phy_pattern: partition@3fc0000 {
+                    label = "phy-pattern";
+                    reg = <0x3fc0000 0x40000>;
+                };
+            };
         };
     };
diff --git a/Documentation/devicetree/bindings/spi/spi-peripheral-props.yaml b/Documentation/devicetree/bindings/spi/spi-peripheral-props.yaml
index 036a953254ab..fefb2950f501 100644
--- a/Documentation/devicetree/bindings/spi/spi-peripheral-props.yaml
+++ b/Documentation/devicetree/bindings/spi/spi-peripheral-props.yaml
@@ -143,6 +143,13 @@ properties:
       memory is used at lower frequencies. If this property is absent,
       the DQS line, if relevant, is assumed to be wired.
 
+  spi-phy-pattern-partition:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the flash partition holding the pre-programmed SPI PHY tuning
+      pattern. Used when the device cannot load the pattern dynamically during
+      PHY tuning.
+
   stacked-memories:
     description: Several SPI memories can be wired in stacked mode.
       This basically means that either a device features several chip
-- 
2.34.1

