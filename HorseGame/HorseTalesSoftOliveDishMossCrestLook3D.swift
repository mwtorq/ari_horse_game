import SceneKit
import UIKit

/// Soft HT SoftOliveDishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOliveDishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWTBlooms(on: root)
        addDWTStems(on: root)
        addDWTLeaves(on: root)
        addDWTBees(on: root)
        addDWTDew(on: root)
        addDWTGrass(on: root)
        addDWTButterfly(on: root)
        addDWTStone(on: root)
        addDWTSoil(on: root)
        addDWTCloth(on: root)
        addDWTBase(on: root)
        addDWTShadow(on: root)
        polishSoftOliveDishMossCrestMaterials(on: root)
    }

    private static func addDWTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softOliveDishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWTStems(on root: SCNNode) {
        if root.childNode(withName: "htDWTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softOliveDishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softOliveDishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWTBees(on root: SCNNode) {
        if root.childNode(withName: "htDWTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softOliveDishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWTDew(on root: SCNNode) {
        if root.childNode(withName: "htDWTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softOliveDishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softOliveDishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softOliveDishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWTStone(on root: SCNNode) {
        if root.childNode(withName: "htDWTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softOliveDishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDWTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softOliveDishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDWTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softOliveDishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWTBase(on root: SCNNode) {
        if root.childNode(withName: "htDWTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softOliveDishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softOliveDishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOliveDishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
