Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797588435;
	b=zDNTvpqNsoSKOBSFYz0jJlMoEoWncnkhYe60sVLvMBlJMUgvkW3WVYihsvy+cehgWLMB
	 9WcGbB902RPYv4x4hAbVYK+QUDrApFk4KiTvYaV+PYmpH7RpSbXNdMhB8K5dvXRqa1bHz
	 jIHHphcZiLjJkP3USM7YoatuKADasuRPaYNxwkfqefHCHNiGRceVqEwE16PV8WNee4w7h
	 Qo2BstWmcYvKBarQLoouggSV67V9XfIZDhRlvy2TLkyTIR2RDvVdXpfcMpfAyJpnzTfE0
	 QBy40BXzNP88O6KAUQY7FLIXReQ0iw+ndv7vOU/YfJLHh7htaa8sWBsad0/ZcSEE41g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588435;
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
	bh=bPwBMsZ1mIcpe/jUzJRFX/v1nSSHPcxOXjBRb+fzFV0=;
	b=d+WzBFAGpwaprHt3z/h60QQjk3ipPdkca7niS5nDo1y448/7eH8YZSGfZXfOfOPg8+N3
	 lBIujuk0kR8jQJLYGyQ20vgmMOf9eAMMMTlw9d+auOgIJ4vgjxGIzva4uwSOMTASzuTHa
	 g2THVUnhDJM2OiAu74+5a5yQdRTWjpDpi2xb0TJtwIb6ZVonqgeOfzjR9s9rMr5cSxwGV
	 GdCwEWSmNNkalf5wPKTMpD0OxYfIWfqMlAUDOC+MwdLvPP3okSTe5lhOQ5PiEkystT92t
	 xzHK0PegHpKkSM+Vm0zfGaMxwie1jTRhn5/B99+6XVRV246+iHHkaA8K1neG8bN68jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=CI+XURPH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.39
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011039.outbound.protection.outlook.com [40.107.74.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B339E606A32D;
	Fri, 18 Dec 2026 10:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B339E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=CI+XURPH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VWlad7EJEgsrSs7HcSDsBnKakE47H21P2kBGsaIweACHhdVmDMk2W7boMXHmtDvReVWa9HYXcVEtSvPoa3PmFJrwx+483cQccsxuKP7tj6KyiyatB5xhbONkhBqpiuVh7e93s5KbfRfN3DG0pw64sRs5WuEEY1RduEDUPUBTGCIavnxbOowsccofXu18eGx/qBfGvnesQHT2+nVGinPRo2n/EIxNzepmyYJI+/yalGjpXXKjXp8pXbxicJHKznn2z6jEzIRzmLFneXNPUbDwmkEzpFczlfeXdyWieuyD2KRg2Gev/r1vmZ67Go9JKsKkwryNA8xFMiXqkA4aLS9mZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bPwBMsZ1mIcpe/jUzJRFX/v1nSSHPcxOXjBRb+fzFV0=;
 b=lvPChLIucF3lAXh5enlyd1l7pAGW6O4rBcvVGLEUgBWjIcOi0/GL2LR+akH2Xpcd9mYxcXDPvtYVOUcpa2gJAEoRJz9x4Wz834G4xXsBeTKp3DYY0KsXQ+d9Bs02+9DAVkIWVXzyDNXa+ucu3hIINzglT5Zvs6B9t//7zutD7OLDwgsx7TL+WTW1m7nfrNY2vWkFsVZbSHZKeCiL19j5KKIpbBZ6JSpjtFV/xdiun+KAKZPf4Cr0sFCyvqfJrY8EUGX/gxIHKV51z0F+gkoZpbjyJwJmOR51DeluN0hKfHBsIl/r2XkgjzmYo4b770CghwXZugLdrRtCXOSKUdXCUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bPwBMsZ1mIcpe/jUzJRFX/v1nSSHPcxOXjBRb+fzFV0=;
 b=CI+XURPH77WwIHfeYQ3dY8BYzVZcwkGNdpEoU5J4Vz89qUq/k9OuZCO6LGiYiWd4el+Xqp76rtNjM/vsEyjoZ1HOOyYpMsi6QHAm4rAmdUxCJS+bCQymZQCMklC97HLdX2cIlJ8N73oCBGz3VzGpdJdQc1LgtC3twBSU5AwjDjw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by OSCPR01MB14759.jpnprd01.prod.outlook.com
 (2603:1096:604:3b1::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 10:07:09 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 10:07:09 +0000
Date: Fri, 18 Dec 2026 11:06:52 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: Biju Das <biju.das.jz@bp.renesas.com>
Cc: Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Mark Brown <broonie@kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"linux-spi@vger.kernel.org" <linux-spi@vger.kernel.org>,
	Tommaso Merciai <tomm.merciai@gmail.com>
Subject: Re: [PATCH] spi: rzv2h-rspi: Add support for analog and digital delay
Message-ID: <ayUFvPGBLIaZnp-s@tom-desktop>
References: <20261216-tm-ssgrlpcsrc-3117-rspi-analog-digital-dly-v1-1-e8e374234214@bp.renesas.com>
 <TYYPR01MB660357E4702D7390255D6AD6865E2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
 <ayQIQzhOIShX-Ygu@tom-desktop>
 <TYYPR01MB6603210CE884AFBDA1C508DB865D2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <TYYPR01MB6603210CE884AFBDA1C508DB865D2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
X-ClientProxiedBy: ZR0P278CA0170.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:45::12) To OSOPR01MB295138.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|OSCPR01MB14759:EE_
X-MS-Office365-Filtering-Correlation-Id: 2de4525d-82c1-495b-5597-08df5ceead58
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|52116014|376014|56012099006|4143699003|11063799006|22082099003|18002099003|261022075727099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|261021123027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	eAk8jlrZU9WPpWUN/gJk71coAMlzMnHNLOE+6CJsz0x0YdTBBP6bK6soaNuLDAxg3gag1V3GMqoogfhL60N1ao4m4CC83U89UvizPMEK51x04q/Fuiy2D1Rz0IHqHAjtoxl7Hpz4hjDwkOI+gazOlEvY39hyPhSr3XonJawIDDF0VkWPmspEHFG6PP4Q6b0mFFhWp9DHlVwzi9dxP+OZ0oVWLejjMFy1xZDUWgDbz5lX986FXnz0dLppUgvb9Ls7udWvNkzeXvLRSBanMZQrtk0wL4HbfzLBf1RZZOi2K6hLVE6DyELs0GAMkBCVEPnIm8TKe9oj4FCV5Lr2KXpXTUOJmZB68vZyKeUWi2dU+JGMFdL0C5MScCIte4j087hE18/fszd8VQC+G3LsfemtclpjwDidCNjtYfq8KXMt+PvGDw1bnK9zdRBbaiHxIyyrKozLjVvwbTio012zXGkp078+kHvjrLLeOzlocbtczJ2yvun2jeYQxno13eqFLiZdeRxVcOsai8O0KfBt3M5r+ksLKLlsJEwENLzqbldcmrg4XM1CSFUxwe6/QUMsUoKCHR3ySI3ZLvtr7kxSIuW/RqhspjtnkK3Jz55SuCNp2C3dnW7dHBjasnEfnBD7r3BIIiS22kfFC16RnQJULfigp/HJDitWSynEvu00EcMhyQ1OAiue08Cts0or63CnMpH60vCg6TPwliH0P+9bYKssh1jkEqSXEDBKXfmvSNwwWUc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(52116014)(376014)(56012099006)(4143699003)(11063799006)(22082099003)(18002099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261021123027099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?l2t8X0FWoMDjOGie8hi6lcYDCpSd375VDtm39AcSGcVKF/SnnEPchVnSbrVO?=
 =?us-ascii?Q?IH3dIN/c/pnpdcu3TkZXjZo1oWk7j1hlsGwnW1+1i62Il2knpZkGJBt4pExK?=
 =?us-ascii?Q?Y/pTE0lOT+UwCihADc/LteROTwcSQugft9I9P2C85A7pCIblxLcJaKTd6bg1?=
 =?us-ascii?Q?7Nfpebdru+vVThYdHN41YA3serwLzjl5VqFdaZ7oMHBfx1pob0yo3rHZZcms?=
 =?us-ascii?Q?54pdXa9XYXYH1UYq9pRy70a9ITc6XTK1sbORgc7MhNPxEIvLS4fbtsh/sebv?=
 =?us-ascii?Q?ST1uEgpFxdFw0od6tn1Wr2akp2JFsGC6sx8mnSF4oJf3n8zfv470U5/On04N?=
 =?us-ascii?Q?73w2iexs1pNMVTT3gNcTjcHIpD8qhk0VgSLin3x1V82YD4jG0CoVqDclIGcs?=
 =?us-ascii?Q?n09Wuceah7wF2aqfoMKJB/KOJ8qdREgxGU91EuyuOzm7A3oq7U59n/yZX94U?=
 =?us-ascii?Q?y1458S2E7Ap4PYc1SbIqqEN7r3gnZHR6oIaOnog6ZYumhnX2TGk+2CKkJEdE?=
 =?us-ascii?Q?R+wrb/MgE/752sAdaKAWFs9u5H32VgeU4uYAbPx/tSOaMbtuC/HqkWbhJmPM?=
 =?us-ascii?Q?CKreS565n0DcEbWHmv0djcwRQsai1b7xC2JX4KpLA4laTnibXFvVo6Of7rDS?=
 =?us-ascii?Q?l1d/utofTtyswGwgTcYhE5LnYSgayE8liZKiurZkdp0/m1NJDGZ7ruSKyIci?=
 =?us-ascii?Q?awiiCg2LWyRKLRNmr1Y8CQbDOttiEjF923LEAq62YCs7R5LIN6t79AQW75Lc?=
 =?us-ascii?Q?ar8t+kaQNNq23DohcjFDWEt5KVMvdRg+LleacnBI0eKCc3lLtqSQM2Q3hWVm?=
 =?us-ascii?Q?CeBfHBy3x/CejRSHeEpDfHLdLqfdufg7qNIOVZC/CUbJtIgEFk8VlWbYf0EJ?=
 =?us-ascii?Q?gMZ9Y9xAP1GurltR26xrV5N8NZbHPLbSbtO7zIxnxDAFg9RJ9rnWdVWUeiBC?=
 =?us-ascii?Q?4r6m2PIud2l6C4WRz6xX8XbJ1a4LWc2VyFIsXsEGj3lPpH8PtGKiI98iESdI?=
 =?us-ascii?Q?dB89WbGa2lwbgSKiQWk8cNdjLLCXLglyHDXIo+7EM+fnP82kVdVBqI/ii2tN?=
 =?us-ascii?Q?eZaDy9R/dDCv7JWMr4FlFaorGbMg48yB6S1F4itCnngOkwbyvlWks3ZsgaDR?=
 =?us-ascii?Q?sr5NVUWQ7ujvN/feV5LaetkYflwUu+PFwpr+SknOGTYAOYuK43iA+OFttUIA?=
 =?us-ascii?Q?T/Tc6CxR8nWpG/hVtxgiTMaFt/hpX+Ec2x2jPKgSrSD/VoaHM2sG1OOny5Jk?=
 =?us-ascii?Q?mOi9snfDPKSvs3nGkrEZAmV7A43sk7kyJfUf7kva7WUNnsnfQPM5jVt2DUEJ?=
 =?us-ascii?Q?LTd5vw61/q1TWqaj1Ag39KvRRgGyIL6muRo3enQiaHLQBo2sguxngT7RTh2k?=
 =?us-ascii?Q?4cwJq78TCATopQ/uXRJEviSP0aCiYIFzmQ69yiT3b/xej1p584/3TIpFTdir?=
 =?us-ascii?Q?bNyJPY+EwmmdBc1KEcOYv/zeKfqAxPlMGQ738tbGlUTKgvHwg95Uto5G7c0K?=
 =?us-ascii?Q?GsPiK31KXCJFdRBcmOTiWstI72AOvh4qg5AhdcWne+wHjlpbiYF3u2EqZhFJ?=
 =?us-ascii?Q?HUtVfnHuOiaHnvytZfhfWUCTJFODsl4NCRyWlQv8PHkhlCSuQiPnzoZbLUU+?=
 =?us-ascii?Q?A5eipPk+6gnVt83eYswNFlb4Qt0949gHtJ2oy9X3r0AarKrJK7LW5X286EnB?=
 =?us-ascii?Q?uYOoUxFGitHGZFOnK2QUEUW1ZUYJ41PM4quPANIUhDCQDbByRsh/BwNjKM6E?=
 =?us-ascii?Q?CJ/qNHQdjNcWNnTQRLRhnlMUvRVDPFsCwX9BGiQ0mkwxeyHlCJGU?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2de4525d-82c1-495b-5597-08df5ceead58
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:07:09.3546
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cpwvJPKFDWC60IawLXCjKpgDxngWHpAog2PXvDoWwuuy/RYO7INBAWnkwaWjl8gi1lPKHKgQIph0NCquBMsJ3ArE7KSFD5HpYZjU2YMPT1ZOzYB0Xveo5R7PCOM5UKL5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB14759

Hi Biju,

On Thu, Dec 17, 2026 at 04:36:12PM +0000, Biju Das wrote:
> Hi Tommoso,
> 
> > -----Original Message-----
> > From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> > Sent: 17 December 2026 16:05
> > Subject: Re: [PATCH] spi: rzv2h-rspi: Add support for analog and digital delay
> 
> 
> > > >
> > > > +	/* Receive sampling delay, either analog or digital */
> > > > +	rzv2h_rspi_update_rx_delay(rspi, spi->rx_sample_delay_ns);
> > > > +	conf32 |= FIELD_PREP(RSPI_SPCR_SPSCKSEL,
> > > > +!!rspi->rx_digital_delay);
> > > > +
> > 
> > I will add:
> > 
> > 
> > 	/*
> > 	 * Receive sampling delay, either analog or digital. SPCR.SPSCKSEL is
> > 	 * only valid in master mode with loopback disabled (SPPCR.SPLP = 0
> > 	 * and SPPCR.SPLP2 = 0).
> > 	 */
> > 	if ((conf32 & RSPI_SPCR_MSTR) && !(spi->mode & SPI_LOOP)) {
> > 		rzv2h_rspi_update_rx_delay(rspi, spi->rx_sample_delay_ns);
> > 		conf32 |= FIELD_PREP(RSPI_SPCR_SPSCKSEL, !!rspi->rx_digital_delay);
> > 	}

On second thought, the RSPI_SPCR_MSTR check is redundant: conf32 is
always initialized with RSPI_SPCR_MSTR a few lines above, as the driver
only supports host mode. 

I will drop it and keep only the loopback check in v2.


Kind regards,
Tommaso

> > 
> > This way, the code fully matches the hardware manual.
> > 
> > 
> > Please let me know what do you think.
> > If you agree I will send v2 with these changes.
> 
> OK to me.
> 
> Cheers,
> Biju
> 
