Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799511;
	b=36rDHWieNdbIgVm8s9JRBxgYi5Vsab14uuEeRCATjvdh2DTJlkBAJYdLOuvjZpkzzQEG
	 7Pl8GAVO6TrUqR7NENYZhS4dBiOUr9BcIvjTKRC/VfHCERkXxCScwWWd1/PMvcRndRtA5
	 oDk/BPxvr5UcUo18pV6AtMhxJbut59AeAqmOVQo46L8AL5jG2aq7ahPIURjWw/wzekZNX
	 jofMSdc8VugWfTA2WoGp7defWZ+DtvwOBmNxL7wP4CCn9rrM2XN0QFx6DWtL48W6zKJGz
	 lR9jh0l6GfUyApFZW7+ebY2xMxqzV056zuoJ8TXpzj06B/RY9la8UlN0lzScrfNUoHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799511;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=ubpEuyZwoLgVQthz3ipGGva2PanRBrDleRoqp6ritqQ=;
	b=Jh3fikV+k6AsprGR7sDeM6BiY31Yt10oBSHHD80T2GjgYGpO2Q3uOAjHrSxlnn4gfTWh
	 DoigFHMVnnm94G2peZGFlsPARsB6x9JkZN2TtgGDKSU5ih+mui23DWzTPORodU88vRxaO
	 j6vBvQlZITjEVtJmtDMmYGU8klusxWUczjmiAV9MqqUAboZStRNeB69XkkkuliNonE1Zq
	 ilKsRjd9/5kfKjX4n66huA0nRKYxbcjpCio24gddB7zUkretglBD1HS6JwrpwdHdSwIK+
	 /SMdyvc3xT1l9LdSXPc5FQqpt1Q1CHT4xhST9NcH0iBmKuNQ7Cv9fMHhoqnoigflJdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYnY97RE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5427D606A32D
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 06:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYnY97RE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CC0A1F0092B;
	Wed,  9 Dec 2026 06:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799511;
	bh=ubpEuyZwoLgVQthz3ipGGva2PanRBrDleRoqp6ritqQ=;
	h=Subject:From:Date:To;
	b=nYnY97RE156ferk51z79AxlR4kLFGhcXr2a10bJPotsmQurJ+YL40mog/k4t6oYYo
	 UxpdQpCaLER6JbAQe6madksJWvv3DK+KvIy8QARppfwzSzbTSinRuD/geaZeJLNDal
	 S+7IrieiR4Jy0kM5SMwdt3nJCY72XbFlFdiknYhCsA2VF0j+mkCbb3Vw/nt0oMz8MY
	 a9rPjKLRQY6wUOktrPwVq6eeLX4WGH+m+1tZEis7/3qS7xGzsR/BMAZYrSoJgbOBch
	 OQPg9eko4azjYyogyXkzKRznhPXk87xYJ482PdnDR3sFfwee+fuTSnJsxZWzwfegmK
	 nwxUtTiUOWjTA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CAC93808236;
	Wed,  9 Dec 2026 06:58:31 +0000 (UTC)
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
 <179679950970.1673854.12382625075482572217.git-patchwork-housekeeping@kernel.org>
Date: Wed, 09 Dec 2026 06:58:29 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v4] spi: pic32-sqi: guard against empty BD list in pic32_sqi_one_message() (2026-12-09T06:45:33)
  Superseding: [v3] spi: pic32-sqi: guard against empty BD list in pic32_sqi_one_message() (2026-12-07T09:56:21):
    [v3] spi: pic32-sqi: guard against empty BD list in pic32_sqi_one_message()

Checked 266 series in 2.86 seconds.
This project currently has 17357 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

