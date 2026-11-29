import SceneKit
import UIKit

/// Soft HT SoftPyriteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPyriteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addViaBlooms(on: root)
        addViaStems(on: root)
        addViaLeaves(on: root)
        addViaBees(on: root)
        addViaDew(on: root)
        addViaGrass(on: root)
        addViaButterfly(on: root)
        addViaStone(on: root)
        addViaSoil(on: root)
        addViaCloth(on: root)
        addViaBase(on: root)
        addViaShadow(on: root)
        polishSoftPyriteMossCrestMaterials(on: root)
    }

    private static func addViaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htViaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViaBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPyriteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addViaStems(on root: SCNNode) {
        if root.childNode(withName: "htViaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViaStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPyriteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addViaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htViaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViaLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPyriteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addViaBees(on root: SCNNode) {
        if root.childNode(withName: "htViaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViaBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPyriteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addViaDew(on root: SCNNode) {
        if root.childNode(withName: "htViaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViaDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPyriteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addViaGrass(on root: SCNNode) {
        if root.childNode(withName: "htViaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViaGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPyriteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addViaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htViaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViaButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPyriteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addViaStone(on root: SCNNode) {
        if root.childNode(withName: "htViaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViaStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPyriteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addViaSoil(on root: SCNNode) {
        if root.childNode(withName: "htViaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViaSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPyriteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addViaCloth(on root: SCNNode) {
        if root.childNode(withName: "htViaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViaCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPyriteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addViaBase(on root: SCNNode) {
        if root.childNode(withName: "htViaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViaBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPyriteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addViaShadow(on root: SCNNode) {
        if root.childNode(withName: "htViaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htViaShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPyriteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPyriteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
