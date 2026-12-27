Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414135;
	b=BpowZTOKWynKSg6MoN+TZZ4I1QD9vmi5xXVFSbcElPEafZk7iFUcAWH0vvxW+8RZeNRE
	 vjfvB6SH3ZoOybhEtEvh7+6sZmQQjHN93ovJCVL4ZiSirbiqyV00+g583R0rjazq5f7th
	 Hnmluj9Z80dWaSB0ht6ELYsQx5jOTsL4lyx+IV3YbHonzlfpKqazEGjlQ1N9kYeZklFx5
	 7HTVJVh7nrLDu1HskOMtzLc7hWZpXwwt7MwH3TvnipACRRXeQirtrGKyFKyJwYXCB0wIK
	 UbePHpa7JtskTGQU/M0zTffglYrILf1M2ZMuda8Rimfbb0hdN64Ed6RTeakjCJHh9NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
	b=a8CiUGKkJ45YXmsJE0/w2i+/NEbM+tuFMnAv+/xWJ3pSzUyP4fAt6WaFaZMnoAEZSdFU
	 QA2tXEEmaRQk8kwdYmQP4GvZzJ1VsIkrs2MiIwse5/+YDXykQyn2UzneE3b6O+PQtYY1S
	 7hn/1kRMI7XDv+u2GoEEz7qoGyNBrDjHhMba+jJmUaM8P/4c7EVbeS9qfTaJe7lZFfkFO
	 LnKu5FEf6iTe5tmfqs8P9IjdVaDLwVm5pb12IKGLt2YRi6Bit360sbW4WetwGBpbDzqwB
	 fZoTVo526XulxMGdwRSgDJAP+TrN39Loej+hGXYLybixn/3SInj/TiNKeOX4cIuMBsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iv0fnDO6;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4310E606A333
	for <linux-spi@vger.kernel.org>; Sun, 27 Dec 2026 23:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4310E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iv0fnDO6
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so40131275e9.2
        for <linux-spi@vger.kernel.org>; Sun, 27 Dec 2026 15:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798414132; x=1799018932; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
        b=iv0fnDO6nWqlzxf2nJT72xJ8AENP99dVNVb7kDZO4CzcF8SgUXEKO9IgfH0U98BeJE
         Lq2Gy4eQ0GTHF2T+Ih2sPRUlKniES6i4QzeXeca3P3v5hgSpXc/6pk1nEF+iDzfo2WPX
         hl0jBalN75q6WeVWG+G7ViDOj69v6tEQVYgR7csMnNYQFWG9MwqNrmmPSCxsYsvxrVVm
         NyVSHHGbJG/KxccMdiQ/EXIsBEQhcvMvRR3XEXRYxgT7eZerYbi1++h/yAja992llljV
         /o0+qm6NLwJbYsyLaKLEO8Vw+X2Z6OScfezx4RbA/6yJgRRZB6lqZvGhfbYPkEf3oROP
         BXEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414132; x=1799018932;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
        b=LVZYz4CL2BJmZ3xu5mfiFCQvIwonyNp9mhjPIPRxCfg2T7YLi4F5Ut7II/ZaCzzRWa
         tFkQag3HhDyal7Qbd/7ocqFDL6NqIrZkAUM7G000S3K3Bf20KauSON4U5Fn2tjVAJWNh
         rjhnh3wKz1vjua0DwMqm8H2LAGcwFvG4mV1ElbN3SEFlaop/WHTvO7sYm0WjvkAn+axq
         bKtm/3bDs3u641F7p7CW3z/B9NQPkANqLladLyP/kXwXVLpxSahyeKyG9I46L48wNSQh
         vPhOOsZlAcVHIXyYd+kMUL/mbKPBpMqgAYabF0IVAil+JH2/AhDxbTipixKd3p2y1mI3
         x+OQ==
X-Forwarded-Encrypted: i=1; AL+hErEr5sp8AFm4pCtsF21Ioft+ChJXO0wRUhMdjSq/3GOtheGPrvmuGiP+Ui9Flq1mhFSh6w5GHTIcO8E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf1S/RPKbw5a6vaD5wVa9DYgFYOZiDb71gphbjXLhc080zVGZc
	qaHvQrE3F28bghvGDypAIskTLRwBp336AAtwROf3n0K9OCDW3Uly26qV8benO0u83YQ=
X-Gm-Gg: AZFdTZd1U46xC0Vy4Nu1+9Bk4Rsd9PA2prGFlXP0GW95nY10cFosaRLWwSwIOncbfTo
	34j4ULotH8M9gOUOagsnhKap82IgQQy6UZY47lZfsk2bcha1lsVpalFfnKyqOUeNtU3GA/RllLX
	ITJS3ni72wXlsoY+G2YFqjfNd2zlGPWmdlLQs4qpVUYT0AjKsLD9FtJPPit74qshAP+q1xvM6le
	NoM/yJaWAvQ1ecMfYbFUZhvgoNO180SztqOiDERkyNleZD0bT4UyUBBSFXX4FJ7ibdYaHoLvQWE
	Yq2WY2G0sySVhTNep5JUIB2LwcyHdZXAtnIX82Z+WdOSWIZ0hLcFTNyDmWsdaOt36Qcj3qExDok
	GpEqmilAe0INjtM/Mf245ox1I4zNwfUmtkYgm0kYXp2YqYNFC1OmEDx9r74V9sIodcoXPPOTN2T
	cH488ps+pMePTCeD1p+dhr2GomPQgpXFEBu5hY6L8OD3/k68d/4D6kQqWlcCLTsILj3pCBRvrSd
	bZAnOhTF1D2Elm4b1WqdTofSEVyV0b/SQB6NQgr+9HEGfax5cDxj2GJBcxybweI2tIp4YautsH3
	sCdTwympULewead3r8MZT/wDXgtjbk0ZcX8Ig14EQvF3MIG0eyVt6A4j
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr321719065e9.17.1798414132459;
        Sun, 27 Dec 2026 15:28:52 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm679831845e9.7.2026.12.27.15.28.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:28:51 -0800 (PST)
Date: Mon, 28 Dec 2026 00:28:48 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org, brgl@kernel.org, 
	vishal.l.verma@intel.com, dave.jiang@intel.com, alison.schofield@intel.com, 
	iweiny@kernel.org, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
	xuanzhuo@linux.alibaba.com, jgross@suse.com, sstabellini@kernel.org, 
	oleksandr_tyshchenko@epam.com, baohua@kernel.org, xiaqinxin@huawei.com, 
	m.szyprowski@samsung.com, robin.murphy@arm.com, driver-core@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org, 
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, xen-devel@lists.xenproject.org, 
	iommu@lists.linux.dev
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
Message-ID: <azGentFhSLAJfC2u@monoceros>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>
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
	protocol="application/pgp-signature"; boundary="j26xmhfaemxtynzb"
Content-Disposition: inline
In-Reply-To: <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>


--j26xmhfaemxtynzb
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
MIME-Version: 1.0

Hello Danilo,

On Sun, Dec 27, 2026 at 11:26:24PM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 12:15 AM CET, Danilo Krummrich wrote:
> >   driver core: fix allow_driver_override in the workaround comment
> >   docs: driver-model: document driver_override restrictions
> >   nvdimm: ramdax: Allow untainted use of driver_override
> >   gpio: aggregator: Allow untainted use of driver_override
> >   bus: simple-pm-bus: Allow untainted use of driver_override
> >   vdpa: Allow untainted use of driver_override
> >   xen/pciback: Allow untainted use of driver_override
> >   dma-mapping: benchmark: Allow untainted use of driver_override
> >   driver core: Add device_driver_override_excludes()
> >   spi: Fix driver matching for devices created via new_device
>=20
> I'd like to include this in a -fixes PR to Linus before -rc1, please let =
me know
> if there are any concerns.

I didn't review the individual drivers in detail, but on a quick glance
they all seem reasonable. I wonder how you found those.

Acked-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Thanks for cleaning up behind me
Uwe

--j26xmhfaemxtynzb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsxnywACgkQj4D7WH0S
/k4f1ggAoC9dnuiuePZB2XhwQBFNFsKm/FaQX7PZkLSunESW9i2PY9o4wKRg0CPS
nv374b3YqjFUiUyfm2G6BGi+C7z7cYwBg+/LrEIE1LS4xPUx3zeXA1Xq81X54zr+
nvcL4VWl4RickU9PF1RtCbPfKnNSElJBVw/PM2wYZ6rwQyoDhG0Lv27LtFbWDV3e
kBe/80426VymlyLkYPY7VpCY1blBeDfUxAgPMk5eN9f6L/WCRBjR+wRVvsJraYeG
ls2sS9Oic2BVgylzcuoTMYp5bItLKARYAN8+2ZTF9HnNTUyNTF7rYiqrB6bcSG6x
8gq3PmT8eacfRWSbFDWRbMh9MK2g8w==
=GZ3Q
-----END PGP SIGNATURE-----

--j26xmhfaemxtynzb--
