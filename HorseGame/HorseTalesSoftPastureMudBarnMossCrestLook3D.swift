import SceneKit
import UIKit

/// Soft HT SoftPastureMudBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureMudBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZUBlooms(on: root)
        addGZUStems(on: root)
        addGZULeaves(on: root)
        addGZUBees(on: root)
        addGZUDew(on: root)
        addGZUGrass(on: root)
        addGZUButterfly(on: root)
        addGZUStone(on: root)
        addGZUSoil(on: root)
        addGZUCloth(on: root)
        addGZUBase(on: root)
        addGZUShadow(on: root)
        polishSoftPastureMudBarnMossCrestMaterials(on: root)
    }

    private static func addGZUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureMudBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZUStems(on root: SCNNode) {
        if root.childNode(withName: "htGZUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureMudBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureMudBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZUBees(on root: SCNNode) {
        if root.childNode(withName: "htGZUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureMudBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZUDew(on root: SCNNode) {
        if root.childNode(withName: "htGZUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureMudBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureMudBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureMudBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZUStone(on root: SCNNode) {
        if root.childNode(withName: "htGZUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureMudBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPastureMudBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPastureMudBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZUBase(on root: SCNNode) {
        if root.childNode(withName: "htGZUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPastureMudBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPastureMudBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureMudBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
