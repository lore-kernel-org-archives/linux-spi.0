Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797523549;
	b=T5ZA8La6HzUN0tFZfszBijx8oyG2m8WG+ySbiT5mQVam0mZSTqp0xlQM+RHrqEVi1Fn2
	 ESSQ8brChlspSQQ66GmcCVuIh9a7xgdekVPsso11RNPS7I52ZAB8H/p7ILH8cjIE4g8Yb
	 syytIjGVUqeKZUpSmzxGFhRkaICDDSqPmwDB2NMrcSxSLWSkHZifcwlLZvcQiEh5kjP8H
	 yUK5pbNq+eN5PwfB+LoW7oDKBJ/Sd9zeDKQDrcGTeNDTVDhOs4lujdz/0DvC6ANhxddK4
	 ZAFk2VSqOI+u8ZUhsnHOS+3Yb2KZQ30t6VBvDe+Dg9/Xa5hanMIB1WX4lxN+scBTn3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523549;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=rEpc18MLdIj1Zkm0HgCNHVr6bf5WA+wLJvxsB2EtedY=;
	b=vVU6g3ex2WgHKnrZ4x05mkJA5gW+rrrDYywyV0a0NS6dZBASsGL4MIQoS9Dyx5dOhnqO
	 HhhI+CMHeZntj/yJnsQnVs6tFB7NrMWFx94y3HPXkqFbwr21DL1lfhqzvBXWPwQzAkwV3
	 4ntkXnMtTH7mOvqbZjEC/icapRSMjGvNxiTAZtwYT40RLt0urQseAFuEub8P2lNIMt8ww
	 bzvctgn6hb5PmFITsQfzzQ18MzVxA8M9NMdA8ztIqOQJe0N44XAInN+/ZAbT5sj89euEz
	 Ql1xz3W5Y+fEa2za8ihOjVCSOT+lx0QDd+xaUnqDcyZJ9PtxQ+tvIIVsk1jAFOLvXkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b="mc/WY259";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.9
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011009.outbound.protection.outlook.com [40.107.74.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB329606B7E9;
	Thu, 17 Dec 2026 16:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB329606B7E9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=mc/WY259
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Oz5Tj3983IQIvgUSIswWQUQUiA7zWZBhCVTdp7/3lqlwoQUREn0vpVb6fmaFwQdfvUGPlnoBb6HWqINqXANGofHXmDYf+z//YTJAzPiiWV3haiiL0Ci0O3/KOMJQFXeM9e5d+C9/g3Z+hNPKgmVfOZyVEwaXcG2l+EPOj+uD4u6Dcf5UD+1Uote80It7CEkIOYNwxND2MSGz96bUEzhjXOEANM1XdKxah/BBLzmEPywNnXbi+btXuDUsuMB9hSI8BavNr1UeGFhbpTJ+RiUCc41zGv/SGBOZb7cHnby9Qi2BBprhyX1GIMypz+uVSfsJNSbEjb6URr0FViqYGwKdvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rEpc18MLdIj1Zkm0HgCNHVr6bf5WA+wLJvxsB2EtedY=;
 b=lkZGeweKGfNPD7PLGHYvpDqEELpGmI20vHKh+c+Ch0q4kmUKJoCe1gZgU8fn3O8xKEGR7hktOt999zmmdIE3GA5huJf/xTG8BW8/czqC+8OxXWs1vky6kBVgEjVxDY6udtvzY9Ef/k2ATjGaYPHv88ZBM9CM8QaHY8OC9Kwi76Hkg14ThQOUxaedLjc/nM7YiObkAEAVJ65uxxr+z37rlSWHWa4epvtZ7YeNHaAovYrBfl5eqbtSh4C9ILIjKOLi6YyMDhzVCYv25+6VC7r0sV9GJXu3FprTP8e5AyCjmiSNlv5EbyBOYddcI4W5AnHMnUC1XHJGm6080NBVzQF03g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rEpc18MLdIj1Zkm0HgCNHVr6bf5WA+wLJvxsB2EtedY=;
 b=mc/WY259wtyyznz5CuS3IqEHC5rBtqnu38lOOEMCThp1xTVyaEh1DFA3eDSQ4g7GFjLpCNfkejbIJLaFLlhAPUbnFVjQEoUGssrEo6M+zKWRrkiJWmzM9NGiYrtaXj+5MTRIyZuBowj15L9JJWOIaFV//PB+ZTxxchvNjSOVDqQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by OSZPR01MB8154.jpnprd01.prod.outlook.com
 (2603:1096:604:1a7::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 16:05:45 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 16:05:45 +0000
Date: Thu, 17 Dec 2026 17:05:23 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: Biju Das <biju.das.jz@bp.renesas.com>
Cc: Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Mark Brown <broonie@kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"linux-spi@vger.kernel.org" <linux-spi@vger.kernel.org>,
	Tommaso Merciai <tomm.merciai@gmail.com>
Subject: Re: [PATCH] spi: rzv2h-rspi: Add support for analog and digital delay
Message-ID: <ayQIQzhOIShX-Ygu@tom-desktop>
References: <20261216-tm-ssgrlpcsrc-3117-rspi-analog-digital-dly-v1-1-e8e374234214@bp.renesas.com>
 <TYYPR01MB660357E4702D7390255D6AD6865E2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <TYYPR01MB660357E4702D7390255D6AD6865E2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
X-ClientProxiedBy: ZR1PEPF0000F7B3.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:918::70e) To OSOPR01MB295138.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|OSZPR01MB8154:EE_
X-MS-Office365-Filtering-Correlation-Id: 516b45ab-8aa6-4382-30c8-08df5c579bb5
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|52116014|376014|56012099006|4143699003|11063799006|18002099003|22082099003|261026140227099003|261028144727099003|261026121527099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|38350700014|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	kvz12+FskXVlyP8OD0QQg/q8YgLbIEQxG4ds8MXtjwK/s4BfTRxzEyfcBD69q6CfJaoayuW2AV9ofkF1k+tVerovmTbRr9xSUxYIbn+HiNLslxUSseEB9Q/GZtw//w7ghp9NTn8+eU+wwljSYTg2ecsTwnAK9XTM2Zd2AhDWsBiaVDUC6MGV/x0dkK+BWkZpD9lDDQotvrT+JixeKcZbhK2ko5oUBd6RASa96fn3NlW1KPQEv/wy1/KPl22/t3f1OqrtYxtHb8WUYNVG3w5jaS8gm80XiDdG8b0nTqSaFLs2a2jqNrecdw7kxiqbwiACcMhfvI/X6DBKDFVqowcwXodAp0pREbyGEQvpuY0VzTBRaUIbxrgB0X6zby5StBCzhpI02NHinGCCK4heLOSHyH0DY+aDrNG452h/mU6XrzTHHHyx0tDRknT+iOFj/qQAWoP3e8+HPmT8of1y6heh+inahHKpsD/TmBpDA6fPlWLIGBPVGeAAg1REdEWRoTKlTqkpPK+hDYzFnX9GP4xb/wXl3XXbEU3vAAiw2Imi0TwYIuKhxI8k305tmQA1mKXYUDkGr5fQ2BNfC7KBlQBmFgWlIhmGLePg2ZsmIBZ49EiXKPaIGKk/9nl8L/ToI1JsTokoHhUkr4WXJrCQy5ENhpW1A16sBhYYUzE1AR59JrbjLs/dYhm+pMmSxXAqVF08Ni0JqXJ7jZvkAwtewdfE3JCEgg+RzD2iDi4GPS6/wbM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(376014)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(38350700014)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?R2Odf2dIElkpl41LsQDvpRDOhQ5VKrpF0G+I0kE3dkNcwaHUCTBI/DNtrnx2?=
 =?us-ascii?Q?aoISNojcdzqr/lagzGxGj9Ck74ETqSU6dFzY+Wb9e2PrU4PD47PdaoUTyDiq?=
 =?us-ascii?Q?U5Un3a0h+vn0WHhaCk4JIHYWPp39f0zjGAsN2OJKlcePkbb6cH+d9GKlvdeD?=
 =?us-ascii?Q?1u9LdXkSDRS2FEpCckgYmiSkzoDe9O+O/nKzRiypr0YnxokLXJFqgGYpbPB5?=
 =?us-ascii?Q?kcpU4na6xS1w/Tx1otkWRtSaEhxz2yExS+2MNavpL2uAKI2VWr/SeVfT6lO4?=
 =?us-ascii?Q?WgvUDHAZLqaXFj54tM8A5aXI+TzFlcudLpaNhYSVJAODiUKf6NOHi6gnY39z?=
 =?us-ascii?Q?VqtT+P58Ex/zfS1xvbNCoNY58wy1GhVcI2/RJZmfjesslOidqyPr7jKmis1o?=
 =?us-ascii?Q?/aAYZku+Xf6YhkCpqv9UJWZkkiSydomIHCgf2sy8ev9garjRlr9bI8uj2nYu?=
 =?us-ascii?Q?kcHhl6lY+25DnSgLpfHkAA5Abgb6bCWkheBYFN9E3KUyYoAESSYS8Vv3Nhdn?=
 =?us-ascii?Q?BczCdDR7QYIdaPw8fUP0JeFdNE2LF4e8DZ7EwKnd6BDLAHsgc/nX0poxdCL8?=
 =?us-ascii?Q?4EGI4GUG54k/GZmrKuF6nkPoki1AvRUL4frw3ja1Nzh1ZMWn8MzdOm8wT5Bb?=
 =?us-ascii?Q?o4mhr5xlkHHe5pSnLg+b0/XjW9ZX9x8xRacKbsu45P+JdV9kDQbMMn97R+qZ?=
 =?us-ascii?Q?DcWAZ5gAJVsJMnRkn4etsQAtLFVphnyIYAqbdmnBvDtKK5TEbzKHzw4Gi7v7?=
 =?us-ascii?Q?LB8+sphyvhmpj9mmo5Vc7YMMu/WOgnt0WZgJS9/bkJXxcOjRzCji2ANqSYwZ?=
 =?us-ascii?Q?eYE8yUTTbIaDA7EtvKvLpC+9JhU6sUqwsmAF17rXVPT+4LSZ5xWxCKQkHAY1?=
 =?us-ascii?Q?5Yq7JeCEDgD/Ni2IXgsRcDnIGY3evEw7PGRvf+L+GKKXGkXrybEdQYpmNgu6?=
 =?us-ascii?Q?wVP5shngs0ydKpmvhbolHhVt/wnI++5RfKU42eNb+m9botDFc3tHrVJQFT9f?=
 =?us-ascii?Q?655Zsxjk0FjJqhLYku/CMi5E534xB79nB5m6+gVYPa/lDfEAVqOEDl8SBLbX?=
 =?us-ascii?Q?B4qwCCxWMuhoHSVQ0fEVc79bHSggvZnqbM1Qr0n3LiwUQVUSKgQGRwMNYXJe?=
 =?us-ascii?Q?8L0Nt1S28oyvVULcbSToFAwzx3Hs8vJR7pmM/HkrKF66quwnzb7c7hq+2YO0?=
 =?us-ascii?Q?+I3hPV/IezYDP+M1t8bTIiw2QqiPLZOWZrNWiGAAOfspltxoFmwsmqZQgG4Q?=
 =?us-ascii?Q?mVk87RgneCiC+vcz4+Mgof8l5P6OMNsJsQA04phlyB1GSq4zBToYceC7Lquf?=
 =?us-ascii?Q?VT9Ya3XkULHMCDE4YCE460GHjBcEuWA0WywTO6qNwe8+BCTymQWzFhIrqpih?=
 =?us-ascii?Q?uE7jwz4sFvyipIW5JMldCKWee8FH6RCoDPh2cjRZ29lxlGaWtoQORRGaktKK?=
 =?us-ascii?Q?r6dxPPztIoZsLdrSqi4q+mf2vCBpeO/LwtSDqbV3Z1zFMMzgrlhmY2rpbsnp?=
 =?us-ascii?Q?KeqgSAL+JBeKvpCn3Nh1n1KaDwD5OAOJTPYGit6Onse5OVR5tE5gw65XyoRS?=
 =?us-ascii?Q?eYr3bgQ+9enS/R0yPykmAJzat8oKpsE1oqoF1gC0Grswpo02Ur9TTevaa5sf?=
 =?us-ascii?Q?hEshKLkDyQy8BIg6fVvCQjtzvkbfOpL2cUMVZ6M0wUfpc4McNoBJBlHHTkKs?=
 =?us-ascii?Q?jRZlxcRuiyP2D98VeXl/mprBOM8ld/OBkpYq6mBdDjnS2NbVJK4GCI5mDjrC?=
 =?us-ascii?Q?2YheZOM8fZltn5MmZCwObeL/bJ6YhvywDtR/AxZenWxx5v1FzC9n?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 516b45ab-8aa6-4382-30c8-08df5c579bb5
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:05:45.5819
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YF7iCpqOxjK/8sleVvj3E0Br+YoB0A2ea7+weqeHYCSFT0NXigqkGwdnimk2mXgmZd+KskRaGxf8i9wVuMn9eLeCi+Iv3wi4CmFzzBBPnzpKKgahQB4aGBBoNIKdymdq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSZPR01MB8154

Hi Biju,
Thanks for your review.

On Wed, Dec 16, 2026 at 04:48:16PM +0000, Biju Das wrote:
> Hi Tommasso,
> 
> Thanks for the patch
> 
> > -----Original Message-----
> > From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> > Sent: 16 December 2026 16:36
> > Subject: [PATCH] spi: rzv2h-rspi: Add support for analog and digital delay
> > 
> > In host mode, the RSPI can delay the sampling of MISO either with an analog delay or with a
> > digital delay expressed in operation clock cycles.
> > 
> > Configure it through the rx-sample-delay-ns property, using whichever of the two delays gets
> > closest to the requested value. The delay registers are only reprogrammed when the delay or the
> > operation clock rate changes, and on resume.
> > 
> > Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> > ---
> >  drivers/spi/spi-rzv2h-rspi.c | 71 +++++++++++++++++++++++++++++++++++++++++++-
> >  1 file changed, 70 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/spi/spi-rzv2h-rspi.c b/drivers/spi/spi-rzv2h-rspi.c index
> > f17b6d3da5de..abe6c29f04f9 100644
> > --- a/drivers/spi/spi-rzv2h-rspi.c
> > +++ b/drivers/spi/spi-rzv2h-rspi.c
> > @@ -20,14 +20,17 @@
> >  #include <linux/property.h>
> >  #include <linux/reset.h>
> >  #include <linux/spi/spi.h>
> > +#include <linux/time64.h>
> >  #include <linux/wait.h>
> > 
> >  #include "internals.h"
> > 
> >  /* Registers */
> >  #define RSPI_SPDR		0x00
> > +#define RSPI_MRCKD		0x07
> >  #define RSPI_SPCR		0x08
> >  #define RSPI_SPPCR		0x0e
> > +#define RSPI_SPCR2		0x0f
> >  #define RSPI_SSLP		0x10
> >  #define RSPI_SPBR		0x11
> >  #define RSPI_SPSCR		0x13
> > @@ -37,17 +40,24 @@
> >  #define RSPI_SPSRC		0x6a
> >  #define RSPI_SPFCR		0x6c
> > 
> > +/* Register MRCKD */
> > +#define RSPI_MRCKD_ARST		GENMASK(2, 0)
> > +
> >  /* Register SPCR */
> >  #define RSPI_SPCR_BPEN		BIT(31)
> >  #define RSPI_SPCR_MSTR		BIT(30)
> >  #define RSPI_SPCR_SPTIE		BIT(20)
> >  #define RSPI_SPCR_SPRIE		BIT(17)
> >  #define RSPI_SPCR_SCKASE	BIT(12)
> > +#define RSPI_SPCR_SPSCKSEL	BIT(7)
> >  #define RSPI_SPCR_SPE		BIT(0)
> > 
> >  /* Register SPPCR */
> >  #define RSPI_SPPCR_SPLP2	BIT(1)
> > 
> > +/* Register SPCR2 */
> > +#define RSPI_SPCR2_SPSCKDL	GENMASK(2, 0)
> > +
> >  /* Register SPBR */
> >  #define RSPI_SPBR_SPR_MIN	0
> >  #define RSPI_SPBR_SPR_MAX	255
> > @@ -95,6 +105,7 @@ struct rzv2h_rspi_info {
> >  	const char *tclk_name;
> >  	unsigned int fifo_size;
> >  	unsigned int num_clks;
> > +	unsigned int rx_analog_delay_step_ps;
> >  };
> > 
> >  struct rzv2h_rspi_priv {
> > @@ -109,11 +120,15 @@ struct rzv2h_rspi_priv {
> >  	int irq_rx;
> >  	u32 last_speed_hz;
> >  	u32 freq;
> > +	unsigned long opclk_rate;
> > +	unsigned long last_opclk_rate;
> > +	u32 last_rx_delay_ns;
> >  	u16 status;
> >  	u8 spr;
> >  	u8 brdv;
> >  	bool use_pclk;
> >  	bool dma_callbacked;
> > +	u8 rx_digital_delay;
> >  };
> > 
> >  #define RZV2H_RSPI_TX(func, type)					\
> > @@ -586,12 +601,51 @@ static u32 rzv2h_rspi_setup_clock(struct rzv2h_rspi_priv *rspi, u32 hz)
> >  		return 0;
> > 
> >  	rspi->use_pclk = best_clock.clk == rspi->pclk;
> > +	rspi->opclk_rate = clk_get_rate(best_clock.clk);
> >  	rspi->spr = best_clock.spr;
> >  	rspi->brdv = best_clock.brdv;
> > 
> >  	return best_clock.actual_hz;
> >  }
> > 
> > +static void rzv2h_rspi_update_rx_delay(struct rzv2h_rspi_priv *rspi,
> > +u32 delay_ns) {
> > +	u32 digital_step_ps;
> > +	u32 digital_delay;
> > +	u32 analog_delay;
> > +	u32 delay_ps;
> > +	u8 conf8;
> > +
> > +	if (delay_ns == rspi->last_rx_delay_ns &&
> > +	    rspi->opclk_rate == rspi->last_opclk_rate)
> > +		return;
> > +
> > +	delay_ps = delay_ns * PSEC_PER_NSEC;
> > +	digital_step_ps = DIV_ROUND_CLOSEST_ULL(PSEC_PER_SEC,
> > +rspi->opclk_rate);
> > +
> 
> > +	analog_delay = min(DIV_ROUND_CLOSEST(delay_ps, rspi->info->rx_analog_delay_step_ps),
> > +			   FIELD_MAX(RSPI_SPCR2_SPSCKDL));
> > +	digital_delay = min(DIV_ROUND_CLOSEST(delay_ps, digital_step_ps),
> > +			    FIELD_MAX(RSPI_MRCKD_ARST));
> > +
> > +	/* Use the delay type that gets closest to the requested value */
> > +	if (abs_diff(analog_delay * rspi->info->rx_analog_delay_step_ps, delay_ps) <=
> > +	    abs_diff(digital_delay * digital_step_ps, delay_ps))
> > +		digital_delay = 0;
> > +	else
> > +		analog_delay = 0;
> > +
> > +	conf8 = readb(rspi->base + RSPI_SPCR2) & ~RSPI_SPCR2_SPSCKDL;
> > +	conf8 |= FIELD_PREP(RSPI_SPCR2_SPSCKDL, analog_delay);
> > +	writeb(conf8, rspi->base + RSPI_SPCR2);
> > +
> 
> Not sure we need to add a comment related RSPI_MRCKD_ARST bits for the below snippet from hardware manual?
> 
> <snippet>
> This bit setting is valid only when the loopback function is not used (when SPPCR.SPLP = 0b, when MRCLK is
> selected (SPCR.SPSCKSEL = 1b), and SPPCR.SPLP2 = 0b) and in master mode.
> </snippet>

Ack.

> 
> Cheers,
> Biju
> 
> 
> > +	writeb(FIELD_PREP(RSPI_MRCKD_ARST, digital_delay), rspi->base +
> > +RSPI_MRCKD);
> > +
> > +	rspi->rx_digital_delay = digital_delay;
> > +	rspi->last_rx_delay_ns = delay_ns;
> > +	rspi->last_opclk_rate = rspi->opclk_rate; }
> > +
> >  static int rzv2h_rspi_prepare_message(struct spi_controller *ctlr,
> >  				      struct spi_message *message)
> >  {
> > @@ -645,6 +699,10 @@ static int rzv2h_rspi_prepare_message(struct spi_controller *ctlr,
> >  	/* Bypass synchronization circuit */
> >  	conf32 |= FIELD_PREP(RSPI_SPCR_BPEN, rspi->use_pclk);
> > 
> > +	/* Receive sampling delay, either analog or digital */
> > +	rzv2h_rspi_update_rx_delay(rspi, spi->rx_sample_delay_ns);
> > +	conf32 |= FIELD_PREP(RSPI_SPCR_SPSCKSEL, !!rspi->rx_digital_delay);
> > +

I will add:


	/*
	 * Receive sampling delay, either analog or digital. SPCR.SPSCKSEL is
	 * only valid in master mode with loopback disabled (SPPCR.SPLP = 0
	 * and SPPCR.SPLP2 = 0).
	 */
	if ((conf32 & RSPI_SPCR_MSTR) && !(spi->mode & SPI_LOOP)) {
		rzv2h_rspi_update_rx_delay(rspi, spi->rx_sample_delay_ns);
		conf32 |= FIELD_PREP(RSPI_SPCR_SPSCKSEL, !!rspi->rx_digital_delay);
	}

This way, the code fully matches the hardware manual.


Please let me know what do you think.
If you agree I will send v2 with these changes.


Kind regards,
Tommaso

> >  	writel(conf32, rspi->base + RSPI_SPCR);
> > 
> >  	/* Use SPCMD0 only */
> > @@ -805,8 +863,16 @@ static int rzv2h_rspi_probe(struct platform_device *pdev)  static int
> > rzv2h_rspi_suspend(struct device *dev)  {
> >  	struct rzv2h_rspi_priv *rspi = dev_get_drvdata(dev);
> > +	int ret;
> > 
> > -	return spi_controller_suspend(rspi->controller);
> > +	ret = spi_controller_suspend(rspi->controller);
> > +	if (ret)
> > +		return ret;
> > +
> > +	/* Invalidate the rx delay cache */
> > +	rspi->last_opclk_rate = 0;
> > +
> > +	return 0;
> >  }
> > 
> >  static int rzv2h_rspi_resume(struct device *dev) @@ -824,6 +890,7 @@ static const struct
> > rzv2h_rspi_info rzv2h_info = {
> >  	.tclk_name = "tclk",
> >  	.fifo_size = 16,
> >  	.num_clks = 3,
> > +	.rx_analog_delay_step_ps = 1100,
> >  };
> > 
> >  static const struct rzv2h_rspi_info rzg3l_info = { @@ -831,6 +898,7 @@ static const struct
> > rzv2h_rspi_info rzg3l_info = {
> >  	.tclk_name = "tclk",
> >  	.fifo_size = 16,
> >  	.num_clks = 2,
> > +	.rx_analog_delay_step_ps = 1100,
> >  };
> > 
> >  static const struct rzv2h_rspi_info rzt2h_info = { @@ -839,6 +907,7 @@ static const struct
> > rzv2h_rspi_info rzt2h_info = {
> >  	.tclk_name = "pclkspi",
> >  	.fifo_size = 4,
> >  	.num_clks = 2,
> > +	.rx_analog_delay_step_ps = 1400,
> >  };
> > 
> >  static const struct of_device_id rzv2h_rspi_match[] = {
> > 
> > ---
> > base-commit: ff0f890c99298c47bf209b0af607f45034741fba
> > change-id: 20261216-tm-ssgrlpcsrc-3117-rspi-analog-digital-dly-fb0f167b4928
> > 
> > Best regards,
> > --
> > Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> 
