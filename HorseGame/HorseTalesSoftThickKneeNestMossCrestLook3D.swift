import SceneKit
import UIKit

/// Soft HT SoftThickKneeNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThickKneeNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMRBlooms(on: root)
        addBMRStems(on: root)
        addBMRLeaves(on: root)
        addBMRBees(on: root)
        addBMRDew(on: root)
        addBMRGrass(on: root)
        addBMRButterfly(on: root)
        addBMRStone(on: root)
        addBMRSoil(on: root)
        addBMRCloth(on: root)
        addBMRBase(on: root)
        addBMRShadow(on: root)
        polishSoftThickKneeNestMossCrestMaterials(on: root)
    }

    private static func addBMRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMRBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softThickKneeNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMRStems(on root: SCNNode) {
        if root.childNode(withName: "htBMRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMRStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softThickKneeNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMRLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softThickKneeNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMRBees(on root: SCNNode) {
        if root.childNode(withName: "htBMRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMRBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softThickKneeNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMRDew(on root: SCNNode) {
        if root.childNode(withName: "htBMRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMRDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softThickKneeNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMRGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softThickKneeNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMRButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softThickKneeNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMRStone(on root: SCNNode) {
        if root.childNode(withName: "htBMRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMRStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softThickKneeNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMRSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThickKneeNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMRCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThickKneeNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMRBase(on root: SCNNode) {
        if root.childNode(withName: "htBMRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMRBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThickKneeNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMRShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThickKneeNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThickKneeNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
