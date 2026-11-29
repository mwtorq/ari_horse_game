import SceneKit
import UIKit

/// Soft HT SoftPencilStubMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPencilStubMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTkiBlooms(on: root)
        addTkiStems(on: root)
        addTkiLeaves(on: root)
        addTkiBees(on: root)
        addTkiDew(on: root)
        addTkiGrass(on: root)
        addTkiButterfly(on: root)
        addTkiStone(on: root)
        addTkiSoil(on: root)
        addTkiCloth(on: root)
        addTkiBase(on: root)
        addTkiShadow(on: root)
        polishSoftPencilStubMossCrestMaterials(on: root)
    }

    private static func addTkiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTkiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPencilStubMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkiStems(on root: SCNNode) {
        if root.childNode(withName: "htTkiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPencilStubMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTkiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTkiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPencilStubMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTkiBees(on root: SCNNode) {
        if root.childNode(withName: "htTkiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPencilStubMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkiDew(on root: SCNNode) {
        if root.childNode(withName: "htTkiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPencilStubMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTkiGrass(on root: SCNNode) {
        if root.childNode(withName: "htTkiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPencilStubMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTkiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTkiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPencilStubMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkiStone(on root: SCNNode) {
        if root.childNode(withName: "htTkiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPencilStubMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTkiSoil(on root: SCNNode) {
        if root.childNode(withName: "htTkiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPencilStubMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkiCloth(on root: SCNNode) {
        if root.childNode(withName: "htTkiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPencilStubMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkiBase(on root: SCNNode) {
        if root.childNode(withName: "htTkiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPencilStubMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkiShadow(on root: SCNNode) {
        if root.childNode(withName: "htTkiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPencilStubMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPencilStubMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
