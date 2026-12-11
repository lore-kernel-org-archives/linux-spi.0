Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989541;
	b=R5y0+iI1RB66md/QcH8YMa39YZxGx1EUIGA7lDBG+rBrBoWPOAZtH/HcZXMFOq5R+fJ1
	 ZEkkr9W4xfbvdPGTe0YJkttWPccmrWas11+Y4QsjtumkvHNOxcNtUiN1WfJaNYtyLlVbV
	 urG6K9WoFUCTPQ4jqUtQP/6DP8XHA/aI4phqSkuYhDfTCribex0Umsx9xnZBI+6H2EGRB
	 f5lzb8oqyeCMffcjF0JqAV9XWTlcdOVkY1ZsSynYqvotsqLkuRfrNeSecTenficvvxhTY
	 aFE62luesC4byxKKicpB/LPzJ7zKoLPKzmrMpvffT1cXryh5iSyALKKOrxS9Oaq71Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989541;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rz2OGU84g8KnyZr+OlbQF3iDyenmHfseAWOOgIxKYkg=;
	b=I6bBygls6EWhwdP1tq3mu9gVIGfrh3XlOZiD1GX4+AJSKm/2jhJROQl6me7qqm4cZ0ld
	 51qYfzLOpjxtMu6UFNktXaKbWSdRwdBLYYSHJPOA0LFRhT3bFjC8Be2tW+wrePRVl5Xvw
	 UOcTBQCUkHqF4QUqCAyT6Z2NQqt7D/lFXRmIT1ddolhCyQaQo4HTkC3WevtjhypRGOnkn
	 9dWcs/1DqPz81TyMM6nkOpv2uK0Jp1C5t6TvI9gvm/XnLYyGLf9CXuxoW3QF5/g9goIxd
	 IDlXTTefcLch1/2y3NhjzZ3EJKjcIxm/YmjtB43sloP7BeNHhDW19fPREvHwyinvEzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=S0Mk+0sg;
	arc=none smtp.remote-ip=43.163.128.47
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.47])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073B1606A31D;
	Fri, 11 Dec 2026 11:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 073B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=S0Mk+0sg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796989531; bh=Rz2OGU84g8KnyZr+OlbQF3iDyenmHfseAWOOgIxKYkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S0Mk+0sgqBp0roQ3NemabTEk+AmlGLHVhSRhcMKyXdTLnA0XaM/uxEZ4aqOKBbBbO
	 yzESzaL7Q79KbvbOJ1aV6Hg9AzQxbEUNd7Sg4hrVa0TYp1azhCvB/18ErBidVNSlF7
	 6rT+04WJhvgdGbG8wvprThKbQGak2dKmqWFXM5zc=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id B5B17E0B; Fri, 11 Dec 2026 19:45:27 +0800
X-QQ-mid: xmsmtpt1796989529tnk04dkdl
Message-ID: <tencent_BB1D9615F9FA260D5C1FB1A5093B77056907@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5ZwrB3Umpz2HI6SmM9UK4wFfbfS6xqBLH++ge8SR5wHy7juzPL0
	 yMfs/riUziI5qbMjSGyE/VEj3E8RdH4cINb0kBMUJef43vRhtVGLdCIB+X6FNWYXcfWfCw77mhKN
	 705dEpxskCIpwWRo0oJcAocROwO/Xme8r3X7chop3Y68ZVXn0ZAclMRF016t7OUHNzCu38FC0bbx
	 8/0D4LXrk4m2d+sBT27jZ+1v0ZdzHdI1n6AsLXTE2pmJwf/T3oJJHF7QWHobTtRn8t6r4+Agn98F
	 0SYtkOmXRw80htCR557iSJIfWnWpOuFlHsJXpsdpNqZlUR5sRUBdQGcwLzZEjKSwWQG+Z+DEJPh9
	 RfeQdWWKihi2hbx/5hF186k5Ht1/ud9rzfkc+dcghWvMEa5/i9pZxpfc2NRPXNm52JMyoTZajl+4
	 WGaaNW7rAMJmFXO1g3Fgqc4qhSWzue0LpmEkdiD0N7XPX3HW+rI9lfw5PBKDd24Mbcn3PNjQozeO
	 6QH6Q1FOOIm0Depo5Gk/oNeWKKdU23ZrMEcW2qeIr0DiiPxDssK465vfZREz2VEkDzTBhIYdu93Y
	 13dQaQ5YXYwli74jG937mObTKgHFBQfBDhPKWuABRKYz17JlyGWKXu74qIdVbiXEEi0aVBrUbH14
	 xJkl1oZuTMY25Ny0t64yqutZe2qN73G5AncDyqIV8MDJWfskAKdNUQCZT5etyYfpuOIE34GdJoAd
	 CdrZERN0QP97eo4TAlA6i9mSsd8Ktk1Nqgmx+lDxSjmrQMw9VV9s5ZlKKycnLXFGcnxpdTLNt8U0
	 WTIcoc+piThURcHt7mU0VBSq9UDd52DZJXOmahkPA76l1hTyB7DfTQTO2pI+Dw5+JcRaAaeUc7vF
	 ahELVyJuahXStVe4E1804G1Hvar6NSL7KUzaPqY/pjBHsJhBi7EXIh9TxPrS7SU8bGSWHEHxHBYX
	 o7buzFDH6+LpvGWziLhpw+9euC0H+C9fAzBaPBDUDDmUtU2qA+ccufGLpEAYFDHKZBPGA463M2wT
	 GSML1rtZsXB95bgcctdIOjTy027WqVNNtSBGzirWGRDQGtVaR7w3jVp9/jXm0=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Shuai Liu <847807867@qq.com>
To: linux-spi@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Cc: broonie@kernel.org,
	ojeda@kernel.org,
	dakr@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 3/4] rust: spi: add device I/O primitives
Date: Fri, 11 Dec 2026 19:45:25 +0800
X-OQ-MSGID: <20261211114526.3767810-3-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211114526.3767810-1-847807867@qq.com>
References: <tencent_2480D8EDC49EBB843429CBBD3C58D309AE06@qq.com>
 <20261211114526.3767810-1-847807867@qq.com>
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

Add `spi::Transfer`, a single SPI transfer that transmits, receives, or
does both simultaneously (full duplex), and the `spi::Device::transfer()`
primitive that submits a sequence of `Transfer`s to the device as one
`spi_message`, executed in order with the chip select asserted for the
whole message. It maps to the C `spi_sync()` API; the convenience
methods `write()`, `read()` and `write_then_read()` are thin wrappers on
top of it.

The device configuration accessors (`max_speed_hz()`, `bits_per_word()`,
`mode()`) and the I/O operations are only available on `Device<Bound>`:
an `ARef<Device>` may outlive the driver's unbind and the device's or
controller's unregistration, and the SPI core's transfer path does not
check the registration state, so performing I/O on an unbound device is
not sound. Moreover, once the device is unbound, another driver may bind
to the same `struct spi_device` and mutate the device configuration with
plain, non-atomic writes (e.g. via `spi_setup()`), so reading the
configuration would be a data race. Driver callbacks receive a
`Device<Core>`, which dereferences to `Device<Bound>`.

`spi_sync()` requires transfer buffers to be DMA-safe, and Rust slices
may be located anywhere (e.g. on the stack), so `transfer()` copies all
data into DMA-safe bounce buffers before submitting the message and
copies received data back afterwards. This maps directly onto the
lower-level C APIs and also supports full-duplex transfers, which the C
convenience wrappers do not offer.

Signed-off-by: Shuai Liu <847807867@qq.com>
---
 rust/kernel/spi.rs | 214 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 214 insertions(+)

diff --git a/rust/kernel/spi.rs b/rust/kernel/spi.rs
index a806dd525c8d..7460f4408cfd 100644
--- a/rust/kernel/spi.rs
+++ b/rust/kernel/spi.rs
@@ -356,6 +356,220 @@ fn as_raw(&self) -> *mut bindings::spi_device {
     }
 }
 
+/// A single SPI transfer.
+///
+/// A transfer transmits, receives, or transmits and receives simultaneously (full duplex).
+/// A sequence of transfers is submitted to the device as a single message with
+/// [`Device::transfer`].
+///
+/// The buffers don't need to be DMA-safe: the data is copied into DMA-safe bounce buffers
+/// internally, since Rust slices may be located anywhere (e.g. on the stack).
+pub struct Transfer<'buf> {
+    tx: Option<&'buf [u8]>,
+    rx: Option<&'buf mut [u8]>,
+}
+
+impl<'buf> Transfer<'buf> {
+    /// Creates a transfer that transmits the data in `tx`.
+    pub fn write(tx: &'buf [u8]) -> Self {
+        Self {
+            tx: Some(tx),
+            rx: None,
+        }
+    }
+
+    /// Creates a transfer that receives data into `rx`.
+    pub fn read(rx: &'buf mut [u8]) -> Self {
+        Self {
+            tx: None,
+            rx: Some(rx),
+        }
+    }
+
+    /// Creates a full-duplex transfer: `tx` is transmitted while `rx` is received
+    /// simultaneously.
+    ///
+    /// The two buffers must have the same length. Controllers with the
+    /// `SPI_CONTROLLER_HALF_DUPLEX` flag (or devices in 3-wire mode) reject full-duplex
+    /// transfers with [`EINVAL`].
+    pub fn full_duplex(tx: &'buf [u8], rx: &'buf mut [u8]) -> Self {
+        Self {
+            tx: Some(tx),
+            rx: Some(rx),
+        }
+    }
+}
+
+/// Device configuration accessors and I/O operations, restricted to bound devices.
+///
+/// An `ARef<Device>` (i.e. a `Device<Normal>`) may outlive the driver's unbind and the
+/// device's or controller's unregistration. The SPI core's transfer path does not check the
+/// registration state, and the controller driver's resources (e.g. `spi->controller_state` or
+/// MMIO mappings) may already have been released, so performing I/O on an unbound device is not
+/// sound. Likewise, once the device is unbound, another driver may bind to the same
+/// `struct spi_device` and mutate the device configuration with plain, non-atomic writes (e.g.
+/// via `spi_setup()`), so reading the configuration accessors on an unbound device would be a
+/// data race. Restricting these operations to [`Device<Bound>`] guarantees that the device is
+/// still bound to a driver; driver callbacks receive a `Device<Core>`, which dereferences to
+/// `Device<Bound>`.
+impl Device<device::Bound> {
+    /// Returns the maximum speed of the SPI device.
+    #[inline]
+    pub fn max_speed_hz(&self) -> u32 {
+        // SAFETY: By the type invariant of `Self`, `self.as_raw()` is a valid pointer to a
+        // `struct spi_device`.
+        unsafe { (*self.as_raw()).max_speed_hz }
+    }
+
+    /// Returns the number of bits per word of the SPI device.
+    #[inline]
+    pub fn bits_per_word(&self) -> u8 {
+        // SAFETY: By the type invariant of `Self`, `self.as_raw()` is a valid pointer to a
+        // `struct spi_device`.
+        unsafe { (*self.as_raw()).bits_per_word }
+    }
+
+    /// Returns the mode flags of the SPI device.
+    #[inline]
+    pub fn mode(&self) -> u32 {
+        // SAFETY: By the type invariant of `Self`, `self.as_raw()` is a valid pointer to a
+        // `struct spi_device`.
+        unsafe { (*self.as_raw()).mode }
+    }
+
+    /// Executes a sequence of [`Transfer`]s as a single SPI message.
+    ///
+    /// This is the primitive that all I/O methods are built on; it maps to the C `spi_sync()`
+    /// API. The transfers are executed in order with the chip select asserted for the whole
+    /// message.
+    ///
+    /// # Examples
+    ///
+    /// ```ignore
+    /// use kernel::spi::{self, Transfer};
+    ///
+    /// fn read_register(dev: &spi::Device<kernel::device::Bound>, reg: u8) -> Result<u8> {
+    ///     let cmd = [reg];
+    ///     let mut val = [0u8; 1];
+    ///     dev.transfer(&mut [Transfer::write(&cmd), Transfer::read(&mut val)])?;
+    ///     Ok(val[0])
+    /// }
+    /// ```
+    pub fn transfer(&self, transfers: &mut [Transfer<'_>]) -> Result {
+        if transfers.is_empty() {
+            return Err(EINVAL);
+        }
+
+        struct Bounce {
+            /// Only kept alive so that the `tx_buf` pointer stored in the `spi_transfer` below
+            /// stays valid until `spi_sync()` has completed; the transmitted data itself is
+            /// never read back.
+            #[expect(dead_code)]
+            tx: KVec<u8>,
+            rx: KVec<u8>,
+        }
+
+        // `spi_sync()` requires transfer buffers to be DMA-safe, but Rust slices may be
+        // located anywhere (e.g. on the stack), so the data is copied into DMA-safe bounce
+        // buffers.
+        let mut bounces: KVec<Bounce> = KVec::with_capacity(transfers.len(), GFP_KERNEL)?;
+        let mut xfers: KVec<bindings::spi_transfer> =
+            KVec::with_capacity(transfers.len(), GFP_KERNEL)?;
+
+        for t in transfers.iter() {
+            if let (Some(tx), Some(rx)) = (&t.tx, &t.rx) {
+                if tx.len() != rx.len() {
+                    return Err(EINVAL);
+                }
+            }
+
+            let tx_len = t.tx.map_or(0, |buf| buf.len());
+            let rx_len = t.rx.as_deref().map_or(0, |buf| buf.len());
+            let len = tx_len.max(rx_len);
+            if len == 0 || len > u32::MAX as usize {
+                return Err(EINVAL);
+            }
+
+            let tx = t.tx.unwrap_or(&[]);
+            let mut tx_bounce = KVec::with_capacity(tx.len(), GFP_KERNEL)?;
+            tx_bounce.extend_from_slice(tx, GFP_KERNEL)?;
+
+            let mut rx_bounce = KVec::with_capacity(rx_len, GFP_KERNEL)?;
+            rx_bounce.resize(rx_len, 0, GFP_KERNEL)?;
+
+            let xfer = bindings::spi_transfer {
+                tx_buf: if tx_bounce.is_empty() {
+                    core::ptr::null()
+                } else {
+                    tx_bounce.as_ptr().cast()
+                },
+                rx_buf: if rx_bounce.is_empty() {
+                    core::ptr::null_mut()
+                } else {
+                    rx_bounce.as_mut_ptr().cast()
+                },
+                len: len as u32,
+                ..pin_init::zeroed()
+            };
+            xfers.push(xfer, GFP_KERNEL)?;
+            bounces.push(
+                Bounce {
+                    tx: tx_bounce,
+                    rx: rx_bounce,
+                },
+                GFP_KERNEL,
+            )?;
+        }
+
+        let mut msg: bindings::spi_message = pin_init::zeroed();
+
+        // SAFETY: `msg` is a valid `struct spi_message`.
+        unsafe { bindings::spi_message_init(&mut msg) };
+
+        for xfer in xfers.iter_mut() {
+            // SAFETY: `xfer` is a valid `struct spi_transfer` and `msg` has been initialized
+            // by `spi_message_init()` above.
+            unsafe { bindings::spi_message_add_tail(xfer, &mut msg) };
+        }
+
+        // SAFETY: By the type invariant of `Self`, `self.as_raw()` is a valid pointer to a
+        // `struct spi_device`. `msg` and the `struct spi_transfer`s linked into it are valid
+        // for the duration of the call, and `spi_sync()` is synchronous, so they are not
+        // accessed by the C core after it returns.
+        to_result(unsafe { bindings::spi_sync(self.as_raw(), &mut msg) })?;
+
+        for (t, bounce) in transfers.iter_mut().zip(bounces.iter_mut()) {
+            if let Some(rx) = t.rx.as_deref_mut() {
+                rx.copy_from_slice(&bounce.rx);
+            }
+        }
+
+        Ok(())
+    }
+
+    /// Writes the data from `buf` to the SPI device.
+    #[inline]
+    pub fn write(&self, buf: &[u8]) -> Result {
+        self.transfer(&mut [Transfer::write(buf)])
+    }
+
+    /// Reads data from the SPI device into `buf`.
+    #[inline]
+    pub fn read(&self, buf: &mut [u8]) -> Result {
+        self.transfer(&mut [Transfer::read(buf)])
+    }
+
+    /// Writes the data from `write_buf` to the SPI device, then reads data from the SPI device
+    /// into `read_buf`, with the chip select asserted for the whole operation.
+    ///
+    /// This performs the two phases sequentially; to transmit and receive simultaneously, use
+    /// [`Transfer::full_duplex`] with [`Device::transfer`].
+    #[inline]
+    pub fn write_then_read(&self, write_buf: &[u8], read_buf: &mut [u8]) -> Result {
+        self.transfer(&mut [Transfer::write(write_buf), Transfer::read(read_buf)])
+    }
+}
+
 // SAFETY: `Device` is a transparent wrapper of `struct spi_device`.
 // The offset is guaranteed to point to a valid device field inside `Device`.
 unsafe impl<Ctx: device::DeviceContext> device::AsBusDevice<Ctx> for Device<Ctx> {
-- 
2.43.0

