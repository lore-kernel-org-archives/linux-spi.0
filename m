Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797525375;
	b=Wsrs+j75noMpSd6a8vLPDgihVmZhLbOgo7ELAd7hkuDJAFN5rcMBY6p/Br6tgkqiKgtY
	 /Bmv+BIiCHHPoJBuwt4ZmyRCZiNVQjspzmAFV2y1q32hWUp3jemrj9U/m3+R7TR7G8IUt
	 raRNyt2esFY/gmI3bQGuCjO4HErPQFPuwTry9hovh6/MBreLjgJ/wYhQbUTujRTocLGb9
	 cBkMwMpq2DMN8+nG1fYsdRiKNT/tQty71Bsoji6FnXqWwsPLffCGA46DT1wygldTIJ3mN
	 peONH9BB5gpzGLMnLXxG//GBn5OzHlTyX7FiBA2pOoScedt6ZjUdYvPzu8NsfwJpabg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525375;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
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
	bh=hjkj5WRCH17pyccZ1VV3PJXYEsKP8+jQyK/ZA/P4DD0=;
	b=bY22W0qCYambJ6eyCPWoyF4iXbK6AlFfN4y3+ia77TGjtL7s9A+xTQfkzGNCIIGaz0He
	 m6QE86CYGaU5GOLfK2v3qAVBY755qjmi/nv4HsPVKBEcPNzyOeMajdq0HInh1/WYCXI1G
	 83Uaz3M7vudZOu/M4r4QL1JukaX0vo2W+IbZa8XULfUXDrVAdReU/K7ztjegs1ekq9lh9
	 S+Jdp7QCnCEVToIuEPTKJuweC1h7OclCLEFzaf8ISZ9lFrff1msh9aUOg4ae/JHbQuEWg
	 6xnB0toAkHxrSt6CRYU20wvSmStIdk12DAlO7XUVv2HQynJ1n++yPryr9bKNw+hq3OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=CL7jfYiD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.42
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010042.outbound.protection.outlook.com [52.101.228.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A77606A329;
	Thu, 17 Dec 2026 16:36:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18A77606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=CL7jfYiD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cxtkTOWcXHz/sTXm/Yw0faTXBLomfJdXbfdBC0pCnbu3cIpAiqkG9IP2qfY8zybHlHh9jO06qbP2EsfNaY62dTs1Xl1lrhlT0urmo+vZ5XrommLr3wAFF6O465Vmi4tPO97sdxPuxuD5I6NoW3CGMTVtfP3WrJHYsLJ1vzYcNre3d2N3KXtjfAowbnz9Kvq8+Z00R4LX6PnwDieadIM9OTra/wUAEF1OY9fl5LFPOUh2QWZksU92tcfqnBFZ6+KPx+AyQy9mqNirJ4Cz2xL51ChPJovhy4MLBhwgBgfw82dRKv4Tf2jfE6WHsTDET5pzAgS379EnjPAWBtPyJPXYsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hjkj5WRCH17pyccZ1VV3PJXYEsKP8+jQyK/ZA/P4DD0=;
 b=TPXICwMPZqh7Bs5Z5wkOwGn2DcMOYlCcHlg1a/CWjjF48thFP5DJ9ItDbuVRshVcbLIxTuM64lfIkuW/VmOW2iQSCg7bG6+D89p84lZwitD9f4UFq8UziU7GCO4bi0OunniU6XJNQNnUwhkbSFK8CU2WGNEv/FW0wlaSfIsBWS2XTgvb9i8YlOCHjhoNbAQqxB3y9xJdi6dYSNhijZQu2Eg1C5K8NjT7SWK84Fel522hiXE33v7vJMia1ki9W6WytzcGKFWg09tccQ6tP6w0OTwUJUxsYFy0LiYtT1VjTFAf8FPp0jm2Dc1OpOhqUJ6PM3mI1rgyuUP2OhmDc8pITw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hjkj5WRCH17pyccZ1VV3PJXYEsKP8+jQyK/ZA/P4DD0=;
 b=CL7jfYiDx5alGB2ossSHuTQv7Ljx+TnLIb9G0IwUZO7u21biW6PL66F2AYckuOgUVOzZMka62XOPmYJ5KHWBIkC8OObmMNfusY3c4fNq2sgGTM7hPAUi62OmYU3f/6ie+xVt4c5V5oNeLfKhvDquYdihmtB6CDCyejS/JPYhUYI=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TY4PR01MB17012.jpnprd01.prod.outlook.com (2603:1096:405:332::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 16:36:12 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.018; Thu, 17 Dec 2026
 16:36:12 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
CC: Fabrizio Castro <fabrizio.castro.jz@renesas.com>, Mark Brown
	<broonie@kernel.org>, "linux-renesas-soc@vger.kernel.org"
	<linux-renesas-soc@vger.kernel.org>, "linux-spi@vger.kernel.org"
	<linux-spi@vger.kernel.org>, Tommaso Merciai <tomm.merciai@gmail.com>
Subject: RE: [PATCH] spi: rzv2h-rspi: Add support for analog and digital delay
Thread-Topic: [PATCH] spi: rzv2h-rspi: Add support for analog and digital
 delay
Thread-Index: AQHdjXuqYlbBa7FclESIx4KYCHXNULdf3fwggAGH5ICAAAg24A==
Date: Thu, 17 Dec 2026 16:36:12 +0000
Message-ID:
 <TYYPR01MB6603210CE884AFBDA1C508DB865D2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References:
 <20261216-tm-ssgrlpcsrc-3117-rspi-analog-digital-dly-v1-1-e8e374234214@bp.renesas.com>
 <TYYPR01MB660357E4702D7390255D6AD6865E2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
 <ayQIQzhOIShX-Ygu@tom-desktop>
In-Reply-To: <ayQIQzhOIShX-Ygu@tom-desktop>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TY4PR01MB17012:EE_
x-ms-office365-filtering-correlation-id: c1edf1ba-02d0-47fa-b4c2-08df5c5bdc9f
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|22082099003|18002099003|38070700021|261028144727099003|10067099003|261021123027099003|261009223027099003|261026121527099003|261022105027099003|261026140227099003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 zI3Mfjlcx58Z+OoP2zRKBAyRtpf6zI+zRXEgVKUiQ4oH/nOBGqMXGbdoQSpsH0kzihuKS9rm+VOybh/2IKQaUmgON9/nO4ndNiGT0ygpAea1qN4Boj0uly5I1J8FL+o9/1vvdkxDZnLQmyfI+izIYqBfmfV98SrVs8Eov61OjDUYN0P79n15mjtMN9T98OrZsBcj9eEYE+ZEx8HJfoUMZJvgCDmA89HynITN4Vlj3s1M/V78yz44mpUR+6l4+W4Txf7D71lqf5x2dVLWQ50tYs7z/7ZDU2HVHVFXtGI8ssNCpZ9ZCCdccj96Vlk8aDQ0aLL9kzxSsXT0Foie33aVrGdi9hJ7j5C3Qtj3uAGthPY7wbIjqG71xd3gV4ih6s1zjNS8AJZOYJ9Bd1e/PDU+28AsHcjMgIK4zmuXkMhsC+F1MMHjF1jgmlJ+GILuZA5kRUt9tW350g4ye5FR8xElKdH9Q3RwKmbx0nW2GyB9sVEo4ll8trzOBNpY8L1oUvT3FUl/7WMlA4f5JvDP9Xy8q2CTZPH3RNgkAD1OKnjxK4hr3v13/k3GD7T6TTSOpPvAaL6H/428g15xI6wdDPXqSzOnzSIc3urkTaOE0eWJPnnCARBqAGqtONnVJAWk7YrDJylZ3WIMlL3ly1LFdeV2Gk9w3j/46+yk4ROGO/d2JEpUGI/AB/9Lv95KdtLlrFiWDK4pH7e8iadOZoNHNFCerQasyE++Okw4a2wlTcuZ6H4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(22082099003)(18002099003)(38070700021)(261028144727099003)(10067099003)(261021123027099003)(261009223027099003)(261026121527099003)(261022105027099003)(261026140227099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?mghG5gZ4xJLEtqtzBxZYTI6u+D2K0QqBCuQQX21K+mdsbnQxv2pVG7p7IAIu?=
 =?us-ascii?Q?/UC57f4wVeD099eESTbRDP7AejGNXFaKvWeFtY2cBdXZMcT2+ruxBR7Jc9OM?=
 =?us-ascii?Q?/kLrpCPYuCdSDkXSU3y0TCFl/9O5gTQ7nhBKjyBwvieiSpj6z7+W8ulE/y3G?=
 =?us-ascii?Q?h0ye+vddkBEVPD4UyeP6CPgfL5+oNWy2mbsk1Qn2FpgsLfiH4g7bce0klU/x?=
 =?us-ascii?Q?SezvOx+l23KllqPGWR9xiCwpKb8jfEltZtZokOm4UjL+7/EV3HigcpwKWfp0?=
 =?us-ascii?Q?eUe4uMtUANX/uFetZtUzAWfZlaKRTiE/tBRlLddyYM8sRkTNVzexh1v7nof8?=
 =?us-ascii?Q?mITZuQ+h772+QmoVVyBbGffGlyFfi5VObNUCoIKtrPBCKmW7Vrg1Ii6aESvZ?=
 =?us-ascii?Q?8xT4ruyCM4RRWT0gWNmeni9fiS/iuzEBULlEGlJw6ocVtxWZWbYdgUMrt+du?=
 =?us-ascii?Q?qZy/c2Jo2urIIBB5uXanjMVtq5sXLFZhh2a8SGpKqDCXEp88uWRL9V4lyl8s?=
 =?us-ascii?Q?fYtBpVZjlh7Yx7C0N4xInB0yyvuMSOzOz1ZanX9w1Tro+pqqLx/EvWEI5Pgw?=
 =?us-ascii?Q?lPIXN/ae9/OcYrc6NpBDY/9iYjo/ln4NfuSyeh+s3q4KEiOdCACXMfLepkNd?=
 =?us-ascii?Q?UoJu3bG8OIGfEX75aivczjRUBxyEu1qNl26LfyO0GamDZrbUZM3Hxqqbv53W?=
 =?us-ascii?Q?2IefxKmFlf27vNcCwwmENQBoJQM7QIE0/TgzzfN+P1X2YzNTKOcSKO64HmQT?=
 =?us-ascii?Q?KVwEFX4Pmodbl3gtVhRW3OETNxiuYOOaS02v95hdk5L8QHEQHL3xdU3mwr1n?=
 =?us-ascii?Q?2/uOhKbewDZ0akFNKCAo05NsOqtfc47JPqfxTkJdxaNCi2AhYLwJqwRcBXtX?=
 =?us-ascii?Q?nxB+jgsageH1JjxYKKQbzDgPDetbXc0e8Il8bnJXWyfVpqFpIlkjQZoWGKKJ?=
 =?us-ascii?Q?fW8YOVyDwHWkVoAYqXJBeKIFIOPLPkePJ6Tuku6DopOaa/ehT+3bVm9Owo5S?=
 =?us-ascii?Q?7jba8yBw2m1UU4N4mlSsro+Fjbl0S2pJhh1GYxgLQHbgL6UldIpyaIE/9vI6?=
 =?us-ascii?Q?jehtRo0t4q4T7j08052EcvZWzqZdNhHPP1I/oMRVBRP0qC3e8JDvbZ5R23Gf?=
 =?us-ascii?Q?h4Vi4qYF50OqvM5CumPfRDk+jibOBWazr71BbVuowuN9jYwny3YEWE4hwWbw?=
 =?us-ascii?Q?bERFLPvC3Dp5E7xt8FcY4aobC/Tdn3m05Xk12tE5Cck96yGmDOuqMFm7LzYf?=
 =?us-ascii?Q?qa2HKdvk/QKNhIrjOoMHE5COqT6NITUwgMyEXos2wVLPbyJ2mDdP2LN/HFaR?=
 =?us-ascii?Q?Em5ffXV3FAZH0nKBTCFLTAr0ln0j2yCEMg6yXono8hHu3jqq8CNkwb0tX7WU?=
 =?us-ascii?Q?8z+cqULtk3EEZR8zsdSjUg9EjxpLdyQk27DNbBfdH1i+ROCSzuT15MrzaJc7?=
 =?us-ascii?Q?Hl0JQq9/CrQ5Aepp1qw8dJMweK/2y0Kgj+9icNN67C9GPlVKsJAyOcJu5lY1?=
 =?us-ascii?Q?a5u8z4gljdYhpCDkI+rA8KWSsNFHlmNQEDMQzOp7BuQZcOh4VsAlCxCdGRMZ?=
 =?us-ascii?Q?8RXAjmA98lfboZDvL/dEcPEXZ7FDpyyCUWTDlX3XgsI+yewEBL5x9aeFZruH?=
 =?us-ascii?Q?fWQh4ZTMh7u2z6scjmb6Fw+mppXICAGQRK6ftTqudbzi3tpKODeFxw0Yfykh?=
 =?us-ascii?Q?BSRAdEkwY1LxgKjPNoT8C8KRVa6SEcGWwx1B+vYQq+y8/lhSQFONvmQEN1ZE?=
 =?us-ascii?Q?66Som3GWrg=3D=3D?=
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
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c1edf1ba-02d0-47fa-b4c2-08df5c5bdc9f
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 16:36:12.2596
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: x5yLabS0+2EF1TIPczHdBGKm/kVXuw/mcA1JUBTVPnIRbjJyjljCi82bmQG0MZ0rt3eUJ6opLU8ZF9SZ9BO8VtoAq0nFOsEYVmn2kGw4zEo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB17012

Hi Tommoso,

> -----Original Message-----
> From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> Sent: 17 December 2026 16:05
> Subject: Re: [PATCH] spi: rzv2h-rspi: Add support for analog and digital =
delay


> > >
> > > +	/* Receive sampling delay, either analog or digital */
> > > +	rzv2h_rspi_update_rx_delay(rspi, spi->rx_sample_delay_ns);
> > > +	conf32 |=3D FIELD_PREP(RSPI_SPCR_SPSCKSEL,
> > > +!!rspi->rx_digital_delay);
> > > +
>=20
> I will add:
>=20
>=20
> 	/*
> 	 * Receive sampling delay, either analog or digital. SPCR.SPSCKSEL is
> 	 * only valid in master mode with loopback disabled (SPPCR.SPLP =3D 0
> 	 * and SPPCR.SPLP2 =3D 0).
> 	 */
> 	if ((conf32 & RSPI_SPCR_MSTR) && !(spi->mode & SPI_LOOP)) {
> 		rzv2h_rspi_update_rx_delay(rspi, spi->rx_sample_delay_ns);
> 		conf32 |=3D FIELD_PREP(RSPI_SPCR_SPSCKSEL, !!rspi->rx_digital_delay);
> 	}
>=20
> This way, the code fully matches the hardware manual.
>=20
>=20
> Please let me know what do you think.
> If you agree I will send v2 with these changes.

OK to me.

Cheers,
Biju
