Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065719;
	b=XyNjXIzZZpGG7XeZb/dkYOjZtO/UJ1w8Xd5bwaYVlzUlZ+9Olz8RJGQSlvQK4QBdkUZ3
	 aY7IPidpC+YUhfEca8+yxI7UG5EpLs1hPQmySW5rE5zM90Lb13Za156lHrIqKZmhBR7ix
	 bESmjzzI7W7cSCYq/8qnj7glg7ERLtz9HXi6PCtJvGc1v+uBMivGVj8a8yQKUBOwqg2oD
	 ZkWCwnIDTIAHtWP5pRBjvSmJjKD7JMM0V/77cwirEjeqN8jjQ3MR8DzYD1ZgPuY1CUnck
	 64U/88Tk4loNUBUTqGrCIL+u8zXDemC+I7FAYgxALYVKgdvCw9HM1UmKeqG2w1QTaFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065719;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=39TqH0FgiOJRV1WCcTN1xAtHrnYVuhloEBQ/IU66NCk=;
	b=zNKAE69oymRgEztZntK+4coW/9ztfGoIKyxnsWXz3SXijw0zYtymvAUN7c5i5f+9PbBH
	 0iV9Afb3K19eapPMdzi9KvKmNtCdjIMUzSqm0MfxDDCO9eu60JiTz/De5ikWheM+jcNll
	 n0QsHRNQ5uqakm0YtEKn8CVt6vJryuL4/bag61mDCB5vi2JuJX2ZfoFifJBD7xetDbIAG
	 D5z0q7nFJ0wd/PwZlz3vA7+m64ik0HplZZgV+8b8Y/z0tbRqzSRm/oNLT2cDLULL9hIaC
	 mlAqwtc8/EVPeuM6OGePjv4M1W5cSQWh5OQvOdJ/3uuobay0FU+Xp9CsHRy3UKrW7Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTKce03o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB66606A31C
	for <linux-spi@vger.kernel.org>; Mon, 30 Nov 2026 19:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTKce03o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62E6B1F00899;
	Mon, 30 Nov 2026 19:08:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796065719;
	bh=39TqH0FgiOJRV1WCcTN1xAtHrnYVuhloEBQ/IU66NCk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=iTKce03ore8DNGybD2IwkYICcnLVXMthyIM4muf9YVOcGU8zG4wcZdRV5bJOXSbmd
	 bT29bwPmoubyRh3TyMLFJ1xy5XrxKKrq0+qmoIEIuySDnos50wM/QFlokNDn+wMZ3h
	 vFt65/It6DVSOIs6UVkfe2AERwGCbXHXhqtjxOkkC/CkAZokq+9l5xxAcODaVvZxu0
	 D9Csjkv8iYNEqywvuE3lAwzEUeQOSzoUpTTZ4en7kb7+D7YKZwTvlX7PCXwWzbfwBp
	 6oSuGYGi7ihZdQeyy0LyDJy9JckHnAt/9uXQyQDBIWqkpQIMaTgCW5yOeZcgHEoLcC
	 x87F2MEpOn4lw==
From: Mark Brown <broonie@kernel.org>
To: Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-spi@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261129-s2p-c25-v1-1-6630ecdf4660@mbzuai.ac.ae>
References: <20261129-s2p-c25-v1-1-6630ecdf4660@mbzuai.ac.ae>
Subject: Re: [PATCH] spi: stm32-ospi: Fix runtime PM leak on resume error
Message-Id: <179605120955.253439.7749707113070868318.b4-ty@b4>
Date: Mon, 30 Nov 2026 15:06:49 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1122; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Sx76Ogb+tdS0pO0bq/ER7V+A7NyLSibc5YRawC0FZM0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5T246onnigq1XD9/O5uUf38VM//63mtXehCtzxZJL6
 TtVi6XUO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjARhUsM//Tyc47qlE5as6Lp
 xYriHQ9UdFZOvLo63GDu7dAVFvxmtVMZ/kpl2ux5UDTrw6aHqXwJGZfY0vRX7mW+9Do4wKD6LNd
 5EQYA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 29 Nov 2026 11:26:48 +0400, Arina Kharlamova wrote:
> spi: stm32-ospi: Fix runtime PM leak on resume error

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: stm32-ospi: Fix runtime PM leak on resume error
      https://git.kernel.org/broonie/spi/c/20b16e641e21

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

