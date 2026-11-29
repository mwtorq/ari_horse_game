import SceneKit
import UIKit

/// Soft HT SoftBreechesWhiteBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesWhiteBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIIMBlooms(on: root)
        addIIMStems(on: root)
        addIIMLeaves(on: root)
        addIIMBees(on: root)
        addIIMDew(on: root)
        addIIMGrass(on: root)
        addIIMButterfly(on: root)
        addIIMStone(on: root)
        addIIMSoil(on: root)
        addIIMCloth(on: root)
        addIIMBase(on: root)
        addIIMShadow(on: root)
        polishSoftBreechesWhiteBarnMossCrestMaterials(on: root)
    }

    private static func addIIMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIIMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesWhiteBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIMStems(on root: SCNNode) {
        if root.childNode(withName: "htIIMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesWhiteBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIIMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesWhiteBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIIMBees(on root: SCNNode) {
        if root.childNode(withName: "htIIMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesWhiteBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIMDew(on root: SCNNode) {
        if root.childNode(withName: "htIIMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesWhiteBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIIMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIIMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesWhiteBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIIMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIIMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesWhiteBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIMStone(on root: SCNNode) {
        if root.childNode(withName: "htIIMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesWhiteBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIIMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreechesWhiteBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIIMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreechesWhiteBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIMBase(on root: SCNNode) {
        if root.childNode(withName: "htIIMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreechesWhiteBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIIMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreechesWhiteBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesWhiteBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
