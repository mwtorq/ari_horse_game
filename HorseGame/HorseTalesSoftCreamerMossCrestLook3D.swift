import SceneKit
import UIKit

/// Soft HT SoftCreamerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCreamerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKnaBlooms(on: root)
        addKnaStems(on: root)
        addKnaLeaves(on: root)
        addKnaBees(on: root)
        addKnaDew(on: root)
        addKnaGrass(on: root)
        addKnaButterfly(on: root)
        addKnaStone(on: root)
        addKnaSoil(on: root)
        addKnaCloth(on: root)
        addKnaBase(on: root)
        addKnaShadow(on: root)
        polishSoftCreamerMossCrestMaterials(on: root)
    }

    private static func addKnaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKnaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnaBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCreamerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKnaStems(on root: SCNNode) {
        if root.childNode(withName: "htKnaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnaStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCreamerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKnaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKnaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnaLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCreamerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKnaBees(on root: SCNNode) {
        if root.childNode(withName: "htKnaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnaBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCreamerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKnaDew(on root: SCNNode) {
        if root.childNode(withName: "htKnaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnaDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCreamerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKnaGrass(on root: SCNNode) {
        if root.childNode(withName: "htKnaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnaGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCreamerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKnaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKnaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnaButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCreamerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKnaStone(on root: SCNNode) {
        if root.childNode(withName: "htKnaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnaStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCreamerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKnaSoil(on root: SCNNode) {
        if root.childNode(withName: "htKnaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnaSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCreamerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKnaCloth(on root: SCNNode) {
        if root.childNode(withName: "htKnaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnaCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCreamerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKnaBase(on root: SCNNode) {
        if root.childNode(withName: "htKnaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnaBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCreamerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKnaShadow(on root: SCNNode) {
        if root.childNode(withName: "htKnaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnaShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCreamerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCreamerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
