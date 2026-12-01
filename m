Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108287;
	b=nmfIyyd01uJC6kfF5xFu4zzi75zZwMIlG5l3cneYnb2MA9dCUQSyruUIAs+WS8xCH9rG
	 TQy3IwoIBOhZlu7/SccymO0aiK8fIA7ekBg7UaNk8MTd3HpsMNx9PxBFm5Xh5KvQpGKAf
	 M5SX26YIEvpCuur/UVMNgRPc1b7hnDe5RhggjORQn3G4Ut3VOJlD7k5cuPNqEElwKDxYI
	 /YSnP1dx3iKXCoX9YSA1dnWOyFStQ3nitvLcKLgB3R+1KPJRIZAyROK7L91fXos2IvNYn
	 5pRUXbO958ukSmFj80rJpv3dt1I6rplMTk5j4U/oyT14d/fFlzvuPZA3UfGfFHCP7VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108287;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=jYL5dj8DBP6B20BWidDFBshx3sp9BIs6/WNHB/S3RzA=;
	b=uWEa/Xb5wSSq704DLJ+yTd06VXvLOcDFQGECy/w2rpni0OB4+k64OEfDcqwFyaHjLo7/
	 GU6cSuIMwXojk4lRiua8UAQ3KLlNZcqhMH6AgZ4L5olJPkVN44DqMwJfu0AYnbk+LMpDR
	 Qi3jvPbozQP2mvmxglSqusFJx8gKaymYh0QSulPnnDudbasS0L4cj2MCe28WbAUBOTNBG
	 L5SuOJeAyAZpHJBtFbtx+/GUAleAL4FPokJOZUm23ISbKaNrde8JNyhCP+9BPGthPnOne
	 eh3QVW1XnnQlADPnNaFaTysRFzJatJ2wVe8E6+ptgQGuB53cAObh8uL8xaLG9BH0Efg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BkXtaR6T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9F2606A31A
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 06:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BkXtaR6T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C0151F000C1;
	Tue,  1 Dec 2026 06:58:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796108287;
	bh=jYL5dj8DBP6B20BWidDFBshx3sp9BIs6/WNHB/S3RzA=;
	h=Subject:From:Date:To;
	b=BkXtaR6TgeOW7BMu1zZdE+n1Hv8WeBTSyhxCUkB7dYrl8c0ufWuaFdYwYdF6d1siA
	 WYGpB5GgfwzyPou1LJUFPCvwqpj69iBqp7UnqMUOFg+fVej1OlqVyVqZKatESsNzSX
	 BVukFUp8P361RX4qTyKJ+GhNGd9Kn0a2A0Dp2k7EUGqazmA4re4DyG5A9Lr1NbKP/4
	 Heq7Z0UvXzTHOkavGiVj9fUQKKNAEuIUWgvCW9ZJyqYBWlO5oH9s8Z74zZGPdy07WO
	 +h6RD5SxLLxj6UovxdagSCAlnHR0G3Ak2N8LrqroYALre1+ghzMmRBLznhVeFLpzbe
	 EouH5MOFj5Xjw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7197F38068C0;
	Tue,  1 Dec 2026 06:58:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Patchwork housekeeping for: spi-devel-general
From: patchwork-bot+spi-devel-general@kernel.org
Message-Id: 
 <179610828607.57924.13827083455829831615.git-patchwork-housekeeping@kernel.org>
Date: Tue, 01 Dec 2026 06:58:06 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v2] spi: spidev: Allow userspace to request DTR transfers (2026-12-01T06:52:01)
  Superseding: [v1] spi: spidev: Allow userspace to request DTR transfers (2026-11-30T05:49:29):
    [1/2] spi: spidev: Allow userspace to request DTR transfers
    [2/2] spi: spidev_test: Add an option to request DTR transfers

Checked 265 series in 2.75 seconds.
This project currently has 17323 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

