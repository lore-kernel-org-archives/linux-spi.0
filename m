Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751734;
	b=NieFbF9FnO1UZbmUu786p/pmmXQPCZ0qs2451qQxBvkL94a7+sE0IdXVgh4sqJ6SD87d
	 D04Bw8zDpwWITHWMD4yCoTBJ4dd8g1Ozp2xGM87PCvVRWEYrjTD3LrLH65JG2xTQTN8kn
	 XgQ68nbs/btfNz8kwPYQEisBHgMP7eGdqxqhYEUWnf3JDufwBe2BrnrE1XtzyRJu6V9if
	 KE1E6iDQe167DbqJYTV9lhEtFHrQjJrY/kliVbF6f4DvyQeElpvd8xN/L5kctQcMJyLP9
	 9QDPx9wrPO5tl/1XSWSgGiOLLK2IL75E8SsfGVNTPNSRHlhqySnQD0SnbMexM3XmkXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751734;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=ovWTXAHErPMJnGZuJi7uVkYpzI9/gDHWAn4NwusFNOc=;
	b=n+vCXO/sXD1MpsoXE+vTjz9UiTfmyv1Dv8DTctVrwuOOLutBK+eUslbQlZBPKh1IXRih
	 xFBXX6uDt1YFXcMdKxzhisKIVjoffwjmLIJahhBl/mjWam2gYVc4GbeSbb5r0ph3y5sl8
	 eUM1vP3+5DXJjDhxYApmlqwykTjbXhojsTgcatzgE1EhI4RbHXME+QJewIedrOPezUdob
	 cNwGeaTbTaLuA4GKoJRLWTF9dRjoqXOT9ySHYKZp1VC5rdGtTXg3T8K220pgSXTbtc54b
	 NZtpm/7NEuj8XYZOtr72UE3bem/QALmaFimWzBYZcrzGkoMG/PoqxRsSegnviAvD7Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=Me2Sd5jo;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A28606A31D
	for <linux-spi@vger.kernel.org>; Tue,  8 Dec 2026 17:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=Me2Sd5jo
DKIM2-Signature:  i=1; m=1; t=1796751731;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LXNwaUB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:BzPn193+Mlc/xx0uf6hAG5yfJ+nf
   QGJ27nj0SIVq3iZ+qqneELIS1lAWrQ1/r9cu1GLWmh1VKMEi9roECl8bw11LuCSbzjae36tza+T
   Zk1f4wIrmyMGX3cFkU9JvJOleCiSFygs+CYkMOtzvIgBQ0H7FT1BwtWg8GO377WSbk9DFTuBQ57
   40GYTfCu7s3xxIAjMGu1BvT2U+xAKgzSmHcaX4XxrYqiqMD+VvNPxTmNh7jY5ZJK/JIVtv33EkV
   4wwQkDRAVh6IQQGoLJQ8qkfDsaLUB14NGJ8PsRTSkEEDAJsWp6LeSyKnZM3/EAGbP8ZtdeJKhjN
   gIQy3F30J1La5w==;
Message-Instance:  m=1;
 h=sha256:
   JkTC+WwGgpLlFmHZ8zllA2m9Nky7gDNOPjhmkHIAwSU=:
   ovWTXAHErPMJnGZuJi7uVkYpzI9/gDHWAn4NwusFNOc=,
  sha512:
   1gzvF5XVLeeMQV03PP8D8zFsiqI4IlhVUgPmAmQUtehaMZXwICNl1UCTIHg7KOKEUCHE7PvVQTySuw1hCjVBog==:
   tev+Asi9xrEP7X1ayraU8p0B6dJCO1lOcKWBpW735ftNImWwTRmTob7cGc0Q1XSwsMHIEh9Dg960t7r9iIyabg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1796751710; x=1797356510; i=wahrenst@gmx.net;
	bh=ovWTXAHErPMJnGZuJi7uVkYpzI9/gDHWAn4NwusFNOc=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=Me2Sd5jo5sJcvA/ie6IXfrzQ5pBkEBh51hBkOq2DpLy7h4lVq0B1eefQGAq+zVXn
	 kmkXqh7nXZdKJ22vOgHu1UUjD7U9Ftru2iQLasG0uHPIoT7wC0vka4MGQl4dOb4cI
	 dpdLiP/Vli2tKneVWeNIQQObHpm05EgOqz6hDrebPY2QVh/hs9UPq3EKDqUhBuL24
	 WCMACeFb1T7WvI6UvIW5WqsHFj+B1MyXIgmoyysT+MrN0zUC6BZczM/jjHMqzm8LT
	 1EfJJnLFGLZG3sXC7p8h5JFWWjy+C5GAZ+XfqVIqSR24u2xg9tRpHoP2MEEYkDmiS
	 +yBhpglGIEu+MlinLA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M2f5Z-1xaj0j230J-009Ow0; Tue, 08
 Dec 2026 18:41:50 +0100
Message-ID: <6adde11d-1521-4733-9a7d-90a187fe8fe7@gmx.net>
Date: Tue, 8 Dec 2026 18:41:48 +0100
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
To: Florian Fainelli <florian.fainelli@broadcom.com>,
 =?UTF-8?B?S3J5xaF0b2YgxIxlcm7DvQ==?= <cleverline1mc@gmail.com>,
 Andrea della Porta <andrea.porta@suse.com>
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
 <1df0a0c8-4495-4b99-a699-7d4d31c25195@broadcom.com>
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
In-Reply-To: <1df0a0c8-4495-4b99-a699-7d4d31c25195@broadcom.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:zp6Lzy5HVWEJEm9b9442DicE0LvpjJAlsx+3+2a4KNaWZdkD0ZC
 eidl7eIEgxwdxedS1fEW0SiTLbevZn8fYt2z4nuxC4fw24AOHcP4hZ1RYdiorixHRsn+HQB
 fbR7O4gAzKYe7G430bPAhcWu9c7imIDvXTEp62fG2VdzVY07dPK7m9RVFlj7yUD4Y0c2zj6
 KCIaQv+SwPazN/Y+Rz7lA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:uDv3vwXZORs=;DcCshu5SULs2Jhus3FMzKMjDLrI
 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

Hi,

Am 08.12.26 um 18:13 schrieb Florian Fainelli:
> On 12/7/26 23:55, Kry=C5=A1tof =C4=8Cern=C3=BD wrote:
>> Hi,
>>
>> Dne 07.12.2026 v 15:55 Stefan Wahren napsal(a):
>>> Am 07.12.26 um 15:51 schrieb Andrea della Porta:
>>>> Hi Kry=C5=A1tof, Stefan,
>>>>
>>>> On 20:43 Sun 29 Nov=C2=A0=C2=A0=C2=A0=C2=A0 , Stefan Wahren wrote:
>>>>> Am 27.11.26 um 16:21 schrieb Kry=C5=A1tof =C4=8Cern=C3=BD via B4 Rel=
ay:
>>>>>> From: Kry=C5=A1tof =C4=8Cern=C3=BD <cleverline1mc@gmail.com>
>>>>>>
>>>>>> On BCM2835/6/7, spi0 gets its DMA channels from bcm2835-common.dtsi=
,
>>>>>> where commit 3ce82be9ae3d ("ARM: dts: bcm283x: Move BCM2835/6/7=20
>>>>>> specific
>>>>>> to bcm2835-common.dtsi") moved them together with the DMA=20
>>>>>> controller.
>>>>>> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support"=
)
>>>>>> then added the BCM2711 DMA controller without any of its users,=20
>>>>>> so on
>>>>>> BCM2711 spi0 falls back to PIO and logs an error:
>>>>>>
>>>>>> =C2=A0=C2=A0=C2=A0 spi-bcm2835 fe204000.spi: error -ENODEV: no tx-d=
ma=20
>>>>>> configuration found - not using dma mode
>>>>>>
>>>>>> The BCM2711 has the same legacy DMA engine and DREQ numbers, and th=
e
>>>>>> /soc dma-ranges already limit spi0 to the lower 1 GiB that the=20
>>>>>> engine
>>>>>> can address. Add the same dmas as on BCM2835/6/7.
>>>>> Andrea della Porta is working on 40 bit DMA support [1], so I=20
>>>>> doubt this
>>>>> paragraph is correct from hardware perspective.
>>>> I think this is correct, we have two buses on BCM2711. SPI is on=20
>>>> the legacy
>>>> bus (/soc) where you can only use legacy DMA. Other high speed=20
>>>> peripherals
>>>> are on AXI4 bus (/scb) and can therefore uses DMA40.
>>>> Since this patch is only concerned with the SPI, everything is fine.
>>>>
>>>>>> On a Raspberry Pi 4 B, 64 KiB transfers at 31.25 MHz go from 26.8=
=20
>>>>>> Mbit/s
>>>>>> with 11% of CPU0 left in PIO mode to 32.5 Mbit/s with CPU0 nearly=
=20
>>>>>> idle.
>>>>>>
>>>>>> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support"=
)
>>>>> I don't think this is a bugfix.
>>>>>
>>>>> Full DMA support wasn't intended by this commit:
>>>>> "This adds minimal support for the new Raspberry Pi 4 without the=20
>>>>> fancy
>>>>> stuff like GENET, PCIe, xHCI, 40 bit DMA and V3D." [2]
>>>> Agreed, fixes tag shoudl be dropped, this patch is just addressing=20
>>>> a performance
>>>> bottleneck, not a functional one.
>>>>
>>>>> In general I think this change okay, even there is no 40 bit DMA=20
>>>>> support in
>>>>> Mainline yet.
>>>> Correct, this patch has nothing to do with DMA40, so:
>>>>
>>>> Acked-by: Andrea della Porta <andrea.porta@suse.com>
>>> Thanks for clarification, I agree with Andrea. Sorry I was confused=20
>>> by "BCM2711 has the same legacy DMA engine and DREQ numbers ..."
>>>
>>> Best regards
>>
>> Thanks both of you for the feedback. Unfortunately, I did not manage=20
>> to send a new version before Florian merged it into their tree.
>>
>> Is there anything I can do now or just keep it as is?
>
> You can send me an incremental patch and let me know whether you want=20
> me to squash, fixup or replace the commit. Please try to do that in a=20
> day or so since I need to submit the pull request very soon.
I'm fine with current state with of the devicetree/next branch since the=
=20
fixes tag has been dropped for this patch.

Thanks
>
> Thanks!

