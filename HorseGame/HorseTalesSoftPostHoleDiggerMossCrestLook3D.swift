import SceneKit
import UIKit

/// Soft HT SoftPostHoleDiggerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPostHoleDiggerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLDBlooms(on: root)
        addDLDStems(on: root)
        addDLDLeaves(on: root)
        addDLDBees(on: root)
        addDLDDew(on: root)
        addDLDGrass(on: root)
        addDLDButterfly(on: root)
        addDLDStone(on: root)
        addDLDSoil(on: root)
        addDLDCloth(on: root)
        addDLDBase(on: root)
        addDLDShadow(on: root)
        polishSoftPostHoleDiggerMossCrestMaterials(on: root)
    }

    private static func addDLDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLDBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPostHoleDiggerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLDStems(on root: SCNNode) {
        if root.childNode(withName: "htDLDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLDStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPostHoleDiggerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLDLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPostHoleDiggerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLDBees(on root: SCNNode) {
        if root.childNode(withName: "htDLDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLDBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPostHoleDiggerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLDDew(on root: SCNNode) {
        if root.childNode(withName: "htDLDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLDDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPostHoleDiggerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLDGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPostHoleDiggerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLDButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPostHoleDiggerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLDStone(on root: SCNNode) {
        if root.childNode(withName: "htDLDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLDStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPostHoleDiggerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLDSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPostHoleDiggerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLDCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPostHoleDiggerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLDBase(on root: SCNNode) {
        if root.childNode(withName: "htDLDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLDBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPostHoleDiggerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLDShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPostHoleDiggerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPostHoleDiggerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
