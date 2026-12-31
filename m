Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691103;
	b=gFKvZbBTRtZ+wDyyd6bPLiJU5IvE6c+VvcHHwmx/V6lKQbTt12cTMDU1el7UGLJmmweQ
	 6fxset38TLW1awkLkBINea4H+wbYdmfA3j6tviRIfVGkRnrhRf6Gm/S9F9VKwI/nEwa9z
	 5JF0mlChRfgUikiUy/78kiKZ+pmS8GeCT3iFFIgr5Nb3luGi+XawGZWGKtiLzf7C3KYb5
	 pH1DPKCbE1+v3UTeQkLn2IZ350pPjGTsa3M7e1+N6IuOlvgwzIY2ZQdASdEqP4Ad+65fG
	 zZ5xvmp7n+gDg/n/FJ1uJwRhQUHd+7DzqZEKQvvOazjjlc2RbzAs0AF7Ee7jx+wQMaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691103;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4qSpxD9kEVBU+SKL2Sf3PCQRxBFPLxdnu7JD45O7DGE=;
	b=RA+btALg2C6mKwhkenXY7m+YVnDuXq04F2DpgM8ZqZo8BbdZmzU/BH7SWh/1TJptQMS5
	 jwRnLI3E89KxUXFs5x6dDAX4Tc+h2PmjNrjjwcCokrGtWIlbGbM1UoGPHqnsFnWpLm00j
	 rjWIFKMKYfRJ543UPBvO2+FMim2fFzZRIKxrwuLRy4KTAqWhtlLMUkpYk2T5WF6GV3Yuq
	 NComjt+V3MWbwLaQjVmoNX1a+9akAdS/wT1aAKr7hXuiXf44LTZPup48Rp538DQ6212la
	 56ZU3F+HAd2g/6uQE2lANwft3Fsex7ygqPtRewuuz+JYpChmo6JyVDmGHrBVVXd28JQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=FVzA5Uwm;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Z7UgxpNs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 138F1606A68D;
	Thu, 31 Dec 2026 04:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 138F1606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=FVzA5Uwm;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Z7UgxpNs
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BV3aN5g1151052;
	Wed, 30 Dec 2026 22:24:41 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=4qSpxD9kEVBU+
	SKL2Sf3PCQRxBFPLxdnu7JD45O7DGE=; b=FVzA5UwmPo2jwQhEGEfiWZ6n//Vaf
	8/AzYwKvn7RaQ/0vYdP/7z9cv2Wd6ayi4Y/gbIqYqyPrzujTojdjXPtrLl9FkLHQ
	lsxVO5AsXh9UOXPS908MY8BrKWmESy2urC9ClsNUzSCrIUIjMQRLTJ/VIb68IjW1
	qAHrQivbYeetaRlO4ACMVYK6bui/VI3SmOwt20KfDZq46iSmE37e1RDYvZDvjkAd
	98EWerTp+cGEdikD5kSImOd9ycaFe1kfKL5sngLIi/GDTbgBAvj4bnaFY/dpdIVX
	sMpGaCL+ZTzhEgh5HXI/8DidU8VCFCc6fhBgFP3/VbP/gMxYW2wVNLr6A==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012025.outbound.protection.outlook.com [52.101.48.25])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jwf9q05cm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:24:41 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dj3VVYT64u8sqHk73ZQ4YhJV0CNOiBMt8LakFD5UZnlil+x1Xive2+71qHUsiuFZLTwKBfwZWrbg5lZVfEeZRQPuKQyYpp4Xpi5/d6Hc//+A4rbHtsHok66sUPMLk2MKfE5SJrNO1F86ia4MkMeW4PhRwh8Wn1BrgBWY+lXg+bMctKOgnrerdg4o4SdTcwNZMunMZ+EQIDg02Lmb39E47RHKz7LfIse1/tp5Tmf7cebHFY2hKrzZOrhDnQnP+Wy4O9V9DrisOnlAECv4XtuedVmAoNzQTA58wypdhKJrtSSChIPdsebID1xJU/AXa6/74W2cNFkzZbgeaXe9enXBYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4qSpxD9kEVBU+SKL2Sf3PCQRxBFPLxdnu7JD45O7DGE=;
 b=N8xDdivX0sC/yCqBCmz1qay+lWKwUbXAs2gQHeVrDV66yq9/RIeXvAwYmGRzRDlvius4rE3abHUK13PQLg5NdrGSui+9nnO8qale8vs5DZ8NeS7OJYg12VoGbuV7y686AUTz6DdgZwaHDknoGrzKPcsoIGrX/iYBW3dj+AT5VDgeKYTpfSE48MqT+oWak4AYw9fuU4M2uX3wrT9JsTZhPoHFHbCfAzUerF9WglLEAUE2KjLNVU22qU3DdMvC6ss49EXs/zxABcpGe97kYTRTRRqD3CAR415rYRGWTLuN0QaKX4r/hcJj6ekU6Y06rrkYbfuchbTYV2rQ2tcvoPnM5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4qSpxD9kEVBU+SKL2Sf3PCQRxBFPLxdnu7JD45O7DGE=;
 b=Z7UgxpNsDJFmmBgPJpb+IopxTeUIy0PDaYjUlGhsAav4h9MBurCpY9oq6MnGx9i9ndmMPlnaup9ADO4NLM+cbQugeoZ6/vZuIQoUSd73r0JyeoGbyLsItk0IBtncz6AeisCZ7lCEgHSsXg6kWgX54rUm+JFuwgT2qIRXrabIYSE=
Received: from DS7PR03CA0263.namprd03.prod.outlook.com (2603:10b6:5:3b3::28)
 by BL3PR10MB6257.namprd10.prod.outlook.com (2603:10b6:208:38c::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 04:24:35 +0000
Received: from CY8PEPF0000005E.namprd21.prod.outlook.com
 (2603:10b6:5:3b3:cafe::95) by DS7PR03CA0263.outlook.office365.com
 (2603:10b6:5:3b3::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 04:24:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CY8PEPF0000005E.mail.protection.outlook.com (10.167.247.24) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Thu, 31 Dec 2026 04:24:34 +0000
Received: from DFLE203.ent.ti.com (10.64.6.61) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:23:56 -0600
Received: from DFLE214.ent.ti.com (10.64.6.72) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:23:55 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE214.ent.ti.com
 (10.64.6.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 22:23:55 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV4NnCN3872643;
	Wed, 30 Dec 2026 22:23:50 -0600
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
Subject: [PATCH v13 00/19] spi: cadence-quadspi: add PHY tuning support
Date: Thu, 31 Dec 2026 09:53:25 +0530
Message-ID: <20261231042344.2052320-1-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005E:EE_|BL3PR10MB6257:EE_
X-MS-Office365-Filtering-Correlation-Id: fb44de8c-9d4a-4445-37ca-08df66f5f91e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|261223233116899003|82310400026|36860700016|56012099006|261009223027099003|261009221227099003|6133799003|13003099007|3023799007|921020|18002099003|261022075727099003|261102123227099003|261026130827099003|261026140227099003|261028144727099003|261022105027099003|261022113327099003|261021133027099003|261026135527099003|261026121527099003|261022115727099003|261021123027099003|261021135927099003|261021130227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	F/atGYDuQdNDoNA87nk7g2JE23Frfd8N6Rpm2Dw9Aj9+TRq2RTev3iSa8zjym/WxwAxUVQBccP+/F1FGAoDbFlSuddxqI0EjJ/dgBBCrYqR+DhWkmjTCLEiyEsyUSP15wo7nTl8SAYkawO3lZq1e+eYmrZLLEopFoBoNcuBHb7vD8CezsW0SEqFg3GL+mZXsUuPP8gaviALH/qMqL1moLxxiabyx2vFEUNyDeYAgE39dNXJQy76h4+JJ3kyOAZj/5oDNAYhTrm/9owaP37EV3p4V7f/6KYhToL67Fa5+ZVtYIg28OjfKnRUngGSBefvTpYGSI40KF5f4VHBNwWpKOgI+ERW9KDdWruhP0x04X/ceyB8QMeVkf7C2f4GrkWoMFEdGYP8lTfO70v8NZlRNL1kk2Rg64kqczBg+liFA90nEyDmFObktmq3Z5FhFQzgE2pWKsa0xpV+kSYwyuvgGw55Hsg503umI0YE6uKNJ53N7202A5K3JwujMMeDhWQm1YgBwcjJdoll3ENriS9/ujXDpt+KUZ+VDbDizjTVP0AOwuwmKApOTVLe8f4GCDigcpRG5kLKPsTHCuzMOnpwUzkCZFVGGBfmagT4RSCeaqbj9XTn1+r2I0FpEp1yKbHssGIcC6S6tIaA9XFUyOPpSNpzLwVEABgvCse8NibFWHxGXPhLEURkkzA9p/KQ8Wi/yx7jchFMhnRvfR8UZNCxmIg==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(261223233116899003)(82310400026)(36860700016)(56012099006)(261009223027099003)(261009221227099003)(6133799003)(13003099007)(3023799007)(921020)(18002099003)(261022075727099003)(261102123227099003)(261026130827099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022113327099003)(261021133027099003)(261026135527099003)(261026121527099003)(261022115727099003)(261021123027099003)(261021135927099003)(261021130227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tVe13SgwZ6BNGY+CsSWnNsY+AuW5DtFWck4l96j4hzXF0VODeaYOy9/ikw6/8FMXCwuPcTIC+UwJ/vHlUyipH4rEtz7wJSiz3568x27M0NJ/c+PT7fTzpjiQp2Jrkk2lYn05gBuuY66vMg8ukk1wXhLmiPkMLREEga3v//WW1XTOC9bCzESakSTO08Paqogrhe5mXv/DTLy/aeH5BUGhfk7lKysBzspG61s955ZqPChQUshTOGeu5pIercYcRndFIpUOCBDyXBnF5DJV6nF9GWnV5PO7hFWviFCuwbT65MrL3O5ek6IARTedN3dQvbQZ+PqTwd144KI0jdbCf5TIt+KFQnE0xzt1zuEQAjDaY8sZAXTEKYC7/aHt2UNFcB2GrRPuUCIdON66YfPyqsGv+f4HL2D0E+ynMTfK592RzQ9HhXTY1/0zPPZZqNJG87kn
X-Exchange-RoutingPolicyChecked:
	YNg27ZRiCIbOct73Yg3RLzP7zxj5p6fwfFWDmSzdBhwas5LwJS2gfVoI9wXxvXOJ6RNaj0ib1DYE7l3qeBGY3rHPIuQukk1R0Bx78PfS6wXt4B1snYKlv7mhzZISIOoNLJPrPUBntpolG8aleZQvA1LoelOqdLzvz12bw8weL4qMAW/FC5Jru9xkcy4k2qo4dGwAY++0sHXX6dtHozmrYm4IqXdHeabXPFD6hi+pl2VgP9EwIO+Y2g6sK8KpGsbAiG4gAfYRm0WVPlYHD7oQ1+AmFCuQHoFZFkZskFYjlNA4Nw1i485TEUbN/mh1zZuiXJpQSrABTT17P+Sx8EA7kQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:24:34.1545
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fb44de8c-9d4a-4445-37ca-08df66f5f91e
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY8PEPF0000005E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR10MB6257
X-Authority-Analysis: v=2.4 cv=EpxHPicA c=1 sm=1 tr=0 ts=6b35d909 cx=c_pps
 a=fLgsFiGMcCN2bMhaTK1NuA==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=LpFRxLOGeocb48-0H0UA:9
X-Proofpoint-ORIG-GUID: vZN-TbjHAkIBSRlClDt8B2xmp_HuXU_m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX6KVkGEzKtwFF
 aEB/nAt5aTKm8S5qAAS5wRLbLxpn2lDWH/PmJ52zwmxcGxyM0sp1RvdBudDAHn5kThLQ4dmQpT7
 Fc3cHrAKE686+WbMQvK/oIxXI6IiV8g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX2dVJiag3Yk7G
 RKWZmWj5ywlnRa8Aj6i1qObsXrL0ofQScvOBMemgMeUkNfjn4ze1Q/U66n1l8Q4Yd1e02DLfCrM
 crfd2Nkobox4hbQI5pn3zFwisE505N64s13WspIB4IVlTnt3MQ4hQuVwinbOsxD6esj60u8DlCy
 7UcqixXGSZXvBaQ8cwAmJItBeK4Kzian+w/7WELlZsE4LoZzuj1oNp1SRQ2HSAKE+ZM5Y1MN2/v
 xwOvvglsStkXZiMksG41MWu7+Ts8xpAomDZKnJ18gvWTKH1BkAKsIIW1R6oUj3qmfpcIsWGxo4r
 ccFJOSKitWidCIZ7/HHfJTSgUcObaxcF2E5GrzvzFN+OsYwDByh1Hosat/1E1pACMiMOoy1l4Lm
 3ghfdkHX1B/jvvkjA54VibYVu+bWXCEPAx1KIaaTVzzr3r6LSSoDXoqHXxe9/OHY2A9at/Lahes
 9xE5SBXELbkjAuFPshg==
X-Proofpoint-GUID: vZN-TbjHAkIBSRlClDt8B2xmp_HuXU_m
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310017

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
              frequency achievable post controller configuration
 - Patch 2:   Add spi-phy-pattern-partition phandle for
              NOR flash PHY tuning pattern location
 - Patch 3:   Parse spi-max-post-config-frequency-hz in spi.c into
              spi_device.post_config_max_speed_hz (0 when not set,
              keeping existing DT compatible)
 - Patch 4:   Extend spi_mem_adjust_op_freq() to keep the post-config
              rate once tuning has succeeded (mem->tuned), capping all
              other ops to max_speed_hz
 - Patch 5:   Add execute_tuning callback to spi_controller_mem_ops and
              spi_mem_execute_tuning() wrapper in SPI-MEM core

Cadence QSPI Implementation (6-14):
 - Patch 6:   Reprogram per-device CS timing on any chip-select switch
 - Patch 7:   Move cqspi_readdata_capture() earlier (preparatory)
 - Patch 8:   Add DQS bit to cqspi_readdata_capture() (preparatory)
 - Patch 9:   Add PHY tuning support: DLL management, pattern
              verification (NOR via spi-phy-pattern-partition, NAND via
              write-to-cache), SDR 1D and DDR 2D search algorithms
 - Patch 10:  Skip DDR PHY tuning for 2-byte-address ops to work around
              K3 OSPI erratum i2383
 - Patch 11:  Refactor direct read path for PHY support (preparatory)
 - Patch 12:  Enable PHY for aligned direct DMA reads; all other ops
              run at the base rate
 - Patch 13:  Enable PHY for indirect writes of at least 1 KiB
 - Patch 14:  Reprogram the PHY DLL on runtime resume

MTD core (15-19):
 - Patch 15:  Extract spinand_select_op_variant() into a shared helper
              spinand_op_find_best_variant()
 - Patch 16:  Negotiate optimal controller operating point before dirmap
              creation, trying read variants in performance order
 - Patch 17:  Extract spi_nor_spimem_get_read_op() helper (preparatory)
 - Patch 18:  Run controller optimization in spi_nor_probe() before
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

Test log: https://gist.github.com/santhosh21/d0d999d11af3aa02ad3de3558a9d9e13
Repo: https://github.com/santhosh21/linux/commits/phy_tuning_v13/

Changes in v13:
 - Validate spi-max-post-config-frequency-hz after the controller's ->setup()
 - End PHY tuning on errors other than a pattern mismatch, and write
   PHY registers only while the controller is idle
 - Skip DDR PHY tuning when DQS is not wired
 - Set the clock once per op, after deciding PHY use, instead of
   reclocking afterwards
 - Track the DLL lock state per controller
 - SPI NAND: only try variants that gain from tuning, send WRITE ENABLE
   before tuning, and re-evaluate cont_read_possible
 - Fix other, smaller correctness issues raised by sashiko-bot
 - Collect tag from Krzysztof; drop tags from the runtime resume patch
 - Link to v12: https://lore.kernel.org/linux-spi/20261222203126.648930-1-s-k6@ti.com/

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
 drivers/mtd/nand/spi/core.c                   |  619 ++++-
 drivers/mtd/spi-nor/core.c                    |   98 +-
 drivers/mtd/spi-nor/otp.c                     |    5 +
 drivers/spi/spi-cadence-quadspi.c             | 2200 ++++++++++++++++-
 drivers/spi/spi-mem.c                         |  101 +-
 drivers/spi/spi.c                             |   17 +
 include/linux/mtd/spi-nor.h                   |    4 +
 include/linux/mtd/spinand.h                   |   14 +
 include/linux/spi/spi-mem.h                   |   21 +
 include/linux/spi/spi.h                       |    6 +
 12 files changed, 2963 insertions(+), 157 deletions(-)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.34.1
