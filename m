Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903500;
	b=lc8mAyfZbuNnt5ZAFda2BIxxo77CwnTciXVHj+79AueFvSQTMHR3ZcuVWTSnRRaHGRP4
	 GJ65ogCIMCs7g+PGICnzLXvehCVQNjEG/zBiI62Kw/Ooizi4itTyt6fuMHYZ5uV27x31G
	 4paO2MtZyJ8KKmBP4erfUX2KG/UDtay937Dazs/cONUDxRnfgFRj2SUzV2JRLsFp+7v71
	 YV+RGbCoqI2ySI4IM0O+wavGEwVz3AYnoCdSRISRYgBVOd0wiG10zqcfC1VOKnv8XTtsy
	 IzgnTxhD4K8LdXbkGyCFt8UhWVkz01p/7cyCbfRdfssUIJ/YHm7AdaH5a2BRpz2DgTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903500;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=Wdcn55dCSTUTpVkHrSqevNM4tAv2uaNSClMUV5QbrkQ=;
	b=Pjqh1Ud9gGs0G0645U0cU3lBVTyoMwYjb55TU+dkUq0M0ipjxQxHDmyPaN0i54+oHTZi
	 qJYgDjdqPvjwLaNxEG5uVutnURIiaeK5486hxWJfpqxKCcrYe4J7Tp7utb7cz5P5SutkQ
	 /dI70Dh7toJP1Rx7VGEib6ph/6PWssxyjQBzn0T0A07L8qcfsxKYxpKtDSzVHmVuq89Ae
	 x60dHOGT0dNQjbDvtOB9Lq7s3Jwrfd4zj0P3rx011YiIVtP69E4Yw68qsZZYW3iDD2+sN
	 kvdNaVsE4lmSuvhxu4TulUch4McQctlfmu/u7cRJieFBXilxVv3peLbQqRdVcubRzCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMpUZoGO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B39606A31A;
	Thu, 10 Dec 2026 11:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMpUZoGO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9211C1F0092B;
	Thu, 10 Dec 2026 11:51:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903499;
	bh=Wdcn55dCSTUTpVkHrSqevNM4tAv2uaNSClMUV5QbrkQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aMpUZoGOT44RQ7P/3L/btAZr0yIa4w+Q/E9+DjrP/GY78r6MgKayTj8mgSswA2SE8
	 /1IpIxGRopbxZCu1RldaKQ5xMa+onjWwKyiIIVO+gy9scwGYHj7nYPv3VTDsvYY5iM
	 ba5DY7vjJ+ywKoa0fW3o51KEksZ9buzsypsaINEz1jQYPPD2jPrEX/ydNzKgwfrZF9
	 iK1Lb8snTTQYEI9bqXfcpEI5cgZnee82ixSb5/KQ5PIpj9xW7sJ+kyASrRRJ8OJv2Q
	 YVHdwZuT6WEp3FLrHhzi2OHxTf/Eb4hgn1PJM/HgDjpolfLkOI77Ga0ci1aD/gJ0xc
	 vju5VvB4685RA==
Date: Thu, 10 Dec 2026 11:51:36 +0000
From: Mark Brown <broonie@kernel.org>
To: Debjit Ghosh <dghosh@juniper.net>
Cc: "robh@kernel.org" <robh@kernel.org>,
	"saravanak@kernel.org" <saravanak@kernel.org>,
	"linux-spi@vger.kernel.org" <linux-spi@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>
Subject: Re: [PATCH v2] spi: serialize OF notifier device removal with
 controller removal
Message-ID: <bce53a03-b686-4fc7-a1fb-2943a2677051@sirena.org.uk>
References: <20261129205008.25212-1-dghosh@juniper.net>
 <4228AF25-46A6-45D1-A8D7-C8E6769C3636@juniper.net>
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
	protocol="application/pgp-signature"; boundary="RI1jMD9pcNfW7536"
Content-Disposition: inline
In-Reply-To: <4228AF25-46A6-45D1-A8D7-C8E6769C3636@juniper.net>
X-Cookie: You are as I am with You.


--RI1jMD9pcNfW7536
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 09:07:58AM +0000, Debjit Ghosh wrote:
> Hi Mark,=20
>=20
> friendly ping on this v2 patch - please let me know if any additional cha=
nges are needed.=20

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

Please fix your mail client to word wrap within paragraphs at something
substantially less than 80 columns.  Doing this makes your messages much
easier to read and reply to.

Please don't top post, reply in line with needed context.  This allows
readers to readily follow the flow of conversation and understand what
you are talking about and also helps ensure that everything in the
discussion is being addressed.

--RI1jMD9pcNfW7536
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsakkcACgkQJNaLcl1U
h9Ceegf+NTUnspvvCSzcpJBWaLcCL/8OeLvbXm6ttwEg3eNj7TlBNGHXGPCRu2Jz
UwwRORMErvaoeHINNihUN/1rkAgxA4AaBkec9ftEUiBkfzRL/Dei9Qy7GWuRO4xk
q7/ewb89LEQTrGsPNaKr26mpPOzjiMcqwakg3wTBTwXbox6D0sQELNK8tOIFrudu
R4D4W6a0VjJC4+IbmrI9mI5TZ2cIfaGpSJkx0+eaZTqdoZaMM6KLqmGJiAGi5mJB
wqpN4q+k70D2ouCID1L9uRu6Gf9lX0jcrQYfiWVpjX4iWp5NnlP+AUxQH2WcMT7o
KG8fI2HhmCuw7NRi9pd//1XYfKj92w==
=5+/N
-----END PGP SIGNATURE-----

--RI1jMD9pcNfW7536--
