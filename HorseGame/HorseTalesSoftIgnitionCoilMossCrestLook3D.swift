import SceneKit
import UIKit

/// Soft HT SoftIgnitionCoilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIgnitionCoilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRDBlooms(on: root)
        addCRDStems(on: root)
        addCRDLeaves(on: root)
        addCRDBees(on: root)
        addCRDDew(on: root)
        addCRDGrass(on: root)
        addCRDButterfly(on: root)
        addCRDStone(on: root)
        addCRDSoil(on: root)
        addCRDCloth(on: root)
        addCRDBase(on: root)
        addCRDShadow(on: root)
        polishSoftIgnitionCoilMossCrestMaterials(on: root)
    }

    private static func addCRDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRDBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softIgnitionCoilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRDStems(on root: SCNNode) {
        if root.childNode(withName: "htCRDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRDStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softIgnitionCoilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRDLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softIgnitionCoilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRDBees(on root: SCNNode) {
        if root.childNode(withName: "htCRDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRDBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softIgnitionCoilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRDDew(on root: SCNNode) {
        if root.childNode(withName: "htCRDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRDDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softIgnitionCoilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRDGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softIgnitionCoilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRDButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softIgnitionCoilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRDStone(on root: SCNNode) {
        if root.childNode(withName: "htCRDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRDStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softIgnitionCoilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRDSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIgnitionCoilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRDCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIgnitionCoilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRDBase(on root: SCNNode) {
        if root.childNode(withName: "htCRDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRDBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIgnitionCoilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRDShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIgnitionCoilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIgnitionCoilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
