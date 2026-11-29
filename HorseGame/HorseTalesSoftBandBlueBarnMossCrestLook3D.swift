import SceneKit
import UIKit

/// Soft HT SoftBandBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMDBlooms(on: root)
        addKMDStems(on: root)
        addKMDLeaves(on: root)
        addKMDBees(on: root)
        addKMDDew(on: root)
        addKMDGrass(on: root)
        addKMDButterfly(on: root)
        addKMDStone(on: root)
        addKMDSoil(on: root)
        addKMDCloth(on: root)
        addKMDBase(on: root)
        addKMDShadow(on: root)
        polishSoftBandBlueBarnMossCrestMaterials(on: root)
    }

    private static func addKMDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMDStems(on root: SCNNode) {
        if root.childNode(withName: "htKMDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMDBees(on root: SCNNode) {
        if root.childNode(withName: "htKMDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMDDew(on root: SCNNode) {
        if root.childNode(withName: "htKMDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMDGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMDStone(on root: SCNNode) {
        if root.childNode(withName: "htKMDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMDSoil(on root: SCNNode) {
        if root.childNode(withName: "htKMDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBandBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMDCloth(on root: SCNNode) {
        if root.childNode(withName: "htKMDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBandBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMDBase(on root: SCNNode) {
        if root.childNode(withName: "htKMDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBandBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMDShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBandBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
