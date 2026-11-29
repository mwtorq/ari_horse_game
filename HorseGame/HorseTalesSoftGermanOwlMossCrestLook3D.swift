import SceneKit
import UIKit

/// Soft HT SoftGermanOwlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGermanOwlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQBBlooms(on: root)
        addBQBStems(on: root)
        addBQBLeaves(on: root)
        addBQBBees(on: root)
        addBQBDew(on: root)
        addBQBGrass(on: root)
        addBQBButterfly(on: root)
        addBQBStone(on: root)
        addBQBSoil(on: root)
        addBQBCloth(on: root)
        addBQBBase(on: root)
        addBQBShadow(on: root)
        polishSoftGermanOwlMossCrestMaterials(on: root)
    }

    private static func addBQBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQBBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGermanOwlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQBStems(on root: SCNNode) {
        if root.childNode(withName: "htBQBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQBStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGermanOwlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQBLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGermanOwlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQBBees(on root: SCNNode) {
        if root.childNode(withName: "htBQBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQBBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGermanOwlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQBDew(on root: SCNNode) {
        if root.childNode(withName: "htBQBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQBDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGermanOwlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQBGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGermanOwlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQBButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGermanOwlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQBStone(on root: SCNNode) {
        if root.childNode(withName: "htBQBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQBStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGermanOwlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQBSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGermanOwlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQBCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGermanOwlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQBBase(on root: SCNNode) {
        if root.childNode(withName: "htBQBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQBBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGermanOwlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQBShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGermanOwlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGermanOwlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
