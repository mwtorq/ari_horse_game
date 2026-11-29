import SceneKit
import UIKit

/// Soft HT SoftTractionStudMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTractionStudMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFFBlooms(on: root)
        addCFFStems(on: root)
        addCFFLeaves(on: root)
        addCFFBees(on: root)
        addCFFDew(on: root)
        addCFFGrass(on: root)
        addCFFButterfly(on: root)
        addCFFStone(on: root)
        addCFFSoil(on: root)
        addCFFCloth(on: root)
        addCFFBase(on: root)
        addCFFShadow(on: root)
        polishSoftTractionStudMossCrestMaterials(on: root)
    }

    private static func addCFFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFFBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTractionStudMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFFStems(on root: SCNNode) {
        if root.childNode(withName: "htCFFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFFStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTractionStudMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFFLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTractionStudMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFFBees(on root: SCNNode) {
        if root.childNode(withName: "htCFFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFFBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTractionStudMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFFDew(on root: SCNNode) {
        if root.childNode(withName: "htCFFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFFDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTractionStudMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFFGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTractionStudMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFFButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTractionStudMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFFStone(on root: SCNNode) {
        if root.childNode(withName: "htCFFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFFStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTractionStudMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFFSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTractionStudMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFFCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTractionStudMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFFBase(on root: SCNNode) {
        if root.childNode(withName: "htCFFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFFBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTractionStudMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFFShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTractionStudMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTractionStudMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
