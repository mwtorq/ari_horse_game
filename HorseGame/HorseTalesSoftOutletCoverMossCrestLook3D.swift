import SceneKit
import UIKit

/// Soft HT SoftOutletCoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOutletCoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEATBlooms(on: root)
        addEATStems(on: root)
        addEATLeaves(on: root)
        addEATBees(on: root)
        addEATDew(on: root)
        addEATGrass(on: root)
        addEATButterfly(on: root)
        addEATStone(on: root)
        addEATSoil(on: root)
        addEATCloth(on: root)
        addEATBase(on: root)
        addEATShadow(on: root)
        polishSoftOutletCoverMossCrestMaterials(on: root)
    }

    private static func addEATBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEATBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEATBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softOutletCoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEATStems(on root: SCNNode) {
        if root.childNode(withName: "htEATStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEATStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softOutletCoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEATLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEATLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEATLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softOutletCoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEATBees(on root: SCNNode) {
        if root.childNode(withName: "htEATBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEATBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softOutletCoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEATDew(on root: SCNNode) {
        if root.childNode(withName: "htEATDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEATDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softOutletCoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEATGrass(on root: SCNNode) {
        if root.childNode(withName: "htEATGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEATGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softOutletCoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEATButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEATButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEATButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softOutletCoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEATStone(on root: SCNNode) {
        if root.childNode(withName: "htEATStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEATStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softOutletCoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEATSoil(on root: SCNNode) {
        if root.childNode(withName: "htEATSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEATSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOutletCoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEATCloth(on root: SCNNode) {
        if root.childNode(withName: "htEATCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEATCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOutletCoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEATBase(on root: SCNNode) {
        if root.childNode(withName: "htEATBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEATBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOutletCoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEATShadow(on root: SCNNode) {
        if root.childNode(withName: "htEATShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEATShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOutletCoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOutletCoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
