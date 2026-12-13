current_trans = pd.DataFrame(scaler.transform(current), columns=['x', 'y'])
data = []
for i in tqdm(range(len(position))):
tmp = current_trans.copy()
tmp['x1'] = x[i, 0]
tmp['y1'] = x[i, 1]
tmp = tmp.values.flatten().tolist()
data.append(tmp)
data = np.array(data).reshape(-1, 120, 4)
model = keras.models.Sequential()
model.add(keras.layers.LSTM(50, activation='tanh', recurrent_activation='sigmoid', use_bias=True, kernel_initializer='glorot_uniform', recurrent_initializer='orthogonal', bias_initializer='zeros', unit_forget_bias=True, kernel_regularizer=None, recurrent_regularizer=None, bias_regularizer=None, activity_regularizer=None, kernel_constraint=None, recurrent_constraint=None, bias_constraint=None, dropout=0.0, recurrent_dropout=0.0, return_sequences=True)
)
model.add(keras.layers.Dense(1))
# model.add(keras.layers.Reshape((-1,50)))
opt = keras.optimizers.Adam(lr=0.05, beta_1=0.9, beta_2=0.999, epsilon=1e-08)
model.compile(optimizer=opt,
loss=keras.losses.mean_squared_error,
metrics=['mse', 'mae'])
history = model.fit(train_data, train_label, epochs = 100, batch_size=60,shuffle=True)
mse = list(history.history['mse'])
mae = list(history.history['mae'])
metric_df = pd.DataFrame({'index': [i for i in range(len(mse))],
'mse': mse,
'mae': mae})
metric_df.to_csv('./lstm_metric_z.csv', index=False)
model.save('./lstm.h5')
result = model.predict(train_data).reshape(97637, 50)
result_df = pd.DataFrame(result)
