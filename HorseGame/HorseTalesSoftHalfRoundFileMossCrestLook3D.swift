import SceneKit
import UIKit

/// Soft HT SoftHalfRoundFileMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalfRoundFileMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTZBlooms(on: root)
        addCTZStems(on: root)
        addCTZLeaves(on: root)
        addCTZBees(on: root)
        addCTZDew(on: root)
        addCTZGrass(on: root)
        addCTZButterfly(on: root)
        addCTZStone(on: root)
        addCTZSoil(on: root)
        addCTZCloth(on: root)
        addCTZBase(on: root)
        addCTZShadow(on: root)
        polishSoftHalfRoundFileMossCrestMaterials(on: root)
    }

    private static func addCTZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTZBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalfRoundFileMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTZStems(on root: SCNNode) {
        if root.childNode(withName: "htCTZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTZStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalfRoundFileMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTZLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalfRoundFileMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTZBees(on root: SCNNode) {
        if root.childNode(withName: "htCTZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTZBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalfRoundFileMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTZDew(on root: SCNNode) {
        if root.childNode(withName: "htCTZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTZDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalfRoundFileMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTZGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalfRoundFileMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTZButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalfRoundFileMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTZStone(on root: SCNNode) {
        if root.childNode(withName: "htCTZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTZStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalfRoundFileMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTZSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHalfRoundFileMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTZCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHalfRoundFileMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTZBase(on root: SCNNode) {
        if root.childNode(withName: "htCTZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTZBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHalfRoundFileMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTZShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHalfRoundFileMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalfRoundFileMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
