import { supabase } from '@/lib/supabase/client'
import { AuditLog } from '@/types/database.types'

export class AuditService {
  static async log(params: {
    action: string
    resource_type: string
    resource_id?: string
    metadata?: Record<string, any>
  }) {
    try {
      const { data: { user } } = await supabase.auth.getUser()

      if (!user) return

      const { error } = await supabase.from('audit_logs').insert({
        user_id: user.id,
        action: params.action,
        resource_type: params.resource_type,
        resource_id: params.resource_id,
        metadata: params.metadata,
      })

      if (error) {
        console.error('Audit log error:', error)
      }
    } catch (err) {
      console.error('Audit log exception:', err)
    }
  }

  static async logView(resource_type: string, resource_id: string) {
    await this.log({
      action: 'view',
      resource_type,
      resource_id,
    })
  }

  static async logCreate(resource_type: string, resource_id: string, metadata?: Record<string, any>) {
    await this.log({
      action: 'create',
      resource_type,
      resource_id,
      metadata,
    })
  }

  static async logUpdate(resource_type: string, resource_id: string, metadata?: Record<string, any>) {
    await this.log({
      action: 'update',
      resource_type,
      resource_id,
      metadata,
    })
  }

  static async logDelete(resource_type: string, resource_id: string) {
    await this.log({
      action: 'delete',
      resource_type,
      resource_id,
    })
  }

  static async getAuditLogs(filters?: {
    user_id?: string
    resource_type?: string
    resource_id?: string
    action?: string
    limit?: number
  }): Promise<AuditLog[]> {
    let query = supabase
      .from('audit_logs')
      .select('*')
      .order('created_at', { ascending: false })

    if (filters?.user_id) {
      query = query.eq('user_id', filters.user_id)
    }
    if (filters?.resource_type) {
      query = query.eq('resource_type', filters.resource_type)
    }
    if (filters?.resource_id) {
      query = query.eq('resource_id', filters.resource_id)
    }
    if (filters?.action) {
      query = query.eq('action', filters.action)
    }
    if (filters?.limit) {
      query = query.limit(filters.limit)
    }

    const { data, error } = await query

    if (error) {
      console.error('Error fetching audit logs:', error)
      return []
    }

    return data as AuditLog[]
  }
}
