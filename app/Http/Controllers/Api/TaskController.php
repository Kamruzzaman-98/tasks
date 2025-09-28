<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Task;

class TaskController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $tasks=Task::all();

        return response()->json($tasks);
     
    }

    /**
     * Store a newly created resource in storage.
     */
        public function store(Request $request)
    {
        $validated = $request->validate([
            'tasks' => 'required|array|min:2',
            'tasks.*.title' => 'required|string|max:255',
            'tasks.*.description' => 'nullable|string',
        ]);

        $dataToInsert = [];

        foreach ($validated['tasks'] as $task) {
            $dataToInsert[] = [
                'title' => $task['title'],
                'description' => $task['description'] ?? null,
                'created_at' => now(),
                'updated_at' => now(),
            ];
        }

        Task::insert($dataToInsert);

        return response()->json([
            'status' => 'success',
            'message' => 'Tasks Saved Successfully!',
            'inserted_count' => count($dataToInsert),
        ]);
    }


    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        //
    }
}
