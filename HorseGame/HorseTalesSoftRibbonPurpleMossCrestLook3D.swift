import SceneKit
import UIKit

/// Soft HT SoftRibbonPurpleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonPurpleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINUBlooms(on: root)
        addINUStems(on: root)
        addINULeaves(on: root)
        addINUBees(on: root)
        addINUDew(on: root)
        addINUGrass(on: root)
        addINUButterfly(on: root)
        addINUStone(on: root)
        addINUSoil(on: root)
        addINUCloth(on: root)
        addINUBase(on: root)
        addINUShadow(on: root)
        polishSoftRibbonPurpleMossCrestMaterials(on: root)
    }

    private static func addINUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonPurpleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINUStems(on root: SCNNode) {
        if root.childNode(withName: "htINUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonPurpleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINULeaves(on root: SCNNode) {
        if root.childNode(withName: "htINULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonPurpleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINUBees(on root: SCNNode) {
        if root.childNode(withName: "htINUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonPurpleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINUDew(on root: SCNNode) {
        if root.childNode(withName: "htINUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonPurpleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINUGrass(on root: SCNNode) {
        if root.childNode(withName: "htINUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonPurpleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonPurpleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINUStone(on root: SCNNode) {
        if root.childNode(withName: "htINUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonPurpleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINUSoil(on root: SCNNode) {
        if root.childNode(withName: "htINUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRibbonPurpleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINUCloth(on root: SCNNode) {
        if root.childNode(withName: "htINUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRibbonPurpleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINUBase(on root: SCNNode) {
        if root.childNode(withName: "htINUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRibbonPurpleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINUShadow(on root: SCNNode) {
        if root.childNode(withName: "htINUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRibbonPurpleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonPurpleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
