import SceneKit
import UIKit

/// Soft HT SoftJacketBlackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketBlackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJTBlooms(on: root)
        addIJTStems(on: root)
        addIJTLeaves(on: root)
        addIJTBees(on: root)
        addIJTDew(on: root)
        addIJTGrass(on: root)
        addIJTButterfly(on: root)
        addIJTStone(on: root)
        addIJTSoil(on: root)
        addIJTCloth(on: root)
        addIJTBase(on: root)
        addIJTShadow(on: root)
        polishSoftJacketBlackBarnMossCrestMaterials(on: root)
    }

    private static func addIJTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketBlackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJTStems(on root: SCNNode) {
        if root.childNode(withName: "htIJTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketBlackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketBlackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJTBees(on root: SCNNode) {
        if root.childNode(withName: "htIJTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketBlackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJTDew(on root: SCNNode) {
        if root.childNode(withName: "htIJTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketBlackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJTGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketBlackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketBlackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJTStone(on root: SCNNode) {
        if root.childNode(withName: "htIJTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketBlackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJTSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJacketBlackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJTCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJacketBlackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJTBase(on root: SCNNode) {
        if root.childNode(withName: "htIJTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJacketBlackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJTShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJacketBlackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketBlackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
