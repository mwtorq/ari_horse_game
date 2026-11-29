import SceneKit
import UIKit

/// Soft HT SoftGutterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGutterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRnxBlooms(on: root)
        addRnxStems(on: root)
        addRnxLeaves(on: root)
        addRnxBees(on: root)
        addRnxDew(on: root)
        addRnxGrass(on: root)
        addRnxButterfly(on: root)
        addRnxStone(on: root)
        addRnxSoil(on: root)
        addRnxCloth(on: root)
        addRnxBase(on: root)
        addRnxShadow(on: root)
        polishSoftGutterMossCrestMaterials(on: root)
    }

    private static func addRnxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRnxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnxBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGutterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRnxStems(on root: SCNNode) {
        if root.childNode(withName: "htRnxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnxStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGutterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRnxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRnxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnxLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGutterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRnxBees(on root: SCNNode) {
        if root.childNode(withName: "htRnxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnxBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGutterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRnxDew(on root: SCNNode) {
        if root.childNode(withName: "htRnxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnxDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGutterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRnxGrass(on root: SCNNode) {
        if root.childNode(withName: "htRnxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnxGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGutterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRnxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRnxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnxButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGutterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRnxStone(on root: SCNNode) {
        if root.childNode(withName: "htRnxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnxStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGutterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRnxSoil(on root: SCNNode) {
        if root.childNode(withName: "htRnxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnxSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGutterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRnxCloth(on root: SCNNode) {
        if root.childNode(withName: "htRnxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnxCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGutterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRnxBase(on root: SCNNode) {
        if root.childNode(withName: "htRnxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnxBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGutterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRnxShadow(on root: SCNNode) {
        if root.childNode(withName: "htRnxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnxShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGutterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGutterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
