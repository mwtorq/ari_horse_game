import SceneKit
import UIKit

/// Soft HT SoftFlagLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWRBlooms(on: root)
        addIWRStems(on: root)
        addIWRLeaves(on: root)
        addIWRBees(on: root)
        addIWRDew(on: root)
        addIWRGrass(on: root)
        addIWRButterfly(on: root)
        addIWRStone(on: root)
        addIWRSoil(on: root)
        addIWRCloth(on: root)
        addIWRBase(on: root)
        addIWRShadow(on: root)
        polishSoftFlagLabelMossCrestMaterials(on: root)
    }

    private static func addIWRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWRStems(on root: SCNNode) {
        if root.childNode(withName: "htIWRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWRBees(on root: SCNNode) {
        if root.childNode(withName: "htIWRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWRDew(on root: SCNNode) {
        if root.childNode(withName: "htIWRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWRGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWRStone(on root: SCNNode) {
        if root.childNode(withName: "htIWRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWRSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFlagLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWRCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFlagLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWRBase(on root: SCNNode) {
        if root.childNode(withName: "htIWRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFlagLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWRShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFlagLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
