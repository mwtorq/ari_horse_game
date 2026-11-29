import SceneKit
import UIKit

/// Soft HT SoftLepidoliteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLepidoliteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOiaBlooms(on: root)
        addOiaStems(on: root)
        addOiaLeaves(on: root)
        addOiaBees(on: root)
        addOiaDew(on: root)
        addOiaGrass(on: root)
        addOiaButterfly(on: root)
        addOiaStone(on: root)
        addOiaSoil(on: root)
        addOiaCloth(on: root)
        addOiaBase(on: root)
        addOiaShadow(on: root)
        polishSoftLepidoliteMossCrestMaterials(on: root)
    }

    private static func addOiaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOiaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiaBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLepidoliteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOiaStems(on root: SCNNode) {
        if root.childNode(withName: "htOiaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiaStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLepidoliteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOiaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOiaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiaLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLepidoliteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOiaBees(on root: SCNNode) {
        if root.childNode(withName: "htOiaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiaBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLepidoliteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOiaDew(on root: SCNNode) {
        if root.childNode(withName: "htOiaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiaDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLepidoliteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOiaGrass(on root: SCNNode) {
        if root.childNode(withName: "htOiaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiaGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLepidoliteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOiaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOiaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiaButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLepidoliteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOiaStone(on root: SCNNode) {
        if root.childNode(withName: "htOiaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiaStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLepidoliteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOiaSoil(on root: SCNNode) {
        if root.childNode(withName: "htOiaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiaSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLepidoliteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOiaCloth(on root: SCNNode) {
        if root.childNode(withName: "htOiaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiaCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLepidoliteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOiaBase(on root: SCNNode) {
        if root.childNode(withName: "htOiaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiaBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLepidoliteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOiaShadow(on root: SCNNode) {
        if root.childNode(withName: "htOiaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiaShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLepidoliteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLepidoliteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
