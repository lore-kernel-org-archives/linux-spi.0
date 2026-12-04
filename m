Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796412171;
	b=Cb9TCx92WqmbbVHxPTPk/H15Y7RrBnt5TR/wS0BukAOKNhWSnF3k/FnJnCVr9h5VqGgm
	 PqEXGGSgMbqVK7+7LawiGr2ZCmG95vqqtVW11UoRAeyzJU9mSUMxzu2DUpSFF3IhPKsbM
	 MgoxGEyrpDraXg54Vpk0ObS/bZtRzq+tGcjq63GL/zeJnUuVo5vl03MTtVRRDfj3nPLwo
	 /PWN/4i0hwZFegyvjt+nYVTHL9FMwqt77Ipy5p5wkqFansHb/sBlTSf3Q3nfymJbD3ICa
	 3DiMoZY7cyMdqUDsYPvCrpjOCPkDAOf88gvFor7GOrC0ID2zeirbPOeYu51y/2dF6pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412171;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=XqYwz0hW3uKWEsNiMDW6mTuO8OwnTihkBrtZmbfD4wc=;
	b=S6dkEZw1LS4g9QcdUB3Jhb11mgLe28YJluPXB4GLM2PtXLwrGBWjCeTb1U+feddtHgil
	 VBi36tU2UKVKM4B8AIe0umLm2ALSHMOqaBQViVw3Cm5xVZRAOAr0S9cJSofDEkJlpEPZY
	 9d7nfpQPgozxUchco8Yim7wywoI7xstHt7YJT4eFwyJfCnhyKsIxaGT2mHVlvB0oG/PAT
	 /iXmc9itubY0Ykp6gGjNR61pvGZbhyRBktUOG9iq2hstvgGRwSYzIzH4JZWqad/+22+ql
	 x5ocCpvR7RNas5l6a5GTDMNjIwPxFKf18hMC96qMHzpOqqq+ttcwMUXCdIxZUtE8ClQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjhS2WEG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C43606A322;
	Fri,  4 Dec 2026 19:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjhS2WEG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29C591F00936;
	Fri,  4 Dec 2026 19:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796412171;
	bh=XqYwz0hW3uKWEsNiMDW6mTuO8OwnTihkBrtZmbfD4wc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UjhS2WEGX+ixz1zNZLjxpMWpAHxDGL6zX269odQiRcvOcs3cyrpM3EHIlDPRln2WT
	 U8Rfm2inRVQ0mpdpXa8/o0Lq5oHtF0bot3ZcUPwRlzITQ9gRkAcHlQTmGnQHklGu9D
	 t4xlMo8SuVc/0y47AQJvy6mPYNcsHoSp+lOh1HWshZblGboHOzueKx1pku6/e116I/
	 xJS6SmdYd1jGeREuCU2hyn1YVpvSHqC/wJ4nyeIE5VP7K7g4LL16R/Kz/ekJqCoX+i
	 Rzkj6fDl277SqtVmY7kkbi/TOfnU+3FlQz+jkB6VC/84Q1ERCwXkKuKVZkTi7tuMb6
	 eZkcCg/6tqucQ==
Date: Fri, 4 Dec 2026 19:22:47 +0000
From: Mark Brown <broonie@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Shuai Liu <847807867@qq.com>, linux-spi@vger.kernel.org,
	rust-for-linux@vger.kernel.org, ojeda@kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 0/3] rust: spi: add SPI driver abstractions
Message-ID: <cbc077b8-ed22-4a17-8881-5c0cac2790ef@sirena.org.uk>
References: <tencent_5FBF490F375F4C66A2C8DD421A8E8542FE05@qq.com>
 <50ec630e-68c1-401d-b0a7-565c0c313ffc@sirena.org.uk>
 <481c3eb1-ae17-46c1-a853-615d7ddc4a12@kernel.org>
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
	protocol="application/pgp-signature"; boundary="B7NPM0pDkfgBLZh2"
Content-Disposition: inline
In-Reply-To: <481c3eb1-ae17-46c1-a853-615d7ddc4a12@kernel.org>
X-Cookie: Function reject.


--B7NPM0pDkfgBLZh2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 04, 2026 at 08:09:33PM +0100, Danilo Krummrich wrote:
> On 12/4/26 8:07 PM, Mark Brown wrote:
> > On Sat, Nov 14, 2026 at 09:05:04AM +0800, Shuai Liu wrote:
> >> Add the Rust abstractions for the SPI driver subsystem, allowing SPI
> >> drivers to be written in Rust.

> > Are there any thoughts on this from the Rust side?

> If you give me a few days I will have a look from the driver core side of things.

Thanks.

--B7NPM0pDkfgBLZh2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsTEwYACgkQJNaLcl1U
h9CbWgf/UcNL0Ov3lSylFIsyRS7dLDBBAlVqoo7vpU7giFGMLzzhvzt9JCdHSow1
Dbx+rqqflfGQWjcYILcyASUgsWFtNMhcOGCXsdY3In0YnfMWqKeOnU7T4qN3HHIt
VklAT1ndagfG2pWrUbHi14dqPV0yoQlVzLWvsABpIZwGMMfUIw4gwxMjYcYgi7Lv
DpaRL4PirWm2Vla2JRfQmgiAyGHgwZOAGPpWiL9KuTaMgBhLviUC3T1X5LAojbZ6
WQ6CgUtqoxeRf5yJv4sQZHjsQMA5fecXVR3OiX+fbf5lYaTJXInr2r+/wz44pu/o
Ud6VtNius9xOmwR4lClDNd8sIosp+A==
=32EE
-----END PGP SIGNATURE-----

--B7NPM0pDkfgBLZh2--
