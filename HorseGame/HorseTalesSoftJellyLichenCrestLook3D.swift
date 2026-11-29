import SceneKit
import UIKit

/// Soft HT SoftJellyLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJellyLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJelBlooms(on: root)
        addJelStems(on: root)
        addJelLeaves(on: root)
        addJelBees(on: root)
        addJelDew(on: root)
        addJelGrass(on: root)
        addJelButterfly(on: root)
        addJelStone(on: root)
        addJelSoil(on: root)
        addJelCloth(on: root)
        addJelBase(on: root)
        addJelShadow(on: root)
        polishSoftJellyLichenCrestMaterials(on: root)
    }

    private static func addJelBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJelBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJelBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softJellyLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJelStems(on root: SCNNode) {
        if root.childNode(withName: "htJelStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJelStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softJellyLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJelLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJelLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJelLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softJellyLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJelBees(on root: SCNNode) {
        if root.childNode(withName: "htJelBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJelBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softJellyLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJelDew(on root: SCNNode) {
        if root.childNode(withName: "htJelDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJelDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softJellyLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJelGrass(on root: SCNNode) {
        if root.childNode(withName: "htJelGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJelGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softJellyLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJelButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJelButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJelButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softJellyLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJelStone(on root: SCNNode) {
        if root.childNode(withName: "htJelStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJelStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softJellyLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJelSoil(on root: SCNNode) {
        if root.childNode(withName: "htJelSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJelSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJellyLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJelCloth(on root: SCNNode) {
        if root.childNode(withName: "htJelCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJelCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJellyLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJelBase(on root: SCNNode) {
        if root.childNode(withName: "htJelBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJelBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJellyLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJelShadow(on root: SCNNode) {
        if root.childNode(withName: "htJelShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJelShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJellyLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJellyLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
