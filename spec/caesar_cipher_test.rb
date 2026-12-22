require_relative '../caesar-cipher'

describe '#caesar_cipher' do
  context 'when decoding one word' do
    subject(:word) { String.new('word') }
    it 'works with small positive shift' do
      small_shift = 5
      correct = 'btwi'
      expect(caesar_cipher(word, small_shift)).to eql(correct)
    end
    it 'works with large positive shift' do
      large_shift = 55
      correct = 'zrug'
      expect(caesar_cipher(word, large_shift)).to eql(correct)
    end
    it 'works with small negative shift' do
      small_shift = -2
      correct = 'umpb'
      expect(caesar_cipher(word, small_shift)).to eql(correct)
    end
    it 'works with large negative shift' do
      large_shift = -30
      correct = 'sknz'
      expect(caesar_cipher(word, large_shift)).to eql(correct)
    end
  end
  context 'when working with multiple words with nonchar symbols' do
    subject(:expression) { String.new('%&AsDF *ghj*U')}
    it 'works with small positive shift' do
      small_shift = 5
      correct = '%&FxIK *lmo*Z'
      expect(caesar_cipher(expression, small_shift)).to eql(correct)
    end
    it 'works with large negative shift' do
      large_shift = -80
      correct = '%&YqBD *efh*S'
      expect(caesar_cipher(expression, large_shift)).to eql(correct)
    end
  end
end