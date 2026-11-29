import SceneKit
import UIKit

/// Soft HT SoftCanvasMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCanvasMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAkiBlooms(on: root)
        addAkiStems(on: root)
        addAkiLeaves(on: root)
        addAkiBees(on: root)
        addAkiDew(on: root)
        addAkiGrass(on: root)
        addAkiButterfly(on: root)
        addAkiStone(on: root)
        addAkiSoil(on: root)
        addAkiCloth(on: root)
        addAkiBase(on: root)
        addAkiShadow(on: root)
        polishSoftCanvasMossCrestMaterials(on: root)
    }

    private static func addAkiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAkiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCanvasMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAkiStems(on root: SCNNode) {
        if root.childNode(withName: "htAkiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCanvasMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAkiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAkiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCanvasMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAkiBees(on root: SCNNode) {
        if root.childNode(withName: "htAkiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCanvasMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAkiDew(on root: SCNNode) {
        if root.childNode(withName: "htAkiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCanvasMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAkiGrass(on root: SCNNode) {
        if root.childNode(withName: "htAkiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCanvasMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAkiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAkiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCanvasMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAkiStone(on root: SCNNode) {
        if root.childNode(withName: "htAkiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCanvasMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAkiSoil(on root: SCNNode) {
        if root.childNode(withName: "htAkiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCanvasMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAkiCloth(on root: SCNNode) {
        if root.childNode(withName: "htAkiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCanvasMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAkiBase(on root: SCNNode) {
        if root.childNode(withName: "htAkiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCanvasMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAkiShadow(on root: SCNNode) {
        if root.childNode(withName: "htAkiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCanvasMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCanvasMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
