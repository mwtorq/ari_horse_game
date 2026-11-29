import SceneKit
import UIKit

/// Soft HT SoftPlaqueShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXZBlooms(on: root)
        addIXZStems(on: root)
        addIXZLeaves(on: root)
        addIXZBees(on: root)
        addIXZDew(on: root)
        addIXZGrass(on: root)
        addIXZButterfly(on: root)
        addIXZStone(on: root)
        addIXZSoil(on: root)
        addIXZCloth(on: root)
        addIXZBase(on: root)
        addIXZShadow(on: root)
        polishSoftPlaqueShelfBarnMossCrestMaterials(on: root)
    }

    private static func addIXZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXZStems(on root: SCNNode) {
        if root.childNode(withName: "htIXZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXZBees(on root: SCNNode) {
        if root.childNode(withName: "htIXZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXZDew(on root: SCNNode) {
        if root.childNode(withName: "htIXZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXZGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXZStone(on root: SCNNode) {
        if root.childNode(withName: "htIXZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXZSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlaqueShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXZCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlaqueShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXZBase(on root: SCNNode) {
        if root.childNode(withName: "htIXZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlaqueShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXZShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlaqueShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
