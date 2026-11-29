import SceneKit
import UIKit

/// Soft HT SoftBootJackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootJackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFZBlooms(on: root)
        addIFZStems(on: root)
        addIFZLeaves(on: root)
        addIFZBees(on: root)
        addIFZDew(on: root)
        addIFZGrass(on: root)
        addIFZButterfly(on: root)
        addIFZStone(on: root)
        addIFZSoil(on: root)
        addIFZCloth(on: root)
        addIFZBase(on: root)
        addIFZShadow(on: root)
        polishSoftBootJackBarnMossCrestMaterials(on: root)
    }

    private static func addIFZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootJackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFZStems(on root: SCNNode) {
        if root.childNode(withName: "htIFZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootJackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootJackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFZBees(on root: SCNNode) {
        if root.childNode(withName: "htIFZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootJackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFZDew(on root: SCNNode) {
        if root.childNode(withName: "htIFZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootJackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFZGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootJackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootJackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFZStone(on root: SCNNode) {
        if root.childNode(withName: "htIFZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootJackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFZSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootJackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFZCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootJackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFZBase(on root: SCNNode) {
        if root.childNode(withName: "htIFZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootJackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFZShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootJackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootJackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
