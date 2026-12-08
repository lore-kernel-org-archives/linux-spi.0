Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729530;
	b=3VfOrsmWJ0m2ELerdqse0urDNvYff3nrM8vQpf4dOkhHjKrKgpt6/FF/NtVwzWGRajD+
	 7y1NMJGpuPhkQgxxywgqvYXlBRxWpXvdSRqkrMv5UMnMkRrBjGiEH+/eIK3JGQLDlww/0
	 a/S/wn/eDoXWc3arBRIVetC+bOA0fahWBQZruOxpMsCOMryzOYKvmj4Sk0v6mLOyLlx2E
	 s1coMNd6lsTQsON8hkbDcBU3Yp1ZOutQw1UTCRGJwX7tdDAZA2gEULFniGXiKwRYA5Hsr
	 2GR6Mp2ooKtbGw6hmHUQ9ttjDOzPqaQw7UGg+U0qlE7F4thmTvcG25cc0zO43U0JKeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729530;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=I4bovbuPvMdm1684kFLGgwP3Zy6RQHKlaIzgVtOWIuQ=;
	b=ALdqmlM0ebiZhriDuEKZxAihjgkF2M9nJuV+LhuMKZ53JkVUkdnByyZYn4VfzBKQGQXD
	 GRoPfquWsDvC80tYgJP12pOWRK8Vy2GQ19gkylMEWxasaEc7shC2IHay9074ZaRPyd7pS
	 tJUsHiH72ZNzef9bSbLnrPop6DMFtOzUTvvqgWmqFOI8sXmY8I/AN6gWwliAGMaP21KLK
	 EAveC9kQwLgWiCjv3m4SjLtLRkrEkDhf5Ho55ozoAMMEOsZkJFj7ygL9Z6DUcGQ6rCOm3
	 vlGQNfc6MpigQR1bFkWBguU7LNehcPJhqCZbXbSyGeMYm7YAAe6RUoC+UNZbRdkk2Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Es5xILED;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB65606A32D;
	Tue,  8 Dec 2026 11:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Es5xILED
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C5EA1F0092B;
	Tue,  8 Dec 2026 11:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796729530;
	bh=I4bovbuPvMdm1684kFLGgwP3Zy6RQHKlaIzgVtOWIuQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Es5xILEDg/yXS910Y1xqeygU2ak0L1fHl9dcIAxSFuxz+9Zhl0Cmqe0fe9P70Vmwr
	 HJKsHgOOTHBeEmUaRLFusuNz4gA2yaqALNm2X8P3DfVm4P9tS2WTnqdA1v3xvzIFd6
	 JIhNLsQ8x7T5hmL+gUaL0RPtlJdXdUT88P/OixybxRyygTYbYa/aTXewd8sq0jnkVv
	 Bx/nf3lmfvbq9n4Ob/hRnsQ09eMYOCxnAPah7Oo9c6c9sRBNPU30x1rD6Egd2gAzwQ
	 xiEDqlpcfFu/416SkCKy6IynvT/A9hfV3hrlVKRtOc77GTy/e1iQvDHfrxUB5W4u8b
	 llOsd1Bc55wbg==
Date: Tue, 8 Dec 2026 11:32:05 +0000
From: Mark Brown <broonie@kernel.org>
To: Binbin Zhou <zhoubb.aaron@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yinbo Zhu <zhuyinbo@loongson.cn>,
	Huacai Chen <chenhuacai@kernel.org>,
	Binbin Zhou <zhoubinbin@loongson.cn>,
	Xuerui Wang <kernel@xen0n.name>, loongarch@lists.linux.dev,
	devicetree@vger.kernel.org, linux-spi@vger.kernel.org,
	Bingxiong Li <libingxiong@loongson.cn>
Subject: Re: [PATCH v2 0/5] spi: loongson: SPI-IO driver for Loongson-2K0300
Message-ID: <f9ba54b3-7835-442e-be22-995ae4b649d6@sirena.org.uk>
References: <cover.1796005812.git.zhoubinbin@loongson.cn>
 <179640966005.164407.8143107641004101651.b4-ty@b4>
 <CAMpQs4+=KyA6ZW_hbWvYfYb9PZaeApZLQAPMZHuXEYMDZWKjAA@mail.gmail.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="/ZqY/ToQgNJ9K818"
Content-Disposition: inline
In-Reply-To: <CAMpQs4+=KyA6ZW_hbWvYfYb9PZaeApZLQAPMZHuXEYMDZWKjAA@mail.gmail.com>
X-Cookie: Vax Vobiscum


--/ZqY/ToQgNJ9K818
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 09:30:50AM +0800, Binbin Zhou wrote:
> On Mon, Dec 7, 2026 at 8:56=E2=80=AFPM Mark Brown <broonie@kernel.org> wr=
ote:

> However, this is my V2 from last week; I updated it to V3[1]
> yesterday. I believe some of the changes in it are necessary, such as
> directly using `ctrl->dma_tx`/`ctrl->dma_rx` and `xfer->tx_sg_mapped`
> /
>   `xfer->rx_sg_mapped`, and removing the duplicate definitions in `priv`.

> Should I submit a new fixed patch based on this, or would you like to
> review the V3 patchset again?

Please send a new incremental patch set with whatever fixes you think
are needed.

--/ZqY/ToQgNJ9K818
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsX6rQACgkQJNaLcl1U
h9BX1gf+Nwk79BbW10eG1c3aF5G2TJ2p74ALLaeb2+bgbE4bkGLa5cFdIzX6YqC5
o92hS/2vgqzjeQLW+vmsxSNjlmpSEUrjcAen+ATj0/R8JCaepDzdS/cZCr73RnOm
in77A0P5A0B+aGb5UwOHBirve1mrYlaqPRFcCDny0Q+Kis4XxdnK8yzSlC8R5Dua
awNS+mo6fozCF8psLFqBgr5pbVGyBb8OGtZKQlxUDJTpnLjz9eDpDwN0f1oSQ/P8
gwL6F5lRmRQM9nkZegAfGtO/02RgOx4i/MvFCtY3u7TkdPRfOMwIEaQf/l1a6HJC
I7Ak8UeKPIEabgJUzrFhEem943vpkQ==
=zyix
-----END PGP SIGNATURE-----

--/ZqY/ToQgNJ9K818--
