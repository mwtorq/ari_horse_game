import SceneKit
import UIKit

/// Soft HT SoftDieGrinderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDieGrinderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVDBlooms(on: root)
        addCVDStems(on: root)
        addCVDLeaves(on: root)
        addCVDBees(on: root)
        addCVDDew(on: root)
        addCVDGrass(on: root)
        addCVDButterfly(on: root)
        addCVDStone(on: root)
        addCVDSoil(on: root)
        addCVDCloth(on: root)
        addCVDBase(on: root)
        addCVDShadow(on: root)
        polishSoftDieGrinderMossCrestMaterials(on: root)
    }

    private static func addCVDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVDBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDieGrinderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVDStems(on root: SCNNode) {
        if root.childNode(withName: "htCVDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVDStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDieGrinderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVDLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDieGrinderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVDBees(on root: SCNNode) {
        if root.childNode(withName: "htCVDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVDBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDieGrinderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVDDew(on root: SCNNode) {
        if root.childNode(withName: "htCVDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVDDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDieGrinderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVDGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDieGrinderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVDButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDieGrinderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVDStone(on root: SCNNode) {
        if root.childNode(withName: "htCVDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVDStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDieGrinderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVDSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDieGrinderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVDCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDieGrinderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVDBase(on root: SCNNode) {
        if root.childNode(withName: "htCVDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVDBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDieGrinderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVDShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDieGrinderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDieGrinderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
