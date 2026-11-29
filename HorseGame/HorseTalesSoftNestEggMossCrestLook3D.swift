import SceneKit
import UIKit

/// Soft HT SoftNestEggMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNestEggMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKbiBlooms(on: root)
        addKbiStems(on: root)
        addKbiLeaves(on: root)
        addKbiBees(on: root)
        addKbiDew(on: root)
        addKbiGrass(on: root)
        addKbiButterfly(on: root)
        addKbiStone(on: root)
        addKbiSoil(on: root)
        addKbiCloth(on: root)
        addKbiBase(on: root)
        addKbiShadow(on: root)
        polishSoftNestEggMossCrestMaterials(on: root)
    }

    private static func addKbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNestEggMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKbiStems(on root: SCNNode) {
        if root.childNode(withName: "htKbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNestEggMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNestEggMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKbiBees(on root: SCNNode) {
        if root.childNode(withName: "htKbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNestEggMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKbiDew(on root: SCNNode) {
        if root.childNode(withName: "htKbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNestEggMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htKbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNestEggMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNestEggMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKbiStone(on root: SCNNode) {
        if root.childNode(withName: "htKbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNestEggMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htKbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNestEggMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htKbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNestEggMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKbiBase(on root: SCNNode) {
        if root.childNode(withName: "htKbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNestEggMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htKbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNestEggMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNestEggMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
