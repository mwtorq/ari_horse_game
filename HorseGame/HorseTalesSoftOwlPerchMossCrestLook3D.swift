import SceneKit
import UIKit

/// Soft HT SoftOwlPerchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOwlPerchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYaeBlooms(on: root)
        addYaeStems(on: root)
        addYaeLeaves(on: root)
        addYaeBees(on: root)
        addYaeDew(on: root)
        addYaeGrass(on: root)
        addYaeButterfly(on: root)
        addYaeStone(on: root)
        addYaeSoil(on: root)
        addYaeCloth(on: root)
        addYaeBase(on: root)
        addYaeShadow(on: root)
        polishSoftOwlPerchMossCrestMaterials(on: root)
    }

    private static func addYaeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYaeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaeBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softOwlPerchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYaeStems(on root: SCNNode) {
        if root.childNode(withName: "htYaeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaeStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softOwlPerchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYaeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYaeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaeLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softOwlPerchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYaeBees(on root: SCNNode) {
        if root.childNode(withName: "htYaeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaeBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softOwlPerchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYaeDew(on root: SCNNode) {
        if root.childNode(withName: "htYaeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaeDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softOwlPerchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYaeGrass(on root: SCNNode) {
        if root.childNode(withName: "htYaeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaeGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softOwlPerchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYaeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYaeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaeButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softOwlPerchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYaeStone(on root: SCNNode) {
        if root.childNode(withName: "htYaeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaeStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softOwlPerchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYaeSoil(on root: SCNNode) {
        if root.childNode(withName: "htYaeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaeSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOwlPerchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYaeCloth(on root: SCNNode) {
        if root.childNode(withName: "htYaeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaeCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOwlPerchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYaeBase(on root: SCNNode) {
        if root.childNode(withName: "htYaeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaeBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOwlPerchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYaeShadow(on root: SCNNode) {
        if root.childNode(withName: "htYaeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaeShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOwlPerchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOwlPerchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
