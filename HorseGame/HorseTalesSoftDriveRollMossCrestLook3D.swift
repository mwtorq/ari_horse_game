import SceneKit
import UIKit

/// Soft HT SoftDriveRollMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDriveRollMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEITBlooms(on: root)
        addEITStems(on: root)
        addEITLeaves(on: root)
        addEITBees(on: root)
        addEITDew(on: root)
        addEITGrass(on: root)
        addEITButterfly(on: root)
        addEITStone(on: root)
        addEITSoil(on: root)
        addEITCloth(on: root)
        addEITBase(on: root)
        addEITShadow(on: root)
        polishSoftDriveRollMossCrestMaterials(on: root)
    }

    private static func addEITBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEITBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEITBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softDriveRollMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEITStems(on root: SCNNode) {
        if root.childNode(withName: "htEITStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEITStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softDriveRollMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEITLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEITLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEITLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softDriveRollMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEITBees(on root: SCNNode) {
        if root.childNode(withName: "htEITBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEITBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softDriveRollMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEITDew(on root: SCNNode) {
        if root.childNode(withName: "htEITDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEITDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softDriveRollMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEITGrass(on root: SCNNode) {
        if root.childNode(withName: "htEITGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEITGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softDriveRollMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEITButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEITButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEITButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softDriveRollMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEITStone(on root: SCNNode) {
        if root.childNode(withName: "htEITStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEITStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softDriveRollMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEITSoil(on root: SCNNode) {
        if root.childNode(withName: "htEITSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEITSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDriveRollMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEITCloth(on root: SCNNode) {
        if root.childNode(withName: "htEITCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEITCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDriveRollMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEITBase(on root: SCNNode) {
        if root.childNode(withName: "htEITBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEITBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDriveRollMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEITShadow(on root: SCNNode) {
        if root.childNode(withName: "htEITShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEITShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDriveRollMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDriveRollMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
