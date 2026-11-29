import SceneKit
import UIKit

/// Soft HT SoftQuarterClipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuarterClipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFDBlooms(on: root)
        addCFDStems(on: root)
        addCFDLeaves(on: root)
        addCFDBees(on: root)
        addCFDDew(on: root)
        addCFDGrass(on: root)
        addCFDButterfly(on: root)
        addCFDStone(on: root)
        addCFDSoil(on: root)
        addCFDCloth(on: root)
        addCFDBase(on: root)
        addCFDShadow(on: root)
        polishSoftQuarterClipMossCrestMaterials(on: root)
    }

    private static func addCFDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFDBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuarterClipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFDStems(on root: SCNNode) {
        if root.childNode(withName: "htCFDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFDStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuarterClipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFDLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuarterClipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFDBees(on root: SCNNode) {
        if root.childNode(withName: "htCFDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFDBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuarterClipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFDDew(on root: SCNNode) {
        if root.childNode(withName: "htCFDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFDDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuarterClipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFDGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuarterClipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFDButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuarterClipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFDStone(on root: SCNNode) {
        if root.childNode(withName: "htCFDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFDStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuarterClipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFDSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuarterClipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFDCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuarterClipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFDBase(on root: SCNNode) {
        if root.childNode(withName: "htCFDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFDBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuarterClipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFDShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuarterClipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuarterClipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
