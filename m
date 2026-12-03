Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796269908;
	b=4YwFe5+ezlk6uPVBC19EGSphZcFNKPdUKA4T29D6iszcD1A+49eIY1jc2xjlBhnoSPKr
	 jnsn5dNfgAA4urxfsnoFgnh02x6IRDP+4MiZ/G3GUL++6pAd8YEtcm5AtYMC72pEvpZwx
	 ZTUsC80JsupMAKrchuEnLET66ZCqnp4/fnhkfT/7xj0eDkOencdYCFqNaFCiTiatAa72L
	 TgvjDYPa7hm4g9B5vyKAApkQp6Ygcdg+P23yVV89LnDBPMNqNIA+by3fZXOmg7A5jwinm
	 4sxop/sJPkyYPELTrYH+ypYW931RBKjIDquOEr5IlY5bTkl9ZdAsw8kgWS0coD10ZWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269908;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	bh=Ri3hMOyPSm9GMJUeIjrd3YOzXrgXKp3dlbOx26OoMus=;
	b=FEa3qGlRNShZCGFjGT+9NGoSdhjz3oPjd1KtEOMpEXdhwBaZggAzLPsCQGPsGGgbBjZ0
	 jYKJ520ooQcsr6Tl1eS1P3saXM45Lkc3wZs0Cbn1gZ1IH+YdVxBjyMxr0DKKFIuTua3pI
	 U7YwMF9Z8s6r0BOE0pyLr8cqh77PWs7ofSlAJqtG5EExueaer8H/lT8G1xNyu5PklUku7
	 t2T3oMOYy469Wy0ocoZevOcPhPnmVQEThMf32bwqb83EeDtF2sQHyKKzuS7JmxPiOi6vf
	 TuKHY0ciyWUd7NpzcUMAE5YXhO4SkQZU2uLtRlzGAjwBNr/rk3UxYvBb2CGT2QGy+hQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="SeR7ZX/h";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.66
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013066.outbound.protection.outlook.com [40.107.159.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6D2606A336;
	Thu,  3 Dec 2026 03:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF6D2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SeR7ZX/h
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AhPyQmshiz8NS9IoWke6AEmSG75YcNarp/pYMQXjgFQqsDTqlpL0xfUtYSddptA2NhvBbLsBR1fvuHyLtvYjlhMPJH27J0xqDdOXmcM29ek4TY/isiFsScOdnQCv1UcTeOturEQCoaun9I6IAKkM2Xdll6E1wbiYh8YqD9uDnDgSoONQPbD03pkpsaW5STXU3h3ET5AgN1KiVPWI5a+lBKJyZ8zXlE9ZgBWltVWAzbN1EYub+Tbedq3h4tC3ynvALOsQFCW9AwxNUQB9POvhHxKfQR+lKp20qMKkfY/EA4YuuMtR8oj8SsilY42lzTYjSHO4GFCoIAqkkIqfu8Icbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ri3hMOyPSm9GMJUeIjrd3YOzXrgXKp3dlbOx26OoMus=;
 b=QBjcemYKyp4U//UCze2GD5rgBMLUzfhVrfn5++vFKFt4kaxa70UiL3q4QghVun300YcMehao49SfVUmTzGm4nKeBCxdXfdHSV1aHQZANBlJQIigW6Ry/9ShO69i4hfBNMeCMgaMnOSw3fJhroylFWoLhLNDh0gaR3KeCj4Lu5CSS2QZDLIu67xu114J8kSD8MelMLLTTst8xsHyJxN84o5c7tM9uZ8apahEIrHUWzFOPJWCVpCpxdNxAAdFhnQStkxDNppQBcDo5CKeGeNl9DA4/Adz+dN90yzhfkOcYLntPXQmiHGoPCG3c3N5NKgH5o6s9zj7O4T6lroK0IQFBHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ri3hMOyPSm9GMJUeIjrd3YOzXrgXKp3dlbOx26OoMus=;
 b=SeR7ZX/hDYxQ1SQ5KwzIJ8A9oxye8uy0phOYO3nbjY1bPPa+3D3YXb4THS16d8g+OF4TYKThb5vIGeJJasVKIPEfKx67iAsG5bt/soSzd7obV9p95icxQGASK8DCZHts6y5yWh89KN+eI76TsZmS9YnvxNIsgXTGwkp6JpvxoBfW4NS+SkG5E4FuNFzy18iAg/44VvGgLNORaDuePY+d+isPrd9/JpE3T036qhGOgdgWiGLZRQbLrWlg898sQkZOT1oj88eBwue0gPZZX4TLhHaK5IgDmtEDRV9VC4vP7ylLADDZI+RyDWkRU9oC8H+TnGN1S1QJUh6LIO8/pYW15g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by WA4PR04MB537598.eurprd04.prod.outlook.com (2603:10a6:1d0:36::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 03:51:44 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:51:44 +0000
Date: Wed, 2 Dec 2026 21:51:30 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Stefan Wahren <wahrenst@gmx.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Subject: Re: [PATCH v4 15/28] spi: bcm2835: Pass the CPU physical address of
 the FIFO to the DMA engine
Message-ID: <axDnQnO-R2jQOxB6@SMW015318>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-16-andrea.porta@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-16-andrea.porta@suse.com>
X-ClientProxiedBy: PH0P220CA0010.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:d3::20) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|WA4PR04MB537598:EE_
X-MS-Office365-Filtering-Correlation-Id: 855b9216-e639-47ae-c0e6-08df50f0bf46
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|19092799006|376014|7416014|10067099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261102123227099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261009223027099003|18002099003|22082099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	rURNgTAlSWO32Dsp7cHyqUF5nckRcFb+AP7CvW8VwNOv5A8ZhHEqCzA991dT6crq9yGz7FrTxcXXnsjYprReltEDkh2QJH/hhVytJwjM/fTexZbCeQwGDMlmmWy3s05sSvjtulQOr0jZKNJtGnfG7FhbLnM5QdNSXA0YmciOpenzjrqH6a6b52KOQNN+9bHJ8B7Bqmtnhpii+9bncEtXwq5DlH94qdb1sg7zFP4IGUHBZwSjW+cW1upy1CqLLUG4KJ7KKP9qAUR/tK9GPyRRLjuryjVvPcsiNoCPOkgezoFeNpU7uXb7nIfSOV/LzybdjT0qXkUvy9kD4D41p6UUD5y25r9aTigXdMMSjPXPm5mFc4RpvlpF6SbIfWh3p6KJ3JOCxxggIaZ8dfNLyukWA6DzxNE+ZeI596EVyjzokMwfzDdnL/D9fVDP+ntG27DmoOAdceDoTjBS/WUNd4yZI2MGBUi2d1MpmMvj8iSuodN11j9MsLP90V8sYQlppJbYDZd/9B8YSKihoD8lGpsq1VdiMASkD1LQYpcAYoTp+CkHY+dSfDSq3JI9JM2nF0H0W6SYtmaIc5xWGBMPjImLL4w+noNDr1yF5YvGavBrfL7/iR1SI5zXCCNb77OtSH0Sug2KPkkwUd0v5Jls5lGmiW18M0mrxpxMqmhU5twfeJM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(376014)(7416014)(10067099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5lEwNX1Mi6OJaKRxspwwY4v8ZTRzWJhcoPVxjfN/LVJkK0FAu77c/vxW8usS?=
 =?us-ascii?Q?vRaHm0BiYe4xJDbyUG/3vLHqvlDocWlDSmxFJC0bbwjCnW/AywXkzVs2Bdn1?=
 =?us-ascii?Q?/3OjdrAtzTzpGqx45LAYX91gzGIAXZ+Owbfs1zL9iHSuJROEmFSPRxG5H0NV?=
 =?us-ascii?Q?oVFFhn16pdAE1Hrq1ZFx5uSqqQg3cGGRo4YrNP11YyLp+uVyHkpEjXYDwfMv?=
 =?us-ascii?Q?oKLRhvq/KFRPxUVdCdl6tJGTF+GeDrgHLPslLE+7S/5+tX+mwQEVCTv2OaIt?=
 =?us-ascii?Q?uF6hqCFcgBYZwmQ/gIdr13D1aPj4TmTWNsLme4rpx5hfecUtgBk56UqDr6GK?=
 =?us-ascii?Q?udLbpSl4GKQrv05gsx/tem6xHeTfmlpZFA8gafuaaPkszVqBzpW2dup5H3r8?=
 =?us-ascii?Q?YLaW6HWzlytnxN2YVl2YXQ0/Q3BxYBZORovjc96wVOa7B5Jx4AoUGaYKrD2R?=
 =?us-ascii?Q?AambpmWL6J/TJwCQBKfTrxg082AKk5X5nETYepS+Qcoph6Xky8z8t/416D9m?=
 =?us-ascii?Q?eSsgQXeQ5EYzFQjc/tDb/r0oOrMelizmZ2klAslDm4+mk+nabS0f6pI76g9F?=
 =?us-ascii?Q?EqUF+a0WimdOqA5W3Zz0xNhOPYXYmVn2060qxZsYUbP/DzQwg1T32141MCAK?=
 =?us-ascii?Q?r/V3YH/YaeEAdrvw39FF4jqwnGmSZngVf6OVRQO3WRP3AgfqQRAV/02LVMGO?=
 =?us-ascii?Q?xZWgkQ7DFuedHzaa+SXv7yraOueYk+C7ftoLGhQ+VNAvJ6OC+mTVDVqcwt4S?=
 =?us-ascii?Q?/MOGvkpoZSpaRvSniJqYU/ZMb+pEEknXvI+UYZDpVUqYLQNFKTk7H2FeqYFV?=
 =?us-ascii?Q?WX6gZ1Fo1ZgibzC0Wjy4yVR+q1+2jHQvcIqSeQqsAydeMz4mcI+k9Mu8cwYr?=
 =?us-ascii?Q?eM46EkbEVMF+om9++7Kabbs5RnW/z0m8ljpk0BdDSGgLsqwKGbk7ap3Kve89?=
 =?us-ascii?Q?imDEiLwgGNgtEqPUpgH/iKlZiwU0x7jRczkthHPMr280HUom1xr4DBjJALRX?=
 =?us-ascii?Q?h61wlBqN6etFBGvxgFCQO0OzR5SABItGhcLzxoo/aQ4plTmeFyoMNUZhN8xO?=
 =?us-ascii?Q?TX1hp3Gmm1MrVVJki84iDI2bwseiNCH+eLQcEpNDhBjRbrDClS/TSGT+5PGj?=
 =?us-ascii?Q?sOEpxDO2tmPliBaiFlJCZgI+3/iwvbNm0scIZioQJnZWE83E/gz7vvHg962P?=
 =?us-ascii?Q?fOySc11wFC++YaSriRFN2MezeA/xkAVzQ720PY4+IH4bKX3KVjymv1nSLRH/?=
 =?us-ascii?Q?mlb2E0yF6e/2yExVCymERpHx/tKkjMthGPuDGpcD12drB5iVJFOLvVldN12u?=
 =?us-ascii?Q?5ozkW3GIA5MlJHQha5BYhIjQnco6a9IzVTN78l3+mO4YYfFYbGr1XYfhGy3r?=
 =?us-ascii?Q?PMR74X7KYH/2qfKa9NpP5btOUc7oFiMO7V1X1Dv+ox46oxIUjHnRvqXWB1RL?=
 =?us-ascii?Q?bBS5b/Pp2Sq6is4NuHXBGJaM3xsA9o9m8ttnkoa2F44rr+GQdvo8IgJKprxA?=
 =?us-ascii?Q?H7ONBewDr5rKuzsf+jo7gvqXo0AK6QUAVAHu6ESQopuLFdSFg5eDPDjRWVak?=
 =?us-ascii?Q?6noaUUi++9cKdFCLpbtI2+dYmVhvPLdtzT9LxCdGoqPPvQh0B59JSnJcm33d?=
 =?us-ascii?Q?Rh9C8ovPUZ+C/I0ZIGb/kujkF+5N1Sb5LHJ3wR7eqYDAlJtc5i9TprcWz+bh?=
 =?us-ascii?Q?8Hgx4amzhRBMfXaJxxac+T/8b2LCMns0TG534wm+/Y97vAjL+UQhm85ZEamn?=
 =?us-ascii?Q?baBelRH3svmK5U8GKr/5dedZ5ulNBNR+/n3vAsQ4i0aoqvhD4Y9A?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 855b9216-e639-47ae-c0e6-08df50f0bf46
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:51:44.3411
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vcS3+bo07fjtsR5ZOe+ylWwNVcvO8N48lK1m41nzJN6zxcHSkcMTwb5zOXcIn/js8MpTIVX/MVpTChWTJZutJy8yVOSFQpcQ7dO1sJvuT89/dDUVoxuyY6k4F9783iCY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR04MB537598

On Fri, Nov 27, 2026 at 01:22:05PM +0100, Andrea della Porta wrote:
> The addresses in struct dma_slave_config are CPU physical addresses, and
> the DMA controller driver is responsible for translating them into its
> own view of the bus. The driver instead reads the untranslated address
> out of its reg property, which only happens to be what the BCM2835 DMA
> controller expects because the DMA engine driver used the address
> verbatim.
>
> Now that the DMA engine driver translates slave addresses itself, use the
> CPU physical address of the register resource, which also gets rid of
> the open coded parsing of the DT node.
>
> Also zero-initialize the slave configuration: the TX channel only sets
> the destination address, while the DMA engine driver now maps every
> address that is provided.
>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---

This is correct direction. Does it break bisect? SPI function before this
commit?

Frank

>  drivers/spi/spi-bcm2835.c | 27 ++++++++-------------------
>  1 file changed, 8 insertions(+), 19 deletions(-)
>
> diff --git a/drivers/spi/spi-bcm2835.c b/drivers/spi/spi-bcm2835.c
> index cc5748973281..c40157e4516a 100644
> --- a/drivers/spi/spi-bcm2835.c
> +++ b/drivers/spi/spi-bcm2835.c
> @@ -24,7 +24,6 @@
>  #include <linux/kernel.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
> -#include <linux/of_address.h>
>  #include <linux/platform_device.h>
>  #include <linux/gpio/consumer.h>
>  #include <linux/gpio/machine.h> /* FIXME: using GPIO lookup tables */
> @@ -888,23 +887,12 @@ static void bcm2835_dma_release(struct spi_controller *ctlr,
>  }
>
>  static int bcm2835_dma_init(struct spi_controller *ctlr, struct device *dev,
> -			    struct bcm2835_spi *bs)
> +			    struct bcm2835_spi *bs, phys_addr_t phys_base)
>  {
> -	struct dma_slave_config slave_config;
> +	struct dma_slave_config slave_config = {};
>  	struct device *tx_dma_dev;
> -	const __be32 *addr;
> -	dma_addr_t dma_reg_base;
>  	int ret;
>
> -	/* base address in dma-space */
> -	addr = of_get_address(ctlr->dev.of_node, 0, NULL, NULL);
> -	if (!addr) {
> -		dev_err(dev, "could not get DMA-register address - not using dma mode\n");
> -		/* Fall back to interrupt mode */
> -		return 0;
> -	}
> -	dma_reg_base = be32_to_cpup(addr);
> -
>  	/* get tx/rx dma */
>  	ctlr->dma_tx = dma_request_chan(dev, "tx");
>  	if (IS_ERR(ctlr->dma_tx)) {
> @@ -926,7 +914,7 @@ static int bcm2835_dma_init(struct spi_controller *ctlr, struct device *dev,
>  	 * or, in case of an RX-only transfer, cyclically copies from the zero
>  	 * page to the FIFO using a preallocated, reusable descriptor.
>  	 */
> -	slave_config.dst_addr = (u32)(dma_reg_base + BCM2835_SPI_FIFO);
> +	slave_config.dst_addr = phys_base + BCM2835_SPI_FIFO;
>  	slave_config.dst_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
>
>  	ret = dmaengine_slave_config(ctlr->dma_tx, &slave_config);
> @@ -967,9 +955,9 @@ static int bcm2835_dma_init(struct spi_controller *ctlr, struct device *dev,
>  	 * RX FIFO or, in case of a TX-only transfer, cyclically writes a
>  	 * precalculated value to the CS register to clear the RX FIFO.
>  	 */
> -	slave_config.src_addr = (u32)(dma_reg_base + BCM2835_SPI_FIFO);
> +	slave_config.src_addr = phys_base + BCM2835_SPI_FIFO;
>  	slave_config.src_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
> -	slave_config.dst_addr = (u32)(dma_reg_base + BCM2835_SPI_CS);
> +	slave_config.dst_addr = phys_base + BCM2835_SPI_CS;
>  	slave_config.dst_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
>
>  	ret = dmaengine_slave_config(ctlr->dma_rx, &slave_config);
> @@ -1355,6 +1343,7 @@ static int bcm2835_spi_probe(struct platform_device *pdev)
>  {
>  	struct spi_controller *ctlr;
>  	struct bcm2835_spi *bs;
> +	struct resource *res;
>  	int err;
>
>  	ctlr = devm_spi_alloc_host(&pdev->dev, sizeof(*bs));
> @@ -1377,7 +1366,7 @@ static int bcm2835_spi_probe(struct platform_device *pdev)
>  	bs = spi_controller_get_devdata(ctlr);
>  	bs->ctlr = ctlr;
>
> -	bs->regs = devm_platform_ioremap_resource(pdev, 0);
> +	bs->regs = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
>  	if (IS_ERR(bs->regs))
>  		return PTR_ERR(bs->regs);
>
> @@ -1394,7 +1383,7 @@ static int bcm2835_spi_probe(struct platform_device *pdev)
>
>  	bs->clk_hz = clk_get_rate(bs->clk);
>
> -	err = bcm2835_dma_init(ctlr, &pdev->dev, bs);
> +	err = bcm2835_dma_init(ctlr, &pdev->dev, bs, res->start);
>  	if (err)
>  		return err;
>
> --
> 2.51.0
>
