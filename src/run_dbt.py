import sys

from dbt.cli.main import dbtRunner
from dotenv import load_dotenv

load_dotenv()
options = ["--project-dir", "transform", "--profiles-dir", "transform"]
result = dbtRunner().invoke(sys.argv[1:] + options)
sys.exit(0 if result.success else 1)