import SceneKit
import UIKit

/// Soft HT SoftPeweePerchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeweePerchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLABlooms(on: root)
        addBLAStems(on: root)
        addBLALeaves(on: root)
        addBLABees(on: root)
        addBLADew(on: root)
        addBLAGrass(on: root)
        addBLAButterfly(on: root)
        addBLAStone(on: root)
        addBLASoil(on: root)
        addBLACloth(on: root)
        addBLABase(on: root)
        addBLAShadow(on: root)
        polishSoftPeweePerchMossCrestMaterials(on: root)
    }

    private static func addBLABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeweePerchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLAStems(on root: SCNNode) {
        if root.childNode(withName: "htBLAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeweePerchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeweePerchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLABees(on root: SCNNode) {
        if root.childNode(withName: "htBLABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeweePerchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLADew(on root: SCNNode) {
        if root.childNode(withName: "htBLADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeweePerchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeweePerchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeweePerchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLAStone(on root: SCNNode) {
        if root.childNode(withName: "htBLAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeweePerchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLASoil(on root: SCNNode) {
        if root.childNode(withName: "htBLASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPeweePerchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLACloth(on root: SCNNode) {
        if root.childNode(withName: "htBLACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPeweePerchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLABase(on root: SCNNode) {
        if root.childNode(withName: "htBLABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPeweePerchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPeweePerchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeweePerchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
