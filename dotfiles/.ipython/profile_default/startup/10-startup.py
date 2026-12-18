try:
    import numpy as np
except ModuleNotFoundError:
    pass

get_ipython().run_line_magic("load_ext", "autoreload")
get_ipython().run_line_magic("autoreload", "2")
