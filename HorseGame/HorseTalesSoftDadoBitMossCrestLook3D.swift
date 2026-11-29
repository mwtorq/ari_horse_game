import SceneKit
import UIKit

/// Soft HT SoftDadoBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDadoBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDETBlooms(on: root)
        addDETStems(on: root)
        addDETLeaves(on: root)
        addDETBees(on: root)
        addDETDew(on: root)
        addDETGrass(on: root)
        addDETButterfly(on: root)
        addDETStone(on: root)
        addDETSoil(on: root)
        addDETCloth(on: root)
        addDETBase(on: root)
        addDETShadow(on: root)
        polishSoftDadoBitMossCrestMaterials(on: root)
    }

    private static func addDETBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDETBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDETBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDadoBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDETStems(on root: SCNNode) {
        if root.childNode(withName: "htDETStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDETStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDadoBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDETLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDETLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDETLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDadoBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDETBees(on root: SCNNode) {
        if root.childNode(withName: "htDETBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDETBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDadoBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDETDew(on root: SCNNode) {
        if root.childNode(withName: "htDETDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDETDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDadoBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDETGrass(on root: SCNNode) {
        if root.childNode(withName: "htDETGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDETGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDadoBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDETButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDETButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDETButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDadoBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDETStone(on root: SCNNode) {
        if root.childNode(withName: "htDETStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDETStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDadoBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDETSoil(on root: SCNNode) {
        if root.childNode(withName: "htDETSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDETSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDadoBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDETCloth(on root: SCNNode) {
        if root.childNode(withName: "htDETCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDETCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDadoBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDETBase(on root: SCNNode) {
        if root.childNode(withName: "htDETBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDETBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDadoBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDETShadow(on root: SCNNode) {
        if root.childNode(withName: "htDETShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDETShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDadoBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDadoBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
