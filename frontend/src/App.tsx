import { useState } from "react";

function App() {
  const [query, setQuery] = useState("");
  const [result, setResult] = useState<{ message: string } | null>(null);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setLoading(true);
    setError(null);
    setResult(null);

    try {
      const response = await fetch("/api/hello", {
        method: "GET",
        headers: { "Content-Type": "application/json" },
      });

      const data = await response.json();

      if (!response.ok) {
        throw new Error(data.error || "Request failed");
      }

      setResult(data);
    } catch (err) {
      setError(err instanceof Error ? err.message : "Something went wrong");
    } finally {
      setLoading(false);
    }
  };
  console.log({ result });
  return (
    <div style={styles.container}>
      <h1 style={styles.title}>Pokemon Query</h1>

      <form onSubmit={handleSubmit} style={styles.form}>
        <input
          type="text"
          value={query}
          onChange={(e) => setQuery(e.target.value)}
          placeholder="Ask a question about Pokemon..."
          style={styles.input}
        />
        <button
          type="submit"
          disabled={loading || !query.trim()}
          style={styles.button}
        >
          {loading ? "Loading..." : "Submit"}
        </button>
      </form>

      {error && <div style={styles.error}>{error}</div>}
      {result && <div>{result.message}</div>}
    </div>
  );
}

const styles: Record<string, React.CSSProperties> = {
  container: {
    maxWidth: 800,
    margin: "0 auto",
    padding: 24,
    fontFamily: "system-ui, sans-serif",
  },
  title: {
    fontSize: 28,
    marginBottom: 24,
  },
  form: {
    display: "flex",
    gap: 12,
    marginBottom: 24,
  },
  input: {
    flex: 1,
    padding: "12px 16px",
    fontSize: 16,
    border: "1px solid #ccc",
    borderRadius: 6,
  },
  button: {
    padding: "12px 24px",
    fontSize: 16,
    backgroundColor: "#3b82f6",
    color: "white",
    border: "none",
    borderRadius: 6,
    cursor: "pointer",
  },
  error: {
    padding: 16,
    backgroundColor: "#fee2e2",
    color: "#dc2626",
    borderRadius: 6,
    marginBottom: 16,
  },
  result: {
    backgroundColor: "#f3f4f6",
    borderRadius: 6,
    padding: 16,
    overflow: "auto",
  },
  pre: {
    margin: 0,
    whiteSpace: "pre-wrap",
    wordBreak: "break-word",
  },
};

export default App;
