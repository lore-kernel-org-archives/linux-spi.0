Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210140;
	b=WyftU0B/vu4FkBpEnkL9hOaZuSPs4VDzGmESdXq30MpQQFwg9WsaqPWM6AoYGivgGfqT
	 aEOctIz/mhqVhvXPIgj9WumDqkkwom3WaN8H2jLI1tjvSWmTQNwJ69na9CrDjaRGXPV/c
	 /chLeTOb4X8nsYvJVnB+sfYqq1cmdHubXg/5NjppVPMvF8GRZWOFHyQjLEzsrPoIUT8ZO
	 /3XltMvmFRAomzhb6mW3p5c/iTGA4CebeYFkBqLK2mELoFzZcGWmD4rrW8u6kuXAhlm2Q
	 2sd8e+wZm0XQ1ng88yAONPHb8WFONAUQA/WrGkTsvc+wmw8SdFCuQWS6e4dE3m270tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210140;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xLAY8hX/X0S0m5l0ACievJZG+PdNT+0j236XvLpenEo=;
	b=sTse6aJMsDYRpq4n/MWZ8yCbTiDlxySA7cMv436/9yoVmNtkWNl/ojAJBJKHvOgXGGN8
	 C9aEHCieTdTJ5MulZXuOOp0qeRaKyDU/M1eTOoT56aKk38H+PZMqTs8sMUz0K+oFncoXh
	 AVz6GQa1okmfaOJqdi2YilgKmZTfXGkXQAtTmtSKT7AY9FHAAZOUkcux+mDA92dJ/EbNR
	 bENHzfwll7u9uCNNSi1M5ggE84zpcNrRIFsbOxSIKIy2qkwf3TU/OoQAW/dSTfs0FGxcG
	 kpp3854Mbg7kW/c5S3SpK69zLwrNVYMo9O+sgTgcGov7cCppOor1FIjCHJ26YmC8+5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11FD7606A31A
	for <linux-spi@vger.kernel.org>; Wed,  2 Dec 2026 11:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11FD7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8629ef48703so6944801a34.3
        for <linux-spi@vger.kernel.org>; Wed, 02 Dec 2026 03:15:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210139; x=1796814939;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xLAY8hX/X0S0m5l0ACievJZG+PdNT+0j236XvLpenEo=;
        b=PAXwVraWqXWGjx3F14eJ1kRW5U8WqD0PYZzi99HSmISwuluhWvFkbhB8K/9pOaqmZj
         snirk7hg7NVBJu5S3XdGNtMmUVMtoinfLkuRCnl9gQ3QIKc+kblwdF2NRh5TSqHp7jRS
         9nQXTUzycO2b4reO+fA7c0YmYMbuW42TqcjLqfMTIXxlzk+NcPBsfAT8aKk1KQqw0W+v
         dnXT7ucJ8jqs6DugPwqrSoIQ9+O+86+ICZpLwcGK6ULtjDdM9T2BjceQvfbOurEQ/KLN
         oaEFH/wurmIHHn7dLJ5Ds506+uhpwYLQpyHIqERZhJFM9joSPzvGQr7cVY16VqaJETj9
         MOpw==
X-Forwarded-Encrypted: i=1; AL+hErHOnV1eUwHFROLRH1A0kDxvx6Sb8okMdbU9oWWNBLWuIRjxEIQeP+SdtPQY3sCYfzLKYQhxaYYPYCQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8eMyIXK8J7oOXKeDq2VlcCkcNtUQqjZsQNH8DV2DsZhTPQFylI
	O31Nql9O3KjQELIWgwZCCpB5l31cH2QxQSthor6b7HogJSWrV5K6G9OVifgq7FSoMg==
X-Gm-Gg: AZFdTZdp+tkQoEgKLk87+/RIUQtQgCqYBcAeAbyiAHxyoD/aWEbuTJIRM8pAvWyyvpx
	+KR0xRrUhvBBiqEImZMDtgZ1CRr2qMYp2A74SS8YtvUyBN/EfH0qK7GdS5oGGDBoEkeLIcpzPhh
	wpDOz/8VoE9NNaDT0i8jGgjM+AcS8Ar4U3GYL/35HyL0EKfHDWWoKBXhsvGpvxiDH74PkaZ4Ry1
	w86knvE1PdAC7mBI7QgFpNlfqaA13i4u6xgzH+GU0j6qqENriLx0M/wa0h8Y7fKHovTl21S5eNC
	Vi3/th2I69MaVDDYvhH6ho7YqFdf6Trd5Xj4GNVtZsnzu+wFwyW1JVOU8dNz4o7NA9xoTu1w3Bw
	5b84kmjD/03XpsdR/JdmfueWsSCzSz9T4WygHy79Evvb6UhNMM/kCZ2tmNIE8QcL1V9hqLxrLsk
	+v5kJ0BzwQPHBUCsoh4c1nAEquvwj6Fa6kaW5jNivB0kUpZBGUK118GszZGpI7TwDKa5rbMr5Ew
	PdoCrtheLUFcKZbQT6jFOWOidHhFpf0+tlyBFevIzvrXL7yHkx/aAS/IjJqWXsaH6JnY8NqSV1W
	4lXEj/0JL56OZFtTldmATLe8DeN2CPEVjL6v8HgiM1gce53jH4UUQ/l47uAnh+sNzlahj0Fwp11
	Wv8gdaAK+YW4yMJrhz7FQmaI=
X-Received: by 2002:a05:6830:920:b0:862:c4ae:7ff4 with SMTP id 46e09a7af769-863152c5d5fmr55344431a34.3.1796210139022;
        Wed, 02 Dec 2026 03:15:39 -0800 (PST)
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com. [209.85.160.47])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631682200esm28023142a34.2.2026.12.02.03.15.38
        for <linux-spi@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:15:38 -0800 (PST)
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4a77761ff8aso6900763fac.2
        for <linux-spi@vger.kernel.org>; Wed, 02 Dec 2026 03:15:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF2I0AGrlDcqlQo2jKL/h/P9zws50tgBuO41m8HTdUFclhuEnUl3P9jljCWPlc1X7UQBNAi0EeKmi0=@vger.kernel.org
X-Received: by 2002:a05:6870:160f:b0:49a:84fb:a67e with SMTP id
 586e51a60fabf-4bc81aa22e7mr39413360fac.19.1796210137977; Wed, 02 Dec 2026
 03:15:37 -0800 (PST)
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260930160629.1822-1-fourdollars@debian.org> <20260930160629.1822-6-fourdollars@debian.org>
 <20261001041301.GC176164@black.igk.intel.com>
In-Reply-To: <20261001041301.GC176164@black.igk.intel.com>
From: "Shih-Yuan Lee (FourDollars)" <fourdollars@debian.org>
Date: Wed, 2 Dec 2026 19:15:25 +0800
X-Gmail-Original-Message-ID: <CAAT15mPZnOd+kmZv-SuM6QHTqT_s5aDAs8j9Re6PnbuLWtytWg@mail.gmail.com>
X-Gm-Features: Aa3M54qQo66rodlWvfc49TTXDscE7i_vReiZDtPO5EXoPvyvpBvPD5blLKPr6Es
Message-ID: <CAAT15mPZnOd+kmZv-SuM6QHTqT_s5aDAs8j9Re6PnbuLWtytWg@mail.gmail.com>
Subject: Re: [PATCH v17 5/6] spi: pxa2xx-pci: restore LPSS private register
 state across S3 resume
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Mark Brown <broonie@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Lukas Wunner <lukas@wunner.de>, Daniel Mack <daniel@zonque.org>, 
	Haojian Zhuang <haojian.zhuang@gmail.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
	linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mika,

On Thu, Oct 1, 2026 at 12:13=E2=80=AFPM Mika Westerberg
<mika.westerberg@linux.intel.com> wrote:
>
> Hi,
>
> On Thu, Oct 01, 2026 at 12:06:28AM +0800, Shih-Yuan Lee wrote:
> > On platforms where Intel LPSS SPI is enumerated as a bare PCI device
> > (such as the Apple MacBook8,1 on Lynxpoint-LP), the LPSS power island
> > loses power during system sleep and powers up with the controller held
> > in reset. Because the device lacks ACPI companion objects or MFD
> > binding, neither drivers/acpi/x86/lpss.c nor drivers/mfd/intel-lpss.c
> > restore the private register context across S3 resume.
>
> Hmm, how is that possible? The LPSS is a single PCI device that only the
> the LPSS MFD driver binds to. I don't think it is any different in Apple
> platforms than any other regular PC platforms in that sense. What does
> lspci -vv show on this system?

On MacBook8,1 (Broadwell / Intel Wildcat Point-LP PCH), the Serial IO
controllers are exposed as separate PCI functions under 00:15.x rather
than a single multifunction MFD device handled by intel-lpss-pci:

- 00:15.0 [8086:9ce0]: Wildcat Point-LP Serial IO DMA Controller (dw_dmac_p=
ci)
- 00:15.2 [8086:9ce2]: Wildcat Point-LP Serial IO I2C Controller #1
- 00:15.4 [8086:9ce6]: Wildcat Point-LP Serial IO GSPI Controller #1
(pxa2xx_spi_pci)
- 00:15.5 [8086:9ce3]: Wildcat Point-LP Serial IO UART Controller #0 (8250_=
lpss)

Relevant `lspci -vvnn` excerpt for 00:15.0 and 00:15.4:

00:15.0 DMA controller [0801]: Intel Corporation Wildcat Point-LP
Serial IO DMA Controller [8086:9ce0] (rev 03) (prog-if 02 [EISA DMA])
    Subsystem: Intel Corporation Wildcat Point-LP Serial IO DMA
Controller [8086:9ce0]
    Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop-
ParErr- Stepping- SERR- FastB2B- DisINTx-
    Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=3Dfast >TAbort-
<TAbort- <MAbort- >SERR- <PERR- INTx-
    Latency: 0, Cache Line Size: 256 bytes
    Interrupt: pin B routed to IRQ 20
    IOMMU group: 3
    Region 0: Memory at c181c000 (32-bit, non-prefetchable) [size=3D4K]
    Capabilities: [80] Power Management version 3
    Flags: PMEClk- DSI- D1- D2- AuxCurrent=3D0mA PME(D0-,D1-,D2-,D3hot-,D3c=
old-)
    Status: D0 NoSoftRst+ PME-Enable- DSel=3D0 DScale=3D0 PME-
    Kernel driver in use: dw_dmac_pci
    Kernel modules: dw_dmac_pci

00:15.4 Serial bus controller [0c80]: Intel Corporation Wildcat
Point-LP Serial IO GSPI Controller #1 [8086:9ce6] (rev 03)
    Subsystem: Intel Corporation Wildcat Point-LP Serial IO GSPI
Controller #1 [8086:9ce6]
    Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop-
ParErr- Stepping- SERR- FastB2B- DisINTx-
    Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=3Dfast >TAbort-
<TAbort- <MAbort- >SERR- <PERR- INTx-
    Latency: 0, Cache Line Size: 256 bytes
    Interrupt: pin C routed to IRQ 21
    IOMMU group: 3
    Region 0: Memory at c181a000 (32-bit, non-prefetchable) [size=3D4K]
    Capabilities: [80] Power Management version 3
    Flags: PMEClk- DSI- D1- D2- AuxCurrent=3D0mA PME(D0-,D1-,D2-,D3hot-,D3c=
old-)
    Status: D0 NoSoftRst+ PME-Enable- DSel=3D0 DScale=3D0 PME-
    Kernel driver in use: pxa2xx_spi_pci
    Kernel modules: spi_pxa2xx_pci

The full `lspci -vvnn` output from this system is available at:
https://raw.githubusercontent.com/fourdollars/MacBook8-1/refs/heads/main/ls=
pci-vvnn.txt

Best regards,
Shih-Yuan Lee
