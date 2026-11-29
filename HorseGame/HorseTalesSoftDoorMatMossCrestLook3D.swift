import SceneKit
import UIKit

/// Soft HT SoftDoorMatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDoorMatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNaeBlooms(on: root)
        addNaeStems(on: root)
        addNaeLeaves(on: root)
        addNaeBees(on: root)
        addNaeDew(on: root)
        addNaeGrass(on: root)
        addNaeButterfly(on: root)
        addNaeStone(on: root)
        addNaeSoil(on: root)
        addNaeCloth(on: root)
        addNaeBase(on: root)
        addNaeShadow(on: root)
        polishSoftDoorMatMossCrestMaterials(on: root)
    }

    private static func addNaeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNaeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaeBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDoorMatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNaeStems(on root: SCNNode) {
        if root.childNode(withName: "htNaeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaeStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDoorMatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNaeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNaeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaeLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDoorMatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNaeBees(on root: SCNNode) {
        if root.childNode(withName: "htNaeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaeBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDoorMatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNaeDew(on root: SCNNode) {
        if root.childNode(withName: "htNaeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaeDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDoorMatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNaeGrass(on root: SCNNode) {
        if root.childNode(withName: "htNaeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaeGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDoorMatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNaeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNaeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaeButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDoorMatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNaeStone(on root: SCNNode) {
        if root.childNode(withName: "htNaeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaeStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDoorMatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNaeSoil(on root: SCNNode) {
        if root.childNode(withName: "htNaeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaeSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDoorMatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNaeCloth(on root: SCNNode) {
        if root.childNode(withName: "htNaeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaeCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDoorMatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNaeBase(on root: SCNNode) {
        if root.childNode(withName: "htNaeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaeBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDoorMatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNaeShadow(on root: SCNNode) {
        if root.childNode(withName: "htNaeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaeShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDoorMatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDoorMatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
