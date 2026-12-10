import { VisualiserPage, visualiserMetadata } from "@/views/VisualiserView";

/** The kitchen visualiser in this edition. The page itself is src/views/VisualiserView. */
export const metadata = visualiserMetadata("en");

export default function Page() {
  return <VisualiserPage locale="en" />;
}
