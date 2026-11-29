import SceneKit
import UIKit

/// Soft HT SoftTeaTrayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeaTrayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGnaBlooms(on: root)
        addGnaStems(on: root)
        addGnaLeaves(on: root)
        addGnaBees(on: root)
        addGnaDew(on: root)
        addGnaGrass(on: root)
        addGnaButterfly(on: root)
        addGnaStone(on: root)
        addGnaSoil(on: root)
        addGnaCloth(on: root)
        addGnaBase(on: root)
        addGnaShadow(on: root)
        polishSoftTeaTrayMossCrestMaterials(on: root)
    }

    private static func addGnaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGnaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnaBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeaTrayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGnaStems(on root: SCNNode) {
        if root.childNode(withName: "htGnaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnaStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeaTrayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGnaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGnaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnaLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeaTrayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGnaBees(on root: SCNNode) {
        if root.childNode(withName: "htGnaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnaBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeaTrayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGnaDew(on root: SCNNode) {
        if root.childNode(withName: "htGnaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnaDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeaTrayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGnaGrass(on root: SCNNode) {
        if root.childNode(withName: "htGnaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnaGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeaTrayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGnaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGnaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnaButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeaTrayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGnaStone(on root: SCNNode) {
        if root.childNode(withName: "htGnaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnaStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeaTrayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGnaSoil(on root: SCNNode) {
        if root.childNode(withName: "htGnaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnaSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTeaTrayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGnaCloth(on root: SCNNode) {
        if root.childNode(withName: "htGnaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnaCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTeaTrayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGnaBase(on root: SCNNode) {
        if root.childNode(withName: "htGnaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnaBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTeaTrayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGnaShadow(on root: SCNNode) {
        if root.childNode(withName: "htGnaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnaShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTeaTrayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeaTrayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
