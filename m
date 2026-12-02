Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223824;
	b=PxP0zz05WenJQQ4glOfOUllnRefyRnisdjtd1QwzXERJZIC6y2n8QEwNci9jZM/IkmsV
	 CpQeM5iv0KBfyUTKdadBqgv9QHcjoz7bFP+2fPiQqIy/b6ydCKKUr3in39VOBYIy1xq6i
	 eAPbVTsZhPs9WiQQI9rggP1L0dH5xCexQAbQWaf8D9/bE6aGWXIlTOeixVfAPsjAZCqwU
	 XbKbWwnRY2vEPNL3/tFDSsyuGDgXDMun8m18Yhh46+o/msTqoLZlWnjQHTVe+nuJcc5tx
	 f6RaF/dfwNMsjeLx0F0eJEbf0hlxZv9mBO0v2WpSuaIKiZxKvleDCwoYN+zNQOV2tvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223824;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Last-TLS-Session-Version;
	bh=i5Yn3FZdiWKz7ePc4d1tai/nXsfBLBdoA+BXpAy9e9o=;
	b=LXtrw4Z0qxxHfwHCZXqQjOtDqmUqOT/CzwB1ZCE4MSFH85M9rAgZtdHCVGntcwKganyj
	 MAp/JpD13+yQnrQ2nkccHleB414Uj8teOpmg7BnOZzDdSTjf4lryULurRM3Qqtn6sXh2Z
	 0MZCqB1ED8CECU1CCI1AXszehndOcpgmNAoPvS3Y3W2bAbfxMrFWCWnRPIFjb0cV8B2Cd
	 TwbOrrq9RTIrttD3hZYUw5QdQAt4YULcy8SnL9akrAoy7zn2cvbBdDllpWlyJeCUW2uAo
	 d+3Q/s5oLkZXXlNr6FP6ZK5/zOeqghZ1cbM6y2mGCUbJpt2V0FiNEwT6tUneN97XyNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Fowb5CYn;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FEC606A31A;
	Wed,  2 Dec 2026 15:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8FEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Fowb5CYn
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id B6E81C0133D;
	Wed,  2 Dec 2026 15:03:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B36676075F;
	Wed,  2 Dec 2026 15:03:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3597911EA1BC4;
	Wed, 02 Dec 2026 16:03:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796223821; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=i5Yn3FZdiWKz7ePc4d1tai/nXsfBLBdoA+BXpAy9e9o=;
	b=Fowb5CYnr1OXHr1551lsj0lLfMX/q0Bp8r8eMjQj2gkpCoKMrUlyUmkuA011SV0UuKquJ2
	VFYFFvFZ2twPrUbGRhjniCk50JCSxW/f5qy5hbsd79PA0UWKkCxLzdHRtkgihKWncoL0Q8
	Nat5BLZeTx1OJ8E1CEdbNLjrT2CCo6VPoi4a8f9EeVqaOeIs3cTbzSJZD1C1aD/EgbVw3c
	FLfpWlIHlPEhOTSW/71FDRwe/T2ryL0KxXUf5WiHaB19qi6J6xpv/sq1JhVuraVOi7nGZ8
	/tZAo8qgWfVEhmTgGzJWZYDF7DoZs5D+BEGNLYF7DauMP9cBoTCgHby+0OC/Og==
Message-ID: <0196da78c17884c1af3064b1dd7a7e047c8a7e24.camel@bootlin.com>
Subject: Re: [PATCH v5 0/4] spi: cadence-xspi: Add support for panic mem
 writes
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Kees Cook
	 <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, "Guilherme G. Piccoli"
	 <gpiccoli@igalia.com>
Cc: linux-spi@vger.kernel.org, devicetree@vger.kernel.org, Thomas Petazzoni	
 <thomas.petazzoni@bootlin.com>, Sunil Kovvuri Goutham <sgoutham@marvell.com>
Date: Wed, 02 Dec 2026 16:03:34 +0100
In-Reply-To: <20261202132135.470814-1-paul.cercueil@bootlin.com>
References: <20261202132135.470814-1-paul.cercueil@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3

Sashiko found some easily fixable medium-level issues, so I'll fix them and=
 send
a v6 tomorrow.

Cheers,
-Paul

Le mercredi 02 d=C3=A9cembre 2026 =C3=A0 14:21 +0100, Paul Cercueil a =C3=
=A9crit=C2=A0:
> Hi Mark,
>=20
> Here is the v5 of my patchset that updates the cadence-xspi driver to
> add support for panic mem writes to a memory partition configured as
> pstore.
>=20
> I decided to split the spi-nor parts which have to go through a different
> tree, and they depend on the v4's [1/7] (see [1]) to land on 7.5-rc1.
>=20
> This version 5 attempts to address a few concerns that Sashiko had. I
> expect it to still complain about a few things, some of which I will
> debunk.
>=20
> Changes in v5:
>=20
> - [1/4]:
> =C2=A0=C2=A0=C2=A0 New patch, to address cdns_xspi_is_sdma_ready() not
> =C2=A0=C2=A0=C2=A0 handling DMA errors.
>=20
> - [2/4]:
> =C2=A0 - Use forward declarations for cdns_xspi_is_{sdma,stig}_ready()
> =C2=A0=C2=A0=C2=A0 instead of moving them.
> =C2=A0 - Increase MRVL_XSPI_POLL_TIMEOUT_US timeout value
>=20
> - [3/4]:
> =C2=A0=C2=A0=C2=A0 Update the new cdns_xspi_sdma_handle() introduced by a=
 third-party
> =C2=A0=C2=A0=C2=A0 since the v4, so that it will work with panic writes.
>=20
> Cheers,
> -Paul
>=20
> [1]:
> https://lore.kernel.org/linux-spi/20261016102917.171095-2-paul.cercueil@b=
ootlin.com/T/
>=20
> Tanmay Jagdale (4):
> =C2=A0 spi: cadence-xspi: Handle SDMA errors in cdns_xspi_is_sdma_ready()
> =C2=A0 spi: cadence-xspi: Add irq-less support
> =C2=A0 spi: cadence-xspi: Add support for panic writes
> =C2=A0 spi: dt-bindings: cadence: Make XSPI's IRQ line optional
>=20
> =C2=A0.../devicetree/bindings/spi/cdns,xspi.yaml=C2=A0=C2=A0=C2=A0 |=C2=
=A0=C2=A0 1 -
> =C2=A0drivers/spi/spi-cadence-xspi.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 133 +++++++++++---=
----
> =C2=A02 files changed, 80 insertions(+), 54 deletions(-)
