import SceneKit
import UIKit

/// Soft HT SoftHoarfrostMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoarfrostMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHapBlooms(on: root)
        addHapStems(on: root)
        addHapLeaves(on: root)
        addHapBees(on: root)
        addHapDew(on: root)
        addHapGrass(on: root)
        addHapButterfly(on: root)
        addHapStone(on: root)
        addHapSoil(on: root)
        addHapCloth(on: root)
        addHapBase(on: root)
        addHapShadow(on: root)
        polishSoftHoarfrostMossCrestMaterials(on: root)
    }

    private static func addHapBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHapBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHapBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoarfrostMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHapStems(on root: SCNNode) {
        if root.childNode(withName: "htHapStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHapStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoarfrostMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHapLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHapLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHapLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoarfrostMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHapBees(on root: SCNNode) {
        if root.childNode(withName: "htHapBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHapBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoarfrostMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHapDew(on root: SCNNode) {
        if root.childNode(withName: "htHapDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHapDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoarfrostMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHapGrass(on root: SCNNode) {
        if root.childNode(withName: "htHapGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHapGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoarfrostMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHapButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHapButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHapButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoarfrostMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHapStone(on root: SCNNode) {
        if root.childNode(withName: "htHapStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHapStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoarfrostMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHapSoil(on root: SCNNode) {
        if root.childNode(withName: "htHapSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHapSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoarfrostMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHapCloth(on root: SCNNode) {
        if root.childNode(withName: "htHapCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHapCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoarfrostMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHapBase(on root: SCNNode) {
        if root.childNode(withName: "htHapBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHapBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoarfrostMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHapShadow(on root: SCNNode) {
        if root.childNode(withName: "htHapShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHapShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoarfrostMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoarfrostMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
