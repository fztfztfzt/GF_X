using cfg;
using Luban;
using System.IO;
using UnityEngine;

public class DataManager
{
    public static Tables GlobalTables;
    public DataManager()
    {
        GlobalTables = new cfg.Tables(LoadByteBuf);
        GF.Log("== load succ==");
    }


    private static ByteBuf LoadByteBuf(string file)
    {
        return new ByteBuf(File.ReadAllBytes($"{Application.dataPath}/../../GenerateDatas/bytes/{file}.bytes"));
    }
}
