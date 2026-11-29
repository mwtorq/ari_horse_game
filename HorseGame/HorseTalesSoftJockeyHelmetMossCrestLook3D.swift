import SceneKit
import UIKit

/// Soft HT SoftJockeyHelmetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJockeyHelmetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKTBlooms(on: root)
        addGKTStems(on: root)
        addGKTLeaves(on: root)
        addGKTBees(on: root)
        addGKTDew(on: root)
        addGKTGrass(on: root)
        addGKTButterfly(on: root)
        addGKTStone(on: root)
        addGKTSoil(on: root)
        addGKTCloth(on: root)
        addGKTBase(on: root)
        addGKTShadow(on: root)
        polishSoftJockeyHelmetMossCrestMaterials(on: root)
    }

    private static func addGKTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJockeyHelmetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKTStems(on root: SCNNode) {
        if root.childNode(withName: "htGKTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJockeyHelmetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJockeyHelmetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKTBees(on root: SCNNode) {
        if root.childNode(withName: "htGKTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJockeyHelmetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKTDew(on root: SCNNode) {
        if root.childNode(withName: "htGKTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJockeyHelmetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJockeyHelmetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJockeyHelmetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKTStone(on root: SCNNode) {
        if root.childNode(withName: "htGKTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJockeyHelmetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGKTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJockeyHelmetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGKTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJockeyHelmetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKTBase(on root: SCNNode) {
        if root.childNode(withName: "htGKTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJockeyHelmetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJockeyHelmetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJockeyHelmetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
