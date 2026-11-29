Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795983614;
	b=NGvsFNe+CYZNvwlt0U8W/GcF6+wDvMpfOyEavMnJX4yCb/BqjR0v8ah8DxfU+gnMXd0+
	 wnXne/2nSVaFiG+ixuIZeXSPlbVJhK5KI9Nm2e3qJerM1yMRyTfByI66jHsn8ddD9UlOg
	 0E+uCvOPiLpsrl/1JwKapxGg/3fJYCWhHY+0lhQxa5pT84dZmo1a66kX9t07qk0LTyDOb
	 3WlnOP01GerPNpYyHjNtssHmg81FIJ1T1mp9KeqcKpPWGbPEwrD8q0i3UBSk/dCOLwCpH
	 SqwB/yXieOqjs32fwzEUBdCS79KVkJpDhVWUmtsEK536Q6tQFUfI1eC7eMKPtkSjk8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983614;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=Okn4mF2lAldiHqHbYQLEsOFx6oK4KOjLfhVw3ww3kRQ=;
	b=Ul1UMzpXML1wx0C4ZqRE/ASxMIowX6FetBdoABe2YuhsEB3ypMeC6rF5YzGhL2/yXYX/
	 SVyy9EggYfuinCM6/ufpHBS+J2LzEHy9ZCQodp10E4Y7JI2mrnLPmphkQqHX7WtMR7k6P
	 9YHUkIlVmsN4b0j49VE10xstkZ/DsWQYn/yOvlaxo9Ep7LiPcFfgE6q316rGDbOgz3dj7
	 LHYwrOOhrID+5RP9h3Jt40s3z6GggC9d8gNKi4wHMkTGD4W7BTcxSPcoNplpw98rezgg5
	 74mdn2jDTOXqNASKDqcXuu16OCXjnIFE8jCIxAdE1Ak4AZ+Fvo4cen/ywWaj4N/2Dhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=Fae1jmG9;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA9B606A31C
	for <linux-spi@vger.kernel.org>; Sun, 29 Nov 2026 20:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDA9B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=Fae1jmG9
DKIM2-Signature:  i=1; m=1; t=1795983611;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LXNwaUB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:L/+wMAStvD0jXSkLsuCqVJm+z8DB
   7Z0s6Fcc7PRCtUldTgjJtXL21M5AYd6IXW9xvNA49B4LjII3LFMB8fvJncgWrlEzLUvccnRzi8N
   xSI2XnTsxBKJBDm9r5HSnkxMmAoWfk7p/yfzUpXGwWPu+3pmU1Rzty5KcOS5M9xCXjPnsjWtsNt
   y87Ty2vH41fMczFw8eoS2UmbSSPpy598eSn+RE1Qac+Yj5ztF69TIkCHF+qjpJonBcmyPbgdspq
   FcDMVfxLINtZOR5GWFMhHKU2db3/xUJb0s8UaGPNHak+FqWJ8V+T3mChRj8K2CRtO4ai02yv7m7
   6fLv+8Hgz0hYxA==;
Message-Instance:  m=1;
 h=sha256:
   u1lAGzmI80uF5psLEhksJFV+L9fOuJ0naCy6BJQwX6g=:
   MtO91vAEYX3HtBVDyli+CHIDr1XPPF5LSMU1gVojJbQ=,
  sha512:
   TuI5cq0hTJvXP+gsyOA08JXYw9jOdCci58v8nfU7/zPLbP49SKhkrXentsXzUdSxgZ+L8j6BrLpSrr2uFpaufA==:
   G2iWaHn/+yGVnYqPG+Kl/PYy1S9fRigmC1Xgdh7tAMGLBwBnSO5xve45hw9tHXuVLqbOcaIZuJcquj4S2XSpyw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1795983577; x=1796588377; i=wahrenst@gmx.net;
	bh=Okn4mF2lAldiHqHbYQLEsOFx6oK4KOjLfhVw3ww3kRQ=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=Fae1jmG9/SIy8b6NjrXrpBQ67V6Rt8EO4dpMvuz770mGXiHj6Wvq0bl+Tshi21K2
	 tJOQH1R8FCDWgc2K8nRWhup96W0SiIHCb0C652RkknRNm7USFloiCFZAGuYhdJa8V
	 FPtCsQmUVNTeNbxYW0hUCeOzqllWsP4yxBr8c9N+iRZPO26AeObfJSzPM/CJzCeNE
	 kVbat2nZdYo9V/JpmTuwN9ozFLA8rGGVgCUhbcO20wW2mdL+4GaLrd5HLhxiWVFY6
	 UGXuj/nBtTPahyB45g/2Wqn+DlIAcUOPeUPPKMjE/WVeKWl04GvSiUdiKFE2NBoDN
	 6+8hPcs+coghWL3+Fw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N7zFZ-1ycZLO23vf-00s0xv; Sun, 29
 Nov 2026 21:19:37 +0100
Message-ID: <36bc39b2-9f71-4772-8999-e7aef506ab57@gmx.net>
Date: Sun, 29 Nov 2026 21:19:36 +0100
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
Subject: Re: [PATCH 3/4] ARM: dts: broadcom: bcm2711: Add DMA to i2s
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
 <20261127-bcm2835-spi-dma-v1-3-8b134991ba2e@gmail.com>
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
In-Reply-To: <20261127-bcm2835-spi-dma-v1-3-8b134991ba2e@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:u0w/Fa+XjJ8nizwtkvzXv1ma0DHl1hDNTz469Yd4u7OWfevst/R
 J1Ps8T/evscfaanYT5oIa7twpP+CPKxJ3R1X1kxfIaAFNzd6L+3ZeGbHB8pqc3KXpAOLftg
 vS9tVpEuTd/8AVRMJmG7V2jS5Z8Y+AU/2xeixA+1ZATBS1mriKNnrb0lOHVZg4cOPw5aIpA
 F95XqW3wS3a3IMSpxuM9w==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:G7myA1m/QfE=;IKSehqJ4iKCof0cK78/+4HQ4Z/l
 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
 bLhrkB5WyXpZym627l9EtquOfSw0NK4lFsyvR6w==

Am 27.11.26 um 16:21 schrieb Kry=C5=A1tof =C4=8Cern=C3=BD via B4 Relay:
> From: Kry=C5=A1tof =C4=8Cern=C3=BD <cleverline1mc@gmail.com>
>
> On BCM2835/6/7, i2s gets its DMA channels from bcm2835-common.dtsi.
> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> added the BCM2711 DMA controller but gave i2s no channels, although the
> binding requires them. The driver has no PIO fallback, so on BCM2711
> i2s fails to create its PCM and no sound card using it can register:
>
>    bcm2835-i2s fe203000.i2s: Missing dma channel for stream: 0
>
> Add the same dmas as on BCM2835/6/7; the BCM2711 legacy DMA engine uses
> the same DREQ numbers.
>
> Tested on a Raspberry Pi 4 B with simple-audio-card and a dummy S/PDIF
> codec: 48 kHz/S16 and 192 kHz/S32 stereo play without xruns.
>
> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> Signed-off-by: Kry=C5=A1tof =C4=8Cern=C3=BD <cleverline1mc@gmail.com>
Reviewed-by: Stefan Wahren <wahrenst@gmx.net>

Thanks
> ---
>   arch/arm/boot/dts/broadcom/bcm2711.dtsi | 5 +++++
>   1 file changed, 5 insertions(+)
>
> diff --git a/arch/arm/boot/dts/broadcom/bcm2711.dtsi b/arch/arm/boot/dts=
/broadcom/bcm2711.dtsi
> index 8ebf52b20c66..0680a0b1ca67 100644
> --- a/arch/arm/boot/dts/broadcom/bcm2711.dtsi
> +++ b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
> @@ -1140,6 +1140,11 @@ &i2c1 {
>   	interrupts =3D <GIC_SPI 117 IRQ_TYPE_LEVEL_HIGH>;
>   };
>  =20
> +&i2s {
> +	dmas =3D <&dma 2>, <&dma 3>;
> +	dma-names =3D "tx", "rx";
> +};
> +
>   &mailbox {
>   	interrupts =3D <GIC_SPI 33 IRQ_TYPE_LEVEL_HIGH>;
>   };
>

