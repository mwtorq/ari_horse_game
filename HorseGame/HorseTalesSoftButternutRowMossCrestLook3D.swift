import SceneKit
import UIKit

/// Soft HT SoftButternutRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButternutRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALIBlooms(on: root)
        addALIStems(on: root)
        addALILeaves(on: root)
        addALIBees(on: root)
        addALIDew(on: root)
        addALIGrass(on: root)
        addALIButterfly(on: root)
        addALIStone(on: root)
        addALISoil(on: root)
        addALICloth(on: root)
        addALIBase(on: root)
        addALIShadow(on: root)
        polishSoftButternutRowMossCrestMaterials(on: root)
    }

    private static func addALIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htALIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softButternutRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALIStems(on root: SCNNode) {
        if root.childNode(withName: "htALIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softButternutRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALILeaves(on root: SCNNode) {
        if root.childNode(withName: "htALILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softButternutRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALIBees(on root: SCNNode) {
        if root.childNode(withName: "htALIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softButternutRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALIDew(on root: SCNNode) {
        if root.childNode(withName: "htALIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softButternutRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALIGrass(on root: SCNNode) {
        if root.childNode(withName: "htALIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softButternutRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softButternutRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALIStone(on root: SCNNode) {
        if root.childNode(withName: "htALIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softButternutRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALISoil(on root: SCNNode) {
        if root.childNode(withName: "htALISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softButternutRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALICloth(on root: SCNNode) {
        if root.childNode(withName: "htALICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softButternutRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALIBase(on root: SCNNode) {
        if root.childNode(withName: "htALIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softButternutRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALIShadow(on root: SCNNode) {
        if root.childNode(withName: "htALIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softButternutRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButternutRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
