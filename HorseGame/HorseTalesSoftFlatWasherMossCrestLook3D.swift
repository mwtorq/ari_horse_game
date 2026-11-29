import SceneKit
import UIKit

/// Soft HT SoftFlatWasherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlatWasherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPRBlooms(on: root)
        addCPRStems(on: root)
        addCPRLeaves(on: root)
        addCPRBees(on: root)
        addCPRDew(on: root)
        addCPRGrass(on: root)
        addCPRButterfly(on: root)
        addCPRStone(on: root)
        addCPRSoil(on: root)
        addCPRCloth(on: root)
        addCPRBase(on: root)
        addCPRShadow(on: root)
        polishSoftFlatWasherMossCrestMaterials(on: root)
    }

    private static func addCPRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPRBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlatWasherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPRStems(on root: SCNNode) {
        if root.childNode(withName: "htCPRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPRStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlatWasherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPRLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlatWasherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPRBees(on root: SCNNode) {
        if root.childNode(withName: "htCPRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPRBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlatWasherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPRDew(on root: SCNNode) {
        if root.childNode(withName: "htCPRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPRDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlatWasherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPRGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlatWasherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPRButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlatWasherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPRStone(on root: SCNNode) {
        if root.childNode(withName: "htCPRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPRStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlatWasherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPRSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlatWasherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPRCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlatWasherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPRBase(on root: SCNNode) {
        if root.childNode(withName: "htCPRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPRBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlatWasherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPRShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlatWasherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlatWasherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
