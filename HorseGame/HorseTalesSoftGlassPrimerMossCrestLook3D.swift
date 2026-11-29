import SceneKit
import UIKit

/// Soft HT SoftGlassPrimerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGlassPrimerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESJBlooms(on: root)
        addESJStems(on: root)
        addESJLeaves(on: root)
        addESJBees(on: root)
        addESJDew(on: root)
        addESJGrass(on: root)
        addESJButterfly(on: root)
        addESJStone(on: root)
        addESJSoil(on: root)
        addESJCloth(on: root)
        addESJBase(on: root)
        addESJShadow(on: root)
        polishSoftGlassPrimerMossCrestMaterials(on: root)
    }

    private static func addESJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGlassPrimerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESJStems(on root: SCNNode) {
        if root.childNode(withName: "htESJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGlassPrimerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGlassPrimerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESJBees(on root: SCNNode) {
        if root.childNode(withName: "htESJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGlassPrimerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESJDew(on root: SCNNode) {
        if root.childNode(withName: "htESJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGlassPrimerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESJGrass(on root: SCNNode) {
        if root.childNode(withName: "htESJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGlassPrimerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGlassPrimerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESJStone(on root: SCNNode) {
        if root.childNode(withName: "htESJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGlassPrimerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESJSoil(on root: SCNNode) {
        if root.childNode(withName: "htESJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGlassPrimerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESJCloth(on root: SCNNode) {
        if root.childNode(withName: "htESJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGlassPrimerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESJBase(on root: SCNNode) {
        if root.childNode(withName: "htESJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGlassPrimerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESJShadow(on root: SCNNode) {
        if root.childNode(withName: "htESJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGlassPrimerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGlassPrimerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
