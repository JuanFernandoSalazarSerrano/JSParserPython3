#!/usr/bin/env python
from setuptools import setup, find_packages

setup(
    name='JSParser',
    version='2.0',
    packages=find_packages(),
    description="Parse JavaScript files for URL paths using SSRF protection",
    long_description=open('README.md').read(),
    author='Ben Sadeghipour',
    url='https://github.com/nahamsec/JSParser',
    python_requires='>=3.8',
    install_requires=[
        'tornado>=6.3.0',
        'jsbeautifier>=1.14.9',
        'netaddr>=0.10.1',
        'pycurl>=7.45.2',
        'beautifulsoup4>=4.12.2',
    ],
)
