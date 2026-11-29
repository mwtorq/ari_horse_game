import SceneKit
import UIKit

/// Soft HT SoftGrainPulleyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainPulleyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVABlooms(on: root)
        addGVAStems(on: root)
        addGVALeaves(on: root)
        addGVABees(on: root)
        addGVADew(on: root)
        addGVAGrass(on: root)
        addGVAButterfly(on: root)
        addGVAStone(on: root)
        addGVASoil(on: root)
        addGVACloth(on: root)
        addGVABase(on: root)
        addGVAShadow(on: root)
        polishSoftGrainPulleyMossCrestMaterials(on: root)
    }

    private static func addGVABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainPulleyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVAStems(on root: SCNNode) {
        if root.childNode(withName: "htGVAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainPulleyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainPulleyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVABees(on root: SCNNode) {
        if root.childNode(withName: "htGVABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainPulleyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVADew(on root: SCNNode) {
        if root.childNode(withName: "htGVADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainPulleyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainPulleyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainPulleyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVAStone(on root: SCNNode) {
        if root.childNode(withName: "htGVAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainPulleyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVASoil(on root: SCNNode) {
        if root.childNode(withName: "htGVASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrainPulleyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVACloth(on root: SCNNode) {
        if root.childNode(withName: "htGVACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrainPulleyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVABase(on root: SCNNode) {
        if root.childNode(withName: "htGVABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrainPulleyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrainPulleyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainPulleyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
