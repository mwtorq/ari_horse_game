import SceneKit
import UIKit

/// Soft HT SoftNosebandRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNosebandRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMABlooms(on: root)
        addGMAStems(on: root)
        addGMALeaves(on: root)
        addGMABees(on: root)
        addGMADew(on: root)
        addGMAGrass(on: root)
        addGMAButterfly(on: root)
        addGMAStone(on: root)
        addGMASoil(on: root)
        addGMACloth(on: root)
        addGMABase(on: root)
        addGMAShadow(on: root)
        polishSoftNosebandRaceMossCrestMaterials(on: root)
    }

    private static func addGMABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNosebandRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMAStems(on root: SCNNode) {
        if root.childNode(withName: "htGMAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNosebandRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNosebandRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMABees(on root: SCNNode) {
        if root.childNode(withName: "htGMABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNosebandRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMADew(on root: SCNNode) {
        if root.childNode(withName: "htGMADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNosebandRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNosebandRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNosebandRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMAStone(on root: SCNNode) {
        if root.childNode(withName: "htGMAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNosebandRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMASoil(on root: SCNNode) {
        if root.childNode(withName: "htGMASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNosebandRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMACloth(on root: SCNNode) {
        if root.childNode(withName: "htGMACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNosebandRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMABase(on root: SCNNode) {
        if root.childNode(withName: "htGMABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNosebandRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNosebandRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNosebandRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
