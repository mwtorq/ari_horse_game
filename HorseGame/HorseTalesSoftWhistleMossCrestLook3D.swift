import SceneKit
import UIKit

/// Soft HT SoftWhistleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhistleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDieBlooms(on: root)
        addDieStems(on: root)
        addDieLeaves(on: root)
        addDieBees(on: root)
        addDieDew(on: root)
        addDieGrass(on: root)
        addDieButterfly(on: root)
        addDieStone(on: root)
        addDieSoil(on: root)
        addDieCloth(on: root)
        addDieBase(on: root)
        addDieShadow(on: root)
        polishSoftWhistleMossCrestMaterials(on: root)
    }

    private static func addDieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDieBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhistleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDieStems(on root: SCNNode) {
        if root.childNode(withName: "htDieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDieStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhistleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDieLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhistleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDieBees(on root: SCNNode) {
        if root.childNode(withName: "htDieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDieBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhistleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDieDew(on root: SCNNode) {
        if root.childNode(withName: "htDieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDieDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhistleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDieGrass(on root: SCNNode) {
        if root.childNode(withName: "htDieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDieGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhistleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDieButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhistleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDieStone(on root: SCNNode) {
        if root.childNode(withName: "htDieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDieStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhistleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDieSoil(on root: SCNNode) {
        if root.childNode(withName: "htDieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDieSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWhistleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDieCloth(on root: SCNNode) {
        if root.childNode(withName: "htDieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDieCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWhistleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDieBase(on root: SCNNode) {
        if root.childNode(withName: "htDieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDieBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWhistleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDieShadow(on root: SCNNode) {
        if root.childNode(withName: "htDieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDieShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWhistleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhistleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
