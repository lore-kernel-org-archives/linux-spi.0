Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239277;
	b=DMUlGp4HfIKedfprTVzoLiBHGPS5o+MapPg51sIV5B4bYQ3GxJe7nsjTzvPERqo3D4o+
	 VBBUkOT72nyF4sov7KfgQIsqp0G9P8EXOPB1RGUXOlGc3letCzJ7CoglLkrX8++7oDC2g
	 klCjX/Ifq9e0Ri6ofkmjkAFTHw6dZqoxYXwBj+Xel9cNBGNg9Rl48/QjQirHN2TxXh6lV
	 m8D7CUi8rvIMHDCImKfaGyU8rT5gMlncBozsUoedvqJlo+a68ksKuBzOEHMHZBNoIOpoY
	 uZzWSWnXIOXJ0m1ZNV3OUlW32i4G3NjxLcWOmZxEu74dBaPPyK15E3V9aI69r+Ts+DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239277;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=544xOURzHwfezfukHq1l0HQxDw1F/rVlGyZaZymu7fA=;
	b=ImshXogND4NZqLDyn/lrTQ1POGff8nZGBAtkE/5nAA/qoLvqaxLKjre5F6xsS46ZweoX
	 GiAd44unqxsTwdo5cZcOUGc4ojZedI19PAdVFK4G7kfup5C2GbqRgbqbIsSUd4yfG3GDM
	 z+/o1JkCXYBMxQO5b5b9Qy8ZIB9EU0j4PusxXEpWg2KNSnWfN++IOYM+dPfuFrvP19qu3
	 KmKTQMY/prDpRi4JtnK8ESR+qkCwWnZWYIa73dgSvgrkko0cjJEk/ZSClq/CCDpglvuef
	 xSRgihVMPi+FCNPFoOYAhVzW7mfs8/SwNMeTeB9Z39P6DQqTng1XlaalUcLCmI23NAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nU5cLs5J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E18606BF75;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nU5cLs5J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46AF31F01825;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239276;
	bh=544xOURzHwfezfukHq1l0HQxDw1F/rVlGyZaZymu7fA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nU5cLs5JyEpnbcnLPyQVYlLjG6ii+lPAlhfI2UnNaHYYtSke+BOFE04YBWRBhH1aO
	 QunK6kob4+4kk3uMdeXS+qVWLph+gWqI95nx0FMhpbBhEUZ8lFFRLbF3kg6KigBRBw
	 P6DevAshKVKI52MsSDKWduRfB5zXItUPo3aZLPLNSLTySUU4hmp83xwR21Ri0Iz0fE
	 YYxiUXWCbm7IIhkRI1HaPHTecj/8eNJHlMi3HnD19hWuFGGO6NNBUVQNbQBdyBvZYH
	 rObsLWkfw3ThQad1SuiGYduDSnI1wZ+LxfldDYW/f1lwcwELkBfA8nOuQ1B2W51kjG
	 +/WZTGg8klzPw==
Date: Mon, 14 Dec 2026 10:07:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-spi@vger.kernel.org, stable@vger.kernel.org, 
	bcm-kernel-feedback-list@broadcom.com, Kamal Dasu <kamal.dasu@broadcom.com>, 
	Mark Brown <broonie@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] spi: bcm-qspi: initialize completions and dev_ids before
 requesting IRQs
Message-ID: <20261214-manipulative-armadillo-of-skill-7b21a9@quoll>
References: <20261211091746.554464-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211091746.554464-1-yuanfuxie@stu.pku.edu.cn>


On Fri, 11 Dec 2026 17:17:45 +0800, Yuanfu Xie wrote:
> bcm_qspi_probe() requests the BSPI and MSPI interrupt handlers with
> devm_request_irq() and only afterwards fills qspi->dev_ids[val].dev and
> .irqp and initializes qspi->mspi_done and qspi->bspi_done.  qspi is
> allocated zeroed, so between the request_irq() calls and those stores
> the handlers run with a NULL dev_id dev/irqp pointer:
> bcm_qspi_bspi_lr_l2_isr() reads qspi_dev_id->irqp->mask, and
> bcm_qspi_bspi_lr_err_l2_isr() calls complete() on an all-zero
> completion, which faults in __wake_up_common.
> 
> A BSPI session left pending by the bootloader, a kexec or a warm reboot
> makes the interrupt arrive as soon as the L2 handler is enabled, so the
> window is reachable without any driver interaction.
> 
> Move the two init_completion() calls and the dev_ids population before
> devm_request_irq().  The values only depend on qspi and the static IRQ
> table, so nothing else needs to move and the failure paths are
> unchanged.
> 
> The crash seen when a pending interrupt is delivered during the window:
> 
>  BUG: KASAN: null-ptr-deref in bcm_qspi_bspi_lr_l2_isr+0x38/0x330 [spi_bcm_qspi]
>  Read of size 8 at addr 0000000000000038 by task insmod/78
>  Call Trace:
>   <IRQ>
>   bcm_qspi_bspi_lr_l2_isr+0x38/0x330 [spi_bcm_qspi]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_simple_irq+0xdf/0x100
>   resend_irqs+0xac/0xe0
>   tasklet_action_common+0x187/0x200
>   </IRQ>
> 
> Fixes: 4e3b2d236fe0 ("spi: bcm-qspi: Add BSPI spi-nor flash controller driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/spi/spi-bcm-qspi.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
> 
> Tested on Linux 7.3.0 (x86_64, KASAN + LOCKDEP) with an out-of-tree
> platform stub that maps a fake MSPI window and six virtual L2
> interrupts, and kprobe_widen on devm_request_threaded_irq.  Before the
> patch three runs crashed in bcm_qspi_bspi_lr_l2_isr (KASAN
> null-ptr-deref followed by a NULL pointer oops); with the patch the
> same run delivered 144 interrupts inside the widened window and the
> probe completed with no splat.  Compile-tested before and after with
> W=1 and default options, no new warnings; checkpatch --strict clean.
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




