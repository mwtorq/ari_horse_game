import SceneKit
import UIKit

/// Soft HT SoftWristGuardRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWristGuardRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNTBlooms(on: root)
        addGNTStems(on: root)
        addGNTLeaves(on: root)
        addGNTBees(on: root)
        addGNTDew(on: root)
        addGNTGrass(on: root)
        addGNTButterfly(on: root)
        addGNTStone(on: root)
        addGNTSoil(on: root)
        addGNTCloth(on: root)
        addGNTBase(on: root)
        addGNTShadow(on: root)
        polishSoftWristGuardRaceMossCrestMaterials(on: root)
    }

    private static func addGNTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWristGuardRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNTStems(on root: SCNNode) {
        if root.childNode(withName: "htGNTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWristGuardRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWristGuardRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNTBees(on root: SCNNode) {
        if root.childNode(withName: "htGNTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWristGuardRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNTDew(on root: SCNNode) {
        if root.childNode(withName: "htGNTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWristGuardRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWristGuardRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWristGuardRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNTStone(on root: SCNNode) {
        if root.childNode(withName: "htGNTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWristGuardRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWristGuardRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWristGuardRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNTBase(on root: SCNNode) {
        if root.childNode(withName: "htGNTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWristGuardRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWristGuardRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWristGuardRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
