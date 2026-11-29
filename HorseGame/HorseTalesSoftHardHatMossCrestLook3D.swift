import SceneKit
import UIKit

/// Soft HT SoftHardHatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHardHatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXRBlooms(on: root)
        addCXRStems(on: root)
        addCXRLeaves(on: root)
        addCXRBees(on: root)
        addCXRDew(on: root)
        addCXRGrass(on: root)
        addCXRButterfly(on: root)
        addCXRStone(on: root)
        addCXRSoil(on: root)
        addCXRCloth(on: root)
        addCXRBase(on: root)
        addCXRShadow(on: root)
        polishSoftHardHatMossCrestMaterials(on: root)
    }

    private static func addCXRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXRBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHardHatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXRStems(on root: SCNNode) {
        if root.childNode(withName: "htCXRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXRStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHardHatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXRLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHardHatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXRBees(on root: SCNNode) {
        if root.childNode(withName: "htCXRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXRBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHardHatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXRDew(on root: SCNNode) {
        if root.childNode(withName: "htCXRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXRDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHardHatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXRGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHardHatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXRButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHardHatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXRStone(on root: SCNNode) {
        if root.childNode(withName: "htCXRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXRStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHardHatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXRSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHardHatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXRCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHardHatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXRBase(on root: SCNNode) {
        if root.childNode(withName: "htCXRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXRBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHardHatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXRShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHardHatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHardHatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
