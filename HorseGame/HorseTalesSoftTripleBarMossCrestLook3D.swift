import SceneKit
import UIKit

/// Soft HT SoftTripleBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTripleBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYUBlooms(on: root)
        addAYUStems(on: root)
        addAYULeaves(on: root)
        addAYUBees(on: root)
        addAYUDew(on: root)
        addAYUGrass(on: root)
        addAYUButterfly(on: root)
        addAYUStone(on: root)
        addAYUSoil(on: root)
        addAYUCloth(on: root)
        addAYUBase(on: root)
        addAYUShadow(on: root)
        polishSoftTripleBarMossCrestMaterials(on: root)
    }

    private static func addAYUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTripleBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYUStems(on root: SCNNode) {
        if root.childNode(withName: "htAYUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTripleBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYULeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTripleBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYUBees(on root: SCNNode) {
        if root.childNode(withName: "htAYUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTripleBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYUDew(on root: SCNNode) {
        if root.childNode(withName: "htAYUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTripleBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYUGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTripleBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTripleBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYUStone(on root: SCNNode) {
        if root.childNode(withName: "htAYUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTripleBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYUSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTripleBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYUCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTripleBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYUBase(on root: SCNNode) {
        if root.childNode(withName: "htAYUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTripleBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYUShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTripleBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTripleBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
