def ensure_installed(package):
    """
    Import a module, installing it with micromamba if necessary.
    
    Parameters:
    -----------
    package: str
        The name of the package to install (e.g., 'numpy', 'scikit-learn')
    
    Returns:
    --------
    None
    
    Example:
    --------
    ensure_installed('pandas')
    ensure_installed('numpy')
    """
    import importlib.util
    import subprocess
    if importlib.util.find_spec(package) is None:
        print(f"Installing {package} and it's dependencies")
        subprocess.check_call(["micromamba", "install", "-y", package, "-p", "./testenv"])
        print(f"{package} installed successfully")
    else:
        print(f"{package} is already installed")