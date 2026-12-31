Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691146;
	b=ah/4OsgywE3BpRYfHH8Ern3RPe5dT/7iNAaRGGDcILzFpY6Dfd/5jvCabWLdphMZQv3p
	 g6WtZrS2dTQTNy5VPZpoaw62gJ35sPPHVZKC2zvylaNcpM4fjaHLE8UKlImW/W7uFnLUE
	 nKsiBxIG0vnU7wy6i/9DKbCiaa0961b3tmomO8QETBV3gKOW8TM/Kh8cUSen8IQ2SP3nH
	 4J7gw1st1Co7lkvGxEWPUUrdZCzvA/fZd4RojqTlnVbMHooSR1g1NCjJXh7F/G3zzGLWq
	 tqf4X65wkaNXbOPIUnfR9/W7l9jLIy9uvuviCOpkNY9/E43bjrGxxm4HPAMZw6J1UrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691146;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+aZe2MUJEcUe5+BqVIMFtyLXdtWuP0apK4XMJCfIgTg=;
	b=vPDZZPclk0Pdb/1rma+Ig4cTiE8+w0lk6SzGw8aBKT5elRJc/sVE33YQTO7F04OsLWz0
	 NZRDnI8wzWTXaDgq+bEKY9A9cL22WoeBizF3qzP+Z/IXoA7EKOLIVyRvn8ksmQHA9+lud
	 C35g4SrA7FOviiVXuElgaEeqd36dBXcep8/0mOYc/b2lSNeBIpRN6jTSSfT+YCuKhSfJf
	 d8budUluvlwUdTbTIXetppx+0rLDuymBUx3mJ4asCiHJ3R/JKLM+fAdGsaO1NMCFd08St
	 0V12F2RLrm6HSjnNTS2mGypwd8qaP26gy9J0rX67kRJDKP7QbMuUKRdHk5QFypT3f7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Mizfdfp3;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=jkLnC4EB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A853606A686;
	Thu, 31 Dec 2026 04:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A853606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Mizfdfp3;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=jkLnC4EB
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUNpDI1686493;
	Wed, 30 Dec 2026 22:25:26 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=+aZe2MUJEcUe5+BqVIMFtyLXdtWuP0apK4XMJCfIg
	Tg=; b=Mizfdfp3J9ZpIxiFAcnLzjPEiza5vYyhRBTxjtHqt408rx6ajvpDHo8g3
	ule4z4hVAM6L7AfoFVuD3KSzpg8ICC3BkAN+REaCL2O+Y6peTknyNczxbiynprCG
	4/p1/4nXfr6I3Hrp/2VzGOseRkSkxulZAJR/1g2kjhvvWeJBEgAnFKucrrbCm9OS
	5CGXQCRV2tyhvVM3lr6GatHPwzf5TA7yrrpbrST5Yk3+ANOs8OHUniF8JySvj69W
	ppec6bUhj/oGCSCTALJY125MYTdcBuptWfkp7lSoIYUng0TabzHSix5inxlkdM2u
	tciGmQp/nVpIXELcr5vPoQstjleOA==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012018.outbound.protection.outlook.com [40.107.209.18])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jwc0bgvyw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:25:25 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lUpvUkuDKOLDSEMOx0AgjnjxebJ9Qa6Hd7uYg0VoFg+zoYN5wpUiB1UXvTZU+HkRIFvoMteAUhYVD8Ye3ERMqDB1c3A75L8uHIlaPOykL7aj87/LoeN2q2oxB9JhTCAWmEvfRPlmRpb2DXwjV2Cx+nVfFFT2MPfWuhXOhgIbQETJZagQy0f7dQK8nxyQ1C+jym/F1mTLJ1Vf2VJbODKe8axqotq9Zhcz3BNVvk3P8dV8wHmh3RTJL2ikPFbABKJUpoCkkRxlpcjDRajoQ69sq9GnX6o6oJh1NMMW3IuFgqby9p9u6PsJFkalWk9UZln1PDcl/T6xnqJlnzHjNwj9AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+aZe2MUJEcUe5+BqVIMFtyLXdtWuP0apK4XMJCfIgTg=;
 b=DRlPYv6yLM9G/+xQf/ksC6O3qDoWjol/ZA+QOKxCrC9XeHqj0I3P2Xis0DZIPcWTr5pTFL3/4T6yFxHNW4/js913uYUhbMjgbndBOq3tur8VB/jIsiIDmNaRT1YwLMBGtkvOfO8RKntevm8/8f2gOoS0G1phjTcxOCyLBB7n6b3X64sURnBDMCwnPBdn1T8FYqTnEX0STt1pp6VRgfMzyKQi/He7UIbmNMuxSTvb43h/M2XmZUEfWAUHJoTo9wZU89U68NPKEtC9DMwS4whgyqbW4bUspvE2D3JURbq0FaE+8JfE4G3jgILTEXSNZV9ZT2bolFVH1hNhXD05SbdKpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+aZe2MUJEcUe5+BqVIMFtyLXdtWuP0apK4XMJCfIgTg=;
 b=jkLnC4EBhzPgyw47RIofqGhUfeHU7jiOlKIiFlbqXpeD8XjUeacbB/Gx4ud+QXN9jLA14fPQ8lQGmbsSltdkhyWcBswu5LLvpy6DycM/zyyts/J2pkiZq3tspZyS0Y+baBYxX4CjvXeO4a7hrndxU7cqN+HsvdbVhgyQZQSxeWk=
Received: from CH2PR07CA0095.namprd07.prod.outlook.com (2603:10b6:610:20::40)
 by SA3PR10MB7023.namprd10.prod.outlook.com (2603:10b6:806:313::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 04:25:19 +0000
Received: from CH2PEPF000166BB.namprd04.prod.outlook.com
 (2603:10b6:610:20:cafe::2f) by CH2PR07CA0095.outlook.office365.com
 (2603:10b6:610:20::40) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 04:25:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CH2PEPF000166BB.mail.protection.outlook.com (10.167.252.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 04:25:19 +0000
Received: from DLEE201.ent.ti.com (157.170.170.76) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:25:09 -0600
Received: from DLEE209.ent.ti.com (157.170.170.98) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:25:09 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 22:25:09 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV4NnCZ3872643;
	Wed, 30 Dec 2026 22:25:03 -0600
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
Subject: [PATCH v13 12/19] spi: cadence-quadspi: enable PHY for direct reads
Date: Thu, 31 Dec 2026 09:53:37 +0530
Message-ID: <20261231042344.2052320-13-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BB:EE_|SA3PR10MB7023:EE_
X-MS-Office365-Filtering-Correlation-Id: a3caf1de-551f-4b81-263e-08df66f613fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|36860700016|23010399003|261223233116899003|82310400026|18002099003|22082099003|921020|261022115727099003|10067099003|261026140227099003|261022113327099003|261021135927099003|261021121427099003|261021123027099003|261026121527099003|261009223027099003|261026135527099003|261022105027099003|261022075727099003|261009221227099003|261028144727099003|261026130827099003|261021130227099003|261021133027099003|261102123227099003|6133799003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	c6c/PDXhV5Il9FjdGQbf2rmfAAtIBGCUnS2d6cHTgrP2Fe7ybMDtETqhj4zniVCu9inTEx9fE/bu20yjvdjPqtg+AC89ALIhGO4P7OcqpIYjMW1+tKjvqxUOYCNjxMQfgQ6OFWYZ4qfDbeZQGzNKWZ5EObgHGfMHvB4QdYY7g/VE/wj2YpZ+1n555iBq9thF00Eu74JLAwHKjOGL9SVwpIubeuzHrma2vVLEynWmXdFiF3CPaIxfVbMN8TpRw+aNZ7/vrDV8oXJWQvh5657STuZZFbwV/kUkHrmhFPWdfjuvsL442luURnzAWAJYQfl/B0QtcQJLjuoWOR/+QwFceJx8EtvufCzYW6hjAIso72xfmyTD9gacoP2dN45CSwVFX96CWIQtagvNnqQi+MA1ZmfmuW3+u3nHkKkHqf2w/Dmt+q59KrnwZB4t4YlKs3HVEkxsn0BlPePk1eo8shERUXjMnmFl0FmoKKKEBeAbA09sDx44UvTRWBJs5yArwN/fX0yJDFoafezIt9/B6S8vKFehf0rqi7Cv8i01OUDbFDJQt5CGprk2MlYrpX9rOHnJHOyRb5apSPz5nwY8D+9QnNvEmD8ETlLwPbM0mOiYJfKQNoksEvaVPl0G2F3PYKiyKXpmzaGYP4W63MUepXI9rwnA1rbsXbxogx+iKsgek1rd0ja3m9uvfZLYveksKyu1
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(36860700016)(23010399003)(261223233116899003)(82310400026)(18002099003)(22082099003)(921020)(261022115727099003)(10067099003)(261026140227099003)(261022113327099003)(261021135927099003)(261021121427099003)(261021123027099003)(261026121527099003)(261009223027099003)(261026135527099003)(261022105027099003)(261022075727099003)(261009221227099003)(261028144727099003)(261026130827099003)(261021130227099003)(261021133027099003)(261102123227099003)(6133799003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BqtiH/yhv5r0Vif9CgTHFrkiwrAHCp6AcMfmv/RVkVYG67Rib+XTZ8TiiypHdDyJt686p1rBWSY19Z/F2bMhK5Kt7jYYrm8cgZvtLb1AvhMnrTUZFP6zczbQW2UcXV0UTi7sED4dxcmn1+OoX950f+5H82Kw65jy/wfpR6j9rKLPvKElVJaBEdNtvDmac4dDR3rzNAIEZGz+8IL/KwKHgxACg9dn13XM2eIrAplW627z54vhjrVAmN9Pb5W4zd6hJaKsTwZijrG+SyE/v+yQFHot+66gCIUbB04uZo39fNaOYdN9rXsrMhGPmB8vgRpmSYfttkvNNXGIYNQQV32iTmewgovHoBBbP77tJw6Q4hZExZa3S/P+7oEAmWS7IEP8B9LvSxSzaHRiNagsYz6ioXKYkrzqLePdlCE8DtDHLC7vo42l+uYBS/RqcNiOawfx
X-Exchange-RoutingPolicyChecked:
	b4h5GUToV0rW74xUrY3VPsVbPcxi7i3f3ZTiqZXLijSq2ggY7iFqQ5+3UtBEiPQbYA6ChoQwdKj6weZcrKtE+U2NJ15H8OMNks7IqOyKHlitXhjA8Tb+V0Z7Sywys0hG9vrPYvCp1nygbYGxVHdGlZl+U4DnRsHK2kaEy2cWUUIOMg6QcWVnuGK7+tQWrpu8z4nj0geYkIQMu/rJVO5ls7+cQhwc0hONmK9DSU5+bVZrIZHvI3pkJeAJKTk9jcMrX6GC+Nh+gvlhM9OZM72Td5cy6lem3KrPtDA1WbapN/ON4649Ed+5gYuZqRb79kvd8ZRQHf7Y223+1lafGD+Uzw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:25:19.2281
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a3caf1de-551f-4b81-263e-08df66f613fd
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166BB.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR10MB7023
X-Proofpoint-GUID: XEzZfN3QjT7ziOwNicaBhE7Zz3iAbhJd
X-Proofpoint-ORIG-GUID: XEzZfN3QjT7ziOwNicaBhE7Zz3iAbhJd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX01nBu3QebpAb
 qhxcvcsxuym98lZOangUKv4ancmxX9k2Qj8Z30w5MK6FHpeVGzpDT2b7eCTgjwS/DuF+icFNSIq
 4VjgznhRBtsUNoAt1Vp0o4A7GzoUCqA=
X-Authority-Analysis: v=2.4 cv=ELKTQFZC c=1 sm=1 tr=0 ts=6b35d935 cx=c_pps
 a=Av3Y+FYNlx8hu8JbWhmVwg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=McspJk_RxfA-vbzYSOMA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfXxkVjnup4Mzbl
 AMVIcZBYPXGGccItqo70pkl8ck4C1tmZk2VPOUXKcvjZ4nNXwRnbTnQWwB4GTUyz3zct1e+3r8q
 EP21bCg6SYCOix7zfItNmHymZMkzZDVpMDLZ/eC/Fsvftptm8MhL036W/vO5CIvHf1Q1aMZ6MEs
 b+OmCeo8q8ilvIGB71Bexk+h0cIPfUFi/EKd03ohpRRQd8JZXdezgn7oqIvLm84aPucXKIDYzR4
 cEwIG8iAUlRYx77IZ9Cw4GzJBQ+kPW1G8GfD4bJRuLn511EMUVQCPmYFvIzN80UaBJi8U2qrw3C
 xbU8YIIgzcooIkhXHqSMj2vLdIHIsU1DvyNKDKFF/EZt6nIhKgtX4HsUEm6kDhq8cXyrV8qDZUd
 xudj++0xHzIQhsa8m5JxQD5CJBfIWKk5PuLJSbFy4Q2d0aYQGA34eWj2yv7P83sjOwWZLF//IEf
 cDgehnIgMxw610uB+fw==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 suspectscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310017

Add cqspi_tune_phy_read() to toggle PHY mode around a direct-mode DMA
read. On enable: configure read-capture for the tuned delay and the
capture edge used during calibration, assert PHY_EN and PHY_PIPELINE in
CONFIG, and reduce the dummy cycle count by one, since the PHY pipeline
adds one cycle of latency. The controller is confirmed idle before
CONFIG, READCAPTURE or RD_INSTR is touched in either direction --
including on disable, since the preceding read may still be draining.
If an idle wait times out, the untuned read configuration is still
restored so later ops don't inherit PHY state.

cqspi_mem_process() decides whether an op uses the tuned PHY before
setting the clock: the CS must be calibrated, the op must request the
post-config rate, and the read must be a direct-mode DMA transfer into a
buffer that passes virt_addr_valid(), with 16-byte aligned bounds of at
least CQSPI_PHY_MIN_DIRECT_READ_LEN bytes. Any other op at the
post-config rate -- including indirect reads and STIG ops, which have no
PHY handling -- runs at the base rate, since the controller cannot
sample correctly at that speed without PHY compensation. The clock is
therefore set once per op, before cqspi_read_setup(), whose read-back
of CQSPI_REG_SIZE orders it ahead of the DAC access.

The PHY DLL and CQSPI_REG_PHY_CONFIG are shared by all chip-selects.
Before a PHY op, the DLL is resynced with the CS's calibrated delays
unless it is already locked with them; the lock state is tracked once
per controller. A resync failure outside calibration disables the
tuned PHY for that CS and the op is served untuned.

Tuning is refused when the pattern read itself cannot use the PHY
path, since its untuned read would match at every calibration point;
a calibration read that cannot use the PHY is rejected with a warning.

Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi-cadence-quadspi.c | 218 ++++++++++++++++++++++++++++--
 1 file changed, 204 insertions(+), 14 deletions(-)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index 9a32384ffd88..787224d1ee88 100644
--- a/drivers/spi/spi-cadence-quadspi.c
+++ b/drivers/spi/spi-cadence-quadspi.c
@@ -6,6 +6,7 @@
 // Copyright Intel Corporation (C) 2019-2020. All rights reserved.
 // Copyright (C) 2020 Texas Instruments Incorporated - http://www.ti.com
 
+#include <linux/bitfield.h>
 #include <linux/clk.h>
 #include <linux/completion.h>
 #include <linux/delay.h>
@@ -134,6 +135,8 @@ struct cqspi_st {
 	bool			is_rzn1; /* Flag for Renesas RZ/N1 SoC */
 	bool			disable_stig_mode;
 	bool			phy_tuning_active;
+	bool			dll_locked;
+	u8			phy_saved_dummy;
 	refcount_t		refcount;
 	refcount_t		inflight_ops;
 
@@ -155,6 +158,8 @@ struct cqspi_driver_platdata {
 #define CQSPI_READ_TIMEOUT_MS			10
 #define CQSPI_BUSYWAIT_TIMEOUT_US		500
 #define CQSPI_DLL_TIMEOUT_US			300
+/* Minimum length of a direct read that may use the PHY */
+#define CQSPI_PHY_MIN_DIRECT_READ_LEN		32
 
 /* Runtime_pm autosuspend delay */
 #define CQSPI_AUTOSUSPEND_TIMEOUT		2000
@@ -1078,6 +1083,115 @@ static int cqspi_resync_dll(struct cqspi_st *cqspi, u8 rx_dll, u8 tx_dll)
 	reg |= CQSPI_REG_CONFIG_ENABLE_MASK;
 	writel(reg, reg_base + CQSPI_REG_CONFIG);
 
+	cqspi->dll_locked = !ret;
+
+	return ret;
+}
+
+static int cqspi_phy_reprogram_dll(struct cqspi_flash_pdata *f_pdata)
+{
+	struct cqspi_st *cqspi = f_pdata->cqspi;
+	void __iomem *reg_base = cqspi->iobase;
+	unsigned int reg;
+	int ret;
+
+	/* CQSPI_REG_PHY_CONFIG is global; resync if it doesn't match this CS. */
+	reg = readl(reg_base + CQSPI_REG_PHY_CONFIG);
+	if (cqspi->dll_locked &&
+	    ((reg >> CQSPI_REG_PHY_CONFIG_RX_DEL_LSB) &
+	     CQSPI_REG_PHY_CONFIG_RX_DEL_MASK) == f_pdata->phy_setting.rx &&
+	    ((reg >> CQSPI_REG_PHY_CONFIG_TX_DEL_LSB) &
+	     CQSPI_REG_PHY_CONFIG_TX_DEL_MASK) == f_pdata->phy_setting.tx)
+		return 0;
+
+	ret = cqspi_resync_dll(cqspi, f_pdata->phy_setting.rx,
+			       f_pdata->phy_setting.tx);
+	/* Calibration handles its own failures; otherwise stop using PHY */
+	if (ret && !cqspi->phy_tuning_active) {
+		dev_warn(&cqspi->pdev->dev,
+			 "PHY DLL resync failed: %d, disabling PHY\n", ret);
+		f_pdata->use_tuned_phy = false;
+	}
+
+	return ret;
+}
+
+static void cqspi_phy_restore_read_config(struct cqspi_flash_pdata *f_pdata)
+{
+	struct cqspi_st *cqspi = f_pdata->cqspi;
+	void __iomem *reg_base = cqspi->iobase;
+	unsigned int reg;
+
+	cqspi_readdata_capture(cqspi, !cqspi->rclk_en, false,
+			       f_pdata->read_delay);
+
+	reg = readl(reg_base + CQSPI_REG_READCAPTURE);
+	reg &= ~BIT(CQSPI_REG_READCAPTURE_EDGE_LSB);
+	writel(reg, reg_base + CQSPI_REG_READCAPTURE);
+
+	reg = readl(reg_base + CQSPI_REG_CONFIG);
+	reg &= ~(CQSPI_REG_CONFIG_PHY_EN | CQSPI_REG_CONFIG_PHY_PIPELINE);
+	writel(reg, reg_base + CQSPI_REG_CONFIG);
+
+	reg = readl(reg_base + CQSPI_REG_RD_INSTR);
+	reg &= ~(CQSPI_REG_RD_INSTR_DUMMY_MASK << CQSPI_REG_RD_INSTR_DUMMY_LSB);
+	reg |= FIELD_PREP(CQSPI_REG_RD_INSTR_DUMMY_MASK
+				  << CQSPI_REG_RD_INSTR_DUMMY_LSB,
+			  cqspi->phy_saved_dummy);
+	writel(reg, reg_base + CQSPI_REG_RD_INSTR);
+}
+
+static int cqspi_tune_phy_read(struct cqspi_flash_pdata *f_pdata, bool enable)
+{
+	struct cqspi_st *cqspi = f_pdata->cqspi;
+	void __iomem *reg_base = cqspi->iobase;
+	u32 reg;
+	u8 dummy;
+	int ret;
+
+	/* Wait for idle before touching CONFIG/READCAPTURE/RD_INSTR */
+	ret = cqspi_wait_idle(cqspi);
+
+	if (!enable) {
+		/* Restore even on timeout so untuned ops don't inherit PHY state */
+		cqspi_phy_restore_read_config(f_pdata);
+		return ret;
+	}
+
+	if (ret)
+		return ret;
+
+	cqspi_readdata_capture(cqspi, !f_pdata->use_dqs, f_pdata->use_dqs,
+			       f_pdata->phy_setting.read_delay);
+
+	/* Match the capture edge used during calibration */
+	reg = readl(reg_base + CQSPI_REG_READCAPTURE);
+	reg |= BIT(CQSPI_REG_READCAPTURE_EDGE_LSB);
+	writel(reg, reg_base + CQSPI_REG_READCAPTURE);
+
+	reg = readl(reg_base + CQSPI_REG_CONFIG);
+	reg |= CQSPI_REG_CONFIG_PHY_EN | CQSPI_REG_CONFIG_PHY_PIPELINE;
+	writel(reg, reg_base + CQSPI_REG_CONFIG);
+
+	/* PHY pipeline adds one cycle of latency; save count, then reduce it. */
+	reg = readl(reg_base + CQSPI_REG_RD_INSTR);
+	dummy = FIELD_GET(CQSPI_REG_RD_INSTR_DUMMY_MASK
+				  << CQSPI_REG_RD_INSTR_DUMMY_LSB,
+			  reg);
+	cqspi->phy_saved_dummy = dummy;
+	if (dummy)
+		dummy--;
+	reg &= ~(CQSPI_REG_RD_INSTR_DUMMY_MASK
+		 << CQSPI_REG_RD_INSTR_DUMMY_LSB);
+	reg |= FIELD_PREP(CQSPI_REG_RD_INSTR_DUMMY_MASK
+				  << CQSPI_REG_RD_INSTR_DUMMY_LSB,
+			  dummy);
+	writel(reg, reg_base + CQSPI_REG_RD_INSTR);
+
+	ret = cqspi_wait_idle(cqspi);
+	if (ret)
+		cqspi_phy_restore_read_config(f_pdata);
+
 	return ret;
 }
 
@@ -1507,6 +1621,14 @@ static void cqspi_configure(struct cqspi_flash_pdata *f_pdata,
 		cqspi_controller_enable(cqspi, 1);
 }
 
+static bool cqspi_use_tuned_phy(struct cqspi_flash_pdata *f_pdata,
+				const struct spi_mem_op *op,
+				u32 post_config_max_speed_hz)
+{
+	return f_pdata->use_tuned_phy &&
+	       op->max_freq == post_config_max_speed_hz;
+}
+
 static ssize_t cqspi_write(struct cqspi_flash_pdata *f_pdata,
 			   const struct spi_mem_op *op)
 {
@@ -1598,14 +1720,47 @@ static int cqspi_direct_read_dma(struct cqspi_flash_pdata *f_pdata, u_char *buf,
 	return ret;
 }
 
+static bool cqspi_use_direct_read(const struct cqspi_st *cqspi, loff_t from,
+				  size_t len)
+{
+	return (cqspi->use_direct_mode && ((from + len) <= cqspi->ahb_size)) ||
+	       (cqspi->ddata && cqspi->ddata->quirks & CQSPI_NO_INDIRECT_MODE);
+}
+
+/* PHY reads need a direct-mode DMA transfer with 16-byte aligned bounds */
+static bool cqspi_phy_read_possible(const struct cqspi_st *cqspi, loff_t from,
+				    size_t len)
+{
+	return cqspi_use_direct_read(cqspi, from, len) && cqspi->rx_chan &&
+	       len >= CQSPI_PHY_MIN_DIRECT_READ_LEN &&
+	       IS_ALIGNED(from, 16) && IS_ALIGNED(from + len, 16);
+}
+
+static int cqspi_direct_read_phy(struct cqspi_flash_pdata *f_pdata,
+				 u_char *buf, loff_t from, size_t len)
+{
+	int ret;
+
+	ret = cqspi_tune_phy_read(f_pdata, true);
+	if (ret)
+		return ret;
+
+	ret = cqspi_direct_read_dma(f_pdata, buf, from, len);
+
+	return cqspi_tune_phy_read(f_pdata, false) ?: ret;
+}
+
 static int cqspi_direct_read_execute(struct cqspi_flash_pdata *f_pdata,
-				     const struct spi_mem_op *op)
+				     const struct spi_mem_op *op, bool use_phy)
 {
 	struct cqspi_st *cqspi = f_pdata->cqspi;
 	loff_t from = op->addr.val;
 	size_t len = op->data.nbytes;
 	u_char *buf = op->data.buf.in;
 
+	if (use_phy)
+		return cqspi_direct_read_phy(f_pdata, buf, from, len);
+
 	if (!cqspi->rx_chan || !virt_addr_valid(buf)) {
 		memcpy_fromio(buf, cqspi->ahb_base + from, len);
 		return 0;
@@ -1615,7 +1770,7 @@ static int cqspi_direct_read_execute(struct cqspi_flash_pdata *f_pdata,
 }
 
 static ssize_t cqspi_read(struct cqspi_flash_pdata *f_pdata,
-			  const struct spi_mem_op *op)
+			  const struct spi_mem_op *op, bool use_phy)
 {
 	struct cqspi_st *cqspi = f_pdata->cqspi;
 	const struct cqspi_driver_platdata *ddata = cqspi->ddata;
@@ -1629,9 +1784,8 @@ static ssize_t cqspi_read(struct cqspi_flash_pdata *f_pdata,
 	if (ret)
 		return ret;
 
-	if ((cqspi->use_direct_mode && ((from + len) <= cqspi->ahb_size)) ||
-	    (cqspi->ddata && cqspi->ddata->quirks & CQSPI_NO_INDIRECT_MODE))
-		return cqspi_direct_read_execute(f_pdata, op);
+	if (cqspi_use_direct_read(cqspi, from, len))
+		return cqspi_direct_read_execute(f_pdata, op, use_phy);
 
 	if (cqspi->use_dma_read && ddata && ddata->indirect_read_dma &&
 	    virt_addr_valid(buf) && ((dma_align & CQSPI_DMA_UNALIGN) == 0))
@@ -1644,22 +1798,50 @@ static int cqspi_mem_process(struct spi_mem *mem, const struct spi_mem_op *op)
 {
 	struct cqspi_st *cqspi = spi_controller_get_devdata(mem->spi->controller);
 	struct cqspi_flash_pdata *f_pdata;
-
-	f_pdata = &cqspi->f_pdata[spi_get_chipselect(mem->spi, 0)];
-	cqspi_configure(f_pdata, op->max_freq);
-
-	if (op->data.dir == SPI_MEM_DATA_IN && op->data.buf.in) {
+	unsigned long sclk = op->max_freq;
+	bool is_read = op->data.dir == SPI_MEM_DATA_IN && op->data.buf.in;
 	/*
 	 * Performing reads in DAC mode forces to read minimum 4 bytes
 	 * which is unsupported on some flash devices during register
 	 * reads, prefer STIG mode for such small reads.
 	 */
-		if (!op->addr.nbytes ||
-		    (op->data.nbytes <= CQSPI_STIG_DATA_LEN_MAX &&
-		     !cqspi->disable_stig_mode))
+	bool use_stig = is_read &&
+			(!op->addr.nbytes ||
+			 (op->data.nbytes <= CQSPI_STIG_DATA_LEN_MAX &&
+			  !cqspi->disable_stig_mode));
+	bool use_phy = false;
+	int ret;
+
+	f_pdata = &cqspi->f_pdata[spi_get_chipselect(mem->spi, 0)];
+
+	if (is_read && !use_stig &&
+	    cqspi_use_tuned_phy(f_pdata, op, mem->spi->post_config_max_speed_hz))
+		use_phy = virt_addr_valid(op->data.buf.in) &&
+			  cqspi_phy_read_possible(cqspi, op->addr.val,
+						  op->data.nbytes);
+
+	if (WARN_ON_ONCE(cqspi->phy_tuning_active && !use_phy))
+		return -EINVAL;
+
+	if (use_phy) {
+		ret = cqspi_phy_reprogram_dll(f_pdata);
+		if (ret && f_pdata->use_tuned_phy)
+			return ret;
+		/* PHY disabled by a DLL lock failure; serve this op untuned */
+		use_phy = !ret;
+	}
+
+	/* Only PHY transfers may run at the post-config rate */
+	if (sclk == mem->spi->post_config_max_speed_hz && !use_phy)
+		sclk = mem->spi->max_speed_hz;
+
+	cqspi_configure(f_pdata, sclk);
+
+	if (is_read) {
+		if (use_stig)
 			return cqspi_command_read(f_pdata, op);
 
-		return cqspi_read(f_pdata, op);
+		return cqspi_read(f_pdata, op, use_phy);
 	}
 
 	if (!op->addr.nbytes || !op->data.buf.out)
@@ -1804,6 +1986,7 @@ static void cqspi_phy_set_dll_master(struct cqspi_st *cqspi)
 		CQSPI_REG_PHY_DLL_MASTER_CYCLE);
 
 	writel(reg, reg_base + CQSPI_REG_PHY_DLL_MASTER);
+	cqspi->dll_locked = false;
 }
 
 static int cqspi_phy_pre_config(struct cqspi_st *cqspi,
@@ -3231,6 +3414,13 @@ static int cqspi_am654_ospi_execute_tuning(struct spi_mem *mem,
 		f_pdata->phy_read_op.addr.val =
 			f_pdata->phy_pattern_partition_offset;
 
+	/* Otherwise pattern reads fall back to the base rate and always match */
+	if (!cqspi_phy_read_possible(cqspi, f_pdata->phy_read_op.addr.val,
+				     sizeof(phy_tuning_pattern))) {
+		dev_warn(dev, "pattern read cannot use PHY, skipping tuning\n");
+		return -EOPNOTSUPP;
+	}
+
 	f_pdata->phy_read_op.max_freq = mem->spi->max_speed_hz;
 
 	/* One DMA-safe buffer for every pattern read of this run */
-- 
2.34.1

