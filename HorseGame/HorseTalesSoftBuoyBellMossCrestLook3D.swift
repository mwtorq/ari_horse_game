import SceneKit
import UIKit

/// Soft HT SoftBuoyBellMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuoyBellMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEtqBlooms(on: root)
        addEtqStems(on: root)
        addEtqLeaves(on: root)
        addEtqBees(on: root)
        addEtqDew(on: root)
        addEtqGrass(on: root)
        addEtqButterfly(on: root)
        addEtqStone(on: root)
        addEtqSoil(on: root)
        addEtqCloth(on: root)
        addEtqBase(on: root)
        addEtqShadow(on: root)
        polishSoftBuoyBellMossCrestMaterials(on: root)
    }

    private static func addEtqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEtqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtqBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuoyBellMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEtqStems(on root: SCNNode) {
        if root.childNode(withName: "htEtqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtqStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuoyBellMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEtqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEtqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtqLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuoyBellMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEtqBees(on root: SCNNode) {
        if root.childNode(withName: "htEtqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtqBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuoyBellMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEtqDew(on root: SCNNode) {
        if root.childNode(withName: "htEtqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtqDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuoyBellMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEtqGrass(on root: SCNNode) {
        if root.childNode(withName: "htEtqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtqGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuoyBellMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEtqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEtqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtqButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuoyBellMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEtqStone(on root: SCNNode) {
        if root.childNode(withName: "htEtqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtqStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuoyBellMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEtqSoil(on root: SCNNode) {
        if root.childNode(withName: "htEtqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtqSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBuoyBellMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEtqCloth(on root: SCNNode) {
        if root.childNode(withName: "htEtqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtqCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBuoyBellMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEtqBase(on root: SCNNode) {
        if root.childNode(withName: "htEtqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtqBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBuoyBellMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEtqShadow(on root: SCNNode) {
        if root.childNode(withName: "htEtqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEtqShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBuoyBellMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuoyBellMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
