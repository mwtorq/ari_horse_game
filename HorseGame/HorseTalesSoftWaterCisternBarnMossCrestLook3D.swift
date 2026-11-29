import SceneKit
import UIKit

/// Soft HT SoftWaterCisternBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterCisternBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXRBlooms(on: root)
        addGXRStems(on: root)
        addGXRLeaves(on: root)
        addGXRBees(on: root)
        addGXRDew(on: root)
        addGXRGrass(on: root)
        addGXRButterfly(on: root)
        addGXRStone(on: root)
        addGXRSoil(on: root)
        addGXRCloth(on: root)
        addGXRBase(on: root)
        addGXRShadow(on: root)
        polishSoftWaterCisternBarnMossCrestMaterials(on: root)
    }

    private static func addGXRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterCisternBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXRStems(on root: SCNNode) {
        if root.childNode(withName: "htGXRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterCisternBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterCisternBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXRBees(on root: SCNNode) {
        if root.childNode(withName: "htGXRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterCisternBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXRDew(on root: SCNNode) {
        if root.childNode(withName: "htGXRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterCisternBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterCisternBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterCisternBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXRStone(on root: SCNNode) {
        if root.childNode(withName: "htGXRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterCisternBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterCisternBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterCisternBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXRBase(on root: SCNNode) {
        if root.childNode(withName: "htGXRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterCisternBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterCisternBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterCisternBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
