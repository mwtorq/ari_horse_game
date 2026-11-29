import SceneKit
import UIKit

/// Soft HT SoftValeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftValeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDbiBlooms(on: root)
        addDbiStems(on: root)
        addDbiLeaves(on: root)
        addDbiBees(on: root)
        addDbiDew(on: root)
        addDbiGrass(on: root)
        addDbiButterfly(on: root)
        addDbiStone(on: root)
        addDbiSoil(on: root)
        addDbiCloth(on: root)
        addDbiBase(on: root)
        addDbiShadow(on: root)
        polishSoftValeMossCrestMaterials(on: root)
    }

    private static func addDbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softValeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbiStems(on root: SCNNode) {
        if root.childNode(withName: "htDbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softValeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softValeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDbiBees(on root: SCNNode) {
        if root.childNode(withName: "htDbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softValeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbiDew(on root: SCNNode) {
        if root.childNode(withName: "htDbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softValeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htDbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softValeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softValeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbiStone(on root: SCNNode) {
        if root.childNode(withName: "htDbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softValeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htDbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softValeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htDbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softValeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbiBase(on root: SCNNode) {
        if root.childNode(withName: "htDbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softValeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htDbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softValeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftValeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
