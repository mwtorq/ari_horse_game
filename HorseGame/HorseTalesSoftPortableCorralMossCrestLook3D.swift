import SceneKit
import UIKit

/// Soft HT SoftPortableCorralMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPortableCorralMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNYBlooms(on: root)
        addCNYStems(on: root)
        addCNYLeaves(on: root)
        addCNYBees(on: root)
        addCNYDew(on: root)
        addCNYGrass(on: root)
        addCNYButterfly(on: root)
        addCNYStone(on: root)
        addCNYSoil(on: root)
        addCNYCloth(on: root)
        addCNYBase(on: root)
        addCNYShadow(on: root)
        polishSoftPortableCorralMossCrestMaterials(on: root)
    }

    private static func addCNYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNYBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPortableCorralMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNYStems(on root: SCNNode) {
        if root.childNode(withName: "htCNYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNYStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPortableCorralMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNYLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPortableCorralMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNYBees(on root: SCNNode) {
        if root.childNode(withName: "htCNYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNYBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPortableCorralMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNYDew(on root: SCNNode) {
        if root.childNode(withName: "htCNYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNYDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPortableCorralMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNYGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPortableCorralMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNYButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPortableCorralMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNYStone(on root: SCNNode) {
        if root.childNode(withName: "htCNYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNYStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPortableCorralMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNYSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPortableCorralMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNYCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPortableCorralMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNYBase(on root: SCNNode) {
        if root.childNode(withName: "htCNYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNYBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPortableCorralMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNYShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPortableCorralMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPortableCorralMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
