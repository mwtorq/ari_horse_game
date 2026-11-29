import SceneKit
import UIKit

/// Soft HT SoftChambonBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChambonBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLTBlooms(on: root)
        addFLTStems(on: root)
        addFLTLeaves(on: root)
        addFLTBees(on: root)
        addFLTDew(on: root)
        addFLTGrass(on: root)
        addFLTButterfly(on: root)
        addFLTStone(on: root)
        addFLTSoil(on: root)
        addFLTCloth(on: root)
        addFLTBase(on: root)
        addFLTShadow(on: root)
        polishSoftChambonBarnMossCrestMaterials(on: root)
    }

    private static func addFLTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softChambonBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLTStems(on root: SCNNode) {
        if root.childNode(withName: "htFLTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softChambonBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softChambonBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLTBees(on root: SCNNode) {
        if root.childNode(withName: "htFLTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softChambonBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLTDew(on root: SCNNode) {
        if root.childNode(withName: "htFLTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softChambonBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLTGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softChambonBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softChambonBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLTStone(on root: SCNNode) {
        if root.childNode(withName: "htFLTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softChambonBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLTSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChambonBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLTCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChambonBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLTBase(on root: SCNNode) {
        if root.childNode(withName: "htFLTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChambonBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLTShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChambonBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChambonBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
