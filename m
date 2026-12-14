Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336614;
	b=qhzTXtkktys5/zTZ/R0fBwwnmmEv2fqIq/mVaAcyOhZqoxq5zt1dJUcezOe6GCdMyR6/
	 fWXOUci2fBhT2K0cy/SxFNo6ej1mhIozw4UDSQtuA15U3mk/9T3D+d00G8AVe/tvdmaTm
	 HBx+flPRsVh0yhm3rX31Lyb7Zy5N1rHIcr9hRhYE/wLXHDspbgOKsiJ3s1KyBksW03tOB
	 mzs3b7pLMQ1F7zmtcAtVkj+uJf3xb9nfvJc1z6WYsdqFdpe9X8V7Y2uyPNN3yEcPpAvhq
	 3sIyLS2xojnOhYz3bBioVh8Sy3dZN+kRxR5LjmSanaJET5gqP8V0OdSpLoWrj5/x5pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336614;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GYJu8V5rwjC8umiZZ7HDlc5DM6FMzssLJKHCcA7MW/w=;
	b=Tt6WFsYbFFTOibByCHxwwsmCR8eb8v3A5ODaOAsn5i3Z0Mj/QEy/7TqbC+YzXGMR356I
	 +8Vjem6MSBhwiV8q8yTjhEJphNF4irIbK2/86GKXgRHvnq3/GAb3nlz3i4fI8TwRCw885
	 8Bd8XitW/DgMg10fS8GnJjJeA085qU/C/6waAeIExAI+LfB2eneyo8+DdiUNs05cqxi+X
	 JZwaYnT0+bTXchGQ7LPL2m8DhiK0wyyyzSq6KbjHA57aMHKoZGQ3KElmYji7/sijjQhrw
	 DTLrbmiFjSCKW2TWR17RXzAlBoYS/jR+RFsQt3CwvYydE9Dt2WcBu6xPLT2Q+uXwNaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCxCApL5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D9A606A32C;
	Tue, 15 Dec 2026 12:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCxCApL5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72DF91F01564;
	Tue, 15 Dec 2026 12:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336614;
	bh=GYJu8V5rwjC8umiZZ7HDlc5DM6FMzssLJKHCcA7MW/w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=LCxCApL5AdjhRxYyGBlIoiqUxs4+GOSEn7kTUEF5TMmX1S2NF4EaRtLeY2T5rMXVu
	 oBdDyxxzsSNxfUs1/WaRVfjCeAoidqT0VmFL6xjvc2im6k3LoeQATLW/ncCW22qF3p
	 Vi90/m0FIG899WSOvcgOLW4r3XkWUKg+v9nH5D4ne7J+pDjDhKjVGN7rZTaxsF/sK4
	 YHWL2863kVLVEKchFdvXK7tLDWqze8ilxeQJWuyxpOqNTgmk6UwZn7uVS6zpuLokp2
	 kEPGpII/e8t8fOy+3EhPIAy8eN/wCoGgsZHk8hfigAJuJfw3lXNtd9wgcRdsYSRUDi
	 BHKkzBRimJDSA==
From: Mark Brown <broonie@kernel.org>
To: Alain Volmat <alain.volmat@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-spi@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261212092855.2753230-1-haojiang@stu.pku.edu.cn>
References: <20261212092855.2753230-1-haojiang@stu.pku.edu.cn>
Subject: Re: [PATCH] spi: stm32: disable the IRQ before releasing the DMA
 channels
Message-Id: <179727957642.34690.17319849476441888552.b4-ty@b4>
Date: Mon, 14 Dec 2026 20:19:36 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1133; i=broonie@kernel.org;
 h=from:subject:message-id; bh=4ZDAba/gjmqCNFa+U96hy0c4xIp/TvJqqKYuRTspZFg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIV9ZSiTU7sfxhlt4IzXn4L46byX5Kz4lYHBB+x+qt6S
 e9xDUtcRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACYSHszIMF9G75vglEiR3yIr
 HkdWt8b4nws9FTfzhICv38w1hfr8Ugz/KwMkUhQEK/+W/FXarmu99Id3d9qcSHmRmbvdJVfli7b
 zAgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 12 Dec 2026 17:28:55 +0800, Hao Jiang wrote:
> spi: stm32: disable the IRQ before releasing the DMA channels

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: stm32: disable the IRQ before releasing the DMA channels
      https://git.kernel.org/broonie/spi/c/5331ab9119e3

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

