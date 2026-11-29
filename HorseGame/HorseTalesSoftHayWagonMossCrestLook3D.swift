import SceneKit
import UIKit

/// Soft HT SoftHayWagonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayWagonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZRBlooms(on: root)
        addBZRStems(on: root)
        addBZRLeaves(on: root)
        addBZRBees(on: root)
        addBZRDew(on: root)
        addBZRGrass(on: root)
        addBZRButterfly(on: root)
        addBZRStone(on: root)
        addBZRSoil(on: root)
        addBZRCloth(on: root)
        addBZRBase(on: root)
        addBZRShadow(on: root)
        polishSoftHayWagonMossCrestMaterials(on: root)
    }

    private static func addBZRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZRBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayWagonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZRStems(on root: SCNNode) {
        if root.childNode(withName: "htBZRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZRStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayWagonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZRLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayWagonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZRBees(on root: SCNNode) {
        if root.childNode(withName: "htBZRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZRBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayWagonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZRDew(on root: SCNNode) {
        if root.childNode(withName: "htBZRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZRDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayWagonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZRGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayWagonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZRButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayWagonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZRStone(on root: SCNNode) {
        if root.childNode(withName: "htBZRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZRStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayWagonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZRSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHayWagonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZRCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHayWagonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZRBase(on root: SCNNode) {
        if root.childNode(withName: "htBZRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZRBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHayWagonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZRShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHayWagonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayWagonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
