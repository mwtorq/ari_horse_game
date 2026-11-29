import SceneKit
import UIKit

/// Soft HT SoftGloveSnapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveSnapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDYBlooms(on: root)
        addIDYStems(on: root)
        addIDYLeaves(on: root)
        addIDYBees(on: root)
        addIDYDew(on: root)
        addIDYGrass(on: root)
        addIDYButterfly(on: root)
        addIDYStone(on: root)
        addIDYSoil(on: root)
        addIDYCloth(on: root)
        addIDYBase(on: root)
        addIDYShadow(on: root)
        polishSoftGloveSnapBarnMossCrestMaterials(on: root)
    }

    private static func addIDYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveSnapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDYStems(on root: SCNNode) {
        if root.childNode(withName: "htIDYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveSnapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveSnapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDYBees(on root: SCNNode) {
        if root.childNode(withName: "htIDYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveSnapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDYDew(on root: SCNNode) {
        if root.childNode(withName: "htIDYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveSnapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDYGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveSnapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveSnapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDYStone(on root: SCNNode) {
        if root.childNode(withName: "htIDYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveSnapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDYSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGloveSnapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDYCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGloveSnapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDYBase(on root: SCNNode) {
        if root.childNode(withName: "htIDYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGloveSnapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDYShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGloveSnapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveSnapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
