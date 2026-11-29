import SceneKit
import UIKit

/// Soft HT SoftBarnOwlShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnOwlShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSDBlooms(on: root)
        addDSDStems(on: root)
        addDSDLeaves(on: root)
        addDSDBees(on: root)
        addDSDDew(on: root)
        addDSDGrass(on: root)
        addDSDButterfly(on: root)
        addDSDStone(on: root)
        addDSDSoil(on: root)
        addDSDCloth(on: root)
        addDSDBase(on: root)
        addDSDShadow(on: root)
        polishSoftBarnOwlShelfMossCrestMaterials(on: root)
    }

    private static func addDSDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnOwlShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSDStems(on root: SCNNode) {
        if root.childNode(withName: "htDSDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnOwlShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnOwlShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSDBees(on root: SCNNode) {
        if root.childNode(withName: "htDSDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnOwlShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSDDew(on root: SCNNode) {
        if root.childNode(withName: "htDSDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnOwlShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnOwlShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnOwlShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSDStone(on root: SCNNode) {
        if root.childNode(withName: "htDSDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnOwlShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnOwlShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnOwlShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSDBase(on root: SCNNode) {
        if root.childNode(withName: "htDSDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnOwlShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarnOwlShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnOwlShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
