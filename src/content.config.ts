import { defineCollection } from 'astro:content';
import { glob } from 'astro/loaders';
import { z } from 'astro/zod';

const posts = defineCollection({
	loader: glob({ pattern: '**/*.md', base: './src/content/posts' }),
	schema: z.object({
		title: z.string(),
		date: z.coerce.date(),
		description: z.string().optional(),
		// Day number in the December music challenge (1–30). Omit for regular posts.
		day: z.number().int().min(1).max(30).optional(),
		// Path under /public, e.g. "/media/day-02.mp4"
		video: z.string().optional(),
		draft: z.boolean().default(false),
	}),
});

export const collections = { posts };
