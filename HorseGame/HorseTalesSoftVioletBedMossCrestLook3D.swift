import SceneKit
import UIKit

/// Soft HT SoftVioletBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVioletBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYteBlooms(on: root)
        addYteStems(on: root)
        addYteLeaves(on: root)
        addYteBees(on: root)
        addYteDew(on: root)
        addYteGrass(on: root)
        addYteButterfly(on: root)
        addYteStone(on: root)
        addYteSoil(on: root)
        addYteCloth(on: root)
        addYteBase(on: root)
        addYteShadow(on: root)
        polishSoftVioletBedMossCrestMaterials(on: root)
    }

    private static func addYteBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYteBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYteBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softVioletBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYteStems(on root: SCNNode) {
        if root.childNode(withName: "htYteStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYteStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softVioletBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYteLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYteLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYteLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softVioletBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYteBees(on root: SCNNode) {
        if root.childNode(withName: "htYteBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYteBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softVioletBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYteDew(on root: SCNNode) {
        if root.childNode(withName: "htYteDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYteDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softVioletBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYteGrass(on root: SCNNode) {
        if root.childNode(withName: "htYteGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYteGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softVioletBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYteButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYteButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYteButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softVioletBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYteStone(on root: SCNNode) {
        if root.childNode(withName: "htYteStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYteStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softVioletBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYteSoil(on root: SCNNode) {
        if root.childNode(withName: "htYteSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYteSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVioletBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYteCloth(on root: SCNNode) {
        if root.childNode(withName: "htYteCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYteCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVioletBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYteBase(on root: SCNNode) {
        if root.childNode(withName: "htYteBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYteBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVioletBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYteShadow(on root: SCNNode) {
        if root.childNode(withName: "htYteShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYteShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVioletBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVioletBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
