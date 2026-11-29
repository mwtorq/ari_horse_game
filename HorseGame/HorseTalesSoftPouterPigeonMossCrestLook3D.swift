import SceneKit
import UIKit

/// Soft HT SoftPouterPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPouterPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOUBlooms(on: root)
        addBOUStems(on: root)
        addBOULeaves(on: root)
        addBOUBees(on: root)
        addBOUDew(on: root)
        addBOUGrass(on: root)
        addBOUButterfly(on: root)
        addBOUStone(on: root)
        addBOUSoil(on: root)
        addBOUCloth(on: root)
        addBOUBase(on: root)
        addBOUShadow(on: root)
        polishSoftPouterPigeonMossCrestMaterials(on: root)
    }

    private static func addBOUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPouterPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOUStems(on root: SCNNode) {
        if root.childNode(withName: "htBOUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPouterPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPouterPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOUBees(on root: SCNNode) {
        if root.childNode(withName: "htBOUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPouterPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOUDew(on root: SCNNode) {
        if root.childNode(withName: "htBOUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPouterPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPouterPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPouterPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOUStone(on root: SCNNode) {
        if root.childNode(withName: "htBOUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPouterPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBOUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPouterPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBOUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPouterPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOUBase(on root: SCNNode) {
        if root.childNode(withName: "htBOUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPouterPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPouterPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPouterPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
