Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529572;
	b=Z+9+bt7fPjTlcO5Ts/mS/lT2TizeCs//FF4h/KErb4zccnyPUNV2bsWZJDFdcrtU8r6W
	 vE9RCi6OcbhagOYNH97ptDqWh5YA9aA2wLXxQ/yosXGfWh0qNEdqsq2KS0Nq6vVXujyRm
	 GNN6omd2jpPcNzzQoLBTtQS1C+iATU0lZHofKiEqudPKNxTIodqugsJvxV+4yn6t29woD
	 Ukz3AsxRK44Y1a9R43O6Opx3x98Eea3LS5yfvQKOcRfObChByN/ORWwvYUTw+nTb2R+L9
	 wgE6afqvFNjQUeB728HK8FW0+2lVglIVrIj2y9CPLvpD6HSL5bdEY9azdiQcTsM7eiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529572;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=sQyFv/39XDgwVYrrb84XBRd9YoBJXlKIclDAuXnEQWM=;
	b=jWL4jFi4YBAa33JyKvHhTo5tkuoewWVvZawzCh++jjlAC5B8UJ2Z9+dSWNXHxNPoBf/+
	 4iuZ7at/djqngMAuuI0GmTiUkMOkyFQz1l+uwOfjj+iQ35D6wGrv3CZwn9hG9yeh0i6Ku
	 FfuLIAfz6CQE3Okl511wpwtuX19gmEHyzokajUKixuKVanQF6zBJ3KmyCSelUawoyWb0c
	 kF6UN3HYx9ltUubML4+KCz+02f97+8T/K2EMdjlH7jzseTwiiITo8Pm7gMI5QqmicFRd2
	 td6m5libfEQHJI5P7dbLKSKQJ3Ny5dGeBirC1t4Yxig6q0ur3VV5gs/6i1CjyNKWGVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtdKzYmA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE84606A331
	for <linux-spi@vger.kernel.org>; Thu, 17 Dec 2026 17:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtdKzYmA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EEDB1F000DD;
	Thu, 17 Dec 2026 17:46:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529572;
	bh=sQyFv/39XDgwVYrrb84XBRd9YoBJXlKIclDAuXnEQWM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=mtdKzYmApa+7WniDJde/s7dXo/VbmIXbWEsrCx545WdJnMTX150a8YRsGPq9496ZX
	 Hl+k6Pk2lKCQPa3HcExjAHMERaXv2YMQ6dB+h/XWih0DI0rn3b3W+k8YmOWRV0/2Qd
	 blmNlWmMpE1SUCUoWgj8c3S9kxzmLNNoNrBkz5c2w1DhKbHjqv4Yja3In2VHkj4csi
	 KKYPbg2XyljDVNw6FIlw4ErdZJ+Yk9ms5fe0T31Bagd2IrWVvJXJJqUU4SVzvkf8pZ
	 x00j3l4YkbDVGYEQk+HCr+ZnITOeT9i4mHlzsS6ZjoHQWosETu0ktbPFbwExYpjfbv
	 Wd22DGSDGhrww==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id EF2A138969EF;
	Thu, 17 Dec 2026 17:46:07 +0000 (GMT)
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
Subject: Re: [PATCH v3 4/5] spi: spi-mux: pass child CS and word delays to
 the parent
From: Mark Brown <broonie@kernel.org>
To: Joseph CT Chan <jctchan@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org, 
 David Lechner <dlechner@baylibre.com>, Bart Van Assche <bvanassche@acm.org>, 
 Joseph CT Chan <josephctchan@google.com>
In-Reply-To: <20261203235626.1437609-5-jctchan@gmail.com>
References: <20261203235626.1437609-1-jctchan@gmail.com>
 <20261203235626.1437609-5-jctchan@gmail.com>
Date: Thu, 17 Dec 2026 17:46:04 +0000
Message-Id: <179752956493.285774.6929866094134129117.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1741; i=broonie@kernel.org;
 h=from:subject:message-id; bh=JVa4qai+UJQM1K41YvsaGhbcUfZ6JkK72Plx076tdis=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJV5O+t3/XmQqTFmfs3rob+uSD969wSfZeDU9Rd5/770
 +n/fmlHY0cpC4MYF4OsmCJLXBb3y/qS12v4Di5sg5nDygQyhIGLUwAmsuc5I8Ptc/qnvSr6/NTn
 RF4L+ac4UfXPpwslOffjfp9PSkg1fLCckWGVkkeBl/8Su6vZ9WXzNiU8mdF+UmG7ma8wU2XSwYQ
 vPxgA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> spi_mux_select() copies only max_speed_hz, mode and bits_per_word from
> the child to the spi-mux device on the parent controller. The child's
> cs_setup, cs_hold, cs_inactive and word_delay are never passed on, so
> the parent controller uses the spi-mux device's own delays (usually
> zero) for every child. A child that needs a CS setup time or a delay
> between words, for example from spi-cs-setup-delay-ns in its device
> tree node, does not get it when it sits behind a mux.

> +static void spi_mux_merge_cs_delay(struct spi_mux_priv *priv,
> +				   struct spi_delay *dst,
> +				   struct spi_delay *mux,
> +				   struct spi_delay *child)

> +	mux_ns = spi_delay_to_ns(mux, NULL);
> +	child_ns = spi_delay_to_ns(child, NULL);

This forces conversion of everything into nanoseconds even if the two
delays are in the same units which could get fun for smaller values.
If we have disjoint units we're going to have to do some conversion, but
we should try a same units comparison first.

> @@ -65,6 +116,14 @@ static int spi_mux_select(struct spi_device *spi)
>  	priv->spi->max_speed_hz = spi->max_speed_hz;
>  	priv->spi->mode = spi->mode;
>  	priv->spi->bits_per_word = spi->bits_per_word;
> +	spi_mux_merge_cs_delay(priv, &priv->spi->cs_setup, &priv->mux_cs_setup,
> +			       &spi->cs_setup);
> +	spi_mux_merge_cs_delay(priv, &priv->spi->cs_hold, &priv->mux_cs_hold,
> +			       &spi->cs_hold);
> +	spi_mux_merge_cs_delay(priv, &priv->spi->cs_inactive,
> +			       &priv->mux_cs_inactive, &spi->cs_inactive);
> +	priv->spi->word_delay = spi->word_delay.value ? spi->word_delay :
> +							 priv->mux_word_delay;

Why is this not taking the maximum?

-- 
Mark Brown <broonie@kernel.org>
