import SceneKit
import UIKit

/// Soft HT SoftVerticalBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVerticalBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNTBlooms(on: root)
        addFNTStems(on: root)
        addFNTLeaves(on: root)
        addFNTBees(on: root)
        addFNTDew(on: root)
        addFNTGrass(on: root)
        addFNTButterfly(on: root)
        addFNTStone(on: root)
        addFNTSoil(on: root)
        addFNTCloth(on: root)
        addFNTBase(on: root)
        addFNTShadow(on: root)
        polishSoftVerticalBarnMossCrestMaterials(on: root)
    }

    private static func addFNTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softVerticalBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNTStems(on root: SCNNode) {
        if root.childNode(withName: "htFNTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softVerticalBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softVerticalBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNTBees(on root: SCNNode) {
        if root.childNode(withName: "htFNTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softVerticalBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNTDew(on root: SCNNode) {
        if root.childNode(withName: "htFNTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softVerticalBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNTGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softVerticalBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softVerticalBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNTStone(on root: SCNNode) {
        if root.childNode(withName: "htFNTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softVerticalBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNTSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVerticalBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNTCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVerticalBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNTBase(on root: SCNNode) {
        if root.childNode(withName: "htFNTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVerticalBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNTShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVerticalBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVerticalBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
