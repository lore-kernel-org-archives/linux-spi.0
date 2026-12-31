Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691100;
	b=4uVgHKTlP0rE8wjVr9GyQ0xv788fg/SSv7Y+mpEMXGfLz0zIEO+YtqyJIUxdzj441BWv
	 rYRNr0Ee3p1aoXQ/8cSKJqRN5sgKlxNqQTPhA86+jaHLqeYBvRKcWNH5OuMFJT/3Can3K
	 Rl2sJ0SJj7J97vsxUrHDU20JDbb0ObwMvd428oCQMpN7LmCb5MnaBkeuNmcbcZ1TwNT7J
	 4bL0d3IbgCTvGlSYI8DWqASKQ78haTHBR0BShSu5Lio4ks9jChBrDNHc7hxEmzsEqBV10
	 ifpiuNjnMgUW9O8OHFEOZE3aue0NO/nqlTchm9mOgcqFlVzcwrbJQI7TTOQCIkrrxYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691100;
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
	bh=nViWYusvLxLFJE2T0vu6CG9InzU7wTR9IxCer0HF/Wk=;
	b=CYnJ5sQeoxjLM36B3kDM7JGbSHbpO2tMaycJnn5sU10TIRz5DhtNXZ70NO2HUVhQwdWk
	 JmQuwI6qCySRrBMEYdfU2bhLTN0nMpvXK6Y50nVvJ1/eQpBT5rBK+hnVWI8wb2ATs3O4k
	 SXdA0DoUgZAlcjaVFXK92os0+lT4CByDS8knxMbGI2FMHmdfPjUlNA1tBY4TZIUfQHcm8
	 xIZITS+aMUvD3sNnudk8Qq3Vp5Id9caTHAWEHdSxcRl+JqAlvHFnJ4x1n6cli4R/fqpyh
	 +8vHU9WmLKYJFQAMYmxXV8m8PPrN1p7lstKTY6Cq4+5O2AhCnfxaW2SRggs+rV8lkCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=L6JYNToR;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=XuS4fTUI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FAEB606A685;
	Thu, 31 Dec 2026 04:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FAEB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=L6JYNToR;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=XuS4fTUI
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BV1p5gR826782;
	Wed, 30 Dec 2026 22:24:39 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=nViWYusvLxLFJE2T0vu6CG9InzU7wTR9IxCer0HF/
	Wk=; b=L6JYNToRwvGFYYGudZ8RgI+1bK6xCrjkW3vzjNCRdlowDAGzaIyueASf9
	JjuwcTLL4Dqwf6g0LGTNtjEtUdgpznWRGX41TI86MuKTdhHP3e7XF3Ww8d9VTOBP
	4VJZ75hs/1qn8saECpBOCTkCK6Sg77GStd8nHlmg9nvj5Q160TYsFkMKQJI9Htm4
	R3NEGrP9ixCL1k9frE472Z71Fe5jQV4NLvmcOfhs0TN/FxyKhQey+Qd2FnOX0fro
	+TyeDP9qYuAyZ5uriggGF12+6U2aqSCRHKwUWN0M2uiRtpYGR+YtGM0s2vDsWXsI
	+r2UPd+pkXo4jdfJLTw4HUbShmpEQ==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010001.outbound.protection.outlook.com [52.101.201.1])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jwdrfggf9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:24:39 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ramBGVzZ5RCJEOmJYzqmx/OBqLaADnIzkdYXoAF14KEmBhF/60NpO4aRex85PtDcT6dyX6+7C7i7ZYteppsVnXBSoQvfqvAWnFDPg7IdxxCQEfp6UWOhdCIbZtbNkMqn/uYymnjD2qPjBUGnTh6Prb/OBuRXAQq696Y/lJ1UfZkUg/SUeKmBgXwVIhljSIrxj38ErLxYUWHMPCsxb9UR2Wz6ZzMdhJV8XNZks6N/4Sg0cQ3y2/IXp918WRCsZUxfl+s9IeTk3gVChqDfGWuK0Nsb3l5LbKoTZ2ywRApmY5XfhHUcxwOY9D5dydQe/AWwaBzY/QIjdgNqCFNjMicPEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nViWYusvLxLFJE2T0vu6CG9InzU7wTR9IxCer0HF/Wk=;
 b=c9toQRoAmS8r60wkyRAodEj7t7jxn4H3w+EK7XIK5r6bUS+ZPPyyv+Qp9QH0YuqD8DBA0AftVq9vP0Fesnbr+mcIUgHFKxQSLLk9CKNa56P/nxO6x99Gt98qrqii2dWdw6WL5Zlr32/NheF2zMDgYJO9SXm6UXouCHOm0CxiOx0+sUO3xlX+z9DX9EZHEG8WGV5eYCKLzaGLoA5PbM/eDh6cSDOBDkzmUxLiFPcDqWclmaROzosx5Qcenaqhdz4WNXTQmpeZBx4MMCmD+XGncYPY7EyMZ0Crc0yYA4sE018vyGHg+nrctnG6oJSXdLTa09Z17EAXjtApFN5yp3yP7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nViWYusvLxLFJE2T0vu6CG9InzU7wTR9IxCer0HF/Wk=;
 b=XuS4fTUIO2wLiqyS7/Kua7Y0qne2CzQbkGVHhuFlU8uFIJv+YYjTDtkCu++osrLxIqYsVGyyJ2/Rd7wkqCMB52hLthhWSu9viIy0DVRPJ7CNFIGTOPW8EHIIAc0PIbEZj2StHfSNy9uYY11aWy4IajhRbTiM7Pur8lGTr2S3lDg=
Received: from DS7PR03CA0261.namprd03.prod.outlook.com (2603:10b6:5:3b3::26)
 by BN0PR10MB5126.namprd10.prod.outlook.com (2603:10b6:408:129::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 04:24:34 +0000
Received: from DM3PEPF000265C4.namprd03.prod.outlook.com
 (2603:10b6:5:3b3:cafe::24) by DS7PR03CA0261.outlook.office365.com
 (2603:10b6:5:3b3::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 04:24:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 DM3PEPF000265C4.mail.protection.outlook.com (10.167.23.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 04:24:34 +0000
Received: from DLEE201.ent.ti.com (157.170.170.76) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:24:20 -0600
Received: from DLEE203.ent.ti.com (157.170.170.78) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:24:20 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 22:24:20 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV4NnCR3872643;
	Wed, 30 Dec 2026 22:24:14 -0600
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
Subject: [PATCH v13 04/19] spi: spi-mem: teach spi_mem_adjust_op_freq() about post-config ops
Date: Thu, 31 Dec 2026 09:53:29 +0530
Message-ID: <20261231042344.2052320-5-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C4:EE_|BN0PR10MB5126:EE_
X-MS-Office365-Filtering-Correlation-Id: f8addc10-588e-4086-1708-08df66f5f97f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|82310400026|36860700016|23010399003|7416014|376014|1800799024|5023799004|56012099006|6133799003|921020|18002099003|22082099003|261022075727099003|261026121527099003|261102123227099003|261102130727099003|261021121427099003|261021123027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	eu142ngVD4TiOhcHKIfnfl3lqDZh9fObNYW+cUNOc0Fp42hcIRaybXBnP30Ovk65HpG51/VLwlBeakhI74kbjOm50R02W22Kj4yaVJ25kobjQp5zHA6b2RmgEFhHCWdQbMV3ZlGzEb09+hXWvv7BdkkTO5wEEHEngv3OKkbStDQBUiNgRPVCuoLcgaqOzU7XGneCsw2TBBNLeME3/Vj8iOHfg5CoM8GjffX1z+cdUVOsO7uRiK7dnFODmzxJCfxcY5V73bYpiq2elIhC1Hd1t87CJcQTejA0Xp2vpjqjaLP1LE3TK1w32+w5aB1m4zTf4HE9PJWe7kBFQ1UJCkmXETHhKZkXVe18MOtMfyM7635SwK0oJb8G90RrPfvMlavdo1NELehU7bb7hfkpM3WgjDA5OlPU8j/ZTXFnZle1A3pBhnFUEYYva+igM+xYGxhPdwrLqkS5KFzPPSgYs40n1B6IfI4H/rRIlvYVadY9E1dL57qS5HF3AIDDj2GE7NBzm/xifuQN9uIxMXdIOEWUnzC3dzEvhM8/uVTrx+lW9O/mai8sP9Tqd9sdXxmBSV4p5cmlretbRI8D6DjpFQnBGNOagXwdo593P8mKbWGhK2XaGoojgTum0kEpIc4kGxemqMsY9bSlITjQSoJjh4Z7DSHw4Hplh+Ywv9i9NeW3KV9NBNbVr+a44xlqcb5aLVxd/ttDAxM976zpzUd1HBoguLLIajUDaBg4dbDYhGbPIkIwSqAIsvg3cqefT6PHLtdr
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(82310400026)(36860700016)(23010399003)(7416014)(376014)(1800799024)(5023799004)(56012099006)(6133799003)(921020)(18002099003)(22082099003)(261022075727099003)(261026121527099003)(261102123227099003)(261102130727099003)(261021121427099003)(261021123027099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/qIT3GGR6bdLtE7XL74xLZacbXMk+9HZevG9+PstgfrR1UsETNG3Kv3pGFaEZ7kDrEQXphdteF3QlNpVSiJscwJXRBCliCoYxJTh6je6Iwqrr0aTRzQSlCBc1jvhykoGV4cqKk216nZuGuFvucNTj3dyws96zxGnsIvypyzMU+ip8KprZBCYEzIXIFwgIJI9Qz7tcToubFgzOW1ZGKxfB2Yhkty10RR2puBoW0uy0Ryc8GRklXA48jOT2am7I+/lQkfEv3+eGF9sY4gMiTQypXu+SflqlW/CnuCt588RSA7BOt2j2F/fzu0vkYQ54edKz0VZWp1+2MVg9PypcCk1Ic2p3HssezZV606eze3OS3tEfoy5DoQ6zamNgvDDVnMULcXjpwhFbLI4BezfSHnJXRKqjSBiVjrZ1yhIZw0mt2f/yE6B+hgd+zJKiwWxlueD
X-Exchange-RoutingPolicyChecked:
	CL7hsA/0cCHQiuGiUL3517DR91YAWA9JtSl1w4ORVDDMJLWFOjIFMY5LnEuaYG7BCHabkmgcPqREcb/VNyh4y11BnxtGqjol3ZbCxOo2thB08H8vHSErf1ZTtkPO55P27Mst8AvBF3JZ+b+d4ldbEb0FFRCum05WJ2qYOr7KAOQQZY+vTqphbi1BNCMfB9p+HOo5sgkA9Eure5/17L8j1zWkZZPAGpadVJOWzRH5gYcUeU31r9b+AEaOqaPl6QdqDfhe8BXhb2bKvxpQT+WqRGYsNW3Z916zKzo6/PnSHe0+c5QHcJ5mkQlvKKgjnd6zt3IfDBfL5jccW/14lUPtfQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:24:34.7748
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f8addc10-588e-4086-1708-08df66f5f97f
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265C4.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5126
X-Authority-Analysis: v=2.4 cv=NsVE4MdJ c=1 sm=1 tr=0 ts=6b35d907 cx=c_pps
 a=k7JwuLoshMfzPsPeu96bmQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=T6kcBU4tVIdIvOwrOg4A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX9Z94n6Q337Df
 WWbS90WhT47RgA0eLktU8X7pGVSlVWvhXimNEs2Nez4Od+/mZulci4P07pwbFI3E1iO2v68SspF
 J2Tw/FZy5AOe5bgvc6SW3JKlVIK1kS4=
X-Proofpoint-GUID: DO-W-zgVQF4O0xCzb6OvBgsrb8ztB3Np
X-Proofpoint-ORIG-GUID: DO-W-zgVQF4O0xCzb6OvBgsrb8ztB3Np
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX/jXLRbjpOfbw
 8YzvckpyTzrOvLx5emgwL0yPWh5vIsMNZDVx1xP75D8Ewm8bnM7AFc/inhjIosfUeFxjLUEMsv+
 wrJhDfdRHyl81N44WvcOC9C5EnB4szIqJSLBuWHbbVWALVDN55nlRKReHbPFFt1cd13hH7webYi
 E4IVWhHwScppeedLw625qxreokzLVDacO+wEFgFXGdAGQa2urQdZrEsxEhSv4cMJPDdQ/GBvEgO
 UAeM3SX/MBCUyd0mhNdArpIy6Ajn1vdhdtPVpswx66jRhdvatEzbgX6rulsD5G1zW5eZshIDUL1
 ncDGU/HsI3tM6SNXEJ2cJV56cBtcq2yTCXM8ydSjW/J5eA7f8hvZU/R2iSWdBEZqxWrKcWN4C8/
 3vF1xFYRIG6ErpWPPvAJJjJ/HIZleGLIdAItX3Ga1DThFqVpGlJUcyOT0KMNIsK3r6eLUt1Wl3q
 2zupWJZDSpD9QeTkH7w==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 priorityscore=1501 clxscore=1015
 malwarescore=0 adultscore=0 phishscore=0 spamscore=0 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310017

Extend spi_mem_adjust_op_freq() with a bypass for post-config ops:
once tuning has succeeded (mem->tuned) and op->max_freq equals
post_config_max_speed_hz, return immediately leaving op->max_freq
unchanged. All other ops are capped to max_speed_hz, the
always-reachable base rate. This places the policy at the single
existing frequency-adjustment point so exec_op(), supports_op(), and
calc_op_duration() all see consistent frequencies.

Also extend spi_mem_default_supports_op() to require per_op_freq
controller capability for post-config ops. A post-config op runs at a
different clock rate than the pre-config base; a controller that cannot
switch frequencies per-op cannot execute it correctly.

mem->tuned is set by spi_mem_execute_tuning(), added in the following
patch; until then no op is treated as post-config.

Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi-mem.c       | 18 +++++++++++++++++-
 include/linux/spi/spi-mem.h |  3 +++
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
index ccee0982e62f..ea7bce523ec3 100644
--- a/drivers/spi/spi-mem.c
+++ b/drivers/spi/spi-mem.c
@@ -165,6 +165,12 @@ static bool spi_mem_check_buswidth(struct spi_mem *mem,
 	return true;
 }
 
+static bool spi_mem_op_is_post_config(const struct spi_mem *mem,
+				      const struct spi_mem_op *op)
+{
+	return mem->tuned && op->max_freq == mem->spi->post_config_max_speed_hz;
+}
+
 bool spi_mem_default_supports_op(struct spi_mem *mem,
 				 const struct spi_mem_op *op)
 {
@@ -207,7 +213,8 @@ bool spi_mem_default_supports_op(struct spi_mem *mem,
 		return false;
 
 	if (op->max_freq &&
-	    op->max_freq < mem->spi->max_speed_hz) {
+	    (op->max_freq < mem->spi->max_speed_hz ||
+	     spi_mem_op_is_post_config(mem, op))) {
 		if (!spi_mem_controller_is_capable(ctlr, per_op_freq))
 			return false;
 	}
@@ -680,9 +687,18 @@ EXPORT_SYMBOL_GPL(spi_mem_adjust_op_size);
  * Some chips have per-op frequency limitations and must adapt the maximum
  * speed. This function allows SPI mem drivers to set @op->max_freq to the
  * maximum supported value.
+ *
+ * Once controller tuning has succeeded (@mem->tuned), ops with @op->max_freq
+ * equal to @mem->spi->post_config_max_speed_hz are treated as
+ * post-configuration ops (e.g. PHY-tuned) and are allowed to run at the full
+ * post-config rate. All other ops are capped to @mem->spi->max_speed_hz, the
+ * always-reachable base rate.
  */
 void spi_mem_adjust_op_freq(struct spi_mem *mem, struct spi_mem_op *op)
 {
+	if (spi_mem_op_is_post_config(mem, op))
+		return;
+
 	if (!op->max_freq || op->max_freq > mem->spi->max_speed_hz)
 		op->max_freq = mem->spi->max_speed_hz;
 }
diff --git a/include/linux/spi/spi-mem.h b/include/linux/spi/spi-mem.h
index 9a9606f37673..5972919ac823 100644
--- a/include/linux/spi/spi-mem.h
+++ b/include/linux/spi/spi-mem.h
@@ -279,6 +279,8 @@ struct spi_mem_dirmap_desc {
  * @name: name of the SPI memory device
  * @dqs_pin: the memory provides a DQS pin
  * @dqs_wired: the DQS line is routed to the controller
+ * @tuned: controller tuning succeeded; post-config ops may run at
+ *	   spi->post_config_max_speed_hz
  *
  * Extra information that describe the SPI memory device and may be needed by
  * the controller to properly handle this device should be placed here.
@@ -292,6 +294,7 @@ struct spi_mem {
 	const char *name;
 	bool dqs_pin;
 	bool dqs_wired;
+	bool tuned;
 };
 
 /**
-- 
2.34.1

