import SceneKit
import UIKit

/// Soft HT SoftBrusselsRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrusselsRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAITBlooms(on: root)
        addAITStems(on: root)
        addAITLeaves(on: root)
        addAITBees(on: root)
        addAITDew(on: root)
        addAITGrass(on: root)
        addAITButterfly(on: root)
        addAITStone(on: root)
        addAITSoil(on: root)
        addAITCloth(on: root)
        addAITBase(on: root)
        addAITShadow(on: root)
        polishSoftBrusselsRowMossCrestMaterials(on: root)
    }

    private static func addAITBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAITBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAITBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrusselsRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAITStems(on root: SCNNode) {
        if root.childNode(withName: "htAITStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAITStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrusselsRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAITLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAITLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAITLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrusselsRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAITBees(on root: SCNNode) {
        if root.childNode(withName: "htAITBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAITBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrusselsRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAITDew(on root: SCNNode) {
        if root.childNode(withName: "htAITDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAITDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrusselsRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAITGrass(on root: SCNNode) {
        if root.childNode(withName: "htAITGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAITGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrusselsRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAITButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAITButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAITButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrusselsRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAITStone(on root: SCNNode) {
        if root.childNode(withName: "htAITStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAITStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrusselsRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAITSoil(on root: SCNNode) {
        if root.childNode(withName: "htAITSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAITSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrusselsRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAITCloth(on root: SCNNode) {
        if root.childNode(withName: "htAITCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAITCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrusselsRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAITBase(on root: SCNNode) {
        if root.childNode(withName: "htAITBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAITBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrusselsRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAITShadow(on root: SCNNode) {
        if root.childNode(withName: "htAITShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAITShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrusselsRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrusselsRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
