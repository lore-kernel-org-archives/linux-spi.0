Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655378;
	b=xh0/a9q9n7GcalZfWJcn8LeUg3mfy8I6rec2MpOp4lYGU49g8Abvy+WvB2103Hn/Zg3f
	 0nbTC/mk8gbaZ6INovDNjHDqMSmq8v72FnXM/Gm6nEiiHuM4uygra7WkI0ut2uVSbltx5
	 HvYLFBwwcAS7sV9FdYJ8ApoNVtA2OVq3KPPtZyBEq1j1Ay5FoNdtzz+KJcl8CZ/kp9cTj
	 RIGXVCIeAsKUvqup0NrnWZs9E+RO4ZzDBUgNDXfpRBcMjSLFyEZKIkX+zJuCDvdKnNUwb
	 3X3s4urVNu/5LYOWUtP/R+XJnPnXXsGjXmQZ6yWf/wkba9egm/zRo6j5jZq5hvkak8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655378;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=zYXUz1PCiH15pRhDfXYGHSxb/BYI8w0VBSljnGTW7Og=;
	b=Aw6kCRbsLDi7n5n6wmsmmJPuQeKm4zLkFaxM7p8agbLYVps7p/PQlnh733pJHok4PTlU
	 lKgoktPVa3SCQ8fchdWKj0zD3aR3LjA+PUAhSITX/cMRY8z1Zwf21UaBj8s/zq1nZhNfl
	 3hYGmGWl+19xQLINYQ/yJg/2ZOUjjU1m3IDNmVF27i5ui4Ma7vzUCO2nagUTxDe8pRlYr
	 pnAWThIkBSA5acbOQJZBZUL066vbNBjHKN0wOKoq/7XXCfXq6IOeaP01PEmBu5QctQT7B
	 sLKFIXWntGghjaIvpMgKR9W6uVvAGH0OMl5cHcqWr7QhClPRrbEOcnqJIixjOPdbuCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=eeicCL5W;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92DE606A68D
	for <linux-spi@vger.kernel.org>; Mon,  7 Dec 2026 14:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A92DE606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=eeicCL5W
DKIM2-Signature:  i=1; m=1; t=1796655364;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LXNwaUB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:JaoskROsW6SgTGGRXy/2561Ur8Yn
   84NdsUMo8eFCCMcqn72omG9AdGxnkIx2QLEAxdhLJSYkF+QLtETUgJBzr43/jo8EVj0U8Yv0pMN
   KWHie8rFNjr43YdHQ9TOdWVHH2Om+SFFX+4sxJ+Lyek+wyzrPHAGosKVhzV81eLVPIjWm516RZR
   T93LSVRjsSznEOlZd/2Y/JGP0z3vRtd/zwwA43inWs6faWrjNwlqX52N/pupM/nq3EqwTi0XlFA
   FsHxs2d07Er0JMsTVma26P3b6VMCOXHYe9hgG2AizdoCT8JBLU7C+9KHcXdadSDEzz3wWRn38t+
   NHeYAL0qulik6g==;
Message-Instance:  m=1;
 h=sha256:
   3ixe3ob9rhE9uDxHfNe2oVyTfwqQZvv20FfhQW5bYFU=:
   +JFv8AHZtRtHUycfqgkYZgOsJYkCOQ2pbHMAtnHkkHE=,
  sha512:
   MQsRwR12z/43CA7DHsLb6Y+JIlTIvuQxI3mNszyW7unR99r7kdn6TOM+GUDXE0jo9y7GTDHrHLg3XqiyGnLxlQ==:
   cyYqIoWJdyaPvekas92ZkGLD2ZKnW74jbM6wXz0cBmI7B//pFZwrDm6r40gv8t32DOSUINCjMx5KFXhss+ccMw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1796655341; x=1797260141; i=wahrenst@gmx.net;
	bh=zYXUz1PCiH15pRhDfXYGHSxb/BYI8w0VBSljnGTW7Og=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=eeicCL5WpwwSymZW7RiyBT6R5BcYx0Vfoa4pBfBjJOQUOAw8kheWVsNng26W4Re1
	 BwsUrZsoy4K3meldQWmUe/td066/Eam6gcGM9TuuXzfyFmApB6oy460t6Ru/dg9Lk
	 rAeiUjgd0tArQcBW+JT57nCFemm+FnZQk4PQHvGqPIKW7VilnupGf82swW+fiCjw2
	 FgTJjQm5ZGtOpXmOCE7qER9cXBA9fHMCdX1Byj8WJQQh/5KgdqHxlw6gD/1nsDh7A
	 Xv6qd/rJy00Fto9D/MGKNtDHvkMtXPAnl0t75NalmWtl1jr/K9V2eyVUB14P0kBKF
	 1gO1utJE7ngpRv/oEA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N4QsY-1yYMTS3046-015swh; Mon, 07
 Dec 2026 15:55:40 +0100
Message-ID: <30618e5c-4f6e-4f0e-a68a-46a4d786fad0@gmx.net>
Date: Mon, 7 Dec 2026 15:55:39 +0100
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
To: Andrea della Porta <andrea.porta@suse.com>
Cc: cleverline1mc@gmail.com, Mark Brown <broonie@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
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
In-Reply-To: <axbID6J0CGYS3urz@apocalypse>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:qaEyjW8yYT1xdJpP3Jl96/DNwTcadqQ9XEE2/y1lPGFBRZL7yWy
 QbfUK93DiVFwFZ4vwPWxacY64b+77xwE4l2Hn2zR46mNXzpiYLzq+ReUFUqd6Gl3/F5C5cm
 Ehz2kvR54naLYTOvd/wo0NqXLDb5Rh1m2Qb+SOgBCcS3RRC5V1q8SICGq6j2daJN+ewcb70
 xNpNantIlV77yyf3fo9RQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:3l7i6rYcCSo=;ECNCNOY3DQSNBGWUKGT/SbdKQJn
 5K7Cxy50VJjYw+hkfn5WZQPdNzmiYKKXrnlQA5hiWsoZV7CFrXejJmxq0pljNnnS0SUxugsoJ
 rGZcW+D6oYCqg8iUKhRnTos5+YoN+u/tt/dJ4+3B3ArDkSjAFCk2saOEu3JeuRVLMatJJ9r26
 /aw6LQdP43Y1FLkLWYDvxe/sFKDBAPAWkAjSZMbD9PeibVWgsb8Izv7J+A8nVcir3+Ag4wbmI
 rGE50EhFb/0a3I8RgnhaDJ/GclNrRwk0ksrkAOeg81tNUcCCY4enYLM/uCGAoHpbZzT3ReTc0
 VnnjEJpmqzwITjkK9RnqwnVKkIMGFY8XeANSD0mLQO8FMrZqvB5T0be4lVqrRiWaGm0cLndOM
 PQqUAib49nI8ugqo7pu8VOhhB/LLcGT9QLYgJ3I1eXrF9TkmqG7CPXuYLIh67NKNQzBr2GOJt
 eExudhiPWKwFtY9I0Pv1M8EXroz13Ef7cLaYVPn1RULVNnhM38XVKHudiej8u9x3Mo7lwCzQ5
 JiPIoQf7lQPNfNlSntt9gKOzmW2YnLq58/N+ZT0FNQI5jiqemElf4g6+d8NO+ETjAtt2CbS3x
 FsXH5SRb1qpgTjuxfwOTrWCvNrGZGd7S5GIQJ87vz3IXe/+bxPTk6XjT/hf30mPjBIWumAGV8
 BpITrS06aj5EW/1cE4FTjb6zRNJ7TIcaXfWGzOn+v58LZzmOwnoHOP/jTuzYHlBqqrfJvGaDv
 IKGiC47fOsRNqtl0aPLuDWLraUGqtHnp5L55sFWUYOTPYvWps68jGZMHVpVpK5Bkx75oOgAjG
 6RF1xPX1e3+hgheYsWa/ccpB7yZdMvINdCRSfLf4Im1K28W16cKfhIqOwhKg6ZHFxCHslwEt7
 mRtCpYrs/ODuVBkvSxoIKwWF7RiDa8Rv61iPeIyNO8JqQK0IJTYSvetsdanCnBkR/Xx0lXQ8m
 9oxL4Eq37NsLq3iv+iu0+Vih/OIGNkxWx4JOsoKePZOJT90ilLwy2Oxb1UJlp0T9y2H2uRkTL
 3qrYX8Dg6Cu/gAJ8pHPuN4Erc0jeBZGTEs902pLqvhzGH6gpDczdWie3mBa8+ZmW14rzzxlH0
 0obfh1Bs23//pg8dLeIDoL7QIpzSRQ6fSbqnFVGgWEomsp7WhjJQUqiFWZT/R69wVbS0x4+kY
 BCgobOm6mg3smfMIPBn/dUqEWUM/TDBCoUXOQKUS/4eG45aXCCAvn2mnbHbZATX3jQMx1wFS3
 E2R1yv85OvS3bJ2oK2XjQs6eaBepZm9E5Yy9NBjLA1A55J4kVGDskwjMGPhxiA+762h5q1/4W
 D+lWPu945urpdWl0UHC4q5UMEVU3BYtM1NWcnpWqd3WcYDV93nUWkuP/4C0/ObTuMBQC/RwcX
 bVeDs4+IJ533wCXuSudOdL5Ne8vbhhjJl3nsSpfRzcfOBtP9J1ACNcJSdiyyrLhp6eHHuXkEa
 DhntfbckFvZK0pBb5qA8eS+Qvm//dNtOURsbJIod/iWauou2Ini/x6ahxwRtyPwPvEa+aJJmG
 6FpkFMxWYCGkh0kK7eAo27j2Ts9eJbiWZuTIQu4p+GrwNaZbtAYfVNs5hZO205l5ydpvAKCks
 RPJkWVb+jVEZFsSF1jSnGSk/PNDRqh5MbyQA0UyiatgwSPxmijK1oIPCAUSlDBmwrtKDAix8s
 haaLUPaeoISrOtXWyU45ukruyRD/ow5pA6uN1+DYc2MVnPB7x4+qAPs6kZCrieOCU8hpgV3Zd
 AcrWJ5jQL7vT3qtxeB1oS5UisoiLk6yoKRPBbm4aM9IuhQ+eQ4MzMr67bxpEPHnfSMsmouUtb
 oOM6tFZEuYVy8d+Luo2dQnZLEAzBC0Gk90J6In9ekcdO2m7G9aK8C2gNqYijyDHRkY1RdQFHt
 yQDjvEuXzZ52qa1pz89xOTFGrASjnT9bGGGqKUbURDHeNbIZP02RbOP3ljXKgMmNVCr1k903Q
 uu1CFafw8g3dw0emie07ynwbOxmSO8dN0U9P4mS4UdXGg1cO7JxbjS/isHy2TW/MY59IT0s9S
 M614kN73911Tdx0O23ofmaK95+DxU5h72/j5pg8fVtdKKZN/QFtzz31cZsnmpIecyAZFvY4tz
 bAzSY9I1DvPweRNRUWKWAZUEZXc7ocXB8XsE3Vx/7ZzXDV1/DPf6Euu/kld4KvbE7EkzIFUfY
 YoHHA8L8dO0xfn+MSOfJ+6hDq2T5eXfctg5HX4dFH2tp9/VNx3npOzfVKYqBKg3+m78Ndzerz
 BMM8PGXB2wJNuuHzsK4TjBqq9QymAMZ40agva1r1AZxCEB7otYY81lAP5U1NcG082yjhtLPdd
 C+XZyXKqVwpNjG/3NY1zwQjoV7TSbCS00LKg/nYTO+HIHln9Uqf0AR1xyRcGjzUMr16i8wzkM
 OHkxz4wt1UK1CD9zpUzLvBpYKB/fSB0RJ3nDbmy1WxePLmxPPC2cJbC/E6dvJdZ14ovw40Udl
 i+m/tt9hdQU9cEYQs/Q34E4x6CxORPDjAYdQDkGuL/hj2UC4OKstqPEZrjNiMfV129VrJXMHd
 EdJ0TVaZbVhZqS215fpYUNIjb2GcN5P5cPpGjRRlo++IKcFEZQbPKX2Ydwc6XiRA5wLx8sc4u
 STAm8mXSg8LzQPjJArAbfESIdX6Q5Ox36scbzaJ537WIpnjX910ROKDpvwEZdqzusToTjNYBq
 PkLfgyjqN1lcuGX5ZK5WGaeUaRJsMoB2Av+D5+ZG3U6M+++j/k+kL7hNj25uEmyay/384+Xf1
 wn+TzmDn3sw61hQXtyIAeyWhcKSQndAifiMWddgFl7xPEBvjd2vPp2vsjjr4m71lmTb9iE4sM
 pRAJRyjZGuSjnAHHnXDGlm6sD7gDeVwRUDiM8+uhQlSyLiniZKKqRkyA2689Aq/+UwonmIDll
 FW4YEW7FijqZSNjPdpVwQUZzdbTgOzz7h3zgxKg5dUankL65R0IASS+p7WpPoOlo9rU1tMTsY
 1+gtrrYqtYUrV+ITTeDkO/smp3M0UP+4QrT7Xm7gr5V3dAfbLnVo7mwhQHNnIH8WtwXcewPbf
 U7dCULLBnBvQOrhKVZynvKkoZ6jBuKYgCYerRAzGTni0PxByfQa6ZcLo05BNrBQLAt5G48yJs
 hdjqP0tiSZF3lJa1OI9d2mT6qe9YajahHu4YfgqWyYZWoK60DcRiEr9XP3IvXDzokHZCEEktS
 dqEQwVGxBcVtz/3KpahYzCwIThYEX/QIbhuSi0QqOhpdvhiEeck6ftZwJXswmqGUaES9yEs2z
 ir7sx25/BKXdmAXjSYnCRTZ5QJ+De2vCaB9Cb+aSWVu1t5R93//AqhsjVzGghY/NQIQeEVmtZ
 QIyZJYmTfCf+hETV6sTsoCYH/9We/kYWkCdQWYwPI9I7Tmy8Eb03v6jE04+y+uGTO1smP1DeH
 bIKlebf1Gcu4TMH0kbiOYd4VAnBKo0BTxMBdfoRPHRaNSbf0YURexzemIK22FrcMNz8I1Jl+F
 LxfRGqP8t/9dqH57EQdTEPoxCvhXCJmMMjMfiJ/V15sO8D3Vbmzrh///ksgbGtsEF6lXbzRjf
 HxDQ6ie64Poeap+vjUqGDGniPpFUaN24Tj/Ufoaz7GTAqtncSsJ1rGHof1IHKlHP4mm/02qm0
 sVEsv+lKE0v5TW7UZVJKWfbW4nEHiXMpFysxjjrJRX+IIDsHjJprWAgvHEgARI/o+AhkBPduJ
 vMz4aFLBOYoP755jWE02e9wWGuxm10s328xlKUn0VLxSzqV1C+0m+MLwCg0wDnNmPdMNJ56AA
 G+pSIhEMrWNKlK2udgqChYpAhWHkn0n92AQBkhQeRHgImZZ9ZisIHTftkOPlX5TIobs6f1NSl
 rI0E531vdVBMFiT4/wtXnXJHdHDB95YtvCtmrpHJB+G1ckyzUVgxJgCjxt2Mhcqjx63voZzCL
 k5YbKTKdfkQa99cs36lERTAEMsOOnwAUpMeJR1OL5148ZFNYgEjlrjwRs2C1JXkSfsoWO4RzA
 H2IZxdMBhfZSyeaLGr5tiTtcBuYPfIr3KL+iKqAQE01eLURsSVpqJzRkSzsjYehIPDribTMyT
 X/K7w+5rPf6ZLSkIHUFhhidIebEjZFC1NhiByVLs7NQrvg8AAPOTldzQkQtdarWOvQR6WNdbn
 7Bdm6DEsx80sgSL9QX1MfypgeiP2EJNFfdBZ3uKjqaveGApURh9HqAcuM3SziCFleHLvsvtjO
 tPIcT05nVUOz/+jITzbPCWbclDX8ZGNXmuiZqEbLTwdfxD5m7IMRiFEzomn4fOaP8ozRgidAi
 zeXtpX957qYXlrd2QrBRYIv81j0HsEKB69rWpKK63KWl657oIqlDpJq+tOHivtoLWuTgxcd8n
 BI/WWZQUSCwr/iKxj+tQDA5jNlLSVjUyuO/i/+zdNOuK0F0bi2FUmq/ButjD7qmsy/ob6wwkv
 WNqECww5fbs2VeesHRkOkuC0wTCMgGosMxVlBXvOH49t1K6pIXIlP854J5CQuh28NMFRQAchk
 n2Ul8X9Y/TzPDOYTA/pp0CCJUx8FzK2Hw/HBYxNXsAo3Lm+k3k2M42FtkQ39wQw4WBauMwpLV
 RGvI+In0RumrfPgjhj7iZbgtOf1ukvz7KfSjrd3shVg94kyuARQa159MXamENjwWTYjh9Mnde
 LQ0f2hPGEsoG94/laBZb2VW3yYJn8jUOsNxUUfqGzwE/zGM1Epk1JBQO0MChYHaYN4WXoBHyo
 rlFBBgJWd5GoKfK9js3nv3rn4xSwJcY1fM/mD6p0+bpSjfExKsArhM+WnInvve8Lv7QRPHrnd
 0FjJyx2vxJuIatDDPI0bYPhkZ6jpXS+XARF8QsvbjYb5FXdx5wsLKi56vxx8T9CPZLyKjL5F1
 XkGl3nUqjTCrCH9PxkmHAgxLVLwNqAjA2IzWCsBQ9GB60d6IZ8itTyGrdrDuGI1OzJm79dQPC
 Ye9LzOTqbsaFlO2UeY+2figoJ3zenaDYCP2nioqqd4+MMaFpjxzo9obziqFSj0xo0GVX018j4
 gPzY/170CfEgjdqyhY7iCE6yVJ73Gvyxc9X+TgbSNjVk5sb0x3ZWvRp0vAprSfLYTAqGLTQgf
 66QYivISStqAHaFuI1ftknOD4j1QgPlnWHuX+3C+pta4aiMJeG5jO8IZnSjMQ4J8OvExUTRgG
 PxzDOwKtsPpggoevoJ7zl680ZvvB8DglC476dVbgrj+YhDM09QpZ+ijmDJB5t0HrNHLMuK7/x
 pGDofw5bMVNJ5w3PhNh0QTM25YdPLjY/GLi3Qi8bBzdmZYSM356fuAjgzGzuYknSo7xCkqovw
 PMZFJIgIneZPVfN/q2DDC4jSlAaOYqRa9dk3dZGg45jR5Z+HVfqYdSuJvjzxWNprKSnKW69N4
 HCrDOi3l0d7cdDm3rbNi0m892tzygMOZKxqGAgToEz3dR1cNaDQ2ZNgYPFzKyT2py42/+wHp5
 DMF19lKedpc6JRFORnMoosYJVNWYwQDBrGKbEnsiKqtdBey1byUgNJ/YxmK8rDYOm9yszRfDC
 gTjg7BB4odbPozOlSs2OMVTpOWFgRwGq71PXcyFLZQSms9FteE5o8TC3IQuv4BAtOx7E5cAR1
 Kvk5HbaNEWbdKP3crv244pDsZ52rOB2FTwEkxl7zLwSPT8ktq0S/dPTOQauMJqbvwdo3fPuN9
 w2QCy5eBub6d0NyURRQW5kEXiNlgw4/qK+Q2IsHskg5oEa2y+QAR39D/IVIHuGA7dHToEhYep
 +sQ2BWzTru9nGT9Z+n4cAC1PrVM91qpvG9VGhJ+HJZ89aPh1yg8/7wX1MOVfjMi/u+pODXr0H
 8frl3OgieG+oOE9yzKL+ACgMB6hyHvWHnvt/SlH/wgctcnuwcqHfbc639vCWA6Q5qbBf/QChA
 G25l9JoONTU6RtHEvEIsr1fYy47rsbvgPWbuBir6g1FqjOhaE/PNiV1hWBCZ7CqDltevPvN9l
 0SceY5S7RXVqzI382QyHibEvrYH1DIVZdRjbPhGkTPZfNvm6zGcpEJunc4uvQa5yPych/wC5y
 SiBdI5guX2QmYAeVACKVMsYlBK2C/3emttU15REfI1dBTNJscvSPdQrVQ4PvGfLbkXPLVdkXY
 SbMZ6sLwezIh+2yT2QoCtpKNfmSZVmaS/aGU0QqZhrksf6xsnQdmNnd25Go6324pu4uYV3NMy
 zW6Z9HMlVVtgdiKYcDPHXBKR982JkvxqB+RaJdlku050PXXafsz5iEpics+8alPLTJQsXpr92
 3bCjAhEMkKoASUTrMSYpV4SatuvG6xvFqfFN1fSyuxyMAuscG8meZEM2dg646culkzcEWyhjW
 9a8pdarMg3TIfTLBXnWBx771U9wjMSn1t5kxqplNPQ1oHvaXaUwXiowW+ZFkl6x7g8pXRO0hV
 8CrJ5ctgHclTk5WbuI0ypW2P9ndLogqw4EzXXLkHU/uKS/Ca1G6gwhf3nq4tcFwuDE3oqlgrE
 /zpgmjNFY4oQJuqt6kkSwATY+AXA7jsA2ZV9QirRRqoE8Qte/tTt6l/TozrNYNmxuGCvoyKVe
 psyx3eURmsTKyYc67Ypk+xaNfSS9qzDipjLUXVfirV3uvR3gOAMQPhykuV0Dafaxioe8SjlSc
 Xf8tCAPC+s5lceOT4o94q//Cx888w59EOtUmMswPW34+K0/k9vVFOCbNZhg3n+rS/+3+c4w4m
 8eiOWIJESpv1N4o1DiY4GcgXYL3B+bnSD6+q+8qri618p56JLm+ueWy4eUx7do1vs+Rk/zp1x
 /IahSmsx4Q/kTni7g1cTa1iiy1EJxFQMtYeyOi2jaH4eBDVDrcYimTBXGtpzL5NiYzTssgfqc
 0y/nrSXYze4Yx4+Q37pkSE9NrH3IcjIK+pnRHSguDh6LtGl3ueDhOMccGm0Gf6V7MEMcibAql
 pHxWt3xj4W81QC3keR+s6/tVXi6LDctIg25OIy6z24FNziBCU4xedLPF0QjHTF6EJ+DwOlYby
 63T6lUGkf1H60PVA88LQMNYyKhGnt4zVmK9xP46jWBjokbj19WhM1OWvNboi2woCRahEQ4n56
 DMoEXkCwvy/i8Id2h9OpD2jCgiyfmmmyjYwTdkA5nBsRIXoVfXgzwHpgqtc6hL0VGhKHG1MzP
 ctBCLy00HTdq5UT05qWV/vSNxP43I86UowLZ02ppNGTI1h0iwsSkaDH7vM4/DBCeVaoPwse7o
 eC8JU3stEo3iIQd4uzLjVbONWg20m/BsZPtbcQHSRWuRjPDJJiGHRE0VZ+SskHMkjz10KQofc
 rENrpVuYP2TCE05HWxcP+n5Mvh51OXsb3P4dPv/cIjE2KEz337wsALdWd5WSw110J3J0kKHOO
 TxgXJcIQzksk491Mr4LpR+yDfoL2S7sywHlOvnkA1EP+FdDYRt9D+M9EcklY3L2TvwDdjOT2d
 QTnQ9st+LBkrKh73MXSB2oBRUAowO3/CEi0LA==

Am 07.12.26 um 15:51 schrieb Andrea della Porta:
> Hi Kry=C5=A1tof, Stefan,
>
> On 20:43 Sun 29 Nov     , Stefan Wahren wrote:
>> Am 27.11.26 um 16:21 schrieb Kry=C5=A1tof =C4=8Cern=C3=BD via B4 Relay:
>>> From: Kry=C5=A1tof =C4=8Cern=C3=BD <cleverline1mc@gmail.com>
>>>
>>> On BCM2835/6/7, spi0 gets its DMA channels from bcm2835-common.dtsi,
>>> where commit 3ce82be9ae3d ("ARM: dts: bcm283x: Move BCM2835/6/7 specif=
ic
>>> to bcm2835-common.dtsi") moved them together with the DMA controller.
>>> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>>> then added the BCM2711 DMA controller without any of its users, so on
>>> BCM2711 spi0 falls back to PIO and logs an error:
>>>
>>>     spi-bcm2835 fe204000.spi: error -ENODEV: no tx-dma configuration f=
ound - not using dma mode
>>>
>>> The BCM2711 has the same legacy DMA engine and DREQ numbers, and the
>>> /soc dma-ranges already limit spi0 to the lower 1 GiB that the engine
>>> can address. Add the same dmas as on BCM2835/6/7.
>> Andrea della Porta is working on 40 bit DMA support [1], so I doubt thi=
s
>> paragraph is correct from hardware perspective.
> I think this is correct, we have two buses on BCM2711. SPI is on the leg=
acy
> bus (/soc) where you can only use legacy DMA. Other high speed periphera=
ls
> are on AXI4 bus (/scb) and can therefore uses DMA40.
> Since this patch is only concerned with the SPI, everything is fine.
>
>>> On a Raspberry Pi 4 B, 64 KiB transfers at 31.25 MHz go from 26.8 Mbit=
/s
>>> with 11% of CPU0 left in PIO mode to 32.5 Mbit/s with CPU0 nearly idle=
.
>>>
>>> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>> I don't think this is a bugfix.
>>
>> Full DMA support wasn't intended by this commit:
>> "This adds minimal support for the new Raspberry Pi 4 without the fancy
>> stuff like GENET, PCIe, xHCI, 40 bit DMA and V3D." [2]
> Agreed, fixes tag shoudl be dropped, this patch is just addressing a per=
formance
> bottleneck, not a functional one.
>
>> In general I think this change okay, even there is no 40 bit DMA suppor=
t in
>> Mainline yet.
> Correct, this patch has nothing to do with DMA40, so:
>
> Acked-by: Andrea della Porta <andrea.porta@suse.com>
Thanks for clarification, I agree with Andrea. Sorry I was confused by=20
"BCM2711 has the same legacy DMA engine and DREQ numbers ..."

Best regards
>
> Thanks,
> Andrea
>
>
>> Thanks
>>
>> [1] - https://lore.kernel.org/linux-arm-kernel/20261127122236.4976-1-an=
drea.porta@suse.com/
>> [2] - https://lore.kernel.org/linux-arm-kernel/1570375708-26965-9-git-s=
end-email-wahrenst@gmx.net/
>>
>>> Signed-off-by: Kry=C5=A1tof =C4=8Cern=C3=BD <cleverline1mc@gmail.com>
>>> ---
>>>    arch/arm/boot/dts/broadcom/bcm2711.dtsi | 2 ++
>>>    1 file changed, 2 insertions(+)
>>>
>>> diff --git a/arch/arm/boot/dts/broadcom/bcm2711.dtsi b/arch/arm/boot/d=
ts/broadcom/bcm2711.dtsi
>>> index 5e3b4bb39396..8ebf52b20c66 100644
>>> --- a/arch/arm/boot/dts/broadcom/bcm2711.dtsi
>>> +++ b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
>>> @@ -1154,6 +1154,8 @@ &sdhost {
>>>    &spi {
>>>    	interrupts =3D <GIC_SPI 118 IRQ_TYPE_LEVEL_HIGH>;
>>> +	dmas =3D <&dma 6>, <&dma 7>;
>>> +	dma-names =3D "tx", "rx";
>>>    };
>>>    &spi1 {
>>>

