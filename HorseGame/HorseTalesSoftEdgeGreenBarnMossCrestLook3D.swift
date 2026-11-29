import SceneKit
import UIKit

/// Soft HT SoftEdgeGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJTBlooms(on: root)
        addKJTStems(on: root)
        addKJTLeaves(on: root)
        addKJTBees(on: root)
        addKJTDew(on: root)
        addKJTGrass(on: root)
        addKJTButterfly(on: root)
        addKJTStone(on: root)
        addKJTSoil(on: root)
        addKJTCloth(on: root)
        addKJTBase(on: root)
        addKJTShadow(on: root)
        polishSoftEdgeGreenBarnMossCrestMaterials(on: root)
    }

    private static func addKJTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJTStems(on root: SCNNode) {
        if root.childNode(withName: "htKJTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJTBees(on root: SCNNode) {
        if root.childNode(withName: "htKJTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJTDew(on root: SCNNode) {
        if root.childNode(withName: "htKJTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJTGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJTStone(on root: SCNNode) {
        if root.childNode(withName: "htKJTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJTSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEdgeGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJTCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEdgeGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJTBase(on root: SCNNode) {
        if root.childNode(withName: "htKJTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEdgeGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJTShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEdgeGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
