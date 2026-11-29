import SceneKit
import UIKit

/// Soft HT SoftInsideCaliperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInsideCaliperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFTBlooms(on: root)
        addEFTStems(on: root)
        addEFTLeaves(on: root)
        addEFTBees(on: root)
        addEFTDew(on: root)
        addEFTGrass(on: root)
        addEFTButterfly(on: root)
        addEFTStone(on: root)
        addEFTSoil(on: root)
        addEFTCloth(on: root)
        addEFTBase(on: root)
        addEFTShadow(on: root)
        polishSoftInsideCaliperMossCrestMaterials(on: root)
    }

    private static func addEFTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softInsideCaliperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFTStems(on root: SCNNode) {
        if root.childNode(withName: "htEFTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softInsideCaliperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softInsideCaliperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFTBees(on root: SCNNode) {
        if root.childNode(withName: "htEFTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softInsideCaliperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFTDew(on root: SCNNode) {
        if root.childNode(withName: "htEFTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softInsideCaliperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFTGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softInsideCaliperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softInsideCaliperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFTStone(on root: SCNNode) {
        if root.childNode(withName: "htEFTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softInsideCaliperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFTSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softInsideCaliperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFTCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softInsideCaliperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFTBase(on root: SCNNode) {
        if root.childNode(withName: "htEFTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softInsideCaliperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFTShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softInsideCaliperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInsideCaliperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
