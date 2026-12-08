Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750013;
	b=rSAmP3OWZhPXu/UbRSpkebTkBKtw0n1fKnTEP1R6IHhBmSj3breCeLQPhaf1KuMe9opa
	 iausaNWlfRmkhhap/H7AQf70qaQ431MO5XxVfkPS1cV+kvcrVw7o7sAlcFB2GbFaxsktE
	 eV4BAL1+T65mkOInXMoSP/d/F8E9RphXFmziY413CkxDtAxI17925SzmzJ+Q7HJDJ/5v9
	 nCi15tTROCd/uAQ7hzsfh+yEel5zjY9js1BP6+03XrgYbJ/p+ntUU4kFLyaYWtsNBlia7
	 h6Ts8vCxbL8i1mK+At8e5d0X/Kkwp70DqOftpEPADSafun+XT1zzc6sYXLDJDMlFrOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750013;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=fcHsxIMACM78PGrpKCtbklP1+uo99BAjeNwOE/Qj8DE=;
	b=laGlccRtqNWou+6dnUSXhEOI/C6LCJajvfnhQtb9FQBTR7CYN3NC2xhCO0ZdeZBXP4ka
	 rXijQHSrdLx0mryJVj4aB7MQ1kHW2djYV/K7FNrpBotQ7Zz2WlziwiK3OxedG2Z/P0E1c
	 2sG2ZWt0VQ6gxZ3Ht/FiHYVmU/RNwwuLW5iDmDMCOzeCEOoyhmvCywsAnEV1kCEprSea8
	 E/+Nk0cv7LLzOaLZNr77SKHLUq7ggTYfrLKfomzMDUcHzNaqKrXOhtp+m996PbnirceaV
	 0VfQiYrECMfWUMgsyAOfAbYTodIBrgo7J8VTLsiYm42eMDoeLgN6rix+AFeI7wMBYZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UHMJWyzq;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF42606A33F
	for <linux-spi@vger.kernel.org>; Tue,  8 Dec 2026 17:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF42606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UHMJWyzq
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so19292a91.0
        for <linux-spi@vger.kernel.org>; Tue, 08 Dec 2026 09:13:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750012; x=1797354812;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fcHsxIMACM78PGrpKCtbklP1+uo99BAjeNwOE/Qj8DE=;
        b=i2Ang5RIvKGR13flhQIPP4XAedB+4li/odEwoyPK3oqIf4VK3LtL8JNgxA+NtvBsqk
         z+YFPbZzTsUHEsctL7jicqsDFkr/CeXkmFelTgyo64U3z1TSjkQ4Amea9SqEDS7FaY0S
         q5rvCT2yp/IrkjqJMHZ99yzqe+UjctrCn0b4b1bvXV4P1KA7NjC9JvptxAtqQKYa8Y/h
         2pIPQPfBc236FMaDMdxDcdFIKMW9cDVU2OX8LM8ohFr2VPqvEKZjic3Y5tCAibu+o6bt
         IWuwRtFme2ik2/+fKbCotMESGn/Eejjhwbc+gNVhiZlU31gaJQrrIsCmPI7pBWdEvwZn
         VevQ==
X-Forwarded-Encrypted: i=1; AL+hErGS1mWhip9m9NhSZZ7tI/e0dOcQREXNlcxZ86asXX19BoT7HWtwgcNq2M97aUbck4jQFkjZNe0pc6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7zp5xrLtlK7LvfFZUiG4oBZeWUdRbaH3eqVGn1hf1pxEcqtMO
	B/muTqCxfNTxc5i1Zo5+5N79XRqnp1Xz9fRHK+PKUmwHy8AxpUdh1qlq5UPCzX+iDLBPJN7yOlC
	X4G83qvuW7PbFt6PKnRyHxAkZEGXvwMCr/yutK1y0Px/Oph3NynhI9ePxDjOoJXLbhVKhnVfjiZ
	ntKf60c6lwGsttbBF5zlme63HhcBtxCre/+XVw9TC+T7nDPLf4XxU103xKugDFj0g8M3DlTIW07
	T4MCjQumzVAVcSAsujn
X-Gm-Gg: AZFdTZex3ai3qo/3BIXUaNTeN8jhOZjeCQWK9MxkiyaLa5hsJXRA8PE+zdpgL4+PpTc
	DMOxmLBPhmydoKlU1Dv7BOtzXyEKyutBYfv0ScEUgl/PCPvsxr3ndiDEAB9TN9u+nqSEcd1IlB9
	lipkT0YVj78rkBV9X8zdwZyCpVVGo2RhrFYoDMCuLfxhL+Uqo7VzeuOxMwx3PgdZBLpsG3EV4Km
	ztiUjmXPFMZ7V5lWeYSyrU/i/4puVGFMkMvEFom277KSiZeSA3pIMzoUc07GXJ/X69ARn+eK8/r
	oQxTUKW6o4utXfme7TGE5Z4zjW6kR0g77iD1MUjyfu0GHAlP8I5k8Upj5ffNCV8SlkPiq02vlJS
	PT/F/RAbzMupoVaqg4U/8t1Jsl6u2uY+OrsCD7tiHvIRK+iwFL/9q+D4Zj71h3P7sxrnopdW6q4
	slFt0QuI4W9Kxdef4vRcZJvBw15tENXRgbpNJbjIbB
X-Received: by 2002:a17:90b:2b87:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3b86f726b84mr200883a91.41.1796750011661;
        Tue, 08 Dec 2026 09:13:31 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84f5ec0e8sm805452a91.1.2026.12.08.09.13.31
        for <linux-spi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 08 Dec 2026 09:13:31 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9212d968d19so755036d6.3
        for <linux-spi@vger.kernel.org>; Tue, 08 Dec 2026 09:13:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796750010; x=1797354810; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fcHsxIMACM78PGrpKCtbklP1+uo99BAjeNwOE/Qj8DE=;
        b=UHMJWyzqd0RzKAadhESnRZZTI79mwDnjZS+KyXnU1DG1um4blstSwRXb4SSdVf13g5
         9HHFt+fH/9Ml7peb33UeBUK49aJHz3+BKvmSDIv1XpYxbPn+cXA+OxVyiHon/I3dZLED
         7Uk0ffgygnUGAKIk7D/9cfB8OOqpijKFAjOF4=
X-Forwarded-Encrypted: i=1; AL+hErENJGZOt9BRmxNxj7QCbFnMIcO2s4IpV59wHUuZ5yC9rVuJQqUzTjzRjmwpI/QQSKDhv/PqPIDsYR8=@vger.kernel.org
X-Received: by 2002:a05:620a:648e:b0:93f:21de:f3da with SMTP id af79cd13be357-94ac2e49fa5mr35083285a.15.1796750010438;
        Tue, 08 Dec 2026 09:13:30 -0800 (PST)
X-Received: by 2002:a05:620a:648e:b0:93f:21de:f3da with SMTP id af79cd13be357-94ac2e49fa5mr35076585a.15.1796750009887;
        Tue, 08 Dec 2026 09:13:29 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f38ac96sm1212133085a.4.2026.12.08.09.13.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 09:13:29 -0800 (PST)
Message-ID: <1df0a0c8-4495-4b99-a699-7d4d31c25195@broadcom.com>
Date: Tue, 8 Dec 2026 09:13:25 -0800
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
To: =?UTF-8?B?S3J5xaF0b2YgxIxlcm7DvQ==?= <cleverline1mc@gmail.com>,
 Stefan Wahren <wahrenst@gmx.net>, Andrea della Porta <andrea.porta@suse.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Ray Jui <ray.jui@broadcom.com>,
 Scott Branden <scott.branden@broadcom.com>,
 Kanak Shilledar <kanakshilledar111@protonmail.com>,
 Florian Fanelli <f.fainelli@gmail.com>,
 Conor Dooley <conor.dooley@microchip.com>, linux-spi@vger.kernel.org,
 devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Miroslav Ondra <ondra@faster.cz>,
 =?UTF-8?B?TWF0b3XFoSBIw71ibA==?= <hyblmatous@gmail.com>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com>
 <20261127-bcm2835-spi-dma-v1-2-8b134991ba2e@gmail.com>
 <bb3deda6-372b-47d5-a43e-da3fc71bcdb4@gmx.net> <axbID6J0CGYS3urz@apocalypse>
 <30618e5c-4f6e-4f0e-a68a-46a4d786fad0@gmx.net>
 <8433c9b8-2631-40e4-8184-8dd3cdaa48f1@gmail.com>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <8433c9b8-2631-40e4-8184-8dd3cdaa48f1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/7/26 23:55, Kryštof Černý wrote:
> Hi,
> 
> Dne 07.12.2026 v 15:55 Stefan Wahren napsal(a):
>> Am 07.12.26 um 15:51 schrieb Andrea della Porta:
>>> Hi Kryštof, Stefan,
>>>
>>> On 20:43 Sun 29 Nov     , Stefan Wahren wrote:
>>>> Am 27.11.26 um 16:21 schrieb Kryštof Černý via B4 Relay:
>>>>> From: Kryštof Černý <cleverline1mc@gmail.com>
>>>>>
>>>>> On BCM2835/6/7, spi0 gets its DMA channels from bcm2835-common.dtsi,
>>>>> where commit 3ce82be9ae3d ("ARM: dts: bcm283x: Move BCM2835/6/7 
>>>>> specific
>>>>> to bcm2835-common.dtsi") moved them together with the DMA controller.
>>>>> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>>>>> then added the BCM2711 DMA controller without any of its users, so on
>>>>> BCM2711 spi0 falls back to PIO and logs an error:
>>>>>
>>>>>     spi-bcm2835 fe204000.spi: error -ENODEV: no tx-dma 
>>>>> configuration found - not using dma mode
>>>>>
>>>>> The BCM2711 has the same legacy DMA engine and DREQ numbers, and the
>>>>> /soc dma-ranges already limit spi0 to the lower 1 GiB that the engine
>>>>> can address. Add the same dmas as on BCM2835/6/7.
>>>> Andrea della Porta is working on 40 bit DMA support [1], so I doubt 
>>>> this
>>>> paragraph is correct from hardware perspective.
>>> I think this is correct, we have two buses on BCM2711. SPI is on the 
>>> legacy
>>> bus (/soc) where you can only use legacy DMA. Other high speed 
>>> peripherals
>>> are on AXI4 bus (/scb) and can therefore uses DMA40.
>>> Since this patch is only concerned with the SPI, everything is fine.
>>>
>>>>> On a Raspberry Pi 4 B, 64 KiB transfers at 31.25 MHz go from 26.8 
>>>>> Mbit/s
>>>>> with 11% of CPU0 left in PIO mode to 32.5 Mbit/s with CPU0 nearly 
>>>>> idle.
>>>>>
>>>>> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>>>> I don't think this is a bugfix.
>>>>
>>>> Full DMA support wasn't intended by this commit:
>>>> "This adds minimal support for the new Raspberry Pi 4 without the fancy
>>>> stuff like GENET, PCIe, xHCI, 40 bit DMA and V3D." [2]
>>> Agreed, fixes tag shoudl be dropped, this patch is just addressing a 
>>> performance
>>> bottleneck, not a functional one.
>>>
>>>> In general I think this change okay, even there is no 40 bit DMA 
>>>> support in
>>>> Mainline yet.
>>> Correct, this patch has nothing to do with DMA40, so:
>>>
>>> Acked-by: Andrea della Porta <andrea.porta@suse.com>
>> Thanks for clarification, I agree with Andrea. Sorry I was confused by 
>> "BCM2711 has the same legacy DMA engine and DREQ numbers ..."
>>
>> Best regards
> 
> Thanks both of you for the feedback. Unfortunately, I did not manage to 
> send a new version before Florian merged it into their tree.
> 
> Is there anything I can do now or just keep it as is?

You can send me an incremental patch and let me know whether you want me 
to squash, fixup or replace the commit. Please try to do that in a day 
or so since I need to submit the pull request very soon.

Thanks!
-- 
Florian
