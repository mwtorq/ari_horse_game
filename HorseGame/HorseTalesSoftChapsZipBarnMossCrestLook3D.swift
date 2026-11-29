import SceneKit
import UIKit

/// Soft HT SoftChapsZipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsZipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGJBlooms(on: root)
        addIGJStems(on: root)
        addIGJLeaves(on: root)
        addIGJBees(on: root)
        addIGJDew(on: root)
        addIGJGrass(on: root)
        addIGJButterfly(on: root)
        addIGJStone(on: root)
        addIGJSoil(on: root)
        addIGJCloth(on: root)
        addIGJBase(on: root)
        addIGJShadow(on: root)
        polishSoftChapsZipBarnMossCrestMaterials(on: root)
    }

    private static func addIGJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsZipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGJStems(on root: SCNNode) {
        if root.childNode(withName: "htIGJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsZipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsZipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGJBees(on root: SCNNode) {
        if root.childNode(withName: "htIGJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsZipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGJDew(on root: SCNNode) {
        if root.childNode(withName: "htIGJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsZipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGJGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsZipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsZipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGJStone(on root: SCNNode) {
        if root.childNode(withName: "htIGJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsZipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGJSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChapsZipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGJCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChapsZipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGJBase(on root: SCNNode) {
        if root.childNode(withName: "htIGJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChapsZipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGJShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChapsZipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsZipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
