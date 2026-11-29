import SceneKit
import UIKit

/// Soft HT SoftMoritaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMoritaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMojBlooms(on: root)
        addMojStems(on: root)
        addMojLeaves(on: root)
        addMojBees(on: root)
        addMojDew(on: root)
        addMojGrass(on: root)
        addMojButterfly(on: root)
        addMojStone(on: root)
        addMojSoil(on: root)
        addMojCloth(on: root)
        addMojBase(on: root)
        addMojShadow(on: root)
        polishSoftMoritaCrestMaterials(on: root)
    }

    private static func addMojBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMojBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMojBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMoritaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMojStems(on root: SCNNode) {
        if root.childNode(withName: "htMojStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMojStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMoritaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMojLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMojLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMojLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMoritaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMojBees(on root: SCNNode) {
        if root.childNode(withName: "htMojBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMojBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMoritaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMojDew(on root: SCNNode) {
        if root.childNode(withName: "htMojDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMojDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMoritaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMojGrass(on root: SCNNode) {
        if root.childNode(withName: "htMojGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMojGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMoritaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMojButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMojButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMojButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMoritaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMojStone(on root: SCNNode) {
        if root.childNode(withName: "htMojStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMojStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMoritaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMojSoil(on root: SCNNode) {
        if root.childNode(withName: "htMojSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMojSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMoritaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMojCloth(on root: SCNNode) {
        if root.childNode(withName: "htMojCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMojCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMoritaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMojBase(on root: SCNNode) {
        if root.childNode(withName: "htMojBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMojBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMoritaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMojShadow(on root: SCNNode) {
        if root.childNode(withName: "htMojShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMojShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMoritaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMoritaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
