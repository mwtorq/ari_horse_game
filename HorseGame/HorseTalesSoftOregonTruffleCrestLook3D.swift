import SceneKit
import UIKit

/// Soft HT SoftOregonTruffleCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOregonTruffleCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOrgBlooms(on: root)
        addOrgStems(on: root)
        addOrgLeaves(on: root)
        addOrgBees(on: root)
        addOrgDew(on: root)
        addOrgGrass(on: root)
        addOrgButterfly(on: root)
        addOrgStone(on: root)
        addOrgSoil(on: root)
        addOrgCloth(on: root)
        addOrgBase(on: root)
        addOrgShadow(on: root)
        polishSoftOregonTruffleCrestMaterials(on: root)
    }

    private static func addOrgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOrgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrgBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softOregonTruffleCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOrgStems(on root: SCNNode) {
        if root.childNode(withName: "htOrgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrgStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softOregonTruffleCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOrgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOrgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrgLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softOregonTruffleCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOrgBees(on root: SCNNode) {
        if root.childNode(withName: "htOrgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrgBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softOregonTruffleCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOrgDew(on root: SCNNode) {
        if root.childNode(withName: "htOrgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrgDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softOregonTruffleCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOrgGrass(on root: SCNNode) {
        if root.childNode(withName: "htOrgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrgGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softOregonTruffleCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOrgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOrgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrgButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softOregonTruffleCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOrgStone(on root: SCNNode) {
        if root.childNode(withName: "htOrgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrgStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softOregonTruffleCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOrgSoil(on root: SCNNode) {
        if root.childNode(withName: "htOrgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrgSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOregonTruffleCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOrgCloth(on root: SCNNode) {
        if root.childNode(withName: "htOrgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrgCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOregonTruffleCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOrgBase(on root: SCNNode) {
        if root.childNode(withName: "htOrgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrgBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOregonTruffleCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOrgShadow(on root: SCNNode) {
        if root.childNode(withName: "htOrgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrgShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOregonTruffleCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOregonTruffleCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
