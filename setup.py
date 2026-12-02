"""
Setup-Skript für RPG-OS
"""

from setuptools import setup, find_packages

setup(
    name="rpg-os",
    version="1.0.0a0",
    author="Kjeld76",
    author_email="kjeld76@example.com",
    description="A D&D 5e-themed RPG Operating System with kernel-level spell commands",
    long_description=open("README.md").read(),
    long_description_content_type="text/markdown",
    url="https://github.com/Kjeld76/rpg-os",
    project_urls={
        "Bug Tracker": "https://github.com/Kjeld76/rpg-os/issues",
        "Documentation": "https://github.com/Kjeld76/rpg-os/wiki",
        "Source Code": "https://github.com/Kjeld76/rpg-os",
    },
    classifiers=[
        "Development Status :: 3 - Alpha",
        "Intended Audience :: Developers",
        "License :: OSI Approved :: MIT License",
        "Operating System :: OS Independent",
        "Programming Language :: Python :: 3",
        "Programming Language :: Python :: 3.11",
        "Programming Language :: Python :: 3.12",
        "Topic :: Games/Entertainment",
        "Topic :: Software Development :: Libraries :: Python Modules",
    ],
    packages=find_packages(),
    include_package_data=True,
    install_requires=[],
    entry_points={
        "console_scripts": [
            "rpg-os=src.shell.main:main",
        ],
    },
    python_requires=">=3.11",
    extras_require={
        "dev": [
            "pytest>=7.0",
            "black>=23.0",
            "flake8>=6.0",
        ],
    },
    package_data={
        "src.kernel": ["*.c", "*.h", "*.ld", "Makefile", "mkiso.py"],
    },
    data_files=[
        ("", ["LICENSE", "CHANGELOG.md"]),
    ],
)
