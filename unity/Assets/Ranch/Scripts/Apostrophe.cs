using System.Collections.Generic;
using System.Text;

namespace Ranch
{
    /// <summary>
    /// Proper apostrophes in every word the game shows (user, Dec 29, 2026: "Proper apostrophes", "Alexis’ Farm, for example", B1925):
    /// the curly ’ for the typewriter's ', and only the apostrophe after a name that ends in s ("Wes’ Tack", not "Wes's Tack").
    /// RanchHud's labels, buttons and notices and every plate and board pass their words through here as they are drawn, so names in
    /// the code, the saves and the world's data keep the plain ' and still match each other. The painted signs do the same in
    /// Tools/world.
    /// </summary>
    public static class Apostrophe
    {
        static readonly Dictionary<string, string> done = new Dictionary<string, string>();

        public static string Curl(string text)
        {
            if (string.IsNullOrEmpty(text) || text.IndexOf('\'') < 0) return text;
            if (done.TryGetValue(text, out string s)) return s;
            var b = new StringBuilder(text.Length);
            for (int i = 0; i < text.Length; i++)
            {
                char c = text[i], was = i > 0 ? text[i - 1] : ' ', next = i + 1 < text.Length ? text[i + 1] : ' ';
                if (c != '\'') { b.Append(c); continue; }
                if (char.IsDigit(was) && !char.IsLetter(next)) { b.Append(c); continue; }                  // 12' is a length
                if (char.IsWhiteSpace(was) || was == '(' || was == '"') { b.Append(char.IsLetter(next) ? '‘' : c); continue; }
                b.Append('’');
                if (was == 's' && next == 's' && (i + 2 >= text.Length || !char.IsLetterOrDigit(text[i + 2])) && Name(text, i - 1)) i++;
            }
            if (done.Count > 600) done.Clear();
            return done[text] = b.ToString();
        }

        /// <summary>True when the word that ends here starts with a capital, as a name does.</summary>
        static bool Name(string text, int end)
        {
            int i = end;
            while (i > 0 && char.IsLetter(text[i - 1])) i--;
            return char.IsUpper(text[i]);
        }
    }
}
