import SceneKit
import UIKit

/// Soft HT SoftForgeHoodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftForgeHoodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCEBlooms(on: root)
        addCCEStems(on: root)
        addCCELeaves(on: root)
        addCCEBees(on: root)
        addCCEDew(on: root)
        addCCEGrass(on: root)
        addCCEButterfly(on: root)
        addCCEStone(on: root)
        addCCESoil(on: root)
        addCCECloth(on: root)
        addCCEBase(on: root)
        addCCEShadow(on: root)
        polishSoftForgeHoodMossCrestMaterials(on: root)
    }

    private static func addCCEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softForgeHoodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCEStems(on root: SCNNode) {
        if root.childNode(withName: "htCCEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softForgeHoodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softForgeHoodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCEBees(on root: SCNNode) {
        if root.childNode(withName: "htCCEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softForgeHoodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCEDew(on root: SCNNode) {
        if root.childNode(withName: "htCCEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softForgeHoodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softForgeHoodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softForgeHoodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCEStone(on root: SCNNode) {
        if root.childNode(withName: "htCCEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softForgeHoodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCESoil(on root: SCNNode) {
        if root.childNode(withName: "htCCESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softForgeHoodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCECloth(on root: SCNNode) {
        if root.childNode(withName: "htCCECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softForgeHoodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCEBase(on root: SCNNode) {
        if root.childNode(withName: "htCCEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softForgeHoodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softForgeHoodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftForgeHoodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
