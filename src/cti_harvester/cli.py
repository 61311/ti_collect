import typer
from rich import print

app = typer.Typer(help="CTI Report Harvester CLI")

@app.command()
def init():
    """Initialize folders and configs."""
    print("[bold green]Initialized project structure[/bold green]")

@app.command()
def search(vendor: str = "all", limit: int = 50):
    """Search vendor sites for PDFs."""
    print(f"[cyan]Searching for vendor={vendor}, limit={limit}[/cyan]")

@app.command()
def fetch():
    """Fetch PDFs from search results."""
    print("[cyan]Fetching PDFs...[/cyan]")

@app.command()
def extract():
    """Extract text from PDFs."""
    print("[cyan]Extracting text...[/cyan]")

@app.command()
def build_corpus():
    """Build deduped corpus.jsonl."""
    print("[cyan]Building corpus...[/cyan]")

if __name__ == "__main__":
    app()
