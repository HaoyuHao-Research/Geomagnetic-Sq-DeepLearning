model = keras.models.Sequential()
model.add(keras.layers.Conv2D(filters=100, kernel_size=(2, 6), strides=(1, 3), padding='valid'))
model.add(keras.layers.Conv2D(filters=100, kernel_size=(3, 3), strides=(1, 1), padding='valid'))
model.add(keras.layers.Flatten())
model.add(keras.layers.Dense(50))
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
metric_df.to_csv('./cnn_metric_z.csv', index=False)

