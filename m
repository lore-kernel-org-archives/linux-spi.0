Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748446;
	b=zAAuZJaEA7WNdqmF3HILKJ5P1++X3X4IbKEniCSMHweIL6wBRAuUesLC0TyEqljlnmZA
	 eEj+CeQYk6LmfNrnz7RgDkxyssX/3WPJHkUUz8OF/XKnRccEKAY00AtjhFQt5Qhad++BP
	 ZBWMYZjKKwFg5l/wcnOiV+WdKEdJyeYE9RQxgqGoWm2EUsjrvmTA/0cA56OidvA4DdC7g
	 baVy0rmk70xUZbaeSFs72oWgW0vjT27ld3EzOLTHG0qAJF0PYvPC3xlg66+qZmSts68DT
	 OIwHupkLPNuDRPY1uA5qNslcGF1HtDGdULaJauDY0sBayLzoc0PeGrDJtLrHGhSfJFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748446;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CtJsU+tZrsvrM/49/SyUckTjj+xFQxGgceIqspDkv4A=;
	b=S9GHihMrFd5MEkJ3tqGVWfBPsHcQ1rD5LrCARpDdNYCiRcvNGWU393huoPMeXzGyhlPL
	 JFwW2H8oKUPCz/RwUCGfNaRL750GBJy4YSbHxvEPC+nNetAf0/+FrzfuaoxnJAOSX9HtZ
	 37CqQUXfT+2Q7YCrMmx9UFw8RSReZgBjpH2NPNnWqHSYlj3Cn8T7YQUmsxMSlYx6qFhvT
	 sRc/kIY0ecra7XHbqBzs2XweKzCuaoqUOISCXmEwpaiM483nApuH937lEEDe030IjRyea
	 s6ZtniRDGujek/Jo4zT97ULiEavyAdyo9XvYIaVEWaaP6Oz3OqgXBjng4UbpYoznOlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSfyof56;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6598D606A31D;
	Tue,  8 Dec 2026 16:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSfyof56
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 303FB1F00A07;
	Tue,  8 Dec 2026 16:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748446;
	bh=CtJsU+tZrsvrM/49/SyUckTjj+xFQxGgceIqspDkv4A=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=QSfyof56bcxdF5amVLfM3p0q2xM04DcUwNRQ7vlGRWQLaQ25Ql6mb8KSnf8Sw+/23
	 85bwrUpzJVQchXkdsF6JHmLbk8MYYN4dV75NBljB9V75p6hcAljz8uSU1kt79j9b3V
	 xd6iVHNSLT0glvwvMJeZB0cRWDCw8e2S3EF3ND+gEaVQwhtw96ThxVdnGOm4DoZ+tl
	 WQwwJtOGtpoBy3BVJ+ogrLWpi2KlXc1JS17vOGQzvPrBs9cxkRYhW/IsgTHJkSk27G
	 GmYMtk28V7vsz608jbyx5KO85NyVH5cMhC3FAjeTSex/Vzhz8khn69fvKZSPYUlA1z
	 mEm++zvIkuKtw==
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
Subject: Re: [PATCH v3] spi: pic32-sqi: guard against empty BD list in
 pic32_sqi_one_message()
From: Mark Brown <broonie@kernel.org>
To: Wang Haoran <haoranwangsec@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <179663738118.15136.12114142617536965279@gmail.com>
References: <179663738118.15136.12114142617536965279@gmail.com>
Date: Tue, 08 Dec 2026 16:47:22 +0000
Message-Id: <179674844284.6344.2645644805688353504.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1029; i=broonie@kernel.org;
 h=from:subject:message-id; bh=HhtTwqCE6GqFpRVziy3Ye79kSNDKuHOX4oEJuOf2mhA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlTGY/45kWbXD+cZSybHb/o2mzyy5pRxW48tle7PHs7
 MhdK3O0o5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABO5eJ2RYQaX2+5bHg9YFOIO
 LNrfnLexg+Ga2SSXfJfiR1smdP17ycnwP9dkRq7SFH3ulI3Ctz/dzHlQeVkzteBie+6W6ee0Y6s
 XsAIA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> pic32_sqi_one_message() calls list_last_entry() and list_first_entry()
> on sqi->bd_list_used. These return a wild pointer instead of NULL when
> the list is empty.
> 
> The SPI core accepts a transfer that has neither tx_buf nor rx_buf.
> Such transfers queue no buffer descriptor, leaving the BD list empty,
> so the wild pointer is dereferenced. Bail out with -EINVAL when the
> list is empty, setting msg->status like the timeout path below does.
> 
> This issue was found by static analysis. It has not been triggered at
> runtime.
> 
> Fixes: 3270ac230f660 ("spi: pic32-sqi: add SPI driver for PIC32 SQI controller.")
> Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
> Signed-off-by: Li Ximo <lixicaicai@gmail.com>
> ---

You're sending this but your signoff comes before that of Li Ximo -
usually the signoff of the persosn sending the mail should be the last
one, see submitting-patches.rst for details on what signoffs mean and
why this is important.

-- 
Mark Brown <broonie@kernel.org>
