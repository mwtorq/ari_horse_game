import SceneKit
import UIKit

/// Soft HT SoftThreadWireMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadWireMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGEBlooms(on: root)
        addEGEStems(on: root)
        addEGELeaves(on: root)
        addEGEBees(on: root)
        addEGEDew(on: root)
        addEGEGrass(on: root)
        addEGEButterfly(on: root)
        addEGEStone(on: root)
        addEGESoil(on: root)
        addEGECloth(on: root)
        addEGEBase(on: root)
        addEGEShadow(on: root)
        polishSoftThreadWireMossCrestMaterials(on: root)
    }

    private static func addEGEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadWireMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGEStems(on root: SCNNode) {
        if root.childNode(withName: "htEGEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadWireMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGELeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadWireMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGEBees(on root: SCNNode) {
        if root.childNode(withName: "htEGEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadWireMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGEDew(on root: SCNNode) {
        if root.childNode(withName: "htEGEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadWireMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGEGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadWireMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadWireMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGEStone(on root: SCNNode) {
        if root.childNode(withName: "htEGEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadWireMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGESoil(on root: SCNNode) {
        if root.childNode(withName: "htEGESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThreadWireMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGECloth(on root: SCNNode) {
        if root.childNode(withName: "htEGECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThreadWireMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGEBase(on root: SCNNode) {
        if root.childNode(withName: "htEGEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThreadWireMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGEShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThreadWireMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadWireMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
