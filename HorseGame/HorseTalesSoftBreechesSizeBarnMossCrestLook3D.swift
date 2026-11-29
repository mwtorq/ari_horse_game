import SceneKit
import UIKit

/// Soft HT SoftBreechesSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIIABlooms(on: root)
        addIIAStems(on: root)
        addIIALeaves(on: root)
        addIIABees(on: root)
        addIIADew(on: root)
        addIIAGrass(on: root)
        addIIAButterfly(on: root)
        addIIAStone(on: root)
        addIIASoil(on: root)
        addIIACloth(on: root)
        addIIABase(on: root)
        addIIAShadow(on: root)
        polishSoftBreechesSizeBarnMossCrestMaterials(on: root)
    }

    private static func addIIABlooms(on root: SCNNode) {
        if root.childNode(withName: "htIIABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIAStems(on root: SCNNode) {
        if root.childNode(withName: "htIIAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIALeaves(on root: SCNNode) {
        if root.childNode(withName: "htIIALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIIABees(on root: SCNNode) {
        if root.childNode(withName: "htIIABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIADew(on root: SCNNode) {
        if root.childNode(withName: "htIIADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIIAGrass(on root: SCNNode) {
        if root.childNode(withName: "htIIAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIIAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIIAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIAStone(on root: SCNNode) {
        if root.childNode(withName: "htIIAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIASoil(on root: SCNNode) {
        if root.childNode(withName: "htIIASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBreechesSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIACloth(on root: SCNNode) {
        if root.childNode(withName: "htIIACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBreechesSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIABase(on root: SCNNode) {
        if root.childNode(withName: "htIIABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBreechesSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIAShadow(on root: SCNNode) {
        if root.childNode(withName: "htIIAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBreechesSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
