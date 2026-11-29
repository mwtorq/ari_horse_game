import SceneKit
import UIKit

/// Soft HT SoftEyeLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFTBlooms(on: root)
        addKFTStems(on: root)
        addKFTLeaves(on: root)
        addKFTBees(on: root)
        addKFTDew(on: root)
        addKFTGrass(on: root)
        addKFTButterfly(on: root)
        addKFTStone(on: root)
        addKFTSoil(on: root)
        addKFTCloth(on: root)
        addKFTBase(on: root)
        addKFTShadow(on: root)
        polishSoftEyeLoopBarnMossCrestMaterials(on: root)
    }

    private static func addKFTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFTStems(on root: SCNNode) {
        if root.childNode(withName: "htKFTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFTBees(on root: SCNNode) {
        if root.childNode(withName: "htKFTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFTDew(on root: SCNNode) {
        if root.childNode(withName: "htKFTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFTGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFTStone(on root: SCNNode) {
        if root.childNode(withName: "htKFTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFTSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEyeLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFTCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEyeLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFTBase(on root: SCNNode) {
        if root.childNode(withName: "htKFTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEyeLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFTShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEyeLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
