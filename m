Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274350;
	b=OQXfYJrKPwB8xTxi2D9nmMLO+pEzgHePk1Zs4ukVYEB51zqzTzVmNVgqR/JVF5zp/pcR
	 6Qjd8kN4mXT6tmlV41czHKUhhNwW5m9z2o+hYgAGXFHEgquhkpL1kh7zroK5mNrwLflY2
	 osMOvXnM4aEWst0AT6RqbWFCf6ecrXr7Ma0DeJNQE4TqW7qwVXYZ6SN3g6vk2dvlHKyMw
	 n6/yajvNb3RjrbJHNLmapGhlR4+9B6RA2BBTjfdz4Jm5htGJjPpOFm5AfS2YvZVmk4+O7
	 /tDp6bTBKSfV/7GF2DwgKUfaXt5c+GnoxhW4dNS/oehw2clkFxLesaYtXMpqSh9ZRzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274350;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kZ1s/F0jJYrajbNN2lInKj5l2T6oWDJ1QJ9fyFeXZXw=;
	b=LX+b1XIzyCTTkfyhrHh5KkMZcjb1BFPXCkmPcTj8ILad2uFHv40It9li91OuxTNe86Ur
	 fPFFxHK9rO82H35XN8AESgJMl1H3lBoA5JpxoIUF02OeZeMzfiAzp9ynD34H3mYkE+SqE
	 crZhIc4oGw2XKVP/nog5LaLeIzT6cgR0AkcwyDgXrtvNddDG+VP1LXd1eUMETqJ3vYY5m
	 EiE4JmvsCVnHhBt3cFi6aUHh9WVzf9bTsHb+g30/W+LpLLmCG1dcgaYc10i1qmwbZySYd
	 N3yvaVJ+dQOIZPQ+Xs/JZw5sbJFuZO+jvdeIJTjH9YwKy1jpypqEIKtH1Ip+l8MfEbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjYyXHdc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE90606A31D;
	Mon, 14 Dec 2026 18:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjYyXHdc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75AF01F01564;
	Mon, 14 Dec 2026 18:52:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274350;
	bh=kZ1s/F0jJYrajbNN2lInKj5l2T6oWDJ1QJ9fyFeXZXw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=hjYyXHdcOaTa+rKRy3Cmi0wwbOITlQR3YUS0XY6szMUaxac9n2o++RAl9NnHt4lAZ
	 4hkPg6Uxz/KF9iTvT4H+nN49Y3Aa/z8CMinS5p/lxDeD7+vaYd1sgHvhv0TpXPJqe/
	 onci91aninEjTeB8wf0/Uz+EgUk88O+AObb8KgxOI+HWbztqmb1YIv7r1o4npl4Ocy
	 2j5x9NJflWgec0DaDwtwVWKzep0ju9HKLiU4+JPrO2sDI523MJNo5EsBLqBXhdqTT3
	 IHtMPqTMtJzHVHMZPX/5CBP0XIlBJJ0CeCwhlZKXmTHMpy6mYy7yWqVPhoBR6DF+KX
	 BNbPhsQ5mnh0w==
From: Mark Brown <broonie@kernel.org>
To: linux-spi@vger.kernel.org, Long Zhao <longzhao@ambarella.com>
Cc: Serge Semin <fancer.lancer@gmail.com>, 
 Conor Dooley <conor+dt@kernel.org>, Long Zhao <zl020895@163.com>, 
 linux-kernel@vger.kernel.org, Conor Dooley <conor.dooley@microchip.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 devicetree@vger.kernel.org
In-Reply-To: <20261214-cv75-spi-v3-0-388f32ffb61e@ambarella.com>
References: <20261214-cv75-spi-v3-0-388f32ffb61e@ambarella.com>
Subject: Re: [PATCH v3 0/3] spi: dw: add Ambarella CV75 quirks
Message-Id: <179726644060.34690.5166915172298189668.b4-ty@b4>
Date: Mon, 14 Dec 2026 16:40:40 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1545; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ggR3Q6U69I4+Kb5yx0952O4e/hAJaPny+gNNC9xBMzk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVrF45/GDaH3t62m/5nQL8v+/tXHXNxln5rRXj3ZrDA
 n/KVY+EdJSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiv14xMkyZEDpTdZu3JNsZ
 p1sOM7evVJydwTBdrSWw7sqm2ZpJ15gY/tcJyLH/qGST45n9naX2jPWZr/ttjAO+O5lUd3vPC9z
 NzwUA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 14 Dec 2026 16:11:23 +0800, Long Zhao wrote:
> spi: dw: add Ambarella CV75 quirks
> 
> The Ambarella CV75 SPI controller is Ambarella IP, not a Synopsys
> DesignWare licensed block, but close enough at the register level to
> reuse spi-dw with a small platform hook in spi-dw-mmio.c.
> 
> Where it differs from DW APB SSI:
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/3] dt-bindings: spi: add ambarella,cv75-spi
      https://git.kernel.org/broonie/spi/c/bca07c2fedce
[2/3] spi: dw: mask the whole IMR on reset
      https://git.kernel.org/broonie/spi/c/eae7099f7fc9
[3/3] spi: dw: add Ambarella CV75 quirks
      https://git.kernel.org/broonie/spi/c/3b2578433362

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

