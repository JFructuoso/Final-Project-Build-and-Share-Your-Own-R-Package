
\name{remove_whitespace}
\alias{remove_whitespace}
\title{Remove Excess Whitespace}
\usage{
remove_whitespace(x)
}
\arguments{
\item{x}{A character vector.}
}
\value{
A character vector with clean whitespace.
}
\description{
Removes leading/trailing whitespace and reduces multiple internal
spaces, tabs, and newlines to a single space.
}
\examples{
remove_whitespace("  This \n has   too \t much space. ")
}
