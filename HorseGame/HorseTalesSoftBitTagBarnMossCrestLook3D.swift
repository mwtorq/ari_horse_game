import SceneKit
import UIKit

/// Soft HT SoftBitTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZTBlooms(on: root)
        addHZTStems(on: root)
        addHZTLeaves(on: root)
        addHZTBees(on: root)
        addHZTDew(on: root)
        addHZTGrass(on: root)
        addHZTButterfly(on: root)
        addHZTStone(on: root)
        addHZTSoil(on: root)
        addHZTCloth(on: root)
        addHZTBase(on: root)
        addHZTShadow(on: root)
        polishSoftBitTagBarnMossCrestMaterials(on: root)
    }

    private static func addHZTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZTStems(on root: SCNNode) {
        if root.childNode(withName: "htHZTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZTBees(on root: SCNNode) {
        if root.childNode(withName: "htHZTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZTDew(on root: SCNNode) {
        if root.childNode(withName: "htHZTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZTStone(on root: SCNNode) {
        if root.childNode(withName: "htHZTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBitTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBitTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZTBase(on root: SCNNode) {
        if root.childNode(withName: "htHZTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBitTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBitTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
