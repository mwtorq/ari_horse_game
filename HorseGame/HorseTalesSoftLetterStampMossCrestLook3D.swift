import SceneKit
import UIKit

/// Soft HT SoftLetterStampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLetterStampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBJBlooms(on: root)
        addDBJStems(on: root)
        addDBJLeaves(on: root)
        addDBJBees(on: root)
        addDBJDew(on: root)
        addDBJGrass(on: root)
        addDBJButterfly(on: root)
        addDBJStone(on: root)
        addDBJSoil(on: root)
        addDBJCloth(on: root)
        addDBJBase(on: root)
        addDBJShadow(on: root)
        polishSoftLetterStampMossCrestMaterials(on: root)
    }

    private static func addDBJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBJBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLetterStampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBJStems(on root: SCNNode) {
        if root.childNode(withName: "htDBJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBJStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLetterStampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBJLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLetterStampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBJBees(on root: SCNNode) {
        if root.childNode(withName: "htDBJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBJBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLetterStampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBJDew(on root: SCNNode) {
        if root.childNode(withName: "htDBJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBJDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLetterStampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBJGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLetterStampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBJButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLetterStampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBJStone(on root: SCNNode) {
        if root.childNode(withName: "htDBJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBJStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLetterStampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBJSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLetterStampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBJCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLetterStampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBJBase(on root: SCNNode) {
        if root.childNode(withName: "htDBJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBJBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLetterStampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBJShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLetterStampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLetterStampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
