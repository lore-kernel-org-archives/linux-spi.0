Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797971673;
	b=KC3qV/+Qyb9pKIx8ujBjWq/iQx+WIMZKuoMvWps9umNJngtmSoQMBcirUQ0aRZv/OSpK
	 CbrH6YIN0gtlIKm7Rbr/gdh5cRTaPNvoDu5Pace9VOj0Uy0R4WSEsMTC9R7BAFX//31LK
	 Qak6qhJeXkRWsuqsFAQ56SBhl784ceaLxnKyMRYbKzS5Eu95v1d84pNTweltDDCfEnSuq
	 nLuxHoiIlmqHjFBfmcP63UjAAWfzAecfGh+UKTEXs0jg0KrsbOhX8TTimOnOH9OyeFJoQ
	 6N/g/1F0BSs6WPOfzU5HNiAvGVgtbVkTWshcQXjK4qHeHz2FizT+1VlCbiPu8pqCmtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971673;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ck8voQtTJBfdP+CL0Zr2QfGWfzSE25nT9RY0ZVArjgM=;
	b=q0MadCv8GTlDhpcOJhnJrgHIfbAaqU1siOJlwUFhFMlQaIehaQjmp2u6CkHohqOVObyR
	 7pkQI6xwT/GGIoc10OlGB7sZbPf7v95Mv2ge/JHM8LjTJXca3fAK0hybG1L3oOom75n6u
	 CdUigFVarNlHRu2GntdLXax6/wj2JywPWQfDlEQZv0F6wy+e1bBFSijsg7GJUCztBYCxP
	 NBawIeRZbsgEVHSKQc5dAouPor9amPe2JpM+2mzd1zTchD8dGZahNES8C2CDhdtzlnD9v
	 GF4c5WTkADZmCl2SNUJW7sFrf88m/2ZeArU8NIti+e9MS+1TNSpIFNhe94mJ2sW1X+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=DG75c9lk;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=KWDBYkEq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 523B7606A689;
	Tue, 22 Dec 2026 20:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 523B7606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=DG75c9lk;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=KWDBYkEq
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BMJnLmT240773;
	Tue, 22 Dec 2026 14:34:01 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=Ck8voQtTJBfdP+CL0Zr2QfGWfzSE25nT9RY0ZVArj
	gM=; b=DG75c9lk5n7HdVMsp7BkQJkbWWUqdVurMUxcxUCYrklbPVNpyd5cMX7ly
	LD05cDnN4S3PiOD5OcBrkeGV4dIAJxqfAaV0/SylthyU7SO6f/QNymthB0DG3HVW
	w6zx9Gp2avlPIZSNw4GmXYt408/FJb0nT7H6ce30gtF2cdO35+Nej8DPXSePuDHx
	VfoYywzh+hqnsU0fYCRiA6vf0vkIcm9dExWBFfM4do78xdBPJY4l10JyquQ9S8JX
	+1bUAd4QqWa8kIFQY4pnC68zS7w/Dwbvp/CjbiWSZ1vvnCnc36cXHjnpfvTZPlTS
	kbNvEqOwvo0k/6vWflHHzqZp0+JiA==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012003.outbound.protection.outlook.com [52.101.48.3])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jqmvjur7c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:34:01 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QyicijdOlseH4jYeIgpNTv2VakhsZvXlqUnoQOJtqVls65y76A7oNwUJMilXZFiSdzwbEJs9f4/dCdzsKIdoNNWNS9gWksHp0yMf9xOYHaXtavTtdlv5QDiWxZZOSVvZIdLCYuIiKI1Q8sPqkE9Jon0WYhtRyGnjdvnH4zyAzPeF2mK9nbYugat17o1pJXYfiyXCa1F59/08BEGboqqHtz0KSMXzjNBnhO5mSiidPeRdvT+6FiQ9PwAxBFGGOwv3mSZ0IStFYDcdNYvjpeqyuoaXIuX0+YFUfqZ50sGZuRpe5P414ZyikwoBQnGR9OXXk8Vq987lDWPLAxO4i3QHOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ck8voQtTJBfdP+CL0Zr2QfGWfzSE25nT9RY0ZVArjgM=;
 b=cIZ8CIBpUlHo5MDrRakh3OrRbxhM0DOcjRwETaD7/ZGrdypb28p9gt7C8Y16HDHoWh4gkzE+JuTyg5BJjkM68O6K/XrCqYka+QnVFKqOAaXtXcjNSgk8uPNQd01IhwsxArq/IWMA+p9IfF3QUAfLJ1wMELI6t6AXLXfCJTnNRtrzOJQybcz/lGqZwYNWYC6Zn6az+9nwH8itjuKKSehsZsJsbY66fBC0ZiLPgL0zKJ+jZTLt13cYiMvafGtUqcHoThBKUDFTxhVYC6KaJlJgnfgVS4Fcu3noyUZJBW5P+HPPcTYCAVsS8N4NXkwExRLrHSQAhNoVp4y44k1y17Vftg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ck8voQtTJBfdP+CL0Zr2QfGWfzSE25nT9RY0ZVArjgM=;
 b=KWDBYkEqf8V9sqazd5nnq1nWuyViy6UMR7IqAQYSHtpf7xf874dZlvo2+Wmelbe478GYqFsIdsB6D/e4LQDJHPI5p7WnOWBs9p0TgfHsERCfSxgCoRml3lnSLb0KHiMJPEP68/kbTm5b846w/0sIUKGQ+S0Rm1tY7YSBY9Orcqw=
Received: from CY5PR18CA0056.namprd18.prod.outlook.com (2603:10b6:930:13::23)
 by SABPR10MB997893.namprd10.prod.outlook.com (2603:10b6:806:4ee::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 22 Dec
 2026 20:34:00 +0000
Received: from CY5PEPF00000E7B.namprd02.prod.outlook.com
 (2603:10b6:930:13:cafe::2) by CY5PR18CA0056.outlook.office365.com
 (2603:10b6:930:13::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 20:33:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CY5PEPF00000E7B.mail.protection.outlook.com (10.167.247.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 20:33:59 +0000
Received: from DLEE206.ent.ti.com (157.170.170.90) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:33:40 -0600
Received: from DLEE207.ent.ti.com (157.170.170.95) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:33:40 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 14:33:40 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMKVXAR3774297;
	Tue, 22 Dec 2026 14:33:34 -0600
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
Subject: [PATCH v12 19/19] mtd: spi-nor: reset max_read_op frequency for security register reads
Date: Wed, 23 Dec 2026 02:01:26 +0530
Message-ID: <20261222203126.648930-20-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E7B:EE_|SABPR10MB997893:EE_
X-MS-Office365-Filtering-Correlation-Id: b25a251d-174f-4aa5-7c58-08df606ae8bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|7416014|376014|1800799024|36860700016|23010399003|22082099003|18002099003|921020|10067099003|261021121427099003|261009223027099003|261102123227099003|261022075727099003|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	lXZqGEWkyjrWL+9mynpDn1aD/R+Hd/SkxDAIA8YeV855/cOnqUeDNRbTh9UNVKqfvBindgx0I+nb2Y2wlFuYCTZncrY64iwkwFxleuLnN3XZrnuiHsvd3QBoWp3H71Fb89ChOeCtOWXy7MR88jzuRdvOAtPfceGpIkZeAQlXXUXue3/3t7gnWf1UkpKjCtrek83fvn1DTq+3f53bOE6IuW2/fQNtbZ3GA96jOlEso6QUwOu4ArpldlvYXp01gYFdRaMEvTO03zxZMqCaj/RDk4CxsgpZP6fUod0yzJT6r8UkV0vZ7Bz2D/hje5gT2oFQG8dsQ0k2tfJLQT/d6+LmjCbb7SDw59pGr2gkasTPd0eshOKnRogy7ii4Batkff9yWT89J+EY2ZqQbA3x39Y4SKukfjSdyxQcgBQgqba7P6lMm46ZQZPgxY466ZwEXJyK1YwYsbcqcLpaSyAVn/GWJdQ2T97y/oUOrTRtZN982z7f/2D0xY3i6P1aTKZ6S5zvuxcU19xH35tdtW8TtQzV+ottL+Bt29ZAXg7b4fHcxVrbdLnyUneIUYOcC01lYL3WMVjLn37E7fFpZcf34G4LslteiNlLcgxiE1jBxfPz1+1a3mEBWU6VY8HSz/1pj0H7r6xpLQ3b2vAKJUF0VqgJzlq64vSAum9oKyKzDDa9ZhrYOREL2cwHmZXfuFTuGW8Bf+qktirVsLiqV9vY+eUNAw0gg8WBkCiCCAuBLQKljx8jcEeTruAjCXIxjKrPtPcM
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(376014)(1800799024)(36860700016)(23010399003)(22082099003)(18002099003)(921020)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022075727099003)(56012099006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	pV7/aSw1ni576OEQGAWvfh24Jo5Jz+neyFE5mNLzTzSTIb5PWjOwWb3O+yi5PXycH+4m5GvQpHfUMHqJiZ0IwCBxlhhRskOGzswQid6mLUeaeOOE06SyNgMP/237RhCdPUlDGf0rhDZ9c/k5gjXW3eKPLhjdE1xF5DwVbIhdTAQt4SxX2Vo4MA0F9OWs0/+J8IpTMdC/qwmcjCRRPEMl8uzwfw10tIhiEOIJMgvYBu+EDdXu8OM1L9vkqLizm8LZnyl6q9cQD0mm0LAAyo6NZVs1P1RDUg0ztiwDb25pBMBRK9itSFXg2yc/saGCSY6e/aVRF60IagWWZnsLmtfiV5pN/6o9r69jqAg8YctcDe/BY+AkSSmE2RAo9yMbXZ/yWxLxG+/lQPxJLkIVwJCcBvEnzT1aTV6mBEtts2FZp1SwYEBupVCCVC3KUhrW5oga
X-Exchange-RoutingPolicyChecked:
	n+RXmiGQOWcoaJufC3ZzpMVcAFL2eAVdLUmi8W1vtdXn2B0ogQmUp5/ZiHkVDj2XAMiDrBzqVijiMBH/NgyVVDSciX0kzQhlX7n3Ddj4gnWMQR6oWHubPHf97hHXmSCJ7LtomievsxjA5gIcfuod3iG6E1LJZ+dYc+zwdKAtB5uqrT9xj7jtVke9+Wl9KPpy3gFhrsAuYu2EWO3k6e8if0tDvIe7FRPUP8Wu6ujumFyvnTf/tJJ0YFQ5ifLyaKJ8bwumtQFu8rW/IycRhSOn6mIS6eB7dBxz3myLTgy6KsZZoURSpqoFF9N1uAoYTqj23rXOVbDS+fWdj86VZvZI3Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:33:59.6487
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b25a251d-174f-4aa5-7c58-08df606ae8bc
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E7B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SABPR10MB997893
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfXyKvzLdC5DCuU
 soExL1mVQGQbS3seF2WlmKu4JiZfRkvB2M/y4E1Kt/+bmaeU9DCTYWYZ7yFzHJO2DtbRUR/w1IU
 8Eoe7kdzqHo+Q1nDr/E4HwbRfJybGKI=
X-Authority-Analysis: v=2.4 cv=YLIKWhGx c=1 sm=1 tr=0 ts=6b2adeb9 cx=c_pps
 a=O5ql0vl6PVxeYGQXc+vjrA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=zd2uoN0lAAAA:8 a=sozttTNsAAAA:8
 a=zbY-nAGMrzgfMW5Tx7cA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfXy8yuuxwyAVsH
 pfrL/49YGbAZXbHcCLr1kCtim+ZfP1Effg8n5bigyX9ZPszMcIEQewTctD6vMpN2r8E15KMRsfE
 7FpbeTWn32fH/UxvFZRvLvIwXS0ST4NvEgwRvsHKcrDTGJIh5aBO5fnhyqXMD+5OsfG5URiuItJ
 wTVieKjPDxA1hGz55BlnBu1KlLQtvw3GJqCz0lNp+Sb+P03APiFVyfWI0xr5X5fsr9OmjDLJCLG
 iGesgt4Cbs3llkGRKh871IlKUmzR2otAAFFn//8H7ZbMF1kKdDzxkwJI17VIa0M5FQ8aYv3F4Bp
 T81SQ0IGN1Ac0SnkzwHEyoqUWe8IJxdVmwpwkdppJPZ5Tk2Nf4ey4ztZ4L0zIFONfDPK6MS0kG/
 vw61ixSdTDnzx1Pw7cG2x7EH10Ys35N99HfDyUBsWrx7RBsP3r/zy8PsCLuwv9gt5lsStM9UWTT
 nSY4fgQD+XY59++IYcg==
X-Proofpoint-ORIG-GUID: n9kpDZQpc3TCaSisLzJUisUEMRBSSoVy
X-Proofpoint-GUID: n9kpDZQpc3TCaSisLzJUisUEMRBSSoVy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 bulkscore=0
 suspectscore=0 malwarescore=0 priorityscore=1501 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220065

spi_nor_otp_read_secr() temporarily overrides read_opcode, read_dummy,
and read_proto to issue the RSECR command in 1-1-1 mode, then restores
them afterwards. spi_nor_spimem_get_read_op() already refuses to
propagate the PHY-calibrated frequency onto an op whose opcode, dummy
count or protocol shape differs from the tuned one, which covers this
case: the RSECR opcode never matches the tuned read opcode.

Reset max_read_op.max_freq around this call anyway, following the same
save/override/restore pattern already used for the other overridden
fields in this function. This keeps the security-register path's
safety self-evident at the call site, independent of the shape check
in spi_nor_spimem_get_read_op(), and keeps it correct even if that
check is later changed.

Tested-by: Srikanth Boyapally <srikanth.boyapally@amd.com>
Tested-by: Moteen Shah <m-shah@ti.com>
Reviewed-by: Moteen Shah <m-shah@ti.com>
Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/mtd/spi-nor/otp.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/mtd/spi-nor/otp.c b/drivers/mtd/spi-nor/otp.c
index bb9a801b3ceb..9a25953f5ea0 100644
--- a/drivers/mtd/spi-nor/otp.c
+++ b/drivers/mtd/spi-nor/otp.c
@@ -39,6 +39,7 @@ int spi_nor_otp_read_secr(struct spi_nor *nor, loff_t addr, size_t len, u8 *buf)
 	u8 addr_nbytes, read_opcode, read_dummy;
 	struct spi_mem_dirmap_desc *rdesc;
 	enum spi_nor_protocol read_proto;
+	unsigned int max_read_op_freq;
 	int ret;
 
 	read_opcode = nor->read_opcode;
@@ -46,11 +47,14 @@ int spi_nor_otp_read_secr(struct spi_nor *nor, loff_t addr, size_t len, u8 *buf)
 	read_dummy = nor->read_dummy;
 	read_proto = nor->read_proto;
 	rdesc = nor->dirmap.rdesc;
+	max_read_op_freq = nor->max_read_op.max_freq;
 
 	nor->read_opcode = SPINOR_OP_RSECR;
 	nor->read_dummy = 8;
 	nor->read_proto = SNOR_PROTO_1_1_1;
 	nor->dirmap.rdesc = NULL;
+	/* Security register uses an untuned 1-1-1 protocol; force base rate. */
+	nor->max_read_op.max_freq = 0;
 
 	ret = spi_nor_read_data(nor, addr, len, buf);
 
@@ -59,6 +63,7 @@ int spi_nor_otp_read_secr(struct spi_nor *nor, loff_t addr, size_t len, u8 *buf)
 	nor->read_dummy = read_dummy;
 	nor->read_proto = read_proto;
 	nor->dirmap.rdesc = rdesc;
+	nor->max_read_op.max_freq = max_read_op_freq;
 
 	return ret;
 }
-- 
2.34.1

