import AccountAccessWorkspace from '@/components/live-access/AccountAccessWorkspace';
export const dynamic='force-dynamic';
export const metadata={title:'内部人员账号与职责 | 智点未来',robots:{index:false,follow:false}};
export default function Page(props:{params:Promise<{locale:string}>}){return <AccountAccessWorkspace {...props} internal/>;}
