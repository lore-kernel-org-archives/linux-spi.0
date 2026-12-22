Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797971623;
	b=TW6ntvHglE2K6OJnryWBEkHb2j7/QCdZp/AZBhwpHZ5v+23tgPPjhjksnt18ibbcwTZo
	 n+m+bi5xr9a+47EF8TxdI/lr4CuUi7eMiDubIZpXL8Igxv/XjunajY9d65v/UDmnY1GIg
	 VYoWvkWOlR+HYhmDMOs+JvDRb7fSPKzHL82RO0HNz7XdX7UbRh8iQn3CvtJKXRG0LdHOi
	 26Xwx0/46DK4vPhfYxOglo2ez879wBO04Gj13vKy5mPUw81ATpUQXS8Z3tthZE28wMUkT
	 qFDk+MOg+rGfAtY+mnQO+Gr0gZNznsUt1y8iOj3HMRfIFqnVkVgNAYj8tSdo7qQMGWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971623;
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
	bh=MntBdzzuhFg7L9IS3z7Q9P0zE4DQh4lFdffZMvmqVVs=;
	b=Ts0YnQNUfQZIIWIxTTeNkTKjlDfxDGl/CxlJpN5I7KKTCdGspV+hdsSpxcD5BqEKi30t
	 e5gmlRKzpH/vW0ihe8zSHZ1CUbWzYoXJf8u9BoM7zU9WNXwejDRL4DbSbzZ/wFXGBWMLl
	 VTen7IhOu/bDNlDj5ac6YdlMgsGn0++ROTUnK4nQ0JBQRNqDPShDzj/tmoysJRYi8oQvZ
	 RY+1ZWEx6C636bF+7/RgdLTMXpYb3325NQplCJxvz5ucu9mFBo8EYn/oaQtPkZM0hRjPG
	 jCz8dWI2gn/mr9E4ttiv3NlVpirFgO4sOozgxuuJBDlqzgFvRgGDMPTlcvWYTcxRKDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="G/kQ6emS";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Yu+L4TtS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A7B606A31A;
	Tue, 22 Dec 2026 20:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A7B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=G/kQ6emS;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Yu+L4TtS
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMJk2vn642685;
	Tue, 22 Dec 2026 14:33:24 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=MntBdzzuhFg7L9IS3z7Q9P0zE4DQh4lFdffZMvmqV
	Vs=; b=G/kQ6emSE8UEsBqk1ldn3OUkTPrAqOtLP1hXNZlADIRmB2BNrQX1WeR/9
	VMWS8UYaCsagDJNQm1r4TsDsbpMo6BP+T8OFHANdBik0fsMiqWjc3jnkpIrjDz/6
	GU3KX1YVnMj8aFT9GIMUxCiVnMclLrjzxVIAz6601uw+haHHSe70hVf0gD3PiGHK
	U+sLhZ0Nu3qDVVJ7+FUU+SRwQCwp0YL8NXyAJiDF5wL7widND/9UWNcp6vLvfnm6
	oobea08ABRNk5lIRTlA0E2L8zdmITufgjBwIkejZ8H2rljuMoia0uPO03KuM8rJi
	wadQnYRUJepOIrYVbzdSwS7rH91sw==
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11010016.outbound.protection.outlook.com [40.93.198.16])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqmv7uqa9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:33:24 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QT0gvnWNB2N1xMb30RN5aYvcd7aixrZT6UtGi1izHdOdUQF2BXTkq2kfS2A8tyKkZf79cdTN79ljKIDyLB7ieTeIOtwOq7LzkXzMPI/RTUYM1t3rH6gis2CyVmdx2QH7EaqDoA0eMbKe1p7I3e1ZRakCPvWPFpJfhA4HFWuq6K0xTWnUsWl5tTk4NjlEW2JYxy8fcfd6ACumTh4pBtqa0IESVKaxbc1zJIskTRUp45rJpR5G1jBTfpaPZTif1Bsja0tI4cUTuj0HPF8QREzt61TqcyyRqGQCAu5rko0o354QOtom2yH865S/Gq3xE5knyQL7r2A0xa24ITWrZ2625w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MntBdzzuhFg7L9IS3z7Q9P0zE4DQh4lFdffZMvmqVVs=;
 b=jlto/aLB3pxwJLX2xb8+MLEK4GmN4KANvnztpIDGQTxjp/BJ1Q2NNN1Ak7OvuqaX6UVqXt5kmMOs4ogr8bKaXdagF+b1ngV4ub5ZQdR72YYxH9Kq0hDYwrtmAIEak5kKwXelaoI+wCfaVO1lyFVwS4WQtZzhOHJbgYN2JUT/bVyjHCK/hrZAiV13dg3gRJZf/3NQ35KSGkD4pP9Z3q7BVRSkP6W6yXaGqsK5P858KW+efYTHxFaRvYnVfdwrLECx8A+US4qK50PPnKJIbgvH2zVmRr876NDyluWdB7qtWZDDQLotmcHth9ux1koo9XNWJgh/2+/XNtSdiKiP8jwCKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MntBdzzuhFg7L9IS3z7Q9P0zE4DQh4lFdffZMvmqVVs=;
 b=Yu+L4TtS1huzRo/0TfyTwOgIBQkqpdddqhL3gygCTmIk+Brp5nSez1VleDNiH39g5xNj16unkbcNKfCVOYCFFNMGasnQ8sJqZHR4MikskowAccVSLFuxEPtcudLFtvuZDeqlmCg3jxczvl6jfj3ZqYjKnSFwuih7tTPekcE38Eg=
Received: from CH0PR04CA0079.namprd04.prod.outlook.com (2603:10b6:610:74::24)
 by LV3PR10MB7866.namprd10.prod.outlook.com (2603:10b6:408:1bb::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 20:33:21 +0000
Received: from CH2PEPF000166BF.namprd04.prod.outlook.com
 (2603:10b6:610:74:cafe::66) by CH0PR04CA0079.outlook.office365.com
 (2603:10b6:610:74::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 20:33:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CH2PEPF000166BF.mail.protection.outlook.com (10.167.252.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 20:33:19 +0000
Received: from DFLE204.ent.ti.com (10.64.6.62) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:32:31 -0600
Received: from DFLE206.ent.ti.com (10.64.6.64) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:32:31 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 14:32:31 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMKVXAG3774297;
	Tue, 22 Dec 2026 14:32:25 -0600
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
Subject: [PATCH v12 08/19] spi: cadence-quadspi: add DQS support to read data capture
Date: Wed, 23 Dec 2026 02:01:15 +0530
Message-ID: <20261222203126.648930-9-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BF:EE_|LV3PR10MB7866:EE_
X-MS-Office365-Filtering-Correlation-Id: 06009da1-994c-4ff5-745a-08df606ad0ce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|921020|22082099003|10067099003|261026140227099003|261009221227099003|261021123027099003|261022105027099003|261009223027099003|261022075727099003|261021121427099003|18002099003|261028144727099003|261102123227099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	d+AtdMrwdyp0rK6q44t5sxtW8+8es8OW+kxacG5/TsWkb5SyQNONYegXfSlb2SqCiM2bzHnLfnOrLAAJL9YuB8WO5CDifE50hfrPyywM5eTkWhl84uaC/0Lxid6WWw2RXKPu96EYfohtlFJ82Oi2yHGQRcmBZ2pLfq+8r8BifSVSsk/rI7Ysx4PyJnJ+G0HYp0+lFV4Yv12CTVqVnn1XwBqUrcMlOp5vLb7SBU7CJ02thD2w36ZXUpLmMDCWqofPVzxjeIpYNpBx8BN9+d/zuh1ShaM0pmj2EXSkHQV6qoto6bsnxeAoSh7OzcikvlBKK7YS2AfRTgdP6GFLJY/98kWVCgR7vciWmeuMNvJIyNBousVTgP1On8S1Sj3si2SKJiIsB6L/q1vjr3sl9xoXAu4WYsMqF6dLvqeDNQgYXMpBbjL/YyAL4wFZDNtsIvh6DPgIFi/GRYw6w5aQK/5SYqmG3j1srERlgHwVc9kSJ997O5OH3O0imr2VjPHIKXIMqjs40bZ9gLdd/yZHK3vfjowEPxr50c4mGlFv2rGSWzXG/nutLjtIMYrTytfBZFa8tmwfqDPhMCg29aeWA5RrRA8e1FKklvYcZMxsUetbUX1JnTNQk+MCBUz8NnwfnJn68XM+jsliu7hUoDlaTOU2tHrCdj3OXU53zLCPXYvkUA31ACeDp9K6IJPzHEgyMiNginisGJSVQx5Y+Zd4QdBAxkuO8OPnpSdohCgOKrdlz6Gh6+aigOQjfWYjyKFoadfi
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(921020)(22082099003)(10067099003)(261026140227099003)(261009221227099003)(261021123027099003)(261022105027099003)(261009223027099003)(261022075727099003)(261021121427099003)(18002099003)(261028144727099003)(261102123227099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8Lt1sjQ+/2k302m8jYp/PBASDh2qCOMWxYUdCx69zlM/umLftmQjJajq5yrlDXqRiyfKFZY05uBSN+AMClAkk6vrjzK5bM0+5amo0xMpGc2T/7gad3ucbTmWCCK55KyQ0EYH73oCyA07cv+XImFrjvKFRolbc74isx2JUW6ZdXHQC0qbwyim4rGI7WtABnYXu+GMg+eK6sQNyD8kYxw66UF845UJyG0uDvIrZJjVNAgmjJFdQegATaiqD5xlOwSmKVH+aA2x5EgLYOoxC8xUWdlmnN6kaRNxQP6ypNRQgwlIXRtd9+F3/KBmLxMCEXSFo82BjVXYkE/MnXHBNuN+J0iZgeS0OooHUriWcYi48FBJDfLmE8h+g9Fd2IcvGx9k3MFiIDzKO5KNTYwV0v2HYvOhn8fuTtsZffNpabpsxwelFCK9DRiipz4aCoR7m51J
X-Exchange-RoutingPolicyChecked:
	B1MiJAIGvuCR0H7NhoIPV1xgkw2+OwMX2PyAJCrNkWDAUKJRGuy/FiJC/F3Itxq+m/z9yAetZXLX/TteMv+XAOwS14MwVuA6iAYgT0okqhdHWe0jBH81M/hb9i5U5sb3zJxGnf5CDOYPAH9rQnTBCRFM0GG0dkVYizRVi25n2siesMf4MjOphj4BlU2h3hG3ST3r38J1xEuprJ1PJpf+kn7Fi79Y4GLg6K0kaOdsi0G3AohnuLBlLOfrxiNUPD5ts0MTIpRFuvLcQYNkTA5255Zh0pwQG5iFaxddN/6Vge14pFLYYMk/jmnG1OQvRoBriYwercRSmsazammSBoZODA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:33:19.4858
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 06009da1-994c-4ff5-745a-08df606ad0ce
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166BF.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR10MB7866
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX8Lu2PFskMQPu
 93F7XxOLmLgtDPRbz0uJ9CbSZaaeKrCVR+0Lxj3e+lP3gUX2T+v1ckVEjOczbaZHe+O0erioBNl
 YigT1AmIENrcka/HFIhf72ZYFc/28z+H89gtrYhRkulzVEzZHfLZ9GJivkSYEL7iF0zGGYE8J/X
 QysQy8qIocOn4cD3FpM7MvFCfKxRsKILIMTSc6eaPPDLx+7WM+Lp+m6K1s8JhIXGCiY09u7W9QT
 boYnV8ZPRGPONKmPmR/rSIUvDfrkW4wZ0JfuFBw7U4Ystc6qAqCNySxQaG6HD/OK5P9gwZSrwVr
 k5xMl4dFNSicrcbpjJ/OlnXdCddBsQdkj9XH3cEjerRQeuLIR7zsDBcfU4R/aEpaJR5ZaPG+H4q
 2oqzOM8VbyhwDi9XZw8riDLqR41J3P2L4B62Awx96S+aCiE/tFRp5MXaLGVW46lzLnO51UZqtP7
 qFVniv3uelonTBst/9w==
X-Proofpoint-ORIG-GUID: fs8QwC2a8_wvxTM6fzx8lAWofymP8iKN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfXzhM3HJEalszY
 lTjj2pQACsXH4M3pAs/RYqSp5j6UFYwI9nIdskaC8VrVsidFMsE7F2MWTgj6ha7mE+4wpipq7ly
 +1nLGBXdY2INv+73UkvkChMT2gS9nHU=
X-Authority-Analysis: v=2.4 cv=HrjjiETS c=1 sm=1 tr=0 ts=6b2ade94 cx=c_pps
 a=YvyvOXr+GU2iduXSFDI6sw==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=P-IC7800AAAA:8 a=sozttTNsAAAA:8 a=noHgTMMr3PO8yRf7mIUA:9
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-GUID: fs8QwC2a8_wvxTM6fzx8lAWofymP8iKN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220065

Add DQS (Data Strobe) parameter to cqspi_readdata_capture() to control
data capture timing. DQS mode uses a dedicated strobe signal for
improved timing margins in high-speed SPI modes.

The existing caller, cqspi_configure(), passes false, so the non-PHY
read path now clears the DQS bit in CQSPI_REG_READCAPTURE, which it
previously left untouched. The driver never set this bit itself, so a
value left there by firmware was kept only by chance, and it is lost
whenever the controller is reset or power-gated, as on K3 SoCs during
runtime suspend. Clearing it makes non-PHY read capture independent of
what ran before.

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Reviewed-by: Moteen Shah <m-shah@ti.com>
Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi-cadence-quadspi.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index b0e165f925e3..56875563f923 100644
--- a/drivers/spi/spi-cadence-quadspi.c
+++ b/drivers/spi/spi-cadence-quadspi.c
@@ -193,6 +193,7 @@ struct cqspi_driver_platdata {
 #define CQSPI_REG_READCAPTURE_BYPASS_LSB	0
 #define CQSPI_REG_READCAPTURE_DELAY_LSB		1
 #define CQSPI_REG_READCAPTURE_DELAY_MASK	0xF
+#define CQSPI_REG_READCAPTURE_DQS_LSB		8
 
 #define CQSPI_REG_SIZE				0x14
 #define CQSPI_REG_SIZE_ADDRESS_LSB		0
@@ -459,7 +460,7 @@ static int cqspi_wait_idle(struct cqspi_st *cqspi)
 }
 
 static void cqspi_readdata_capture(struct cqspi_st *cqspi, const bool bypass,
-				   const unsigned int delay)
+				   const bool dqs, const unsigned int delay)
 {
 	void __iomem *reg_base = cqspi->iobase;
 	unsigned int reg;
@@ -477,6 +478,11 @@ static void cqspi_readdata_capture(struct cqspi_st *cqspi, const bool bypass,
 	reg |= (delay & CQSPI_REG_READCAPTURE_DELAY_MASK)
 	       << CQSPI_REG_READCAPTURE_DELAY_LSB;
 
+	if (dqs)
+		reg |= BIT(CQSPI_REG_READCAPTURE_DQS_LSB);
+	else
+		reg &= ~BIT(CQSPI_REG_READCAPTURE_DQS_LSB);
+
 	writel(reg, reg_base + CQSPI_REG_READCAPTURE);
 }
 
@@ -1327,7 +1333,7 @@ static void cqspi_configure(struct cqspi_flash_pdata *f_pdata,
 	 */
 	if (reconfigure) {
 		cqspi_delay(f_pdata);
-		cqspi_readdata_capture(cqspi, !cqspi->rclk_en,
+		cqspi_readdata_capture(cqspi, !cqspi->rclk_en, false,
 				       f_pdata->read_delay);
 	}
 
-- 
2.34.1

