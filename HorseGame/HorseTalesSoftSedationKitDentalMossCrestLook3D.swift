import SceneKit
import UIKit

/// Soft HT SoftSedationKitDentalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSedationKitDentalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGELBlooms(on: root)
        addGELStems(on: root)
        addGELLeaves(on: root)
        addGELBees(on: root)
        addGELDew(on: root)
        addGELGrass(on: root)
        addGELButterfly(on: root)
        addGELStone(on: root)
        addGELSoil(on: root)
        addGELCloth(on: root)
        addGELBase(on: root)
        addGELShadow(on: root)
        polishSoftSedationKitDentalMossCrestMaterials(on: root)
    }

    private static func addGELBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGELBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGELBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSedationKitDentalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGELStems(on root: SCNNode) {
        if root.childNode(withName: "htGELStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGELStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSedationKitDentalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGELLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGELLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGELLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSedationKitDentalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGELBees(on root: SCNNode) {
        if root.childNode(withName: "htGELBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGELBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSedationKitDentalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGELDew(on root: SCNNode) {
        if root.childNode(withName: "htGELDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGELDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSedationKitDentalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGELGrass(on root: SCNNode) {
        if root.childNode(withName: "htGELGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGELGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSedationKitDentalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGELButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGELButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGELButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSedationKitDentalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGELStone(on root: SCNNode) {
        if root.childNode(withName: "htGELStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGELStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSedationKitDentalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGELSoil(on root: SCNNode) {
        if root.childNode(withName: "htGELSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGELSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSedationKitDentalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGELCloth(on root: SCNNode) {
        if root.childNode(withName: "htGELCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGELCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSedationKitDentalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGELBase(on root: SCNNode) {
        if root.childNode(withName: "htGELBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGELBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSedationKitDentalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGELShadow(on root: SCNNode) {
        if root.childNode(withName: "htGELShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGELShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSedationKitDentalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSedationKitDentalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
