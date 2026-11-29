import SceneKit
import UIKit

/// Soft HT SoftCertificateWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIABlooms(on: root)
        addJIAStems(on: root)
        addJIALeaves(on: root)
        addJIABees(on: root)
        addJIADew(on: root)
        addJIAGrass(on: root)
        addJIAButterfly(on: root)
        addJIAStone(on: root)
        addJIASoil(on: root)
        addJIACloth(on: root)
        addJIABase(on: root)
        addJIAShadow(on: root)
        polishSoftCertificateWashBarnMossCrestMaterials(on: root)
    }

    private static func addJIABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIAStems(on root: SCNNode) {
        if root.childNode(withName: "htJIAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIABees(on root: SCNNode) {
        if root.childNode(withName: "htJIABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIADew(on root: SCNNode) {
        if root.childNode(withName: "htJIADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIAStone(on root: SCNNode) {
        if root.childNode(withName: "htJIAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIASoil(on root: SCNNode) {
        if root.childNode(withName: "htJIASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCertificateWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIACloth(on root: SCNNode) {
        if root.childNode(withName: "htJIACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCertificateWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIABase(on root: SCNNode) {
        if root.childNode(withName: "htJIABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCertificateWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCertificateWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
