import SceneKit
import UIKit

/// Soft HT SoftOysterSpawnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOysterSpawnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPXBlooms(on: root)
        addDPXStems(on: root)
        addDPXLeaves(on: root)
        addDPXBees(on: root)
        addDPXDew(on: root)
        addDPXGrass(on: root)
        addDPXButterfly(on: root)
        addDPXStone(on: root)
        addDPXSoil(on: root)
        addDPXCloth(on: root)
        addDPXBase(on: root)
        addDPXShadow(on: root)
        polishSoftOysterSpawnMossCrestMaterials(on: root)
    }

    private static func addDPXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softOysterSpawnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPXStems(on root: SCNNode) {
        if root.childNode(withName: "htDPXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softOysterSpawnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softOysterSpawnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPXBees(on root: SCNNode) {
        if root.childNode(withName: "htDPXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softOysterSpawnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPXDew(on root: SCNNode) {
        if root.childNode(withName: "htDPXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softOysterSpawnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softOysterSpawnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softOysterSpawnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPXStone(on root: SCNNode) {
        if root.childNode(withName: "htDPXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softOysterSpawnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softOysterSpawnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softOysterSpawnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPXBase(on root: SCNNode) {
        if root.childNode(withName: "htDPXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softOysterSpawnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softOysterSpawnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOysterSpawnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
