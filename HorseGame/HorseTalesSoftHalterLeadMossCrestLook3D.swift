import SceneKit
import UIKit

/// Soft HT SoftHalterLeadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterLeadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRRBlooms(on: root)
        addHRRStems(on: root)
        addHRRLeaves(on: root)
        addHRRBees(on: root)
        addHRRDew(on: root)
        addHRRGrass(on: root)
        addHRRButterfly(on: root)
        addHRRStone(on: root)
        addHRRSoil(on: root)
        addHRRCloth(on: root)
        addHRRBase(on: root)
        addHRRShadow(on: root)
        polishSoftHalterLeadMossCrestMaterials(on: root)
    }

    private static func addHRRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterLeadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRRStems(on root: SCNNode) {
        if root.childNode(withName: "htHRRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterLeadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterLeadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRRBees(on root: SCNNode) {
        if root.childNode(withName: "htHRRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterLeadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRRDew(on root: SCNNode) {
        if root.childNode(withName: "htHRRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterLeadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterLeadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterLeadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRRStone(on root: SCNNode) {
        if root.childNode(withName: "htHRRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterLeadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHalterLeadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHalterLeadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRRBase(on root: SCNNode) {
        if root.childNode(withName: "htHRRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHalterLeadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHalterLeadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterLeadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
