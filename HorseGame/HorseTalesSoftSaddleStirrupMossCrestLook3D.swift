import SceneKit
import UIKit

/// Soft HT SoftSaddleStirrupMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleStirrupMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPEBlooms(on: root)
        addHPEStems(on: root)
        addHPELeaves(on: root)
        addHPEBees(on: root)
        addHPEDew(on: root)
        addHPEGrass(on: root)
        addHPEButterfly(on: root)
        addHPEStone(on: root)
        addHPESoil(on: root)
        addHPECloth(on: root)
        addHPEBase(on: root)
        addHPEShadow(on: root)
        polishSoftSaddleStirrupMossCrestMaterials(on: root)
    }

    private static func addHPEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleStirrupMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPEStems(on root: SCNNode) {
        if root.childNode(withName: "htHPEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleStirrupMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleStirrupMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPEBees(on root: SCNNode) {
        if root.childNode(withName: "htHPEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleStirrupMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPEDew(on root: SCNNode) {
        if root.childNode(withName: "htHPEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleStirrupMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleStirrupMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleStirrupMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPEStone(on root: SCNNode) {
        if root.childNode(withName: "htHPEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleStirrupMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPESoil(on root: SCNNode) {
        if root.childNode(withName: "htHPESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleStirrupMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPECloth(on root: SCNNode) {
        if root.childNode(withName: "htHPECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleStirrupMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPEBase(on root: SCNNode) {
        if root.childNode(withName: "htHPEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleStirrupMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleStirrupMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleStirrupMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
