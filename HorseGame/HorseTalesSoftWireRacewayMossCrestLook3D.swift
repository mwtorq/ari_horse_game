import SceneKit
import UIKit

/// Soft HT SoftWireRacewayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWireRacewayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEAWBlooms(on: root)
        addEAWStems(on: root)
        addEAWLeaves(on: root)
        addEAWBees(on: root)
        addEAWDew(on: root)
        addEAWGrass(on: root)
        addEAWButterfly(on: root)
        addEAWStone(on: root)
        addEAWSoil(on: root)
        addEAWCloth(on: root)
        addEAWBase(on: root)
        addEAWShadow(on: root)
        polishSoftWireRacewayMossCrestMaterials(on: root)
    }

    private static func addEAWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEAWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWireRacewayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAWStems(on root: SCNNode) {
        if root.childNode(withName: "htEAWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWireRacewayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEAWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWireRacewayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEAWBees(on root: SCNNode) {
        if root.childNode(withName: "htEAWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWireRacewayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAWDew(on root: SCNNode) {
        if root.childNode(withName: "htEAWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWireRacewayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEAWGrass(on root: SCNNode) {
        if root.childNode(withName: "htEAWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWireRacewayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEAWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEAWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWireRacewayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAWStone(on root: SCNNode) {
        if root.childNode(withName: "htEAWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWireRacewayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAWSoil(on root: SCNNode) {
        if root.childNode(withName: "htEAWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWireRacewayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAWCloth(on root: SCNNode) {
        if root.childNode(withName: "htEAWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWireRacewayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAWBase(on root: SCNNode) {
        if root.childNode(withName: "htEAWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWireRacewayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAWShadow(on root: SCNNode) {
        if root.childNode(withName: "htEAWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWireRacewayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWireRacewayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
