import SceneKit
import UIKit

/// Soft HT SoftGloveWinterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveWinterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDTBlooms(on: root)
        addIDTStems(on: root)
        addIDTLeaves(on: root)
        addIDTBees(on: root)
        addIDTDew(on: root)
        addIDTGrass(on: root)
        addIDTButterfly(on: root)
        addIDTStone(on: root)
        addIDTSoil(on: root)
        addIDTCloth(on: root)
        addIDTBase(on: root)
        addIDTShadow(on: root)
        polishSoftGloveWinterMossCrestMaterials(on: root)
    }

    private static func addIDTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveWinterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDTStems(on root: SCNNode) {
        if root.childNode(withName: "htIDTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveWinterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveWinterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDTBees(on root: SCNNode) {
        if root.childNode(withName: "htIDTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveWinterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDTDew(on root: SCNNode) {
        if root.childNode(withName: "htIDTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveWinterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDTGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveWinterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveWinterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDTStone(on root: SCNNode) {
        if root.childNode(withName: "htIDTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveWinterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDTSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGloveWinterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDTCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGloveWinterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDTBase(on root: SCNNode) {
        if root.childNode(withName: "htIDTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGloveWinterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDTShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGloveWinterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveWinterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
