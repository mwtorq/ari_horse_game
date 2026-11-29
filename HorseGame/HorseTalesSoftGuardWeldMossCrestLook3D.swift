import SceneKit
import UIKit

/// Soft HT SoftGuardWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGuardWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKTBlooms(on: root)
        addEKTStems(on: root)
        addEKTLeaves(on: root)
        addEKTBees(on: root)
        addEKTDew(on: root)
        addEKTGrass(on: root)
        addEKTButterfly(on: root)
        addEKTStone(on: root)
        addEKTSoil(on: root)
        addEKTCloth(on: root)
        addEKTBase(on: root)
        addEKTShadow(on: root)
        polishSoftGuardWeldMossCrestMaterials(on: root)
    }

    private static func addEKTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGuardWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKTStems(on root: SCNNode) {
        if root.childNode(withName: "htEKTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGuardWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGuardWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKTBees(on root: SCNNode) {
        if root.childNode(withName: "htEKTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGuardWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKTDew(on root: SCNNode) {
        if root.childNode(withName: "htEKTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGuardWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKTGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGuardWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGuardWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKTStone(on root: SCNNode) {
        if root.childNode(withName: "htEKTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGuardWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKTSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGuardWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKTCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGuardWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKTBase(on root: SCNNode) {
        if root.childNode(withName: "htEKTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGuardWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKTShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGuardWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGuardWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
