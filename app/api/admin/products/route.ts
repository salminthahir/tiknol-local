import { NextResponse } from "next/server";
import { prisma } from "@/lib/prisma";
import { supabaseAdmin } from "@/lib/supabaseAdmin";

const VALID_CATEGORIES = ['COFFEE', 'NON-COFFEE', 'SNACK', 'MEALS'];

export const runtime = 'nodejs';

// 1. GET: Dipakai oleh POS & Admin Menu untuk ambil daftar menu terbaru
//    Supports optional ?branchId= for branch-specific pricing
export async function GET(request: Request) {
  try {
    const { searchParams } = new URL(request.url);
    const branchId = searchParams.get('branchId');

    // Build the query dynamically
    const includeConfig = branchId
      ? {
        productBranches: {
          where: { branchId },
          select: { branchId: true, branchPrice: true, isAvailable: true }
        }
      }
      : {
        productBranches: {
          select: { branchId: true, branchPrice: true, isAvailable: true }
        }
      };

    const products = await (prisma as any).product.findMany({
      orderBy: { createdAt: 'desc' },
      include: includeConfig
    });

    // If branchId provided, transform price to use branch-specific override
    if (branchId) {
      const mapped = products.map((p: any) => {
        const pb = p.productBranches?.[0];
        return {
          ...p,
          price: pb?.branchPrice, // NO FALLBACK
          isAvailable: pb?.isAvailable ?? true,
          productBranches: p.productBranches
        };
      });
      return NextResponse.json(mapped);
    }

    return NextResponse.json(products);
  } catch (error: any) {
    console.error("Error fetching products:", String(error));
    const errorMessage = error instanceof Error ? error.message : String(error);
    return NextResponse.json(
      { error: "Gagal mengambil data menu.", details: errorMessage },
      { status: 500 }
    );
  }
}

// 2. POST: Dipakai Admin Menu untuk TAMBAH menu baru
export async function POST(request: Request) {
  try {
    const body = await request.json();

    if (!body.name || !body.price) {
      return NextResponse.json({ error: "Nama dan Harga wajib diisi" }, { status: 400 });
    }

    if (body.category && !VALID_CATEGORIES.includes(body.category)) {
      return NextResponse.json({ error: "Kategori tidak valid" }, { status: 400 });
    }

    const newProduct = await prisma.product.create({
      data: {
        name: body.name,
        price: Number(body.price),
        category: body.category,
        image: body.image || "",
        description: body.description || "",
        hasCustomization: body.hasCustomization || false,
        customizationOptions: body.customizationOptions || null,
      },
    });

    // Create ProductBranch records based on payload OR default to all active branches (safe default)
    try {
      const activeBranches = await (prisma as any).branch.findMany({
        where: { isActive: true },
        select: { id: true }
      });

      if (activeBranches.length > 0) {
        const productBranchesData = activeBranches.map((b: any) => {
          // Check if specific config was sent
          const config = body.productBranches?.find((pb: any) => pb.branchId === b.id);

          return {
            productId: newProduct.id,
            branchId: b.id,
            // Use config if exists, otherwise default to FALSE (fix for showing in all branches)
            isAvailable: config ? config.isAvailable : false,
            branchPrice: config?.branchPrice ? Number(config.branchPrice) : Number(body.price) // Use body.price as pre-fill default
          };
        });

        await (prisma as any).productBranch.createMany({
          data: productBranchesData,
          skipDuplicates: true
        });
      }
    } catch (branchErr) {
      console.warn("Could not create ProductBranch records:", branchErr);
    }

    return NextResponse.json(newProduct);
  } catch (error) {
    console.error(error);
    return NextResponse.json({ error: "Gagal tambah menu" }, { status: 500 });
  }
}

// 3. PUT: Untuk Edit Menu / Ganti Status Ready / Set Branch Price
export async function PUT(request: Request) {
  try {
    const body = await request.json();
    const { id, branchId, branchPrice, ...data } = body;

    // If updating branch-specific price
    if (branchId !== undefined) {
      await (prisma as any).productBranch.upsert({
        where: {
          productId_branchId: { productId: id, branchId }
        },
        update: {
          branchPrice: branchPrice !== null && branchPrice !== undefined ? Number(branchPrice) : 0, // Should be passed by frontend
          isAvailable: data.isAvailable !== undefined ? data.isAvailable : true
        },
        create: {
          productId: id,
          branchId,
          branchPrice: branchPrice !== null && branchPrice !== undefined ? Number(branchPrice) : 0,
          isAvailable: data.isAvailable !== undefined ? data.isAvailable : true
        }
      });

      // NO LONGER UPDATING BASE PRODUCT FIELDS HERE TO PREVENT CONTAMINATION

      const updated = await (prisma as any).product.findUnique({
        where: { id },
        include: {
          productBranches: {
            select: { branchId: true, branchPrice: true, isAvailable: true }
          }
        }
      });

      return NextResponse.json(updated);
    }

    // Standard product update (no branch context)
    if (data.category && !VALID_CATEGORIES.includes(data.category)) {
      return NextResponse.json({ error: "Kategori tidak valid" }, { status: 400 });
    }

    // Handle Orphan Image Deletion
    let oldImageToDelete: string | null = null;
    if (data.image !== undefined) { // Only checking if image is part of the update payload
        const oldProduct = await prisma.product.findUnique({
            where: { id },
            select: { image: true }
        });
        
        // If there is an old image, and it's different from the new image, delete it
        if (oldProduct?.image && oldProduct.image !== data.image) {
            oldImageToDelete = oldProduct.image;
        }
    }

    // Remove fields that are NOT direct Product model columns
    const { isAvailable, productBranches, ...productData } = data;

    const updatedProduct = await prisma.product.update({
      where: { id },
      data: productData,
    });

    // If productBranches were sent, update them separately (delete old + create new)
    if (Array.isArray(productBranches) && productBranches.length > 0) {
      await (prisma as any).productBranch.deleteMany({
        where: { productId: id }
      });
      await (prisma as any).productBranch.createMany({
        data: productBranches.map((pb: any) => ({
          productId: id,
          branchId: pb.branchId,
          isAvailable: pb.isAvailable ?? true,
          branchPrice: pb.branchPrice ? Number(pb.branchPrice) : 0, // required field now
        })),
        skipDuplicates: true,
      });
    }

    // Delete the old image from Supabase Storage asynchronously if needed
    if (oldImageToDelete) {
        try {
            const urlParts = oldImageToDelete.split('/');
            const filename = urlParts[urlParts.length - 1];
            if (filename) {
                console.log(`[Products API] Deleting orphan image: ${filename}`);
                await supabaseAdmin.storage.from('product-images').remove([filename]);
            }
        } catch (storageErr) {
            console.error("[Products API] Failed to delete orphan image:", storageErr);
        }
    }

    return NextResponse.json(updatedProduct);
  } catch (error: any) {
    if (error.code === 'P2025') {
       return NextResponse.json({ error: "Produk tidak ditemukan." }, { status: 404 });
    }
    console.error("Error updating product:", error);
    return NextResponse.json({ error: "Gagal update" }, { status: 500 });
  }
}

export async function DELETE(request: Request) {
  try {
    const { id } = await request.json();
    
    // Fetch product to get the image URL before deleting
    const product = await prisma.product.findUnique({
        where: { id },
        select: { image: true }
    });

    await prisma.product.delete({ where: { id } });

    // Delete image from Supabase Storage
    if (product?.image) {
        try {
            const urlParts = product.image.split('/');
            const filename = urlParts[urlParts.length - 1];
            if (filename) {
                console.log(`[Products API] Deleting image for deleted product: ${filename}`);
                await supabaseAdmin.storage.from('product-images').remove([filename]);
            }
        } catch (storageErr) {
            console.error("[Products API] Failed to delete image:", storageErr);
        }
    }

    return NextResponse.json({ success: true });
  } catch (error: any) {
    if (error.code === 'P2025') {
       return NextResponse.json({ error: "Produk tidak ditemukan atau sudah dihapus." }, { status: 404 });
    }
    console.error("Error deleting product:", error);
    return NextResponse.json({ error: "Gagal hapus" }, { status: 500 });
  }
}