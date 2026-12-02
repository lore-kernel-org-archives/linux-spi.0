Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212838;
	b=jBcAr4pSAJNF16X+pOtJEur/8pUsQlmV7mAatg4ONcK3ZDDui2rCMwiLdRu6hKqJ8tXp
	 lbrR50YXwIJWsUv192GJSdU3Y8Q3wMlPvgUblqdivd2hxsj9RUBbsix+uG6LurgX1Y7m/
	 C+TOLqwmlX8hAxyso8LVvhoqVKKzUaCa12yF5nhbi0vS7TiP/vMFwg3eBfRcOi4TnfD0b
	 WeufOyYPRhOVytu2/rEIv3HeCBQPG+Z5A0+TQrC8CQV6hpuuwstYNzXwXoK9IJ7SzDNAr
	 cWpAE4L/v6/JIiB19IfEyvINlHCwCK/pO2qcP20mP55C40uPIjHcU6GFfPVsJUpjBkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212838;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=riS/7cxDfsny47uZFU/BYLEntask8S0W6ryBqWU1hTc=;
	b=sLo5ti9Uqrrz9tbdlgCZuOtPCGF9EiDJAdISfEsZJEsAMJ3UZXUSgXWXF3PbxmJQrNxv
	 vTagb1I7nLbXlJ+jmnJWDtF0Pmz0SycBQ9B+sXBq+FCQdLGWl+DqZa47D6ozngvGejZIo
	 0wA0Uall/PlwywtVO1foClzCR3T0dBIjLxEx6Zh4J5Rs+hP3k7ORDIpA5nX3fTK6SYE/o
	 ocMfcKrzRqieoG1KtZoFAGmc9qyztp3QW2gdNlbscevfqJlLaFZ5MGcH5FFaCOC9wHShw
	 POrj4rsl4CGa7qWQtKIfNBZqpqoG+Sok3uUexV7UE6w6iRuxEd+sbxnqaOIP3BXSlhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91446606A325
	for <linux-spi@vger.kernel.org>; Wed,  2 Dec 2026 12:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91446606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4f14642adb4so7828783b6e.1
        for <linux-spi@vger.kernel.org>; Wed, 02 Dec 2026 04:00:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212837; x=1796817637;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=riS/7cxDfsny47uZFU/BYLEntask8S0W6ryBqWU1hTc=;
        b=BzBy4jpOSAQYbUTZPtIoLEBb+Iq5/fPEC+IGdGkijC/eXoMpjp8aYrkLzW5bx299RS
         c31IlDRHATpff/Z+qigE80kvsKuTXduxh4+fTYCHSESyi51NFt888vLy/BMXF3Nrc6B0
         tbeU14xj5XdW0fqRcwr/HhN+qc287P9xV6aa69Og3fwPBSYQuGWD6bKz6XjtS4//86Gg
         t2YD7Ud0YKZcMwvHcZ2pm1/MgvOCfZmHSXMIcvh/UGvddSMDHYS/9KoALogHKGAEXV2B
         9tWMH3aA5x2q+iRimKcta/O1z7Bv80GewmLN6T2cFX9eTw/JUavNJKQlz1ao4lS4sHm9
         IlKg==
X-Forwarded-Encrypted: i=1; AL+hErErcUTaGVOuVfk4yBgBz05EFhw2myY6uxeziziMkjHyr0QF4E4gblaWopk3ZK2s8HzvWyH48mqvsNc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8w9MDIhmjNUTP2ToxYeLOkntoB4Zu4+CUgmCzCiEJeca2WZnSM
	APC5eYxIcVsESPqv2rFEhspwMu4vLxVfZdpu8q9lZx9f4jzXgKRJURWiJKLxBfcJGg==
X-Gm-Gg: AZFdTZfKx9WJThh1+0Up/+hBtVwA7B3qOEKzg2vPNZ4ZE8TEnNXU6m2N+8tncsulXTy
	RjrvvFOfq8TvI5SnDPQk4czndquKcQRyl+yEOa8gGcVC4ws/Fm2G0giGsyojagmt3+BBy5gtzPa
	WjIyeYp9NeqsTr5N0ZJO2CaGIJwKWaFSGEy/aq7UF+74PAhCi2sx2aKIycP4bXCJaRqVW7WsTbB
	6r8MKMYyzCLUpQueKmBzlds8dMP8Pw+WqAILzSXUPIMrBbBWr6acgAremEBlubywGdRZotib96z
	4yIdHFkrVybD3jB8UAsxXIpsNYg3QYRcdKYwMQMHXxRQr87BmlFidmHbHs7MLAN++vjW1wuGFJ5
	DVwMeU8fTIJ+hjq8QKjTt/mbyNtrDToiIFV9J33tcnZQyqo/GSDCIv91yB+Hd2tMAEgJYO+fsrm
	M9CzvpQBDCScti0aNf4oW2m26+gU45Ik8urbXehEDlesaVk9oSAQfyinws6305s7Cflh7jCT8oz
	bT+NUk9WuSv2k8TnP1yGf//SK9O1GTjqjRlTQbulgDAWZVF3hhqasW9Ncs+HxQrmACb+Dv3mdFM
	WtJdCbj/w+Nv7s1fjl9rNEpkBuM4WdszppvB5MilF1zgZ7E2PCy8d0B5gL8+G1rGlTL0AT3WO1/
	fzAkqnqh3
X-Received: by 2002:a05:6808:c1d3:b0:572:f8ec:5334 with SMTP id 5614622812f47-57a0bea7621mr38041714b6e.50.1796212837357;
        Wed, 02 Dec 2026 04:00:37 -0800 (PST)
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com. [209.85.161.51])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a3485e3ecsm28716328b6e.9.2026.12.02.04.00.36
        for <linux-spi@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:00:36 -0800 (PST)
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-70b875f6f13so10012909eaf.0
        for <linux-spi@vger.kernel.org>; Wed, 02 Dec 2026 04:00:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHixsmSemrZRcbeaL2EL0Nj4yGtmMRWlbND8SnZBBug8eCdALVZHTK3M0mAinp6n5ezOskF/s4o9yI=@vger.kernel.org
X-Received: by 2002:a05:6820:604:b0:6f4:9618:bada with SMTP id
 006d021491bc7-71b7a42a8a4mr23109809eaf.0.1796212836212; Wed, 02 Dec 2026
 04:00:36 -0800 (PST)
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
 <ar4Ju6oGkWGCOlct@ashevche-desk.local>
In-Reply-To: <ar4Ju6oGkWGCOlct@ashevche-desk.local>
From: "Shih-Yuan Lee (FourDollars)" <fourdollars@debian.org>
Date: Wed, 2 Dec 2026 20:00:23 +0800
X-Gmail-Original-Message-ID: <CAAT15mMLQY1XDLyzG2sS_Z_Mj5LL0M_gFLXBoFNZGFsamQ17bg@mail.gmail.com>
X-Gm-Features: Aa3M54qiTprPEOfQk2Vy9bJ4_kVTLsV2wPeARP-2kCUy-6FG4Ki3WdWxhXZ3FN0
Message-ID: <CAAT15mMLQY1XDLyzG2sS_Z_Mj5LL0M_gFLXBoFNZGFsamQ17bg@mail.gmail.com>
Subject: Re: [PATCH v17 5/6] spi: pxa2xx-pci: restore LPSS private register
 state across S3 resume
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Mark Brown <broonie@kernel.org>, Mika Westerberg <mika.westerberg@linux.intel.com>, 
	Lukas Wunner <lukas@wunner.de>, Daniel Mack <daniel@zonque.org>, 
	Haojian Zhuang <haojian.zhuang@gmail.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
	linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andy,

On Thu, Oct 1, 2026 at 3:20=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Thu, Oct 01, 2026 at 12:06:28AM +0800, Shih-Yuan Lee wrote:
> > On platforms where Intel LPSS SPI is enumerated as a bare PCI device
> > (such as the Apple MacBook8,1 on Lynxpoint-LP), the LPSS power island
> > loses power during system sleep and powers up with the controller held
> > in reset. Because the device lacks ACPI companion objects or MFD
> > binding, neither drivers/acpi/x86/lpss.c nor drivers/mfd/intel-lpss.c
> > restore the private register context across S3 resume.
> >
> > This causes memory-mapped I/O reads on resume to return ~0, resulting
> > in PCIe Completion Timeouts, missing interrupts, and dead
> > keyboard/touchpad.
> >
> > Restore LPSS private registers and deassert functional, APB, and iDMA
> > resets in the PCI glue layer:
> > 1. In suspend, quiesce the controller queue via spi_controller_suspend(=
)
> >    so no transfers remain in flight and chip select is deasserted.
> >    Then save the LPSS private registers (LPSS_PRIV_REG_COUNT 9 covering
> >    up to offset 0x20 including reg_cs_ctrl at 0x18). Ensure the clock i=
s
> >    active for reading MMIO registers using pm_runtime_resume_and_get(),
> >    balanced by pm_runtime_put_noidle(), before calling
> >    pm_runtime_force_suspend().
> > 2. In resume, restore LPSS private registers and deassert functional,
> >    APB, and iDMA resets via pxa2xx_spi_pci_lpss_restore_ctx() before
> >    calling pm_runtime_force_resume(). Because the controller clock
> >    remains gated (clk_enabled is false) during this restoration, any
> >    interrupt arriving on a shared line bails out early in ssp_int()
> >    without accessing registers on a controller held in reset. Once
> >    resets are deasserted and private registers are restored, call
> >    pm_runtime_force_resume() to enable the clock and mark the device
> >    active, and restart the queue with spi_controller_resume().
> > 3. In probe, call pci_d3cold_disable() for Lynxpoint-LP (is_lpt) to
> >    ensure the PCI device cannot enter D3cold during runtime PM,
> >    guaranteeing that LPSS private registers are retained during S0 idle
> >    periods and only require restoration across S3 system sleep. Set
> >    DPM_FLAG_NO_DIRECT_COMPLETE to prevent PCI subsystem direct-complete
> >    bypassing system sleep callbacks.
> > 4. Scope LPSS context restoration specifically to Lynxpoint-LP
> >    (PCI_DEVICE_ID_INTEL_LPT*) devices to avoid perturbing other LPSS
> >    PCI platforms (BYT, BSW) or non-LPSS platforms.
> >
> > Export lpss_ssp_setup() and core runtime PM ops so the PCI glue layer
> > can invoke them around private register restoration.
>
> No, as I told earlier please find a way how to not add a code duplication=
.

Agreed =E2=80=94 I will avoid duplicating the LPSS private register save/re=
store
logic in v18.

As noted in my reply to Mika, on MacBook8,1 (Wildcat Point-LP) the
controller at 00:15.4 [8086:9ce6] is enumerated as an independent PCI
function rather than via intel-lpss-pci, and drivers/acpi/x86/lpss.c
also skips its ACPI companion (\_SB_.PCI0.SPI1 / INT33C1) because it
uses PCI BAR0 on pci_bus_type.

For v18, I am preparing a prerequisite patch that extracts the common
LPSS private register definitions (LPSS_RESETS*, LPSS_PRV_REG_COUNT) and
helpers (lpss_deassert_reset(), lpss_save_ctx(), lpss_restore_ctx())
from drivers/acpi/x86/lpss.c into include/linux/platform_data/x86/lpss.h,
so both drivers/acpi/x86/lpss.c and drivers/spi/spi-pxa2xx-pci.c share
the exact same implementation without duplication.

Would extracting these helpers into <linux/platform_data/x86/lpss.h> be
acceptable, or would you prefer unifying the PCI-mode LPT/WPT LPSS
save/restore at the PCI PM layer (similar to drivers/pci/pci-mid.c)?

(Also, for the other patches in the series: I have dropped Patch 2
entirely as you and Mark suggested, fixed the probe ordering in Patch 3,
and applied your style cleanups to Patch 1.)

Best regards,
Shih-Yuan Lee
