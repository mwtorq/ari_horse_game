import SceneKit
import UIKit

/// Soft HT SoftTickTrefoilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTickTrefoilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAAABlooms(on: root)
        addAAAStems(on: root)
        addAAALeaves(on: root)
        addAAABees(on: root)
        addAAADew(on: root)
        addAAAGrass(on: root)
        addAAAButterfly(on: root)
        addAAAStone(on: root)
        addAAASoil(on: root)
        addAAACloth(on: root)
        addAAABase(on: root)
        addAAAShadow(on: root)
        polishSoftTickTrefoilMossCrestMaterials(on: root)
    }

    private static func addAAABlooms(on root: SCNNode) {
        if root.childNode(withName: "htAAABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAABlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTickTrefoilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAAStems(on root: SCNNode) {
        if root.childNode(withName: "htAAAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAAStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTickTrefoilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAALeaves(on root: SCNNode) {
        if root.childNode(withName: "htAAALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAALeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTickTrefoilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAAABees(on root: SCNNode) {
        if root.childNode(withName: "htAAABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAABees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTickTrefoilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAADew(on root: SCNNode) {
        if root.childNode(withName: "htAAADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAADew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTickTrefoilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAAAGrass(on root: SCNNode) {
        if root.childNode(withName: "htAAAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAAGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTickTrefoilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAAAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAAAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAAButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTickTrefoilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAAStone(on root: SCNNode) {
        if root.childNode(withName: "htAAAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAAStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTickTrefoilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAASoil(on root: SCNNode) {
        if root.childNode(withName: "htAAASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAASoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTickTrefoilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAACloth(on root: SCNNode) {
        if root.childNode(withName: "htAAACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAACloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTickTrefoilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAABase(on root: SCNNode) {
        if root.childNode(withName: "htAAABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAABase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTickTrefoilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAAShadow(on root: SCNNode) {
        if root.childNode(withName: "htAAAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAAShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTickTrefoilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTickTrefoilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
