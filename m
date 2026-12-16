Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797440115;
	b=mINTKtm5eTBXOJgjShippwxzrZm+nCaaNRGJkGeE2cnxcRO2DTugiUxPPYTap+HTVD8v
	 L3uUXl+34pF9t7jwf4Oks312Dstc41lXiQsxXMsli7aV4wmO7t1XrGxQym8q8q5Rz91Vt
	 cqVkh0Ymd18T/is1VbObuKMP6WBoJdrlg3vAH+3o31ns/mpfUgnx02L9iv+fH7BSgm8w+
	 vs+JoYu0/MtZ3i4jb+o9Z377gzSCJWHumDdHGIwnxWIzpO5S/kv/fXwgvYKEqECDfEi8D
	 iLdB4H/uE7xyW4qntDMk+r+oBRcbWH75ORZ+DW3L8BIzF5V1GiKePY9DIX3s67fNzpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440115;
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
	bh=zHPt4Nz1mEg4juVXvM2cHHQbLp6JNdWwkmTo1VuLYAo=;
	b=hMmRcYKs6cJmaIycT/mOfmJwaE4fw1LQJz3dwIaVB515aKfQyHQ+PMJnQTRtwBjvqqz9
	 Ravy6/JDvZgU0JCuQv95SqHpl2x5Gv+ppUfDliDLGXXSlaUVKiFlpV4c25Uq/ubYs8eiJ
	 28dRp/GL0QVVfn6SuffZtHXH7RwLLxXNtJmW078ZkO1XzQkBGk3luMq+zHNJfcI336EES
	 HLEMiwBEbxfVgRLcuqvSUG79j5c9dsiOg+NZLmGKMa0sGaeXYmykqpgjpVUFS9R8BWb9K
	 b9QNVVVINeAvNd++Hi8PW0eNjg3T7/60xN7PRmZzcyfsbuYdf6HKY8fzLWmSjicbR3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=g8MRXGDc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.52
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011052.outbound.protection.outlook.com [52.101.125.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04615606A322;
	Wed, 16 Dec 2026 16:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04615606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=g8MRXGDc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YxeIUq7fEGvK/ZRK/f8WwIvrO5spwVHPqJ4LFsjnTwmqJs+mXrJQ2E6N0PpVFoIInfXqyUlRtdA54BVruDAkAhkviOccDIFVl3ZKslCtH/bNSpHQi0dXVpRqt4TjQSGXQzNtVImiyBNJD31+w09IkHgc6tFA7knozel8IzrX6N8mR6eQ92UKo4UwNas8cPH7h5UZqmE7AyvZumuwnjRtvlyr7SHX/Ay9oVK+Z29oiqNAUJ4h9jtE3NRVjZPBX8XFPDEzoF3uklufbPT1JN8gH5+fUob1NVsLt2aoftRkfV3fKdpRvPyEd108gpEGi+fNNWTDFktd6kb8CAD6ei9ljg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zHPt4Nz1mEg4juVXvM2cHHQbLp6JNdWwkmTo1VuLYAo=;
 b=rXT1TjQ6/Kw4zIP35piVyl5Qzz58RfdiIY8Oei5vgVaSU/hiAnaZO+TtbeDC9jgX/C6hWfZqkltTTNa+ROSsemjJbEPpF9XlHXaksWTLXtExS57e+YsrsxRL09uZlF0UG0KoFyc+XpvA7HjJi8vGwEq0JuJCh1pTBbHct/mILxkmBaQQElI1FC3xd34bTZy4f5sRqX1tPvyFHPcInWBD5YrJp4fnz+FMFkLaMDxJKamrqOSpx6/BNBlKVUAHD07EC+YgF2SfFRLcwChyWtcZyzXyoJxhcbmbWs8og5/9+sIovl6wqREw/iOdxL/UN0HCVbRpwT1u1DF4zaucIzrxCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zHPt4Nz1mEg4juVXvM2cHHQbLp6JNdWwkmTo1VuLYAo=;
 b=g8MRXGDciBN8moOJDt88BNBzTG25RRIz8ntqKRCwhYDbgIyBz40OWm0G33JUWJzrj8m2ZL40ahAEeRNSeYoe3C74PPYAjwDbFi/lxeLx1jXuHvM50OnCZeifNLqCOKxqu1mWUioDZbEYb+hUy7S1ozAk2s66CJH2A/Xd07BiGnA=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYYPR01MB16388.jpnprd01.prod.outlook.com (2603:1096:405:147::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 16:55:12 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 16:55:12 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Mark Brown <broonie@kernel.org>
CC: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, Fabrizio Castro
	<fabrizio.castro.jz@renesas.com>, "linux-renesas-soc@vger.kernel.org"
	<linux-renesas-soc@vger.kernel.org>, "linux-spi@vger.kernel.org"
	<linux-spi@vger.kernel.org>, Tommaso Merciai <tomm.merciai@gmail.com>
Subject: RE: [PATCH] spi: rzv2h-rspi: Add support for analog and digital delay
Thread-Topic: [PATCH] spi: rzv2h-rspi: Add support for analog and digital
 delay
Thread-Index: AQHdjXuqYlbBa7FclESIx4KYCHXNULdf3fwggAACiICAAACh4A==
Date: Wed, 16 Dec 2026 16:55:12 +0000
Message-ID:
 <TYYPR01MB66037002436D3B7EB77C9925865E2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References:
 <20261216-tm-ssgrlpcsrc-3117-rspi-analog-digital-dly-v1-1-e8e374234214@bp.renesas.com>
 <TYYPR01MB660357E4702D7390255D6AD6865E2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
 <1bd05750-d3ea-42be-9842-062f2fff6a2c@sirena.org.uk>
In-Reply-To: <1bd05750-d3ea-42be-9842-062f2fff6a2c@sirena.org.uk>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYYPR01MB16388:EE_
x-ms-office365-filtering-correlation-id: 933ac3e6-4115-4ff6-f243-08df5b95599b
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info:
 QklqYtCwpLXNJT8w+s9dncWOkSrKgHeEKtdE9Hydvs204DtEn58jdHrKHhK9t/w1v0286MZRXg+n5az5ldWxS6CIEWIFmKdjUlI2GgU+dOMfU9Cmk0KMhJ8Zb2BPHM5XyTLCaVDo/40ZBvxO9FkEivzUyPUJf0PERRM+41LEWI4j2jq2xOE5f0EbV1rMu2ZlcKozEjPBjq2nIHjvv9jz3zY/75hLPA6QtjDSTUA+w4USNfPApcJWnYqUv0uqyPj4Yg0ATjJWbY0Luv9at4I71WCWrERrejldJEllJDPhOZrjLWFsIcYH5CoX23/ioKQXLGuLVjboWb0O8XVKieAyXiGeSbgEDbfDgD2ho2yv/jTIw45Orr66aLR8WF87LpYOv40cGsD8qet1ZUzwLfkN186ch3Vi0u5/p3NFVhLhDLuqDA+4hz5ZHWqtJ56LYjag/ND6frlaV8FngN+ivWWHToKphZy7fJbzVPuLfW4sXbGda3XNhiqeb6u8IXkMHCL95cT/bjgpq+s3NdTUMJbCOWJheSLPyoyGx9WBOr4SQkQb/wn4AsZ9cG0PT4aKi0U9afVxhoTwWAZ1lJWAyXuLz/ZSnM2AZ3aHqsZkLQ/SnyWI9l6tZBqcK8y1lCp7rhCJ4xUcH4QzyBoD/aa0apGR3hFhMAZNwVx3mmc33//U5cP0+2xVmTJrgII5yLO/IXn77gM3drYyR4HHF4FxiGpLR0XMHQdOWF0rxFKFJE+bIsk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?N41XBddECO+QSpLzXur4r7euHn27yBo5z09WjJeL8Bj5Cj0b0Ur+nZ4LuhpT?=
 =?us-ascii?Q?2bvRrlxd4nlVKTXQLCc2ECoXGlDarXibWC4Ym2pXik6sxHnvzys1geb14SpO?=
 =?us-ascii?Q?wU7vuR3HxckPQNd4+TKeN0hziE0/vHr0SSs3JG1FvuP/2U12p/PdsDSFFPPB?=
 =?us-ascii?Q?l5TyLnDO9NKNSEUpbveaCo4O8fkyukC979w4tKx2pNF4bavzQXY6H5hCuuK/?=
 =?us-ascii?Q?OUPP2ikg+oXFP1wolJ36oOHNRXXUB0phQmnXtO+PJSbeNvvfw79mHg0ooQVf?=
 =?us-ascii?Q?wbS1G7MROxYOLrL9KAKjfly9EvI3dGK0Dp8IPn2MpnVSlEmo4RTvIeL8y0ug?=
 =?us-ascii?Q?m+p8vinFCRiN08UeSie0B38mg4kVVM1/exgJOF06qblC4sHNkso/ETuaaxjH?=
 =?us-ascii?Q?K0ZOxK9YZmAKHfaq7KkV1vFCTBQFQyhmKRXYoc1A4OipquruG9VcYXPsrLwc?=
 =?us-ascii?Q?B6NDRm4F8umof2i8JX6C0NOepv/iN/f00fHt2aEQY8mDAtdcvF+caLyyaw3h?=
 =?us-ascii?Q?5zr4ND0soWfsf2Y6oOzOkKElbK8xRaUrJuzRYH+CX2/l833cX+AmB/JQyiUY?=
 =?us-ascii?Q?qCG9gbydOIpAu/Wtos3lP1fpKm5avOvYB6DtnMYkDx4Y9dC75Pyx44wjLXFS?=
 =?us-ascii?Q?RJhYJ/+zpJpwtUP/anQ/0yikydMIMEvGhD1e8XmczwMliPUnKWIPHMyH00ml?=
 =?us-ascii?Q?1k4/hI1RdQs4UYgyP2DrLS8dm5CEulNWxonrs5Ml0j3OfpsuatK7N1oj+Q1j?=
 =?us-ascii?Q?P9LL/y/CjrWUwHoPY0mH0CJ1jIKNMnbv9OYOo288KFA0np/qnX9jxetb1COp?=
 =?us-ascii?Q?rG8nDZeCeYJdKne3ZLxlmrDL5OUkxula09YQ6Jzc7ngjm4kqywH7o3AE7SZy?=
 =?us-ascii?Q?qlBRACQguPldomyUQR+dkq1Mb0S6+kWBVjOcsGmVZoNSdmzou7pBmaQxsBqB?=
 =?us-ascii?Q?+ZuPwg7JuVyWsOaC4xmcfWM3czefvLQUchF3s6hJXYePy4pgkSaT0xOhmeme?=
 =?us-ascii?Q?JcUnsDmNl94SNm0n3CuafJOa3PTmRH+VOBdPuZUIhpel/PxlpWxs+TWDm1VW?=
 =?us-ascii?Q?YZ1NRaLckfUUfgZLghZYGe3uQu5lA620eABbA7JWmZFASiwSe/OJVOgQhyMy?=
 =?us-ascii?Q?m3+5gFXw2jZYYa1mB3q+D2a7gm3yoPJ1S9iv8lDo7DgGanwWrOJ8XBZbTfF2?=
 =?us-ascii?Q?ToSDVyhgzzgnnZ9vTqXRoFN5uglrC3ev71jmq+baY5xa/KH35Y/uLnV43WTL?=
 =?us-ascii?Q?X+q5wxj/6VnM87AlxvT6n+lV0wQynkt5lMjzWYoIlzseKSUQkA8LNDOl8iiE?=
 =?us-ascii?Q?W2kKdA7jc2fwN/EPqG24mHXWvJxscbQzQgKNf9m/IdiwsHY7OEVYRd9AZLyp?=
 =?us-ascii?Q?z6/yc4sMPRM3vBCLr4AGBfN4f40ofSRVeSaYuYUiddciEgjKiYFKkLXa4rvs?=
 =?us-ascii?Q?gikSmoOni36+Tl96xBAoeAppPgO6f71eFSawOrZWJf5ZsqsPM9E4nQt4nq6C?=
 =?us-ascii?Q?jRRe4t/SmIno/Rt+FUu20CN5dU4JOX9QFifQae8YAHcgjLbD2zr4NPCIcZTR?=
 =?us-ascii?Q?k3nU755cL9ozJKjI55oWP74xP4pnfg0S6T0pzhQOwNlFAWnqkwbUnUXplIpf?=
 =?us-ascii?Q?RcgJdblCj1ZkaIIJe7RwXe0j+XEQpam69EtIxiN8mvT+qOHTvEp8PC1UuCJw?=
 =?us-ascii?Q?rhVm+h1M+y7GDbjiiaD+qQfuLOBW5iwrShFV05/ktrBMYp4K3FiFAOpf8Ao2?=
 =?us-ascii?Q?N3OOWeOPyw=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 933ac3e6-4115-4ff6-f243-08df5b95599b
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 16:55:12.1110
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /VAYI814y6KGTN+X8/DrdFggdvD4anbH+HaaXcSbB/bBd00ekrJqTQIuZPMZ1RxDxviNHb87GX3imLQQnS/yFU+DpFRHvjF7s7qLdIaek/U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB16388

Hi Mark,

> -----Original Message-----
> From: Mark Brown <broonie@kernel.org>
> Sent: 16 December 2026 16:52
> Subject: Re: [PATCH] spi: rzv2h-rspi: Add support for analog and digital =
delay
>=20
> > > -----Original Message-----
> > > From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> > > Sent: 16 December 2026 16:36
>=20
> Please delete unneeded context from mails when replying.  Doing this make=
s it much easier to find
> your reply in the message, helping ensure it won't be missed by people sc=
rolling through the
> irrelevant quoted material.

Thanks for the feedback. Will take care next time.

Cheers,
Biju
