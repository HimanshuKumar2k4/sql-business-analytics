import unittest
import pandas as pd
from run import make_sales,clean_sales,retail,sql_cases
class TestProject(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.raw=make_sales();cls.df=clean_sales(cls.raw)
    def test_sql_reconcile(self):
       results=sql_cases(self.df); metrics,*_=retail(self.df)
       self.assertEqual(len(results),5)
       self.assertAlmostEqual(results["monthly_revenue"].revenue.sum(),metrics["revenue"],places=2)
       self.assertAlmostEqual(results["category_profit"].gross_profit.sum(),metrics["gross_profit"],places=2)
       self.assertEqual(results["regional_aov"].orders.sum(),metrics["orders"])
       self.assertTrue(pd.isna(results["monthly_revenue"].iloc[0].mom_pct))
       self.assertTrue(results["category_rank"].groupby("region").revenue_rank.min().eq(1).all())
