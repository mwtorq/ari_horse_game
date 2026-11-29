import SceneKit
import UIKit

/// Soft HT SoftRoundingFileMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundingFileMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCEXBlooms(on: root)
        addCEXStems(on: root)
        addCEXLeaves(on: root)
        addCEXBees(on: root)
        addCEXDew(on: root)
        addCEXGrass(on: root)
        addCEXButterfly(on: root)
        addCEXStone(on: root)
        addCEXSoil(on: root)
        addCEXCloth(on: root)
        addCEXBase(on: root)
        addCEXShadow(on: root)
        polishSoftRoundingFileMossCrestMaterials(on: root)
    }

    private static func addCEXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCEXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEXBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundingFileMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEXStems(on root: SCNNode) {
        if root.childNode(withName: "htCEXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEXStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundingFileMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCEXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEXLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundingFileMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCEXBees(on root: SCNNode) {
        if root.childNode(withName: "htCEXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEXBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundingFileMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEXDew(on root: SCNNode) {
        if root.childNode(withName: "htCEXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEXDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundingFileMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCEXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCEXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEXGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundingFileMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCEXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCEXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEXButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundingFileMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEXStone(on root: SCNNode) {
        if root.childNode(withName: "htCEXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEXStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundingFileMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCEXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEXSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRoundingFileMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCEXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEXCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRoundingFileMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEXBase(on root: SCNNode) {
        if root.childNode(withName: "htCEXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEXBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRoundingFileMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCEXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEXShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRoundingFileMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundingFileMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
