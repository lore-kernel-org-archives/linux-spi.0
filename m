Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010739;
	b=PA6s2LZzFyOqIVsbNaDtsS6kvjns523VJqpU59zdEKaeaZoQVzPHxxhNqynUinowMmJw
	 BJHxibJdHfzNF8ONEwGDPnxfkqqYfL84J0hbfq0HR/6lF2cETWbDBrxu3uTQ89dHLXEw2
	 vMVxpDVbeiLEP0Nrcbq1PnQcj0CGM8XjzBXSA2LdRq433cPnGiDyklL9Cb/bcrgGXTAFl
	 9ThupO/VhqRKWKDwalObNFXGR8OV/ervMVLNSDoF4btYvzQatKcJNvyBdVSXyUpvqb6Gx
	 OGNdUOFdt2JawM/ssQODlkyXK5mwag3b2HpcXZtRrTwKnW/skQNuFFwCwxFXlvNoHog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010739;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=g/Uwitbc4zjSolajAZ/O0Csg+4dqw7yrkLeBNcQcfLs=;
	b=yaL+DbNAbkaYQmEZ2LhXr0ExIu4o2cWyIvOk7VlijKgfGThf0z9pNG40wRYPMQAfWY3R
	 P7ffnmkD0w1VcUhcfOncacKnLTr/6hUXj1vXg36tR3JkFaVz6C1f8o2Vl95KS+1H4Expp
	 +4D9+yGwEovOjhZ99PsFo6uF1M12632lI4mzJ7f7p93AJhg7DAs79AFDvZUAYG2TXvoxH
	 A0yslKj7qZa1TQ4lMVrep71ftPfY0ZNdyVq7WP53/ojl0Iht7QP5N6ZlNLwkqVDq+v23J
	 STh/F/bj4PEajWReKfRnNZzlohFOdnBcpjby2+5zpxVQyOyfWdU4p9gVvN2qIZPWpPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8OVlxuZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43042606A31A;
	Fri, 11 Dec 2026 17:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8OVlxuZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C1831F01565;
	Fri, 11 Dec 2026 17:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010738;
	bh=g/Uwitbc4zjSolajAZ/O0Csg+4dqw7yrkLeBNcQcfLs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=W8OVlxuZ1jLcpxCL8mNz1simkscmh3kUJ6g4XYAjas9i1P26c1WUcP4sUK5Qwc9bi
	 WhuUYsnCGKPwdT1GIDSzj6JpFJAT21dUNH6Vu2ZwRaEXrTMoUz3ZgTLVcouBEq0GW5
	 ak9fQmhBKSzUM7QxJRzctTzONquQJZfSAynbJkDKo7WkQezictxy3YwLBuVJDmR3K7
	 txOCs2s9nQqHYE/HowBlUtBpMYRcqF6UblUctHIzTdaJdz5Om1IAcJVNnoHVkpmjrp
	 1YVJneh9/MjFfA7EIL59FdChNl2XaNwJcezjS8xDNMpLMp9hvEwBSa2frH/a3Irv2E
	 //pLjEILTPfnQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id CDE9635FC5B9;
	Fri, 11 Dec 2026 17:38:54 +0000 (GMT)
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] spi: pci1xxxx: initialize the controller before
 requesting the IRQ
From: Mark Brown <broonie@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-spi@vger.kernel.org, Mark Brown <broonie@kernel.org>, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261211093129.586601-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211093129.586601-1-yuanfuxie@stu.pku.edu.cn>
Date: Fri, 11 Dec 2026 17:38:50 +0000
Message-Id: <179701073003.1909172.3494633851570764271.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1039; i=broonie@kernel.org;
 h=from:subject:message-id; bh=TEGSAU1yrTP09ZnLUzxSl05KnBqtCIZXTj9ZB1NvywQ=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJlTLWqw/e2Fa3o6b/1o6un4+hM2Qmml7e6nDt5IPvR6
 zuC07maO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjAR132MDBe1++JdNjVvX/7h
 CNtd9sZ160w7rZWLDgbL9882yHyXP4/hv/tFBr606WxbVfm2pMu1MPM+at60RJTpgOvGpQ9XS92
 tZAQA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> pci1xxxx_spi_probe() calls devm_request_irq(pci1xxxx_spi_isr) while
> spi_host->can_dma is still NULL and spi_controller_set_devdata() has
> not run.  The handler calls p->spi_host->can_dma(...) unconditionally,
> so an interrupt that arrives in that window jumps through a NULL
> function pointer; if can_dma is set but the devdata is not,
> pci1xxxx_spi_can_dma() dereferences the zeroed controller devdata and
> p->parent is NULL.
> 
> The driver unmasks SPI_INTR in SPI_MST_EVENT_MASK_REG just before
> requesting the IRQ, so a pending event from firmware or a rebind is
> delivered immediately.
> 
> Move the spi_host setup and spi_controller_set_devdata() before the
> request_irq() calls.  devm_spi_register_controller() stays after the
> per-instance hardware setup so the controller is not published early.

This should really account for there being two instances, only one of
which might be enabled, and for the possibility that the two instances
share an interrupt.

-- 
Mark Brown <broonie@kernel.org>
