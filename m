Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797590089;
	b=Z/94STEl4nfZtXn4UBhaUhHRD2D/X8bvD+APZhFm+8XpDENifZFy6/0T31VdMFz4deL4
	 SmvqahVJlIcUwBtsdQwNwlTbIU8F6PqPF6/dOfzissba/qxIkJbz/9Y7XRDuyBklCQ6rb
	 5RAvARxGvIDcpHgTDgNpCnJaDpC8F9nSRRvwR+ibo2vW5BSp07/vuFmXBu6CkWFW0qXDC
	 FK4NNaRGDF5lrmHj4IGq5He6B4e5sbbj1ydwgnUzeArcF+QTfWq+Z8OYXmIHVAhyX302I
	 MwGDwyjO1n0dvBjYLTdzUgc/LOtOH6qgRaTfAqy1vwMJACDNA7FdsY1s1zcwVpiSigw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590089;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=6mvvLUhdJi5gtbTZiZD9HC4ir06h/5L3/hnlOHYIDy8=;
	b=cZg0qkEVUgenQOAtURXONapGnEV62XZEzRm5R89lLTkFO0dpy2IOXEP7PmXCnSywrlVL
	 6cSU+xo1z7MKF0vrVX+xr7AhnkBOCTBy3nvqWdgKuJyjCuIvg6XEoGkx3mA3fqgPlAWjN
	 +NO+7F13+fmNCBnBWRJj71L7W6N8vNMlqZwbkgxqDDmVlNLOBBIS/RJjgVPSqwpvTOXn/
	 ScGyyidFV3apQAGt3CO5jhLFgLlj4AoPfX4vev5ZW2Bq0Mnmfoim44J/8+UG7dXwdycYH
	 KOaEWKXNBB31H/4caR16Y5ZFVuMcSpE1qscJqGN4qpnzJ+0jnjrFsceddepQkVH5YPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=gnwjCqlb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.48
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010048.outbound.protection.outlook.com [52.101.228.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510B9606A32D;
	Fri, 18 Dec 2026 10:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 510B9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=gnwjCqlb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pdqr980ADrxk13KemXZ/tZ9eTIYTAK2GrcjMrTpXXJDB9rifRUowAreYnunmnMiPc2i9UArQnxbv5dUdzWaDp3icYOUPrsbh2Uk1frMp44KV4SxZjxs7EqK6L3tnmjvPgRtHLk/Gq7qOCSpqtwifw7IWvMOsAanO7rt7BQ24hmejYzE9tWnSKi+nSqZFtLXD0LoacH2hlyXweqO1j+ZR/YXUfNe43ho6c05hOgKUuEA66Xw8IWIK7jPHB0iL+DG66J7YUM8ZvPWgTY/GQb99o5c1Tg+TnwQN+UcE5yn66dddDqvagzkPRvLTd8Xl6mp0uCR2JpPyphQbeL1c3TkTHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6mvvLUhdJi5gtbTZiZD9HC4ir06h/5L3/hnlOHYIDy8=;
 b=HHaKma8Y42qq5lG7jLUceIbeDhAdO36gKABoUFCCVMBDtGviwC6mLjYjgVZeVNHrNzCfNM6K1S4r/ecTI1eT1U2Gi6TH78lfzUY790/h6S6aAIPpgYVu5upUmHm5LzjMf4kAF3PA5bNPuWHTSXhpvcwB7E+e0/P0n+KxIwCjfEdyVKDqYXCgpEUYW1zm0xahGGuey/ziWrGXykqKKjRtkVw9Yjtc5DkPpBOvuQjZR/63nXp8vPZZ6kLE0uX5p8zQeUHgsezYA80zlUu/l+FiaXQgJcMZ5B1yiz+/8B0xkOQl0Lt1nE14eLV57XnEMx+vkz+6GB7UANAmxR9legpPww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6mvvLUhdJi5gtbTZiZD9HC4ir06h/5L3/hnlOHYIDy8=;
 b=gnwjCqlbPym4jeg11t0j7iiH6fCyWY9qQ6AeWYP/yOExFtVVARLcgHN+zuLt4XnVb5q+Y9JrdPcsZBk84acQTOvwDxFTFb5ZjCwUewikJiF4sHhtC+K9DwzV4bnlJE49amnbW83RSFlu+rMb9OAdCf6lANAZr0B6ev9RRA4WOog=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TY7PR01MB455641.jpnprd01.prod.outlook.com
 (2603:1096:403:408::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 10:34:44 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 10:34:44 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Date: Fri, 18 Dec 2026 11:34:30 +0100
Subject: [PATCH v2] spi: rzv2h-rspi: Add support for analog and digital
 delay
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-tm-ssgrlpcsrc-3117-rspi-analog-digital-dly-v2-1-73e23c6755d1@bp.renesas.com>
X-B4-Tracking: v=1; b=H4sIADUMJWsC/52OQQ6CMBBFr0K6dghTCKAr72FYlDLAmFpIB4mEc
 HcBb+DyJS///VUJBSZRt2hVgWYWHvwO+hIp2xvfEXCzs9KJzlFjDtMLRLrgRivBQopYQJCRwXj
 jhg4a7ngyDhq3QFsnLeZFnV11qfbBMVDLnzP2qH4s7/pJdjoKh9GzTENYzjczHt5f4RkBgUpKi
 0ynmcbsXo9xIE9iJLbDS1Xbtn0B3dVvkvsAAAA=
X-Change-ID: 20261216-tm-ssgrlpcsrc-3117-rspi-analog-digital-dly-fb0f167b4928
To: Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
 Mark Brown <broonie@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, linux-spi@vger.kernel.org, 
 biju.das.jz@bp.renesas.com, tomm.merciai@gmail.com, 
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797590081; l=6285;
 i=tommaso.merciai.xr@bp.renesas.com; s=20251006; h=from:subject:message-id;
 bh=B3zMJcsz9hXa3cTB2/MWj+wwPII+GwzpQOKoLHlKKoQ=;
 b=GGEusgwjiU3SR3jUu9wrNVjGRxSEh3/CQHG/ESRa2v9puXFD0YED01w5/MKvnW7whBkl8mgiE
 5P8+GzPFZTUD+ObJKon8bH16UavDNzLkjeiG2lDeYfeL07Np6MDbmKY
X-Developer-Key: i=tommaso.merciai.xr@bp.renesas.com; a=ed25519;
 pk=J15CiW2gJfhl906eXCszPfqo+ddBW7v9wVMkAFyVDys=
X-ClientProxiedBy: FR4P281CA0159.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ba::10) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TY7PR01MB455641:EE_
X-MS-Office365-Filtering-Correlation-Id: 4501b31e-1353-46bb-83fb-08df5cf287d6
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|52116014|366016|376014|18002099003|38350700014|10067099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261021123027099003|261026140227099003|261028144727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	VLfTveggGmgY00R7oRwXY1rTl0GCM/Vbz5v/Llz9sACBsqQL0g1gTwEEePJltvCyUfG1rNhmedD3lovffc83cdBkUQ4qPEziwqcms5bCx0V71Nfyf6wpqpqLM1bY32o2ajP9KxX0scUDRp9fQYCo7XJ4oRRrlk68Xs/XTQVU0hn6YIP1YYt3VqRCL0M24JKFas1u2npeR7LpOt3zMhKoIXBHVVTI96/RBCaBdLJnQtUhU9sE4jI7SJZcYm6Pyrf3Q4UMWoT2KDCCQraHUdSc3bEk1vUyLYJyu4veYDa7vdkMjzU2bU+brRhcMcC03TLyx4G3g0oCu6oiow+2Ne7Hn9lre3bqvGPLYouNGmbundKZVrSpjMt+bFxUej2y6a7b3p3wf33jl7OmY6lXqQPFobHJfdmMuxIB9W+jfTh3OLNwAj1qmTz+yteiH0hXhsHW/3cqfXrWWOmAkHQ0gLI0T3XAJ9BHH0oDj1tNEf/V+qdQwp9MyjIetD4Z20zJ3wXLh0KP87dwQ1i0DieQ6/EZWim+umBE7GP9N/wgMkU1t/fYl6lZW7tkGBptOJX3Pc0XTw57VW+WwOmDKm82hdfd/X9FJHuYH+6kA6v06zsQlWest4KaOyB1IQad6K/B6qEilxxeUR91GFnlWkPkcyjZ7l7vpa/2LoAanvakFuV/1XCIUaeei/21isk5mdom1DsHIMgzIieNB0xePPFE2Lhg+SAm5ukRFbWPfDLhNdarwcM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(52116014)(366016)(376014)(18002099003)(38350700014)(10067099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261021123027099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZGNMT3B5SUw0VkE3ZFhPa2NOaEJ5Q2hJd0MrNldBT1U3dHVyN2dYQllPUVN5?=
 =?utf-8?B?K2VtaUNtdkJqTWwrbmxLaFFZYzYybXNjcVlRR2FkbWI0RG1qWFBJUjd3TmZM?=
 =?utf-8?B?bGFjaElpVGZ5cnZOWFVBb3RxSHdJRzlWY01LVVZuU0tFTHZJZjRMYUhDUmFm?=
 =?utf-8?B?Z3k0ejJmTUFMU05OWFFhWmtLbGxIc1JlNmRZZzhyL050RmFFZkt6cTBHbVhx?=
 =?utf-8?B?RXIrWGpzMG5SeDVzOWUrZUdDK2JhQXNFOVoycjdQWXc5S1ZvTDdGWUt5eCtJ?=
 =?utf-8?B?WVVRZFhTeXFicUR6eGgzbWptbTN0eTNLWWdnZFI0cHdPbWUyWWt0TTNDcGVk?=
 =?utf-8?B?S3hneGMrRWQ2SlF5VjRsaGRyNFNFSzNZRXRvQ0tvRDA4ZVFwUjEwZ2YrZjZM?=
 =?utf-8?B?MmZMZmthYmNUMTNFRmpsd3dlSlhPOXg2N21hclVFVm8yZ2ZVNkNoZFR0akcy?=
 =?utf-8?B?cGt2TnBYTERwRVllL0Y5cVg3QnFjNFZ2N0Ivd2pRVW0zU3BxbW5Mbk5MT1Vv?=
 =?utf-8?B?WVJEcyt3RnFUc3plTUFabGoreHpZZWhPdVRXa3NqcXdnSU1tOFBFdTJjUkFN?=
 =?utf-8?B?OVJuK3lhTkNicVcxQ2k1eE14VU8xOU9kdUI4TkNyOFg5UC94a3ZjMENreVRE?=
 =?utf-8?B?OWliTzJ5OXh2K1ZXQjlSYVdsdGpFUSs1bFJVK3Nxc2w4RFNCMFFsd1FLbEpR?=
 =?utf-8?B?L1VHbWdKQ0N2VlNuU1U4MjlLbnQ1WnVMdU4vWWwrcE9Ybk82djlMMkswa2lu?=
 =?utf-8?B?bG5TYzh2U1VibTFZZEVSbi83dTJyNmNHUjFjSENCVjU0K1hSaXk0RU9DVVNB?=
 =?utf-8?B?VnFQbmlOZ1c2bzhnaS9rSUhudG5Jbm5EL3hoMnRuSk1BakM1OTQvU0xEYUE2?=
 =?utf-8?B?dGtqdDNaWWNGZXJqNGJwT2hHNmVvWm1XQzlONnFWc1dnalNHMFB5TkpxNjIv?=
 =?utf-8?B?WkRES2I4Q1pKa0dHUnlka1NFZy9JUmx0STFzRVFUY3gyOGFRZFJ6WGFyTity?=
 =?utf-8?B?OWxUeHdQdXlHWDRqSHcyMVdncXZOVGFuNGltQzNGSis1aCt2YTBFak5tVkt0?=
 =?utf-8?B?RUhjeHc2eGJEV3Q4cWxNalJZTVpXUi9YMW1pdjdQc2JoMTl1TkNIU2hBOHNi?=
 =?utf-8?B?MysvTGx2NVRKdzdjSEZNR0N4L2RsOURrSVhRVUZnbmlvWVErQjJHbkFmTXp2?=
 =?utf-8?B?UWk2cW1uVVFhK0dOZi9ZNjNXWVVzVmt2dHlFdjNwM1pwaWNzY1RHc0QrOGpT?=
 =?utf-8?B?aE5YZzBmd2Q1Qi9jS2lqejUxOXRCMmFYSmZsckwxa1Yva1BzcGR2WDdZQm9P?=
 =?utf-8?B?dnlIcEkvL2ZmQU1FWjVUQnlWOC9tM2FTbVBwZUx6ZUVXRHZweDM1clVGcFlR?=
 =?utf-8?B?S09zVm1kei9INks0aVlrRVZYd0xHdWNBQzF4ZmcrbDdwckQ2YUQ4M21HMUFk?=
 =?utf-8?B?T0MwVHQweFg2Mm44YWZoSVMxL1BzakdMeFpFdjIycmx1ZU92NHJ1S0daOE5y?=
 =?utf-8?B?ZXAvemcxSXVNWlEvVFZLeDlFVG1ibUtwNDlSemNlSWo5ZFBCYk0wUGcrMnRu?=
 =?utf-8?B?eS9td21RNytjK3lPQXhTL3FDcTRKNng0VVF1MEdIalVpem1hR2xPZm8zdllu?=
 =?utf-8?B?YzAxdVBaZm9hdkRjeXZ2QjVqVHZBb0pVS1hQbUpuTmVBR1dveEtCaWs1R3dH?=
 =?utf-8?B?ZUtaaVUybGp1SUdZV1pkcThZbzlNRVZhdDR6NzMrRnpKRWJNK3JwTSswL1lu?=
 =?utf-8?B?dVRpMEtENjVQdjFRSjRnZC9oWUc2MUphVllDMW53SGIrZXA5b0tLNXhKSHJB?=
 =?utf-8?B?d2syUDVpNkJjNFFzY3BKQytTcS90WTZkbURJdHhtMENXVHJqaEhlaE9wM2t0?=
 =?utf-8?B?dHplT3lvYTR3SUcwTlNyaWxFOTJ0QTNjNzk4cDFKQzNBTFp4Mk83SHJhQXB1?=
 =?utf-8?B?czQyK1JUaEVMcytXTG9iejRvaEtsYmo5ZmJTTlJWYW83bDNzc3h2bk53OXF5?=
 =?utf-8?B?VDNDcXhnZGsrMWpnR2FGU1JlRWRpN0NJM0sweFB0Qm9tck12bU9xWE1ZQVM2?=
 =?utf-8?B?YmMybXMwNzlSU2p6VFMxK293VUZrY1lXUkNrN1lNWDF0Qnp3SVhQeHRDdVUw?=
 =?utf-8?B?RmpjWHBiUWM3dHJ2WFpFNndMU3VGeStySGNidmNtVWhhWWVrT1BMNEQ3d2N0?=
 =?utf-8?B?a0YzaGFrVWp5d3VVcGpaSXhkdXJVNVFFbXpOU3lZNWdpeGZyZTU0NUJGOVJt?=
 =?utf-8?B?N3NYMDE2RjJFazB3Z3c2U3VNM0hpNzNlRDltcE9Cc05pNjVUdmt2aXp5WVZN?=
 =?utf-8?B?ZTloVGtpSysyaFJHTGxuWExYcFdTcHlLRlZQbVVsRHEzZktseXBqZTFKZVhX?=
 =?utf-8?Q?PuWAUv/S8kejhyH0wZ9b1iXsy9+80ldieJ/c2?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4501b31e-1353-46bb-83fb-08df5cf287d6
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:34:44.1487
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C/pa87NXkaBcNkoaUTY1ZkSD4VQzFakdwkv686ELf9Ed8t9pTJ6m6LyGfxYRHi2Hikw7RRhdJLWv74UwN4/2MtCD3a9MnxJF+YBe8D4iDlQn+oW2KNg/iZHE/oL90mNt
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB455641

In host mode, the RSPI can delay the sampling of MISO either with an
analog delay or with a digital delay expressed in operation clock cycles.

Configure it through the rx-sample-delay-ns property, using whichever of
the two delays gets closest to the requested value. The delay registers
are only reprogrammed when the delay or the operation clock rate changes,
and on resume.

Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v1->v2:
 - Skip the RX sampling delay configuration when loopback is enabled,
   as SPCR.SPSCKSEL is only valid in host mode with loopback disabled.
---
 drivers/spi/spi-rzv2h-rspi.c | 77 +++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 76 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-rzv2h-rspi.c b/drivers/spi/spi-rzv2h-rspi.c
index f17b6d3da5de..5efc042f9bec 100644
--- a/drivers/spi/spi-rzv2h-rspi.c
+++ b/drivers/spi/spi-rzv2h-rspi.c
@@ -20,14 +20,17 @@
 #include <linux/property.h>
 #include <linux/reset.h>
 #include <linux/spi/spi.h>
+#include <linux/time64.h>
 #include <linux/wait.h>
 
 #include "internals.h"
 
 /* Registers */
 #define RSPI_SPDR		0x00
+#define RSPI_MRCKD		0x07
 #define RSPI_SPCR		0x08
 #define RSPI_SPPCR		0x0e
+#define RSPI_SPCR2		0x0f
 #define RSPI_SSLP		0x10
 #define RSPI_SPBR		0x11
 #define RSPI_SPSCR		0x13
@@ -37,17 +40,24 @@
 #define RSPI_SPSRC		0x6a
 #define RSPI_SPFCR		0x6c
 
+/* Register MRCKD */
+#define RSPI_MRCKD_ARST		GENMASK(2, 0)
+
 /* Register SPCR */
 #define RSPI_SPCR_BPEN		BIT(31)
 #define RSPI_SPCR_MSTR		BIT(30)
 #define RSPI_SPCR_SPTIE		BIT(20)
 #define RSPI_SPCR_SPRIE		BIT(17)
 #define RSPI_SPCR_SCKASE	BIT(12)
+#define RSPI_SPCR_SPSCKSEL	BIT(7)
 #define RSPI_SPCR_SPE		BIT(0)
 
 /* Register SPPCR */
 #define RSPI_SPPCR_SPLP2	BIT(1)
 
+/* Register SPCR2 */
+#define RSPI_SPCR2_SPSCKDL	GENMASK(2, 0)
+
 /* Register SPBR */
 #define RSPI_SPBR_SPR_MIN	0
 #define RSPI_SPBR_SPR_MAX	255
@@ -95,6 +105,7 @@ struct rzv2h_rspi_info {
 	const char *tclk_name;
 	unsigned int fifo_size;
 	unsigned int num_clks;
+	unsigned int rx_analog_delay_step_ps;
 };
 
 struct rzv2h_rspi_priv {
@@ -109,11 +120,15 @@ struct rzv2h_rspi_priv {
 	int irq_rx;
 	u32 last_speed_hz;
 	u32 freq;
+	unsigned long opclk_rate;
+	unsigned long last_opclk_rate;
+	u32 last_rx_delay_ns;
 	u16 status;
 	u8 spr;
 	u8 brdv;
 	bool use_pclk;
 	bool dma_callbacked;
+	u8 rx_digital_delay;
 };
 
 #define RZV2H_RSPI_TX(func, type)					\
@@ -586,12 +601,51 @@ static u32 rzv2h_rspi_setup_clock(struct rzv2h_rspi_priv *rspi, u32 hz)
 		return 0;
 
 	rspi->use_pclk = best_clock.clk == rspi->pclk;
+	rspi->opclk_rate = clk_get_rate(best_clock.clk);
 	rspi->spr = best_clock.spr;
 	rspi->brdv = best_clock.brdv;
 
 	return best_clock.actual_hz;
 }
 
+static void rzv2h_rspi_update_rx_delay(struct rzv2h_rspi_priv *rspi, u32 delay_ns)
+{
+	u32 digital_step_ps;
+	u32 digital_delay;
+	u32 analog_delay;
+	u32 delay_ps;
+	u8 conf8;
+
+	if (delay_ns == rspi->last_rx_delay_ns &&
+	    rspi->opclk_rate == rspi->last_opclk_rate)
+		return;
+
+	delay_ps = delay_ns * PSEC_PER_NSEC;
+	digital_step_ps = DIV_ROUND_CLOSEST_ULL(PSEC_PER_SEC, rspi->opclk_rate);
+
+	analog_delay = min(DIV_ROUND_CLOSEST(delay_ps, rspi->info->rx_analog_delay_step_ps),
+			   FIELD_MAX(RSPI_SPCR2_SPSCKDL));
+	digital_delay = min(DIV_ROUND_CLOSEST(delay_ps, digital_step_ps),
+			    FIELD_MAX(RSPI_MRCKD_ARST));
+
+	/* Use the delay type that gets closest to the requested value */
+	if (abs_diff(analog_delay * rspi->info->rx_analog_delay_step_ps, delay_ps) <=
+	    abs_diff(digital_delay * digital_step_ps, delay_ps))
+		digital_delay = 0;
+	else
+		analog_delay = 0;
+
+	conf8 = readb(rspi->base + RSPI_SPCR2) & ~RSPI_SPCR2_SPSCKDL;
+	conf8 |= FIELD_PREP(RSPI_SPCR2_SPSCKDL, analog_delay);
+	writeb(conf8, rspi->base + RSPI_SPCR2);
+
+	writeb(FIELD_PREP(RSPI_MRCKD_ARST, digital_delay), rspi->base + RSPI_MRCKD);
+
+	rspi->rx_digital_delay = digital_delay;
+	rspi->last_rx_delay_ns = delay_ns;
+	rspi->last_opclk_rate = rspi->opclk_rate;
+}
+
 static int rzv2h_rspi_prepare_message(struct spi_controller *ctlr,
 				      struct spi_message *message)
 {
@@ -645,6 +699,16 @@ static int rzv2h_rspi_prepare_message(struct spi_controller *ctlr,
 	/* Bypass synchronization circuit */
 	conf32 |= FIELD_PREP(RSPI_SPCR_BPEN, rspi->use_pclk);
 
+	/*
+	 * Receive sampling delay, either analog or digital. SPCR.SPSCKSEL is
+	 * only valid in master mode with loopback disabled (SPPCR.SPLP = 0
+	 * and SPPCR.SPLP2 = 0).
+	 */
+	if (!(spi->mode & SPI_LOOP)) {
+		rzv2h_rspi_update_rx_delay(rspi, spi->rx_sample_delay_ns);
+		conf32 |= FIELD_PREP(RSPI_SPCR_SPSCKSEL, !!rspi->rx_digital_delay);
+	}
+
 	writel(conf32, rspi->base + RSPI_SPCR);
 
 	/* Use SPCMD0 only */
@@ -805,8 +869,16 @@ static int rzv2h_rspi_probe(struct platform_device *pdev)
 static int rzv2h_rspi_suspend(struct device *dev)
 {
 	struct rzv2h_rspi_priv *rspi = dev_get_drvdata(dev);
+	int ret;
+
+	ret = spi_controller_suspend(rspi->controller);
+	if (ret)
+		return ret;
+
+	/* Invalidate the rx delay cache */
+	rspi->last_opclk_rate = 0;
 
-	return spi_controller_suspend(rspi->controller);
+	return 0;
 }
 
 static int rzv2h_rspi_resume(struct device *dev)
@@ -824,6 +896,7 @@ static const struct rzv2h_rspi_info rzv2h_info = {
 	.tclk_name = "tclk",
 	.fifo_size = 16,
 	.num_clks = 3,
+	.rx_analog_delay_step_ps = 1100,
 };
 
 static const struct rzv2h_rspi_info rzg3l_info = {
@@ -831,6 +904,7 @@ static const struct rzv2h_rspi_info rzg3l_info = {
 	.tclk_name = "tclk",
 	.fifo_size = 16,
 	.num_clks = 2,
+	.rx_analog_delay_step_ps = 1100,
 };
 
 static const struct rzv2h_rspi_info rzt2h_info = {
@@ -839,6 +913,7 @@ static const struct rzv2h_rspi_info rzt2h_info = {
 	.tclk_name = "pclkspi",
 	.fifo_size = 4,
 	.num_clks = 2,
+	.rx_analog_delay_step_ps = 1400,
 };
 
 static const struct of_device_id rzv2h_rspi_match[] = {

---
base-commit: ff0f890c99298c47bf209b0af607f45034741fba
change-id: 20261216-tm-ssgrlpcsrc-3117-rspi-analog-digital-dly-fb0f167b4928

Best regards,
--  
Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

