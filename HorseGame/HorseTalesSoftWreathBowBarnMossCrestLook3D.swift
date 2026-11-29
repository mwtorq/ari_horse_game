import SceneKit
import UIKit

/// Soft HT SoftWreathBowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathBowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFTBlooms(on: root)
        addJFTStems(on: root)
        addJFTLeaves(on: root)
        addJFTBees(on: root)
        addJFTDew(on: root)
        addJFTGrass(on: root)
        addJFTButterfly(on: root)
        addJFTStone(on: root)
        addJFTSoil(on: root)
        addJFTCloth(on: root)
        addJFTBase(on: root)
        addJFTShadow(on: root)
        polishSoftWreathBowBarnMossCrestMaterials(on: root)
    }

    private static func addJFTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathBowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFTStems(on root: SCNNode) {
        if root.childNode(withName: "htJFTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathBowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathBowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFTBees(on root: SCNNode) {
        if root.childNode(withName: "htJFTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathBowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFTDew(on root: SCNNode) {
        if root.childNode(withName: "htJFTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathBowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathBowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathBowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFTStone(on root: SCNNode) {
        if root.childNode(withName: "htJFTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathBowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWreathBowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWreathBowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFTBase(on root: SCNNode) {
        if root.childNode(withName: "htJFTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWreathBowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWreathBowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathBowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
