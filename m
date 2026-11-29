Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982725;
	b=u6eVEu77SS4kQb2swzkspJiKpohgZbKWqySB6Q36x3dcFrXHRTOBUbyCfQVmV52XMDVq
	 aEnKWvA90WIcvsNBvrr9nEGXc4mUG1bWkEEEB7c/IPx7oA8jUoAPAZTh1jcTntWZQnbCk
	 kdJONo0Nzfxu3HfLCFl1xYC1mPJpt4t6jWbo3Qnou0s0nnQP7waBa3Jq44OtLhONnCkZ8
	 3GNrBEajedMGibt3izvFVjjZkJbxlF6glBIPHtvAMJmSgGafe/rKZLPUzzdmNhmZl7iNz
	 QAI66OnnrY9UC3lR6CoCZ0a8Fe7+D3nIn9ex0MvTqZeSovTqQddhnYJCS9ONnw7ju4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982725;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=3ttvS5ZE/yJQnUpixdgL3KORezzcENBqomV3KALID7U=;
	b=MB8vGlJN/NXH2QdaKkywTqk6DJXTYQ/nokuOCcSpnX223qSzK7RzHuAA3uVUNpgy82gf
	 MQLIq68XzVqPB11cS4YljMintmxf8hi/EPmvQoP/QEk7p9vuZrWsgCN8UaXLjJoFdzEMj
	 lbjA02y/36+UDZFGnlFW/Oxy5UKHUhu5fo/tJnxR/kQXFDr2Zpqiy8mVgbnFHCqxbkAz/
	 l22+GTedkHOS6WKEQgb4BDJ3HuQ9+H4IOAQ+SY6egcifMuL/FXgi3qD3KtDJyfRgKRKb9
	 3EL56vTY6WVSvbzeHKwVi+3iTtb0RFlyse0oTDKcCPof9O/HmloF0+Rph6yebADvjsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=eihQE45n;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F2B606A31C
	for <linux-spi@vger.kernel.org>; Sun, 29 Nov 2026 20:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05F2B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=eihQE45n
DKIM2-Signature:  i=1; m=1; t=1795982723;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LXNwaUB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:ITjw8J3m6ga2unO6B17xC/kdixWZ
   pqVVGMfBccwhHq+TAvd86vdykM7esi4Uv1mUdFBEbKkyR8a19P3PUI+ws2XpkqVAtv+21zm9EOX
   8ROlkz8xdwSed7r6RrphF+kPI6GP4AYM2ZqNp14RaLDoLCYJlPXAWHexGzvyQimf2TNtIigRnE0
   20eaFvxkP0BCKg113a4PO2MahLUA0dv/CUmA39q2DxL8BtvWNt6LR/tpekzjh7WAesEokxtCUrO
   +QoqCo9UWj1ffe3DjYc3KdMrBEtCK7szfKqlYTfjKoxU0Z5jPU5rMfg2X7jrEwLsUXT2KjHtMvj
   c46vzvC6cwwSTw==;
Message-Instance:  m=1;
 h=sha256:
   6uRTjaE4CwY8VtvoRraL4261U0PCBHBBZAYPkxpRasc=:
   dT02A6MyoqrHbT0Z3OJl6BsXw4xyod2kKeYoQJQNZAk=,
  sha512:
   FrVhBcJnSarIvXByBauNIvdC7MPaMbeTq939Y9eeHawYyTq3dq6R/PD1Nqtu2786jl2JMKmTCxsWoEahkI90Xg==:
   rLB/j42dwGQAQAQXfqqLdnw5vHKKAlrbS1tfZ/iqQhDayumzEHViUjLsSXmT3z2UKKHwMQFBs8iqXos7wDbYHA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1795982677; x=1796587477; i=wahrenst@gmx.net;
	bh=3ttvS5ZE/yJQnUpixdgL3KORezzcENBqomV3KALID7U=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=eihQE45nxKufYgUdpfxgAZYruKXjjwihmJVmx4QOCgl09kkKr/5HqRMbHAnw8eoM
	 BIolo3Rhz3nDv4/r+5+l9N/Fu/6pwp6SmWMuQ85BQLDZk1CIBXabtBDrP9O/2GAWv
	 EgfTb5gC10/nhecnCBTMNDQy3zFnajhCVebirBLnyGbARY2hEfAOE6t3OazODD10K
	 4bKH+vU2vjFLPaS0N/Sjj83quQCx3GV5pldHg3EPZ48hE1SEB1BAehBjSdrtQCmGy
	 dQK8dfccnd4qujyQZYPlMfFHofzDqhKOL0CyizaWYzpc3R7kY94MEatGpHKURsUzc
	 nnuIYn044VB8DtGeDQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N2DxE-1yUZtj2Rpu-00xn86; Sun, 29
 Nov 2026 21:04:37 +0100
Message-ID: <484e2b18-e282-4543-9058-3c472e6212e5@gmx.net>
Date: Sun, 29 Nov 2026 21:04:36 +0100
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
Subject: Re: [PATCH 4/4] ARM: dts: broadcom: bcm2711: Add DMA to sdhost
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
 <20261127-bcm2835-spi-dma-v1-4-8b134991ba2e@gmail.com>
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
In-Reply-To: <20261127-bcm2835-spi-dma-v1-4-8b134991ba2e@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:1sTbbFLcICknc3UHtJrvwGDarrUfhtKJzpO+5rMrLaVyvB/QhB8
 pp9umeTyeqOvDrPQJkYVnuBQtFS+WRkU5WfSl5ENXXP2b5rQbk+3VB5MeOMbf49Ctl3Iar5
 qYbPgPa8+Tu0/6xthqKiJ5tHTJiNtmR+hyLIIUfWjXzRiaLmMOkIM7HNWdrShCAERcQ/g+E
 nzAyxeW5Hhzg4MWAKC3Gg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:a8PoLsUps7Q=;wOQRNEQszWZeMA1sCLtZBJTkX61
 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
 jYOEnv+QS6kIS/yI5

Am 27.11.26 um 16:21 schrieb Kry=C5=A1tof =C4=8Cern=C3=BD via B4 Relay:
> From: Kry=C5=A1tof =C4=8Cern=C3=BD <cleverline1mc@gmail.com>
>
> On BCM2835/6/7, sdhost gets its DMA channel from bcm2835-common.dtsi.
> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> added the BCM2711 DMA controller but gave sdhost no channel, so a
> BCM2711 board that enables sdhost runs it in PIO mode:
>
>    sdhost-bcm2835 fe202000.mmc: unable to initialise DMA channel. Fallin=
g back to PIO
>
> Add the same dmas as on BCM2835/6/7; the BCM2711 legacy DMA engine uses
> the same DREQ number.
>
> Tested on a Raspberry Pi 4 B: the driver gets its channel and reports
> "DMA enabled". Nothing on that board is wired to the sdhost pins, so
> transfers are untested.
>
> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
Disclaimer: I never tested SDHOST interface on Raspberry Pi 4. But=20
according to [1] the pins should be the same as the EMMC2 interface. So=20
in theory this only requires a change of the muxing.

For this change it would be better to have:
- this really tested (e.g. with an SD card)
- a real use case in the commit message

Best regards

[1] - https://elinux.org/RPi_BCM2711_GPIOs
> Signed-off-by: Kry=C5=A1tof =C4=8Cern=C3=BD <cleverline1mc@gmail.com>
> ---
>   arch/arm/boot/dts/broadcom/bcm2711.dtsi | 2 ++
>   1 file changed, 2 insertions(+)
>
> diff --git a/arch/arm/boot/dts/broadcom/bcm2711.dtsi b/arch/arm/boot/dts=
/broadcom/bcm2711.dtsi
> index 0680a0b1ca67..e18f11fb7f00 100644
> --- a/arch/arm/boot/dts/broadcom/bcm2711.dtsi
> +++ b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
> @@ -1155,6 +1155,8 @@ &sdhci {
>  =20
>   &sdhost {
>   	interrupts =3D <GIC_SPI 120 IRQ_TYPE_LEVEL_HIGH>;
> +	dmas =3D <&dma 13>;
> +	dma-names =3D "rx-tx";
>   };
>  =20
>   &spi {
>

