import SceneKit
import UIKit

/// Soft HT SoftStirrupRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWQBlooms(on: root)
        addHWQStems(on: root)
        addHWQLeaves(on: root)
        addHWQBees(on: root)
        addHWQDew(on: root)
        addHWQGrass(on: root)
        addHWQButterfly(on: root)
        addHWQStone(on: root)
        addHWQSoil(on: root)
        addHWQCloth(on: root)
        addHWQBase(on: root)
        addHWQShadow(on: root)
        polishSoftStirrupRackMossCrestMaterials(on: root)
    }

    private static func addHWQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWQStems(on root: SCNNode) {
        if root.childNode(withName: "htHWQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWQBees(on root: SCNNode) {
        if root.childNode(withName: "htHWQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWQDew(on root: SCNNode) {
        if root.childNode(withName: "htHWQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWQStone(on root: SCNNode) {
        if root.childNode(withName: "htHWQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStirrupRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStirrupRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWQBase(on root: SCNNode) {
        if root.childNode(withName: "htHWQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStirrupRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStirrupRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
