Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797369981;
	b=V0ZvP5cE6j8XmxEXRop5RlkBC2b24/2CVObgpEr26e1B1bFKVO+yMNaAFfVr7ZIOOw6Y
	 jk7RyD1xMAKWVUgUwMNVHbZZndn26rqoGFJvV5BexUSdlKP1WK72a0AltTfA14tZgMP2X
	 Wm42Rk7AQy79dahVAyo1eZpGbqzLHJCYdHKUoXO54d2M69NHpOry7jesyZn7FM9d9Dev9
	 UTyyMAQC/NBjoqoV0YfLEOsXmXgSsWWLKnL2fnoLa8Y5kDqz0qczpK0t9aFesfu46/eK9
	 Czbz+Gka0Ec/p3eaAD6+5xZqNQumo6FbkrZkLnvNOxM07WsWndPsNVW48354O5EhqCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 Message-ID:Subject:From:To:Cc:Content-Type;
	bh=sm6z9EJBRCgsykuHniBTjaWcd23KtExxrZnyxK4hTlw=;
	b=Tng1Os7GzY4TUXogfzr3Mn7pef2kiDrlWVHrmhmkMvrLTSfr5o5ShqH/t0w/IOsjDtUP
	 uSETGKiTKIE86/FAeY8evcdJI5/XflBNNYgYUiStw/rxhxhpPd3iq4qHZmzt7vAC8+/NP
	 uxVWYS2nYNhITFP501XXCUOedKW8QzHMFOaDekJF7hcTNKZzn6o6nUf8QDIvpT07ZuumS
	 71F+oyahqs/HU7+viETVXxBpbBJILplma9ugF7nKqPwvJDwghEbxeKFAKTcgkYGc4Lq0g
	 Ck6E+tKLygYo1k6dB29K4jegHbIIUD0vxGkausONBlpvKOhayptham8tA+YNemLlAJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="lR/+V0Do";
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3DC6606A31D
	for <linux-spi@vger.kernel.org>; Tue, 15 Dec 2026 21:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3DC6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lR/+V0Do
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b6202bd4a2so3035521c88.0
        for <linux-spi@vger.kernel.org>; Tue, 15 Dec 2026 13:26:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797369980; x=1797974780; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sm6z9EJBRCgsykuHniBTjaWcd23KtExxrZnyxK4hTlw=;
        b=lR/+V0Do/nevhHBx4eeUJLCgCR1arB9HbyXS+tO/W1JXtz5w554DZt0OLLw6v80FC4
         Rhz+qHQPHNH5NLel6HCvD96c4+H97fiIJ50jKJ86ekJtAz3yVD04MEVZBg3PRS/R6BjL
         CVkIfDCVtsRd+iAiQ2/N0S6wucNiEOz1kibMlDcse9H7den42nFFlpnbHdQUKZ0u9KAu
         BL6kDFaApJzBGWdP4b7vvRdddFQnH4+1A7T/mNynnc0jN0o54usjO8w5ervfoULgYweA
         8IU2MrV6yVpCsvuMpeMLuccoO0fCZQ+iqxLx5LUsawLiOi7jAnRwQ4pg+9/WwIG/64G8
         03xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797369980; x=1797974780;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sm6z9EJBRCgsykuHniBTjaWcd23KtExxrZnyxK4hTlw=;
        b=W5vdF8X8iqW0cqU7l5/5M4lPpJpNc9Lp1WeD2Y1ix8w9FKcoNp5VO+E6oSiHAaKpa2
         /T3iqac9u0nzmvIZFELZuQYDFKZpMjQbpO0oA1fdLo0atcIxkScDSqGEx3l9vK8Ncdvf
         uMutGKnkjPyhfcX8tdG1S1VNoX+/n7YDzO7146hzCTGROdcG778Vhv0WwwkhoyTaiG3G
         ZGssZLba//2Z4xKmkVT4jaJWMdQeT/EelLGTmdrPRzdr255FNr3s3RkdJuTIG9Afi9DF
         UeoJRnTwqbTYKFiBRq1RPwnUFadpYKQBA7+ROlGCrl0gQiI6AOpx6sgUFxp0V9JaJ96+
         Z/eA==
X-Forwarded-Encrypted: i=1; AL+hErFoxFaU8Qf4vFJoA4Ctb0XOPFd8J+nB8E/FsOgEDm7w0rjpvQmWaTPyHH4t9DjMpmI7E5kXYjUW7PU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcRfZCAMH+0Qw9v73GeBLAJ6c0l1eFlE+JCbkXlGXpGqHlmus9
	a+++FBiBZemp6xolyEkoqQhxGtsi9aytt3hnWo9WguqQU/UrTTkR7iZUQUSTwhrYejtygX5c13p
	eJ6cYh+oFe96Q3Q==
X-Received: from dyp21.prod.google.com ([2002:a05:693c:65d5:b0:378:1191:3e95])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:3249:b0:385:774:fb23 with SMTP id 5a478bee46e88-38a545dce11mr771624eec.6.1797369979366;
 Tue, 15 Dec 2026 13:26:19 -0800 (PST)
Date: Tue, 15 Dec 2026 21:16:37 +0000
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Message-ID: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com>
Subject: [PATCH 0/2] spi: aspeed: Speed up SPI read timing calibration
From: Mo Elbadry <elbadrym@google.com>
To: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
	Mark Brown <broonie@kernel.org>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	linux-spi@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This two-patch series reduces the synchronous SPI NOR read-timing
calibration overhead in spi-aspeed-smc.c during Aspeed BMC boot:

1. Patch 1 reverses the HCLK divider sweep in aspeed_spi_do_calibration()
   from slowest-to-fastest (HCLK/5..HCLK/hdiv_max) to fastest-to-slowest
   (HCLK/hdiv_max..HCLK/5) with an immediate break upon the first
   calibrated divider. This eliminates 1-3 redundant divider sweeps on
   boards running >= 50 MHz SPI and also prevents a failing faster divider
   on AST2400/AST2500 from clobbering the timing register of an earlier
   passing slower divider.

2. Patch 2 cuts the AST2600/AST2700 2D (hcycle, delay_ns) calibration
   sweep from up to 10 x 16 KiB AHB MMIO reads at all 102 grid points
   (up to 15.94 MiB per divider) to a 1 x 16 KiB scan per grid point
   followed by the full 10 x 16 KiB verification on the chosen midpoint
   (~1.75 MiB per divider, ~89% reduction per divider and 94.5%-97.3%
   combined with Patch 1). If the chosen midpoint fails the 10-pass check,
   its entry (calib_res[hcycle][delay_ns + 1]) is cleared and the next
   best window is tried; if no 10-pass midpoint succeeds,
   TIMING_REG_AST2600(chip) is restored to its pre-calibration value.

Testing & disclosure (per Documentation/process/generated-content.rst
and Documentation/process/coding-assistants.rst):
- Base commit: 9e74372f2d5d (torvalds/linux post-v7.4-rc7).
- Cross-compiled cleanly (W=1 KCFLAGS="-Werror") for both ARM64
  (aarch64-openbmc-linux-gcc 13.2.0) and ARM32
  (arm-openbmc-linux-gnueabi-gcc 13.2.0) under both CONFIG_PM=y and
  CONFIG_PM=n, verified with Patch 1/2 alone and Patches 1/2 + 2/2
  stacked; scripts/checkpatch.pl --strict reports 0 errors, 0 warnings,
  and 0 checks.
- Verified calibration invariants (112 x 16 KiB = 1.75 MiB pass count,
  unstable midpoint retry/fallback preserving valid 5-point windows and
  rejecting sub-margin 4-point windows, register restore on total failure,
  and 25 MHz 0-sweep bypass) via standalone host ASan/UBSan tests, and
  boot-tested backports in QEMU on emulated AST2600 (25 MHz flash) and
  AST2700 (50 MHz flash, exercising HCLK/4 2D sweep + 10-pass midpoint
  verification) targets with clean SPI NOR probe and rootfs mount.
- Not tested on physical 50-100 MHz AST2600/AST2700 silicon (no physical
  BMC test bench is attached to the build host); physical hardware dmesg
  calibration timing logs and timing-register comparisons are not
  attached, and Tested-by reports on 50-100 MHz hardware would be
  appreciated.
- Problem analysis, initial patch drafting, and changelog drafting were
  assisted by an AI coding tool; all code, calibration invariants, build
  checks, and commit messages were reviewed and verified by the
  submitter.

Mo Elbadry (2):
  spi: aspeed: Iterate HCLK dividers from fastest to slowest during
    calibration
  spi: aspeed: Avoid 10x repeated reads per grid point during AST2600 2D
    sweep

 drivers/spi/spi-aspeed-smc.c | 65 +++++++++++++++++++++++-------------
 1 file changed, 41 insertions(+), 24 deletions(-)


base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

