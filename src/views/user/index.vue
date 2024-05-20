<template>
  <div>
    <div class="card-body">
      <div id="example2_wrapper" class="dataTables_wrapper dt-bootstrap4">
        <div class="row">
          <div class="col-sm-12 col-md-6"></div>
          <div class="col-sm-12 col-md-6"></div>
        </div>
        <div class="row">
          <div class="col-sm-12">
            <table id="example2" class="table table-bordered table-hover dataTable dtr-inline"
              aria-describedby="example2_info">
              <thead>
                <tr>
                  <th class="sorting" tabindex="0" aria-controls="example2" rowspan="1" colspan="1"
                    aria-label="Rendering engine: activate to sort column ascending">Name</th>
                  <th class="sorting" tabindex="0" aria-controls="example2" rowspan="1" colspan="1"
                    aria-label="Browser: activate to sort column ascending">firstname</th>
                  <th class="sorting" tabindex="0" aria-controls="example2" rowspan="1" colspan="1"
                    aria-label="Platform(s): activate to sort column ascending">Email</th>
                  <th class="sorting sorting_desc" tabindex="0" aria-controls="example2" rowspan="1" colspan="1"
                    aria-label="Engine version: activate to sort column ascending" aria-sort="descending">City
                  </th>
                  <th class="sorting" tabindex="0" aria-controls="example2" rowspan="1" colspan="1"
                    aria-label="CSS grade: activate to sort column ascending">Address</th>
                </tr>
              </thead>
              <tbody>

                <tr class="odd">
                  <td class="dtr-control" tabindex="0">Webkit</td>
                  <td>Safari 3.0</td>
                  <td>OSX.4+</td>
                  <td class="sorting_1">522.1</td>
                  <td>A</td>
                </tr>
                <tr class="even">
                  <td class="dtr-control" tabindex="0">Webkit</td>
                  <td>iPod Touch / iPhone</td>
                  <td>iPod</td>
                  <td class="sorting_1">420.1</td>
                  <td>A</td>
                </tr>
              </tbody>
              <tfoot>
                <tr>
                  <th rowspan="1" colspan="1">Name</th>
                  <th rowspan="1" colspan="1">Firstname</th>
                  <th rowspan="1" colspan="1">Email</th>
                  <th rowspan="1" colspan="1">City</th>
                  <th rowspan="1" colspan="1">Address</th>
                </tr>
              </tfoot>
            </table>
          </div>
        </div>
       
      </div>
    </div>
  </div>
</template>

<script>
export default {

}
</script>

<style></style>