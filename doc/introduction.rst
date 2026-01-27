#########################
README for sphinx-docrefs
#########################

A Sphinx extension for documentation item traceability.

Overview
========

This module provides the following sphinx directives:

- doc-info
- doc-item
- doc-crossref

doc-info
--------

This is placed at the top of a document:

.. code-block::

   .. doc-info:: <Document title>
      :typeid: <doc-type>

   Rest of document follows here...

The document title will be inserted as a document heading, that is, as if it was written like this:

.. code-block::

   ##############
   Document title
   ##############

The first part of all doc-item-ids must be the `doc-type` specified in the doc-info.

doc-item
--------

This is placed below the section heading for a documentation item:

.. code-block::

   This is the heading
   -------------------
   .. doc-item:: <doc-item-id>
      :needs: <doc-type-list>
      :covers: <doc-item-id-list>
      :refers: <doc-item-id-list>

   Here comes the rest of the section...

doc-crossref
------------

This inserts a cross reference table:

.. code-block::

   .. doc-crossref::

Documentation item ID grammar
-----------------------------

.. code-block:: bnf

   doc-type ::= <alphabetic character>+
   doc-type-list ::= doc-type [',' doc-type-list]

   base-id ::= <alphanumeric character>+
   base-id-list ::= base-id [',' base-id-list]

   revision ::= <numeric character>+

   doc-item-id ::= doc-type '~' base-id '~' revision
