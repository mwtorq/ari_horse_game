import SceneKit
import UIKit

/// Soft HT SoftSpatsWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpatsWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHTBlooms(on: root)
        addEHTStems(on: root)
        addEHTLeaves(on: root)
        addEHTBees(on: root)
        addEHTDew(on: root)
        addEHTGrass(on: root)
        addEHTButterfly(on: root)
        addEHTStone(on: root)
        addEHTSoil(on: root)
        addEHTCloth(on: root)
        addEHTBase(on: root)
        addEHTShadow(on: root)
        polishSoftSpatsWeldMossCrestMaterials(on: root)
    }

    private static func addEHTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpatsWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHTStems(on root: SCNNode) {
        if root.childNode(withName: "htEHTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpatsWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpatsWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHTBees(on root: SCNNode) {
        if root.childNode(withName: "htEHTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpatsWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHTDew(on root: SCNNode) {
        if root.childNode(withName: "htEHTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpatsWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHTGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpatsWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpatsWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHTStone(on root: SCNNode) {
        if root.childNode(withName: "htEHTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpatsWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHTSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpatsWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHTCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpatsWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHTBase(on root: SCNNode) {
        if root.childNode(withName: "htEHTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpatsWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHTShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpatsWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpatsWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
