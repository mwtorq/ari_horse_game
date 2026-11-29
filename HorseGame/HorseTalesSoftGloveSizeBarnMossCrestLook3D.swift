import SceneKit
import UIKit

/// Soft HT SoftGloveSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIEJBlooms(on: root)
        addIEJStems(on: root)
        addIEJLeaves(on: root)
        addIEJBees(on: root)
        addIEJDew(on: root)
        addIEJGrass(on: root)
        addIEJButterfly(on: root)
        addIEJStone(on: root)
        addIEJSoil(on: root)
        addIEJCloth(on: root)
        addIEJBase(on: root)
        addIEJShadow(on: root)
        polishSoftGloveSizeBarnMossCrestMaterials(on: root)
    }

    private static func addIEJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIEJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEJStems(on root: SCNNode) {
        if root.childNode(withName: "htIEJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIEJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIEJBees(on root: SCNNode) {
        if root.childNode(withName: "htIEJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEJDew(on root: SCNNode) {
        if root.childNode(withName: "htIEJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIEJGrass(on root: SCNNode) {
        if root.childNode(withName: "htIEJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIEJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIEJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEJStone(on root: SCNNode) {
        if root.childNode(withName: "htIEJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEJSoil(on root: SCNNode) {
        if root.childNode(withName: "htIEJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGloveSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEJCloth(on root: SCNNode) {
        if root.childNode(withName: "htIEJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGloveSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEJBase(on root: SCNNode) {
        if root.childNode(withName: "htIEJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGloveSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEJShadow(on root: SCNNode) {
        if root.childNode(withName: "htIEJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGloveSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
