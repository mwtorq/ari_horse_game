import SceneKit
import UIKit

/// Soft HT SoftNozzleInsulatorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNozzleInsulatorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIRBlooms(on: root)
        addEIRStems(on: root)
        addEIRLeaves(on: root)
        addEIRBees(on: root)
        addEIRDew(on: root)
        addEIRGrass(on: root)
        addEIRButterfly(on: root)
        addEIRStone(on: root)
        addEIRSoil(on: root)
        addEIRCloth(on: root)
        addEIRBase(on: root)
        addEIRShadow(on: root)
        polishSoftNozzleInsulatorMossCrestMaterials(on: root)
    }

    private static func addEIRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softNozzleInsulatorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIRStems(on root: SCNNode) {
        if root.childNode(withName: "htEIRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softNozzleInsulatorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softNozzleInsulatorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIRBees(on root: SCNNode) {
        if root.childNode(withName: "htEIRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softNozzleInsulatorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIRDew(on root: SCNNode) {
        if root.childNode(withName: "htEIRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softNozzleInsulatorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIRGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softNozzleInsulatorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softNozzleInsulatorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIRStone(on root: SCNNode) {
        if root.childNode(withName: "htEIRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softNozzleInsulatorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIRSoil(on root: SCNNode) {
        if root.childNode(withName: "htEIRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNozzleInsulatorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIRCloth(on root: SCNNode) {
        if root.childNode(withName: "htEIRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNozzleInsulatorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIRBase(on root: SCNNode) {
        if root.childNode(withName: "htEIRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNozzleInsulatorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIRShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNozzleInsulatorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNozzleInsulatorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
