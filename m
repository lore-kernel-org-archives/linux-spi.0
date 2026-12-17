Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529571;
	b=FZRsTfTzsBj8dhDVIDATVW0FAhvzLe/RaW7SxEi1oTNUDoe5D+PYDv5ao8VXRmCf/3gh
	 YSZouLPNgHF4/MHnUFJed9WMFJlkkMVtYfguwdZTh/h0EOK1rw/sVrRLVTBWirirCrMbh
	 HnVs8WMqlMsbCDY+wL8PCSxQ1Gt29FHNEHyc6FOgWuefqlZAle1K9m0apQH3hhGNDQ8OO
	 4vqv+vtNmYt/nEnX8fOBB8514R2e+MUVKjKBwq7SOsadJ7El0UoKfcS9XeKaAvq8F2s+9
	 Gao0fAoL0N93NwzzUb9djsZi0l/kzHAlg8HWU0M5Y5l8CyYkym8D/6/zrgyFH/oAD5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529571;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wX6gaWR9rth+5h4z/966bXlzb/nutNSU3FbrIhBCSeY=;
	b=ijuDhFZP+QmTwLUp4nDxaee25DCG2gUbK8v6L1PzCIW8j7yZq+Q8p8LlhG6K5oU9+ROP
	 IwtNu+AY9PqAI1DsADB6Ha54YHrrFaZ8e0GZ64MagysjQ7KUE6++zt9RGjxNdJoJPknmb
	 RjcjmU78oXdnFK32rBuaG+3+3ngMwN1gWPcECMDXqSjYoB0kZlQc0+uRvkf7c7SBStljG
	 7VEy6J7LZkuIAy0kkCiSmCmnzsMMXp22OY/32zhzySOH+8Vhwe6h11+oiFV6kTzUZNZAc
	 DpvetaG/mvaI6dbMkMtuRsUDBwI6raekwo2MFMTPUhsPjG+b1fmUrRzGK8x0DckL+iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGUjXKmo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18C4606A31D
	for <linux-spi@vger.kernel.org>; Thu, 17 Dec 2026 17:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGUjXKmo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EE961F000DA;
	Thu, 17 Dec 2026 17:46:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529571;
	bh=wX6gaWR9rth+5h4z/966bXlzb/nutNSU3FbrIhBCSeY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=OGUjXKmogl05oFEdfL7iptzcP2qzX7koxZj2qWZhFS7A4kmMDPyYfLmohoJErF/hj
	 Ghooj1qaHhLsvcj0m+Ag2IlW7Zf1Od2NOBm6agUNs3AAlpIKFFosj9i/gmttES27Y+
	 Z0NeYDTiYkf4UxmtgDsQh2Kp4YQqEAuPs8Cr03XfEh64eJGDQDrFnlFJfizawhAOUU
	 yvJPywuhANh1u5yfYBo9nvlSN5fEif0IbhAqjcvPyGtuwvFhXLMHrI6xZmpspxIb+Q
	 qVfWi+2+FxiO1PqA3Vu4LvfCAqYDUJOgUrp7m3CTWuaz+MIPPnt3p0E2SykcuayI4C
	 yA/GO2BaZ4CBQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 1CB8E38969F0;
	Thu, 17 Dec 2026 17:46:08 +0000 (GMT)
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
Subject: Re: [PATCH v3 5/5] spi: spi-mux: add KUnit tests for forwarding
 errors and settings
From: Mark Brown <broonie@kernel.org>
To: Joseph CT Chan <jctchan@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org, 
 David Lechner <dlechner@baylibre.com>, Bart Van Assche <bvanassche@acm.org>, 
 Joseph CT Chan <josephctchan@google.com>
In-Reply-To: <20261203235626.1437609-6-jctchan@gmail.com>
References: <20261203235626.1437609-1-jctchan@gmail.com>
 <20261203235626.1437609-6-jctchan@gmail.com>
Date: Thu, 17 Dec 2026 17:46:04 +0000
Message-Id: <179752956493.285774.4964763079112685438.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1690; i=broonie@kernel.org;
 h=from:subject:message-id; bh=8boFOleVKJRw6+a0fc0gOAQbWMeLM2QN7lEWc9R38rU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJV5O9lGd142rxxH8dWnTm3+BVXGcm9un91CkOzxjzhl
 18mly+c11HKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJeM5nZDgrsC/JOs17rbko
 t/TNnsMJS/Y/fPy0oiCyONkvdO/Mqw2MDLtdFtbfcZ+S68vm+0eVr2G19ZUHe07wX6tt9F/PwHh
 jGgsA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Add a KUnit test suite (spi_mux) with a Device Tree overlay that
> instantiates a fake mux controller, a fake parent SPI controller, the
> real spi-mux driver, and two child SPI devices.

> +	ctlr->bus_num = -1;
> +	ctlr->mode_bits = SPI_CPOL | SPI_CPHA | SPI_CS_HIGH | SPI_CS_WORD;
> +	ctlr->bits_per_word_mask = SPI_BPW_MASK(8) | SPI_BPW_MASK(16);
> +	ctlr->max_transfer_size = spi_mux_test_parent_max_transfer_size;
> +	ctlr->setup = spi_mux_test_parent_setup;
> +	ctlr->set_cs = spi_mux_test_parent_set_cs;
> +	ctlr->transfer_one = spi_mux_parent_xfer;
> +	ctlr->optimize_message = spi_mux_test_parent_opt;
> +	ctlr->unoptimize_message = spi_mux_test_parent_unopt;
> +	g_mux_ctx->parent = ctlr;
> +	return devm_spi_register_controller(&pdev->dev, ctlr);

If the registration fails the global (which for some reason has
hungarian notation in the name...) is left assigned...

> +static int spi_mux_test_init(struct kunit *test)
> +{
> +	struct spi_mux_test_ctx *ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);

> +	KUNIT_ASSERT_EQ(test, 0, kunit_platform_driver_register(test, &spi_mux_test_driver));
> +	KUNIT_ASSERT_EQ(test, 0, of_overlay_apply_kunit(test, kunit_spi_mux));

This will get confused if probe ends up async somehow.  Not sure if
there's a good way of dealing with that though, perhaps whoever turns
that on should deal with it.

> +static void spi_mux_error_test(struct kunit *test)
> +{

> +	if (ret == -ETIMEDOUT) {
> +		kthread_flush_worker(ctx->child[child]->controller->kworker);
> +		kthread_flush_worker(ctx->parent->kworker);

If we time out will the flushes actaully complete?

-- 
Mark Brown <broonie@kernel.org>
