Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439020;
	b=Pw0hljRkW4Qq8d4QSBVosfI3MAeEUTwMgkM1HEVlNMjhed4o/Sr04oDhQZiIuRb1G4X9
	 4bsK4VDnCz9JSMyhmhXoSAiHjTpeliAQmS9kr5hjhMNXQj4cxi04bLSii6dPR17TLEHeS
	 6AM14yjx/olyrkV9ZmsnBhGUkjIqV3XHzPnxyJoaeY5dNVzEWxBBqxfo56PFxNVs9+Bym
	 wDtggmegpYkF+11n2lbVSpfRn3ayec64YJTbGvGjjUqAFTcqhxWG4EITH2F4jk2NH7M6n
	 9BbmbmZcuVM8w2DW8C/+/PV2BchAQpLFWbHQOAlgPijEF0zFNRAXYdGB9KBtg/3LC2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439020;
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
	bh=pOOdfbOTRTFZuAv/g5rRNY5Bg8L5/YNB3+tk/oEvT4o=;
	b=YDad6nUpBACOEWhmigGMmgtMYyf5I1wbYGsVC2hrdfRKzOZvoNaGWQ9eH27kyV0BfLjQ
	 xaosh0yTXLrcLWbUpxroDyA8gwI27hY2YqHFQjIufpLFQWKKTo7n2mh7/fivYrbM+8d1J
	 AXw+8qeeq4mUPUDCrFq73n6dyR0CGpyCniZR63qgWlB2OyvDdNnuhB5EBWT+mJcjfl1ND
	 v3qSgob4FtZdzYnJH1SWvbd3hGYKSzmYD6QXmmxdPZFoyUXSEoxun5t4pIXGU0rbBfOAr
	 cyxegQO8HybSAu/FEt6QBEtaMPSCz/3shJKi1sykXyeMp6LrGbKtw6FH6f0QNyudJsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=lTyEVeCY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.5
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010005.outbound.protection.outlook.com [52.101.229.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F52606A31D;
	Wed, 16 Dec 2026 16:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F52606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=lTyEVeCY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BpfL9P3khPLje+Od7AkGSIwbhCCCLNLfi2rF1TXROZUhU7TLfFerfWEP6+rKOXNAApCAtexlUS0WWLGX4kRD/zy3RAmO/A3Xy0cu+A3+gVD6Hd8DYzog9rqAF+xKQ5h3y1jJhS+j73cnEIHPKViOBs1pRCOx1WW1e84ArtZyU2wZcAcCrt/6DiFB1W3AFrMEepbBRVMB6tMjeeKrLjxpUujEKeH/OXoDJcXbkDyxErzRe5Z3ImtGyjQ87IoTth/qk0Syx0MWzn4hvy6sayCZTgRqx93SP34iu+ObPYWR1ybEMulthrby1t8JLatfJ5HVL+7h/7aeRHZikp7WWnaWAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pOOdfbOTRTFZuAv/g5rRNY5Bg8L5/YNB3+tk/oEvT4o=;
 b=PTCoSXWP3ZI4J3ELlMrkA+mSPK99qZs6E/qIElv1xKhXdjWqmIv2lTFsZUtmGieQFpoBGmP1CZuvHNt8b43Be74qI4dyGxsNO21xTPQAO0DmAm8QH8kSiS1c0w0wp8Pk21Wkp+LaQKtQyZaXEnDOMYwchOm9FE+J0Kr+oP7zof+91MBBgzu/96rHzG5xXb+QguX9K4GI8x9uu5D3A32RbTgbgZnJaOHoMyzlUBLRu6t3VBE5dIWRQUxPJadZnGD1yKFB5ATiap58OHJarCWEQangl0590VS9rI+PUHoQGuuMM187MvyMA8gSwI0rJrwvuTtxVDOcyQ/li0ERSeJFLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pOOdfbOTRTFZuAv/g5rRNY5Bg8L5/YNB3+tk/oEvT4o=;
 b=lTyEVeCYKD38HNpFrfevXBDEV5lRwqq7Ce/yxtA67UMXcKU7oM2ICrGNooLiQb1uE6C1f5PWrrAW2kDR+jDFlodYmgFSWF8NvqeBRg94Za/ydgiapdyzRlJ0xxIXm7ufbzna3V4vlxznAbDa1OcfDsYhMBshBbx4o9Pyol0861A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by OS3PR01MB10155.jpnprd01.prod.outlook.com
 (2603:1096:604:1e2::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 16:36:56 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 16:36:56 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Date: Wed, 16 Dec 2026 17:36:19 +0100
Subject: [PATCH] spi: rzv2h-rspi: Add support for analog and digital delay
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-tm-ssgrlpcsrc-3117-rspi-analog-digital-dly-v1-1-e8e374234214@bp.renesas.com>
X-B4-Tracking: v=1; b=H4sIAAK+ImsC/yXNTQrCMBBA4auUWTvQREnVq0gX+XckpiETRSm9u
 1GX3+a9FdhX8gznYYXqn8S05A6xG8BedY4eyXWDHKUSUihsd2SONRXL1eJeiAkrF0KddVoiOor
 UdEKX3hjMGISazOEkj9CDpfpAr9/sMv/ND3Pztn0PsG0famMCtY4AAAA=
X-Change-ID: 20261216-tm-ssgrlpcsrc-3117-rspi-analog-digital-dly-fb0f167b4928
To: Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
 Mark Brown <broonie@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, linux-spi@vger.kernel.org, 
 biju.das.jz@bp.renesas.com, tomm.merciai@gmail.com, 
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797439013; l=5960;
 i=tommaso.merciai.xr@bp.renesas.com; s=20251006; h=from:subject:message-id;
 bh=4X3JSdB56uYlNzjf9yBgiApppiCe5svF1pqU7V/fb3U=;
 b=dGSJqeo/shP/+MMQksH5nN1lYCpfSaMfyZAus5PxWpqU52z+d8QSML2x/elQ/xEY4QgNyG7Ub
 LXRslTeqjoBBY47HDi+mX14JuPnCTi7i/XW+ECrwdegpvXVNuctByku
X-Developer-Key: i=tommaso.merciai.xr@bp.renesas.com; a=ed25519;
 pk=J15CiW2gJfhl906eXCszPfqo+ddBW7v9wVMkAFyVDys=
X-ClientProxiedBy: ZR0P278CA0128.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:40::7) To OSOPR01MB295138.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|OS3PR01MB10155:EE_
X-MS-Office365-Filtering-Correlation-Id: 446b5e02-a9e1-446b-c0de-08df5b92cc32
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|52116014|376014|1800799024|11063799006|56012099006|38350700014|18002099003|261026140227099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003|261021123027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7o/sVB7bUxDRZmvIZ82qQieUnSYL1TJgaRgYLcgm/zvM5nlizVu1QmJHJ/9BXHT7q89fKsN6lcoaHxy9yxUL0zJfPvzM/PNM/Cjz/tsmSVuEvLoy/HlT2T7lyL8FIzfae+m886sH6lrIIbMdFprcgAKi5vBRO3Od2b+WWH9xwqbevpfZHdt7w7b1+untjlfKo62fjpnOrhWHiVa8tRGrsmP/ZCNx4CfP3W3V8HTgjXcwYFiGlmwKfyExafZvOkVQLcZa5EIsQmCg7aXIoP05Z3tXHD2JCwG8T4LSgg8y4YBtxcGSNYhWG7OqBXdTVlfUP/f0WABv1eF4sYTgtdhardMDStm/9S0b3/nNxd2BSTKZgL5/CMBkl6AmX5PFMN/p07ld+pzOURm9BwJi3/UIKtj7e+CNu/UYVF2ski2lkcm2OqCEtGXDrm5pKYI3u8qIjrnOsGUuolAt0L7oCAque+dZkWqyYuEYKyr2MLklhefNYYg5yCnkICiWvCkO8aHyuEvrobQuedj0dKBuXRCbmscxz/Run+tXnbbti53pviNPG2W85do14LKtx52RfYO1GsiiU2WqMfmpSxAnYeerux/J79cQHbHmjGmR0LhJbRuqru4zuMgIP8vu136uWmJ1M4/X0Fhn1wimdBvZXZAhv46upwl1f0ey0IPG+YmX2omS/J1MaMFoFDZSKC7jM5Blg50zKeVLHJfeZ8wY1aMdm8NEfD18d2Ep4iyI4CFEeAk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(11063799006)(56012099006)(38350700014)(18002099003)(261026140227099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(261021123027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cEtvNm5OU0RpRjBoWldrZWxjbm1BTjdsREw2K1B2Q24rOTM2c01vTU1rQXhE?=
 =?utf-8?B?STQ5OGRzck11dmhLNTV1cFZydmZsL3ZleVBJRkRUUDlheEJXam84QkcxQi9E?=
 =?utf-8?B?aEhSZHNRZVh5b1RwTWh5clV2K1RZK1ZuV3M4U2s2SVFCa0pzaFJyQlRCUENX?=
 =?utf-8?B?dm1wdjRqczc4MEJVWVBKNlV5MmxBbnlxQjBzK2o5TXBCNjBEdld6WGF1aUZk?=
 =?utf-8?B?Rk9SVTJ1UUpmbGN5cllCZ2U5RVNqUE00OEgzTUhTeFFVZVJidk9LTkpKbENU?=
 =?utf-8?B?NThNQ3JUN2RCdmhncW5kWU9XUFBTSTRPbmVscHdkS05jRkF6SDJHS1k3Vklo?=
 =?utf-8?B?SDh4NFMva2RRajdHaXkzVWpVZVlvc01FS0lNdE5EeTZIakJRRG4zN2h5ZnpV?=
 =?utf-8?B?TjNRK29wbGZyTTdkdnNoVUN6YW1WVVYxSVBWSFhpYWthSWErZzVXN0RTbnJn?=
 =?utf-8?B?bHFtWE0zTVF2R2VmNmJOYmd3aXRrbm9Xa3h4SDVKSE5uS3VDM0szRk9tak91?=
 =?utf-8?B?LzhzR0hvS3FURmREVG9DSU9jNDQ3ZGhORlROelI2TFB5RE14NUI0cE5xS1Zv?=
 =?utf-8?B?Sk1lNTRPZWtKOTAwaXlKcVhoTG1QckZzSldkS1daSUZidjRNdmZQNTdFQ2Yv?=
 =?utf-8?B?R1hBS0xpbjBXOUhCNE4xZUtBVU1KZjVtQUEybkFWR0YwNHRMRDcyMlJiMTVC?=
 =?utf-8?B?dUFNMjhLZS9UTkhHaWVoUTJjWDZyRFM0bDJBMzNrc0YxWHplYkc4ZmdMUDZs?=
 =?utf-8?B?YXNYZTB5cFdnV2dJcFgyOGh3N3BIRkxRK3hwWkxxS0tFSGFBZS9lWUxMNkVk?=
 =?utf-8?B?S0tZeGF3VVp4Q1NOZ3Z1VG8yTjhxdGgva1Y0TlVDdU5qY0tqYmhKU0p1TjFj?=
 =?utf-8?B?aWg0Ym1yQllHaitqaEhZME9iWkRpMldUSm1JVHc4RjNmRDRPWmZGSnMvVnBo?=
 =?utf-8?B?bW55eloxdWErYVloSGN1NWJvQ2lCaWVOeWdPWEsrMlRoR1NDR3E4RnpZTkhI?=
 =?utf-8?B?QUxxNk1DZFNPM3RuK1NnanNWTENnMFYxb2VKNUk0RDQxNzVoR1ZibFlWdzE3?=
 =?utf-8?B?L2tWY2NEWExrMEJxa1BFcTMrQjRndlNCMTREbUJJSHZRVW1hNUhFcGpZRjBU?=
 =?utf-8?B?aDJwYkk5Q1NKSk43U1FsdVZ2ZEJxNjh5ZTVlQ2NqL1BKcE1IOWRNRUNMZlA2?=
 =?utf-8?B?azhJMml5djNGaVFuYVdxclo1SGdIRURBb1puaGJQTloxQUhLSnFGR2ZTK2ha?=
 =?utf-8?B?REZoOTEzdUE1d3ZKcWZNWmI4WnNWSldKajRnOFJ4Rko5a3JabHpRdVRhVjAw?=
 =?utf-8?B?aElPaGZhZ0VDZ3VDN01KRVZJZWgwOUJxcFVlT1pCbDdJc2NkRXh3dGRSUllu?=
 =?utf-8?B?aTk4d1REM0ErNWg0TTNITzZ0R01rWmwybEtjdWhBUTNWN2ZqWEZUOERsWjEr?=
 =?utf-8?B?MmNIUi9xamM5MTJhUlpibVNOWHFkMk9qQU41eXcwOVdpR2NZN2RsQ1l4bmNB?=
 =?utf-8?B?ais5NEU4bzRKS0pWSUkzNXdDa0xDUGJzdVZWOXJXWkZ6Q0w4UGNWVElCYmkw?=
 =?utf-8?B?YWZHalI0ME96NUtWajFjWVdKQXdaaXZ5SWtGaS9DdDB0Mk9JeGdMam13d2N2?=
 =?utf-8?B?M2pMbjZGU0I0M0NlNWhEL0wzb0tEWFdCd2dvTzBVb2ZtUm54WUtUVHJiMlpl?=
 =?utf-8?B?RjNtQ2xxUTliVE80OWRMTGY1U1BpZzJUbktLbVMwWTUyNVlBSlVuVjNWbUdk?=
 =?utf-8?B?YlB4aFpDd1U2Q3JsU3JLbkdrUEpoSE16VExTQlQvZGJIeTBZazN6aGNSbmU1?=
 =?utf-8?B?eHR6Zm5DdE9aOU1aN2g5Z3pUN1RZd3Y2SUQyWlBrT3FzNHQzVWl6MGVVSG1r?=
 =?utf-8?B?S1RVTUlqMTdvRW8wV21pN3k3MW93RDVPL3U2dHhSYURNdjZ1cDhzWmthT05I?=
 =?utf-8?B?cjUzelJlRlIzOE5YWjd4VHFDN3RRMGdHQzgvR0g5akkwOGk4aFdnaU1XRzJP?=
 =?utf-8?B?K1UvZFNIVXdsSXpHSFIxQjJDYkFEckw5YkNyWXUxS1gvL1NTT3FySk5CaWNm?=
 =?utf-8?B?K1ZRMys0Y01wSWRJN1V3RmNnQUhyT3RJUnhmZzJ5K01GQ0E1azJRU3FyZ3J6?=
 =?utf-8?B?VFI1Z3VaT0pKYmRuSlllZGVMT2FBSDAzSFM3UExPVWZBT0FVeFUyNjJ0Vng4?=
 =?utf-8?B?dzlIUExXOXZYMVE0SEJGUy9oWUlnOE84THQxTlhZaERXRXV2SW9xWEZydWt3?=
 =?utf-8?B?bXA4dVFuQkd2d002WkE1ZkJmMnhybzY2VnZBb1AvRkMvMitTUWZxa3VjMnFt?=
 =?utf-8?B?clRxNTIvZ1ZzcldrU2owZWlaODFUQ1NFTzJCQUF0K2FVekM4MmtjaEczWjVC?=
 =?utf-8?Q?5oW2XHSJ5n3187U3+WY0d55fUpbp9T+ftqLzD?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 446b5e02-a9e1-446b-c0de-08df5b92cc32
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:36:55.9643
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SGECrFGmKG5LdLiZMJR8ShiCzXbr737cV1gJpH7UrPY2rVOP2UTEQY6+VtHRlyG9gK8AqRnU+3fAE4JVYXxWvfRP0Omwo98veyoaJv1Lta2KgS47NWnzLr0D5gb6o6Ql
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB10155

In host mode, the RSPI can delay the sampling of MISO either with an
analog delay or with a digital delay expressed in operation clock cycles.

Configure it through the rx-sample-delay-ns property, using whichever of
the two delays gets closest to the requested value. The delay registers
are only reprogrammed when the delay or the operation clock rate changes,
and on resume.

Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
 drivers/spi/spi-rzv2h-rspi.c | 71 +++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 70 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-rzv2h-rspi.c b/drivers/spi/spi-rzv2h-rspi.c
index f17b6d3da5de..abe6c29f04f9 100644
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
@@ -645,6 +699,10 @@ static int rzv2h_rspi_prepare_message(struct spi_controller *ctlr,
 	/* Bypass synchronization circuit */
 	conf32 |= FIELD_PREP(RSPI_SPCR_BPEN, rspi->use_pclk);
 
+	/* Receive sampling delay, either analog or digital */
+	rzv2h_rspi_update_rx_delay(rspi, spi->rx_sample_delay_ns);
+	conf32 |= FIELD_PREP(RSPI_SPCR_SPSCKSEL, !!rspi->rx_digital_delay);
+
 	writel(conf32, rspi->base + RSPI_SPCR);
 
 	/* Use SPCMD0 only */
@@ -805,8 +863,16 @@ static int rzv2h_rspi_probe(struct platform_device *pdev)
 static int rzv2h_rspi_suspend(struct device *dev)
 {
 	struct rzv2h_rspi_priv *rspi = dev_get_drvdata(dev);
+	int ret;
 
-	return spi_controller_suspend(rspi->controller);
+	ret = spi_controller_suspend(rspi->controller);
+	if (ret)
+		return ret;
+
+	/* Invalidate the rx delay cache */
+	rspi->last_opclk_rate = 0;
+
+	return 0;
 }
 
 static int rzv2h_rspi_resume(struct device *dev)
@@ -824,6 +890,7 @@ static const struct rzv2h_rspi_info rzv2h_info = {
 	.tclk_name = "tclk",
 	.fifo_size = 16,
 	.num_clks = 3,
+	.rx_analog_delay_step_ps = 1100,
 };
 
 static const struct rzv2h_rspi_info rzg3l_info = {
@@ -831,6 +898,7 @@ static const struct rzv2h_rspi_info rzg3l_info = {
 	.tclk_name = "tclk",
 	.fifo_size = 16,
 	.num_clks = 2,
+	.rx_analog_delay_step_ps = 1100,
 };
 
 static const struct rzv2h_rspi_info rzt2h_info = {
@@ -839,6 +907,7 @@ static const struct rzv2h_rspi_info rzt2h_info = {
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

