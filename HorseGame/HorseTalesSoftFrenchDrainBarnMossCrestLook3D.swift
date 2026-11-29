import SceneKit
import UIKit

/// Soft HT SoftFrenchDrainBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrenchDrainBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYRBlooms(on: root)
        addFYRStems(on: root)
        addFYRLeaves(on: root)
        addFYRBees(on: root)
        addFYRDew(on: root)
        addFYRGrass(on: root)
        addFYRButterfly(on: root)
        addFYRStone(on: root)
        addFYRSoil(on: root)
        addFYRCloth(on: root)
        addFYRBase(on: root)
        addFYRShadow(on: root)
        polishSoftFrenchDrainBarnMossCrestMaterials(on: root)
    }

    private static func addFYRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrenchDrainBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYRStems(on root: SCNNode) {
        if root.childNode(withName: "htFYRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrenchDrainBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrenchDrainBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYRBees(on root: SCNNode) {
        if root.childNode(withName: "htFYRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrenchDrainBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYRDew(on root: SCNNode) {
        if root.childNode(withName: "htFYRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrenchDrainBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrenchDrainBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrenchDrainBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYRStone(on root: SCNNode) {
        if root.childNode(withName: "htFYRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrenchDrainBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFrenchDrainBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFrenchDrainBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYRBase(on root: SCNNode) {
        if root.childNode(withName: "htFYRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFrenchDrainBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFrenchDrainBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrenchDrainBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
