import SceneKit
import UIKit

/// Soft HT SoftGloveSummerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveSummerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDUBlooms(on: root)
        addIDUStems(on: root)
        addIDULeaves(on: root)
        addIDUBees(on: root)
        addIDUDew(on: root)
        addIDUGrass(on: root)
        addIDUButterfly(on: root)
        addIDUStone(on: root)
        addIDUSoil(on: root)
        addIDUCloth(on: root)
        addIDUBase(on: root)
        addIDUShadow(on: root)
        polishSoftGloveSummerMossCrestMaterials(on: root)
    }

    private static func addIDUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveSummerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDUStems(on root: SCNNode) {
        if root.childNode(withName: "htIDUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveSummerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveSummerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDUBees(on root: SCNNode) {
        if root.childNode(withName: "htIDUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveSummerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDUDew(on root: SCNNode) {
        if root.childNode(withName: "htIDUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveSummerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveSummerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveSummerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDUStone(on root: SCNNode) {
        if root.childNode(withName: "htIDUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveSummerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGloveSummerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGloveSummerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDUBase(on root: SCNNode) {
        if root.childNode(withName: "htIDUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGloveSummerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGloveSummerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveSummerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
