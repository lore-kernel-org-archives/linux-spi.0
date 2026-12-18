Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.129
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797560863;
	b=IQ11Mq1dQAeEWK/VrE4+LRtCquyV8mG5QaUlPR5OrpZWDY1ZTCjcCgsxe4TgzpNZmSfC
	 xQkX5dSIx3Euv6fmQpEINCXkCX0MJ4TwpJWqy3gxMAa0/KMpCsUTFgo0iKNHCyzeaMiIZ
	 WHcx8MnuxO71lyiSEhyaoPM5bDE34njOW7lFJRohCSeTetGC/kw3av/6Nw1kwCfqHEoX/
	 eS93O1sx7YG13yZiqh74SeXYU1c4WGTRUxG7eYt2LY6yOkadsqVMyJlZbh3mYNQdDHS4I
	 MKP0Tv5MKzm69WukWtoF8pG8/ESP597h9RL3K5rOCcAEbkvW60EhgvwQZCHIAS2zL8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560863;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cybz/sGLPLz05tiH9Aa7o0nJDpZcB2MfiiGj/8mWlBE=;
	b=gUBaF4nQKc/sig6VCB0MQe9WtwFK0yD4u7Y0m2cfsKbeeiOKolU/PPS3yGyDQcaFXUUL
	 EYmpP+yQHyZoDLnOwgyk04KyRdf5r3H2L4YSZJdBeIkl5jtTIZRcNA8pFmp0YqiNHApEd
	 GRgiS6nH9iyxr7hHV2d4CLpDOdQdgOkG+IqTk5B14WBk8xwJ01nqb4wkeoqmdcoTkBDqC
	 c9XMehWoixs5lHDazLPlcR7wJJBs89498kwREncWziMhhe6GUCX9Q2Kq88YfSL/WMeZ5H
	 O925gXnFf3lgoMDGdYs8E++KlN7BGhqm9HK8Kg8Dcm1IQGx9DZrRCZbCXgvFw5iRaaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.129
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2129.outbound.protection.partner.outlook.cn [139.219.17.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E32C606A31D;
	Fri, 18 Dec 2026 02:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E32C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=jPGW5xmo10q2nWDEmevp8QcKelMP79nVP1oGoa8pfL+GrwQpiZ1YVacu9A7meSRolvKLW6kvvQKyhhW6UHsUka/aBQlFwqzntr5kkcOZbAI0oHPIzMr5pjY1+Gjmy7nrm5javHGnmzziarQTXit8YkLIhXOnBn/U0azZ0GzBqZUBvt+r4Whw1VXELPHjtMNWlLrLsM4Kx39BxU8x1xXXQRhajqOybdeNRndr45xREMJquyZZFyfh9SJqKY7qievTls//abL0I9aburlJzEHahPUTD2zSglB/V1NGhkGBtP3Osni85+xBoVpw5J90OJ3d2xnPueJve3bSKTojz1IB3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cybz/sGLPLz05tiH9Aa7o0nJDpZcB2MfiiGj/8mWlBE=;
 b=dX22WDUKReW0+bPqas6JrbrIB8d/Z27hsFAVIzQ2hqDAlfE9f/pZSlWASE498atcGpTIo2WkdtGYh8oVTxG/ee0G9tYN1fa/Ohn6ZKbgihRUN+h28P/32fZWkfCfuHrrto5vLkjFyZU9Xw5q7gI1mlb8h55b06I2u506NF2xxEqMBVcCNUgvRX67AxOg4OLbJfjHwlLjsqSmxBpP5iCBb8Etq5ek+sxWx7hwQ+dJbZluJhpOdONiVHVNtJ6a2V5ZkyrOnZ2hqGCl5MsRcJZIkpxjPoUg6j0NEuh9atpzwKf28+C5b2lOCgwl1BRYmVMNPqBLdKKSbOBtwrtsgoy/oQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:1a::13) by ZQ0PR01MB1062.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:d::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Fri, 18 Dec
 2026 02:27:30 +0000
Received: from ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn
 ([fe80::ac58:3fa4:e5f:86b]) by ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn
 ([fe80::ac58:3fa4:e5f:86b%7]) with mapi id 15.21.0688.018; Fri, 18 Dec 2026
 02:27:30 +0000
From: Changhuang Liang <changhuang.liang@starfivetech.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Changhuang Liang <changhuang.liang@starfivetech.com>
Subject: [PATCH] spi: dw: Add SPI_CTRLR0 to the debugfs register dump
Date: Thu, 17 Dec 2026 18:27:18 -0800
Message-Id: <20261218022718.48435-1-changhuang.liang@starfivetech.com>
X-Mailer: git-send-email 2.25.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0015.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510::9) To ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:1a::13)
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZQ0PR01MB1205:EE_|ZQ0PR01MB1062:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d096749-b5e1-4236-0461-08df5cae76ff
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|1800799024|366016|23010399003|18002099003|38350700014|10067099003|261021121427099003|261022105027099003|261028144727099003|261022075727099003|261102123227099003|261026140227099003|261026121527099003|261009223027099003|6133799003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	mIcJ3fYQ1zIrdkomNv945zZ+eREt3oGofWufmDpfE5bgbr0Mik18hQa92gnIj+DseV1H0Jxzrj7OYnWEuUcGxJ9wS1C3bqa7h6ttDOESXjNFSv8SO+eNHKL6PVFctUCKybDhmxANP3EAZ3qfv5ygFKZkKj/4qzN/Ki1f0/1u70VKxMjYppmksZ9bda0olD1DAqWjRhD9EEwO4HmGyka3yQ+7mEg5h5SO0Pw5IsdgRYZTtFum5a5EbgcfkQMISEo3GUx7ycp04whS+9o71gpoVcA+eYP1zCHiOeuHdMAYxK7cBZ/f6bUoenJ3oh6AzTEaLiFvGiglhySNbsSz+4oXPOAUi/NwLx8tikMkxhK33AYdfuZK4p23qxn/1saDwWxhqZ9+QzdWX1nXs/xcPULDW3gPKRZWDgamCmxOFYi5mKAJ13twleCJtEBRvZlMVxDaP1U5UNHmNMrXBs333wZbD63BXzbhhqhFBUzP7yuetev/h9zd+JZ+kIA7WthHWBowwcq0zkgea97PZ51PhOO+/uV9zePmGXW/DLo0lRVIQvi8pcYst60kdwuqIBHnuO28
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(366016)(23010399003)(18002099003)(38350700014)(10067099003)(261021121427099003)(261022105027099003)(261028144727099003)(261022075727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261009223027099003)(6133799003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?GBGVztBscCtNpBYUhv205TJ6HedheTB4o+MeefAMHhmKGX4FJQ3owBvIJdsA?=
 =?us-ascii?Q?Z1CTY7ZUpA4R4HMKvKMfyTwY8psoVmyn9IrYPf2Qe4I1fp4UWshF5bX5c4+Q?=
 =?us-ascii?Q?xlnxVZSdicB6EUkkLPbYA2Nb8GEXpKO2/boogykhn7Uc//e4I00rc8n4eIgf?=
 =?us-ascii?Q?DsGkKkW/4aHHA40YB5h4LJHxwqDprdjzRhI2fjC4QWUrA/H4ZX1+VHsqfcam?=
 =?us-ascii?Q?gaWVBDP8qDKB22OpEM2cwdiU8WlChXbTMW0TR/O50dwEd1EY8ql/lNKSm7BG?=
 =?us-ascii?Q?TUp3M3yCH6+clEHUY/rHCa2a5mC0jJuZvbnkp4iUZMg9Aau7SOuwHiMW0TaE?=
 =?us-ascii?Q?tNgv/6m87tw5nsS9IEeNtlfXtxksQiLTCUD3hieeq+NmbWfOK3L7VrjMgEwr?=
 =?us-ascii?Q?JoHu9h24AHsBg5YiLEuXZQrM7aDRtnF7ZnrF4bFaz3V7zvp0TCz24jwYNf4b?=
 =?us-ascii?Q?XTzN8KDLWrw22JwLAZ2x/cEj6kpCOFtMQvAFhw0UqwwsU0oh8KiYoqpFsC5o?=
 =?us-ascii?Q?sVq2Rw/Xt7/RplUSyVQTwtt6CMaLsitX2zCoq8HTH5bUic5SmYN/KopikYPh?=
 =?us-ascii?Q?8DJBXfekrOFbijrRvcU6gUbiKH6QzgxoWbpci+UJSDwNfrkFEvVL3f49snmu?=
 =?us-ascii?Q?z2exrhcYg+QKBDouirU18uyCfagPyj5AHbIBE6anLpmc5mVcQAKxKuHSCiTZ?=
 =?us-ascii?Q?L5zJ21LsE3CahttqME3NhIn9PoiwxAW+HFVgypXYo2Q4arwGErFtaElEWW76?=
 =?us-ascii?Q?y7LHzHikNUOGddc24Nr8oJKIlE6hurQqfLAsnrRANzUesTPFB25btQdIgsJc?=
 =?us-ascii?Q?qjTUNgyNd6oF77DP+mOOPUBp2l/IIIVls15J82wuJZKl2CiRm0R1XdbNa6aV?=
 =?us-ascii?Q?aSPk8X3HrXTJy1zJkP9sQKO07bRZTh/yYqU/Ch0pTLABparbvsahcefYOISD?=
 =?us-ascii?Q?/HsdXinGGEkAs6hADbSTHBgyAxLiFHaJeHEPMlvQv32/hIeCi+qs6qGnEeMx?=
 =?us-ascii?Q?igF7I1Zqnoc3d1n8ZebcC5NejOFHtbAmvgjr94JmK17KvR/YELwHz4BM4Abn?=
 =?us-ascii?Q?gWzEVTcYEkMqUXiXZMdU8X0ZQ4vYduQG6GLUDsS6H62Ssd9S1I3F2//fepdR?=
 =?us-ascii?Q?0szLOJ3l6Qmu/tDTFayqSp/m31qUmeimbiIY2fhzSd60woCWq3KMo6GMMMiL?=
 =?us-ascii?Q?heTAf6D+wd2rpD9ygxd4i2unaSWgQCO8ttjJn8pE3AjsljGoAm2VPV5xhpLc?=
 =?us-ascii?Q?9Wzk7pcRObTEeaeIMB0OLFZ0QM5o189PthGtQtnGQ0ViZMs/8RWiFch7x1GT?=
 =?us-ascii?Q?IKu0P5Og0YwPMVQ1nWXYFFkOXR8S8NIKjfD9yjq6XaUf4bmHZoazLAkReRob?=
 =?us-ascii?Q?TbkVFTZa0uAT/0ojH21VzAo3+jt9d7l64fJV8dbi44c9DgeUBdRmgjuh6/8F?=
 =?us-ascii?Q?Atuge0ZL0li0ST5Lx1B05xinSqLYPjFwP6EZqijvRjLvWHjyxL0iWS6KuRqm?=
 =?us-ascii?Q?e3DVTRXwGTiEhODazLfkqU7d7LWtg3fZYqf9e9nZfHBhD1Xz4QeQae6WKawz?=
 =?us-ascii?Q?JCI7imf4kIUBo+3Yto206b2rE+XHz+HDW0FEVeJTxjd2JTGpgb69bXoXEeeI?=
 =?us-ascii?Q?zKQNauTNq9sWFq5WKmI1gzTJj2uKWb35fC4zq6Nq4FJw6B/qBcH17gqZgMM/?=
 =?us-ascii?Q?S7tOjIyfAdjtFpSPXYbzkfP+Vc+cuweRQaCvb6LkzyjSJDkqcHgjKUcZLujD?=
 =?us-ascii?Q?opcBQ48a2Ae5XlmFPpMw63yGIjBU/HM00yML06A/aFiOztx1atiw?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d096749-b5e1-4236-0461-08df5cae76ff
X-MS-Exchange-CrossTenant-AuthSource: ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 02:27:30.1957
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rSbdtJdsuiSRfCMJnYmQcZLSmPBEpWIh5DSeTBZm2urQiWJAlTh0HIdocbn8SBqOj+uifLoBejbsmDuFN4/Rn5UBfe2s0CGcVQlp2DAMVSWiHCK8Wqu7fwEZRu6c85FU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB1062

The SPI_CTRLR0 register plays a key role in enhanced SPI transfers,
as it controls how the instruction, address, wait cycles and data
phases are sent on the bus. Add it to the debugfs register dump so
that its value can be checked when debugging enhanced SPI transfers.

Only expose it when enhanced SPI mode was detected, since the register
is not implemented otherwise, and on controllers with
DW_SPI_CAP_CS_OVERRIDE the same offset holds the vendor specific CS
override register.

Signed-off-by: Changhuang Liang <changhuang.liang@starfivetech.com>
---
 drivers/spi/spi-dw-core.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/spi/spi-dw-core.c b/drivers/spi/spi-dw-core.c
index bdab590a579d..899adaba179c 100644
--- a/drivers/spi/spi-dw-core.c
+++ b/drivers/spi/spi-dw-core.c
@@ -75,6 +75,8 @@ static const struct debugfs_reg32 dw_spi_dbgfs_regs[] = {
 	DW_SPI_DBGFS_REG("DMATDLR", DW_SPI_DMATDLR),
 	DW_SPI_DBGFS_REG("DMARDLR", DW_SPI_DMARDLR),
 	DW_SPI_DBGFS_REG("RX_SAMPLE_DLY", DW_SPI_RX_SAMPLE_DLY),
+	/* Keep last: only implemented with enhanced SPI mode */
+	DW_SPI_DBGFS_REG("SPI_CTRLR0", DW_SPI_SPI_CTRLR0),
 };
 
 static void dw_spi_debugfs_init(struct dw_spi *dws)
@@ -86,6 +88,8 @@ static void dw_spi_debugfs_init(struct dw_spi *dws)
 
 	dws->regset.regs = dw_spi_dbgfs_regs;
 	dws->regset.nregs = ARRAY_SIZE(dw_spi_dbgfs_regs);
+	if (!(dws->caps & DW_SPI_CAP_EMODE))
+		dws->regset.nregs--;
 	dws->regset.base = dws->regs;
 	debugfs_create_regset32("registers", 0400, dws->debugfs, &dws->regset);
 }
-- 
2.25.1

