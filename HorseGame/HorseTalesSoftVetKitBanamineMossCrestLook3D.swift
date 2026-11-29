import SceneKit
import UIKit

/// Soft HT SoftVetKitBanamineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitBanamineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLWBlooms(on: root)
        addHLWStems(on: root)
        addHLWLeaves(on: root)
        addHLWBees(on: root)
        addHLWDew(on: root)
        addHLWGrass(on: root)
        addHLWButterfly(on: root)
        addHLWStone(on: root)
        addHLWSoil(on: root)
        addHLWCloth(on: root)
        addHLWBase(on: root)
        addHLWShadow(on: root)
        polishSoftVetKitBanamineMossCrestMaterials(on: root)
    }

    private static func addHLWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitBanamineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLWStems(on root: SCNNode) {
        if root.childNode(withName: "htHLWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitBanamineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitBanamineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLWBees(on root: SCNNode) {
        if root.childNode(withName: "htHLWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitBanamineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLWDew(on root: SCNNode) {
        if root.childNode(withName: "htHLWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitBanamineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitBanamineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitBanamineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLWStone(on root: SCNNode) {
        if root.childNode(withName: "htHLWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitBanamineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVetKitBanamineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVetKitBanamineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLWBase(on root: SCNNode) {
        if root.childNode(withName: "htHLWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVetKitBanamineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVetKitBanamineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitBanamineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
