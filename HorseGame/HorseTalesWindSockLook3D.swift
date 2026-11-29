import SceneKit
import UIKit

/// Soft HT WindSock accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWindSockLook3D {

    static func applyAll(on root: SCNNode) {
        addWindSockTube(on: root)
        addWindSockPole(on: root)
        addWindSockRing(on: root)
        addWindSockStripes(on: root)
        addWindSockVane(on: root)
        addWindSockPlate(on: root)
        addWindSockBolts(on: root)
        addWindSockFlag(on: root)
        addWindSockCable(on: root)
        addWindSockLight(on: root)
        addWindSockBase(on: root)
        addWindSockShadow(on: root)
        polishWindSockMaterials(on: root)
    }

    private static func addWindSockTube(on root: SCNNode) {
        if root.childNode(withName: "htWindSockTube", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWindSockTube"
        let p = WorldCoords3D.place(.pasture)
        let t = GeometryKit3D.windSockTube()
        t.position = SCNVector3(p.x + 2.0, 2.0, p.z - 0.5)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addWindSockPole(on root: SCNNode) {
        if root.childNode(withName: "htWindSockPole", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWindSockPole"
        let p = WorldCoords3D.place(.pasture)
        let p2 = GeometryKit3D.windSockPole()
        p2.position = SCNVector3(p.x + 2.0, 1.25, p.z - 0.5)
        group.addChildNode(p2)
        root.addChildNode(group)
    }

    private static func addWindSockRing(on root: SCNNode) {
        if root.childNode(withName: "htWindSockRing", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWindSockRing"
        let p = WorldCoords3D.place(.pasture)
        let r = GeometryKit3D.windSockRing()
        r.position = SCNVector3(p.x + 2.15, 2.0, p.z - 0.5)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addWindSockStripes(on root: SCNNode) {
        if root.childNode(withName: "htWindSockStripes", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWindSockStripes"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let s = GeometryKit3D.windSockStripe(index: i)
            s.position = SCNVector3(p.x + 2.3 + Float(i) * 0.15, 2.0, p.z - 0.5)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addWindSockVane(on root: SCNNode) {
        if root.childNode(withName: "htWindSockVane", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWindSockVane"
        let p = WorldCoords3D.place(.pasture)
        let v = GeometryKit3D.windSockVane()
        v.position = SCNVector3(p.x + 2.0, 2.5, p.z - 0.5)
        group.addChildNode(v)
        root.addChildNode(group)
    }

    private static func addWindSockPlate(on root: SCNNode) {
        if root.childNode(withName: "htWindSockPlate", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWindSockPlate"
        let p = WorldCoords3D.place(.pasture)
        let p2 = GeometryKit3D.windSockBasePlate()
        p2.position = SCNVector3(p.x + 2.0, 0.04, p.z - 0.5)
        group.addChildNode(p2)
        root.addChildNode(group)
    }

    private static func addWindSockBolts(on root: SCNNode) {
        if root.childNode(withName: "htWindSockBolts", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWindSockBolts"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.windSockBolt(index: i)
            let a = Float(i) * 2.1
            b.position = SCNVector3(p.x + 2.0 + cos(a) * 0.15, 0.08, p.z - 0.5 + sin(a) * 0.15)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addWindSockFlag(on root: SCNNode) {
        if root.childNode(withName: "htWindSockFlag", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWindSockFlag"
        let p = WorldCoords3D.place(.pasture)
        let f = GeometryKit3D.windSockFlag()
        f.position = SCNVector3(p.x + 2.15, 2.4, p.z - 0.5)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addWindSockCable(on root: SCNNode) {
        if root.childNode(withName: "htWindSockCable", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWindSockCable"
        let p = WorldCoords3D.place(.pasture)
        let c = GeometryKit3D.windSockCable()
        c.position = SCNVector3(p.x + 2.3, 1.5, p.z - 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addWindSockLight(on root: SCNNode) {
        if root.childNode(withName: "htWindSockLight", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWindSockLight"
        let p = WorldCoords3D.place(.pasture)
        let l = GeometryKit3D.windSockLight()
        l.position = SCNVector3(p.x + 2.0, 2.55, p.z - 0.5)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addWindSockBase(on root: SCNNode) {
        if root.childNode(withName: "htWindSockBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWindSockBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.windSockBase()
        b.position = SCNVector3(p.x + 2.0, 0.01, p.z - 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addWindSockShadow(on root: SCNNode) {
        if root.childNode(withName: "htWindSockShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWindSockShadow"
        let p = WorldCoords3D.place(.pasture)
        let sh = GeometryKit3D.windSockShadow()
        sh.position = SCNVector3(p.x + 2.0, 0.005, p.z - 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishWindSockMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
