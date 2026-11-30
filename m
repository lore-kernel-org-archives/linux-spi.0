Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796057457;
	b=Rr4+0JYdyv4w789KARSKKoaLAGq176MfdDwO3LZyDg37RF3jBzeek1P0RhA9Hvmn8OVq
	 0PsbVj0m668JEbfTD4XeXsavFNfy6/dMako3qTz6lI+2bCkkKqd3Ov3uZTYyl8XSB/9ZB
	 xJ3UEbEtxZ2lx/VBEFFAT1WZmqipVad0LtTXzCi4YiXYdWvnsZp943foN8+YEkb4bOrjs
	 z73Vv1iRcmFGk7wzWf2vRhLvLVWmiEWGPg3JdST08U2WSxb6tnWtwsDnEJRL3463IqNXM
	 i4iyNDrAjsYRYtwSIPkHTaB4sg5qnVASPu0UzU4DehSKJlaoNfNhIsalRqF/rMvetOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Cu96x0CE8lv3TaUGxYFkjlxII289UvXC9U7C9/pgHl4=;
	b=Cl1UtbLX+s53TIQ3stbHVxklOx32GOoT/irFblAokUU2U/JE8qAM+CU7o2CTafKCw07n
	 HKJXFuq4G1k7GqF890Oa/dv4d0VHNL2DVfwBZuZ76cxE+IL4Mx1lUQ83jGBC2xuUW3u45
	 mPzYC4z19OgReFuiBzNpXyMUZE9vZgaTe2lnSr/vaoQ9lYfAsyYlJotn8uVwqTu2bibCw
	 hJD++bS7lGTJP9+ZdGyxTEh6o+6j7H3V0tRF0pNNunEl1iWsJ4lGZ9u5SCCAfk0O1YZ77
	 uL0TkOk2z1nRFjIv9BCWWiq24bwxZKPynTRnRojQ2yqCtN+qJPOY1QYwoIA0OZTD5YQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6F5EN9g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8458D606A31C
	for <linux-spi@vger.kernel.org>; Mon, 30 Nov 2026 16:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8458D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6F5EN9g
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57e49de1d8bso3461263b6e.2
        for <linux-spi@vger.kernel.org>; Mon, 30 Nov 2026 08:50:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796057456; cv=none;
        d=google.com; s=arc-20260327;
        b=VMNJxBloSfyu3DzPJ4SinHfgHyEPqcDvYggVsZ9fDxpwFhB4kZetyYoIwfoTlfzLX9
         yR3u/o/Oe8DkYpLuhrcj7x798jR4oZ2yVmTFzq3kEKoLPp9+cwfWTGVgu6dWdmod6492
         66oIub6Fet2HcnFldHE6QC/kytNVugbiT+aCR5tJWMZ0Z4+L8CA0v9DMz3B8Y32tEIeV
         r+xIdDgL23huyGg/kDwHl3v88sYjEte+LWvy5CvScy8qWq6CFacerY7QOKgR4xUf09IY
         vKFAvoW0dUMJ0jfyTAwzmndPZwrlMOZlDu8H1NKlpoWmW2l7DpaEffWgQ2kOkG6Zuk/E
         trzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Cu96x0CE8lv3TaUGxYFkjlxII289UvXC9U7C9/pgHl4=;
        fh=uLVqWkw7G3gsC6T2Pk09ga5+sHksScQIFemWJlN5+uw=;
        b=LHlH5aXt48mjLW6S7OMKrLQpXCMSC/gnW7wGGBCb4YFc8/8OGNgXc/wU9CzrIemvfQ
         K0nnaNxdTR7DXDOZfly9d/OOKWjALKBckpGtCg0SJ93uKBxixjQ0M8jWbhBRgAkEAbLO
         UI2GNPo8p9SmH0bPbloOZxLhU8TcmuSkDc50XcUEg/SqP2iegajq/HS8DkfkB6xMpI4D
         ++hvA0GfrH3vVAe3X2ypM0UDGjbOwbY5a5CTtpugOU16oHKEZ125xQnD3gqR3TlKjsKh
         kpzb39mwYkA9kqBvv1yDIBQ281Ibt0CwAGQ7t86mKO1Iz7kytZcTlrfVgXyvLSKUWLKa
         5YlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057456; x=1796662256; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cu96x0CE8lv3TaUGxYFkjlxII289UvXC9U7C9/pgHl4=;
        b=u6F5EN9g6jgvmV2uvARp2NnluIaITFI+gkBfscZgQzJOhWGRVMc76ElA3VHQv0m5e/
         jdQbuayGfLKPQkYegkAchVdtHUO2dqE7wHipln6+CBb5edNLuuDbjX+RlkuBWFHViwGH
         djgsZmVN+9iOxXib1oKDcCFlZWL4hoDcbTUrdiJ8IPTJouKnRyRE5tAypv5c9AieUeTk
         phOInybQ0UtMsqh2RP8I37JGLe1DwUgWCNFw1/BXhTsXwARgWkv8qCuL7xbW/nJbT5/n
         +WhNktRDzDxmeb7bJppm7fRi1IilCtv4OY3MABoKQF59IvWOEbAewqvl0FqJyAZJ74As
         /F8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057456; x=1796662256;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Cu96x0CE8lv3TaUGxYFkjlxII289UvXC9U7C9/pgHl4=;
        b=u8wubvS7NXwRtccM8KdnWZGtHDX6TwjMchF5ZYEN4OEymH2ubuoYnrU6nPTs0BTl/C
         l9PvpVvnpll1ib7TSs1Ky9SI34/+jPLNKHCajPvESAmrQ0EaomWgp0uS5qoEQIvSEQeK
         PB8CJ8qSs1PK/V30nYC8oRHMFfCoE+tpSxb+2XJFg17wK9LuLcrJRmsQcxOY0zQ4/yBI
         wvHrwmuwrEd1PACzJDFq52LrLNZO1PcacBi32AhsyfspyWToZvPf5xJyd0rY4V3nVH8p
         1D8wydMALEoTatGp4J2th6fsMPUKHTddSBvZo3D5TwLBFiywSYSQZkg5WGeFoAPoUqGq
         VAYw==
X-Forwarded-Encrypted: i=1; AL+hErEDKuSuCrjC7Q+PIvKqdfFG/XUyxYq3UXuSsnAj4b4IYBL81mPlg8L0V5jkmpInHFjdsXTV2ZJSxM0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zvA3PusBrUlUyMjWDmyBRSXdST37vFkFpHJJRVm7ilE8VGrwF
	E1sMHYiR0yDU4Bdj7GjBI+MsyMm2B3uHTc2dm28lUaxPFa+T1Pvma1me31qOJ7zG53OonQkuU8R
	lJDqcPcxKJcp8zeCVwnXJvJtnpJ83560=
X-Gm-Gg: AZFdTZe/gSWuSPopgFO+zic3XVkLnuy/oeZutIwrgM7/StWcAECkLHHprqXMeVZcKVG
	sfu751F0y+vv6WJsfZToIZMud8nUnayxjy4xazVVxDWztoAqShnNSaPoQZn39dPDtaCG1CJwxBM
	4H+lKSI6qTzPMgCMUlvL546wArKvRTyusagBqaWljVrfwNj6++6POH5FGfczAX6tu5nZiL+2WBN
	JuumqWAqyVAs/o1Q2D3xE78Cyobg7JUzZAaYgpTxRa/4He4WaMlOJ0XRHTj/y5luDpI3Vhv/NCx
	iIBqrhYPSDYTWweiHpASshTAPW2MwjIyHDMtJtiH5y4wAE0rstKXAqpNOSCrXluyYp5PvDJ3cuL
	pclmUdxDuq++es+0gcUis2pb9Oa8R5rvlY7MiRT9gY1f/CvQyIlbRDOTVhQ==
X-Received: by 2002:a05:6808:1985:b0:4f4:d914:8603 with SMTP id
 5614622812f47-57a0a4053bdmr38063074b6e.15.1796057456471; Mon, 30 Nov 2026
 08:50:56 -0800 (PST)
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130162743.12168-1-vikrantyadav4802@gmail.com>
In-Reply-To: <20261130162743.12168-1-vikrantyadav4802@gmail.com>
From: Vikrant Yadav <vikrantyadav4802@gmail.com>
Date: Mon, 30 Nov 2026 22:20:43 +0530
X-Gm-Features: Aa3M54pb_lZ2zh2IZ9WbfV5uCy-ppu5yh-9L4uKzbFGou2duoWXMthMl7CniDRg
Message-ID: <CAHjiWj+eE_WQoiex2RNe650Q6VQ-ppMAop0eBH3fG=j82js0Gw@mail.gmail.com>
Subject: Re: [PATCH] spi: airoha-snfi: strip plane select bit from dirmap offs
To: lorenzo@kernel.org, ray.liu@airoha.com
Cc: broonie@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-spi@vger.kernel.org, 
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 21:57, Vikrant Yadav <vikrantyadav4802@gmail.com> wrote:
>
> When a SPI NAND chip sets SPINAND_HAS_READ_PLANE_SELECT_BIT or
> SPINAND_HAS_PROG_PLANE_SELECT_BIT (e.g. Macronix MX35LF2GE4AB), the
> SPI NAND core ORs the plane into the column address it passes to the
> dirmap callbacks as offs:
>
>     offs = (plane << fls(page_size)) | column
>
> For a 2048-byte page, plane 1 sets bit 12, so offs is 0x1000 for a
> data or data+OOB access and 0x1800 for an OOB-only read.
>
> airoha_snand_dirmap_read() and airoha_snand_dirmap_write() use offs as
> a plain byte offset into txrx_buf (SPI_NAND_CACHE_SIZE, 4352 bytes) and
> to size the transfer. With the plane bit left in, on plane 1:
>
>  - bytes = round_up(offs + len, 64) is inflated (6208 instead of 2112
>    for an OOB-only read), so the NFI is programmed with an oversized
>    transfer length.
>  - read: memcpy(buf, txrx_buf + offs, len) copies from past the end of
>    txrx_buf.
>  - write: memset()/memcpy() on txrx_buf + offs write past the end of
>    txrx_buf, corrupting memory.
>
> The plane is already selected through desc->info.offset (set at dirmap
> creation as plane << fls(page_size)), which the driver writes to the
> hardware address registers (REG_SPI_NFI_RD_CTL3 for read,
> REG_SPI_NFI_PG_CTL2 for write). Only the use of offs as a buffer index
> and length is wrong.
>
> Clear the plane bit from offs at the start of both functions:
>
>     offs &= ~desc->info.offset;
>
> info.offset contains only the plane bit, so the column is unchanged.
> This is a no-op for plane 0 and for chips without the plane select
> flags, and works whether the chip sets the read flag, the program flag
> or both.
>
> Fixes: 902c0ea18a97 ("spi: airoha: avoid reading flash page settings from SNFI registers during driver startup")
> Signed-off-by: Vikrant Yadav <vikrantyadav4802@gmail.com>
> ---
>  drivers/spi/spi-airoha-snfi.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/drivers/spi/spi-airoha-snfi.c b/drivers/spi/spi-airoha-snfi.c
> index 95bfde7c8e7f..2217df3c3677 100644
> --- a/drivers/spi/spi-airoha-snfi.c
> +++ b/drivers/spi/spi-airoha-snfi.c
> @@ -565,6 +565,9 @@ static ssize_t airoha_snand_dirmap_read(struct spi_mem_dirmap_desc *desc,
>
>         as_ctrl = spi_controller_get_devdata(spi->controller);
>
> +       /* offs may carry the plane select bit, keep only the column */
> +       offs &= ~desc->info.offset;
> +
>         /* minimum oob size is 64 */
>         bytes = round_up(offs + len, 64);
>
> @@ -758,6 +761,9 @@ static ssize_t airoha_snand_dirmap_write(struct spi_mem_dirmap_desc *desc,
>
>         as_ctrl = spi_controller_get_devdata(spi->controller);
>
> +       /* offs may carry the plane select bit, keep only the column */
> +       offs &= ~desc->info.offset;
> +
>         /* minimum oob size is 64 */
>         bytes = round_up(offs + len, 64);
>
> --
> 2.34.1
>

Adding Mikhail to Cc. I missed him in the first mail. He wrote the
earlier plane fix in this driver.

Thanks,
Vikrant
