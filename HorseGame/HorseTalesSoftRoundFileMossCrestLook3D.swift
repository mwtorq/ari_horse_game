import SceneKit
import UIKit

/// Soft HT SoftRoundFileMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundFileMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTYBlooms(on: root)
        addCTYStems(on: root)
        addCTYLeaves(on: root)
        addCTYBees(on: root)
        addCTYDew(on: root)
        addCTYGrass(on: root)
        addCTYButterfly(on: root)
        addCTYStone(on: root)
        addCTYSoil(on: root)
        addCTYCloth(on: root)
        addCTYBase(on: root)
        addCTYShadow(on: root)
        polishSoftRoundFileMossCrestMaterials(on: root)
    }

    private static func addCTYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTYBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundFileMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTYStems(on root: SCNNode) {
        if root.childNode(withName: "htCTYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTYStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundFileMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTYLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundFileMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTYBees(on root: SCNNode) {
        if root.childNode(withName: "htCTYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTYBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundFileMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTYDew(on root: SCNNode) {
        if root.childNode(withName: "htCTYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTYDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundFileMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTYGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundFileMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTYButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundFileMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTYStone(on root: SCNNode) {
        if root.childNode(withName: "htCTYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTYStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundFileMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTYSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundFileMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTYCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundFileMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTYBase(on root: SCNNode) {
        if root.childNode(withName: "htCTYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTYBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundFileMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTYShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundFileMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundFileMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
