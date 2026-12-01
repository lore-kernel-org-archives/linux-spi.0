Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132592;
	b=BZNli3KW/mAJKCYRkr86/XLEgTA47WABl7+aApK+8fFLtTPxsAK7RlB9SH/7RTw4wNia
	 1CpJJACkpJ++EW/jB/eY4Vedb7RKcAFvSI9Q6HeVv0mfwR3sHbG1Uwi4bN6usdWGXw+g8
	 nJIJjCp0Ie+ogW8tyr53d3nndb2hULdAjpDWvdnHaGAFSa6zRNbtTuKNQPZJv2k0nIOp7
	 +Yoi+hLfZHnhYLSNHYddln7N/gATkchS8YizSEFn/u2bx5xmDZuCIyhdap44Srp2WLCko
	 NkecoPFiWSMCLBUci2ybXUXU8B4vmYj0PyKEhnBRlLzTfzx7AfgpO1nL5hCJgXYvsPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5k9bKe8MbPMzzrxBpIE+d8ri1WMPwZ6noTmqEIYpQlY=;
	b=rUDTRUVTIchS+DCPh1/hrciCmDjW7xY5iFlDuoV/k5Asm/mljUWTwCBpesqUJ7DoDkdB
	 SMRh6J8ImSJs5n6XcKChB9kcVWfBdsc5Q7XuEBeeXjQn47tulEGvXW2u+24cjO17OZdmS
	 viNrD3LYajo+X9tZXhxmeKAgg6UfNllimN9Q6/jSjKEYmcRrNqaeNEYa9SBch7+qpnOIX
	 0vRlM3rB0y1NwvGOOX2HW5iDXta+qnkBplTm1Gq83QrNb89mIjXv891Py+ShNtI/hDk3Q
	 K7MBtWiWhq/hfa1+6WNfDgT26r6tEyTun9IifYsVK2yMFfX6DqERk8W1ooq78GX/Q4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K35IS9Cd;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7723E606A33B
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 13:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7723E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K35IS9Cd
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso118625175e9.1
        for <linux-spi@vger.kernel.org>; Tue, 01 Dec 2026 05:43:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796132591; x=1796737391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5k9bKe8MbPMzzrxBpIE+d8ri1WMPwZ6noTmqEIYpQlY=;
        b=K35IS9CdQNd2gp/hGrmtNVNvnAV0lEaXNuNoyNke5both8zeKbxon7KGOct1xQ7ESy
         WOOJaiay02MX0ls41E1j08ULENUjUbRPI5iHMxMBC0rf01LWJZHkmIjkQtJyfopccWxO
         quk22nA8aYJ+5kGkiGF7MGKAFTpwXBuc1NTG+xMXxtUdNb7OeSQtYahQ00fn2oaeqci4
         Pldbb/CG+BUBfVpL3CQeMB6pq8NQPgMDJfBmjiIdlTXVpMyTK5C/SLIvZvGle37xQOo4
         an9kS8qL03W0Llnw5D9YZiYk6JuxOQfvFFOrOYIzqiEi02N4OMjed/cvglHWA+LSJ45e
         09eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132591; x=1796737391;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5k9bKe8MbPMzzrxBpIE+d8ri1WMPwZ6noTmqEIYpQlY=;
        b=2sGrHlU0NCxw2UDKbF3X6Y3wm5Kz6gM7+u/xX+qB2qtisomcALpu6/5HZitFRLiyHr
         A6J9rEJwzAlenbN72bKg4ctsKU2vl1FrWSPMCQQfTGrkqPvE9aUC3otWOtendd4ntx5P
         Zdzr29nVZGBB2BRLEA+86YXSHvS5JN67amW75/NAX+jruJ68yXbXRwCbKODTIOj5dOGe
         +2N+d1zd4Qbo+JM3Uk2bNkE+StjQn3p1QIfGVzO9aEjze3F7jce1oT23wYSQA2fJdwb0
         Xel4L2yjYXy35jcQb4jmlXTNMrnBqwhSiE4oZSDd4frljrvrUcxCAMg/fbkgHq/cKALa
         0gGA==
X-Forwarded-Encrypted: i=1; AL+hErG2pcbbvlO77oOPfgEMs/GAzhkq7aTJIboSW97zp7H7W4mEeteGZb98O+9nKHoo/iR1fe8+YL8M69k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YqyupAmu6PSMTTAwz+bBMuKwuUrcEj9fwI659DLpBOM/oQXoP
	IqAc4iBkXFHCyZoNKYxEYDaIglSP3CDjmnqonfhbPV0Yd/rCAIuss7K/
X-Gm-Gg: AZFdTZfNoNXeo6C8FPEKquCIY8Lvxn0hJ8vlAfFitQhGtDIKTPBi35KQUyL0wJESzXy
	g62mu4RSmfD+Q+qlzSbAvn1viRwO5ibtuHSjYHY+KjwcM60RmrBKZU9rTl9g/6EabrUtcUwUgcg
	Fc7QSO96vKSZb3Yjk0o5r8UzLSJeVpICagMxyYQLBtqM9ZeLkruPOY9BSBlrh/woOV1Q95h9RaO
	Q8rrGATcsqvGKWLkaoVXEyufL84a8xcJHZFufuyGlEG0w2BB3PAiJlEjyuvtxmt3LZj6juIiGJ5
	k2WezWsnIJ0ipuYozkzDSnXPeHA3rZpdFhW49lCYN5KgoCMT3tBGrB1OTBjlBV+ejyMDRcolaZq
	dxnNUHub8Rj6exwlQojITbzwBg6kb0lfPDr6mUO0z1gkb4fk16t/smrMznyZt8/wS+7UYL555jo
	Rn3sKj0lbp+X87M8cWYLZF88uRX86YUJ96nkriVzZz9jd4Dy2HPKUNHA/exFyT+9bbVTEqp6wEM
	IQq0FBcJf6mDyHJouXOBAi8WhjS2jbnz6XTcYrAfIBgw5u7xMhlE+E1Ak0whuGx6YmCw1zNpdoA
	hS8KTpaThpbSCYshyST6GzkYv4sihw1aR8O3T79FdbyWtXQELF9Yb0bvK1/5FcapI8b+kTjAux2
	igw==
X-Received: by 2002:a05:600c:530e:b0:4ba:eb:eb9b with SMTP id 5b1f17b1804b1-4bb8880aba2mr717562605e9.8.1796132590590;
        Tue, 01 Dec 2026 05:43:10 -0800 (PST)
Received: from ?IPV6:2a02:e98:40:8091:a456:fe24:a89:daa6? ([2a02:e98:40:8091:a456:fe24:a89:daa6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm73061267f8f.58.2026.12.01.05.43.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:43:10 -0800 (PST)
Message-ID: <26135f2a-1a0a-4297-b526-2e206ee0d0e0@gmail.com>
Date: Tue, 1 Dec 2026 14:43:09 +0100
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
To: Stefan Wahren <wahrenst@gmx.net>, Mark Brown <broonie@kernel.org>,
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
 <484e2b18-e282-4543-9058-3c472e6212e5@gmx.net>
Content-Language: cs, en-US
From: =?UTF-8?B?S3J5xaF0b2YgxIxlcm7DvQ==?= <cleverline1mc@gmail.com>
In-Reply-To: <484e2b18-e282-4543-9058-3c472e6212e5@gmx.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hello Stefan,
thank you for reviews.

Dne 29.11.2026 v 21:04 Stefan Wahren napsal(a):
> Am 27.11.26 um 16:21 schrieb Kryštof Černý via B4 Relay:
>> From: Kryštof Černý <cleverline1mc@gmail.com>
>>
>> On BCM2835/6/7, sdhost gets its DMA channel from bcm2835-common.dtsi.
>> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>> added the BCM2711 DMA controller but gave sdhost no channel, so a
>> BCM2711 board that enables sdhost runs it in PIO mode:
>>
>>    sdhost-bcm2835 fe202000.mmc: unable to initialise DMA channel. 
>> Falling back to PIO
>>
>> Add the same dmas as on BCM2835/6/7; the BCM2711 legacy DMA engine uses
>> the same DREQ number.
>>
>> Tested on a Raspberry Pi 4 B: the driver gets its channel and reports
>> "DMA enabled". Nothing on that board is wired to the sdhost pins, so
>> transfers are untested.
>>
>> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> Disclaimer: I never tested SDHOST interface on Raspberry Pi 4. But 
> according to [1] the pins should be the same as the EMMC2 interface. So 
> in theory this only requires a change of the muxing.
> 
> For this change it would be better to have:
> - this really tested (e.g. with an SD card)
> - a real use case in the commit message
> 
> Best regards

I do not have a real use case for this interface, it is not used in 
products I am working on. Purpose of this patch is purely to make 
downstream closer to upstream, so I am okay if you decide we should drop 
this patch.

Hypothetical use case would be second SD card on Raspberry Pi 4B. 
Customers like to store data and the USB is outside and is less 
mechanically reliable than USB slot outside. No PCI-E present.

I tried to test it, but I do not have a reliable tooling for it. I have 
tested it with a micro SD adapter, that is meant to be used with SPI, 
not SD, so there are some random bias resistors and capacitors and two 
data lines are missing. Also my jumper wires were very thin and long, so 
probably EMI issues were present.

Test (50 MHz on 1-bit, 1 MiB blocks):

Read:
PIO: 6.2 MB/s, 12130/s interrupts from sdhost (mmc2), 100% usage of cpu core
DMA: 6.1 MB/s, 23/s interrupts DMA - none from sdhost, negligible cpu usage

Write:
failing on both PIO and DMA, not sure if an issue with driver or my test 
harness. On PIO fails entirely, on DMA every last written sector lost.

I will remove this patch from next series if you conclude the arguments 
are weak. I am ready to send it as soon as you decide it.

Thanks again for your assistance.
Kryštof

> 
> [1] - https://elinux.org/RPi_BCM2711_GPIOs
>> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
>> ---
>>   arch/arm/boot/dts/broadcom/bcm2711.dtsi | 2 ++
>>   1 file changed, 2 insertions(+)
>>
>> diff --git a/arch/arm/boot/dts/broadcom/bcm2711.dtsi b/arch/arm/boot/ 
>> dts/broadcom/bcm2711.dtsi
>> index 0680a0b1ca67..e18f11fb7f00 100644
>> --- a/arch/arm/boot/dts/broadcom/bcm2711.dtsi
>> +++ b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
>> @@ -1155,6 +1155,8 @@ &sdhci {
>>   &sdhost {
>>       interrupts = <GIC_SPI 120 IRQ_TYPE_LEVEL_HIGH>;
>> +    dmas = <&dma 13>;
>> +    dma-names = "rx-tx";
>>   };
>>   &spi {
>>
> 

