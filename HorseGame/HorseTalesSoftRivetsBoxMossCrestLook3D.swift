import SceneKit
import UIKit

/// Soft HT SoftRivetsBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRivetsBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPJBlooms(on: root)
        addCPJStems(on: root)
        addCPJLeaves(on: root)
        addCPJBees(on: root)
        addCPJDew(on: root)
        addCPJGrass(on: root)
        addCPJButterfly(on: root)
        addCPJStone(on: root)
        addCPJSoil(on: root)
        addCPJCloth(on: root)
        addCPJBase(on: root)
        addCPJShadow(on: root)
        polishSoftRivetsBoxMossCrestMaterials(on: root)
    }

    private static func addCPJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPJBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRivetsBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPJStems(on root: SCNNode) {
        if root.childNode(withName: "htCPJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPJStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRivetsBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPJLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRivetsBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPJBees(on root: SCNNode) {
        if root.childNode(withName: "htCPJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPJBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRivetsBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPJDew(on root: SCNNode) {
        if root.childNode(withName: "htCPJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPJDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRivetsBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPJGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRivetsBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPJButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRivetsBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPJStone(on root: SCNNode) {
        if root.childNode(withName: "htCPJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPJStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRivetsBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPJSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRivetsBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPJCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRivetsBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPJBase(on root: SCNNode) {
        if root.childNode(withName: "htCPJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPJBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRivetsBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPJShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRivetsBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRivetsBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
