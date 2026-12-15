Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377219;
	b=UoG6HTp0uc9whyWfKPssJj7K6T4UXBmjEzPcuMOjPUvu/JrQCwWKsKaWHqWQv0+w4y+U
	 FFY6thIT7okxWdCnDHTYCi+mpIh0JTkWIWSqYo58e0f7ki8A3czZ8G3+cb2FernskOyNB
	 4LnRRvl8eLzKJuBNnhqNS1E4simMA+Scyx2kw3nOD1Od2Xt+fkc1vGOuojk6kZMzhx9bm
	 ASExA6KQLqcV4sNjb+zCry8ZRRdQ5dRV6TC9Rc1mIB8m3W3tNqeAFqKHSyrW2zqIATKDm
	 DcwZK3TXHnBjUvrxhxXhDOXs1EKeDEPhJyuqk+YjUyRSS9IBfLBwlV8KzV8TBTgTccw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377219;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=WbFxgl1pT4xY1qNoKmq+X3qXL4Kh9zU50hpaDrLGyUc=;
	b=FvORNxp+3HleBy3J1lsQuQI2Eb9b6gt9b1M6khZvhsq4dUjTve4O5nzWcH6C8nrz8/uz
	 NOrJZeaahsYbe782AlnNYHOlExsN4/pSOmmuU46L4LI3h/UhkqaE0WwQsyHyKDcyLbC82
	 BN3o9AQTPXtRcSEQUdkr2A/WRbq7DIyHf26+65LzHraxft3vQUUswvf6io1GADSiOPzTO
	 cL1jBe/AfmzUMgWkGMJUZ6DnILDDBOLz7Jrp5AzfAG1OoEg0ZkdKhH5xLsI1lqqyyCxha
	 EO+ALsADncTXun9ZLW5j6c1s6SaHt7dnZ643Gb9WqbaeYahvPF2Gf8M2Chl5KwFR8zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2xtY2Rw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF9E606A31D
	for <linux-spi@vger.kernel.org>; Tue, 15 Dec 2026 23:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2xtY2Rw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 342AD1F00936;
	Tue, 15 Dec 2026 23:26:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377219;
	bh=WbFxgl1pT4xY1qNoKmq+X3qXL4Kh9zU50hpaDrLGyUc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k2xtY2RwTufhbtP7kd4u0Y+NMasg1Aqd6ZyZe+ZsgdgciMy115f7jq0uvmjFGxlyw
	 pag0d9ZMW168vOdU98BqCpQR90U6f+uWnKTtYYKN1IqnjzbkCTu1Oq3ZLTIFQ4IuKa
	 CRNMjdIrn2pP6NKD840AFc6kyYXMOlq2W7qx43VX514EztG+syDSDATmOwSTHTeufZ
	 OyOpds303SQDlejJvp8I1u0OUBLhdHNj4t9JzhjhVbV5i+lttJ7lE8DLcratJmjOVK
	 HNa3nWJWxbCtUnPh89Wv4sHXvyUc5sbB0wEaXEUsl4jHUb7UmFq6AluVRwHY96MHpz
	 P9BYfqg8m+wow==
Date: Tue, 15 Dec 2026 23:26:55 +0000
From: Mark Brown <broonie@kernel.org>
To: Joseph CT Chan <jctchan@gmail.com>
Cc: linux-spi@vger.kernel.org, David Lechner <dlechner@baylibre.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Joseph CT Chan <josephctchan@google.com>
Subject: Re: [PATCH v3 0/5] spi: spi-mux: error handling and delay fixes
Message-ID: <a99a33e1-ed71-4877-8d1d-b61f99464104@sirena.org.uk>
References: <20261203235626.1437609-1-jctchan@gmail.com>
 <20261215221908.2186920-1-jctchan@gmail.com>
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
	protocol="application/pgp-signature"; boundary="evmRwHJJdYkOJhQv"
Content-Disposition: inline
In-Reply-To: <20261215221908.2186920-1-jctchan@gmail.com>
X-Cookie: Slow day.  Practice crawling.


--evmRwHJJdYkOJhQv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 10:19:08PM +0000, Joseph CT Chan wrote:
> Hi Mark,
>=20
> Gentle ping on this v3 spi-mux series in case it fell through the cracks:
> https://lore.kernel.org/r/20261203235626.1437609-1-jctchan@gmail.com

Please don't send content free pings and please allow a reasonable time
for review.  People get busy, go on holiday, attend conferences and so=20
on so unless there is some reason for urgency (like critical bug fixes)
please allow at least a couple of weeks for review.  If there have been
review comments then people may be waiting for those to be addressed.

Sending content free pings adds to the mail volume (if they are seen at
all) which is often the problem and since they can't be reviewed
directly if something has gone wrong you'll have to resend the patches
anyway, so sending again is generally a better approach though there are
some other maintainers who like them - if in doubt look at how patches
for the subsystem are normally handled.

--evmRwHJJdYkOJhQv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshzL4ACgkQJNaLcl1U
h9Bs7wf9EbKuSrRSMvpIuzwf3XT1KviWeSBoPlUIQ6kGFigNTZPcmVEBTupYJMj/
RPTjC5Xaxdbbg1w+vvmRHPjm/mlYmavvOXWQX1Lr8wKcXZ7Hndoh460zgWfCCxdd
s96+uBiuEOs5vMRZNM4NDHh71L5N+H9xjEFr5GO3zeI9kbCpeHmWzcqxcu4WyQc3
hNYNYmKLLq84nUCw3vRAnqOycFPOrKmS6Hbr0uGnU/DNYmYtpGFlTREosZTIQgsh
IDV6XPn4Zcfv/hudfcz9XLsFjFWqTMFxh9WEEZMZ+v9VZ4ILqFCo/PUFwY39QPHJ
yiXZ/PcnXwXrDmeHuJTUK8C1Ikmwsg==
=pF9H
-----END PGP SIGNATURE-----

--evmRwHJJdYkOJhQv--
