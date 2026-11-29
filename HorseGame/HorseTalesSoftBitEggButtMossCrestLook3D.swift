import SceneKit
import UIKit

/// Soft HT SoftBitEggButtMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitEggButtMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZDBlooms(on: root)
        addHZDStems(on: root)
        addHZDLeaves(on: root)
        addHZDBees(on: root)
        addHZDDew(on: root)
        addHZDGrass(on: root)
        addHZDButterfly(on: root)
        addHZDStone(on: root)
        addHZDSoil(on: root)
        addHZDCloth(on: root)
        addHZDBase(on: root)
        addHZDShadow(on: root)
        polishSoftBitEggButtMossCrestMaterials(on: root)
    }

    private static func addHZDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitEggButtMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZDStems(on root: SCNNode) {
        if root.childNode(withName: "htHZDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitEggButtMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitEggButtMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZDBees(on root: SCNNode) {
        if root.childNode(withName: "htHZDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitEggButtMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZDDew(on root: SCNNode) {
        if root.childNode(withName: "htHZDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitEggButtMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitEggButtMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitEggButtMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZDStone(on root: SCNNode) {
        if root.childNode(withName: "htHZDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitEggButtMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitEggButtMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitEggButtMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZDBase(on root: SCNNode) {
        if root.childNode(withName: "htHZDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitEggButtMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitEggButtMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitEggButtMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
