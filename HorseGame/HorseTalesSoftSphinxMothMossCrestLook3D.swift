import SceneKit
import UIKit

/// Soft HT SoftSphinxMothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSphinxMothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIvmBlooms(on: root)
        addIvmStems(on: root)
        addIvmLeaves(on: root)
        addIvmBees(on: root)
        addIvmDew(on: root)
        addIvmGrass(on: root)
        addIvmButterfly(on: root)
        addIvmStone(on: root)
        addIvmSoil(on: root)
        addIvmCloth(on: root)
        addIvmBase(on: root)
        addIvmShadow(on: root)
        polishSoftSphinxMothMossCrestMaterials(on: root)
    }

    private static func addIvmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIvmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvmBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSphinxMothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIvmStems(on root: SCNNode) {
        if root.childNode(withName: "htIvmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvmStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSphinxMothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIvmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIvmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvmLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSphinxMothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIvmBees(on root: SCNNode) {
        if root.childNode(withName: "htIvmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvmBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSphinxMothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIvmDew(on root: SCNNode) {
        if root.childNode(withName: "htIvmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvmDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSphinxMothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIvmGrass(on root: SCNNode) {
        if root.childNode(withName: "htIvmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvmGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSphinxMothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIvmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIvmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvmButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSphinxMothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIvmStone(on root: SCNNode) {
        if root.childNode(withName: "htIvmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvmStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSphinxMothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIvmSoil(on root: SCNNode) {
        if root.childNode(withName: "htIvmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvmSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSphinxMothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIvmCloth(on root: SCNNode) {
        if root.childNode(withName: "htIvmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvmCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSphinxMothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIvmBase(on root: SCNNode) {
        if root.childNode(withName: "htIvmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvmBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSphinxMothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIvmShadow(on root: SCNNode) {
        if root.childNode(withName: "htIvmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvmShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSphinxMothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSphinxMothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
