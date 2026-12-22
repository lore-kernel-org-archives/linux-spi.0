Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797971675;
	b=NHqwgIkXt85LA0QWXchC6j3Z4RHjRwTJSJAEwOOy2BXMESW6zjZmAVN/6KxioKa6z7PC
	 I+m9+fSZzezhkbQBuydY5Ul+W56v8g2DC9VTExCeVWXmPhjYtlQ+rvNDKZ3x2Q/qZGuJ5
	 GFUYN9ibwzwFaj2P2RF+Rl3q/91DuOFveVhAJZOd+5QxcR8WYZuxb0fq+hm7NZpPwEgqN
	 PpAjTWDhOcJ5YTtIGKV7KprmW3cD+ZJD85+kXP7DDKq+0NpN/A1WVwzn1Odcj7iBIXMLT
	 cgV5DzoonfO7VO0/4A3Xg0X5rXWtWk3txg+VhBi7X/qE338UPgdR6b4iABhDmknAp9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971675;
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
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZBq5bf+SZlkAdCdxI2nkndBxRIbFKq4i3iTgWBzb19w=;
	b=CtaDHrYCYMdiiTz3SRKzJMxArijtqUAO0Mx3a4p9gS343g2LoSAHtDp/TYZ+Gx8/QIut
	 eKRyFyb8xB5y5emh05gACxbL8O4z7U0ls96eT1zpGRxBscyeaNc9cFJGkQQxUWX7Jxg/l
	 4FlovkGFd+tOGF4Eh2gbsUKWYfSEcv1j7v7WuB3Du71k/39E+kvKJVCD631oBtrXR2hPo
	 d7/4JloA9RVs8WdRsH9bqwVhCMCDCCOb+gOXcHUd6tyJM0aMSU62wKPql0wpjaBn9nHYp
	 2JtBLz9DJWU0fsNnaXRtyjlh4jD5WyGh5O+WT0cUYlw86zWf+n5TW1LxfHDaQTTtO2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=kszA1A9S;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=m7uvvBkV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104AB606A692;
	Tue, 22 Dec 2026 20:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 104AB606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=kszA1A9S;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=m7uvvBkV
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMJk5Ap4039860;
	Tue, 22 Dec 2026 14:34:04 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=ZBq5bf+SZlkAdCdxI2nkndBxRIbFKq4i3iTgWBzb1
	9w=; b=kszA1A9SnXc44nlKT4NB96iUUV/8HZ6gUjtYw32Qeazy43gNzdzcwGSa5
	21u326J0jN414+ZuXnjGccRW3+HsUMx7lrELjFeQnt1dAdmIc+xqshVzC8EOu9YF
	Uu+A2dJf7+s9+tP7QiJPxO1WS1gSYW1v6VaHarczczr9gTYCB0EBMcFXFvzrERlU
	HaJ07G0aqDMFMhbuRMvDyQQ6kwZTcNsucUB5CpflGR6HNG1krehQRWQu6A3/bffJ
	uj1XGvhlDjp/Gar6Fn7NyBdFIP9kJfOZXEvPnDmJFtn12C55JCrChVXCPNW0nu9b
	Zx9mTl5DrDxKyBQvVW7Yc+wF6mb2w==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010068.outbound.protection.outlook.com [52.101.56.68])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqpmj38fj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:34:03 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EgDR6AE7v7CzFQvCKoxB8gJmRskGGs6hYDkggTvI10haWqO2+ZRu4NTBV9WgRum76jhr4hU0zOC/gTO9wfo9uctnil2rJREdT7EKVbjAHrC45d0YN5rsqj9hWWxLBkLbVrQumfDfwx9zNRIGISwxviHnQexB2CfyLYE/U8JBPZWLmXxlQCB1oRsqpjTnHUJoPGti9JfO6kbuqTSwH5cQODoCSSevBAHSrI4XdbH1FtvKhp4GrIzgTNa7FtJsSNmI/Ov31npaIidAPrDydSJPTv/3TwBRgL0ozoAX0V9ryOfvbptEXvbdkP7P1IhRl/DpP6wTQTXavhAyBhFKntE/Mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZBq5bf+SZlkAdCdxI2nkndBxRIbFKq4i3iTgWBzb19w=;
 b=LQpYGL/9XwcauDBH4Pv2gznOI7Ntx22fbhH4mMr7UGcrqnbEek26sb3zlLbL/ycT/oEFHHPXcZnoNLzM3rNf3wuOsSVhJRmz/x+kpNVDxQgEARzJVu5bOiafp8SpQq9k2J5jWSmjxmdTKetsrKvhS8qnX67uqyTS9nfbdId298MfHnH0Um6vntNCkAwjiyeKZaz3IjtluNhqUCYLeB6xyVsPllWkRQ11X+l714HVxge13rbOMrUwMJxX7RejpIwcfXWDHQ/HhpvgqBMt0gXKww86GxC26kAlL434cU3obJtcmV9RtfH6vUlwncG50VjID9f66Ma2y/Cfo9s00NwdJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZBq5bf+SZlkAdCdxI2nkndBxRIbFKq4i3iTgWBzb19w=;
 b=m7uvvBkVF/mFi3zq3H7t4EWZgucdHm5HPh9eK0fDeUgpZNeEUNdhESHEGnV9lMDpfdiyk76t45LKHRsZZTz0aoaGiKOULaIEiob5e7/Buk41FTZoVeNoQgJaan5VAqKzJFoodDvrkyl/OL10wSMl30l0oKX+/8oBstrT2HstJNE=
Received: from CH1PEPF0005C3A0.namprd02.prod.outlook.com
 (2603:10b6:61f:fc02::114) by DM4PR10MB6253.namprd10.prod.outlook.com
 (2603:10b6:8:b7::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Tue, 22 Dec
 2026 20:33:59 +0000
Received: from BN7PEPF000000AB.namprd05.prod.outlook.com
 (2603:10b6:40f:fc02::4ab) by CH1PEPF0005C3A0.outlook.office365.com
 (2603:10b6:61f:fc02::114) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 20:33:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BN7PEPF000000AB.mail.protection.outlook.com (10.167.245.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 20:33:57 +0000
Received: from DFLE206.ent.ti.com (10.64.6.64) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:33:03 -0600
Received: from DFLE207.ent.ti.com (10.64.6.65) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:33:02 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE207.ent.ti.com
 (10.64.6.65) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 14:33:02 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMKVXAL3774297;
	Tue, 22 Dec 2026 14:32:56 -0600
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
Subject: [PATCH v12 13/19] spi: cadence-quadspi: enable PHY for indirect writes
Date: Wed, 23 Dec 2026 02:01:20 +0530
Message-ID: <20261222203126.648930-14-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: BN7PEPF000000AB:EE_|DM4PR10MB6253:EE_
X-MS-Office365-Filtering-Correlation-Id: 642d754d-d9b3-4b51-ef59-08df606ae76c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|82310400026|23010399003|7416014|376014|56012099006|6133799003|921020|18002099003|22082099003|261009223027099003|261028144727099003|261021130227099003|261022075727099003|261022113327099003|261026121527099003|261022105027099003|261026135527099003|261021133027099003|261021135927099003|261021121427099003|261102123227099003|261009221227099003|261021123027099003|10067099003|261022115727099003|261026140227099003|261026130827099003;
X-Microsoft-Antispam-Message-Info:
	oUaPmonmMSE1uKoXSF9x8cRHnS8puH6fbqTEHYE5RgX1J6XPtLk8K3HkIk6ZxuvqJOHJ9LG/dP5mAawFh/i4ZwH0ehstFzEIK/CzGZW2Fev3m8OMVSV1I3pbzaCeWgi5hPnq1NJ/waDrU/OADVH3xtndq8rIHbkX7kYsSLMXXjXk2RkcI270FidbiL44A/uv+yXWy7tuPrB10Tc3WBC+9Q5Wl0P9ThEICj1K4lxwK2ON9vAPDytpfAZMFOeFBuPV68+0c5ZWReBqphNuSKHws5k5nyGbvc2ieR+Ad4D5PndO3ISYdjTunnopbQdKbQAYuYSq2mdthTlQ/PhtpFQ54ba46LubUsFmu+Z/WL5UIZN4+rz5dI3AgQ1FXCV1XfN7C3C6PdvTRSosFWkTrPzKWg5Ku6CxeYtGa0dcTuSJcWe6Ge4Ims0cvz+WgFu57zaDXTuJRenqHumVt/nnN9vemsQGtazN7QdK0suKjVQ5uwrKqgMpBSprT5WX3gdxuGC50GU1G4TCVHl/GbvgnZGgG3eqzTfLaRfoj3yiwrRXH/Q36YIUK91etpGbVpSey44zQJ35TtX2ah4f8tCy0eVAC9k+rxD0QJbD34UCEkefYPtb5QO2dTcHwqFDQ9QawkUatYtCZ4q+3eA84UVuqcJRFJhlbQ1INoccsRWXki/vYIKKekWtbYU+wxvOXlLOeUOsE2ZD0EhrZnTU9wB8lVtYm70trpR7ZtjHDIQzguSno6kUgoJpAJ/W+rc6cdViLs0p
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(82310400026)(23010399003)(7416014)(376014)(56012099006)(6133799003)(921020)(18002099003)(22082099003)(261009223027099003)(261028144727099003)(261021130227099003)(261022075727099003)(261022113327099003)(261026121527099003)(261022105027099003)(261026135527099003)(261021133027099003)(261021135927099003)(261021121427099003)(261102123227099003)(261009221227099003)(261021123027099003)(10067099003)(261022115727099003)(261026140227099003)(261026130827099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BJ30PziZIXA0ygtM4Z+4HiEpGQxzXiBAMeMhah2cBtkQQEU8RnpsHbgG06cJYWgPAwFgtu8wDlC+9RjuK+Za7S/BXju+qVVKg4YlalaBl+Qiq3cBuDmuJkbITFEr4P7DZoivBqk9Ssrv2aA3pOt6D9jI1VRhOpIoxRuQDySYNGC3nSgAhe+K1Yx0RArrq0mfvHknanUKY7hfFCeMOqdn0UFbeAI37VlvwRbJ4zife7wRaXmo5UnOuxfogxmHhsmyoYRur9P/2w53XSzWh4fyZw5NYno5prob4HCSUqqibiKOYZBtNcS5sHD8HAtojOIHZcI4pmhmZyIfRa1nYNaOg0IFhreALTFLUJMpfB4OvzplrE3imzMc2QVvMbTgnQHs8WyYyuUdkj2wOCDGjJ7V7qFoG7FrJyhTcDrdQXB9TAcRfZ+VaSXA6xsOpan5W7nU
X-Exchange-RoutingPolicyChecked:
	YY7XWz9CPfZbRLAuLwsNFtnhSuWjDuDmgCEXU99X+MtVt6ralRI2nzfGAIn8M8MwxN/kPgAJus8Chd7oCFKTXiURqrTUSdIGBqEk+EVQd2xBGotCMN9FLCeX8b0r567I8m728AcRw+qm77TrFSgG/AIdQSNPcVbiJpFZ4B11gUvDqsyQk7VzpJioGHsyH+QwqSlYeJ9u7C5LfeaOwcO/QShuIopDl23dGCDb66NQVbPZStXcTmhu1ZYKBIhzVz6pKOqT9ckgiMEfSqrclWYru0kPG694iO0okdjZfg2NewGvYFgkeujL6TqEu8fWpTiOwr9DqR6CtHwAHMzGOyj/Tw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:33:57.4243
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 642d754d-d9b3-4b51-ef59-08df606ae76c
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF000000AB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6253
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX1AnpKMJlR/an
 3By14dMqS8bvkEODUqSB5fYaMIt7aNWL8pwOL1IVV9CoKQiy0d/OfrkkrzbsiI9V7mRskBiuLwL
 azQwjOfD05cVzw5tS7ImwaLPKlUEeYDLsNgtQKlBn4b7p81lW2Rxgj5B+kf3s0xrMTwlngFFtpo
 qAg4FQS18p0nMKvfjN41kipfuhi3G1zS+1Jr48ODNT4soHOjFAAtxLBtjOyihoDWWsScr1LX80M
 URkqBScmhFWVXkMsDnUO0cRLPIlWNziHy1+c5/JuxAq0J+Xgq+pvbze9elLuZyhfZI1V5eZhkk4
 nyAf/u1b6V7sXODs3B3hU/l0n2bgSM31wf74pbfL/ERurx2vAvQL15SJeBoEQ0CNDLCrwwHQO3W
 /NjFp+0Hw9JARR0YGhE0oi27rCgds8KOLH0C0z/Lkg/rX7uCHOCsDAa4mavItRq3lT/rq3BfyWU
 bDy82WjULc5hp9vA7og==
X-Proofpoint-ORIG-GUID: 9-KAv1ytUP6G7WDKnhMoZrRVoUa8_9sB
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b2adebb cx=c_pps
 a=26exYMEZoLJjBWxBNK6Yow==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=UUjIoRWXUrWmiH3HIOEA:9
X-Proofpoint-GUID: 9-KAv1ytUP6G7WDKnhMoZrRVoUa8_9sB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX194DP/Voj1q3
 RFFpptrlzrl5IVT798j3y6m642hyVO0nQnQOAXwpUrhv+YiUCl6JBswVFlSnT+FIqJ1imj63B7Z
 falY0d9BFbZFEmQVkTUYRusKss+EnXE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 phishscore=0 suspectscore=0 malwarescore=0 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220065

Enable PHY for indirect writes of at least CQSPI_PHY_MIN_INDIRECT_WRITE_LEN
bytes. Add cqspi_tune_phy_write() to toggle PHY mode around the write,
mirroring cqspi_tune_phy_read() but leaving PHY_PIPELINE clear -- that
bit only affects read data capture and must not be set during writes.

PHY is used only when cqspi_use_tuned_phy() confirms the op in hand is
running at the calibrated post-config rate, the same check already
used on the read side. In practice only SPI NAND passes a write op to
execute_tuning, and its write dirmaps get the tuned rate from that op;
NOR flash writes are unaffected.

On disable, cqspi_tune_phy_write() waits for the controller to go idle
before clearing PHY_EN, as on the read side, and clears it even when
the wait times out. In the error path the indirect write is cancelled
first, so that this wait does not time out while the controller is
still waiting for AHB data.

A write that cannot use the PHY is dropped to the base rate, as on the
read side, and is retried untuned if a DLL lock failure disables PHY
before any data is sent. Writes without an address or data buffer are
classed as STIG so they also run at the base rate.

Thread max_speed_hz and post_config_max_speed_hz from
cqspi_mem_process() into cqspi_write() for these checks.

Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi-cadence-quadspi.c | 98 +++++++++++++++++++++++++++----
 1 file changed, 86 insertions(+), 12 deletions(-)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index 3befc0ff7576..7c4309554e93 100644
--- a/drivers/spi/spi-cadence-quadspi.c
+++ b/drivers/spi/spi-cadence-quadspi.c
@@ -28,6 +28,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
 #include <linux/sched.h>
+#include <linux/sizes.h>
 #include <linux/spi/spi.h>
 #include <linux/spi/spi-mem.h>
 #include <linux/timer.h>
@@ -160,6 +161,8 @@ struct cqspi_driver_platdata {
 #define CQSPI_DLL_TIMEOUT_US			300
 /* Minimum length of a direct read that may use the PHY */
 #define CQSPI_PHY_MIN_DIRECT_READ_LEN		17
+/* Minimum indirect write length to amortize PHY enable/disable overhead */
+#define CQSPI_PHY_MIN_INDIRECT_WRITE_LEN	SZ_1K
 
 /* Runtime_pm autosuspend delay */
 #define CQSPI_AUTOSUSPEND_TIMEOUT		2000
@@ -1200,6 +1203,38 @@ static int cqspi_tune_phy_read(struct cqspi_flash_pdata *f_pdata, bool enable)
 	return ret;
 }
 
+static int cqspi_tune_phy_write(struct cqspi_flash_pdata *f_pdata, bool enable)
+{
+	struct cqspi_st *cqspi = f_pdata->cqspi;
+	void __iomem *reg_base = cqspi->iobase;
+	unsigned int reg;
+	int ret;
+
+	if (!enable) {
+		ret = cqspi_wait_idle(cqspi);
+		reg = readl(reg_base + CQSPI_REG_CONFIG);
+		reg &= ~(CQSPI_REG_CONFIG_PHY_EN | CQSPI_REG_CONFIG_PHY_PIPELINE);
+		writel(reg, reg_base + CQSPI_REG_CONFIG);
+		return ret;
+	}
+
+	ret = cqspi_wait_idle(cqspi);
+	if (ret)
+		return ret;
+
+	ret = cqspi_phy_reprogram_dll(f_pdata);
+	if (ret)
+		return ret;
+
+	/* PHY_PIPELINE is for read capture; must not be set during writes. */
+	reg = readl(reg_base + CQSPI_REG_CONFIG);
+	reg |= CQSPI_REG_CONFIG_PHY_EN;
+	reg &= ~CQSPI_REG_CONFIG_PHY_PIPELINE;
+	writel(reg, reg_base + CQSPI_REG_CONFIG);
+
+	return 0;
+}
+
 static int cqspi_versal_indirect_read_dma(struct cqspi_flash_pdata *f_pdata,
 					  u_char *rxbuf, loff_t from_addr,
 					  size_t n_rx)
@@ -1391,7 +1426,7 @@ static int cqspi_write_setup(struct cqspi_flash_pdata *f_pdata,
 
 static int cqspi_indirect_write_execute(struct cqspi_flash_pdata *f_pdata,
 					loff_t to_addr, const u8 *txbuf,
-					const size_t n_tx)
+					const size_t n_tx, bool use_phy)
 {
 	struct cqspi_st *cqspi = f_pdata->cqspi;
 	struct device *dev = &cqspi->pdev->dev;
@@ -1403,6 +1438,12 @@ static int cqspi_indirect_write_execute(struct cqspi_flash_pdata *f_pdata,
 	if (!refcount_read(&cqspi->refcount))
 		return -ENODEV;
 
+	if (use_phy) {
+		ret = cqspi_tune_phy_write(f_pdata, true);
+		if (ret)
+			return ret;
+	}
+
 	writel(to_addr, reg_base + CQSPI_REG_INDIRECTWRSTARTADDR);
 	writel(remaining, reg_base + CQSPI_REG_INDIRECTWRBYTES);
 
@@ -1479,6 +1520,9 @@ static int cqspi_indirect_write_execute(struct cqspi_flash_pdata *f_pdata,
 	/* Clear indirect completion status */
 	writel(CQSPI_REG_INDIRECTWR_DONE_MASK, reg_base + CQSPI_REG_INDIRECTWR);
 
+	if (use_phy)
+		return cqspi_tune_phy_write(f_pdata, false);
+
 	cqspi_wait_idle(cqspi);
 
 	return 0;
@@ -1487,9 +1531,17 @@ static int cqspi_indirect_write_execute(struct cqspi_flash_pdata *f_pdata,
 	/* Disable interrupt. */
 	writel(0, reg_base + CQSPI_REG_IRQMASK);
 
-	/* Cancel the indirect write */
+	/*
+	 * Cancel the indirect write before disabling PHY so that
+	 * cqspi_wait_idle() inside cqspi_tune_phy_write() does not time out
+	 * while the controller is still waiting for AHB data.
+	 */
 	writel(CQSPI_REG_INDIRECTWR_CANCEL_MASK,
 	       reg_base + CQSPI_REG_INDIRECTWR);
+
+	if (use_phy)
+		cqspi_tune_phy_write(f_pdata, false);
+
 	return ret;
 }
 
@@ -1637,12 +1689,15 @@ static bool cqspi_use_tuned_phy(struct cqspi_flash_pdata *f_pdata,
 }
 
 static ssize_t cqspi_write(struct cqspi_flash_pdata *f_pdata,
-			   const struct spi_mem_op *op)
+			   const struct spi_mem_op *op,
+			   unsigned long max_speed_hz,
+			   u32 post_config_max_speed_hz)
 {
 	struct cqspi_st *cqspi = f_pdata->cqspi;
 	loff_t to = op->addr.val;
 	size_t len = op->data.nbytes;
 	const u_char *buf = op->data.buf.out;
+	bool direct, use_phy;
 	int ret;
 
 	ret = cqspi_write_setup(f_pdata, op);
@@ -1657,14 +1712,30 @@ static ssize_t cqspi_write(struct cqspi_flash_pdata *f_pdata,
 	 * mode. So, we can not use direct mode when in DTR mode for writing
 	 * data.
 	 */
-	if ((!op->cmd.dtr && cqspi->use_direct_mode &&
-	     cqspi->use_direct_mode_wr && ((to + len) <= cqspi->ahb_size)) ||
-	    (cqspi->ddata && cqspi->ddata->quirks & CQSPI_NO_INDIRECT_MODE)) {
+	direct = (!op->cmd.dtr && cqspi->use_direct_mode &&
+		  cqspi->use_direct_mode_wr && ((to + len) <= cqspi->ahb_size)) ||
+		 (cqspi->ddata && cqspi->ddata->quirks & CQSPI_NO_INDIRECT_MODE);
+	use_phy = !direct && len >= CQSPI_PHY_MIN_INDIRECT_WRITE_LEN &&
+		  cqspi_use_tuned_phy(f_pdata, op, post_config_max_speed_hz);
+
+	/* Only PHY writes may run at the tuned rate */
+	if (!use_phy && op->max_freq == post_config_max_speed_hz &&
+	    cqspi->sclk != max_speed_hz)
+		cqspi_configure(f_pdata, max_speed_hz);
+
+	if (direct) {
 		memcpy_toio(cqspi->ahb_base + to, buf, len);
 		return cqspi_wait_idle(cqspi);
 	}
 
-	return cqspi_indirect_write_execute(f_pdata, to, buf, len);
+	ret = cqspi_indirect_write_execute(f_pdata, to, buf, len, use_phy);
+	/* PHY disabled by a DLL lock failure before any data went out */
+	if (ret && use_phy && !f_pdata->use_tuned_phy) {
+		cqspi_configure(f_pdata, max_speed_hz);
+		ret = cqspi_indirect_write_execute(f_pdata, to, buf, len, false);
+	}
+
+	return ret;
 }
 
 static void cqspi_rx_dma_callback(void *param)
@@ -1848,12 +1919,14 @@ static int cqspi_mem_process(struct spi_mem *mem, const struct spi_mem_op *op)
 	/*
 	 * Performing reads in DAC mode forces to read minimum 4 bytes
 	 * which is unsupported on some flash devices during register
-	 * reads, prefer STIG mode for such small reads.
+	 * reads, prefer STIG mode for such small reads. Writes without an
+	 * address or data buffer always use STIG.
 	 */
-	bool use_stig = is_read &&
+	bool use_stig = is_read ?
 			(!op->addr.nbytes ||
 			 (op->data.nbytes <= CQSPI_STIG_DATA_LEN_MAX &&
-			  !cqspi->disable_stig_mode));
+			  !cqspi->disable_stig_mode)) :
+			(!op->addr.nbytes || !op->data.buf.out);
 
 	f_pdata = &cqspi->f_pdata[spi_get_chipselect(mem->spi, 0)];
 
@@ -1872,10 +1945,11 @@ static int cqspi_mem_process(struct spi_mem *mem, const struct spi_mem_op *op)
 				  mem->spi->post_config_max_speed_hz);
 	}
 
-	if (!op->addr.nbytes || !op->data.buf.out)
+	if (use_stig)
 		return cqspi_command_write(f_pdata, op);
 
-	return cqspi_write(f_pdata, op);
+	return cqspi_write(f_pdata, op, mem->spi->max_speed_hz,
+			   mem->spi->post_config_max_speed_hz);
 }
 
 static int cqspi_exec_mem_op(struct spi_mem *mem, const struct spi_mem_op *op)
-- 
2.34.1

