Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716527;
	b=aIgFEAfiBwoGINlCvtlNVAptVMAegB4vip5ew15WNTx64mVTG6NK4NsOF9VN9Rd5sokY
	 M3IiXTI8KO618VI7w/+mWxtQF+f6cJjHZ4Z6bGtFmOHxXFAeftL4W3oZ+q+15tlaOlhBJ
	 36jV5gGDJ69l0j6pmKreqBroZ3LNZdLVkVzq5F1WN7SzEz4jgDIlbazR0+s8dc+rbSE/F
	 Gd4qltamL1zgtvrpCUMfLwdxdGtXF6PpDwsWBMK3CThswmZnABIkRuCWCnvoRbLZK7Str
	 gnzTipN2+hKjJNuilcVHaQnHgaWMV3uewHPYT+XzOFP/5lvNH6HjagrE+wosP1mL8AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=W/Y/Pv0zrNRQiAcNhOMH7pXq0mznLL9u+bHSF/kjdWY=;
	b=y4edTW0l0OFvWxXjyzDndHaHgBDVwbsP7CIMRz769naVHfnHtgTj1dDUG+HIf7oPVhnS
	 lGBW8ZdGd87564+/g6dB9HE1FJEHbOhnguCDzA9D0eXCBxC0MmzrFh82KkCaWHbEIUq73
	 4/XKkjE14P5Tmy6GC8pzMxt2suJ40mCs6JW/3ut5Ir2L0wostUvuIeU7VwrdjGEyEo89j
	 ogBi97i8iEthG5j4QJudHGyCiPHmfIia4A8Q2QbBES23ub2vXx+nxn2zNzwA3NBeLnzt3
	 Qb5giINnz2y78fuq5skRiehlF8ARrZ1ek97hppU6/3uSMlQUGkwaF4i1jpgjazXJBCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ned8tOOp;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29B8606A32D
	for <linux-spi@vger.kernel.org>; Tue,  8 Dec 2026 07:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A29B8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ned8tOOp
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso37325445e9.3
        for <linux-spi@vger.kernel.org>; Mon, 07 Dec 2026 23:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796716525; x=1797321325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/Y/Pv0zrNRQiAcNhOMH7pXq0mznLL9u+bHSF/kjdWY=;
        b=ned8tOOp2X4VGhdOQjE4M+628QnsN3FqqHQ6bgI8Sxvu8wW7V/f+Cqai31q/Us7cys
         zuFJmje08WCxjCrLqxFKfpmNGqkCzPOPE9tk88G2K+/Px5b60LhsKnWo0YQvz40S3ORp
         49ocFP1/21+FQIPSdAys3+zlV2gUxJPbMqCGW7iWB/leq0sK6ABxc8utv/gsNso2wZpD
         jFyB2cVxiYWaEOWnDNWw4T5Y5f1YAKrRjQj2yWfRu0moE7HmIH1w40b7g1TVZfDojTws
         EHXfwHviWwPPIGoUk4EEz2+g7ImBUA0fo9fG/YIDfO7mYNAOH/z+atYJ0917zpwA2I1f
         AAvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716525; x=1797321325;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W/Y/Pv0zrNRQiAcNhOMH7pXq0mznLL9u+bHSF/kjdWY=;
        b=KTS8boai21onVP1ELEnayIRdGNRDWPjxumBR9DxCsT/RaHyVka75BiGt9I+XgDMyg9
         6qh2nU+TWdA6OBt3b1HATHjpz1DOMwgHejUPw3dRzCc2y1/aza9SemspGZC3bSifqjId
         qX75fYm17/+1LuabBZ32gxwruYEYgoMji07J/bJbOtEIkO1PRwmvcFYnI+wcfD2enFhV
         U4cVoEFFWd5g2SJkmbKm7v8fR7T493zGUXvLho//dZxPrR+MFxCcZQ5omIR2xcZTWam0
         VXgd+2HrddzzJ7ehv8gMRVvuYc7ExrppQgmCht9oIQib4bCWcB69QOJ5mkackq3vtwFE
         CN9w==
X-Forwarded-Encrypted: i=1; AL+hErEoiSTVWMbV99Remj7CFT9uiS5u3cCwD3mHC06EIc0HZT3ozhBsPQ0D6/8K4y5lpDatwYmZIlBdTQc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vjmpxlwqbtnJkIhHakjnOXdKpg9QTnyNBCW8UOEZ6k5gva1VP
	OLJfP+/sR+tv9VnmjvmvW+6oPPk/akJRgMUXhTJnrX4dSfZ3OFSshlQt
X-Gm-Gg: AZFdTZdkdAZ+mslVTH8+l8m5CVqhXNsGi0IUPj9PFz1MqYdhw4BvzMwicDp7qdHYvui
	WpXfKxKkKb7Q0gQtv9wVd+SUDLxdWcQOuwDTKslNxyrfwo3YefTgfXTwFTnuykWCIn00qrklUXp
	Ol265ZaBpRtASKFSJNy2d3DSjlmTEc5gPgVpUzxlcB/b2/RcedR/pIRl+MJJvzt8rhkzR6nX3ej
	hq86zQKnFcigU/ASKVMSEKa1mJkhVNgOBreMMYJlORO2Lr+YCKUP6DcW1/OQTWn/qPIclFdknbi
	QipYEYtwu7q5DOYp8nYCuOpXfcKnLp9fIte5r7V7GnX0N9hXqrMM6EWvealTgqrVMdQUvoBJml0
	g/teQfcOwbxLADIHP2Ttbsbxj9DHV+JGowEnG0vbYEW25hZEqlmCTn1ZyQZJxQwbT+2W3krxJLG
	dt7KUU0QFKYFa1B3FXQPEeAY5QlhBfjdjKAuKwqWkaeIywtFlYmIxbVi7AbpmH2/CJFdX+dIbHd
	DX7XowELAYOAPLvuKdHrHXELxU05PTfB45MfQXCmzMibgN06kDYcT4RxNiHaH+7tw9m6+AhVrGz
	NQrNpdJ+8KFNHLhwlOHwMP33DHDqr9PFwxARUiPBMX8dPf6qdbYtODNSN+jkf3jH23YXsssQYJu
	/mwLt
X-Received: by 2002:a05:600c:670d:b0:4a2:5ca:767f with SMTP id 5b1f17b1804b1-4bbeb6ef3a8mr258305645e9.4.1796716524848;
        Mon, 07 Dec 2026 23:55:24 -0800 (PST)
Received: from ?IPV6:2a02:e98:40:8091:8d02:3c72:649a:b530? ([2a02:e98:40:8091:8d02:3c72:649a:b530])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bec7cesm52444535e9.10.2026.12.07.23.55.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:55:24 -0800 (PST)
Message-ID: <8433c9b8-2631-40e4-8184-8dd3cdaa48f1@gmail.com>
Date: Tue, 8 Dec 2026 08:55:23 +0100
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
To: Stefan Wahren <wahrenst@gmx.net>,
 Andrea della Porta <andrea.porta@suse.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>,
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
Content-Language: cs
From: =?UTF-8?B?S3J5xaF0b2YgxIxlcm7DvQ==?= <cleverline1mc@gmail.com>
In-Reply-To: <30618e5c-4f6e-4f0e-a68a-46a4d786fad0@gmx.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

Dne 07.12.2026 v 15:55 Stefan Wahren napsal(a):
> Am 07.12.26 um 15:51 schrieb Andrea della Porta:
>> Hi Kryštof, Stefan,
>>
>> On 20:43 Sun 29 Nov     , Stefan Wahren wrote:
>>> Am 27.11.26 um 16:21 schrieb Kryštof Černý via B4 Relay:
>>>> From: Kryštof Černý <cleverline1mc@gmail.com>
>>>>
>>>> On BCM2835/6/7, spi0 gets its DMA channels from bcm2835-common.dtsi,
>>>> where commit 3ce82be9ae3d ("ARM: dts: bcm283x: Move BCM2835/6/7 
>>>> specific
>>>> to bcm2835-common.dtsi") moved them together with the DMA controller.
>>>> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>>>> then added the BCM2711 DMA controller without any of its users, so on
>>>> BCM2711 spi0 falls back to PIO and logs an error:
>>>>
>>>>     spi-bcm2835 fe204000.spi: error -ENODEV: no tx-dma configuration 
>>>> found - not using dma mode
>>>>
>>>> The BCM2711 has the same legacy DMA engine and DREQ numbers, and the
>>>> /soc dma-ranges already limit spi0 to the lower 1 GiB that the engine
>>>> can address. Add the same dmas as on BCM2835/6/7.
>>> Andrea della Porta is working on 40 bit DMA support [1], so I doubt this
>>> paragraph is correct from hardware perspective.
>> I think this is correct, we have two buses on BCM2711. SPI is on the 
>> legacy
>> bus (/soc) where you can only use legacy DMA. Other high speed 
>> peripherals
>> are on AXI4 bus (/scb) and can therefore uses DMA40.
>> Since this patch is only concerned with the SPI, everything is fine.
>>
>>>> On a Raspberry Pi 4 B, 64 KiB transfers at 31.25 MHz go from 26.8 
>>>> Mbit/s
>>>> with 11% of CPU0 left in PIO mode to 32.5 Mbit/s with CPU0 nearly idle.
>>>>
>>>> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>>> I don't think this is a bugfix.
>>>
>>> Full DMA support wasn't intended by this commit:
>>> "This adds minimal support for the new Raspberry Pi 4 without the fancy
>>> stuff like GENET, PCIe, xHCI, 40 bit DMA and V3D." [2]
>> Agreed, fixes tag shoudl be dropped, this patch is just addressing a 
>> performance
>> bottleneck, not a functional one.
>>
>>> In general I think this change okay, even there is no 40 bit DMA 
>>> support in
>>> Mainline yet.
>> Correct, this patch has nothing to do with DMA40, so:
>>
>> Acked-by: Andrea della Porta <andrea.porta@suse.com>
> Thanks for clarification, I agree with Andrea. Sorry I was confused by 
> "BCM2711 has the same legacy DMA engine and DREQ numbers ..."
> 
> Best regards

Thanks both of you for the feedback. Unfortunately, I did not manage to 
send a new version before Florian merged it into their tree.

Is there anything I can do now or just keep it as is?

>>
>> Thanks,
>> Andrea
>>
>>
>>> Thanks
>>>
>>> [1] - https://lore.kernel.org/linux-arm-kernel/20261127122236.4976-1- 
>>> andrea.porta@suse.com/
>>> [2] - https://lore.kernel.org/linux-arm-kernel/1570375708-26965-9- 
>>> git-send-email-wahrenst@gmx.net/
>>>
>>>> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
>>>> ---
>>>>    arch/arm/boot/dts/broadcom/bcm2711.dtsi | 2 ++
>>>>    1 file changed, 2 insertions(+)
>>>>
>>>> diff --git a/arch/arm/boot/dts/broadcom/bcm2711.dtsi b/arch/arm/ 
>>>> boot/dts/broadcom/bcm2711.dtsi
>>>> index 5e3b4bb39396..8ebf52b20c66 100644
>>>> --- a/arch/arm/boot/dts/broadcom/bcm2711.dtsi
>>>> +++ b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
>>>> @@ -1154,6 +1154,8 @@ &sdhost {
>>>>    &spi {
>>>>        interrupts = <GIC_SPI 118 IRQ_TYPE_LEVEL_HIGH>;
>>>> +    dmas = <&dma 6>, <&dma 7>;
>>>> +    dma-names = "tx", "rx";
>>>>    };
>>>>    &spi1 {
>>>>
> 

