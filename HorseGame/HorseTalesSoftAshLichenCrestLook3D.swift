import SceneKit
import UIKit

/// Soft HT SoftAshLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAshLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAsjBlooms(on: root)
        addAsjStems(on: root)
        addAsjLeaves(on: root)
        addAsjBees(on: root)
        addAsjDew(on: root)
        addAsjGrass(on: root)
        addAsjButterfly(on: root)
        addAsjStone(on: root)
        addAsjSoil(on: root)
        addAsjCloth(on: root)
        addAsjBase(on: root)
        addAsjShadow(on: root)
        polishSoftAshLichenCrestMaterials(on: root)
    }

    private static func addAsjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAsjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsjBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAshLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsjStems(on root: SCNNode) {
        if root.childNode(withName: "htAsjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsjStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAshLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAsjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAsjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsjLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAshLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAsjBees(on root: SCNNode) {
        if root.childNode(withName: "htAsjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsjBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAshLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsjDew(on root: SCNNode) {
        if root.childNode(withName: "htAsjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsjDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAshLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAsjGrass(on root: SCNNode) {
        if root.childNode(withName: "htAsjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsjGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAshLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAsjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAsjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsjButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAshLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsjStone(on root: SCNNode) {
        if root.childNode(withName: "htAsjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsjStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAshLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAsjSoil(on root: SCNNode) {
        if root.childNode(withName: "htAsjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsjSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAshLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsjCloth(on root: SCNNode) {
        if root.childNode(withName: "htAsjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsjCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAshLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsjBase(on root: SCNNode) {
        if root.childNode(withName: "htAsjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsjBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAshLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsjShadow(on root: SCNNode) {
        if root.childNode(withName: "htAsjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsjShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAshLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAshLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
