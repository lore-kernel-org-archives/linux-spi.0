Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979911;
	b=PmilEj0ILIQkZd7+3cxQW1zAIwcfT5Ch+3SHDAnSJO+HqxKSQpQArkpzH0O+ne6UmeQ6
	 X+afUwojGrYfEToHFs1UyMSz7RzS8GtedLidpYPkZ66IaXp4yo7m58N9h4LIC1Xy/vA2/
	 iwS+bfUPNf6D8y0dauN8T6sZykqcP95boeckFQV2aKwU7+VhVsM0TRY2pBq6iy1CCfJAf
	 sEpjUbCHWLWkXYrFuuvQltsYNjfPCQcUi3gzyRWhOS2jx6QvymX2GsF9zhY59msYX0V4U
	 F24zBAf9f9a5ULzoSyVVe72t9vTXl1SSI9fBPunQooCxQe5zTBOQrhz8W4/v3IzpAwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979911;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=Op70P+wcRtqsiqz1WlGAIy4N7WhWPkiQUdXHBq1F/qU=;
	b=vJxlfsc58oT0o8s+XEit42uy1yKqrchdXok8Oe+GpkEnQFJ5ui58l3mi1AJUCdtavzsC
	 KrN98i+Gk3nekqCey1G4TqNOeSR9k/uZ0aVXNTUUwARPSaPPDVkGtXnD0nOh7v1pqiBKP
	 H68QezACroI2MPf3apsKDgAqVETZLnlCZEYbN0T/WJdWigqEuCV529vTC9lrbMZe2Dt7w
	 7ZUeNHWYsaYEiSG37egPHkMviDIzaImF7XSsHw04uaGAPYBuxHMmviBqmfmUBa4B3vjSt
	 ldt84Av7r7aa9dHjTV+MBTb/7P2UhwBmPvQ6Q+9icz9AvA4dAigzghpjFD7wA++X+dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=CgglqtV5;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D255606A31C
	for <linux-spi@vger.kernel.org>; Sun, 29 Nov 2026 19:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D255606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=CgglqtV5
DKIM2-Signature:  i=1; m=1; t=1795979908;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LXNwaUB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:n9J4fYd6NrG3zmx2bcswSMeDcOYG
   Ocb56LdcQWU77UJZrENN3KO9VCmV2BuGrZCu+AhUwOXfb/Vi2Zt6ITaN35St5WH7MWizfbV3wzt
   tt39NdAjGwMDkWphjha9p0IpbxSohjBT8hQVyb2SFhaEALFNzZSlfb4JdnSwtnwqa72HajflcKe
   VooD7S/7H7LltPVzbtjJGnUWUTYdm7smf0dtlGeI7T8i21JKpyXutZYFv15nLkCJg9urxk2Qhs8
   VD3Aat5IusDpF4SOrMj9JpI16E/WyA0bzJoSmT2jO+XeuFtv+P5D2XVlK0eSZHRfFIgUV2jRhKH
   uJsLxPmCL53ZuA==;
Message-Instance:  m=1;
 h=sha256:
   4A1hGv9hcIl1NPFUT08c4LvJFKJyL32OjDeN5rOV5KA=:
   phKqu9l3DIHe/0McYB8FOCul/05u1JZLMwnX+flJPNQ=,
  sha512:
   O9cVhmj7sGcc8oak48cLvCVJZiATq7L9cD6oU9LX95bBT84/elCcrc67xEEfbCeLjGtPZRqEEMf2KrNXclsPSg==:
   RjE5yKTG/kXtsMUvJnroYXleJBV3NmM34dGuKRQXFRtUaPIECQtGu9ziIt1o3XPenKW+tU56ElVcz4wntGXLRQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1795979885; x=1796584685; i=wahrenst@gmx.net;
	bh=Op70P+wcRtqsiqz1WlGAIy4N7WhWPkiQUdXHBq1F/qU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=CgglqtV5oVH12DUFpyAg3UuRLxmdCxMThB0UZSHAt3FlIHBH/nrIGOATYx6uD1E5
	 J4DN38sxRNVVFakVfanCdElDW1Uh2X94j4LZ9Qxsg9ZREkKeosBQRvUwSMB6Dy8Fo
	 M8Laj1UBHiIQMXvyasHMUmY5SCBmCu6goFk2PfovLRZgjy7P4xBgPMTRFA038nxYx
	 Sd+OjWkcZzrlac9Qg6DgYZ2TSbPE2yosCY/YeO04r9P9fACXxAFUgOe3nziWZoYYu
	 PMoxBqVox3yrs/NknkDXiw9n8ro8JyM5irrdNxzgWrUGSmIMWn8M/27ArrBaT9QDD
	 911r36XR4xl2WXYmjA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1ML9yS-1xppE70edm-00XkFH; Sun, 29
 Nov 2026 20:18:05 +0100
Message-ID: <951a5400-d272-4c17-99ff-dbf1a770af2d@gmx.net>
Date: Sun, 29 Nov 2026 20:18:03 +0100
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] spi: dt-bindings: brcm,bcm2835-spi: Add dmas and
 dma-names
To: cleverline1mc@gmail.com, Mark Brown <broonie@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Ray Jui <ray.jui@broadcom.com>,
 Scott Branden <scott.branden@broadcom.com>,
 Kanak Shilledar <kanakshilledar111@protonmail.com>,
 Florian Fanelli <f.fainelli@gmail.com>
Cc: Conor Dooley <conor.dooley@microchip.com>, linux-spi@vger.kernel.org,
 devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Miroslav Ondra <ondra@faster.cz>,
 =?UTF-8?B?TWF0b3XFoSBIw71ibA==?= <hyblmatous@gmail.com>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com>
 <20261127-bcm2835-spi-dma-v1-1-8b134991ba2e@gmail.com>
Content-Language: en-US
From: Stefan Wahren <wahrenst@gmx.net>
Autocrypt: addr=wahrenst@gmx.net; keydata=
 xjMEZ1dOJBYJKwYBBAHaRw8BAQdA7H2MMG3q8FV7kAPko5vOAeaa4UA1I0hMgga1j5iYTTvN
 IFN0ZWZhbiBXYWhyZW4gPHdhaHJlbnN0QGdteC5uZXQ+wo8EExYIADcWIQT3FXg+ApsOhPDN
 NNFuwvLLwiAwigUCZ1dOJAUJB4TOAAIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEG7C8svCIDCK
 JQ4BAP4Y9uuHAxbAhHSQf6UZ+hl5BDznsZVBJvH8cZe2dSZ6AQCNgoc1Lxw1tvPscuC1Jd1C
 TZomrGfQI47OiiJ3vGktBc44BGdXTiQSCisGAQQBl1UBBQEBB0B5M0B2E2XxySUQhU6emMYx
 f5QR/BrEK0hs3bLT6Hb9WgMBCAfCfgQYFggAJhYhBPcVeD4Cmw6E8M000W7C8svCIDCKBQJn
 V04kBQkHhM4AAhsMAAoJEG7C8svCIDCKJxoA/i+kqD5bphZEucrJHw77ujnOQbiKY2rLb0pE
 aHMQoiECAQDVbj827W1Yai/0XEABIr8Ci6a+/qZ8Vz6MZzL5GJosAA==
In-Reply-To: <20261127-bcm2835-spi-dma-v1-1-8b134991ba2e@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Zk5EttOYKSGil2CPvlqrHCdrf7RAxxvgt174HlLUtdmowYuvTcu
 ShHjKu52z1UeflZf78txWXSNEFBhDd/B7DLJtGdtdck0zsCxG+zeLnvIBMdpLRkuB5Sbx1b
 O2MAIKG3C7nnzb+lkTZ/WmrvwLNBagkt+kC4BC5CULhe3Lat30x+PdzRUYUQNKJZIo9Y+XM
 WRNjCBylS9shpijRMchHQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:qmXmwpyrqkM=;N1ZFAICrmM9Wqx1CeRfEaMiPjnB
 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
 ipaF8=

Am 27.11.26 um 16:21 schrieb Kry=C5=A1tof =C4=8Cern=C3=BD via B4 Relay:
> From: Kry=C5=A1tof =C4=8Cern=C3=BD <cleverline1mc@gmail.com>
>
> The driver requests optional "tx" and "rx" DMA channels, and
> bcm2835-common.dtsi has set them on the SPI node since commit
> cbbe88333062 ("ARM: bcm283x: Enable DMA support for SPI controller"),
> but the schema from the conversion to dtschema does not allow them.
> dtbs_check is silent only because no in-tree board enables the node;
> with spi0 enabled on a BCM2837 board it reports:
>
>    spi@7e204000 (brcm,bcm2835-spi): Unevaluated properties are not allow=
ed ('dma-names', 'dmas' were unexpected)
>
> Document both properties.
>
> Fixes: 85ce0dc28ffd ("spi: dt-bindings: brcm,bcm2835-spi: convert to dts=
chema")
> Signed-off-by: Kry=C5=A1tof =C4=8Cern=C3=BD <cleverline1mc@gmail.com>
Reviewed-by: Stefan Wahren <wahrenst@gmx.net>

Thanks for upstreaming
