using System;
using System.Collections.Generic;
using SonicRetro.SonLVL.API;

namespace SCECustomLayout
{
	public class SCECustomLayout : LayoutFormatSeparate
	{
		private void ReadLayoutInternal(byte[] rawdata, ref ushort[,] layout)
		{
			int width = ByteConverter.ToUInt16(rawdata, 0);
			int height = Math.Min((int)ByteConverter.ToUInt16(rawdata, 2), MaxSize.Height);
			layout = new ushort[width, height];

			for (int row = 0; row < height; row++)
			{
				ushort rowPtr = ByteConverter.ToUInt16(rawdata, 4 + (row * 2));
				if (rowPtr != 0)
				{
					for (int col = 0; col < width; col++)
						layout[col, row] = ByteConverter.ToUInt16(rawdata, rowPtr + (col * 2));
				}
			}
		}

		private void WriteLayoutInternal(ushort[,] layout, out byte[] rawdata)
		{
			List<byte> tmp = new List<byte>();
			ushort width = (ushort)layout.GetLength(0);
			ushort height = (ushort)layout.GetLength(1);
			ushort dto = (ushort)(4 + (MaxSize.Height * 2));

			tmp.AddRange(ByteConverter.GetBytes(width));
			tmp.AddRange(ByteConverter.GetBytes(height));

			for (int row = 0; row < MaxSize.Height; row++)
			{
				if (row < height)
					tmp.AddRange(ByteConverter.GetBytes((ushort)(dto + (row * width * 2))));
				else
					tmp.AddRange(new byte[2]);
			}

			for (int row = 0; row < height; row++)
				for (int col = 0; col < width; col++)
					tmp.AddRange(ByteConverter.GetBytes(layout[col, row]));

			rawdata = tmp.ToArray();
		}

		public override void ReadFG(byte[] rawdata, LayoutData layout)
		{
			ReadLayoutInternal(rawdata, ref layout.FGLayout);
		}

		public override void ReadBG(byte[] rawdata, LayoutData layout)
		{
			ReadLayoutInternal(rawdata, ref layout.BGLayout);
		}

		public override void WriteFG(LayoutData layout, out byte[] rawdata)
		{
			WriteLayoutInternal(layout.FGLayout, out rawdata);
		}

		public override void WriteBG(LayoutData layout, out byte[] rawdata)
		{
			WriteLayoutInternal(layout.BGLayout, out rawdata);
		}

		public override bool IsResizable { get { return true; } }

		public override System.Drawing.Size MaxSize { get { return new System.Drawing.Size(512, 512); } }

		public override System.Drawing.Size DefaultSize { get { return new System.Drawing.Size(256, 32); } }
	}
}
