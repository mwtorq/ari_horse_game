import SceneKit
import UIKit

/// Soft HT SoftBaconStripMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBaconStripMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFgyBlooms(on: root)
        addFgyStems(on: root)
        addFgyLeaves(on: root)
        addFgyBees(on: root)
        addFgyDew(on: root)
        addFgyGrass(on: root)
        addFgyButterfly(on: root)
        addFgyStone(on: root)
        addFgySoil(on: root)
        addFgyCloth(on: root)
        addFgyBase(on: root)
        addFgyShadow(on: root)
        polishSoftBaconStripMossCrestMaterials(on: root)
    }

    private static func addFgyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFgyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgyBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBaconStripMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFgyStems(on root: SCNNode) {
        if root.childNode(withName: "htFgyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgyStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBaconStripMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFgyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFgyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgyLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBaconStripMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFgyBees(on root: SCNNode) {
        if root.childNode(withName: "htFgyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgyBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBaconStripMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFgyDew(on root: SCNNode) {
        if root.childNode(withName: "htFgyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgyDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBaconStripMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFgyGrass(on root: SCNNode) {
        if root.childNode(withName: "htFgyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgyGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBaconStripMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFgyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFgyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgyButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBaconStripMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFgyStone(on root: SCNNode) {
        if root.childNode(withName: "htFgyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgyStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBaconStripMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFgySoil(on root: SCNNode) {
        if root.childNode(withName: "htFgySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgySoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBaconStripMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFgyCloth(on root: SCNNode) {
        if root.childNode(withName: "htFgyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgyCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBaconStripMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFgyBase(on root: SCNNode) {
        if root.childNode(withName: "htFgyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgyBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBaconStripMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFgyShadow(on root: SCNNode) {
        if root.childNode(withName: "htFgyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFgyShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBaconStripMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBaconStripMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
