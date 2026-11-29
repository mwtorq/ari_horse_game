import SceneKit
import UIKit

/// Soft HT SoftHawkNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHawkNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJRBlooms(on: root)
        addBJRStems(on: root)
        addBJRLeaves(on: root)
        addBJRBees(on: root)
        addBJRDew(on: root)
        addBJRGrass(on: root)
        addBJRButterfly(on: root)
        addBJRStone(on: root)
        addBJRSoil(on: root)
        addBJRCloth(on: root)
        addBJRBase(on: root)
        addBJRShadow(on: root)
        polishSoftHawkNestMossCrestMaterials(on: root)
    }

    private static func addBJRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHawkNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJRStems(on root: SCNNode) {
        if root.childNode(withName: "htBJRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHawkNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHawkNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJRBees(on root: SCNNode) {
        if root.childNode(withName: "htBJRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHawkNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJRDew(on root: SCNNode) {
        if root.childNode(withName: "htBJRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHawkNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHawkNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHawkNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJRStone(on root: SCNNode) {
        if root.childNode(withName: "htBJRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHawkNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHawkNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHawkNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJRBase(on root: SCNNode) {
        if root.childNode(withName: "htBJRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHawkNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHawkNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHawkNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
