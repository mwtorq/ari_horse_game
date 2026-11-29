import SceneKit
import UIKit

/// Soft HT SoftShiningClubCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShiningClubCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUanBlooms(on: root)
        addUanStems(on: root)
        addUanLeaves(on: root)
        addUanBees(on: root)
        addUanDew(on: root)
        addUanGrass(on: root)
        addUanButterfly(on: root)
        addUanStone(on: root)
        addUanSoil(on: root)
        addUanCloth(on: root)
        addUanBase(on: root)
        addUanShadow(on: root)
        polishSoftShiningClubCrestMaterials(on: root)
    }

    private static func addUanBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUanBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUanBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softShiningClubCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUanStems(on root: SCNNode) {
        if root.childNode(withName: "htUanStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUanStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softShiningClubCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUanLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUanLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUanLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softShiningClubCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUanBees(on root: SCNNode) {
        if root.childNode(withName: "htUanBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUanBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softShiningClubCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUanDew(on root: SCNNode) {
        if root.childNode(withName: "htUanDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUanDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softShiningClubCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUanGrass(on root: SCNNode) {
        if root.childNode(withName: "htUanGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUanGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softShiningClubCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUanButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUanButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUanButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softShiningClubCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUanStone(on root: SCNNode) {
        if root.childNode(withName: "htUanStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUanStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softShiningClubCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUanSoil(on root: SCNNode) {
        if root.childNode(withName: "htUanSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUanSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShiningClubCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUanCloth(on root: SCNNode) {
        if root.childNode(withName: "htUanCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUanCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShiningClubCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUanBase(on root: SCNNode) {
        if root.childNode(withName: "htUanBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUanBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShiningClubCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUanShadow(on root: SCNNode) {
        if root.childNode(withName: "htUanShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUanShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShiningClubCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShiningClubCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
