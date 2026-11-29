import SceneKit
import UIKit

/// Soft HT SoftFeelerGaugeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeelerGaugeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCZEBlooms(on: root)
        addCZEStems(on: root)
        addCZELeaves(on: root)
        addCZEBees(on: root)
        addCZEDew(on: root)
        addCZEGrass(on: root)
        addCZEButterfly(on: root)
        addCZEStone(on: root)
        addCZESoil(on: root)
        addCZECloth(on: root)
        addCZEBase(on: root)
        addCZEShadow(on: root)
        polishSoftFeelerGaugeMossCrestMaterials(on: root)
    }

    private static func addCZEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCZEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZEBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeelerGaugeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZEStems(on root: SCNNode) {
        if root.childNode(withName: "htCZEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZEStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeelerGaugeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCZELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZELeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeelerGaugeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCZEBees(on root: SCNNode) {
        if root.childNode(withName: "htCZEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZEBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeelerGaugeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZEDew(on root: SCNNode) {
        if root.childNode(withName: "htCZEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZEDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeelerGaugeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCZEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCZEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZEGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeelerGaugeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCZEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCZEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZEButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeelerGaugeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZEStone(on root: SCNNode) {
        if root.childNode(withName: "htCZEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZEStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeelerGaugeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZESoil(on root: SCNNode) {
        if root.childNode(withName: "htCZESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZESoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeelerGaugeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZECloth(on root: SCNNode) {
        if root.childNode(withName: "htCZECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZECloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeelerGaugeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZEBase(on root: SCNNode) {
        if root.childNode(withName: "htCZEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZEBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeelerGaugeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCZEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZEShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeelerGaugeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeelerGaugeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
