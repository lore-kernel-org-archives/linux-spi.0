Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478407;
	b=Y9zvI3UwL8WUfdldozTRTuaY4gihqXOjWQoYERBijngephX6grMv1ZdsgVxz0xHptIKy
	 M4hbO7bB1wQMgEBkubEr6D4mLiRbzrwPmYtKuZ8lXKF3rnmgA2pQ8jTJsRVT4AqETlwT1
	 EgxNXSk4KbDHaYK2757moJQVP6aw++qV81vPn9y6RG/MFVligMDUcLwmMAFrGPcN9hRnz
	 ym4JIpbGsOFk2+MrfB9tmXgm6ByaxVoLAfczwTvEd1raqlLSYm1BbT9NZ067fVctD/dg3
	 215TzsxHdawHjsA9QI2+4hPVMo2NUAuaH6rvfBuOQtvJ2wOLJ2podUORoClHNp0rjiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=cxfFEwd5nt9lczAowJF4AVj2ZfcX1lYOlBx8UMLubbA=;
	b=u78MtOUpvdeErKj8y1UlflRilD97EPq7tktKMs2KGl+LOjMPk9mdtjXHE570SFFratIB
	 Xr3me5zZ2ed98mFN4JMBySk+Ph8VhUIdLx8KZ1H+mAGNNROgSOTV9ieUlRzrWPHs0LV9/
	 zzeJMPmnHAV6M3w5oIqbj+uW+Wr6EIdyCxqdXK3LJNjl4LRCrxQmG5FVVGqHZWeAoG8fz
	 xW66y+UfwXHBPZNeuc7hJslsVn4/w6lwyJxCl9fA5jh8I6BiR5Zgkl3P/aw3B6b4cM9wS
	 OBmPeGrsLH2alYM6AuZ7vG5IFTPjSgJ0w7wqJtDNrBFpKNEcZP0OtbkuXdOms8EIYfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iazun2ca;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93319606A31F
	for <linux-spi@vger.kernel.org>; Mon, 28 Dec 2026 17:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iazun2ca
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22C6C1F000D9;
	Mon, 28 Dec 2026 17:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478407;
	bh=cxfFEwd5nt9lczAowJF4AVj2ZfcX1lYOlBx8UMLubbA=;
	h=Subject:From:Date:To;
	b=Iazun2ca7TM13GliHlX1KqLge/3iLYZ8w/oXTX7UIHOHifT3MCIG2Q+AneeRPO4K5
	 WLUSdqf+jrgScHARnR50hTbTytXoDIYU9EWYvxteU+aLOD1yuZdYZdzsrSo3y6P9Ey
	 W96T0nn1rD/TLABKLI69TV3FQDRUiMek/1sWuqLh9NfAAgc90zVyebPhsEL7f+sTtC
	 eShdmSxzxIp2ZY6pELHkHmgbE9hofHnvSPRm7ETeWV4kkFs0vfhenqWpfskWFdlcNY
	 lkUgOGs9s6TOOwgVu1YXILyL9emxl2bpqwooWge4Y3WuYypNqBr2ZNzNaK4/3J63oR
	 w+8WtrqaD6xtw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 022B43931059;
	Mon, 28 Dec 2026 17:20:07 +0000 (UTC)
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
Subject: Patchwork summary for: spi-devel-general
From: patchwork-bot+spi-devel-general@kernel.org
Message-Id: 
 <179847840542.1895330.1660712603134002818.git-patchwork-summary@kernel.org>
Date: Mon, 28 Dec 2026 17:20:05 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Series: spi: topcliff-pch: fix the message queue and error handling
  Submitter: Sasha Levin <sashal@kernel.org>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1254492/
  Lore link: https://lore.kernel.org/r/20261227004954.3107355-1-sashal@kernel.org
    Patches: [v2,1/7] spi: topcliff-pch: return from the worker when the queue is empty
             [v2,2/7] spi: topcliff-pch: fix the message queue flush
             [v2,3/7] spi: topcliff-pch: drop data->lock around the message completion
             [v2,4/7] spi: topcliff-pch: disable interrupts while the worker holds data->lock
             [v2,5/7] spi: topcliff-pch: fail the message whose buffers cannot be allocated
             [v2,6/7] spi: topcliff-pch: fail the message when its DMA setup fails
             [v2,7/7] spi: topcliff-pch: complete messages with a zero length transfer

Patch: spi: amlogic: spifc-a4: unmap the data buffer before freeing it
  Submitter: Thomas Fourier <fourier.thomas@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1248041/
  Lore link: https://lore.kernel.org/r/20261218125040.102979-1-fourier.thomas@gmail.com

Patch: spi: imx: Disable interrupts on PIO transfer timeout
  Submitter: Yuichiro Goto <goto@k-tech.co.jp>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1252822/
  Lore link: https://lore.kernel.org/r/20261224051718.108597-1-goto@k-tech.co.jp

Series: [1/3] spi: topcliff-pch: fix the message queue flush
  Submitter: Sasha Levin <sashal@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1245678/
  Lore link: https://lore.kernel.org/r/20261216155359.897024-1-sashal@kernel.org
    Patches: [1/3] spi: topcliff-pch: fix the message queue flush
             [2/3] spi: topcliff-pch: drop data->lock around the message completion


Total patches: 11

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


