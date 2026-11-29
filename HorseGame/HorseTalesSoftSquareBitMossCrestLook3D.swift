import SceneKit
import UIKit

/// Soft HT SoftSquareBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSquareBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVUBlooms(on: root)
        addCVUStems(on: root)
        addCVULeaves(on: root)
        addCVUBees(on: root)
        addCVUDew(on: root)
        addCVUGrass(on: root)
        addCVUButterfly(on: root)
        addCVUStone(on: root)
        addCVUSoil(on: root)
        addCVUCloth(on: root)
        addCVUBase(on: root)
        addCVUShadow(on: root)
        polishSoftSquareBitMossCrestMaterials(on: root)
    }

    private static func addCVUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVUBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSquareBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVUStems(on root: SCNNode) {
        if root.childNode(withName: "htCVUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVUStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSquareBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVULeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSquareBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVUBees(on root: SCNNode) {
        if root.childNode(withName: "htCVUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVUBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSquareBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVUDew(on root: SCNNode) {
        if root.childNode(withName: "htCVUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVUDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSquareBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVUGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSquareBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVUButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSquareBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVUStone(on root: SCNNode) {
        if root.childNode(withName: "htCVUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVUStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSquareBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVUSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSquareBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVUCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSquareBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVUBase(on root: SCNNode) {
        if root.childNode(withName: "htCVUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVUBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSquareBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVUShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSquareBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSquareBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
