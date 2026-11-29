import SceneKit
import UIKit

/// Soft HT SoftTentCaterpillarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTentCaterpillarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOvmBlooms(on: root)
        addOvmStems(on: root)
        addOvmLeaves(on: root)
        addOvmBees(on: root)
        addOvmDew(on: root)
        addOvmGrass(on: root)
        addOvmButterfly(on: root)
        addOvmStone(on: root)
        addOvmSoil(on: root)
        addOvmCloth(on: root)
        addOvmBase(on: root)
        addOvmShadow(on: root)
        polishSoftTentCaterpillarMossCrestMaterials(on: root)
    }

    private static func addOvmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOvmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOvmBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTentCaterpillarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOvmStems(on root: SCNNode) {
        if root.childNode(withName: "htOvmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOvmStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTentCaterpillarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOvmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOvmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOvmLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTentCaterpillarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOvmBees(on root: SCNNode) {
        if root.childNode(withName: "htOvmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOvmBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTentCaterpillarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOvmDew(on root: SCNNode) {
        if root.childNode(withName: "htOvmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOvmDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTentCaterpillarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOvmGrass(on root: SCNNode) {
        if root.childNode(withName: "htOvmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOvmGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTentCaterpillarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOvmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOvmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOvmButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTentCaterpillarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOvmStone(on root: SCNNode) {
        if root.childNode(withName: "htOvmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOvmStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTentCaterpillarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOvmSoil(on root: SCNNode) {
        if root.childNode(withName: "htOvmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOvmSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTentCaterpillarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOvmCloth(on root: SCNNode) {
        if root.childNode(withName: "htOvmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOvmCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTentCaterpillarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOvmBase(on root: SCNNode) {
        if root.childNode(withName: "htOvmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOvmBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTentCaterpillarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOvmShadow(on root: SCNNode) {
        if root.childNode(withName: "htOvmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOvmShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTentCaterpillarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTentCaterpillarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
