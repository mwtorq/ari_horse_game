import SceneKit
import UIKit

/// Soft HT SoftGelatinousLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGelatinousLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUewBlooms(on: root)
        addUewStems(on: root)
        addUewLeaves(on: root)
        addUewBees(on: root)
        addUewDew(on: root)
        addUewGrass(on: root)
        addUewButterfly(on: root)
        addUewStone(on: root)
        addUewSoil(on: root)
        addUewCloth(on: root)
        addUewBase(on: root)
        addUewShadow(on: root)
        polishSoftGelatinousLichenCrestMaterials(on: root)
    }

    private static func addUewBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUewBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUewBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGelatinousLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUewStems(on root: SCNNode) {
        if root.childNode(withName: "htUewStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUewStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGelatinousLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUewLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUewLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUewLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGelatinousLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUewBees(on root: SCNNode) {
        if root.childNode(withName: "htUewBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUewBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGelatinousLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUewDew(on root: SCNNode) {
        if root.childNode(withName: "htUewDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUewDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGelatinousLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUewGrass(on root: SCNNode) {
        if root.childNode(withName: "htUewGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUewGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGelatinousLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUewButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUewButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUewButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGelatinousLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUewStone(on root: SCNNode) {
        if root.childNode(withName: "htUewStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUewStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGelatinousLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUewSoil(on root: SCNNode) {
        if root.childNode(withName: "htUewSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUewSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGelatinousLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUewCloth(on root: SCNNode) {
        if root.childNode(withName: "htUewCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUewCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGelatinousLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUewBase(on root: SCNNode) {
        if root.childNode(withName: "htUewBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUewBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGelatinousLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUewShadow(on root: SCNNode) {
        if root.childNode(withName: "htUewShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUewShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGelatinousLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGelatinousLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
