Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691132;
	b=fE5l/1GNxYdqe6stoQM6lmdTG+IXH1HLsGV9Y0AM6gVqvXC+I3NZXVP/MjAPu/NIbVdF
	 9b0JVmFgUw0xO/eoVa/VvTa+cl0kgm9kvFsaxUMf5wWkCmLz/wqhWcFkwrIpufC5l3oIA
	 rdJH91AjZF6QGkQHl26ioOiiC/dnihk6SA3PP1o2slvNijadP+12Ia+DEV+pWQUzXIbuE
	 1FipJjcdg2+j0BmkPEDaK2tppzxDCfUcM33tuyVX6JMKG78a4dfn3344dKz7mLwLKDrGM
	 Vxxn0VgORM/hRSjbDuV+/X9SPacpK50/jxlm3e/jcPHszOE8/zM+MvElZ9PrbVzqlEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691132;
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
	bh=bqwL/062SOZ+ZvBwCu5G9lPIf/zc92N+cri3gbEqyJE=;
	b=Qrqv4cZp6RL7yY5Es2JWqi7NkqsIBR9Qehsi+j2FdnIpDFpsuzh7yLHVR7xSxA4EybDp
	 yYpKcplDPxNJO4xDa02Jbkj72ZZwosipVfmxsfba9jZBx1lb0ZQJo5KQfsv43v0zTFS7w
	 yF0N7t25kuVdCoyqmtC87mbetW855zNOqg808AqwcarD1VZf3n9VboqnOMZP0fEysoPCc
	 HSJGy9dkav3ttd6ozb0cu79xt4UXcaYUJ/tS8YK0rtW8eXVZAE64wghX9oA1OiaI6RiJk
	 dAAwdZHIzWZeiEVhO5PLsmqaiKTOxBGOgjYcyOuyZr45xsy/W9D0P4Qwpdz7+Unn1JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ZijYp0fF;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=DmEbJWqK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B11E606A68D;
	Thu, 31 Dec 2026 04:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B11E606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ZijYp0fF;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=DmEbJWqK
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BV1ow0Q826650;
	Wed, 30 Dec 2026 22:25:15 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=bqwL/062SOZ+ZvBwCu5G9lPIf/zc92N+cri3gbEqy
	JE=; b=ZijYp0fF/EZwgrbAYNYjCktL30v+9f2XmJcnh7336QNB7mg8zbXzADsmF
	IlXeCXFA1dg3PHkiIcCnwZv1lIgx5AvRmHZIQ+/VF8REWrWAjWoIvH3VfxgtxvP+
	Wb3KmJfZrxV4dVLjFV1F7r0UIsMLmT55NmIP1NafNXQkqY6qzc7SsY17+Z80iyfF
	ARAReqNCTbB0C3Pn+YUbiIam/fz4tzEdXxkrNTGBaAY2MSINVnjtLERLd+rfzky9
	J4srOyyszLc/h4gEqww71iyGfogVtgDa0nWN+wblNUSjDnr4u4KEmgKwHNtNTkpV
	exBsXEtWm26ISYI886lw/L15cX0zQ==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011062.outbound.protection.outlook.com [40.93.194.62])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jwdrfggj0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:25:14 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jfsrzDasw2AlNeojbIAN4zocuAB5W6LeDnRekHZZC1WV8jjxXrz+KBY3wLpRs2mWobwiHfV6JmckCSticubUWQOXmbaG5KSP9vDem5Ji4ICwjv0iSeyMToSSYG7wS5OpeWTrJ6JuNHHWuZH52SBmIVIJYy2eg2zUP4iJuw4iyl6EETy7s54WRmkqU/4odKdIDByCYfUcyh2lDisG2z3tVWb+WMkMvz1vYy5U+I+mE2+uFXrOwzeiLrcKg+y1d6pc23Ts/ay2qe1TC8Uh/GmFSmhxtLJa5PlvVfyThma9DQzFZ2Zom8pRuZr+I0aJJR4mvLtBMAEB488wllf/M6HaiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bqwL/062SOZ+ZvBwCu5G9lPIf/zc92N+cri3gbEqyJE=;
 b=H/bbtNdWf3jycJ6IXl2l405VsG8Db2KMNWb3B17sLPEX6v9iFRULt7Xu1nnPd73abI6qW4yy2qayB44rwceAXAjm5oo5OjpZDy8qxB/e08sjvQMP4fdhKIN+9Ypv0gCel2YqM4BHScsT8L7gtU/5ksyN+z4PuSJXb7jltw+O6H9WAyQ/V+WGiqRCz2eRBgZvOCxDz+XIil88Y23NsMuDji10CHfyF4S4dYYXoeqgu6iw1PSza6yHlTHF9ekQCacbcpSdK8iVsMSf8eQXe/m33/zB/bokpdBd0uuY1UxpQ4kWvxwE1lvhPXtY2T8600b+DUjY3ea+aZGb+MCjBqLqJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bqwL/062SOZ+ZvBwCu5G9lPIf/zc92N+cri3gbEqyJE=;
 b=DmEbJWqKJlBUPqUEYnJ+dgb/xLAPtH6Xqm3d5knjdRgVlh3jk6pq9XPnR/xfSFRK1LMedtUCDjFqlvtIqXvO2vc6fiQEMu25qFkWZ34CkZPr/bWkfPuh+csX9rNXLBIGoRpdk8Gn3NuXSm/AhJIFIRpB6KqKciVUYCNz6QTIpXI=
Received: from CH8P221CA0026.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:25c::11)
 by IA1PR10MB6099.namprd10.prod.outlook.com (2603:10b6:208:3ac::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 04:25:10 +0000
Received: from DM3PEPF000265C0.namprd03.prod.outlook.com
 (2603:10b6:610:25c:cafe::2a) by CH8P221CA0026.outlook.office365.com
 (2603:10b6:610:25c::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 04:25:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 DM3PEPF000265C0.mail.protection.outlook.com (10.167.23.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Thu, 31 Dec 2026 04:25:10 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:24:57 -0600
Received: from DLEE202.ent.ti.com (157.170.170.77) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:24:57 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 22:24:57 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV4NnCX3872643;
	Wed, 30 Dec 2026 22:24:51 -0600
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
Subject: [PATCH v13 10/19] spi: cadence-quadspi: skip DDR PHY tuning for 2-byte-address ops (i2383)
Date: Thu, 31 Dec 2026 09:53:35 +0530
Message-ID: <20261231042344.2052320-11-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C0:EE_|IA1PR10MB6099:EE_
X-MS-Office365-Filtering-Correlation-Id: fc66e62b-09c1-4da1-3b6a-08df66f60ea3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|261223233116899003|82310400026|36860700016|23010399003|1800799024|56012099006|6133799003|921020|22082099003|18002099003|261009221227099003|261102123227099003|261021121427099003|261021123027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	3OixyKLAOuVEUkj0qMjt7bwlQvI5L+Fb+4mXS02cEdjU1OthhP3X9XhhcFOr6FBfU3KDsLU+RR0JN2XFnMzEmd74dWFUIWcSNHtqVBKDSGe+5QRKNNN8MKq1TkNq+Vi5XpMWn2dXm2YPiD6xdl5eYJbE0C0Z255UZ6Zca3IGg2aXhcSgcMv10QmRFyePjzph+ynUM8YwAmN/V6GusEeWC6e4RY4y/aKYadBaRlz+RaN8y2/3qGoBW6AHefduMMx6vpKURjhvrlXp+cuiSwOXGz/1HbqEdrPIYH8dDjQ1bUZgRuadvn6r6ELXabzoAxJS2qdRqQBqecpRYOFxBpcMLG6f/N509DXicFIfCUr2wW3JmEQVNc9Z/WxXv4jTgoicdNUmkjaPu49gZ5UQyVLt/4OrpYySzIePrv3h9H7Zd0VBc4OL/FLvtMgKkFxPm+KdrOtDzsIeSBE1y+y4HKR/zKxsK1RALG6xXp4dDbSqhRizaTHahQIF7sqfPnDxESRoaPU/SBpO1oAmj+ngEuYeCMGJRW1OLBeuT1V7dSXQJ8mjBQWyp6dpjuH+ByPGCt0ejznKVtotiurUx9tFJdeqP/Bw6nXuycv3j3svIOcsYFTPm8Et4qMVrN1Obon+1AGvmPRAzNe2WsuoLcqTXjqxYzTdm27MJgNyEleGPthSeowyLQqqEVMxXQE4fdWJGl0jHNzoFZrqRj4QiD93NiZmdw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(261223233116899003)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(6133799003)(921020)(22082099003)(18002099003)(261009221227099003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	RE/cuG5E4RJc9SlbkEIyU+Yee9qoGSUFgKSQ0FoMtqADwR9AmSTX3vNqLOxdme87Jg4nKavIO1Ga8FEBMD4jbXtNjBItLSCdm4Zp0GRZ5hjaAMgAduJT3o1qpo+T5NwNHTRkA5rX0NXumAZgnoH1sCQwS3kjLkWZ7hxg3Bk7Eg1NvWsob+gZ2kr1Z4x/+jJ9IYIqpx8jZh+rBUfjpdwvDf66NBw3ze4AmzvAuK5s92zvqHBvY3L0XJckUhN7Y40dOCowccyA7LMwgyId78Uf4399lWvEeLwIlQhbywbxfb6RGGnxj4m7JoVL1qVL4DPDYFddEr8VSmS1SE0jKOC+1T534mKPAdwasEEBKLsBns38YH5TsK6iT11aTjWIcOiwEMtAOLbSmNUYDV5eXH9V663dRf4LTUkgi2VwQgkH3s0oijcid66FfacJFeq7yOZJ
X-Exchange-RoutingPolicyChecked:
	Qo6R8YvkQMYAGayn1u5jvyg9HvkaeL2TIXOMBEcEhhWwPZGjD6FuMTdr+Wqwr6U7MrSZv19NSi9GNmo0hJHIg9JeYTdMEDXQpMMFA+1c7R0hmuu+Q07sIB/QYStPURQC0xwLYPO0G68fuRj8/D5fgr82mdeLrATem7pgDijqaBGTC9LtUWKUqbic9pqq20l/ZPVSS3RBpWDaNVrD3gYl7KCP0dvFpkgz/qgaeGzUuTAdCFEda1muQfrUOqznVo7v+VSAxNF0VQzZXi1UoRzcX4+UysUO9vdxoKPwsx67pbQgDpIJ5MNSecTwZNffYPcWXRvBcyoud5PB0B/qsPAXxg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:25:10.2502
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fc66e62b-09c1-4da1-3b6a-08df66f60ea3
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265C0.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6099
X-Authority-Analysis: v=2.4 cv=NsVE4MdJ c=1 sm=1 tr=0 ts=6b35d92a cx=c_pps
 a=MAgfROEylrrND5Jw8NuT2A==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=gixTUEx8zRxrLE5HBiUA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX+XXsErib64Ko
 /2N5v3MWcyAVSRjLEVwIEOKVPeuPpmC55yhRWwinDp80yYMhfUI3nqxjCP3iPd9X4vAytePmAM0
 J4y3AMpsWl2IXRdc/8W/k+8BdO4mwLs=
X-Proofpoint-GUID: uhjvY-LvD3YChGxp8hH-HhFxc7MsmRGj
X-Proofpoint-ORIG-GUID: uhjvY-LvD3YChGxp8hH-HhFxc7MsmRGj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX2VhLZUuVI3Nm
 0wIhPqzo7QS+koQeiHUaFDeVDMiu5VuiCNRu4n6ebnDovvlANY4Jth3G2KcNtfVu7EUCfiMAFsu
 tLQbrrt1enPGwMrHXbcjCFTV83aV+znQPxvyTqMytC4XKTl5gwoel01mB5XEtT8QvIq7V5xLqpu
 F9nvFoRT0cNb9DDbMPXJAqFxk+x37bkhTq2674B5LnTQTY8ONqqBRPNPlOOI0IGwK75U2B/NdvS
 RuiJEL4hoYogkBk3tzEneQTVu0XVOJYNmWvsfWuggqJNDilNAKpQwTFcupzcRj0+0lK074pVVyX
 Vjoel6v8StylKY31cE08ymrGiWL0+QyliDQem/tn4bt9OlB2Ic4Muvpg0wA9ox2xpVQrz3c52eb
 BZoemKi7Ri90n/eAVFoJxRmKvJDfs88U71R/baW91nVNMwAr/Xj6ThNAhE6OvHn0ay35CpEC71Z
 AjCa/n6g5vmkvzdi//Q==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 priorityscore=1501 clxscore=1015
 malwarescore=0 adultscore=0 phishscore=0 spamscore=0 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310017

Erratum i2383 locks up the OSPI address phase in PHY DDR mode when a
2-byte address is used. DDR PHY tuning must not be attempted for such
operations; non-PHY DDR usage is unaffected. [0]

The erratum is listed for AM62x, AM62Ax, AM62Px, AM64x, J7200, J721E,
J721S2, J722S and J784S4, which all use the am654_ospi platform data,
so the quirk is set there. AM65x shares that data without listing the
erratum; it only loses DDR PHY tuning for 2-byte-address ops.

Add CQSPI_NO_PHY_TUNING_WITH_ODDR_2B_ADDR quirk and check it in
cqspi_am654_ospi_execute_tuning(). When the erratum applies, return 0
with read_op->max_freq left at zero -- the op-skip signal that tells
the caller to try another op variant.

[0] https://www.ti.com/lit/er/sprz544c/sprz544c.pdf

Reviewed-by: Moteen Shah <m-shah@ti.com>
Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi-cadence-quadspi.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index b85a36a11d4d..89b1b0ab00a1 100644
--- a/drivers/spi/spi-cadence-quadspi.c
+++ b/drivers/spi/spi-cadence-quadspi.c
@@ -50,6 +50,7 @@ static_assert(CQSPI_MAX_CHIPSELECT <= SPI_DEVICE_CS_CNT_MAX);
 #define CQSPI_DISABLE_RUNTIME_PM	BIT(10)
 #define CQSPI_NO_INDIRECT_MODE		BIT(11)
 #define CQSPI_HAS_WR_PROTECT		BIT(12)
+#define CQSPI_NO_PHY_TUNING_WITH_ODDR_2B_ADDR	BIT(13)
 
 /* Capabilities */
 #define CQSPI_SUPPORTS_OCTAL		BIT(0)
@@ -3173,6 +3174,17 @@ static int cqspi_am654_ospi_execute_tuning(struct spi_mem *mem,
 		return -EOPNOTSUPP;
 	}
 
+	/*
+	 * Erratum i2383: in PHY DDR mode, a 2-byte address locks up
+	 * the address phase. Skip DDR PHY tuning for such operations.
+	 */
+	if ((cqspi->ddata->quirks & CQSPI_NO_PHY_TUNING_WITH_ODDR_2B_ADDR) &&
+	    read_op->addr.nbytes == 2 && op_is_dtr) {
+		dev_dbg(dev,
+			"i2383: skipping DDR PHY tuning (2-byte address)\n");
+		return 0;
+	}
+
 	if (op_is_dtr && !mem->dqs_wired) {
 		dev_dbg(dev, "DQS not wired: skipping DDR PHY tuning\n");
 		return 0;
@@ -3913,7 +3925,7 @@ static const struct cqspi_driver_platdata k2g_qspi = {
 
 static const struct cqspi_driver_platdata am654_ospi = {
 	.hwcaps_mask = CQSPI_SUPPORTS_OCTAL | CQSPI_SUPPORTS_QUAD,
-	.quirks = CQSPI_NEEDS_WR_DELAY,
+	.quirks = CQSPI_NEEDS_WR_DELAY | CQSPI_NO_PHY_TUNING_WITH_ODDR_2B_ADDR,
 	.execute_tuning = cqspi_am654_ospi_execute_tuning,
 };
 
-- 
2.34.1

