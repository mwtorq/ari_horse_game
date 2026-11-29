import SceneKit
import UIKit

/// Soft HT SoftBounceGridMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBounceGridMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZEBlooms(on: root)
        addAZEStems(on: root)
        addAZELeaves(on: root)
        addAZEBees(on: root)
        addAZEDew(on: root)
        addAZEGrass(on: root)
        addAZEButterfly(on: root)
        addAZEStone(on: root)
        addAZESoil(on: root)
        addAZECloth(on: root)
        addAZEBase(on: root)
        addAZEShadow(on: root)
        polishSoftBounceGridMossCrestMaterials(on: root)
    }

    private static func addAZEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZEBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBounceGridMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZEStems(on root: SCNNode) {
        if root.childNode(withName: "htAZEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZEStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBounceGridMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZELeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZELeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBounceGridMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZEBees(on root: SCNNode) {
        if root.childNode(withName: "htAZEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZEBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBounceGridMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZEDew(on root: SCNNode) {
        if root.childNode(withName: "htAZEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZEDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBounceGridMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZEGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZEGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBounceGridMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZEButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBounceGridMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZEStone(on root: SCNNode) {
        if root.childNode(withName: "htAZEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZEStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBounceGridMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZESoil(on root: SCNNode) {
        if root.childNode(withName: "htAZESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZESoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBounceGridMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZECloth(on root: SCNNode) {
        if root.childNode(withName: "htAZECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZECloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBounceGridMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZEBase(on root: SCNNode) {
        if root.childNode(withName: "htAZEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZEBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBounceGridMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZEShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZEShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBounceGridMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBounceGridMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
