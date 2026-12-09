Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801689;
	b=SQCU3VP3rGtkX3sXZPalwHKwIJcY8V+vB+aYhJg8VdHc7M3y71aq13A5gjy6Khy/Hk+C
	 TUS7D550r63LrpReK8RCmeuHuL5l2IZKMwL69uZnGnuvqXiXBTQGye+AFw70XFk5m/lor
	 vR7ZkT4qNDnyTrPqSPoTO4dab+E9UVyqG75Wte/anfPdKoI6y/Zy7IU7GKyzHSU+VKSPQ
	 L9tckgYq33INpqVPzZJgR8VU+TF6xcYu2uATuff4e4Mv0H6dsOAFM7JE4sZ1HoCS0aBke
	 shWNpUe44YviugMl8qTerIJtH2tm/NAIjni0Ze1PQcEUhEFq81q5gNy4hysm+3BgmPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7I/ekKJSaq+otUmE0+3Shil/fuTtVvVE8/utMv8pMC8=;
	b=bh0Bx7+8QvDOUdzxUF8Qi9BIW1HoeLJE5ZuzCZ4KMrl0qaXnaTtFfmcwPLfz1s+IeLj4
	 ujvx+r1CKqLEi6bqbj8s2UQzKLhuQ6Ej0A0gYyQf9XZ985FUeq9t2vhEPqMbLwCQgps18
	 P8X6m+Dp99Kr1hkrXD4MAlcptCawhwhPmmrK/GX3PrTRD2KuH6zu09c3214rE6AV64VR1
	 DiTAYpCetNoRIsGk+Bt96gHPJXfDE00KmofslD0dWvqhndL8vc47AjbeHNQz76TD4X9aP
	 5fH5cLVvVkKpsF9ScUzbo6ZCtmnQggRcb1bkuwhzuY2cVDoNRvMRAgAUStiCIWDpCeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clJwQqgd;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5E8606A69E
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 07:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A5E8606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clJwQqgd
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a9be758734so480161f8f.1
        for <linux-spi@vger.kernel.org>; Tue, 08 Dec 2026 23:34:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796801688; x=1797406488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7I/ekKJSaq+otUmE0+3Shil/fuTtVvVE8/utMv8pMC8=;
        b=clJwQqgdh6TibuNEqNxls2K5rf/07PzwNEHDzHJm/AbLJaXAADBJ67doRmdFFYkDjN
         Od6OEqbdFKej/ZpnrEBzV3wEx3L/T3x++5DT8K/OmhJo4q8GOJE+BQbMSQYpi7bnxEsJ
         HwJn88x3hUQvJEaQ1gJpfhFxiccYgo74aaB178TKR+UBvcZf4VD+5jkIHBM2Zvka48lJ
         W2P+oLVb0u1+x9pimpRNBqGCUiJ7JojFR8NMMNnfbcVHdmWlClQllPOvsHCbsyg8SnkD
         U8uTUF08Uzza+juwAQjW9Jp/Cnd22B3NyvX9U8oJEjrmKuECLH/+c4vfw2jT1b24ihpd
         hwhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801688; x=1797406488;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7I/ekKJSaq+otUmE0+3Shil/fuTtVvVE8/utMv8pMC8=;
        b=2Qp7GJEJaSc3Pqk+t6HbKXqkro0/QFe2E4ggpKDncOXSfwO5n5QoGAl9GT9VmgLk/k
         jxFTtvq9siZ+L5+/Nylrl9jJj6VVZnMtWCR3tWme1PkyOFDHFFp5oOwUk6tjSrpOhjIl
         XSiS9dUw0DNc9UQqQ9XulyFYxLilnxm54VkH4kvNAJl7NW3DpwEDxDBM0TR4pvdlRggF
         9koCZhiNz2GAXGHEaqyjcteUSVtLewCme+HRUB6Rv+v7KyokKckYq3+WI+Mg5Km1jXN8
         QIG8oxnl7IAj1cerNaU3/T1TNwd2AsiqQOFFBYLMpKRXLVkEQFRmZ5Rw1mJ1bXTKtUcx
         eUXQ==
X-Forwarded-Encrypted: i=1; AL+hErG2vzPoh7fWIF6vN7w4QiHT1rneyE2n6AblB2l9Qq3gyh1pA+NgPl3k0jNA9x/iU4wDzs6LATitWzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCyUW1KIKdyPQD91icPLywX5igymmlGyk9wvQlyRTq/41ZMlJ/
	XYv/8/+nBFS5eJ61BWtG4OlQg4n/PJEjOWxov3pshM7FM+IeNpm8p7r4
X-Gm-Gg: AZFdTZchW21Thi6q0+gz93L6h+lHQnoe0mxXqEZHUtKVS05rbfF8lHGxoaDy8vUs3CY
	0npTnLedkSrGKgUb786h/ak6yePmkzfaDb7P21/Fz1f64F9akdx5Cufkc/yPestbsqZi6RCEdSz
	46t1Uvm4Ykmftbe25qmvfBAFTfrig2cTBrgDBvEW4hMKMYOk0N8vDolKUKGke0sWYLX3qFz4OPl
	e1reUdF7/YxLQtITwumcbQfCCtI/9vOSldcENCBm9lSsr3pkBNg8h87KOSPkoc8e+Wd5CRuA1Dn
	tOM3DLIKc9ZVQ+5qviWKwO3b4I4xefFIWPk5kuVFHDcsLTc0ygtePplgr28GnXlXuGc7kSA1ivs
	XmzoOFMXkSlsOMLFAL8Zt3EvtbVu5woyUdL4r3+jMKyJ7x+SMKlBxaVUgfH/XYddDlICqzod9A8
	h/917ZemZEurHXO1QCGRUi95G42szS7G7WcV9NWu9jYS/W7llGBjShih42LgZGXQDofqrl3VQbZ
	V3ON47xZjH6z/ldBsbk50T4kAOWd61xYe25ebrjOrq4w2Frf4yVLFX5f3FK3TUmjNHfpNCfvxzv
	Jk1f8ExExI1y2eI/qjlUMMZ5ipG0OtWOwEzFlKoYKdI7VZoIzMOO1siCFw/zabna8rBHTOjr3QZ
	L6+Vx
X-Received: by 2002:a05:6000:1887:b0:4e0:79db:232d with SMTP id ffacd0b85a97d-4e079db2366mr2928762f8f.37.1796801687636;
        Tue, 08 Dec 2026 23:34:47 -0800 (PST)
Received: from ?IPV6:2a02:e98:40:8091:9582:fff1:9147:f8f5? ([2a02:e98:40:8091:9582:fff1:9147:f8f5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006aa2sm4623887f8f.37.2026.12.08.23.34.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:34:47 -0800 (PST)
Message-ID: <43d3bc57-3588-41bd-ab96-ce0740269f95@gmail.com>
Date: Wed, 9 Dec 2026 08:34:46 +0100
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
To: Florian Fainelli <florian.fainelli@broadcom.com>,
 bcm-kernel-feedback-list@broadcom.com,
 =?UTF-8?B?S3J5xaF0b2YgxIxlcm7DvSB2aWEgQjQgUmVsYXk=?=
 <devnull+cleverline1mc.gmail.com@kernel.org>, Mark Brown
 <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Ray Jui <ray.jui@broadcom.com>,
 Scott Branden <scott.branden@broadcom.com>,
 Kanak Shilledar <kanakshilledar111@protonmail.com>,
 Stefan Wahren <wahrenst@gmx.net>, Eric Anholt <eric@anholt.net>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
 Conor Dooley <conor.dooley@microchip.com>, linux-spi@vger.kernel.org,
 devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Miroslav Ondra <ondra@faster.cz>,
 =?UTF-8?B?TWF0b3XFoSBIw71ibA==?= <hyblmatous@gmail.com>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com>
 <20261127-bcm2835-spi-dma-v1-4-8b134991ba2e@gmail.com>
 <20261207181729.768983-1-florian.fainelli@broadcom.com>
Content-Language: cs, en-US
From: =?UTF-8?B?S3J5xaF0b2YgxIxlcm7DvQ==?= <cleverline1mc@gmail.com>
In-Reply-To: <20261207181729.768983-1-florian.fainelli@broadcom.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hello Florian,

Dne 07.12.2026 v 19:17 Florian Fainelli napsal(a):
> From: Florian Fainelli <f.fainelli@gmail.com>
> 
> On Fri, 27 Nov 2026 16:21:09 +0100, Kryštof Černý via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org> wrote:
>> From: Kryštof Černý <cleverline1mc@gmail.com>
>>
>> On BCM2835/6/7, sdhost gets its DMA channel from bcm2835-common.dtsi.
>> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>> added the BCM2711 DMA controller but gave sdhost no channel, so a
>> BCM2711 board that enables sdhost runs it in PIO mode:
>>
>>    sdhost-bcm2835 fe202000.mmc: unable to initialise DMA channel. Falling back to PIO
>>
>> Add the same dmas as on BCM2835/6/7; the BCM2711 legacy DMA engine uses
>> the same DREQ number.
>>
>> Tested on a Raspberry Pi 4 B: the driver gets its channel and reports
>> "DMA enabled". Nothing on that board is wired to the sdhost pins, so
>> transfers are untested.
>>
>> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
>> ---
> 
> Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
> --
> Florian

The SPI commit message looks okay without the fix. If still possible,
please remove the fixes tag also from this sdhost patch (same reason as 
on spi). You might also update the test paragraph, but that is not as 
important:

Tested on a Raspberry Pi 4 B (on v6.12) with a microSD card on GPIO
22-24, 1-bit bus at 50 MHz. Reads run at the bus limit of about
6.1 MB/s in both modes, but in PIO mode sdhost raises 12,000 interrupts
per second and takes all of CPU0, while with DMA CPU0 stays about 97%
idle. Writes fail on this jumper-wired setup with and without DMA, so
they remain untested.

This is everything for this series. Thanks a lot!
