Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796009560;
	b=uQj6oM5ASMHjnGbttN5CF+Xkd1L6wnf/qaUNvKNrgC2TIhUGueDOiz0QogYfzgQUCo7H
	 65UtJg/V3NkCGFrqel9zqWc7+SB7aniksX2l/8UwtwwsWEEE19EOvlL9JnF/ZAhr7YINb
	 3dXuZ6p6Oz6SmhN9E0J/C7/Ks+QbOiWRmxsv2dCQCZMHkGjofQ4XdAnnVE7LY0SbmbR4z
	 mt/Zjvs0r6VilyRVQdr3015yrAmvEN2U6e0n+ZOrxxKxz6z/vKMfmNRTdfW/VWMpnGUqM
	 rTB60Hw5I2Thl3h3hxRcPp2T5s4gGnm0B2x2OLs47omQJkiU7d9gJbbo36yjiL3tOEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009560;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=HTkTCSOAU06fLSoOgFlobxnlJPwy9cHOSVrJeqsRP9E=;
	b=HMRDOajLatxUyn4c8uAIJtsS8Mn/E66MVA/6Pk7OnJel1FvHEjPWikIKtrd9szCr5FH6
	 JRZHfwmAzuaPpiWDrctcVcxbwwgsdxajyWQmsn8qgj7eApYfc0GYsWDyz+LUaD3KUPIX7
	 +4B3KQutGtHpCRv3k/n7njXwvjjRKyG258bciLfC57xjmTUNHzYt76m2dJ/5CbjLW17JP
	 vIN4t4Tr+TS33gXzKGIXl4P/CvxBohJik+qJGoM9gnMLsFDCs8aTAUGZm0vxQe5CGZWaP
	 lU8fZSDO5UCMyC+bwQMwn3Kozl4OHsrwMll0Z62CcGpzNpVKCmrPeA8sdjeOl5J2slA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Ruxpqqoi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.50
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011050.outbound.protection.outlook.com [52.101.70.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB44606A31C;
	Mon, 30 Nov 2026 03:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EB44606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Ruxpqqoi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YERdtBWz8REIzCorCErhVLAMrdEj0INUQ662NuFPH6omQxygk7yzMk2EomNcPi5zr6UMrcjxYu0JhuZX3B1rJkcgKq8a9Z2Sk1UY4//gC4r6yGbGF45TxifTW1nh3x/ihn+ZReVrL+W0LU1MGxp0a6x0w5PEB9ccNp95YhRlBrCZZjfVkO8dLVZ/t5nKSfPxn8euFbknp+d0vWZxqm2/3cG4msNrmsSWill72BZYBjNwOo5vULiPehBlDc2cpQJYfXaXmlGAsxMOfhbEWjpa5woV5hNBNMMGjeBtCo0zjcBuV9bD738NSD3uy91SLvL4BnwxSoA15cjyS5tO8FXvtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HTkTCSOAU06fLSoOgFlobxnlJPwy9cHOSVrJeqsRP9E=;
 b=yIVyBcgPDGJpUapUQLhGnUhok/m8H2xoW6ZN+bf+8vomxEjrvOdXT7nVamq1PMYYYJtHkQadMcjYWPEXo2tiPFQ5NLmTmOhkY6wS6f6TTzMRevfebFAvtYSmF+pxp9He2XIgu+gPBrAUdpoJJiimU9TTDvr18wsrJnw57W6BppXDNjCSGuDfIZ1quAJbMON1jTlvcqzjXC2aJ/GCfG6fPFTaBHOg/P3AviOzTt1CJpYyq1CTlfonyk5xWGLYHkN2cnxSD0P/eXA97NN7YdgMoAhMeMrXOjA9VQowcTmJhVwth+DmEgC4pj+dx2sluPrmTKL33IdOZFb11BDiZnBSvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HTkTCSOAU06fLSoOgFlobxnlJPwy9cHOSVrJeqsRP9E=;
 b=RuxpqqoiSHDAi/YsfsQpK1J7c+nIP5ZRlxwzHoFp4ZzMb4Kgfdwa30MMhRO8M72BPWlFzBf/GJLRvDFiMkXVW0d2VWci42Ia9DasIBDfx6zJCDvgI8hQI/fpkkzRe2Et2H3Wo5NUjLnSNE51CsKSJ0ZwKAazUc5syH0o8WpY2nSGiLET3dTX8WG9UhjtBC9mGh0OD8i2dl+cMS+/jwp6wkq0opduFxVJpmliHVQsNEWd9W/9N3qrxpLxSJkmyZbT7b+vbl+WKdgsSkdkogzDeK5jaPxr0tybl791TL3YtytSIUX3bFgf+AqxQmuRYohVOSxQVj2A6kyOyleGD+zXGw==
Received: from AS8PR04MB8820.eurprd04.prod.outlook.com (2603:10a6:20b:42f::13)
 by GV2PR04MB11167.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 30 Nov
 2026 03:32:33 +0000
Received: from AS8PR04MB8820.eurprd04.prod.outlook.com
 ([fe80::35d2:bfbc:a06e:fcb]) by AS8PR04MB8820.eurprd04.prod.outlook.com
 ([fe80::35d2:bfbc:a06e:fcb%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 03:32:32 +0000
From: Bough Chen <haibo.chen@nxp.com>
To: Lee Jones <lee@kernel.org>, Han Xu <han.xu@nxp.com>, Mark Brown
	<broonie@kernel.org>, Boris Brezillon <bbrezillon@kernel.org>, Frieder
 Schrempf <frieder.schrempf@kontron.de>, Yogesh Gaur
	<yogeshnarayan.gaur@nxp.com>, Suresh Gupta <suresh.gupta@nxp.com>,
	"linux-spi@vger.kernel.org" <linux-spi@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH v2 08/10] spi: fsl-qspi: Propagate clock errors from
 fsl_qspi_select_mem()
Thread-Topic: [PATCH v2 08/10] spi: fsl-qspi: Propagate clock errors from
 fsl_qspi_select_mem()
Thread-Index: AQHdfoSa7CCLsyLKykmT4disS2JmCLdF+Xeg
Date: Mon, 30 Nov 2026 03:32:32 +0000
Message-ID:
 <AS8PR04MB8820447FA927F9EDDF7D478E904E2@AS8PR04MB8820.eurprd04.prod.outlook.com>
References: <20261127153158.2969573-1-lee@kernel.org>
 <20261127153158.2969573-9-lee@kernel.org>
In-Reply-To: <20261127153158.2969573-9-lee@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS8PR04MB8820:EE_|GV2PR04MB11167:EE_
x-ms-publictraffictype: Email
client-request-id: b50a0d40-e5f5-47a3-a010-12879ebf7593
request-id: 510b892f-9c42-4e04-92c2-08df4e9291d4
x-ms-office365-filtering-correlation-id: 510b892f-9c42-4e04-92c2-08df4e9291d4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|19092799006|376014|366016|23010399003|1800799024|4143699003|18002099003|22082099003|4133799003|921020|10067099003|11063799006|56012099006|261028144727099003|261102123227099003|261009221227099003|261022105027099003|261022113327099003|261009221727099003|261022075727099003|261026140227099003|261026135527099003|261026130827099003|261021121427099003|261021133027099003|261021135927099003|261021123027099003|261021130227099003|261026121527099003|261009223327099003|261009223027099003|261009220027099003|261022115727099003|38070700021;
x-microsoft-antispam-message-info:
 ogf97Rz85lk+X5l8rYUvak2JyGq3SkNy/k89+AY1/lilqyi2YdlAO4lQGeAz5Z9JWjsF3jjPWWehdq+W8OPriDOMWOgufs9LD26c5vu4i/ji2abV3+Uu0e4esl0d2FXBDeSuoXQzusYw9CP+8h0kkiWhh9i/NfOZCRLWjM11Sd90FpS4DkED+G5ifj5MhOiTtwT3Bw2hXMxAHYDOtPR5KMt2b275iV++qDGR2swJaDa9MqybSgD1TKcumSfK7WMxtU7N75l0FlI0BQN6+Ck1z7TFJ1V61Tlk6cbyOscJD1t88Ik9W+Z+qVSLFk36SkpQ84tCYBXUg38hCPCu0Sx7wASGaE+iiP2ZoU8bOjFry6gspzqz9PEvfFZY0ACDFUbROJWjXlQUryiX7HzYl3SmTwMxXH6OCAn3Z98fek3gduOZN8qhtpYkhAqcrh62pK2aWoQrR4jpo6kedrL2fButRb+6jvsdvxmEYEOJZ4d9q7/p3V8jb5Nfr4LzB6ocL2/PRV+9pMuuNfRunZXfUoO5vJmbGwyAWJOfvsfcPUmQa28Hk9fS56KginmnQ+7RNkP71rkRVH+FgtzWmiW3f1BKDxywfsRXarFvKkhBMlz+WA1JcWx2qZ3e7OyvJltXX4/6hJ0sT1Jo+BQWh8jfr5v7bCRuWw5A9/mhcXcZjpSNEiw9G3tXcroF498/vYE7alXV
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(366016)(23010399003)(1800799024)(4143699003)(18002099003)(22082099003)(4133799003)(921020)(10067099003)(11063799006)(56012099006)(261028144727099003)(261102123227099003)(261009221227099003)(261022105027099003)(261022113327099003)(261009221727099003)(261022075727099003)(261026140227099003)(261026135527099003)(261026130827099003)(261021121427099003)(261021133027099003)(261021135927099003)(261021123027099003)(261021130227099003)(261026121527099003)(261009223327099003)(261009223027099003)(261009220027099003)(261022115727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?n3d4hPpnQ0OuuKogcaZ+GQxLIlW7EuaqToMWuPJzjgBnn8/Qnf9gAo7YNNj3?=
 =?us-ascii?Q?lPiuG3d2g3xL0zYwNbF1FEiaDMc8othyEUpHIMKc9FIoDVNtmoFiF/C5f0up?=
 =?us-ascii?Q?fn848K4LklyEBHsaoSk50GW1nV+iHQf+vunx4cHiKAOAFzJ5Ascxx9FSIHG4?=
 =?us-ascii?Q?aq0JFSXqWdrfQHA0cKH0e93ZIxoeE1tx/u60vU3w5QYOHhRZQz+iFfuO+m6H?=
 =?us-ascii?Q?m9rhd1wIA/sISK1ycZY7+iQZ75M9mFpXO0rzpmznrSqmVvyBGW/L9ihK6ml3?=
 =?us-ascii?Q?sXgqo+SG+0E2Q/Y5yyZiPMa9U7uK/Lw8mYjPqNYvdO0ya3TA2zRUcB8JTgIT?=
 =?us-ascii?Q?FntQGgdL0/lDZBaKPewar91EKfLNIH/d9OPi/xrJbAfoCQ4ai9lOqyc5RwSU?=
 =?us-ascii?Q?jAs+X/iAYg3isK6Oi1E75R+9wj2RgAHsVZNXJag+GjhjVUq4OgDPAs2a8DVh?=
 =?us-ascii?Q?XBiiPqrNr/DyTmsqHGrV2X3xp6v5DbKErTZqFpfPF3DEvvneM2/tXUos7jgG?=
 =?us-ascii?Q?lu7yRp3GBUm7qj0BAya4auKrjn7eZVTFI4h3robFgZX4LfhxFSWDYej2cBq8?=
 =?us-ascii?Q?wPJ912iMHU6YCawFvjUwRcf8kaPYWn0/00TG9sTyskR3IHHmFvjBwIGF9SdX?=
 =?us-ascii?Q?7gSNbOPv+Wyt4xCe+mjXC+H2G4D60CL0L4O3ayUgkPNc8/XjNFeaACRSx+DM?=
 =?us-ascii?Q?zbZvAA5cYubf9wFI5RirgMhm6CmBLA3WjwU8k9sb2PhoDUV7r5v5Imx6hntb?=
 =?us-ascii?Q?R+SdbYXAQ+bHNAJOhIFJrcSYlSPtOGvIPywo4DdrFFeik5i71bsVCtW7P7xP?=
 =?us-ascii?Q?X5YauALkzSt6tXdqtbL4EcpDztNclinkCeBCv03XjPcT8OErCor1aj525CDG?=
 =?us-ascii?Q?hYl3DN4raVBui+zWq8gnjSpKxzpzNZvO0hLHzF0efQTtfYDtp1gHrfO6TKyc?=
 =?us-ascii?Q?LS4LrJRPGZMT1ub5G2f5tzdzjKPJA7MRyZpxPQ+0VIKyGZXfsnWomXgRH5Ny?=
 =?us-ascii?Q?903YRYUyh1DyfYwUWTCm2Q5pPQdlCncgIB1uIGGJtCNqBaF7RnZKgDMnOIkT?=
 =?us-ascii?Q?lR4CCrwU7NuyMbc4+1FC2LlStJPEojpp2TlsC3ihqhzoZhRbISxZ3P82x3Pm?=
 =?us-ascii?Q?DcA9gUxRjlPFrceqrJV/YLM3WwGMK83sPWn9tWXvfDVAwg4urewq1LZjSsDq?=
 =?us-ascii?Q?pvB/xKT06fAFco8F+TUkAVW2KPoMQTvWSdmAUNBxzdAkk31VNSLaPkrgLkHH?=
 =?us-ascii?Q?YmmXCTo1OKqWdrFb2CwQ2TTGEFbnpQj64F+Sb7UiMFWtvdHUD8veVl3ufx+i?=
 =?us-ascii?Q?w47GrKt5Jz4QTo1ePE7QOIy9RUSCP7y6hULV2IcHn2p90WQEQVLIlppWnA8f?=
 =?us-ascii?Q?ssQk4nb8Q5N4g1dlNE0V4MTVLCPDcXcBD6vL983WQmgowoC1+lk9J8Lw9oQQ?=
 =?us-ascii?Q?Lq4b46jYIcIqlyCOyMsqconkjNd1KXMY36pFzAk0XEklT2Mkk7/pUEUmY0pI?=
 =?us-ascii?Q?Ip0PjqlnFx0wJ2d+goeWxEN3fp4dMtY7oLonWVkODGTnqmo+EGW7pbl9XsTG?=
 =?us-ascii?Q?nBNwZm+qDQ1ZGbpswNlZjMN24zyoGa5MQILEV2Wogqg+WNX1fjorjyi6sTta?=
 =?us-ascii?Q?173NEs58b2iphOyHp1gxMDDzTMSuC4o12yB/pZq0DXvgMQUpGatDCwE3D+oN?=
 =?us-ascii?Q?EcR0ZWbMMWBPXC8LSz3dagpVCGwc/om2gwTAuFFpMgIdCpBu?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8820.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 510b892f-9c42-4e04-92c2-08df4e9291d4
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 03:32:32.8334
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vSJfI7yfJWsffpIoLk09bmB4FAx8Ff8qxUOC3JL6zzvci1vWLKA/m3yeN2PEHPiePN4U+QFW5+zsHwCDA8vIyQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11167

> -----Original Message-----
> From: Lee Jones <lee@kernel.org>
> Sent: Friday, November 27, 2026 11:31 PM
> To: lee@kernel.org; Han Xu <han.xu@nxp.com>; Mark Brown
> <broonie@kernel.org>; Boris Brezillon <bbrezillon@kernel.org>; Frieder Sc=
hrempf
> <frieder.schrempf@kontron.de>; Yogesh Gaur <yogeshnarayan.gaur@nxp.com>;
> Suresh Gupta <suresh.gupta@nxp.com>; linux-spi@vger.kernel.org;
> imx@lists.linux.dev; linux-kernel@vger.kernel.org
> Cc: stable@vger.kernel.org
> Subject: [PATCH v2 08/10] spi: fsl-qspi: Propagate clock errors from
> fsl_qspi_select_mem()
>
> fsl_qspi_select_mem() returns void and silently gives up if either
> clk_set_rate() or fsl_qspi_clk_prep_enable() fails.  fsl_qspi_exec_op() t=
hen carries
> on with the operation regardless.
>
> When switching between devices, a failed rate change leaves q->selected
> pointing at the previously selected chip, so the operation is issued thro=
ugh the
> previous device's SFAR and AHB window.  If the failure happens on the fir=
st
> operation, q->selected is still -1 from probe, so those offsets are deriv=
ed from a
> negative chip select.  On controllers which need the clocks disabled whil=
e the rate
> is changed, a
> clk_set_rate() failure also leaves the clocks off while registers continu=
e to be
> accessed.
>
> Re-enable the clocks even when setting the rate failed, return any error =
to the
> caller, and have fsl_qspi_exec_op() abort the operation when selecting th=
e device
> fails.
>
> Fixes: 84d043185dbe ("spi: Add a driver for the Freescale/NXP QuadSPI
> controller")
> Closes:
> https://sashiko.de/
> v%2F%23%2Fbug%2Flinux-719261ef-312e-4a94-9a84-
> fd42a411bee0&data=3D05%7C02%7Chaibo.chen%40nxp.com%7C01c8ea5e100b42
> aeddd508df4c9bbaad%7C686ea1d3bc2b4c6fa92cd99c5c301635%7C0%7C0%7C
> 639313903890778872%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRy
> dWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D
> %3D%7C0%7C%7C%7C&sdata=3DyIbMbFKrgOd4Vx0kE1Hl4B7JoYmlXtVsoS8L7KHpA
> 4s%3D&reserved=3D0
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Haibo Chen <haibo.chen@nxp.com>

Regards
Haibo Chen
> ---
> v1 =3D> v2:
>  - Rebase onto spi/for-next; no functional changes.
>
>  drivers/spi/spi-fsl-qspi.c | 26 +++++++++++++++++---------
>  1 file changed, 17 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/spi/spi-fsl-qspi.c b/drivers/spi/spi-fsl-qspi.c inde=
x
> d2c2090442f8..30f39adb5a6b 100644
> --- a/drivers/spi/spi-fsl-qspi.c
> +++ b/drivers/spi/spi-fsl-qspi.c
> @@ -546,15 +546,15 @@ static void fsl_qspi_invalidate(struct fsl_qspi *q)
>       qspi_writel(q, reg, q->iobase + QUADSPI_MCR);  }
>
> -static void fsl_qspi_select_mem(struct fsl_qspi *q, struct spi_device *s=
pi,
> -                             const struct spi_mem_op *op)
> +static int fsl_qspi_select_mem(struct fsl_qspi *q, struct spi_device *sp=
i,
> +                            const struct spi_mem_op *op)
>  {
>       unsigned long rate =3D op->max_freq;
>       int ret;
>
>       if (q->selected =3D=3D spi_get_chipselect(spi, 0) &&
>           q->selected_freq =3D=3D op->max_freq)
> -             return;
> +             return 0;
>
>       if (needs_4x_clock(q))
>               rate *=3D 4;
> @@ -563,19 +563,24 @@ static void fsl_qspi_select_mem(struct fsl_qspi *q,
> struct spi_device *spi,
>               fsl_qspi_clk_disable_unprep(q);
>
>       ret =3D clk_set_rate(q->clk, rate);
> -     if (ret)
> -             return;
>
>       if (needs_clk_disable(q)) {
> -             ret =3D fsl_qspi_clk_prep_enable(q);
> -             if (ret)
> -                     return;
> +             int err;
> +
> +             err =3D fsl_qspi_clk_prep_enable(q);
> +             if (!ret)
> +                     ret =3D err;
>       }
>
> +     if (ret)
> +             return ret;
> +
>       q->selected =3D spi_get_chipselect(spi, 0);
>       q->selected_freq =3D op->max_freq;
>
>       fsl_qspi_invalidate(q);
> +
> +     return 0;
>  }
>
>  static void fsl_qspi_read_ahb(struct fsl_qspi *q, const struct spi_mem_o=
p *op)
> @@ -682,7 +687,9 @@ static int fsl_qspi_exec_op(struct spi_mem *mem, cons=
t
> struct spi_mem_op *op)
>       fsl_qspi_readl_poll_tout(q, base + QUADSPI_SR,
> (QUADSPI_SR_IP_ACC_MASK |
>                                QUADSPI_SR_AHB_ACC_MASK), 10, 1000);
>
> -     fsl_qspi_select_mem(q, mem->spi, op);
> +     err =3D fsl_qspi_select_mem(q, mem->spi, op);
> +     if (err)
> +             goto out_unlock;
>
>       if (needs_amba_base_offset(q))
>               addr_offset =3D q->memmap_phy;
> @@ -725,6 +732,7 @@ static int fsl_qspi_exec_op(struct spi_mem *mem, cons=
t
> struct spi_mem_op *op)
>       /* Invalidate the data in the AHB buffer. */
>       fsl_qspi_invalidate(q);
>
> +out_unlock:
>       mutex_unlock(&q->lock);
>
>       return err;
> --
> 2.56.1.839.g22a8290db9-goog
>

