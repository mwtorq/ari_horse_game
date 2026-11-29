import SceneKit
import UIKit

/// Soft HT SoftCheckReinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCheckReinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVUBlooms(on: root)
        addBVUStems(on: root)
        addBVULeaves(on: root)
        addBVUBees(on: root)
        addBVUDew(on: root)
        addBVUGrass(on: root)
        addBVUButterfly(on: root)
        addBVUStone(on: root)
        addBVUSoil(on: root)
        addBVUCloth(on: root)
        addBVUBase(on: root)
        addBVUShadow(on: root)
        polishSoftCheckReinMossCrestMaterials(on: root)
    }

    private static func addBVUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCheckReinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVUStems(on root: SCNNode) {
        if root.childNode(withName: "htBVUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCheckReinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCheckReinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVUBees(on root: SCNNode) {
        if root.childNode(withName: "htBVUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCheckReinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVUDew(on root: SCNNode) {
        if root.childNode(withName: "htBVUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCheckReinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCheckReinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCheckReinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVUStone(on root: SCNNode) {
        if root.childNode(withName: "htBVUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCheckReinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCheckReinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCheckReinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVUBase(on root: SCNNode) {
        if root.childNode(withName: "htBVUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCheckReinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCheckReinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCheckReinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
