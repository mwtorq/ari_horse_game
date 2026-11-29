import SceneKit
import UIKit

/// Soft HT SoftFanClubCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFanClubCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQanBlooms(on: root)
        addQanStems(on: root)
        addQanLeaves(on: root)
        addQanBees(on: root)
        addQanDew(on: root)
        addQanGrass(on: root)
        addQanButterfly(on: root)
        addQanStone(on: root)
        addQanSoil(on: root)
        addQanCloth(on: root)
        addQanBase(on: root)
        addQanShadow(on: root)
        polishSoftFanClubCrestMaterials(on: root)
    }

    private static func addQanBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQanBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQanBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFanClubCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQanStems(on root: SCNNode) {
        if root.childNode(withName: "htQanStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQanStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFanClubCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQanLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQanLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQanLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFanClubCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQanBees(on root: SCNNode) {
        if root.childNode(withName: "htQanBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQanBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFanClubCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQanDew(on root: SCNNode) {
        if root.childNode(withName: "htQanDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQanDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFanClubCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQanGrass(on root: SCNNode) {
        if root.childNode(withName: "htQanGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQanGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFanClubCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQanButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQanButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQanButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFanClubCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQanStone(on root: SCNNode) {
        if root.childNode(withName: "htQanStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQanStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFanClubCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQanSoil(on root: SCNNode) {
        if root.childNode(withName: "htQanSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQanSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFanClubCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQanCloth(on root: SCNNode) {
        if root.childNode(withName: "htQanCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQanCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFanClubCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQanBase(on root: SCNNode) {
        if root.childNode(withName: "htQanBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQanBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFanClubCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQanShadow(on root: SCNNode) {
        if root.childNode(withName: "htQanShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQanShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFanClubCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFanClubCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
