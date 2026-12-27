// The publishable key is intentionally public, not a service-role credential.
// This fallback matches the existing staff application and is limited to the project's exact origin.
export const projectUrl='https://ufubyejxybgjfoifqqfz.supabase.co';
export const projectPublishableKey='sb_publishable_1gx6FkcdibZGunR-VT2pGA_ehgeCoxX';
export function browserConfig(rawUrl,rawKey){const url=rawUrl||projectUrl,key=rawKey||projectPublishableKey;if(url!==projectUrl||typeof key!=='string'||!/^sb_publishable_[A-Za-z0-9_-]+$/.test(key))return null;return {url,key}}
