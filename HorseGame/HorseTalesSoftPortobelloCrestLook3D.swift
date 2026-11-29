import SceneKit
import UIKit

/// Soft HT SoftPortobelloCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPortobelloCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPouBlooms(on: root)
        addPouStems(on: root)
        addPouLeaves(on: root)
        addPouBees(on: root)
        addPouDew(on: root)
        addPouGrass(on: root)
        addPouButterfly(on: root)
        addPouStone(on: root)
        addPouSoil(on: root)
        addPouCloth(on: root)
        addPouBase(on: root)
        addPouShadow(on: root)
        polishSoftPortobelloCrestMaterials(on: root)
    }

    private static func addPouBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPouBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPouBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPortobelloCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPouStems(on root: SCNNode) {
        if root.childNode(withName: "htPouStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPouStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPortobelloCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPouLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPouLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPouLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPortobelloCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPouBees(on root: SCNNode) {
        if root.childNode(withName: "htPouBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPouBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPortobelloCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPouDew(on root: SCNNode) {
        if root.childNode(withName: "htPouDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPouDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPortobelloCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPouGrass(on root: SCNNode) {
        if root.childNode(withName: "htPouGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPouGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPortobelloCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPouButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPouButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPouButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPortobelloCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPouStone(on root: SCNNode) {
        if root.childNode(withName: "htPouStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPouStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPortobelloCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPouSoil(on root: SCNNode) {
        if root.childNode(withName: "htPouSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPouSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPortobelloCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPouCloth(on root: SCNNode) {
        if root.childNode(withName: "htPouCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPouCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPortobelloCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPouBase(on root: SCNNode) {
        if root.childNode(withName: "htPouBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPouBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPortobelloCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPouShadow(on root: SCNNode) {
        if root.childNode(withName: "htPouShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPouShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPortobelloCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPortobelloCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
