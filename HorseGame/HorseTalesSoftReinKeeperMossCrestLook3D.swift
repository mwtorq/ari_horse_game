import SceneKit
import UIKit

/// Soft HT SoftReinKeeperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinKeeperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTZBlooms(on: root)
        addHTZStems(on: root)
        addHTZLeaves(on: root)
        addHTZBees(on: root)
        addHTZDew(on: root)
        addHTZGrass(on: root)
        addHTZButterfly(on: root)
        addHTZStone(on: root)
        addHTZSoil(on: root)
        addHTZCloth(on: root)
        addHTZBase(on: root)
        addHTZShadow(on: root)
        polishSoftReinKeeperMossCrestMaterials(on: root)
    }

    private static func addHTZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinKeeperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTZStems(on root: SCNNode) {
        if root.childNode(withName: "htHTZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinKeeperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinKeeperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTZBees(on root: SCNNode) {
        if root.childNode(withName: "htHTZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinKeeperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTZDew(on root: SCNNode) {
        if root.childNode(withName: "htHTZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinKeeperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinKeeperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinKeeperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTZStone(on root: SCNNode) {
        if root.childNode(withName: "htHTZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinKeeperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softReinKeeperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softReinKeeperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTZBase(on root: SCNNode) {
        if root.childNode(withName: "htHTZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softReinKeeperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softReinKeeperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinKeeperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
