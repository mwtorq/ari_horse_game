import SceneKit
import UIKit

/// Soft HT SoftCuminRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCuminRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFTBlooms(on: root)
        addAFTStems(on: root)
        addAFTLeaves(on: root)
        addAFTBees(on: root)
        addAFTDew(on: root)
        addAFTGrass(on: root)
        addAFTButterfly(on: root)
        addAFTStone(on: root)
        addAFTSoil(on: root)
        addAFTCloth(on: root)
        addAFTBase(on: root)
        addAFTShadow(on: root)
        polishSoftCuminRowMossCrestMaterials(on: root)
    }

    private static func addAFTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFTBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCuminRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFTStems(on root: SCNNode) {
        if root.childNode(withName: "htAFTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFTStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCuminRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFTLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCuminRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFTBees(on root: SCNNode) {
        if root.childNode(withName: "htAFTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFTBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCuminRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFTDew(on root: SCNNode) {
        if root.childNode(withName: "htAFTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFTDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCuminRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFTGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFTGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCuminRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFTButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCuminRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFTStone(on root: SCNNode) {
        if root.childNode(withName: "htAFTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFTStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCuminRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFTSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFTSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCuminRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFTCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFTCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCuminRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFTBase(on root: SCNNode) {
        if root.childNode(withName: "htAFTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFTBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCuminRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFTShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFTShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCuminRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCuminRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
