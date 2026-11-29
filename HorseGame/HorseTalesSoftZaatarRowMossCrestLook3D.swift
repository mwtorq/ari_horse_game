import SceneKit
import UIKit

/// Soft HT SoftZaatarRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftZaatarRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHABlooms(on: root)
        addAHAStems(on: root)
        addAHALeaves(on: root)
        addAHABees(on: root)
        addAHADew(on: root)
        addAHAGrass(on: root)
        addAHAButterfly(on: root)
        addAHAStone(on: root)
        addAHASoil(on: root)
        addAHACloth(on: root)
        addAHABase(on: root)
        addAHAShadow(on: root)
        polishSoftZaatarRowMossCrestMaterials(on: root)
    }

    private static func addAHABlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softZaatarRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHAStems(on root: SCNNode) {
        if root.childNode(withName: "htAHAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softZaatarRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHALeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softZaatarRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHABees(on root: SCNNode) {
        if root.childNode(withName: "htAHABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softZaatarRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHADew(on root: SCNNode) {
        if root.childNode(withName: "htAHADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softZaatarRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHAGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softZaatarRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softZaatarRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHAStone(on root: SCNNode) {
        if root.childNode(withName: "htAHAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softZaatarRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHASoil(on root: SCNNode) {
        if root.childNode(withName: "htAHASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softZaatarRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHACloth(on root: SCNNode) {
        if root.childNode(withName: "htAHACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softZaatarRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHABase(on root: SCNNode) {
        if root.childNode(withName: "htAHABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softZaatarRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHAShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softZaatarRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftZaatarRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
