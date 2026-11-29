import SceneKit
import UIKit

/// Soft HT SoftRadiatorCapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRadiatorCapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRLBlooms(on: root)
        addCRLStems(on: root)
        addCRLLeaves(on: root)
        addCRLBees(on: root)
        addCRLDew(on: root)
        addCRLGrass(on: root)
        addCRLButterfly(on: root)
        addCRLStone(on: root)
        addCRLSoil(on: root)
        addCRLCloth(on: root)
        addCRLBase(on: root)
        addCRLShadow(on: root)
        polishSoftRadiatorCapMossCrestMaterials(on: root)
    }

    private static func addCRLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRLBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRadiatorCapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRLStems(on root: SCNNode) {
        if root.childNode(withName: "htCRLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRLStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRadiatorCapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRLLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRadiatorCapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRLBees(on root: SCNNode) {
        if root.childNode(withName: "htCRLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRLBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRadiatorCapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRLDew(on root: SCNNode) {
        if root.childNode(withName: "htCRLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRLDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRadiatorCapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRLGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRadiatorCapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRLButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRadiatorCapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRLStone(on root: SCNNode) {
        if root.childNode(withName: "htCRLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRLStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRadiatorCapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRLSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRadiatorCapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRLCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRadiatorCapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRLBase(on root: SCNNode) {
        if root.childNode(withName: "htCRLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRLBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRadiatorCapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRLShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRadiatorCapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRadiatorCapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
