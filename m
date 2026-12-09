Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796805983;
	b=l8Qoq74WotrfxjFz1KYhum/bLHlzbul3RXgauhTWS4HZ7zksDX1jK7LWKFn/N3TCCgG+
	 zuhLF00x3Xo4KdKn/jzIpZqnl2K6EjBgVkeK9c7X/V0q5Gpvg+ZYFg+CG0uib0dV+MkZ1
	 SULldnSxbNy28joP65SrCw+ky56YCRw3f715Ck64G/uq+grZmoH+dbog1lV84wVZdQPhV
	 AYyB9XxyKiOu7+4GTz+LJS8RfucEJftIAvAEB1zGvnQCapNGcjMCugRaZWh+rsF34b9oh
	 gASp8Z9irIRY9jkqMiK7KHxAbcbHFb+1Er9eMlEBHxOJsBXo4HAUEGHt6U9fJMTI+Bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4jRNT64cEgqphKIKxkGNwDopYZfx/x7FC2WsFYYtQLA=;
	b=dS/w/0OCdqkDfkie9/dMlEenYVWxGxOumwCi+2bd56Cj5o0YeUYzlAoIR2rYLa0zJ+f5
	 c1jEyP6iERr4d0h+2quGNwyqqERj2H3TLXm1oNgMqmFrOoTcm18hQJ0L9aEj1WY3ruHIa
	 7azvYB7xaRnySiaWmA1l3XzzJSCGchVXNYOinISPhbfqzNn/TjhW8AiEFlZdCF8WdGwUL
	 pBKULbIcuASdPZPJRw9CU+5wxioZQsdRNzhSqYfL4S4Nx/afuvxvUP+g5KHn0SNSvYDn5
	 DCTSwAWAedGBXcNEIQE2IptX0yIcH4BxeeBVZ1Ftsn0uJd1S113tHfpqh6HXrvF8WyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8wcKHJg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7962F606A31D
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 08:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7962F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8wcKHJg
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55995a9ca3so55274666b.1
        for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 00:46:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796805982; cv=none;
        d=google.com; s=arc-20260327;
        b=SMJrFgSJcaNtnhhdOQmEJI3lw+Lo59Z/vAwIdu3flyoMaR/Z7+8DKjloZN/y9OXMJ6
         Gv3Asp83lQTMMbbHXCDjagUm7z+7GhkjIaZBvBQCdJUHuL0jI8i5jGYY53MPkOIluumG
         +kLoTEh5TdeBDLaduCj7euV20CzwaQvKOQoIIUe0yCRs30aAWzPc6L6r4kiGoWIfyJvU
         oBKJqT1ZpKH0V615fb199qHDzTzfjbTIj1y+BRCAJUwPaTYhDYxiKv7ctlL6x/38HcGg
         Mj5dLvdIYyeS5Ife42GLuSg9tVGqr5eSzhKm2Ouq2ADQh+Lh85dru/KpukR2dLsj8rKu
         SU9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=4jRNT64cEgqphKIKxkGNwDopYZfx/x7FC2WsFYYtQLA=;
        fh=ZqpJYa8P52QP4GNvuMXysZy76md3havg6GdRRPB2f9g=;
        b=KbU/QuI4nBndmCECiWMzJFXz1TTEFdOPN252ZfIGE6Li48TxOA9ueMKxRY+EKZNAjo
         qRuagEpECG2s1soQwwxpgBN7zdgnaNPiCD9ix4Bh5RmiGNBHaXl/3jHTEwktHNAFUNBM
         36Xm/9Viy2rAmcO3zMts4o95+w6feZKRYOVG858VPLqcFtRhUHB/9fCLN3zGOLTE6km3
         xbv/xoZizDQdwFOJboO/Dn5Hs6apGgZL49ULItDul+ledA38dH0x2LZpCYCF/lNQVznq
         Ek0hUKtnQKPl9DKGQEUvOeGZ29ZCaAzR6UGKxXb8LTvNl5ezyk+QkpR2tEpW2GA2Bg9S
         CazQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805982; x=1797410782; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4jRNT64cEgqphKIKxkGNwDopYZfx/x7FC2WsFYYtQLA=;
        b=D8wcKHJgRjdKY7Js2z5ig4IgfOKLuyKJmgJ8d+aHV91s52t7KP9dKF5kKEfv0GC90t
         oYk147DfdHBPErmWkHrj0Qj0BzESqNTFAQm4OyvbPvM648ZgUisC8XyBg5kBSRuwpZrs
         1EAg3vjQOtFw4zq2WnKEXBClJu387V9QuopssgkTPm8WRYNR9DbUDbALVAgCcfS/iFAj
         WeED2u4nYxaC0bsZqxZL7ApMlV+g2Qn0jw2aU3j1mLkxAglByJwsTV5N5itkDFYc24ys
         h05Jo/WO/6SAhFp0Vj3P2WmfYWJO/ybRk19yIZVn0VbwXUfYm2Qfd2haXZ1CcCpiJeyt
         +irg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805982; x=1797410782;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4jRNT64cEgqphKIKxkGNwDopYZfx/x7FC2WsFYYtQLA=;
        b=BXeNcOlOo7fEppW9q3bW1PQtVyXR0/o3AzvoLmmPzfkP+QlNWt+L64uXhK09W9anVT
         dRsmWVQbJ4L7V1E7vVa4XuTv3+HyUk8CHvREkYUTFxS1QYfI7myL5jDBL7IaFHTat3U5
         Q9aogcn9L8NmTbBhZyF5lrzkF/8R/iCBfIrUKbWA/1XW91gD19mDsqLNW210NJIiXsAU
         au7xvjBAiYn7DXW8mOArmjJ59kppCyFHlnxs19ZmHK98vVM+6490sIbEI9/e1ACX8kQc
         yGfvd0uQqmBxWcG0CYmgxDqrN3S+aZrrGSRVPMOxkyX+MZMYETl/XXbhsiakJ2MROILA
         6YQA==
X-Forwarded-Encrypted: i=1; AL+hErEovEF/vgZ3Ausa6OVMndBI+1ZuuzDO4u9L3uX8gFXmUNLJCU/snoINdN6bKEGYmwVmQk+9fCNCeuk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwvIO1AyJnIywxKCYWXPqReACRmr0WeFoUudaum1+1huE4EEm8
	xcO3jp0aQR20W+4f2Eru1UGzef6Scd3F4MfaGvCKQncafBlIVLOsfRw7JAZNBbrduxfTcgNt/4A
	Xp3ooJO2XrgSW82smtkGDWBTAbDD51YkSbt4R
X-Gm-Gg: AZFdTZdkS4Mohb2S+YxkJXsZsStCQGX4MCn3CpGzAxCPNZAP59bWCPoFPpBjRaWoZ8X
	rNeYLLh/Hvw8CmvLvdZcohGVD6lMMyUHjgS6FWqR8H2Hn5A8muTKnZ2sj9C1ekdb7Ny+tjyVR/M
	fe8sQXObG5Rtsw+1ErJorA7GakdKDHwUFLWjz3LRpmvOqued3+JO1Vte0RIpLYqsdPjEidYzDcS
	oIfCNX6DDM14YO+bwjcLA6S+udhDmCmfWh3mn0eO7YGACXhSuN/ABythqzMF1cIkmByj2aYJpyU
	PM6BJqLmq+rlvdPE3ldEAEzIqDtHfovlp3gcsKSCHFooDN4P/lWMurtnhAxJ4I/lmWt6Gr7pSaC
	HMRzKs/uIocEQ5T2SVfi/9s0H7ia4LtkCTJARFgPl+UncDY7Ubqy/SNQXjg==
X-Received: by 2002:a17:906:4fd0:b0:c52:75bb:c86e with SMTP id
 a640c23a62f3a-c559646acfdmr158412266b.26.1796805981855; Wed, 09 Dec 2026
 00:46:21 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 00:46:20 -0800
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: geocausa@gmail.com
In-Reply-To: <CA+7Hbh+N6Q8m4KAft44Bm1NRzBj8jMbttw89kRcOjE8Nqc+0cA@mail.gmail.com>
References: <CA+7Hbh+N6Q8m4KAft44Bm1NRzBj8jMbttw89kRcOjE8Nqc+0cA@mail.gmail.com>
Date: Wed, 9 Dec 2026 00:46:20 -0800
X-Gm-Features: Aa3M54qo_hyZVmGY9mwOn2Bhqm-1x7VspgdRdwXSEhhxb0hJFgrG06SUzbiTnaI
Message-ID: <CA+7Hbh+XbxK7nYQSkbanhYfcwZNNAfiNKnc6Y1CmFgqZ5xgzjw@mail.gmail.com>
Subject: Re: [TEST] Surface Pro 11 touchscreen: QSPI header read on GENI v2
To: jyothi.seerapu@oss.qualcomm.com
Cc: broonie@kernel.org, linux-spi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jyothi,

I have a follow-up from the same Surface Pro 11 OLED test setup.
Keeping the GENI GPI DMA selection change, I changed the way the
Denali touchscreen's requests are sent.

=E2=80=A2 For reads, I replaced the split spi-mem phases with one eight-byt=
e
quad TX request followed by quad RX. This produced the expected header
(03 01 40 5a) and got past the body-length error.
=E2=80=A2 Sending the two eight-byte descriptor requests as single quad TX
transfers then got the device and report descriptors through. Linux
registered touchscreen and stylus devices (045e:0c83).

On a separate boot of that same build, the touchscreen reported 14
finger presses and 14 releases. This verifies basic finger input on
the local test build. Pen input, multitouch, and desktop behavior are
still unverified.

For reference, the separate downstream touchscreen driver I use on my
daily SP11 is documented here:
https://github.com/geocausa/SP11X1e-touchscreen/blob/main/production-v1/REA=
DME.md

The tests kept the parser checks unchanged and did not reload QSPI
firmware. Would you prefer a fix in the GENI spi-mem implementation,
or another way to represent the combined transfer?

Thanks,
George

On Tue, 08 Dec 2026 15:57:50 -0800, geocausa@gmail.com wrote:
> Hi Jyothi,
>
> I tested the GENI QSPI v2 series on a Snapdragon Surface Pro 11 OLED (Den=
ali), in a local integration with the Romulus13 HID-over-SPI RFC and a Dena=
li board profile. This is a test report on that combination, not a result a=
gainst v2 by itself.
>
> =E2=80=A2 The first boot stopped before touchscreen probe: a88000.spi rep=
orted =E2=80=9CQSPI is not supported in FIFO mode=E2=80=9D (-95). The board=
 had already loaded the QSPI firmware; I didn't reload it.
> =E2=80=A2 With a small local change to select GPI DMA explicitly for QSPI=
, spi_hid_of bound at spi0.0. The next blocker was the input header: two re=
ads completed with status 0 and returned 5a 03 00 00. The parser expects ve=
rsion 03 at the start and sync 5a at the end. My working kernel's cached he=
ader in normal operation was 03 01 40 5a, not a matched reset-time sample.
>
> The quad read in the test used spi_mem_exec_op (1-bit opcode, 4-bit addre=
ss/dummy/data); the working driver submits the command as an explicit paire=
d transfer. I don't have a wire trace, so I can't tell yet whether this is =
phase timing or how GENI groups the transfers.
>
> Is there a recommended way to submit this 1-4-4 read with the v2 series, =
or a newer revision you'd prefer me to test?
>
> Thanks,
> George
