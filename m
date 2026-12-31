Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691190;
	b=FmO7yelP+DCPEICUldgDjocokO4ajQTlcCmZ6XFnKWFUNSyKWi6Itqi2GiVnBUGWgrhe
	 WI5FgMo/3sRX2e7naBKb6LJ1Tp2iUm8Ur7Tm14btEPNlKSDeU8aL1WQLOgBVurc7g7sup
	 LQ5JwBGG9DKZbqFpBhtpxHX4lWWtLMCA/tdqKBRn/Imqy67t4AXZ8G4wOea4ZqIw2afbA
	 fq2zlmtdayeRJ8ujNrbeVYWaa7hP7tNs9W4/lg1dC7t19pDZVHqamYbna/dQpZN2vUyvw
	 IlTQpF1pbEWX0r62iBWYLFQAIAoaUJazEsMC5F3SF1I8WvUMb91c0qltWNw1MS6QCjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691190;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xzCpjjtlqmphAH0SC0bO9Z1RhjN6D1tKItEjrOnWf8s=;
	b=1kRFay2H7k2MJoazf60Su1E8rnmSY2gisIOzVAapsgrlnQcavdhag8SazSFMjPSAXlzT
	 yBc+YiAMcv+A3Gr/tZ11pumixMLlWaCfhDclnmY2QWK31C0C5diObwU41IJBtd22PaGZ8
	 W/bJYgZZDWZ3DgBZZqw/vxcH2lt1zBbXc1blBOsOiklC7dIzn6oxLDkr81tsndDw7GyGc
	 yLpV2rp9PvyD3lXrBXh3Iktf7zZPf0OZTO6qOeFqNbOWOaElNGImCJZlL+BgM++RjEHmk
	 kBzsF/2PDNZQzvU8qQsGuS6X+ccLsmGBjs+kuVS8INM3P+v8IqkwripVusAWiBceoWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ZY+IfJxU;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=epglKdrS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD6EB606A683;
	Thu, 31 Dec 2026 04:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD6EB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ZY+IfJxU;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=epglKdrS
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BV3Zwt11150555;
	Wed, 30 Dec 2026 22:26:12 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=xzCpjjtlqmphAH0SC0bO9Z1RhjN6D1tKItEjrOnWf
	8s=; b=ZY+IfJxUq/ZfU/0ikJ9klYGXL9idZWntk/yCq9Zj4FuBs0cvfBOLZHd3j
	Wte6ZgWhvG7pfUxx8aUeXil3SIfBB2LbDOn1xzr8OQyxCGf7CtUuvTiYzMVA8Rfz
	GYHtomhypuH9TATIAVqnlzoCWSHzjgG2lKnlFgPTTHl197pQfDFk3hrIsTcqaLjG
	feJQ7eY/LNvp0e4CSo1t5x4beLRpeuaVTSww/vhbdF/uqGTrOlqcCXWOJg81b/Zj
	Q8Ea43+n2Nz2iCotF09d49/Vk8EIX/fp5auiMyqgQOVLczCN9a4Be+xjX7ox6Xfm
	hHKvqJqY29hujs4oiRUUhI/fFv/JQ==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010005.outbound.protection.outlook.com [52.101.56.5])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jwf9q05j1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:26:12 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Csuuymx2igyS7CXGnqQm05aItN0MteNluI0VSQ5Ufu/NatCKpE3vTL1nJtqUnNfmaCNNvpuGCl2nW9Ew8Ak0ax/8dxmexTugYdJF5kYZbH1L70Z/iDI7QQPWPod9mTcRr5qh52rvKKuLjTqDncgV9+oPmes1tINPiHAJ4AGHaDb2xlAlpEGWAA2LXvpPy/GZhR8Jy5m4rTJ91yDILj0TzqJ0U86YHtNG2aSrpDLPrtaikqjMq858cBjcAH5rFeD8pOZ5tSQaemtvSr+BL8BcgNnnfXYaNPdLqIuu/lTOD4abL6fRdJUw/GyfQjMrstGfwVKe0XbvcmV6dDCC07aLlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xzCpjjtlqmphAH0SC0bO9Z1RhjN6D1tKItEjrOnWf8s=;
 b=nhhoYBhbedl2x+iyABAh9snvyF2TCo7/CIzC5CQDl3ekWarh5kXRp4tCHIiuFszLyLEJn6Fua6PsUFigUaXuBW0HD9ySYjRdDSuvEc48+7yS95MxqMS6zmyrM+bE2kVFjExNf0sNwcW3hCBuY+aQiqAdrd54YNv8Pem28E/Pl2cUlzmYNp/KELFYGxyOS8ag1kV9SMFdH1Ix8Jmwowj0P1LonJExODH1pbRDImZZ3zW+SOGyj1NupBrIpHw8XaxeTQrazbD58ORhdeuYXuGhV1ZJZinABfGZs/XSOvWn13R32qbmDqOT/SwiOzO5W81MJ3TgWq0525ntWV9pF7R6WQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xzCpjjtlqmphAH0SC0bO9Z1RhjN6D1tKItEjrOnWf8s=;
 b=epglKdrS2H/US/plLsM8kq0LYE6Q6z1RpxnQKelZiF8FdEvMgGPgz+xZMafL8LVLfcti4HeJdlLzInxLC0/w7Fwow6vER7MOgRmY6Y/znkNEEy2HrwfIeDjTuxWxk/ptYHfWHg7gHjoy6qD4MLhW9WzpsHmNYjjXBHeW/FdeD5E=
Received: from PH0P220CA0003.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:d3::12)
 by DS3PR10MB911226.namprd10.prod.outlook.com (2603:10b6:8:611::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 04:26:08 +0000
Received: from CY8PEPF00000059.namprd21.prod.outlook.com
 (2603:10b6:510:d3:cafe::62) by PH0P220CA0003.outlook.office365.com
 (2603:10b6:510:d3::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 04:26:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CY8PEPF00000059.mail.protection.outlook.com (10.167.247.22) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Thu, 31 Dec 2026 04:26:06 +0000
Received: from DFLE206.ent.ti.com (10.64.6.64) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:25:27 -0600
Received: from DFLE209.ent.ti.com (10.64.6.67) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:25:27 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE209.ent.ti.com
 (10.64.6.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 22:25:27 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV4NnCc3872643;
	Wed, 30 Dec 2026 22:25:21 -0600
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
Subject: [PATCH v13 15/19] mtd: spinand: extract variant ranking logic into spinand_op_find_best_variant()
Date: Thu, 31 Dec 2026 09:53:40 +0530
Message-ID: <20261231042344.2052320-16-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: CY8PEPF00000059:EE_|DS3PR10MB911226:EE_
X-MS-Office365-Filtering-Correlation-Id: 5026d266-853a-4fe7-f187-08df66f63028
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|7416014|261223233116899003|82310400026|23010399003|1800799024|22082099003|18002099003|921020|10067099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261021123027099003|261009223027099003|261028144727099003|261102123227099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	cBy+pDwnmodfqRtDZfzWeba0wuyqOlUauMXcER4aYL8ETQIAN7EaGYlJ9aO5Nh5IZV88WVC7Ap3fOXKOvkbP+t+GtAv3J0zSpUIdu10J53roWDTl66jrWV0D4ux8MBqC5HPxyoUt8mVBW7pL4dL2KTmWk4gxbUr1hGwc24lsVtyB87sTecPWqqrzCbujefJ/LOvLUm0WCDat/8sqw/lvcpcjy/VHilNDG3NPntOZ6QT79F32Q1b4b10s0qq4/ZW04gIBHHYcBmbpThFS7fAt+r1TpbwUyRPQ1oQd9lT1s9XaLyqK9oUXCI2+ssqpYfunVvCNN8/Hh4N7PE80Rlm+66WI5qas5SvEZfQFDpWar0n/cB1EUMzWmsDz53PzIgpCHx7kORLfNEQnbflBNZ6sGMzsZ4Pdjj6a3dASieoWAAA4+zwIgDz2933pgcxX8trecZ2ovQpFxoqfTe1OhaKuew2SXaxw0bIPzN2vluFI96ePfR/9sLwqYpmLXQjjs/kGFOKiGAREedO2Q5gWUPIqBkaI8xtqO+EWpk2UDX5TbB5N/Ev7x1MgKPc0r4GMa4oMH3VXjcxpn34hjPJuKiBrnlxxdsd9L4BbSAnArk06GHVY5PTZun+WsL8JOWgRsccGVX9r7BNPJ3H2EMUM7IhGwZOksAeZc/vQKRxyGf+Ri9i35FolJTYgokKnq9GdLwB6FmD0Kl9MF+6Tn5dl3Gxq7PeVjasKbG9LM+HuAXSXuBFGVtGExfo7m5zYnr/UrEYq
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(376014)(7416014)(261223233116899003)(82310400026)(23010399003)(1800799024)(22082099003)(18002099003)(921020)(10067099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261009223027099003)(261028144727099003)(261102123227099003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZWraAGNqtyMw/ZBAC58wnHRmhMrqElg2PrXMjBErPFZW1ogBG8GDUVzH3xgi1xTztoLsxymLzVGO1F4Xi/QrD/2mGs2QY/Lnm4kbZ7B9lS+rwymi799oehHzc2c8q81tN4EdzWO7T47hIEUsJ43Lu3y0wyB+eaUU3N05SnlmsFOiDk6PRxmcCMzUjO6t2P+FAW/5ceejaHHQs4s02tbrL8dNEbHLaH7DwW3OgAUBnlqg2H5+lrnAg7ciwL9ydyySEuN0WQJUsKU9m9VvJYiTfedvss0U2Uny2EC3tUPSJAN4zdMgRl7s3CSZzEwMVebIU+j5SiXIrZV7d/1cmM16/hku8Y7gWXx1t1BiG7ZfVQD6wJrO/HwEDPjPWzXNaANBsx/aDrJylXtsE569JiCsXF6y1BcSmFHJMKwNdWRQzAGLVYTcELwbjDEELTg2kFbg
X-Exchange-RoutingPolicyChecked:
	kHG0i4WyjRkZTx9TUjV+8At6bNLpHV5Rf9kkfMS9o6KIUu8waJuXLIti6uRw/G6FcN3vpxkb8bcbDsml8hNvE1IozSkzkLgzIspl2VQetDQ2J0TefgKxAESfyeIEsTBvumMpnjrDjwN96Magk0yPbMEnM6AvYKKbNUwjM1Z13Ah9SyeHSCpp7rZEUiDyWbSR7OVIHnWzGPLdXntkhe9CojpXBWQjs76HflAXkTIILi7D0pKiFnB15WZgAEiYrEHwj6TfOztFEoF8aQeofi//OBwvgJXV/SaLPVpZe8id8jlukN1PZfAFh+mFs0njg+A5uTeI4PvWcrpZ8QjZTKdkrg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:26:06.4996
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5026d266-853a-4fe7-f187-08df66f63028
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY8PEPF00000059.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR10MB911226
X-Authority-Analysis: v=2.4 cv=EpxHPicA c=1 sm=1 tr=0 ts=6b35d964 cx=c_pps
 a=sh1HRyDNv5RGx04/W1QObA==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=P-IC7800AAAA:8 a=sozttTNsAAAA:8 a=mFCyQ4P7OL-0BhijAlUA:9
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: JSBPOJ1ryo7fI5x2B6fnxEvFSsQcyKoW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX1au2g9vOEG4V
 +i2cLkfGWjvO9Wqzq5qyGk2l1nnhVSw25hNu+7TI1WnrjOK6KGevY74JRe6377gUsAlFrcsnBT/
 WUcY/oRIck9+t+9kz0qiVGuTKHMIwPU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX/U3OSZmVOzu8
 n7Is020g+2lTq0HhA2jDLGrrUnt6A27u2tjo+0DjqYpzGz90jhsZ+eWhYrlFokoQvqrHGUulsPd
 v7anCQyGMlOImxj7JiYEZm0LuzTCsdXKMjhOVR192rFfOvwhCeBRNGz4Qz6Ulcylu1WkHMVXjbB
 E4N/UzDtGUChHtSFa3FgBCYn/Uy7dK5PnVDz53AEPoSOyBuwdxuSC81+h02GhSC6L3x7wgGm7Eh
 yrFMpvqd39CCKhifM8qrTvjxk18Dpu1GN33ied6hagSR8H/kRGNfCThYWxtqUpDN1M1tsuBYn/C
 2YX1FC8Mp9XsjF7KXfqOo4UNb0B+DAeT8C81DGb49Uun+65ItXSPF9hdzfEyLRU4IoK9IDqakUJ
 Y8jPEFAaT48JdyM+MSd4WwwklI2oY+duagT3IB2eSU/yaDycEdug90Qhd5exdwZPMu62jwWAVQf
 5m1wCHhGkQ15a4aO0LA==
X-Proofpoint-GUID: JSBPOJ1ryo7fI5x2B6fnxEvFSsQcyKoW
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310017

Refactor spinand_select_op_variant() to extract the inner loop into a
shared helper spinand_op_find_best_variant(). The helper takes a
skip_mask bitmask of already-tried variant indices, enabling callers to
iterate variants in ranked performance order while skipping those
already attempted. spinand_select_op_variant() becomes a one-liner
wrapper. No functional change.

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Reviewed-by: Moteen Shah <m-shah@ti.com>
Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/mtd/nand/spi/core.c | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index 649fbe277fda..ebd34903f7f8 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -1569,9 +1569,23 @@ static int spinand_init_odtr_instruction_set(struct spinand_device *spinand)
 	return 0;
 }
 
+/**
+ * spinand_op_find_best_variant() - Find the fastest eligible op variant.
+ * @spinand:    SPI NAND device
+ * @variants:   full variant list to search
+ * @iface:      bus interface to consider (ODTR or SSDR)
+ * @skip_mask:  bitmask of variant indices to skip (already tried)
+ *
+ * Iterates @variants, evaluates transfer duration for each eligible op, and
+ * picks the fastest one not in @skip_mask.  Used by both variant selection at
+ * init time (skip_mask == 0) and ranked PHY tuning iteration.
+ *
+ * Return: the fastest eligible variant, or NULL when none remains.
+ */
 static const struct spi_mem_op *
-spinand_select_op_variant(struct spinand_device *spinand, enum spinand_bus_interface iface,
-			  const struct spinand_op_variants *variants)
+spinand_op_find_best_variant(struct spinand_device *spinand,
+			     const struct spinand_op_variants *variants,
+			     enum spinand_bus_interface iface, u32 skip_mask)
 {
 	struct nand_device *nand = spinand_to_nand(spinand);
 	const struct spi_mem_op *best_variant = NULL;
@@ -1579,15 +1593,16 @@ spinand_select_op_variant(struct spinand_device *spinand, enum spinand_bus_inter
 	unsigned int i;
 
 	for (i = 0; i < variants->nops; i++) {
-		struct spi_mem_op op = variants->ops[i];
+		struct spi_mem_op op;
 		u64 op_duration_ns = 0;
 		unsigned int nbytes;
 		int ret;
 
-		if ((iface == SSDR && spinand_op_is_odtr(&op)) ||
-		    (iface == ODTR && !spinand_op_is_odtr(&op)))
+		if ((skip_mask & BIT(i)) ||
+		    spinand_op_is_odtr(&variants->ops[i]) != (iface == ODTR))
 			continue;
 
+		op = variants->ops[i];
 		nbytes = nanddev_per_page_oobsize(nand) +
 			 nanddev_page_size(nand);
 
@@ -1616,6 +1631,14 @@ spinand_select_op_variant(struct spinand_device *spinand, enum spinand_bus_inter
 	return best_variant;
 }
 
+static const struct spi_mem_op *
+spinand_select_op_variant(struct spinand_device *spinand,
+			  enum spinand_bus_interface iface,
+			  const struct spinand_op_variants *variants)
+{
+	return spinand_op_find_best_variant(spinand, variants, iface, 0);
+}
+
 /**
  * spinand_match_and_init() - Try to find a match between a device ID and an
  *			      entry in a spinand_info table
-- 
2.34.1

