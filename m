Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797971626;
	b=jbNwcms9zqeAZUESB1AySuN6smwNgldHTKAzTCR+sRILlKuCurBvR+tZ3VI8FGUGlDun
	 xuP2zp+/CK9axuanb+Oj2ftQCn6miZ2+RGugYPHKBCNNI1so0LuxQDbB2MJIkxwywXbZF
	 fxk15RLrnT5AUnfCOL7oXsEYuwPMXuxLHD18Z8E+5NDVXGgvU+XIb8dT4XsCE4eGZQxmD
	 ye9+gWQUnoDLli/IAy6QYdWuIrhqM59IGm8sZFEY9odXCKxGb+W3eamhEkbiZnK/muTCq
	 BQq70pY/cWgUkb3hTeRVcuk+55Okl8N1uRN14sw17dmwbsPgZdhoWqDfdp1ZXRk/hNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971626;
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
	bh=jzdRwI+xBkYekaX3WHqeVtr/gAmDMdJ0O3LM+pAHiiQ=;
	b=1g3SqELkiWn0rs9Xf8R31kWyCB6byAZjkBIH4OynDCal6BbVZjxf9BNOYjQLJxzA4CBQ
	 5wi34F5hD2oQD45gjBpUnwnMRoMXtu/EeLPIoxZ5clB1VwdulIMFIRlzaHQqxe3SjgEfq
	 FKXJLpGIob2FCQMnMnHkSNJE75bJEVM2Ie1ApyOgAcHey2rcEqXTr+albtgVUiP/8bdzJ
	 rOefxdlRW44tqTYwXJOgixIrlgcT5031TGleqmgWCS3SHqY5KrmhNJZ7oCSuqX6OUV6RO
	 pVCT3AcYLshHnyeM6N5U0fz64ngeMU6S3DxUwB9JUj5nFpsXSyerahD5nMJTMO9qMcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=n+tSCA8a;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=BkfsKQLB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F5A606A334;
	Tue, 22 Dec 2026 20:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12F5A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=n+tSCA8a;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=BkfsKQLB
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMJk2SZ642688;
	Tue, 22 Dec 2026 14:33:25 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=jzdRwI+xBkYekaX3WHqeVtr/gAmDMdJ0O3LM+pAHi
	iQ=; b=n+tSCA8abqZ27thAhHsJU9w5kFNXTlcnF89ixWuqvtKF5mk4sk3INRb0D
	+Oxq4xDV3HKMsnefDoeRfLGNQkpreB3TlqmrR/sucuEGh7JoaOBAjL3+y2+RkjMm
	vqjoShzQrvfZ/P1IsULNi+6BA6tCsX0wlnsq2TubXSaCofe/1VWi+QBhOgleZZ90
	pRNXLsRPVoKAT09ssJk1XnvxANRTm8CNUfbbBUJfUs47akjq7re5AUNnqCw5KS4G
	CtxEsZI3zodIAkuMRWBqhoqgZ2hZcjl+o0t54H+m75M2iE3H/d4ApxfOZTorbQ74
	4APzysRjxLMqAS2DWrTVe1owbXUZA==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012003.outbound.protection.outlook.com [40.107.209.3])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqmv7uqaa-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:33:25 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HnWObRoisp48S/tQEE33/8RcDz492lZHsMaGbMZDyNE/Qh+gR9375mVu0nUwKa7PdH79hAU34oBIq6vXlqb6YQ6JxiXtExE+nIhdLlkbslAPS8NEJQmpCqbHKPacP+RNxpp+k3iNY/R+r+VPDn2uv32i0o5mFKoW1v/ucpuT0J7oup+eX934j0GcCcHE3nLbNSRRI4+C001O4z7dMjl5Np7OV3BwgNFOsxbQVndpsC0bnWS/E1paYQNcVuUOFAXaV1Ig/6EasVUsmWZ/tSQWp8asZoVfCmSsJ4kADkGCluq/M6lH282SvaYQGp07i+TXp81ceorDkPxiPP0pULmuvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jzdRwI+xBkYekaX3WHqeVtr/gAmDMdJ0O3LM+pAHiiQ=;
 b=OfvcJUKnox7qS9uCzfAJ3OUn06lOha8WRCikaRDXctYYjDI8wWcGJXcVbmKxWOKdQ2wPXKO1PArjWDtNnu11ZvCQ5exMyAZ9zYlTK3nS/Idb4i8sqeBa5JFIG3j5oABcUYePBLfgK1/Ch5gvmT0CCNDZY5yMEQ2pQCfpoDYVNF6/iemKPRrBo+/dePb0hZxd3eGhQC/BTPWyFdOWVuQCX0n7ckY4ygpVKcDyh1ZjhwtoK1qxn+D/gcnffUWsDlg9AmyI891QRb9r2KEBoJyV2lCBpwaf/fIXqQ7XTJw1/++FZAx125p8eqzZ56atkPPb/PWz30Xv9lD96HEQEtvARA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jzdRwI+xBkYekaX3WHqeVtr/gAmDMdJ0O3LM+pAHiiQ=;
 b=BkfsKQLBUHncbAeiqrnyDS0aVcxgltUgJ3QgkFeZK9x2PxF6BGxFInpv4IDyQU7oRQ5qqqKJZd48/Qz3hIa3Mp0jndtXdYCpbtQP4sK+zfyeFEIM7Q6qlnSW8PKYHbegQTUpbq8403EPt2EjhalOAkACbx7AiTmBhNejabiJb9M=
Received: from CH3P221CA0027.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1e7::28)
 by CH4PR10MB8170.namprd10.prod.outlook.com (2603:10b6:610:247::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 20:33:19 +0000
Received: from BL6PEPF0006C3DB.namprd02.prod.outlook.com
 (2603:10b6:610:1e7:cafe::7) by CH3P221CA0027.outlook.office365.com
 (2603:10b6:610:1e7::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 20:33:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BL6PEPF0006C3DB.mail.protection.outlook.com (10.167.249.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 20:33:15 +0000
Received: from DLEE206.ent.ti.com (157.170.170.90) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:32:44 -0600
Received: from DLEE203.ent.ti.com (157.170.170.78) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:32:43 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 14:32:43 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMKVXAI3774297;
	Tue, 22 Dec 2026 14:32:37 -0600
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
Subject: [PATCH v12 10/19] spi: cadence-quadspi: skip DDR PHY tuning for 2-byte-address ops (i2383)
Date: Wed, 23 Dec 2026 02:01:17 +0530
Message-ID: <20261222203126.648930-11-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DB:EE_|CH4PR10MB8170:EE_
X-MS-Office365-Filtering-Correlation-Id: 6952c54a-cd78-4454-633a-08df606ace62
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|36860700016|82310400026|1800799024|6133799003|921020|18002099003|22082099003|10067099003|261009223027099003|261009221227099003|261102123227099003|261021121427099003|261022075727099003|261021123027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	7bZfdDXTykDpzStUjqFhOWEbvM9CTvqQCMwtGwrLRKJtbUJ91KoAyu8PcbQhhXkkrb8d2R9sOQvADk9SjUJN3xXes3R/Mrro9JBciHdB+T9VNuxIgjPvrmjaL7snaY/NtG30khz3PX+rQBNS4P/lJj4NGsG8rdfuuJUSOKwJgEmdlIBEpG0EKF3gzJpR87F1MeloP1FU0SKCFSEkET7mi5wX8aZ1+Q7+yzERmRQwzYRL1i87QOlVerrYo4DIgkqDthqQ4e1xAsFwZ/A6NpQvo0hsHvW1Y4MsGwngU1qRKr3074+pWQtNpUTisTtLZSVkZzxuHZPZUEYZy9OUZBVEYU62lXkTvQg+4jp2uwVIViWhMKjobjLBrSCFlxDhzbOqLTl/EhQ27pwHIk3uvi9Vbb8Szlrub7ttbJfKjvG3G6Ej7Fz8OZoh5OnIrJRmlGDvACro/GHw6UaKxW0IdlEXU5nw03ovEfhJRplTNO4VlLRTaU5N5NmyLc4HBqqR4NTQv1KOToohSjCawI6y/kNyna0BZ+9z1yHIC2xHfNvHg0wEUZY/DrnAwjIX8c5OMwlrszrb6ZBxBlxNO9eGn/pMVI4wIdERaDyirVVhhqpKrjxQemIb5oXvCYje82vaBp80cJhHm6zAUnnR1UYPq/Ep0Rx4ujyfVKoSudoEqDnE7jDZDySvlOZz0XFFndsJkYXHpzcb+WuuBbRLXFyhbVLDjQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(36860700016)(82310400026)(1800799024)(6133799003)(921020)(18002099003)(22082099003)(10067099003)(261009223027099003)(261009221227099003)(261102123227099003)(261021121427099003)(261022075727099003)(261021123027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	q6WB9eWOJmCs2cSKHXN4M3zG96JakWe/Cz/cGaX6MTJGhn/+/GJs5rYqaFh2zgR/RzaK/plaRqaLBOcy5mzya99KYTiCfdH99psZdByOqT+C7C+Vw1MRR1Kl5ybkLUT0Ck9l8LndbbaTan6MT3ofqaCm40SCJvXQhP2+eta3vIealy430NcFRDm9JEkrNTej4RuvribthEWJga9zZJhnH89V4xAMAxt3vuFQtzsMRIykcpXYfDfJvf9N2fmZI2JXLEaAgZR89pCkNcjbBa7Em3tE2xOBqhT4KPmi/und2Pug8R8u/XqT6yzfrZfxLQrS3uMtmYnukVhDaYRtTjbO6kcE9wyfpgk6FQP2wJmz/tFRrjmXvh6OTaaPfC64RkvmFRRFEjlXpkBs1qBmZELO1Cxfn5ikLOnfMfvKoPmDniLP44E9i2lB9KBwi0Kj79nP
X-Exchange-RoutingPolicyChecked:
	jiUUZhSYBU7haFt7CLb0qI9uonsf4E/Y63RuSVOTOL3lR0kDW8nTFrquRCLLuIzy4LWIOuhMGRqvLwc8vAHm8rW3oPZ/SECGtU3K5wN0ymXzSpHML3VDxBA46TpODLdxxnCXybQYeml0QzhDBVRrDbWEiwog9oAKpd9/eyb0hwU56Flho7CqpFB1tDAGMiYJPALwmlZ2CoyV7STsIUnt9y1EewR2gztYV1UCQiZKIOlnIUUir/hVAE9JvuG7FQvngT6uwHUkeSU2uff/T2SgeqzgnbHb47VaMAnp8T9JBuvXayv3l0r7QtwhhcS3blu1iaC7Ytmk2r0oNKluye8vnQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:33:15.4008
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6952c54a-cd78-4454-633a-08df606ace62
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL6PEPF0006C3DB.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR10MB8170
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfXw9xG+7WUlMN4
 uwa6ClLZKTMWWXSQZ2uuI0RPu0jnlqONZtxw/jawuyn0MLxaxVSIH2+mSZsISTZd7m+QuGuBxGB
 yZ+xgPLXdiHGnMoqxDHAUlpWAi6R0n/HCWduM43A2izfwH0Inf3WSQQ2NGke+MnwNuEZgOtpRI4
 IQhYpHry8fyZPISI8aOxN8BVpRFw1qpfg7gvhs82BNncI7kLXxEoGLmU2iL6ps+GkXcITet4c2x
 30g5dXNg+FvBfEttbB8IGSLPhnlSR/hLyqrva+vnmMf+R9KrIAterHVyzdP/mo7Xi3c5LMMDrUx
 x2batuN92bpvzVamywpXbu/JFc0IrZdXC+XPSYiP25N9uJlUDRSJj+Guek5JRnV9xEA8R2vI+vi
 xrkgkHez8HXS7e46445fxAfb2E3/hQl+IQmIjwZ/ga5g8jRASovxknTA0KPei2NCxrAG0yZ8nO2
 7kXpMkWYEQpOi/kP3og==
X-Proofpoint-ORIG-GUID: 0CPJ67q75zL-jVLbgyByYaQa8dNYBMY4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX/Xb26IVKZjwJ
 zj4W0/nG1B0L+y7Alxa/0zHATzWBBD7ZMBk5E/3e4TntE6xNbrOq9yLAFgM0RzWG1upgLd41j6N
 Bk/HFTsLObwjfjMKGirnJkrx+F3QYks=
X-Authority-Analysis: v=2.4 cv=HrjjiETS c=1 sm=1 tr=0 ts=6b2ade95 cx=c_pps
 a=9H9ADJ10uJ0pYmVeXPB43g==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=ozk51zWbLLA4aPkmxGIA:9
X-Proofpoint-GUID: 0CPJ67q75zL-jVLbgyByYaQa8dNYBMY4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 clxscore=1011 priorityscore=1501 suspectscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220065

Erratum i2383 on AM654 locks the address phase in PHY DDR mode when a
2-byte column address is used. DDR PHY tuning must not be attempted for
such operations; non-PHY DDR usage is unaffected. [0]

Add CQSPI_NO_PHY_TUNING_WITH_ODDR_2B_ADDR quirk and check it in
cqspi_am654_ospi_execute_tuning(). When the erratum applies, return 0
with read_op->max_freq cleared -- the op-skip signal that tells the
caller to try another op variant.

[0] https://www.ti.com/lit/er/sprz544c/sprz544c.pdf

Reviewed-by: Moteen Shah <m-shah@ti.com>
Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi-cadence-quadspi.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index cc66a000ad82..ddb314eebb10 100644
--- a/drivers/spi/spi-cadence-quadspi.c
+++ b/drivers/spi/spi-cadence-quadspi.c
@@ -50,6 +50,7 @@ static_assert(CQSPI_MAX_CHIPSELECT <= SPI_DEVICE_CS_CNT_MAX);
 #define CQSPI_DISABLE_RUNTIME_PM	BIT(10)
 #define CQSPI_NO_INDIRECT_MODE		BIT(11)
 #define CQSPI_HAS_WR_PROTECT		BIT(12)
+#define CQSPI_NO_PHY_TUNING_WITH_ODDR_2B_ADDR	BIT(13)
 
 /* Capabilities */
 #define CQSPI_SUPPORTS_OCTAL		BIT(0)
@@ -3155,6 +3156,8 @@ static int cqspi_am654_ospi_execute_tuning(struct spi_mem *mem,
 		spi_controller_get_devdata(mem->spi->controller);
 	struct cqspi_flash_pdata *f_pdata;
 	struct device *dev = &cqspi->pdev->dev;
+	bool op_is_dtr = read_op->cmd.dtr || read_op->addr.dtr ||
+			 read_op->dummy.dtr || read_op->data.dtr;
 	int ret = 0;
 
 	f_pdata = &cqspi->f_pdata[spi_get_chipselect(mem->spi, 0)];
@@ -3171,6 +3174,18 @@ static int cqspi_am654_ospi_execute_tuning(struct spi_mem *mem,
 		return -EOPNOTSUPP;
 	}
 
+	/*
+	 * Erratum i2383: in PHY DDR mode, a 2-byte column address locks up
+	 * the address phase. Skip DDR PHY tuning for such operations.
+	 */
+	if ((cqspi->ddata->quirks & CQSPI_NO_PHY_TUNING_WITH_ODDR_2B_ADDR) &&
+	    read_op->addr.nbytes == 2 && op_is_dtr) {
+		dev_dbg(dev,
+			"i2383: skipping DDR PHY tuning (2-byte address)\n");
+		read_op->max_freq = 0;
+		return 0;
+	}
+
 	if (write_op) {
 		/*
 		 * For NAND: write the calibration pattern to the page cache.
@@ -3217,8 +3232,7 @@ static int cqspi_am654_ospi_execute_tuning(struct spi_mem *mem,
 
 	f_pdata->phy_read_op.max_freq = mem->spi->post_config_max_speed_hz;
 
-	if (read_op->cmd.dtr || read_op->addr.dtr || read_op->dummy.dtr ||
-	    read_op->data.dtr) {
+	if (op_is_dtr) {
 		f_pdata->use_dqs = true;
 		cqspi_phy_pre_config(cqspi, f_pdata, false);
 		ret = cqspi_phy_tuning_ddr(f_pdata, mem);
@@ -3901,7 +3915,7 @@ static const struct cqspi_driver_platdata k2g_qspi = {
 
 static const struct cqspi_driver_platdata am654_ospi = {
 	.hwcaps_mask = CQSPI_SUPPORTS_OCTAL | CQSPI_SUPPORTS_QUAD,
-	.quirks = CQSPI_NEEDS_WR_DELAY,
+	.quirks = CQSPI_NEEDS_WR_DELAY | CQSPI_NO_PHY_TUNING_WITH_ODDR_2B_ADDR,
 	.execute_tuning = cqspi_am654_ospi_execute_tuning,
 };
 
-- 
2.34.1

