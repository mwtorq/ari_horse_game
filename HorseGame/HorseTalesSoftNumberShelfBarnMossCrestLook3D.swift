import SceneKit
import UIKit

/// Soft HT SoftNumberShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMUBlooms(on: root)
        addIMUStems(on: root)
        addIMULeaves(on: root)
        addIMUBees(on: root)
        addIMUDew(on: root)
        addIMUGrass(on: root)
        addIMUButterfly(on: root)
        addIMUStone(on: root)
        addIMUSoil(on: root)
        addIMUCloth(on: root)
        addIMUBase(on: root)
        addIMUShadow(on: root)
        polishSoftNumberShelfBarnMossCrestMaterials(on: root)
    }

    private static func addIMUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMUStems(on root: SCNNode) {
        if root.childNode(withName: "htIMUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMUBees(on root: SCNNode) {
        if root.childNode(withName: "htIMUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMUDew(on root: SCNNode) {
        if root.childNode(withName: "htIMUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMUStone(on root: SCNNode) {
        if root.childNode(withName: "htIMUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNumberShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNumberShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMUBase(on root: SCNNode) {
        if root.childNode(withName: "htIMUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNumberShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNumberShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
