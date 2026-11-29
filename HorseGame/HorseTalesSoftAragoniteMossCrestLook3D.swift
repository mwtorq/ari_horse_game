import SceneKit
import UIKit

/// Soft HT SoftAragoniteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAragoniteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRiaBlooms(on: root)
        addRiaStems(on: root)
        addRiaLeaves(on: root)
        addRiaBees(on: root)
        addRiaDew(on: root)
        addRiaGrass(on: root)
        addRiaButterfly(on: root)
        addRiaStone(on: root)
        addRiaSoil(on: root)
        addRiaCloth(on: root)
        addRiaBase(on: root)
        addRiaShadow(on: root)
        polishSoftAragoniteMossCrestMaterials(on: root)
    }

    private static func addRiaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRiaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRiaBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softAragoniteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRiaStems(on root: SCNNode) {
        if root.childNode(withName: "htRiaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRiaStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softAragoniteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRiaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRiaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRiaLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softAragoniteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRiaBees(on root: SCNNode) {
        if root.childNode(withName: "htRiaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRiaBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softAragoniteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRiaDew(on root: SCNNode) {
        if root.childNode(withName: "htRiaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRiaDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softAragoniteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRiaGrass(on root: SCNNode) {
        if root.childNode(withName: "htRiaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRiaGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softAragoniteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRiaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRiaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRiaButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softAragoniteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRiaStone(on root: SCNNode) {
        if root.childNode(withName: "htRiaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRiaStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softAragoniteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRiaSoil(on root: SCNNode) {
        if root.childNode(withName: "htRiaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRiaSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAragoniteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRiaCloth(on root: SCNNode) {
        if root.childNode(withName: "htRiaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRiaCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAragoniteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRiaBase(on root: SCNNode) {
        if root.childNode(withName: "htRiaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRiaBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAragoniteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRiaShadow(on root: SCNNode) {
        if root.childNode(withName: "htRiaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRiaShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAragoniteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAragoniteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
