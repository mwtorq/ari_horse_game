import SceneKit
import UIKit

/// Soft HT SoftBlotchLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlotchLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBlqBlooms(on: root)
        addBlqStems(on: root)
        addBlqLeaves(on: root)
        addBlqBees(on: root)
        addBlqDew(on: root)
        addBlqGrass(on: root)
        addBlqButterfly(on: root)
        addBlqStone(on: root)
        addBlqSoil(on: root)
        addBlqCloth(on: root)
        addBlqBase(on: root)
        addBlqShadow(on: root)
        polishSoftBlotchLichenCrestMaterials(on: root)
    }

    private static func addBlqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBlqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlqBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlotchLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlqStems(on root: SCNNode) {
        if root.childNode(withName: "htBlqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlqStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlotchLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBlqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlqLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlotchLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBlqBees(on root: SCNNode) {
        if root.childNode(withName: "htBlqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlqBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlotchLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlqDew(on root: SCNNode) {
        if root.childNode(withName: "htBlqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlqDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlotchLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBlqGrass(on root: SCNNode) {
        if root.childNode(withName: "htBlqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlqGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlotchLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBlqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBlqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlqButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlotchLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlqStone(on root: SCNNode) {
        if root.childNode(withName: "htBlqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlqStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlotchLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlqSoil(on root: SCNNode) {
        if root.childNode(withName: "htBlqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlqSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlotchLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlqCloth(on root: SCNNode) {
        if root.childNode(withName: "htBlqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlqCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlotchLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlqBase(on root: SCNNode) {
        if root.childNode(withName: "htBlqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlqBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlotchLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlqShadow(on root: SCNNode) {
        if root.childNode(withName: "htBlqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlqShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlotchLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlotchLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
