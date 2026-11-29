import SceneKit
import UIKit

/// Soft HT SoftTrophyClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPDBlooms(on: root)
        addIPDStems(on: root)
        addIPDLeaves(on: root)
        addIPDBees(on: root)
        addIPDDew(on: root)
        addIPDGrass(on: root)
        addIPDButterfly(on: root)
        addIPDStone(on: root)
        addIPDSoil(on: root)
        addIPDCloth(on: root)
        addIPDBase(on: root)
        addIPDShadow(on: root)
        polishSoftTrophyClothMossCrestMaterials(on: root)
    }

    private static func addIPDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPDStems(on root: SCNNode) {
        if root.childNode(withName: "htIPDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPDBees(on root: SCNNode) {
        if root.childNode(withName: "htIPDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPDDew(on root: SCNNode) {
        if root.childNode(withName: "htIPDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPDGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPDStone(on root: SCNNode) {
        if root.childNode(withName: "htIPDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPDSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrophyClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPDCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrophyClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPDBase(on root: SCNNode) {
        if root.childNode(withName: "htIPDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrophyClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPDShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrophyClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
