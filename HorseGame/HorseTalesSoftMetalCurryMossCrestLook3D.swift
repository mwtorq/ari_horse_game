import SceneKit
import UIKit

/// Soft HT SoftMetalCurryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMetalCurryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBZBlooms(on: root)
        addBBZStems(on: root)
        addBBZLeaves(on: root)
        addBBZBees(on: root)
        addBBZDew(on: root)
        addBBZGrass(on: root)
        addBBZButterfly(on: root)
        addBBZStone(on: root)
        addBBZSoil(on: root)
        addBBZCloth(on: root)
        addBBZBase(on: root)
        addBBZShadow(on: root)
        polishSoftMetalCurryMossCrestMaterials(on: root)
    }

    private static func addBBZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMetalCurryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBZStems(on root: SCNNode) {
        if root.childNode(withName: "htBBZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMetalCurryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMetalCurryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBZBees(on root: SCNNode) {
        if root.childNode(withName: "htBBZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMetalCurryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBZDew(on root: SCNNode) {
        if root.childNode(withName: "htBBZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMetalCurryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMetalCurryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMetalCurryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBZStone(on root: SCNNode) {
        if root.childNode(withName: "htBBZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMetalCurryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMetalCurryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMetalCurryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBZBase(on root: SCNNode) {
        if root.childNode(withName: "htBBZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMetalCurryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMetalCurryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMetalCurryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
