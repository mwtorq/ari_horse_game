import SceneKit
import UIKit

/// Soft HT SoftSuturePackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSuturePackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDRBlooms(on: root)
        addGDRStems(on: root)
        addGDRLeaves(on: root)
        addGDRBees(on: root)
        addGDRDew(on: root)
        addGDRGrass(on: root)
        addGDRButterfly(on: root)
        addGDRStone(on: root)
        addGDRSoil(on: root)
        addGDRCloth(on: root)
        addGDRBase(on: root)
        addGDRShadow(on: root)
        polishSoftSuturePackBarnMossCrestMaterials(on: root)
    }

    private static func addGDRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSuturePackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDRStems(on root: SCNNode) {
        if root.childNode(withName: "htGDRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSuturePackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSuturePackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDRBees(on root: SCNNode) {
        if root.childNode(withName: "htGDRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSuturePackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDRDew(on root: SCNNode) {
        if root.childNode(withName: "htGDRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSuturePackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSuturePackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSuturePackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDRStone(on root: SCNNode) {
        if root.childNode(withName: "htGDRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSuturePackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSuturePackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSuturePackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDRBase(on root: SCNNode) {
        if root.childNode(withName: "htGDRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSuturePackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSuturePackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSuturePackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
