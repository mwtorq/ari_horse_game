import SceneKit
import UIKit

/// Soft HT SoftScootBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScootBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHRBlooms(on: root)
        addCHRStems(on: root)
        addCHRLeaves(on: root)
        addCHRBees(on: root)
        addCHRDew(on: root)
        addCHRGrass(on: root)
        addCHRButterfly(on: root)
        addCHRStone(on: root)
        addCHRSoil(on: root)
        addCHRCloth(on: root)
        addCHRBase(on: root)
        addCHRShadow(on: root)
        polishSoftScootBootMossCrestMaterials(on: root)
    }

    private static func addCHRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHRBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softScootBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHRStems(on root: SCNNode) {
        if root.childNode(withName: "htCHRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHRStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softScootBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHRLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softScootBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHRBees(on root: SCNNode) {
        if root.childNode(withName: "htCHRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHRBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softScootBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHRDew(on root: SCNNode) {
        if root.childNode(withName: "htCHRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHRDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softScootBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHRGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softScootBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHRButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softScootBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHRStone(on root: SCNNode) {
        if root.childNode(withName: "htCHRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHRStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softScootBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHRSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScootBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHRCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScootBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHRBase(on root: SCNNode) {
        if root.childNode(withName: "htCHRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHRBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScootBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHRShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScootBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScootBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
