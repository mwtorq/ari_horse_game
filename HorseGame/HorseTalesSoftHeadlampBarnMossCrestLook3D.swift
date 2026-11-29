import SceneKit
import UIKit

/// Soft HT SoftHeadlampBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeadlampBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVTBlooms(on: root)
        addFVTStems(on: root)
        addFVTLeaves(on: root)
        addFVTBees(on: root)
        addFVTDew(on: root)
        addFVTGrass(on: root)
        addFVTButterfly(on: root)
        addFVTStone(on: root)
        addFVTSoil(on: root)
        addFVTCloth(on: root)
        addFVTBase(on: root)
        addFVTShadow(on: root)
        polishSoftHeadlampBarnMossCrestMaterials(on: root)
    }

    private static func addFVTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeadlampBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVTStems(on root: SCNNode) {
        if root.childNode(withName: "htFVTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeadlampBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeadlampBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVTBees(on root: SCNNode) {
        if root.childNode(withName: "htFVTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeadlampBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVTDew(on root: SCNNode) {
        if root.childNode(withName: "htFVTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeadlampBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVTGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeadlampBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeadlampBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVTStone(on root: SCNNode) {
        if root.childNode(withName: "htFVTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeadlampBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVTSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHeadlampBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVTCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHeadlampBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVTBase(on root: SCNNode) {
        if root.childNode(withName: "htFVTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHeadlampBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVTShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHeadlampBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeadlampBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
