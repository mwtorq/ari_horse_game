import SceneKit
import UIKit

/// Soft HT SoftReducerCanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReducerCanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPTBlooms(on: root)
        addEPTStems(on: root)
        addEPTLeaves(on: root)
        addEPTBees(on: root)
        addEPTDew(on: root)
        addEPTGrass(on: root)
        addEPTButterfly(on: root)
        addEPTStone(on: root)
        addEPTSoil(on: root)
        addEPTCloth(on: root)
        addEPTBase(on: root)
        addEPTShadow(on: root)
        polishSoftReducerCanMossCrestMaterials(on: root)
    }

    private static func addEPTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softReducerCanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPTStems(on root: SCNNode) {
        if root.childNode(withName: "htEPTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softReducerCanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softReducerCanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPTBees(on root: SCNNode) {
        if root.childNode(withName: "htEPTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softReducerCanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPTDew(on root: SCNNode) {
        if root.childNode(withName: "htEPTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softReducerCanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPTGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softReducerCanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softReducerCanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPTStone(on root: SCNNode) {
        if root.childNode(withName: "htEPTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softReducerCanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPTSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReducerCanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPTCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReducerCanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPTBase(on root: SCNNode) {
        if root.childNode(withName: "htEPTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReducerCanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPTShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReducerCanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReducerCanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
