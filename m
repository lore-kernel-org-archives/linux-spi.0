Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751602;
	b=c/B1YtV5TI0R18WYKbDdWAzvN4H2mVB5n1DkMuYiQk6r9rvqNDKZUIbos1URSIEs1Aqg
	 ZaWCzqTaaGXJ707HuPOsUU1yn0s5SI/mMyLUrQ9fbiZqefbUw5DVsxGopDQZ2PZqqxITc
	 y2q2IJO2lKBi/etHhxi8bn9bTIFBgHssBwMsBuBNgryppnjlRYY04GrDNL7NZ+/yJPqxY
	 PR4FOwAXEya+8X7N+0/25lSY5t01cEnscxvToqY0Y1hWb39F2EeI4YQ+WMH3u4iKIXtb1
	 U8c/hefFioqbyWpWe3n+fiMLQoMFrkWE3nH/xn5Ns+bpXLpUE4bPXUHJ1EU0GsOmr2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oftdlMz1NHv7i0OnKOInYMJCU0gnBNSQwhEQqp4k51g=;
	b=eAw8bsH70yMloXIZ69djVkzfk0vgEyg/WppULHs8MF2A+0A3NvDTmps2gs5KCAOr6X47
	 S5pYSLyG1mFIyW4FnDEKP8yiWxDex+qZl+k051uLeUqoj1Wm1qsMsQqoQoPA2ZGFCrOeX
	 YhWzLfOYa7ClDQNvtUHCXqM27kv0SUbPygBdzFF4s/zYePQms+sM54L8KAmf2kMAE5q6s
	 zaYDZxLC1T/8oRsJIXENpa/YzNfYMGXx9ecWIADeVykrPat6eLjkcEBALydfa2Ywsm73K
	 AD7FMv0CUnjsIneTxtmf96iQYI6tX3ZMM1+rXDddCV0kNmt2ezvVUtBDcSvdYhQC0ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJWr4QGU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F6B5606A325
	for <linux-spi@vger.kernel.org>; Sun, 20 Dec 2026 07:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F6B5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJWr4QGU
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7c62a4bcdso7995917b3.0
        for <linux-spi@vger.kernel.org>; Sat, 19 Dec 2026 23:26:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751601; cv=none;
        d=google.com; s=arc-20260327;
        b=k7kl/S9L9GBuHvrMSIXAiwmUGbEE89QSrS9lIcxcyFUIqZyH43q5qOv8xev86eHoRa
         qiGJ8c6ebhJg5IwYYs7Bv3Hve0a9tmr2jLe7WWVUJbwPVjAPIaZByWzUNH5ZzmOiXCKv
         e/GR+Zeo+wLNJOUW3wbkRXSwhkiPsofXUqfUiWQn0/bX/eYFVzUqAFz8MpM/Oz2gta0b
         fuD7sCJQEyyOkYvjnFRn0Iap7uQL+vXE1NUP0bHsdlnEMOobZzZmyWpbY/WAUoulcWi9
         EaFT9cCiWZsDix2rdhKqJNijf+Kgr1vK9OwbwMbMLVwyLi0eLCsAfm1V+ocL1o8yqi4D
         eImA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oftdlMz1NHv7i0OnKOInYMJCU0gnBNSQwhEQqp4k51g=;
        fh=lkMAvlp//uFpzYWL9iO1/8RcL14/EzV3KkxDWzP9bTs=;
        b=bv8lwSTFdXVyNLyLCyW1qxqW1CzUfssWk3ZEIrvYA6sg1/YTPreaCgtU0spauhCiJ+
         ET/Udvcs5q7yeJ7GQjGhXyEUVVU8fr2lavTG6ouquYGCkxKsNcJRi2V+eVcZX7Mjz7JX
         RYbgNrHu/+P5q9qNIpggESnrv2npoLuIQiQ4ET7LsxyUbwFVej3yE2Ln3AoIsU8Db03Y
         /zSdgw5uh+ZLc3/DJw9xnNuj1jsnIryt8lepaf5yjEF/s+0wVBU3C8y8JNUc44mIiqxR
         FkdMU2dlVGMfEK6XhhmibHOJCurXfoOPAW/YQpxel26S07dusUyqKC5kqw8qnBk1A2/w
         6pLQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751601; x=1798356401; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oftdlMz1NHv7i0OnKOInYMJCU0gnBNSQwhEQqp4k51g=;
        b=oJWr4QGUdRb/rH9YWKQRubahfhgt9FfEcwhR5joONfm0zm7tVMcxpo0koerzhdXQ+H
         uEYQD+XxdY1AZrBrKDa9NZkzNMkQrzFBzYfMR01/tbeCSKEmXrWPTOz3jP8EIV2S4f9I
         b1qHG6JGlmErh+WP9eS0DChvy1hgNYm/bJR5bjbJzpXkHfxkTVVpC/4cp4PCsAOjf0AR
         DX9FFniPPdu+rCWWTIJb9qUqGGMWnJs/qjRraYpH4Wf+ACcqOAsDHISkMF7EcUU3EXx/
         /W3GhFE6sfnO26Uu8/i3ecwyCZZ+SoRl/m3Bh326pfCgBtUiNf0oQs1mMzTeQkeBob8o
         jp5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751601; x=1798356401;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oftdlMz1NHv7i0OnKOInYMJCU0gnBNSQwhEQqp4k51g=;
        b=vwFi1+8VQx4cXhbegCW8oitAkAi/cUIzwRB1mUJyj3xzlI8HMpDH/BgRBrJQToPBh+
         bvt/RgdKi/pkCnSVtqeoessv9ntgj8Bmte6lJLD+zn0dM3cFlQB+Zg5Wo+qgOiysv2tw
         NCGXu6UFRiku8yrNgPPdfnbnuX6cu5P6ec/Rh/Wxyh+Nfk2xCr6g6LFc8roOH7aleV3w
         UhoiIyTQhcWBUcvk2QpsRS66oFtPFoYmRK0pqoS1R2BOQStqGbNT6OsKl8iuEBMc4cFK
         pkid8ZKHdN8YAP4qewj5u/sBG5/ZVKfui2PXeMysasgvnhnHCeKwLoXpbtTnZqjrmmk+
         Tcyg==
X-Forwarded-Encrypted: i=1; AL+hErEFn/d5+F+bUSBLB/EASfPo7HMDHauujPVCRMl6jrzBr21ppE+cQyM8TBpM/cniMMBKn4G3BghFTDQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1Q5rWd+gsiY2y3vxValoXz3adopAFufaotdsCc9RMLNlBjKZw
	tqItGFDIYBBuL2FZlMO8Mc0CiAsboFfjx+GmUZEmB99Jv3q3DytAAOj0KaSUv/H2oWsm0dOmpqQ
	RqFRSDp5AQzoj2sw8tW6Z/2BTktE4VLY=
X-Gm-Gg: AZFdTZfd5qjCaJV2tIW+zSEpL6QxjKqKb4E3LiJr0bXyjXwHDK453jtxX2x6JapIkqM
	OQS7ESkCu8FTTIQwNE+9TJVjMSPjR9Qy/+7ffVv8pl4Xkg5xFu5nrI9i+fHweirqtj+hebTQ7zR
	FiLaAuIKK177DjtqjD3xplS58wlLpfQMLsGeI+S/P77hHHhH2l4Z49qnsgbmoTIlk2qgY/sVN2I
	bpOMIDYvQhYpo+uI5wz37p3RVXUyvOE+FghpJU1+jbAEQndGxYQmcZp1wFvVOQg/jxT62A88ZB9
	gRVUUHWmjYjSJ/MWenuU94su6mpR4+ULQ4LS0xYs3PYX6TY5ziFycaxIOF+sAqvgm97WlTS80Ig
	PIOkWvPnPhzAQHnkaw54VGTf7ucrrHaJiUMi6bki+fwhbY/OfHURsrNNl82S9y3LBeOzlx7SNFf
	1ilwIV
X-Received: by 2002:a05:690c:c95:b0:8b3:17fc:1066 with SMTP id
 00721157ae682-8b8e3397bf9mr13246667b3.44.1797751600728; Sat, 19 Dec 2026
 23:26:40 -0800 (PST)
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219131959.2165831-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219131959.2165831-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:26:28 +0800
X-Gm-Features: Aa3M54oADdE6wKOb4ATTFjmmcLlJT26H4sVhBByA1gXW46ZA68kg0QWJ0iYUixE
Message-ID: <CAAwbnpf9kyVgF7OAZGQ1e=ikq_15_RQjaDtvgLiyKJXRBs2nKg@mail.gmail.com>
Subject: Re: [PATCH] spi: microchip-core-qspi: honor chip select level
To: conor.dooley@microchip.com
Cc: daire.mcnamara@microchip.com, broonie@kernel.org, 
	linux-riscv@lists.infradead.org, linux-spi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 9:20=E2=80=AFPM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> The SPI core passes a line level to set_cs(). Inverting it leaves the
> built-in chip select inactive during transfers and asserted at idle.
> Use the requested level and adjust the spi-mem callers accordingly.
>
> This issue was identified by a tool developed by our research group,
> which combines static analysis with LLM-based analysis to identify
> potential bugs in the Linux kernel.
>
> The issue was identified through analysis only and has not been
> triggered or reproduced at runtime. The described failure scenario
> and impact are theoretical; we have no observed runtime symptoms or
> corresponding kernel logs to report.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 7672749e1496 ("spi: microchip-core-qspi: control built-in cs manua=
lly")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>
> diff --git a/drivers/spi/spi-microchip-core-qspi.c b/drivers/spi/spi-micr=
ochip-core-qspi.c
> --- a/drivers/spi/spi-microchip-core-qspi.c
> +++ b/drivers/spi/spi-microchip-core-qspi.c
> @@ -164,7 +164,7 @@
>         return 0;
>  }
>
> -static void mchp_coreqspi_set_cs(struct spi_device *spi, bool enable)
> +static void mchp_coreqspi_set_cs(struct spi_device *spi, bool level)
>  {
>         struct mchp_coreqspi *qspi =3D spi_controller_get_devdata(spi->co=
ntroller);
>         u32 val;
> @@ -172,7 +172,7 @@
>         val =3D readl(qspi->regs + REG_DIRECT_ACCESS);
>
>         val &=3D ~DIRECT_ACCESS_OP_SSEL;
> -       val |=3D !enable << DIRECT_ACCESS_OP_SSEL_SHIFT;
> +       val |=3D level << DIRECT_ACCESS_OP_SSEL_SHIFT;
>
>         writel(val, qspi->regs + REG_DIRECT_ACCESS);
>  }
> @@ -508,7 +508,7 @@
>
>         reinit_completion(&qspi->data_completion);
>         mchp_coreqspi_config_op(qspi, op);
> -       mchp_coreqspi_set_cs(mem->spi, true);
> +       mchp_coreqspi_set_cs(mem->spi, false);
>         if (op->cmd.opcode) {
>                 qspi->txbuf =3D &opcode;
>                 qspi->rxbuf =3D NULL;
> @@ -549,7 +549,7 @@
>                 err =3D -ETIMEDOUT;
>
>  error:
> -       mchp_coreqspi_set_cs(mem->spi, false);
> +       mchp_coreqspi_set_cs(mem->spi, true);
>         mutex_unlock(&qspi->op_lock);
>         mchp_coreqspi_disable_ints(qspi);
>
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
