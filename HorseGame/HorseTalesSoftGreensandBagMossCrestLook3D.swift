import SceneKit
import UIKit

/// Soft HT SoftGreensandBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGreensandBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQPBlooms(on: root)
        addDQPStems(on: root)
        addDQPLeaves(on: root)
        addDQPBees(on: root)
        addDQPDew(on: root)
        addDQPGrass(on: root)
        addDQPButterfly(on: root)
        addDQPStone(on: root)
        addDQPSoil(on: root)
        addDQPCloth(on: root)
        addDQPBase(on: root)
        addDQPShadow(on: root)
        polishSoftGreensandBagMossCrestMaterials(on: root)
    }

    private static func addDQPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGreensandBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQPStems(on root: SCNNode) {
        if root.childNode(withName: "htDQPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGreensandBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGreensandBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQPBees(on root: SCNNode) {
        if root.childNode(withName: "htDQPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGreensandBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQPDew(on root: SCNNode) {
        if root.childNode(withName: "htDQPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGreensandBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGreensandBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGreensandBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQPStone(on root: SCNNode) {
        if root.childNode(withName: "htDQPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGreensandBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGreensandBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGreensandBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQPBase(on root: SCNNode) {
        if root.childNode(withName: "htDQPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGreensandBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGreensandBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGreensandBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
