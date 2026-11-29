import SceneKit
import UIKit

/// Soft HT SoftSkyBlueAsterCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSkyBlueAsterCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSqaBlooms(on: root)
        addSqaStems(on: root)
        addSqaLeaves(on: root)
        addSqaBees(on: root)
        addSqaDew(on: root)
        addSqaGrass(on: root)
        addSqaButterfly(on: root)
        addSqaStone(on: root)
        addSqaSoil(on: root)
        addSqaCloth(on: root)
        addSqaBase(on: root)
        addSqaShadow(on: root)
        polishSoftSkyBlueAsterCrestMaterials(on: root)
    }

    private static func addSqaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSqaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqaBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSkyBlueAsterCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqaStems(on root: SCNNode) {
        if root.childNode(withName: "htSqaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqaStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSkyBlueAsterCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSqaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqaLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSkyBlueAsterCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSqaBees(on root: SCNNode) {
        if root.childNode(withName: "htSqaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqaBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSkyBlueAsterCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqaDew(on root: SCNNode) {
        if root.childNode(withName: "htSqaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqaDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSkyBlueAsterCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSqaGrass(on root: SCNNode) {
        if root.childNode(withName: "htSqaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqaGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSkyBlueAsterCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSqaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSqaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqaButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSkyBlueAsterCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqaStone(on root: SCNNode) {
        if root.childNode(withName: "htSqaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqaStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSkyBlueAsterCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqaSoil(on root: SCNNode) {
        if root.childNode(withName: "htSqaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqaSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSkyBlueAsterCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqaCloth(on root: SCNNode) {
        if root.childNode(withName: "htSqaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqaCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSkyBlueAsterCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqaBase(on root: SCNNode) {
        if root.childNode(withName: "htSqaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqaBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSkyBlueAsterCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqaShadow(on root: SCNNode) {
        if root.childNode(withName: "htSqaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqaShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSkyBlueAsterCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSkyBlueAsterCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
