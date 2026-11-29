import SceneKit
import UIKit

/// Soft HT SoftThreadSealantMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadSealantMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSTBlooms(on: root)
        addCSTStems(on: root)
        addCSTLeaves(on: root)
        addCSTBees(on: root)
        addCSTDew(on: root)
        addCSTGrass(on: root)
        addCSTButterfly(on: root)
        addCSTStone(on: root)
        addCSTSoil(on: root)
        addCSTCloth(on: root)
        addCSTBase(on: root)
        addCSTShadow(on: root)
        polishSoftThreadSealantMossCrestMaterials(on: root)
    }

    private static func addCSTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSTBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadSealantMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSTStems(on root: SCNNode) {
        if root.childNode(withName: "htCSTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSTStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadSealantMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSTLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadSealantMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSTBees(on root: SCNNode) {
        if root.childNode(withName: "htCSTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSTBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadSealantMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSTDew(on root: SCNNode) {
        if root.childNode(withName: "htCSTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSTDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadSealantMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSTGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadSealantMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSTButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadSealantMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSTStone(on root: SCNNode) {
        if root.childNode(withName: "htCSTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSTStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadSealantMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSTSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softThreadSealantMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSTCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softThreadSealantMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSTBase(on root: SCNNode) {
        if root.childNode(withName: "htCSTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSTBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softThreadSealantMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSTShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softThreadSealantMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadSealantMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
