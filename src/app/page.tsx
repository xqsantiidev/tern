export default function Home() {
  return (
    <main className="flex min-h-screen flex-col items-center justify-center p-24">
      <div className="z-10 max-w-5xl w-full items-center justify-between font-mono text-sm flex flex-col gap-8">
        <h1 className="text-4xl font-bold tracking-tight text-foreground">
          Tern
        </h1>
        <p className="text-lg text-muted-foreground text-center max-w-prose">
          Internship command center for students of every major. 
          The foundation is ready.
        </p>
        <div className="flex gap-4">
          <div className="px-4 py-2 bg-surface border border-border rounded-md shadow-1">
            Surface 1
          </div>
          <div className="px-4 py-2 bg-surface-2 border border-border rounded-md shadow-2">
            Surface 2
          </div>
          <div className="px-4 py-2 bg-accent text-accent-foreground rounded-md shadow-3">
            Accent
          </div>
        </div>
        <div className="grid grid-cols-2 gap-4 mt-8">
          <div className="p-4 rounded-lg bg-success/10 text-success border border-success/20 text-center">
            Success
          </div>
          <div className="p-4 rounded-lg bg-danger/10 text-danger border border-danger/20 text-center">
            Danger
          </div>
          <div className="p-4 rounded-lg bg-warning/10 text-warning border border-warning/20 text-center">
            Warning
          </div>
          <div className="p-4 rounded-lg bg-info/10 text-info border border-info/20 text-center">
            Info
          </div>
        </div>
      </div>
    </main>
  );
}
