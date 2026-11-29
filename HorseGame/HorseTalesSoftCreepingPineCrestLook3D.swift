import SceneKit
import UIKit

/// Soft HT SoftCreepingPineCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCreepingPineCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYanBlooms(on: root)
        addYanStems(on: root)
        addYanLeaves(on: root)
        addYanBees(on: root)
        addYanDew(on: root)
        addYanGrass(on: root)
        addYanButterfly(on: root)
        addYanStone(on: root)
        addYanSoil(on: root)
        addYanCloth(on: root)
        addYanBase(on: root)
        addYanShadow(on: root)
        polishSoftCreepingPineCrestMaterials(on: root)
    }

    private static func addYanBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYanBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYanBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCreepingPineCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYanStems(on root: SCNNode) {
        if root.childNode(withName: "htYanStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYanStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCreepingPineCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYanLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYanLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYanLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCreepingPineCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYanBees(on root: SCNNode) {
        if root.childNode(withName: "htYanBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYanBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCreepingPineCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYanDew(on root: SCNNode) {
        if root.childNode(withName: "htYanDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYanDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCreepingPineCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYanGrass(on root: SCNNode) {
        if root.childNode(withName: "htYanGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYanGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCreepingPineCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYanButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYanButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYanButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCreepingPineCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYanStone(on root: SCNNode) {
        if root.childNode(withName: "htYanStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYanStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCreepingPineCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYanSoil(on root: SCNNode) {
        if root.childNode(withName: "htYanSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYanSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCreepingPineCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYanCloth(on root: SCNNode) {
        if root.childNode(withName: "htYanCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYanCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCreepingPineCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYanBase(on root: SCNNode) {
        if root.childNode(withName: "htYanBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYanBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCreepingPineCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYanShadow(on root: SCNNode) {
        if root.childNode(withName: "htYanShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYanShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCreepingPineCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCreepingPineCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
