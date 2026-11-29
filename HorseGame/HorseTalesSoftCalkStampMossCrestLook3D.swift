import SceneKit
import UIKit

/// Soft HT SoftCalkStampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCalkStampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFEBlooms(on: root)
        addCFEStems(on: root)
        addCFELeaves(on: root)
        addCFEBees(on: root)
        addCFEDew(on: root)
        addCFEGrass(on: root)
        addCFEButterfly(on: root)
        addCFEStone(on: root)
        addCFESoil(on: root)
        addCFECloth(on: root)
        addCFEBase(on: root)
        addCFEShadow(on: root)
        polishSoftCalkStampMossCrestMaterials(on: root)
    }

    private static func addCFEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFEBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCalkStampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFEStems(on root: SCNNode) {
        if root.childNode(withName: "htCFEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFEStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCalkStampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFELeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCalkStampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFEBees(on root: SCNNode) {
        if root.childNode(withName: "htCFEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFEBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCalkStampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFEDew(on root: SCNNode) {
        if root.childNode(withName: "htCFEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFEDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCalkStampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFEGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCalkStampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFEButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCalkStampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFEStone(on root: SCNNode) {
        if root.childNode(withName: "htCFEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFEStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCalkStampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFESoil(on root: SCNNode) {
        if root.childNode(withName: "htCFESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFESoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCalkStampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFECloth(on root: SCNNode) {
        if root.childNode(withName: "htCFECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFECloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCalkStampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFEBase(on root: SCNNode) {
        if root.childNode(withName: "htCFEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFEBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCalkStampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFEShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCalkStampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCalkStampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
