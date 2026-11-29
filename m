Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795985453;
	b=DFkGqddE1AukxK3/VW8hnno006rG5/NzY3Zxf82g3IPiOfhaAuV+znYnaMq60RYWj30J
	 lG/otMcZvhkp6nSeTjv2lzMNh/eSKy3S5q9XP2Iusa4Y6qEnafXZ73Gt9mNPJAekvbEMT
	 dDaY4vNSHSa3qRULB1g1sEDRlubtxRT3At0j+HY9MMu3iE7g+fEGjOGGjypSe3wGIPz+e
	 ObQUY+1JmC9yFz+IHjdnYIE6CdSIm0XqplBa8toGN++VGBEWP3PfafOwiuzVVZYtFHRj8
	 73g0hj2k1VcSduN+JBhAj9M4n9bZIP+yf+DvqV64pJg5uzDKc56o1zslwp+o+bLDHGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Reason:X-Proofpoint-Spam-Details;
	bh=YwYFm6I3U0AL5s32lCsK7dsOvEmHwkZTH01eW4HejEE=;
	b=SJiuV6Yn2AR4Y/hZJbXuWi9ax4H4KI8WmBHjAGezHphJJWh90M6pIM9LPwK91fvN0B+X
	 gNHKSv+KnZgFosIk3Gg3cUeqI+WhGaPPEogGXnOFIcqVI/gVsOl30H2e4UelsKjkeDmuL
	 bTozLhL1h2OT/hV+OrrAOEYkohItZmoUM3poCzIYjRupH9by5+ZThV/7PdsVwvAx3xGqE
	 OnLE/mxpEOZrLAffCZ7nteFF55q9kV64ox7kXv7/eTopnh7R+efVBgc+NkwTWcPxjL630
	 /0xCd7Q4ugmP5stiYPPJxBRLSZNh5V6NIKzjy7KSFrwokYgiTIg13oX3QjYFigPyoBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=juniper.net;
	spf=pass smtp.mailfrom=juniper.net;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=NsCWxbFb;
	dkim=pass header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=pAj0OjpF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F6E7606A325;
	Sun, 29 Nov 2026 20:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F6E7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=juniper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=juniper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=jnprhpepp0429 header.b=NsCWxbFb;
	dkim=pass (2048-bit key, unprotected) header.d=juniper.net header.i=@juniper.net header.a=rsa-sha256 header.s=selector2 header.b=pAj0OjpF
Received: from pps.filterd (m0134421.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATKOSJA1549628;
	Sun, 29 Nov 2026 20:50:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=jnprhpepp0429; bh=YwYFm6I3U0AL5s32lC
	sK7dsOvEmHwkZTH01eW4HejEE=; b=NsCWxbFb8Es/jVMkpibPARZdqqMDf3Rk4D
	AVUGTPaG5E8mjQ0MbQJt4gO5nBKOa+aYfQY59YGuUER6kMkHzGUJ9zXeXDHK3qTO
	pImZATVzKogLL1HxxkXcgnLOYDjdQHtl7ilb2ILsPuYxsPT0rP7iB35EwW6Le1KA
	QXNuzmwvRd7k5stt2wfOokYF+sGf4v2wJqaDMqljScYfF8uybmhh1jNl+0fp37jS
	OPPq+yasZZ4R1XMqPpcgIznbqW5Q3ejC8Ijkpy7Co/hR2e+o4lX7vAy4ufeqize0
	SkNVG79+9fcIh7PqZey/oRa8fjiUCb6zO9xg1dyDIS6KLBgCWTxg==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012044.outbound.protection.outlook.com [52.101.53.44])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4j8cnx5r8k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 20:50:31 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yfwddrXTydrEoPt0vOWacKiE6dFf1IhQtb2gvvDiA/he9YGOK2/x0RqrrzuhLZeebP3raDX7eW6y+snzZ43ePqly91gvZxyaZXBwzm9z5JC5xz4WeKqo25FyAYiHLJbp27oc2Kejd8OBdCqPk4zYDbKwtqtT8kSIgMg8DGbjy4OtsayTS3FBVBnPNshupJ86u8JpqmtBfzeH0cWFoZfZKDmJPTjh8oFPWj/GtkDgab0W5OslPX5xYft2W1tCD+S5a2c9toSH9UVTIokkhgRnRw4kjkSn6gwuiMj7ln2TCMRXoyjk+lACjCTxJu+SoJzcmEbB1eYVNAS9POPyC2W1kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=YwYFm6I3U0AL5s32lCsK7dsOvEmHwkZTH01eW4HejEE=;
 b=NL5l0scQzoqGoKPCpdYWH+UNaW6jSFn+NATgSCQuQm3LI6EnUUiKps0Hr5UUqTL8wbaC9eiqzRlbXjcp67fWIPVAISz+YL0itIWGw0lgtklMWBGz0ymgKTCzUg9rFstnZ9kWiPkzMgEpB1lEQblxeuiRWlWJ73LgyAQHyxhtMHvvn21QStg4mOZBXZa+q1MVD65yOUC88o4Ow5+yrtHYteD1dFtZ1vDPNrSsvpxkzMGgeSb1CfkNCrEsG8Q+rbhyeVA5qHWiZrPFu+k/9cJ1OT7q29ZfEFLiZ2L1VTF/euc3QUjyiA8gd3UaHMcLpHmxBLq19EfJVaXudVI6VsxxtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 66.129.239.19) smtp.rcpttodomain=kernel.org smtp.mailfrom=juniper.net;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=juniper.net; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=juniper.net;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YwYFm6I3U0AL5s32lCsK7dsOvEmHwkZTH01eW4HejEE=;
 b=pAj0OjpF+jf044ifGxY8GWQwaX0YLc56tu+V7ODbAGGW9510DNpaOUCQNOw4l26GvxbgdSXoXRfXiOYcw+srWXoVIdiOzw3VxCrsQ8jGIeoJ6tXcJ4fk1PXS3kCQqYMAFUSqUEUx8trvFWo0yOhxIWwvKsgbK8DfaVfy88Mr6flyETLAA1ofKEQKspWFiKOn5k/oTpdUPyP8hBU1FKJ2UnKsy1t1XvSQi1dRRlTlC5clKEI7S+KoQtaemAiaGX7PVJlK1KKHRlOBi9WR7GolIfmfwtjjHp3x5pTx2LltQRygjw/v2xpUYaKAL3DAqH4dGjSD2c0dGtu0Tbkv8K8iYA==
Received: from DS7P220CA0023.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:223::15) by
 DS6PR05MB571440.namprd05.prod.outlook.com (2603:10b6:8:52b::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Sun, 29 Nov 2026 20:50:29 +0000
Received: from DS4PEPF000001C2.namprd21.prod.outlook.com
 (2603:10b6:8:223:cafe::6a) by DS7P220CA0023.outlook.office365.com
 (2603:10b6:8:223::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 20:50:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 66.129.239.19) smtp.mailfrom=juniper.net; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=juniper.net;
Received-SPF: Fail (protection.outlook.com: domain of juniper.net does not
 designate 66.129.239.19 as permitted sender) receiver=protection.outlook.com;
 client-ip=66.129.239.19; helo=juniper.net;
Received: from juniper.net (66.129.239.19) by
 DS4PEPF000001C2.mail.protection.outlook.com (10.167.23.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Sun, 29 Nov 2026 20:50:29 +0000
Received: from p-exchbe-eqx-03.jnpr.net (10.104.9.86) by
 p-exchfe-eqx-04.jnpr.net (10.104.9.52) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Sun, 29 Nov 2026 12:50:28 -0800
Received: from p-exchbe-eqx-04.jnpr.net (10.104.9.87) by
 p-exchbe-eqx-03.jnpr.net (10.104.9.86) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37; Sun, 29 Nov 2026 12:50:27 -0800
Received: from JNPR-MAC-9VDX3G.juniper.net (10.104.20.6) by
 p-exchbe-eqx-04.jnpr.net (10.104.9.87) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.37 via Frontend Transport; Sun, 29 Nov 2026 12:50:27 -0800
From: Debjit Ghosh <dghosh@juniper.net>
To: <broonie@kernel.org>, <robh@kernel.org>, <saravanak@kernel.org>
CC: <linux-spi@vger.kernel.org>, <devicetree@vger.kernel.org>,
        Debjit Ghosh
	<debjit.ghosh@hpe.com>
Subject: [PATCH v2] spi: serialize OF notifier device removal with controller removal
Date: Sun, 29 Nov 2026 12:50:08 -0800
Message-ID: <20261129205008.25212-1-dghosh@juniper.net>
X-Mailer: git-send-email 2.50.1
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C2:EE_|DS6PR05MB571440:EE_
X-MS-Office365-Filtering-Correlation-Id: 0316e766-d3ec-416b-ad76-08df4e5a673b
X-LD-Processed: bea78b3c-4cdb-4130-854a-1d193232e5f4,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009220027099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|18002099003|13003099007|260925021911599003|260925022911599003|260925021311599003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261021123027099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	9zwJd+HW5Unku5+rtliiwWiLWbYbzyiXHIlAvSvjRDcRNY96N8uzxBUhGYbvk+eK486ShiCfMlA4u5bGnhVgtXxVKZ40/hKjWyn6mkHvBQxPoWBQa7beuPbE1F4VABMnwCPT2xTfYKoAPm7JjqUikVTz3jTJeqG9CetSLYzC91rVgHADCR7fVn/wghsQc4p2JYHK/xhZ+cAN+kzanE6jFW75sCuJKGbqcR/Jg+dL5m4FG5lIbTg95yYNqkOrKOlCb9SZXhMKG/4lb00owwAFf/mi7HpT9ZtjPZwT6HVDJMz6m9g5tYVaZuRIoSwY8WgZLxW0zASzaVASbKWXOFN5op/9nj0aUqFpEzOEaXhpld2d78jbrO+BU/wLd8kecvZCM1xAf9TjzQQzQXZqBHDaFB7oQGyKeoIqdko4ES2+pID11Ml/X/Y/z8uU9iWD+/gMSjvFz6IPB9vPdGcgTgSsuwi1sww0eFv+M6NjICwgGZn3B5U0efQIAYPE/BfZfjhX1xXKOe0v+2a9yip4WE1rDRlMWYYyRMPBbptJ+oDZVyEpfyssClIy1V0ZIb0jHdsgTO1rwXls661Xx1xTyMle0FzFsEUka7T7WRW9NWKcBXiIw6kLm0n93t+c2yDhyd6ZYsHWIxeygekGFGDIHZBfMw==
X-Forefront-Antispam-Report:
	CIP:66.129.239.19;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:juniper.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009220027099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(18002099003)(13003099007)(260925021911599003)(260925022911599003)(260925021311599003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261021123027099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8qCEo8bGJzKZ3cn9K+9rfb+1tyJ1ogsE8X4NQIKbG8ZAYaGCFPoBoiZrKwNYIQ0bJ6miJCvjUvdJ556c34nSVNLok8R8bET6yQFbt8UxSdLb4RKc4PNfdUjEUEW3NhGfk2qteDU0xG8X+oFvJbAd3DI2t72CjfxPee+CqUbVECqMWkwOJX/lBa8rnEil6fqG3F8TKPL0bzSCQn2P/gfnCJEnNcHXMkofsRJXK0aRg65C0d7bK4SNjcQspaKsu0CzfjCOBTBihlkYmMos8YyxCDczzsU1SCQMLGfhnDAvgTHsdgZT4uKjOEtmr/KjsV5p1iu7DcyYNWFAmzpAlE2UYC320UnYX0xn6hU7fiNzUMdIQ/KpK6cKnSC5HHuW8zwzuCtlv4C6L9sSJkVkEb2OVUtnd5wQSP/Mvc1BKBk9PbCYP5OWvPYLak8Y+Fg7JQzs
X-Exchange-RoutingPolicyChecked:
	eN99d0d2UsCeBceljCIjjCvJBBLLH9SuzuV4ugXs6arTJbeLzLhAoAVzd7lvjj/H/FSvbVE29IvvXs96jKzTwaXd4cWxzfGoilzI41lNr5Ms3D5hAIq5PtUWvUbpy11mLZenOGrKhTFuUfCWpcPdPceCpWuSKPW2p4fk0m3H5DQX2agiezUcmlXK4y4Cxc8iYXCduZ5RZxxRyd7wm4PkOdFR49D3lt+sEC9ywx1nVtaw7K2MyriQxfpHf9DkDO9L2DPjaRXKBzcTJZ/03+LG7Pvil16qS3Bzr8kOzBrHumyGZTeqgIwGK3Gpf/cbpHFmCHnyNekgJ2Sn96kCIGSF7A==
X-OriginatorOrg: juniper.net
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 20:50:29.5008
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0316e766-d3ec-416b-ad76-08df4e5a673b
X-MS-Exchange-CrossTenant-Id: bea78b3c-4cdb-4130-854a-1d193232e5f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bea78b3c-4cdb-4130-854a-1d193232e5f4;Ip=[66.129.239.19];Helo=[juniper.net]
X-MS-Exchange-CrossTenant-AuthSource:
	DS4PEPF000001C2.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR05MB571440
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: B6-DsoEmVKBdr1QhzCYSvnqzCj5P32Zz
X-Proofpoint-GUID: qfts6dK4SPKmST8pQ7oq32SiOqze6jQr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA4MyBTYWx0ZWRfX5/2/3H6gb9YF
 5OvOoIoHTO8QV4BrqYGx4M4NyU1juEo9KzxDoLBY+a49spaQdXZJ+rjWaDBObcG4ONBLJPNs8Fq
 0Y0nJVLjMVIkKR7U1OBEAZF7llMD7Jo=
X-Authority-Analysis: v=2.4 cv=auInmiZV c=1 sm=1 tr=0 ts=6b0c9018 cx=c_pps
 a=j0PM1b0aAxJgDjDzr34Dzg==:117 a=SKdRtqzh2DBFgDMvUaaGnA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10
 a=rhJc5-LppCAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=ay80y3fxfMS_JZZz1qJy:22 a=VwQbUJbxAAAA:8 a=OUXY8nFuAAAA:8 a=MvuuwTCpAAAA:8
 a=slO2D1IezfRlRNY35JYA:9 a=cAcMbU7R10T-QSRYIcO_:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA4MyBTYWx0ZWRfX6o9TEe8pD+Bh
 L3q0mP1r0dMEalhieoBKz4fd/qk1zrGugNgq5okUSkvfDqGa7b8yaT/M8lidlnhYxs6QID9SFEB
 bjIetBAFCY3cntcdmHeoEfRHuk6w0aH0PCpPX1rjkGwsJDTw6Bzg4tepECeOT6DcszbkrEWga5b
 rbpORqk91capqmZPbG8uZ9ieeTsWfOFy5CKfItyZc3bKrnXOfbfgSDZ+8jykfvdqR0HmdUqcDEj
 uoTG0MMbHXTudD3CncGyDbTqqtd4Y2Wu1/64Chu1zFM2JkIWb6FrHy9G/FnVQYoZNIg8/Sb3y1R
 EgULFrmQQzl19A7UqxFubWrPGH6ECQRoZCGU3nOwoQQEuEKX0MAAgl+sRbsKw2kZolbO8xAJJb1
 AeepUV+/nz/ihc6c9VmFT8hlyQzYHQCCRUMtLbtgi+Sl5nXs3a/XkyG+aeF8iiwP3Rv1T8S+7Xm
 yvpxdTYUjmrfB8Hb8tA==
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Reason: orgsafe
X-Proofpoint-Spam-Details: rule=outbound_safe policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 impostorscore=0 adultscore=0 suspectscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=orgsafe scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290083

From: Debjit Ghosh <debjit.ghosh@hpe.com>

The OF reconfig notifier and spi_unregister_controller() can both
unregister the same SPI device concurrently. However,
spi_unregister_controller() unregisters children holding ctlr->add_lock,
but of_spi_notify() does not. So both contexts, sometimes executing
concurrently, would call device_del() on the same device potentially
corrupting the controller's child klist.

  Oops: general protection fault, probably for non-canonical
	address 0xdead0000000000f8
  CPU: 13 UID: 0 PID: 173 Comm: irq/38-pciehp
  RIP: 0010:klist_next+0x6e/0x140
   device_for_each_child+0x5d/0xb0
   spi_unregister_controller+0x3a/0x140
   ...
   mfd_remove_devices+0x36/0x50
   pci_device_remove+0x3d/0xb0
   ...
   pciehp_ist+0x13c/0x180

while an overlay unload mechanism was concurrently removing the same
device through of_overlay_remove() -> of_spi_notify().

Serialize the notifier's removal path with the controller's child
unregistration using ctlr->add_lock, and recheck OF_POPULATED under the
lock before calling spi_unregister_device().

Fixes: ce79d54ae447 ("spi/of: Add OF notifier handler")
Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
---
Changes since v1:
- resolve the controller from device node's parent (as done in ADD case)
  instead of resolving through spi device and take add_lock prior to
  checking OF_POPULATED or looking up the device. So now the notifier
  waits out a concurrent controller teardown before returing NOTIFY_OK
  to OF subsystem.
  https://lore.kernel.org/all/20261128024830.57367-1-dghosh@juniper.net/
- add fixes trailer.

 drivers/spi/spi.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
index a6a9aaa47fde..b54bd3a86426 100644
--- a/drivers/spi/spi.c
+++ b/drivers/spi/spi.c
@@ -5311,20 +5311,37 @@ static int of_spi_notify(struct notifier_block *nb, unsigned long action,
 		break;
 
 	case OF_RECONFIG_CHANGE_REMOVE:
+		ctlr = of_find_spi_controller_by_node(rd->dn->parent);
+		if (ctlr == NULL)
+			return NOTIFY_OK;	/* Not for us */
+
+		/*
+		 * Serialize against spi_unregister_controller. The device
+		 * can be unregistered concurrently by its controller being
+		 * torn down (e.g. on surprise hot removal of the underlying
+		 * bus hosting the controller).
+		 */
+		if (IS_ENABLED(CONFIG_SPI_DYNAMIC))
+			mutex_lock(&ctlr->add_lock);
+
 		/* Already depopulated? */
 		if (!of_node_check_flag(rd->dn, OF_POPULATED))
-			return NOTIFY_OK;
+			goto notify_ok;
 
 		/* Find our device by node */
 		spi = of_find_spi_device_by_node(rd->dn);
 		if (spi == NULL)
-			return NOTIFY_OK;	/* No? not meant for us */
+			goto notify_ok;		/* No? not meant for us */
 
 		/* Unregister takes one ref away */
 		spi_unregister_device(spi);
 
 		/* And put the reference of the find */
 		put_device(&spi->dev);
+notify_ok:
+		if (IS_ENABLED(CONFIG_SPI_DYNAMIC))
+			mutex_unlock(&ctlr->add_lock);
+		put_device(&ctlr->dev);
 		break;
 	}
 
-- 
2.25.1

