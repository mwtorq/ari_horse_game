import SceneKit
import UIKit

/// Soft HT SoftTemplateBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTemplateBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFABlooms(on: root)
        addDFAStems(on: root)
        addDFALeaves(on: root)
        addDFABees(on: root)
        addDFADew(on: root)
        addDFAGrass(on: root)
        addDFAButterfly(on: root)
        addDFAStone(on: root)
        addDFASoil(on: root)
        addDFACloth(on: root)
        addDFABase(on: root)
        addDFAShadow(on: root)
        polishSoftTemplateBitMossCrestMaterials(on: root)
    }

    private static func addDFABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFABlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTemplateBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFAStems(on root: SCNNode) {
        if root.childNode(withName: "htDFAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFAStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTemplateBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFALeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTemplateBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFABees(on root: SCNNode) {
        if root.childNode(withName: "htDFABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFABees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTemplateBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFADew(on root: SCNNode) {
        if root.childNode(withName: "htDFADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFADew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTemplateBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFAGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTemplateBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFAButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTemplateBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFAStone(on root: SCNNode) {
        if root.childNode(withName: "htDFAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFAStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTemplateBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFASoil(on root: SCNNode) {
        if root.childNode(withName: "htDFASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFASoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTemplateBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFACloth(on root: SCNNode) {
        if root.childNode(withName: "htDFACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFACloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTemplateBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFABase(on root: SCNNode) {
        if root.childNode(withName: "htDFABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFABase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTemplateBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFAShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTemplateBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTemplateBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
