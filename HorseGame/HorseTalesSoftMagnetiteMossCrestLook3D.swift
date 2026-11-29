import SceneKit
import UIKit

/// Soft HT SoftMagnetiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMagnetiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYiaBlooms(on: root)
        addYiaStems(on: root)
        addYiaLeaves(on: root)
        addYiaBees(on: root)
        addYiaDew(on: root)
        addYiaGrass(on: root)
        addYiaButterfly(on: root)
        addYiaStone(on: root)
        addYiaSoil(on: root)
        addYiaCloth(on: root)
        addYiaBase(on: root)
        addYiaShadow(on: root)
        polishSoftMagnetiteMossCrestMaterials(on: root)
    }

    private static func addYiaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYiaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiaBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMagnetiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYiaStems(on root: SCNNode) {
        if root.childNode(withName: "htYiaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiaStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMagnetiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYiaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYiaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiaLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMagnetiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYiaBees(on root: SCNNode) {
        if root.childNode(withName: "htYiaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiaBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMagnetiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYiaDew(on root: SCNNode) {
        if root.childNode(withName: "htYiaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiaDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMagnetiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYiaGrass(on root: SCNNode) {
        if root.childNode(withName: "htYiaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiaGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMagnetiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYiaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYiaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiaButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMagnetiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYiaStone(on root: SCNNode) {
        if root.childNode(withName: "htYiaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiaStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMagnetiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYiaSoil(on root: SCNNode) {
        if root.childNode(withName: "htYiaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiaSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMagnetiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYiaCloth(on root: SCNNode) {
        if root.childNode(withName: "htYiaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiaCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMagnetiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYiaBase(on root: SCNNode) {
        if root.childNode(withName: "htYiaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiaBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMagnetiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYiaShadow(on root: SCNNode) {
        if root.childNode(withName: "htYiaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYiaShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMagnetiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMagnetiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
