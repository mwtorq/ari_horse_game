import SceneKit
import UIKit

/// Soft HT SoftBootRackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootRackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQZBlooms(on: root)
        addFQZStems(on: root)
        addFQZLeaves(on: root)
        addFQZBees(on: root)
        addFQZDew(on: root)
        addFQZGrass(on: root)
        addFQZButterfly(on: root)
        addFQZStone(on: root)
        addFQZSoil(on: root)
        addFQZCloth(on: root)
        addFQZBase(on: root)
        addFQZShadow(on: root)
        polishSoftBootRackBarnMossCrestMaterials(on: root)
    }

    private static func addFQZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootRackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQZStems(on root: SCNNode) {
        if root.childNode(withName: "htFQZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootRackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootRackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQZBees(on root: SCNNode) {
        if root.childNode(withName: "htFQZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootRackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQZDew(on root: SCNNode) {
        if root.childNode(withName: "htFQZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootRackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootRackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootRackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQZStone(on root: SCNNode) {
        if root.childNode(withName: "htFQZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootRackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootRackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootRackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQZBase(on root: SCNNode) {
        if root.childNode(withName: "htFQZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootRackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootRackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootRackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
