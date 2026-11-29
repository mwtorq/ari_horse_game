import SceneKit
import UIKit

/// Soft HT SoftWhiteLineTreatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhiteLineTreatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJDBlooms(on: root)
        addCJDStems(on: root)
        addCJDLeaves(on: root)
        addCJDBees(on: root)
        addCJDDew(on: root)
        addCJDGrass(on: root)
        addCJDButterfly(on: root)
        addCJDStone(on: root)
        addCJDSoil(on: root)
        addCJDCloth(on: root)
        addCJDBase(on: root)
        addCJDShadow(on: root)
        polishSoftWhiteLineTreatMossCrestMaterials(on: root)
    }

    private static func addCJDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJDBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhiteLineTreatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJDStems(on root: SCNNode) {
        if root.childNode(withName: "htCJDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJDStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhiteLineTreatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJDLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhiteLineTreatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJDBees(on root: SCNNode) {
        if root.childNode(withName: "htCJDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJDBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhiteLineTreatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJDDew(on root: SCNNode) {
        if root.childNode(withName: "htCJDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJDDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhiteLineTreatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJDGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhiteLineTreatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJDButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhiteLineTreatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJDStone(on root: SCNNode) {
        if root.childNode(withName: "htCJDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJDStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhiteLineTreatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJDSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWhiteLineTreatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJDCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWhiteLineTreatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJDBase(on root: SCNNode) {
        if root.childNode(withName: "htCJDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJDBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWhiteLineTreatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJDShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWhiteLineTreatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhiteLineTreatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
