Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797971602;
	b=dSPxQ2z0QRF3P9U/hsSqHa603xo+ddt0I7BbnR/l+QSFQCS5EE/9NhuCB6zww1rwwyV/
	 sCpxEgwDHBK23POuXr+EIBxOKVMSypS8uZ0x+IczihdIGReD7K3u5VAB4Qni6DQP/SOcE
	 VJ3NVBLywhcisLnYufzS4fSPXo5us2guecH7U0OnyiUyW3psJdEZ2EkH+pcHxLUdRH0Py
	 adVXtu2Uq6e+eMbMaVozMJkYBD1Y071OodCPVPUeNXSJFxU80yb33KY8gNpLldO4QQ9C6
	 60gP2fsCy13EZkara8NdeBOqRfybmgiiBPPSD9Kuhmwf7DLbRu5GTxHz0SNDy6Qs7YA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971602;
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
	bh=qxsRyBZkZReJh0DEt9meOrsbk//ejvieY5mwNf5jC10=;
	b=vvlfsbDVD8/nWpROoMillWMjJgkhFi0jmXDIt7+YEV98RTmOiZwgA8KNu3K/UhjiSmwJ
	 vgmBnb/nw8mDr84fXlm3atir4dkudvxHeedMAXEkbHJb42kiEOfH9ap/0cm/h07XLE2NQ
	 G7Cr1SMy03sdlh8vVnX4fbNE5YMP7y2NXXh7vAvVesbzkrdRXhs2gJzp+yWBuuol6Zt+U
	 35zGY2uhkvReBz7bQbTx8G85l8CmpHcQhLRAEAN+bMAvGuGDHTjEuv3J/rfg5WmdHR1hl
	 GPCm00T6UmRQKGPz7tiMSNlGlIiOPm4RI0jO0OXfMUy8xc+Yh5vqeikG+a1EShXGcAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=K8ICpnXv;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="X/JfcFir";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A92606A337;
	Tue, 22 Dec 2026 20:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8A92606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=K8ICpnXv;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=X/JfcFir
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMJk6Sx4039900;
	Tue, 22 Dec 2026 14:33:04 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=qxsRyBZkZReJh0DEt9meOrsbk//ejvieY5mwNf5jC
	10=; b=K8ICpnXvf2NNuetw7JqEYqanb+A9UBMyGzwRKqwaeej2q4RxltOq/+ypT
	7zdW+jOt3YNgUX664DpWfAPZfZCejEv10xBZE6GLFxqNthCtJSW60sB9XvdVMWwv
	zVm755vzuAuJeZIOaNM+PTfAqh/tmKpbfclqI3pu7AtMmxkCvYLsDzqpDOKx0P/Q
	eHal31tDO0sEozvIJlQ0zf6ymOUs3nZ+jFlXaA1gqJAdGxJCGUZUedp+lHQNqwUH
	DatPd5SZ9eqH3hkqFjBEtIc38DX1viZa9dZvXB7Nm/sROuqF9nPTLrdSk+e6Saiq
	lfuWclVakP24dMqRgR1+97edUkpYw==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010066.outbound.protection.outlook.com [52.101.56.66])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqpmj38au-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:33:04 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DbxeBdAn+fqbDKowPQsCmNWDMLh1uOx/l4XraLf5HPJFbcGDH/loaE9paXN+wi/5U3ZYlC+p6VK0vqiFmfrKMNWTRfLW4Ga/Q8FEdvsIhEpnM07hMHMzcr3bWy5zN72FxIu4G+kkMYcNnZuF3gnTkj6Dm4yBKMxxteWj4Rg839TpYrY9y7qlZKUUy7HTn0zo0P+oYlhJ8vlUlpbrepMdtwdo/KljKFqJq0CsaFPorZjsOp6ohBWb71wYpmswjWrAtrO1TgdaheP03gpvvvPa6BGwJl3cjC1zuexHibdk/ocpsLxwS6Lsp8zMLMtB8k6gvvwYqcxyduZpJnf0CTOlaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qxsRyBZkZReJh0DEt9meOrsbk//ejvieY5mwNf5jC10=;
 b=dW01wAbvwYvYsrgKFpErfZSf8IM65AivMc+Gek5qAAMtxxD43jvJh2vQ3MpXe7rWQNCrvl0OA86bNoHij4mG2H1rScVokZi3GUxcBZ0/01IjiL9T75GJgzpdqIKA5DzNdE1l8SbLEL988jIYCFSosWCB8JN6D3iu2QK+sdWeka+8aie1WOJafEZNhwEvoaso/wPhDt1GkKv2eXHGKAV8XA/H1Fe9Z3YPKIoJm3krX34hIbd2CKTXHknhz+3jFOshuW/z9cLRQbXv95KJvFKQRybWbgiDwUuwzpx77kPoKaeslf6Oj7kR5GhdnVCD+yTrD5lCla3K3ugwW+6n2RqO3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qxsRyBZkZReJh0DEt9meOrsbk//ejvieY5mwNf5jC10=;
 b=X/JfcFir02bszF5QHXz4NVOaQfplPLwNvcoI4kS0WmS5d3MXILDEE5LEhmmV17XGbj17pIBcFtyFzPqQFXgDxFj9eOGh3HzQbpDu4uIL99zmijnme2w9JjapcV1glxUz+tFXMAAqdoyE4Qma1LOnqhctaBGP4ZZ7Cg+NadnmXJ0=
Received: from CH0PR03CA0337.namprd03.prod.outlook.com (2603:10b6:610:11a::27)
 by IA1PR10MB6050.namprd10.prod.outlook.com (2603:10b6:208:38a::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 20:33:00 +0000
Received: from CH2PEPF000166C1.namprd04.prod.outlook.com
 (2603:10b6:610:11a:cafe::82) by CH0PR03CA0337.outlook.office365.com
 (2603:10b6:610:11a::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 20:33:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CH2PEPF000166C1.mail.protection.outlook.com (10.167.252.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 20:32:59 +0000
Received: from DFLE202.ent.ti.com (10.64.6.60) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:32:05 -0600
Received: from DFLE204.ent.ti.com (10.64.6.62) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:32:05 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 14:32:05 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMKVXAC3774297;
	Tue, 22 Dec 2026 14:31:59 -0600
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
Subject: [PATCH v12 04/19] spi: spi-mem: teach spi_mem_adjust_op_freq() about post-config ops
Date: Wed, 23 Dec 2026 02:01:11 +0530
Message-ID: <20261222203126.648930-5-s-k6@ti.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C1:EE_|IA1PR10MB6050:EE_
X-MS-Office365-Filtering-Correlation-Id: 72e2e6d6-985c-479b-b21e-08df606ac499
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|82310400026|36860700016|7416014|10067099003|6133799003|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261009223027099003|261102130727099003|261022075727099003|921020|5023799004|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	kRYQJ0T7gGbF95cGO9QsLWqZFa+lXx2uVzlY6lOao7UCDc8+enr40tOUoDFr02MMA/oNKPqdSCH5UBePyfUnwW1Zer3I8jQo26sQi5M/vmp5OkqYcd8R7HIpRl0fyTz7+4DppvWnA2yyHia4E7+UqqXiWXDZvxywrL0y4IqhkeQfAT69SzLBsyY1JiqnGOo/YnW9zaTBP5DjmosuS4unLRINeWf0j49lZian/Yl7pbvppwPxx1FQ2iiQlrgc6Uxrv3dICRAvo1sB3gPsbljGMgwCHYFRM9EwElkRk5S8ucySONTsFH5hulox4DvczkQGHByS1dBoHh+bIUuE2hvXUxq8f+PLMSLtMuM0lxSm8XSPqrmJKtYW635SGUhfC/a3nMoSAxZMijGFYUTkEMl1FadtJDQTYr4y4ojnA7GTUtzA8cpyeZLb261J+tZXDQpoqQeaMYgij66ww/G46BUzhIQV5ddsZWvjdt0ZYvtkHssmciW8hdk5/nSQCWy6CioQJjGWp5mHYienPSHsxIXMi533YPgS14KCoK/k5p8esFXC1GeHbHrffgH2yCWkqMHpvsZ/Q32qzT5qNUg53OBHUxSudkLCR3clrNkhXYWQeuwXU4slVeToRdKj9FLgIGYilRtTE0/QNUzOhFZlo40/b+bA1B5W3t9z2M30Nv0G1priDOtVZam2ufIUQNxG4U/yG7ktipzvA6XJ1Jh+T9Ta0I66NgAC9Bnw+wqGecdignr/UyPVjfW0QkYI/YBcXtBD
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(82310400026)(36860700016)(7416014)(10067099003)(6133799003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(261102130727099003)(261022075727099003)(921020)(5023799004)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	c3StONy+KOdZL4T6CYJn3ln6fVIuSvgoQe4okwKWmWpNXiaEkPRQoZdQc8T7w5fQ5vxsXL1bhW9ZgzGD7V+yBmOzvNEN50hfJ/jgVSzYKzm8UUGRQozc8FSAdUmT5H4tUj6eNZIkVcegYkhJwtCX6CcjmXJiCEzCUQ0tbC2f4N87OXYSxSXfe7dJ07znAAPfhb32naGl2BveTpcQlqQR5sZT1jnBMGg2E7ADCl+3Koxzg+uZd6iiJIOszaHfCC4yDNSvLG946jnFQPkR2MQGNeLPQy5GNrB81gS/NSoG3PMyzgOrX1k/LzHEjHYD5R67hrlHnIQQU/Ct+5GugAPNDFfeqqRqwvz4fOYEW60R9pujmP8vVAqDh8mpdG2iReYMJBz35Fx1FmKM7+vdxtUnbgMp2uIuwGxyF8M0QfUPXL04SSf+LiOYMHe/iRXW1PFN
X-Exchange-RoutingPolicyChecked:
	OFagRGP3vB88NzJQ652GZ95ouzQFzTxzTkLydODVP+/1/j5xQjJ9nlmP7GbaaMT7W/55RCjaIhWJBx+J1vVyDh/i50L6zooKako5AfpQ4sZ+31BTxv0wU1pM+8evNBmXwQHz+4DmtuPPkTXM9CtHWld8vQetMGoLrvjKcadSi9A2FafNuWAH26Hm6+UaX8MyQgr9QDq83IBhbXtiFQkT1nvY8x6JVdqCkxT+ewSHo7hO4qFSljnUpm/IxWXJV4BJnE/CSaYehcbViVJ+Lhgyt32PXWa0VWlhOloOVtsLV1BrrgQ7fIo7zdGHXNuWeVClXMfjkBuGCbdC6SohAschbA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:32:59.0184
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 72e2e6d6-985c-479b-b21e-08df606ac499
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166C1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6050
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfXxf8IfEm47uKr
 8s6Q71qfaaj19uxEhZQ9gwNEPFvTyAfWBwMcq9bS1C23paDW3u2WrUg2amdh8hztANmGM/VZkRR
 gYB6/x/WFB0aP/rEwK46XUBXxRe/I2s7rRViZgDcy80d0O1/0MFuUkeA2yPptvLXq67CyQdNh2i
 wer8nrIwtk9taFuhCYzp/qvQG8tq7RUPDg473wQvdjw4kAtdwqKpRvM8ho2+3OHYr9+pB4seZMV
 dGLmkk4tcc7EVlT12XsCTxS80yLZOTRLAgLKEyvV69SE4Ik4lY1S1p2uTMdYP2roL7hDMNazK4m
 y4ivL/jd7+FoiMjxnKhqBhq2ENYGIK5GfcVfoOdiu7mfctbOnA0WGwBkNyAOJLIt7+N9MkZ3SyI
 EfBbgSOe7nrdCQCKuUX3+H70xhg4bChnUeYG+k2IGBVrer27YGPjot+GKPPZI3ypUTa7268oAbj
 yoTpGfOWxxZF3hKGqMQ==
X-Proofpoint-ORIG-GUID: ZNZWuRBLbfGTDblaVXMZ2sgYb8K4ARY8
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b2ade80 cx=c_pps
 a=gd7JxMPBqN93mtTmHvcGFw==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=T6kcBU4tVIdIvOwrOg4A:9
X-Proofpoint-GUID: ZNZWuRBLbfGTDblaVXMZ2sgYb8K4ARY8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX76gDZBsT92i+
 tU0vUX4MBRJHGk1h2YdCLcJN5eQVRmdQdX4yuMJ1hekcWd4NAZx2GLKYaFpoM9QiiW4ZNn9XOxi
 KOfhH3+2KUOTmPaW1+wadhY4kLoHoqc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 phishscore=0 suspectscore=0 malwarescore=0 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220065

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
index 0887bf89263d..a93214823c28 100644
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
@@ -666,9 +673,18 @@ EXPORT_SYMBOL_GPL(spi_mem_adjust_op_size);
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

