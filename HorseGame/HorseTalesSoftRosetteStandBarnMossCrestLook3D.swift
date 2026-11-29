import SceneKit
import UIKit

/// Soft HT SoftRosetteStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISLBlooms(on: root)
        addISLStems(on: root)
        addISLLeaves(on: root)
        addISLBees(on: root)
        addISLDew(on: root)
        addISLGrass(on: root)
        addISLButterfly(on: root)
        addISLStone(on: root)
        addISLSoil(on: root)
        addISLCloth(on: root)
        addISLBase(on: root)
        addISLShadow(on: root)
        polishSoftRosetteStandBarnMossCrestMaterials(on: root)
    }

    private static func addISLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISLStems(on root: SCNNode) {
        if root.childNode(withName: "htISLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htISLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISLBees(on root: SCNNode) {
        if root.childNode(withName: "htISLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISLDew(on root: SCNNode) {
        if root.childNode(withName: "htISLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISLGrass(on root: SCNNode) {
        if root.childNode(withName: "htISLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISLStone(on root: SCNNode) {
        if root.childNode(withName: "htISLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISLSoil(on root: SCNNode) {
        if root.childNode(withName: "htISLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosetteStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISLCloth(on root: SCNNode) {
        if root.childNode(withName: "htISLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosetteStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISLBase(on root: SCNNode) {
        if root.childNode(withName: "htISLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosetteStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISLShadow(on root: SCNNode) {
        if root.childNode(withName: "htISLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosetteStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
