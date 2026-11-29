import SceneKit
import UIKit

/// Soft HT SoftJamSpoonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJamSpoonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOnaBlooms(on: root)
        addOnaStems(on: root)
        addOnaLeaves(on: root)
        addOnaBees(on: root)
        addOnaDew(on: root)
        addOnaGrass(on: root)
        addOnaButterfly(on: root)
        addOnaStone(on: root)
        addOnaSoil(on: root)
        addOnaCloth(on: root)
        addOnaBase(on: root)
        addOnaShadow(on: root)
        polishSoftJamSpoonMossCrestMaterials(on: root)
    }

    private static func addOnaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOnaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnaBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJamSpoonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOnaStems(on root: SCNNode) {
        if root.childNode(withName: "htOnaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnaStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJamSpoonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOnaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOnaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnaLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJamSpoonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOnaBees(on root: SCNNode) {
        if root.childNode(withName: "htOnaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnaBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJamSpoonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOnaDew(on root: SCNNode) {
        if root.childNode(withName: "htOnaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnaDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJamSpoonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOnaGrass(on root: SCNNode) {
        if root.childNode(withName: "htOnaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnaGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJamSpoonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOnaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOnaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnaButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJamSpoonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOnaStone(on root: SCNNode) {
        if root.childNode(withName: "htOnaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnaStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJamSpoonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOnaSoil(on root: SCNNode) {
        if root.childNode(withName: "htOnaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnaSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJamSpoonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOnaCloth(on root: SCNNode) {
        if root.childNode(withName: "htOnaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnaCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJamSpoonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOnaBase(on root: SCNNode) {
        if root.childNode(withName: "htOnaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnaBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJamSpoonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOnaShadow(on root: SCNNode) {
        if root.childNode(withName: "htOnaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOnaShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJamSpoonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJamSpoonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
