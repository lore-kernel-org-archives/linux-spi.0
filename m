Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529572;
	b=NOH7mK4QSFayeoj3LoAdPuBiA9wjso8o8SJQ2BAYPS6syrlvLyBj4G5KFTHQXKJvDqIF
	 80ciWlPIMZzY+HkiYhsQlbYLQZ43SAhfeqr7eJhR5t28VGGGmrBmFj6bUkqf1p4UECPSn
	 zcZWbUQgbFwJxXPg0dceduKsPvAQAn4TkymNI3ryK2CeiY0Upse9lr8WmCfkzKmXZzBo8
	 1Uaoaoeqsr4Kx6y1i9IKolssyOoPg7rEh5+yjMnjXQnuSqN5kAerubMnHe/WxBgpa3dwc
	 WrzblTTCNtamCRQ1vElo3OrT6Yl35vvf7Dc9oDp0yUM/ozvSFNKpv9FcunLzHC2CuBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529572;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hXgl3kpFZA9HEWdNiu+fjQTS5tEjpeVyeOiccPtCPNI=;
	b=ig1ijMpFgufiJ3gccsaUETK/AfaflemJJH8FX/HzoRd9i3Ac3HXude7fhEZOGtF/sj4v
	 7k/wzxAsd9NAffmgELrLoxY99qhO/M3MIX9WAEfH+kvkcAIS2Gri1GBEm7TJeJt25Rpy4
	 qTUO1BScH5ImKdg1iYvcn/R6ID/rwF6sErbJrGI9gS5wrotEq8uTo7iou7ZccEE9DVPif
	 hk7QRB8n+mKPkPol4KgCQwFBLQcwbaB6G2/siP6P0ODgYQgCcmYG3SdGahoRYlSexkni5
	 uVc2fKt+ZSsj/9QdNN+vRxCcFa0uVKLwnMk9oJoI5sSAw4OX6T7qj0tjsHf9P2GSwZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7lj8DAp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267A9606A32C;
	Thu, 17 Dec 2026 17:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7lj8DAp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B69DA1F000DB;
	Thu, 17 Dec 2026 17:46:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529572;
	bh=hXgl3kpFZA9HEWdNiu+fjQTS5tEjpeVyeOiccPtCPNI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=i7lj8DApWCC6ROLdAxMoXqZGJkBjJW9m/yqLIBAumx+Te1af1yPXUjW6icJokC7T4
	 YQ6/yGfQLxkfbHbCnAFpXtmbbD2qwDnzlR3hha3K1VRGaZA0e+JB6TCFBODU+qEWPJ
	 3veRkifd97PhOAVZ85YD3AtOdCmViO/4xOMwlmp/SOcni+TbLXMzavmEmtH8/K/UN+
	 Hlpf4vKYl1VHoVRbPOEtZblgw0VVOpPlytThETg7SQ0wThBKSd9haG2hCEyC6omQBk
	 saWu/k9KeA7q6UGLG+ORXs7S+dVlJgte3V6ub2NAq28G3jh2smaTcxl23qsFJEUVCw
	 GQye/bqbcq+Ng==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 7C65638969EE;
	Thu, 17 Dec 2026 17:46:06 +0000 (GMT)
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
Subject: Re: [PATCH v3 2/5] spi: spi-mux: re-apply settings after child
 calls spi_setup()
From: Mark Brown <broonie@kernel.org>
To: Joseph CT Chan <jctchan@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org, 
 David Lechner <dlechner@baylibre.com>, Bart Van Assche <bvanassche@acm.org>, 
 Joseph CT Chan <josephctchan@google.com>, stable@vger.kernel.org
In-Reply-To: <20261203235626.1437609-3-jctchan@gmail.com>
References: <20261203235626.1437609-1-jctchan@gmail.com>
 <20261203235626.1437609-3-jctchan@gmail.com>
Date: Thu, 17 Dec 2026 17:46:04 +0000
Message-Id: <179752956493.285774.11571840792561777409.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1579; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ON0/DXoRgP2MwrTclCjSeAbKM7fP9XUWJBW27i/k3UY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJV5O9t25udE2/KVdYxf/FO/Zkl/68vFnBjDuiV7V8Ww
 bxb4oVXRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACayi5GRYZFmoHt9zTb7mcwH
 b0hnBJie4Vu4wOtcVKbUvE1Cj1gPmTEyLDy8oHGvXFiK5dUapv9ZGm4sSZ/LNta1T3VNf+ZYUzm
 FEwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> spi_mux_select() copies a child's max_speed_hz, mode and bits_per_word
> into the spi-mux device and sets up the parent controller only when
> the mux switches to a different child (current_cs differs). If the
> child that is already selected changes its settings and calls
> spi_setup(), spi_mux_setup() only calls spi_setup() on the spi-mux
> device with its old settings, and current_cs still matches. The next
> transfers of that child then run with the old speed and mode.

> @@ -86,7 +86,13 @@ static int spi_mux_setup(struct spi_device *spi)
>  	 * can be called multiple times, won't do a valid setup now but we will
>  	 * change the settings when we do a transfer (necessary because we
>  	 * can't predict from which device it will be anyway)
> +	 *
> +	 * The child may have changed its settings, so make the next transfer
> +	 * copy them again even if this child is the current one. This runs
> +	 * under our io_mutex, so no message is being forwarded right now.
>  	 */
> +	priv->current_cs = SPI_MUX_NO_CS;

This causes the parent to redo spi_setup() the next time it does a
transfer with the same child, which will result in the chip select being
deasserted.  A client like mmc_spi that leaves chip select asserted
between messages would be disrupted by this, we can detect such clients
because they need to hold bus_lock.

> +
>  	return spi_setup(priv->spi);

This is the previous setings so we won't validate new settings.
Practically speaking we shouldn't hit that in practice though.

-- 
Mark Brown <broonie@kernel.org>
