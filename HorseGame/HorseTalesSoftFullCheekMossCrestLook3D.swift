import SceneKit
import UIKit

/// Soft HT SoftFullCheekMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFullCheekMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWTBlooms(on: root)
        addAWTStems(on: root)
        addAWTLeaves(on: root)
        addAWTBees(on: root)
        addAWTDew(on: root)
        addAWTGrass(on: root)
        addAWTButterfly(on: root)
        addAWTStone(on: root)
        addAWTSoil(on: root)
        addAWTCloth(on: root)
        addAWTBase(on: root)
        addAWTShadow(on: root)
        polishSoftFullCheekMossCrestMaterials(on: root)
    }

    private static func addAWTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFullCheekMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWTStems(on root: SCNNode) {
        if root.childNode(withName: "htAWTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFullCheekMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFullCheekMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWTBees(on root: SCNNode) {
        if root.childNode(withName: "htAWTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFullCheekMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWTDew(on root: SCNNode) {
        if root.childNode(withName: "htAWTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFullCheekMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWTGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFullCheekMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFullCheekMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWTStone(on root: SCNNode) {
        if root.childNode(withName: "htAWTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFullCheekMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWTSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFullCheekMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWTCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFullCheekMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWTBase(on root: SCNNode) {
        if root.childNode(withName: "htAWTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFullCheekMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWTShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFullCheekMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFullCheekMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
