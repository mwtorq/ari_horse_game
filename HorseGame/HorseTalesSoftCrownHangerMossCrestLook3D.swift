import SceneKit
import UIKit

/// Soft HT SoftCrownHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGTBlooms(on: root)
        addJGTStems(on: root)
        addJGTLeaves(on: root)
        addJGTBees(on: root)
        addJGTDew(on: root)
        addJGTGrass(on: root)
        addJGTButterfly(on: root)
        addJGTStone(on: root)
        addJGTSoil(on: root)
        addJGTCloth(on: root)
        addJGTBase(on: root)
        addJGTShadow(on: root)
        polishSoftCrownHangerMossCrestMaterials(on: root)
    }

    private static func addJGTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGTStems(on root: SCNNode) {
        if root.childNode(withName: "htJGTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGTBees(on root: SCNNode) {
        if root.childNode(withName: "htJGTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGTDew(on root: SCNNode) {
        if root.childNode(withName: "htJGTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGTStone(on root: SCNNode) {
        if root.childNode(withName: "htJGTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJGTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrownHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJGTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrownHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGTBase(on root: SCNNode) {
        if root.childNode(withName: "htJGTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrownHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrownHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
