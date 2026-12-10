Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878701;
	b=0tIAAx8Ajqk8F/LhbnN+e4Q4Z17wXo8KcUAg77sjvwVYcHk/xw/4ccWr0HJxI7rLLB/+
	 JkTCs8PSegzzUvHXnVDf43TUYHEbHEYTYnIYeGnIq+bcdz+bh/miBN1szt/ZqXTMogQsL
	 v2Hg/A8+3ObMov5bvxwI9XGA3u9WRuIrvauI0Q8WmYt3o6CKLkraOkTlOGEHx0IJh/pky
	 xxccr8raxVryq0u1flxJnWX9oiu/ZBiBUcsIL6JwcKtuL6Y14GGSv0D+ThTSbPfcCHmh8
	 dSITetQ5UnuG4sFkKu0LGCwvuz1GNxhr+UUBJZ/rpQ8OZt942YP4rBsgCT8wvO38ZPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878701;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=prXTEtXEzfhDHo/EX+k+9E5OwURJNJopdcST9/0a7HI=;
	b=yFsCSW1k7ShFxzKgkr5sxULJ/nKsxF8WoQ8AyBoW3YuJrB4I2rvlcLYplWFSuY2yKRgF
	 oZ+B+2MdcNJnwxeCT7XclT4BYHPq62ZPsei53GFeXHY2WHfQvg+EUEsMYqg+Aic3ITsol
	 oPJyhqzK9tCyY0ke917vzdjBytzeCkrySd0J7S95JLUiHpRxoPvfjI5fkjDWz9OQyO2s1
	 z/Fu2e+WOOs3KFAgOV79diIA2eApWc6RnQotigV/JHrJD/JlupEKTr41uY7oC2ZkiZQ+W
	 J80uBAr6mf91AWYXcY2E8+7M256MaYRxY4lhBv+iQ6jYM9ogj+axIek+XaxJksIl8RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwgsktjK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA213606A31A
	for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 04:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwgsktjK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 683AC1F0092B;
	Thu, 10 Dec 2026 04:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796878701;
	bh=prXTEtXEzfhDHo/EX+k+9E5OwURJNJopdcST9/0a7HI=;
	h=Subject:From:Date:To;
	b=FwgsktjKc9fJo4zmZrst0fLdFmcszOq/SnluSSm/wK/3m4jDuSNgc3bd5O9M41UVc
	 NrRCWtivBEY1+Yz7s2nJJldM35maRRtEQq4O6CnOB60RPVtyxLUTlnWPtItwYEBfQB
	 8zuRMbRHiaI0D/Ktmq3mcdhjUO+BsdgkmcAKSs2LqehznvQyzD9x+ZeD8KXDNLAFgj
	 Hgqv/CKbJHnnU/5dxx/fVql2HQ0UeVMOsv3wPKNkf7CSBQKYVfEYqmKKa+nUDz3Mb6
	 EomEsvvDX4vMj08fS5IQJm9BfS9bAaDnUye8n/yNEvcHGhr4tLoZGgAhv6/qGtUQFz
	 zVgRGc/6Xzpww==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5C194380AADD;
	Thu, 10 Dec 2026 04:58:21 +0000 (UTC)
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
 <179687869985.2832550.2627466971532887445.git-patchwork-housekeeping@kernel.org>
Date: Thu, 10 Dec 2026 04:58:19 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v2] spi: dw: add Ambarella CV75 quirks (2026-12-10T04:46:32)
  Superseding: [v1] spi: dw: add Ambarella CV75 quirks (2026-12-08T09:18:26):
    [1/2] dt-bindings: spi: add ambarella,cv75-spi
    [2/2] spi: dw: add Ambarella CV75 quirks

Checked 267 series in 2.95 seconds.
This project currently has 17377 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

