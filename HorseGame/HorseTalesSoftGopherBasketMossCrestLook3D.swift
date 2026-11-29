import SceneKit
import UIKit

/// Soft HT SoftGopherBasketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGopherBasketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNZBlooms(on: root)
        addDNZStems(on: root)
        addDNZLeaves(on: root)
        addDNZBees(on: root)
        addDNZDew(on: root)
        addDNZGrass(on: root)
        addDNZButterfly(on: root)
        addDNZStone(on: root)
        addDNZSoil(on: root)
        addDNZCloth(on: root)
        addDNZBase(on: root)
        addDNZShadow(on: root)
        polishSoftGopherBasketMossCrestMaterials(on: root)
    }

    private static func addDNZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGopherBasketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNZStems(on root: SCNNode) {
        if root.childNode(withName: "htDNZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGopherBasketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGopherBasketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNZBees(on root: SCNNode) {
        if root.childNode(withName: "htDNZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGopherBasketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNZDew(on root: SCNNode) {
        if root.childNode(withName: "htDNZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGopherBasketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGopherBasketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGopherBasketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNZStone(on root: SCNNode) {
        if root.childNode(withName: "htDNZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGopherBasketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGopherBasketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGopherBasketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNZBase(on root: SCNNode) {
        if root.childNode(withName: "htDNZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGopherBasketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGopherBasketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGopherBasketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
