Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981464;
	b=W/m+CH/ckOgmTY+8K4jKD0VYFO4wFuWB5n5PVlqrz9qUVyVpogn/SeD2IZB7UQhVeFnU
	 0Ifo+kgjiKe4FAwg0eq9TKzq8HGoXmP92yXwkud1IXgtIOyA/KTO7thlFs8fVST8DPNBY
	 olyuISUgo00CdhnA/sY9OpCw7lwq9AgD/Bb75QTU7uZXX4LKMIHIQlwElc6Fo409J3Ej7
	 n4Sw3fSA9vc9jVj7Hm2QeBJgL6xIyDAIrKt81HYU6Q4bK/gEipVZgqb2MqTyx0+qbNRRq
	 8PQGUn/bHemLyp76DwNyqmnzj+oFUqLPpSw2wpcmZI5t7Lt2NtY+JaOhEn20mihIkag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981464;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=ym8bNC0wBww6IpWoUWVPbDjF/8DVsXEBtI9Ihv8EcIE=;
	b=MivrmiW6l9yYmwxTMpuO+5giNL25CrfXHXoZ1nhAVd6i8U47uynBEZkUdpgzBf0OmwZR
	 A7mW5fubiAtHScY9xkTK0CerPap+dhyBIKlTLHgrA0R6heHmthUhSTjTn5tIEYGsSq1vi
	 HO+7g2mMVkg8/9idr2EHf+i6P+ufXCY0VIRWlKNJVVyh57fFic6JAzCYRm8PqL9XkewUd
	 bhCkZeLHw7pQx5WWjQDN3ds8j6pnmkoJBupDLeIZkmuzbzP5YWqc8ngx+sQoQ1AvgT3PB
	 3Vh4mlUOV5aCMzUqrnY3EG/rN1oV0kiv+nhRkKQ/eQiME4yEp/VZskBIAzKAsHKaY0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=FWoHNgfg;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C47606A31C
	for <linux-spi@vger.kernel.org>; Sun, 29 Nov 2026 19:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C47606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=FWoHNgfg
DKIM2-Signature:  i=1; m=1; t=1795981461;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LXNwaUB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:hO6wEQHJW2pggfbU3tGKZoTvdJQt
   Kk89IJJPssLAIoyEkAx4FDJsMULanpeujKk2+zcW0aSpSqu1MO/usz+fmtiy4Le6vpRdF1PaFxG
   nC4bfQY6QGtgRHi1+hQqmbBa9ZvGmRI6FolgzZNoPoyeLvv5LHJh0s90e9j8Bw5g0z1ptNgzocC
   YPGLI1hkS81a1xYAZlFfCRLsImdCLL9sWYDeC8hiizJGKa3Wy36RwyZvANqSIWzpcZfJXltUVN/
   1ZmsTZVjiR73xJnc4sQBqzKqQC/rA0pGev5qncNNsUMn0WdgdyFaLnsaEXsNa/x1Cz4pF/nwpUL
   aAJzYptZr5V3uQ==;
Message-Instance:  m=1;
 h=sha256:
   Op6UfIBJlPJjg45UGqXc6Iu/imUhuvHLkMD8A/WMceY=:
   ElHCHUFe7Ljcy9aaTaBtXnGVhGtPfBrN/zXUBfE5hdo=,
  sha512:
   9lEp47keL8ecImg+v4pwTyfU0ocjdvAL4Db49osDnGQ4UyCrR8O247VgCaqb6aJoAt45c04fGThVZi7moWcc+w==:
   Ji94T3UjIpQjTV8Mi04Rh6hDa4oHtnu1tAMdUoeaNRatk++r6JUSLg5CaqlFvjyFfYMSjiNaqxfCmAkWlsXkiw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1795981412; x=1796586212; i=wahrenst@gmx.net;
	bh=ym8bNC0wBww6IpWoUWVPbDjF/8DVsXEBtI9Ihv8EcIE=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=FWoHNgfgz9Q3aG1Z/eYPp+JNxmSd79Wa6A3Ew5muvIMM5OEnMXA4SEtDIfnyn1k7
	 p+5rPHZo+TcDIzSI+QadhQrVcN/eBp3+TS14TeQ3o74WtXq2Av+rL3s0gciMq1LY0
	 Vke9hP75dwdnmJP1sdjxHjm4SIAK/KnMPt9Fop9AYsZ3sVCVK6bEy6m0CmVZVI8OH
	 TW+gHdVTmRfaAwUJz6uyrDx2+xW3/8OoZphAQ0YSNabbQybOM5IkEj1BwYmzyFCE9
	 /X1+z8Jfl8dqHRLytuuU9Q3Rqd2WybFd96tsxtFfWLQJUf8fRivo08wZRQaYgPWus
	 xcGjDMRy1MP1ShfA/g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MpUZ4-1yGmKW0dbg-00aMm7; Sun, 29
 Nov 2026 20:43:32 +0100
Message-ID: <bb3deda6-372b-47d5-a43e-da3fc71bcdb4@gmx.net>
Date: Sun, 29 Nov 2026 20:43:30 +0100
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
Subject: Re: [PATCH 2/4] ARM: dts: broadcom: bcm2711: Add DMA to spi0
To: cleverline1mc@gmail.com, Mark Brown <broonie@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Ray Jui <ray.jui@broadcom.com>,
 Scott Branden <scott.branden@broadcom.com>,
 Kanak Shilledar <kanakshilledar111@protonmail.com>,
 Florian Fanelli <f.fainelli@gmail.com>,
 Andrea della Porta <andrea.porta@suse.com>
Cc: Conor Dooley <conor.dooley@microchip.com>, linux-spi@vger.kernel.org,
 devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Miroslav Ondra <ondra@faster.cz>,
 =?UTF-8?B?TWF0b3XFoSBIw71ibA==?= <hyblmatous@gmail.com>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com>
 <20261127-bcm2835-spi-dma-v1-2-8b134991ba2e@gmail.com>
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
In-Reply-To: <20261127-bcm2835-spi-dma-v1-2-8b134991ba2e@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Fa/fxy1NiUZmokSHBWxCOnm21WqC1vX6AQMhxCNhuKqCjGbWFqG
 Ey3CWznGGhZ4X2ok9ymy8SdgV7b8TkHjDhU8pScnodCaj2EGhqCNUcM/yWEgjcKSu+nDS7A
 DIJW8XF9XS1HfObrp24pcmyXFb9kHFSin3D4kdUjMHnpQ3d0sYcRCBbiqKI7cjxmFxvK/YA
 fBK+Mqffm9LBqME6ckplw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:DZmppGVWUK8=;KJoRRImdpkqi21o+1bYx0tkDBq2
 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

Am 27.11.26 um 16:21 schrieb Kry=C5=A1tof =C4=8Cern=C3=BD via B4 Relay:
> From: Kry=C5=A1tof =C4=8Cern=C3=BD <cleverline1mc@gmail.com>
>
> On BCM2835/6/7, spi0 gets its DMA channels from bcm2835-common.dtsi,
> where commit 3ce82be9ae3d ("ARM: dts: bcm283x: Move BCM2835/6/7 specific
> to bcm2835-common.dtsi") moved them together with the DMA controller.
> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> then added the BCM2711 DMA controller without any of its users, so on
> BCM2711 spi0 falls back to PIO and logs an error:
>
>    spi-bcm2835 fe204000.spi: error -ENODEV: no tx-dma configuration foun=
d - not using dma mode
>
> The BCM2711 has the same legacy DMA engine and DREQ numbers, and the
> /soc dma-ranges already limit spi0 to the lower 1 GiB that the engine
> can address. Add the same dmas as on BCM2835/6/7.
Andrea della Porta is working on 40 bit DMA support [1], so I doubt this=
=20
paragraph is correct from hardware perspective.
> On a Raspberry Pi 4 B, 64 KiB transfers at 31.25 MHz go from 26.8 Mbit/s
> with 11% of CPU0 left in PIO mode to 32.5 Mbit/s with CPU0 nearly idle.
>
> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
I don't think this is a bugfix.

Full DMA support wasn't intended by this commit:
"This adds minimal support for the new Raspberry Pi 4 without the fancy=20
stuff like GENET, PCIe, xHCI, 40 bit DMA and V3D." [2]

In general I think this change okay, even there is no 40 bit DMA support=
=20
in Mainline yet.

Thanks

[1] -=20
https://lore.kernel.org/linux-arm-kernel/20261127122236.4976-1-andrea.port=
a@suse.com/
[2] -=20
https://lore.kernel.org/linux-arm-kernel/1570375708-26965-9-git-send-email=
-wahrenst@gmx.net/=20

> Signed-off-by: Kry=C5=A1tof =C4=8Cern=C3=BD <cleverline1mc@gmail.com>
> ---
>   arch/arm/boot/dts/broadcom/bcm2711.dtsi | 2 ++
>   1 file changed, 2 insertions(+)
>
> diff --git a/arch/arm/boot/dts/broadcom/bcm2711.dtsi b/arch/arm/boot/dts=
/broadcom/bcm2711.dtsi
> index 5e3b4bb39396..8ebf52b20c66 100644
> --- a/arch/arm/boot/dts/broadcom/bcm2711.dtsi
> +++ b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
> @@ -1154,6 +1154,8 @@ &sdhost {
>  =20
>   &spi {
>   	interrupts =3D <GIC_SPI 118 IRQ_TYPE_LEVEL_HIGH>;
> +	dmas =3D <&dma 6>, <&dma 7>;
> +	dma-names =3D "tx", "rx";
>   };
>  =20
>   &spi1 {
>

